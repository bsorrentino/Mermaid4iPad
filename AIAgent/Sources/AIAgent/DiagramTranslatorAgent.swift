//
//  DiagramTranslator.swift
//  AIAgent
//
//  Created by bsorrentino on 10/12/2026.
//

import Foundation
import CoreGraphics
import FoundationModels
import FoundationModelsUtilities

/// Selects the model used for a single, independent generation request.
struct DiagramTranslatorAgent {
    
    /// A response is either ordinary text or a structured diagram.
    enum Response {
        case text(String)
    }
    
    var model: AIModel
    var diagramType: String
    init( _ model: AIModel, diagramType: String  ) {
        self.model = model
        self.diagramType = diagramType
    }

    private func loadinstruction( diagramDescription: DiagramDescription ) throws -> String {
        
        let encoder = JSONEncoder()
        encoder.outputFormatting = .withoutEscapingSlashes
        let diagramDescriptionAsJson = String(decoding: try encoder.encode(diagramDescription), as: UTF8.self)

        let filename = diagramType == "generic" ? "generic_diagram_prompt" : "system.\(diagramType)_diagram_prompt"
        let prompt = try loadPromptFromBundle(fileName: filename)
        return prompt.replacingOccurrences(of: "{diagram_description}", with: diagramDescriptionAsJson)
    }

    /// Removes an enclosing Markdown fence while preserving unfenced responses.
    /// - Parameter response: The complete model response, optionally fenced with a language tag.
    /// - Returns: The contents of a complete fenced block, or the original response if no enclosing fence exists.
    private func sanitize(_ response: String) -> String {
        let trimmed = response.trimmingCharacters(in: .whitespacesAndNewlines)
        // Require both fence lines so incomplete responses remain unchanged.
        guard let openingEnd = trimmed.firstIndex(of: "\n"),
              trimmed[..<openingEnd].hasPrefix("```"),
              let closingStart = trimmed.range(of: "\n```", options: .backwards),
              closingStart.lowerBound >= openingEnd,
              trimmed[closingStart.upperBound...].trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            return response
        }
        return String(trimmed[trimmed.index(after: openingEnd)..<closingStart.lowerBound])
    }

    /// Generates a Mermaid response in an independent session and removes enclosing Markdown fences.
    /// - Parameters:
    ///   - diagramDescription: The diagram to translate.
    ///   - streaming: Whether to collect the response from a stream.
    /// - Returns: The generated Mermaid text.
    /// - Throws: Session, encoding, or model availability errors.
    @MainActor
    func generate( diagramDescription: DiagramDescription, streaming: Bool = false ) async throws -> Response {
        
        // Create a session per request so each submission has an independent transcript.
        let provider = model == .system ? "system" : "openai"
        let context = loadPromptFromBundle(fileName: "\(provider).sequence_diagram_context",
                                           orElse: "You are a Mermaid diagram expert.")
        let session = try model.session(instructions: context)
        let prompt = try loadinstruction(diagramDescription: diagramDescription)

        if( streaming ) {
            
            let options = GenerationOptions( /*samplingMode: .greedy , temperature: 0.0*/)
            let stream = session.streamResponse(options: options) {
                prompt
            }
            
            let clock = ContinuousClock()
            let startTime = clock.now
            print( "DiagramTranslator.start" )
            for try await partialResponse in stream {
                print(partialResponse.rawContent)
            }
            
            let response = try await stream.collect().content
            let elapsed = startTime.duration(to: clock.now)
            print("DiagramTranslator.end (elapsed: \(elapsed))")

            
            return .text(sanitize(response))
        }
        else {
            let response = try await session.respond {
                prompt
            }
            return .text(sanitize(response.content))
        }
        
    }
    
}
