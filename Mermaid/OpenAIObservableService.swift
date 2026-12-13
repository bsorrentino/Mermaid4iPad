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
    @Published public var inputApiKey = ""

    @AppSecureStorage("openaikey") private var openAIKey:String?
    @AppStorage("openaiModel") private var openAIModel:String = "gpt-4o-mini"
    @AppStorage("visionModel") private var visionModel:String = "gpt-4o"

    var clipboardQueue = LILOFixedSizeQueue<String>( maxSize: 10 )
    var promptQueue = LILOFixedSizeQueue<String>( maxSize: 10 )
    
    
    init() {
        
        if let apiKey = readConfigString(forInfoDictionaryKey: "OPENAI_API_KEY"), !apiKey.isEmpty {
            openAIKey = apiKey
        }
        
        inputApiKey = openAIKey ?? ""
        
     }
    
    func commitSettings() {
        guard !inputApiKey.isEmpty else {
            return
        }
        openAIKey = inputApiKey
        status = .Ready
    }
    
    func resetSettings() {
        inputApiKey = ""
        openAIKey = nil
    }

    var isSettingsValid:Bool {
        guard let openAIKey, !openAIKey.isEmpty else {
            return false
        }
        return true
    }


    @MainActor
    func updateDiagram( input: String, instruction: String ) async -> String? {
        

        let model = openAI( model: openAIModel, apiKey: inputApiKey)
        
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
            
            let visionModel = openAI( model: visionModel, apiKey: inputApiKey)
            let model = openAI( model: openAIModel, apiKey: inputApiKey)

            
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

