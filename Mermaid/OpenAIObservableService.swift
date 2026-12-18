//
//  OpenAIService.swift
//  MermaidApp
//
//  Created by bsorrentino on 31/12/23.
//

import SwiftUI
import AppSecureStorage
import AIAgent
import Commons

class OpenAIObservableService : ObservableObject {
    
    enum Status : Equatable {
        case Ready
        case Error( String )
        case Processing
    }

    @Published public var status: Status = .Ready
    enum Provider: String {
        case system, openAI
    }

    struct Settings {
        var provider: Provider
        var url: String
        var apiKey: String
        var visionModel: String
        var thinkingModel: String

        var isValid: Bool {
            guard provider == .openAI else { return true }
            guard let endpoint = URLComponents(string: url, encodingInvalidCharacters: false),
                  ["https", "http"].contains(endpoint.scheme?.lowercased() ?? ""),
                  endpoint.user == nil, endpoint.password == nil,
                  endpoint.query == nil, endpoint.fragment == nil,
                  let host = endpoint.host, !host.isEmpty else { return false }
            return !visionModel.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                && !thinkingModel.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        }

        func model(named name: String) -> AIModel {
            switch provider {
            case .system:
                return .system
            case .openAI:
                let headers = apiKey.isEmpty ? [:] : ["Authorization": "Bearer \(apiKey)"]
                return .openAIcompliant(url: url, model: name, headers: headers)
            }
        }
    }

    @AppSecureStorage("openaikey") private var openAIKey: String?
    @AppStorage("aiProvider") private var provider: Provider = .openAI
    @AppStorage("aiProviderURL") private var providerURL = "https://api.openai.com/v1"
    @AppStorage("openaiModel") private var thinkingModel = "gpt-6-astra"
    @AppStorage("visionModel") private var visionModel = "gpt-6-sol"
    @AppStorage("didConfigureAIKey") private var didConfigureKey = false

    var clipboardQueue = LILOFixedSizeQueue<String>( maxSize: 10 )
    var promptQueue = LILOFixedSizeQueue<String>( maxSize: 10 )

    var providerSummary: String {
        switch provider {
        case .system: return "System Model"
        case .openAI: return "OpenAI Compatible: (\(providerURL))"
        }
    }

    var settings: Settings {
        let key = openAIKey ?? (didConfigureKey ? nil : readConfigString(forInfoDictionaryKey: "OPENAI_API_KEY"))
        return Settings(provider: provider, url: providerURL, apiKey: key ?? "",
                        visionModel: visionModel, thinkingModel: thinkingModel)
    }

    func save(_ settings: Settings) {
        guard settings.isValid else { return }
        provider = settings.provider
        if provider == .openAI {
            providerURL = settings.url
            thinkingModel = settings.thinkingModel.trimmingCharacters(in: .whitespacesAndNewlines)
            visionModel = settings.visionModel.trimmingCharacters(in: .whitespacesAndNewlines)
            openAIKey = settings.apiKey.trimmingCharacters(in: .whitespacesAndNewlines)
            didConfigureKey = true
        }
        if case .Error = status { status = .Ready }
    }

    @MainActor
    func updateDiagram( input: String, instruction: String ) async -> String? {
        

        let configuration = settings
        let model = configuration.model(named: configuration.thinkingModel)
        
        self.status = .Processing
        
        do {
            
            if let content = try await AIAgent.updateDiagram(
                                                      withModel: model,
                                                      input: input,
                                                      withInstruction: instruction) {
                
                status = .Ready
                
                return content
                    .split( whereSeparator: \.isNewline )
                    .filter { $0 != "```mermaid" && $0 != "```" }
                    .joined(separator: "\n" )
            }
            
            status = .Error( "invalid result!" )
            
            return nil

        }
        catch {
            
            status = .Error( error.localizedDescription )
            
            return nil
        }
    }
    

}

// LangGraph Exstension
extension OpenAIObservableService {
    
    @MainActor
    func processImageWithAgents<T:AgentExecutorDelegate>( imageData: Data, delegate:T ) async -> String? {
        
        guard case .Ready = status else {
            delegate.progress("WARNING: OpenAI API not initialized")
            return nil
        }

        status = .Processing
        
        do {
            
            let configuration = settings
            let visionModel = configuration.model(named: configuration.visionModel)
            let model = configuration.model(named: configuration.thinkingModel)

            async let translateDrawing = DEMO_MODE ?
                try translateDrawingToMermaidWithDiagramDescription( fromJSONFile: "describe_sequence02_result",
                                                                     withVisionModel: visionModel,
                                                                     withModel: model,
                                                                     delegate:delegate) :
                try translateDrawingToMermaid( imageValue: DiagramImageValue.data(imageData),
                                               withVisionModel: visionModel,
                                               withModel: model,
                                               delegate:delegate);

            
            if let content = try await translateDrawing {
                
                status = .Ready
                
                return content
                    .split( whereSeparator: \.isNewline )
                    .filter { $0 != "```mermaid" && $0 != "```" }
                    .joined(separator: "\n" )
            }

            delegate.progress("ERROR: invalid result!")
            status = .Error( "invalid result!" )
        }
        catch {
            
            delegate.progress("ERROR: \(error.localizedDescription)")
            status = .Error( error.localizedDescription )
        }

        return nil
    }

}

