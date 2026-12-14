//
//  AIModel.swift
//  AIAgent
//
//  Created by bsorrentino on 10/12/2026.
//
import Foundation
import FoundationModels
import FoundationModelsUtilities

public enum AIModel: Equatable {
    /// Apple's on-device system model.
    case system
    /// The local Ollama server and its configured model.
    case openAIcompliant( url:String, model:String, headers:[String:String] )
}

extension AIModel: CustomStringConvertible {
    public var description: String {
        switch self {
        case .system:
            return "system"
        case let .openAIcompliant(url, _, _):
            return url
        }
    }
}

public func ollama( model:String ) -> AIModel {
    AIModel.openAIcompliant(url:"http://127.0.0.1:11434/v1", model:model, headers:[:])
}

public func openAI( model:String, apiKey: String ) -> AIModel {
    AIModel.openAIcompliant( url:"https://api.openai.com/v1", model:model, headers: [
            "Content-Type": "application/json",
            "Authorization": "Bearer \(apiKey)"])
}


extension AIModel {
    @MainActor
    func session(instructions: String = "") throws -> LanguageModelSession {
        switch self {
        case .system:
            guard SystemLanguageModel.default.isAvailable else {
                throw _EX("System model unavailable")
            }
            return LanguageModelSession(model: SystemLanguageModel.default, instructions: instructions)
        case let .openAIcompliant(endpoint, name, headers):
            guard let url = URL(string: endpoint) else { throw _EX("Invalid provider URL") }
            let model = ChatCompletionsLanguageModel(name: name, url: url, additionalHeaders: headers)
            return LanguageModelSession(model: model, instructions: instructions)
        }
    }
}
