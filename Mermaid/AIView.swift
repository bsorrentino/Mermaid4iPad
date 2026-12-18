//
//  OpenAIView.swift
//  MermaidApp
//
//  Created by Bartolomeo Sorrentino on 29/03/23.
//

import SwiftUI
import Commons

struct AIView<DrawingView :View> : View {
    
    enum Tab {
        case Prompt
        case Result
        case PromptHistory
        case Settings
    }
    
    @ObservedObject var service:OpenAIObservableService
    @ObservedObject var document: MermaidObservableDocument
    @State var instruction:String = ""
    @State private var tabs: Tab = .Prompt
    @State private var isSettingsPresented = false
    @State private var isDrawingPresented = false
    
    @FocusState private var promptInFocus: Bool
    
    var drawingView: () -> DrawingView
    
    var isEditing:Bool {
        if case .Processing = service.status {
            return true
        }
        return false
    }
    
    var body: some View {
        
        VStack(spacing:0) {
            HStack(spacing: 15) {
                
                Button( action: {
                    isDrawingPresented.toggle()
                }) {
                    Label( "Drawing", systemImage: "pencil.circle")
                }
                .accessibilityIdentifier("openai_drawing")
                
                Button( action: { tabs = .Prompt } ) {
                    Label( "Prompt", systemImage: "keyboard.onehanded.right")
                }
                .accessibilityIdentifier("openai_prompt")

//                Divider().frame(height: 20 )
                Button( action: { tabs = .PromptHistory } ) {
                    Label( "History", systemImage: "clock")
                }
                .accessibilityIdentifier("openai_history")
                
//                Divider().frame(height: 20 )
                Button( action: { tabs = .Result } ) {
                    Label( "Result", systemImage: "doc.plaintext")
                }
                .accessibilityIdentifier("openai_result")
                
                Divider()
                    .background( .blue)
                    .frame(height: 20 )
                Button( action: { tabs = .Settings } ) {
                    Label( "Settings", systemImage: "gearshape")
                        //.labelStyle(.iconOnly)
                }
                .accessibilityIdentifier("openai_settings")
            }
            if case .Prompt = tabs {
                Prompt_Fragment
                    .frame( minHeight: 100 )
                    
            }
            if case .Result = tabs {
                Result_Fragment
            }
            if case .PromptHistory = tabs {
                HistoryPrompts_Fragment
            }
            if case .Settings = tabs {
                Settings_Fragment
            }

        }
        .padding( EdgeInsets(top: 0, leading: 5, bottom: 5, trailing: 0))
        .sheet(isPresented: $isSettingsPresented) {
            AISettingsView(settings: service.settings, save: service.save)
        }
        .fullScreenCover(isPresented: $isDrawingPresented ) {
            drawingView()
        }
        
    }
    
}

// MARK: Prompt Extension
extension AIView {
    
    
    var Prompt_Fragment: some View {
        
        ZStack(alignment: .topTrailing ) {
            
            VStack(alignment: .leading) {
                
                if case .Error( let err ) = service.status {
                    Divider()
                    Text( err )
                        .foregroundColor(.red)
                }

                TextEditor(text: $instruction)
                    .font(.title3.monospaced() )
                    .lineSpacing(15)
                    .autocapitalization(.none)
                    .disableAutocorrection(true)
                    .padding( .trailing, 25)
                    .padding( .bottom, 35)
                    .accessibilityIdentifier("openai_instruction")
                    .focused($promptInFocus)
                    .onChange(of: instruction) {
                        if service.status != .Ready {
                            service.status = .Ready
                        }
                    }
            }
            .border(.gray, width: 1)
            
            VStack(alignment:.trailing) {
                
                if !instruction.isEmpty {
                    Button( action: {
                        instruction = ""
                    },
                    label: {
                        Image( systemName: "x.circle")
                    })
                    .accessibilityIdentifier("openai_clear")
                }
                
                Spacer()
                
                HStack {
                    Button( action: {
                        if let res = service.clipboardQueue.pop() {
                            document.text = res
                        }
                    },
                    label: {
                        Label( "Undo", systemImage: "arrow.uturn.backward")
                            .labelStyle(.titleAndIcon)
                    })
                    .disabled( isEditing || service.clipboardQueue.isEmpty )
                    
                    Button( action: {
                        
                        Task {
                            let input = "\(document.text)"
                            
                            if let queryReult = await service.updateDiagram( input: input, instruction: instruction ) {
                                
                                service.clipboardQueue.push( document.text )
                                
                                service.promptQueue.push( instruction )
                                
                                document.text = queryReult
                                    
                            }
                        }
                    },
                    label: {
                        if isEditing {
                            ProgressView()
                        }
                        else {
                            Label( "Submit", systemImage: "arrow.right")
                        }
                    })
                    .disabled( isEditing )
                    .accessibilityIdentifier("openai_submit")
                }
            }
            .padding(EdgeInsets( top: 10, leading: 0, bottom: 5, trailing: 10))
        }
        .padding()
    }
    
}

// MARK: History Extension
extension AIView {
    
