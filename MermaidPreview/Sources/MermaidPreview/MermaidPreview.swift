// Renders generated Mermaid source in WebKit; generation remains the caller's responsibility.
// The page and its navigation are owned by this main-actor SwiftUI view.
import ImageIO
import SwiftUI
import WebKit

/// Displays a Mermaid diagram using a browser page scoped to this view's lifetime.
public struct MermaidPreview: View {
    
    /// Generated Mermaid source, optionally wrapped in a Markdown code fence.
    let script: String
    /// Receives the snapshot on the main actor, or `nil` if capture is unavailable.
    let onRenderedImage: ((CGImage) -> Void)?
    
    /// The page used by the single embedded WebView.
    @State private var page = WebPage()

    public init( script: String?, onRenderedImage: ((CGImage) -> Void)? = nil ) {
        self.script = script ?? ""
        self.onRenderedImage = onRenderedImage
    }
    /// Captures the rendered diagram from the mounted preview.
    ///
    /// Call on the main actor after page navigation. An active Mermaid render may finish before capture.
    /// - Returns: The diagram bitmap, or `nil` if it isn't ready or has no drawable bounds.
    /// - Throws: A WebKit error if capture fails, or a decoding error if the snapshot is invalid.
    @MainActor
    public func renderedImage() async throws -> CGImage? {
        // Measure the rendered SVG in page coordinates to exclude the preview's padding.
        let bounds = try await page.callJavaScript(
            """
            await window.diagramRender;
            const container = document.getElementById('diagram');
            if (container?.dataset.renderedSource !== source) return null;
            const svg = container.querySelector(':scope > svg');
            if (!svg) return null;
            const { x, y, width, height } = svg.getBoundingClientRect();
            return [x + window.scrollX, y + window.scrollY, width, height];
            """,
            arguments: ["source": Data(script.utf8).base64EncodedString()],
            contentWorld: .page
        )
        guard let coordinates = bounds as? [Double], coordinates.count == 4,
              coordinates[2] > 0, coordinates[3] > 0 else {
            return nil
        }
        let rect = CGRect(
            x: coordinates[0], y: coordinates[1],
            width: coordinates[2], height: coordinates[3]
        ).integral

        // Rasterize the page region through WebKit so SVG labels and styles match the preview.
        let data = try await page.exported(as: .image(region: .rect(rect)))
        guard let source = CGImageSourceCreateWithData(data as CFData, nil),
              let image = CGImageSourceCreateImageAtIndex(source, 0, nil) else {
            throw CocoaError(.fileReadCorruptFile)
        }
        return image
    }

    /// Hosts the WebView and reloads its page when the Mermaid source changes.
    public var body: some View {
        WebView(page)
            .task(id: script) {
                // Encode source as data so model output cannot become executable HTML.
                let encoded = Data(script.utf8).base64EncodedString()
                let html = """
                <!doctype html>
                <html><head>
                <meta name="viewport" content="width=device-width, initial-scale=1">
                <style>
                body { margin: 0; padding: 16px; font-family: -apple-system, sans-serif; }
                #diagram { overflow: auto; }
                #diagram svg { max-width: 100%; height: auto; }
                </style>
                </head><body>
                <div id="diagram">Rendering diagram…</div>
                <script type="module">
                // Expose completion because the dynamic import can outlast page navigation.
                window.diagramRender = renderDiagram();
                async function renderDiagram() {
                    const container = document.getElementById('diagram');
                    try {
                        const bytes = Uint8Array.from(atob('\(encoded)'), c => c.charCodeAt(0));
                        let source = new TextDecoder().decode(bytes).trim();
                        // Model responses commonly wrap the source in a Markdown fence.
                        source = source.replace(/^```(?:mermaid)?\\s*\\n/i, '').replace(/\\n\\s*```\\s*$/, '');
                        const { default: mermaid } = await import('https://cdn.jsdelivr.net/npm/mermaid@11.12.2/dist/mermaid.esm.min.mjs');
                        mermaid.initialize({ startOnLoad: false, securityLevel: 'strict' });
                        const { svg } = await mermaid.render('generated-diagram', source);
                        container.innerHTML = svg;
                        // Publish the source only after the SVG is ready for capture.
                        container.dataset.renderedSource = '\(encoded)';
                    } catch (error) {
                        container.textContent = 'Unable to render the diagram: ' + error.message;
                    }
                }
                </script></body></html>
                """
                // Wait for navigation before querying the new document for its rendered SVG.
                let navigation = page.load(html: html)
                
                guard let onRenderedImage else { return }
                let image: CGImage?
                do {
                    for try await _ in navigation {}
                    try Task.checkCancellation()
                    image = try await renderedImage()
                } catch {
                    // The WebView displays render errors. An unavailable snapshot disables sharing.
                    image = nil
                }

                // A cancelled load belongs to a preview that was removed or superseded.
                guard !Task.isCancelled else { return }
                if let image {
                    onRenderedImage(image)
                }
            }
    }
}
