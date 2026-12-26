//
//  MermaidDiagramView.swift
//
//  Created by Bartolomeo Sorrentino on 03/08/22.
//
// inspired by: [How to Display Web Page Using WKWebView](https://www.appcoda.com/swiftui-wkwebview/)

import SwiftUI
import MermaidPreview

/// Displays a Mermaid preview and retains its latest rendered image for sharing.
struct MermaidDiagramView: View {
    /// The latest preview snapshot, available after the renderer produces an image.
    @State private var diagramImage: UIImage?

    var text: String?

    /// Updates the shareable image when the preview renders a snapshot.
    var body: some View {
        VStack {
            MermaidPreview(script: text) { image in
                diagramImage = UIImage(cgImage: image)
            }
        }
        .toolbar {
            ToolbarItemGroup(placement: .navigationBarTrailing) {
                shareDiagramButton
            }
        }
        .navigationBarTitle(Text("📈 Diagram Preview"), displayMode: .inline)
    }

    /// Shares the retained snapshot on each tap once a rendered image is available.
    @ViewBuilder
    private var shareDiagramButton: some View {
        if let diagramImage {
            let image = Image(uiImage: diagramImage)
            ShareLink(item: image, preview: SharePreview("Diagram", image: image))
        } else {
            Button("Share", systemImage: "square.and.arrow.up") {}
                .disabled(true)
        }
    }
}

#Preview {
    NavigationStack {
        MermaidDiagramView( text: 
"""
---
title: MERMAID PREVIEW
---
flowchart TD
""" )
    }
}