    var HistoryPrompts_Fragment: some View {
        
        HStack {
            List( service.promptQueue.elements, id: \.self ) { prompt in
                HStack {
                    Text( prompt )
                    CopyToClipboardButton( value: prompt )
                }
            }
        }
        .border(.gray)
        .padding()

    }
    
}

// MARK: Result Extension
extension AIView {
    
    var Result_Fragment: some View {
        HStack {
            Spacer()
            ScrollView {
                Text( document.text )
                    .font( .system(size: 14.0, design: .monospaced) )
                    .padding()
            }
            Spacer()
        }
        .border(.gray)
        .padding()
    }
    
}

extension AIView {
    /// Presents the current provider in a grouped card over the parent's background.
    /// The button opens the settings sheet; its decorative symbol is hidden from VoiceOver.
    var Settings_Fragment: some View {
        List {
            // Keep the heading and provider together on an adaptive, subdued surface.
            Group {
                HStack {
                    Image(systemName: "sparkles")
                    Text("Select AI Provider")
                        .font(.headline)
                        .accessibilityHidden(true)
                }
                Button {
                    isSettingsPresented = true
                } label: {
                        Text(service.providerSummary)
                            .multilineTextAlignment(.leading)
                }
                .accessibilityIdentifier("ai_provider_summary")
                .accessibilityHint("Opens AI Settings")
            }
            .listRowBackground(Rectangle().fill(.quaternary))
        }
        .listStyle(.insetGrouped)
        // Reveal the parent around the card instead of the default list canvas.
        .scrollContentBackground(.hidden)
        .background(.clear)
    }
}

private struct AISettingsView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var draft: OpenAIObservableService.Settings
    @State private var isKeyHidden = true
    let save: (OpenAIObservableService.Settings) -> Void

    init(settings: OpenAIObservableService.Settings, save: @escaping (OpenAIObservableService.Settings) -> Void) {
        _draft = State(initialValue: settings)
        self.save = save
    }

    var body: some View {
        NavigationStack {
            Form {
                Picker("Provider", selection: $draft.provider) {
                    Text("System").tag(OpenAIObservableService.Provider.system)
                    Text("OpenAI").tag(OpenAIObservableService.Provider.openAI)
                }
                .pickerStyle(.segmented)
                if draft.provider == .system {
                    // The on-device model requires no connection settings.
                    Section {
                            Text("On-device Apple Foundation Model")
                                .font(.title2.weight(.semibold))
                                .multilineTextAlignment(.center)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical)
                    }
                } else {
                    Section("Connection") {
                        VStack(alignment: .leading) {
                            Text("Provider URL")
                            TextField("https://api.openai.com/v1", text: $draft.url).accessibilityLabel("Provider URL")
                                .keyboardType(.URL)
                        }
                        HStack {
                            SecureToggleField("API key (optional)", value: $draft.apiKey, hidden: isKeyHidden)
                            HideToggleButton(hidden: $isKeyHidden)
                                .accessibilityLabel(isKeyHidden ? "Show API key" : "Hide API key")
                        }
                    }
                    Section("Models") {
                        VStack(alignment: .leading) {
                            Text("Vision model")
                            TextField("Model name", text: $draft.visionModel).accessibilityLabel("Vision model")
                        }
                        VStack(alignment: .leading) {
                            Text("Thinking model")
                            TextField("Model name", text: $draft.thinkingModel).accessibilityLabel("Thinking model")
                        }
                    }
                }
            }
            .formStyle(.grouped)
            .textInputAutocapitalization(.never)
            .autocorrectionDisabled()
            .navigationTitle("AI Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                // A custom title keeps the AI symbol leading in the navigation bar.
                ToolbarItem(placement: .principal) {
                    Label("AI Settings", systemImage: "sparkles")
                        .labelStyle(.titleAndIcon)
                        .font(.headline)
                        .accessibilityAddTraits(.isHeader)
                }
                ToolbarItemGroup(placement: .topBarTrailing) {
                    //Button("Cancel", systemImage: "xmark") { dismiss() }
                    //    .labelStyle(.iconOnly)
                    Button("Save", systemImage: "checkmark") {
                        save(draft)
                        dismiss()
                    }
                    .labelStyle(.iconOnly)
                    .disabled(!draft.isValid)
                }
            }
        }
    }
}

#Preview {
    
    
    struct FullScreenModalView: View {
        @Environment(\.dismiss) var dismiss

        var body: some View {
            ZStack {
                Color.primary.edgesIgnoringSafeArea(.all)
                Button("Dismiss Modal") {
                    dismiss()
                }
            }
        }
    }

    struct Item : RawRepresentable {
        
        var rawValue: String
        
        typealias RawValue = String
        
        
    }
    
    return AIView( service: OpenAIObservableService(),
                       document: MermaidObservableDocument(
                            document:.constant(MermaidDocument(text: """
                        @startuml
                        
                        @enduml
                        """)), fileName:"Untitled"),
                       drawingView: {
                            FullScreenModalView()
                        })
            .frame(height: 200)
}
