//
//  File.swift
//
//
//  Created by bsorrentino on 12/03/24.
//

import Foundation
import OSLog
import LangGraph

fileprivate let _log = Logger(subsystem: "org.bsc.langgraph", category: "agentexecutor")
    
public enum DiagramImageValue {
    case data( Data )
    case url( String )
}

public struct AgentExecutorState : AgentState {
    
    public var data: [String : Any]
    
    public init() {
        data = [:]
    }
    
    public init(_ initState: [String : Any]) {
        data = initState
    }
    
    public var diagramImageUrlOrData:DiagramImageValue? {
        data["diagram_image_url_or_data"] as? DiagramImageValue
    }
    
    public var diagramCode:String? {
        data["diagram_code"] as? String
    }
    
    public var diagram:DiagramDescription? {
        data["diagram"] as? DiagramDescription
    }
}

func diagramDescriptionOutputParse( _ content: String ) throws -> DiagramDescription {
    
    _log.info( "Diagram Description\n\(content)\n")
    
    let regex = #/```(json\n)?({)(?<code>.*)(}\n(```)?)/#.dotMatchesNewlines()
    
    if let match = try regex.firstMatch(in: content) {
        
        let decoder = JSONDecoder()
        
        let code = "{\(match.code)}"
        
        if let data = code.data(using: .utf8) {
            
            return try decoder.decode(DiagramDescription.self, from: data )
        }
        else {
            throw _EX( "error converting data!")
        }
    }
    else {
        throw _EX( "content doesn't match schema!")
    }
    
    
}

func describeDiagramImage<T:AgentExecutorDelegate>( state: AgentExecutorState,
                                                    withVisionModel model: AIModel,
                                                    delegate:T ) async throws -> PartialAgentState {
    // check if diagram already processed
    guard state.diagram == nil else {
        return [:]
    }
    
    guard let imageUrlValue = state.diagramImageUrlOrData else {
        throw _EX("diagramImageUrlOrData not initialized!")
    }
    
    await delegate.progress("starting analyze\ndiagram 👀")

    let agent = DiagramDescriptorAgent( model )
    
    let result = try await agent.generate(image: imageUrlValue)
    
    await delegate.progress( "diagram processed ✅")
    
    switch( result ) {
    case .diagram(let diagram):
        
        await delegate.progress( "diagram type\n '\(diagram.type)'")
        
        return [ "diagram": result ]
        
    }
        
        
}

func translateSequenceDiagramDescriptionToMermaid<T:AgentExecutorDelegate>( state: AgentExecutorState,
                                                    withModel model: AIModel,
                                                    delegate:T ) async throws -> PartialAgentState {
    
    guard let diagram = state.diagram else {
        throw _EX("diagram not initialized!")
    }
    
    await delegate.progress("""
        translating diagram to
        Sequence Diagram
        """)
    
    let agent = DiagramTranslatorAgent(model, diagramType: "sequence")

    let result = try await agent.generate(diagramDescription: diagram)
    
    guard case .text(let content) = result else  {
        throw _EX( "invalid result!" )
    }
    
    return [ "diagram_code": content ]

}

func translateGenericDiagramDescriptionToMermaid<T:AgentExecutorDelegate>( state: AgentExecutorState,
                                                                            withModel model: AIModel,
                                                                            delegate:T ) async throws -> PartialAgentState {
    
    guard let diagram = state.diagram else {
        throw _EX("diagram not initialized!")
    }
    
    await delegate.progress("""
        translating diagram to
        Sequence Diagram
        """)
    
    let agent = DiagramTranslatorAgent(model, diagramType: "generic")

    let result = try await agent.generate(diagramDescription: diagram)
    
    guard case .text(let content) = result else  {
        throw _EX( "invalid result!" )
    }
    
    return [ "diagram_code": content ]
    
}

func routeDiagramTranslation( state: AgentExecutorState ) async throws -> String {
    
    guard let diagram = state.diagram else {
        throw CompiledGraphError.executionError("diagram is nil!")
    }
    if diagram.type == "sequence" {
        return "sequence"
    } else {
        return "generic"
    }
}

@MainActor /* @objc */ public protocol AgentExecutorDelegate {
    
    /* @objc optional */ func progress(_ message: String) -> Void
}


public func translateDrawingToMermaid<T:AgentExecutorDelegate>( channels: Channels = [:],
                                                                stateFactory: @escaping StateFactory<AgentExecutorState>,
                                                                withVisionModel visionModel: AIModel,
                                                                withModel model: AIModel,
                                                                delegate:T ) async throws -> String? {
    
    let workflow = StateGraph( channels: channels, stateFactory: stateFactory)
    
    try workflow.addNode("agent_describer", action: { state in
        try await describeDiagramImage(state: state,
                                       withVisionModel: visionModel,
                                       delegate: delegate)
    })
    try workflow.addNode("agent_sequence", action: { state in
        try await translateSequenceDiagramDescriptionToMermaid( state: state,
                                                                withModel: model,
                                                                delegate:delegate )
    })
     try workflow.addNode("agent_generic", action: { state in
         try await translateGenericDiagramDescriptionToMermaid( state: state,
                                                                withModel: model,
                                                                delegate:delegate )
    })
    
    try workflow.addEdge(sourceId: "agent_sequence", targetId: END)
    try workflow.addEdge(sourceId: "agent_generic", targetId: END)
    
    try workflow.addConditionalEdge(
        sourceId: "agent_describer",
        condition: routeDiagramTranslation,
        edgeMapping: [
            "sequence": "agent_sequence",
            "generic": "agent_generic",
        ]
    )
    try workflow.addEdge(sourceId: START, targetId: "agent_describer")
    
    let app = try workflow.compile()
    
    let response = try await app.invoke( inputs: [:])
    
    return response.diagramCode
}

public func translateDrawingToMermaid<T:AgentExecutorDelegate>( imageValue: DiagramImageValue,
                                                                withVisionModel visionModel: AIModel,
                                                                withModel model: AIModel,
                                                                delegate:T ) async throws -> String? {
    
    let channels = [
        "diagram_image_url_or_data": Channel( reducer:nil, default: {imageValue} )
    ]
    
    return try await translateDrawingToMermaid( channels: channels,
                                stateFactory: { AgentExecutorState($0) },
                                withVisionModel: visionModel,
                                withModel: model,
                                delegate: delegate )
}


public func updateDiagram(  withModel model: AIModel,
                            input: String,
                            withInstruction instruction: String ) async throws -> String? {
    
    /*
    let system_prompt = try loadPromptFromBundle(fileName: "update_diagram_prompt")
    
    let query = ChatQuery(messages: [
        .system(.init(content: system_prompt)),
        .assistant(.init( content: input)),
        .user(.init(content: .string(instruction)))
    ], model: model, temperature: 0.0, topP: 1.0)

    let chat = try await openAI.chats(query: query)

    let result = chat.choices[0].message.content

    if case .string(let content) = result {
        
        return content
    }
    */
    return nil

}
