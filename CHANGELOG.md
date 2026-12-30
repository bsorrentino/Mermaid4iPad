# Mermaid4iPad changelog

Changelog of Mermaid4iPad.

## v2.0.0_1 (2026-12-26)

### Features

-  add DiagramUpdateAgent for update current  Mermaid diagrams ([24f25](https://github.com/bsorrentino/Mermaid4iPad/commit/24f25c7f833639b) bsorrentino)  
-  add use of dynamicProfile ([23639](https://github.com/bsorrentino/Mermaid4iPad/commit/23639dcdb6c6594) bsorrentino)  
-  Add network service to views ([d6ce4](https://github.com/bsorrentino/Mermaid4iPad/commit/d6ce455f811e8cb) bsorrentino)  

### Bug Fixes

-  **documentview**  remove disabled preview when offline ([5372e](https://github.com/bsorrentino/Mermaid4iPad/commit/5372e25ad511925) bsorrentino)  

### Other changes

**Merge branch 'release/2.0.0_1'**


[3c5e8](https://github.com/bsorrentino/Mermaid4iPad/commit/3c5e8a03a33b44c) bsorrentino *2026-12-26 11:32:02*

**Merge branch 'feature/FoundationModel' into develop**


[c50bd](https://github.com/bsorrentino/Mermaid4iPad/commit/c50bd340be325f3) bsorrentino *2026-12-18 10:09:16*

**refactor(MermaidDocumentView+Ace): change diagram preview toggle implementation**

* - Replace NavigationLink with button toggle for diagram preview using full screen cover 

[7738e](https://github.com/bsorrentino/Mermaid4iPad/commit/7738ee80385b588) bsorrentino *2026-01-18 16:58:40*

**Merge branch 'develop'**


[625b2](https://github.com/bsorrentino/Mermaid4iPad/commit/625b29dad6b748e) bsorrentino *2026-01-07 14:11:30*

**refactor(style(MermaidDrawingView)): Disable scroll functionality**

* Update &#x60;MermaidDrawingView&#x60; to disable scrolling by setting &#x60;isScrollEnabled&#x60; to false. 

[b363b](https://github.com/bsorrentino/Mermaid4iPad/commit/b363ba10b27885f) bsorrentino *2025-08-19 14:09:00*

**Merge branch 'main' into develop**


[3406f](https://github.com/bsorrentino/Mermaid4iPad/commit/3406f685cf3335d) bsorrentino *2024-11-12 12:34:49*

**Merge branch 'hotfix/docs'**


[b9412](https://github.com/bsorrentino/Mermaid4iPad/commit/b94124d04d2dab0) bsorrentino *2024-11-12 12:34:45*

**Merge branch 'main' into develop**


[01a33](https://github.com/bsorrentino/Mermaid4iPad/commit/01a338b6c9d5924) bsorrentino *2024-11-07 09:37:54*

**Merge branch 'release/1.0.0_3'**


[281ca](https://github.com/bsorrentino/Mermaid4iPad/commit/281caf4ad122e58) bsorrentino *2024-11-07 09:37:51*

**Merge tag 'v1.0.0' into develop**

* first release 

[08f97](https://github.com/bsorrentino/Mermaid4iPad/commit/08f9786c335a698) bsorrentino *2024-11-02 15:16:22*


## v1.0.0 (2024-11-02)

### Features

-  refine seq diagram translation prompt ([c989d](https://github.com/bsorrentino/Mermaid4iPad/commit/c989d4741836d56) bsorrentino)  
-  update model from "gpt3.5-turbo" to "gpt4o-mini" ([5c5eb](https://github.com/bsorrentino/Mermaid4iPad/commit/5c5eb078bdf48b3) bsorrentino)  
-  enable toggle line feature ([0594d](https://github.com/bsorrentino/Mermaid4iPad/commit/0594dc2cb137c1f) bsorrentino)  
-  connect saving state with document lifecycle ([4afb0](https://github.com/bsorrentino/Mermaid4iPad/commit/4afb00ec1730a44) bsorrentino)  
-  **commons**  update SwiftyACE package ([1696c](https://github.com/bsorrentino/Mermaid4iPad/commit/1696c867c698d76) bsorrentino)  
-  refine "generic diagram prompt" using unit test ([6d88b](https://github.com/bsorrentino/Mermaid4iPad/commit/6d88b0240047718) bsorrentino)  
-  used Channels  in agent executor graph ([38592](https://github.com/bsorrentino/Mermaid4iPad/commit/38592c8c33ce1dd) bsorrentino)  
-  **web**  add support for showing mermaid error ([95040](https://github.com/bsorrentino/Mermaid4iPad/commit/950405fdbeeb39b) bsorrentino)  
-  **web**  add support for showing mermaid error ([5a199](https://github.com/bsorrentino/Mermaid4iPad/commit/5a199dfaa9470ec) bsorrentino)  
-  image to diagram prompt refinement ([24435](https://github.com/bsorrentino/Mermaid4iPad/commit/244358691099cd5) bsorrentino)  
-  enable promp AI ([bd10d](https://github.com/bsorrentino/Mermaid4iPad/commit/bd10d7445e91561) bsorrentino)  
-  enable code line toggle ([beccd](https://github.com/bsorrentino/Mermaid4iPad/commit/beccd52818686b4) bsorrentino)  
-  switch theme programmatically ([d1d7c](https://github.com/bsorrentino/Mermaid4iPad/commit/d1d7c08cd9e36da) bsorrentino)  
-  **mermaid-web**  dynamic theme switching ([ffd03](https://github.com/bsorrentino/Mermaid4iPad/commit/ffd03dcb7caf5aa) bsorrentino)  
-  **webcomponent**  set useMaxWidth=false on all supported diagrams ([3f264](https://github.com/bsorrentino/Mermaid4iPad/commit/3f2649394913796) bsorrentino)  
-  share diagram image ([3e631](https://github.com/bsorrentino/Mermaid4iPad/commit/3e6312f5a5b7bcf) bsorrentino)  
-  add new MermaidPreview  package ([c470d](https://github.com/bsorrentino/Mermaid4iPad/commit/c470d4a61747b34) bsorrentino)  
-  complete mermaid-preview webcomponent ([894eb](https://github.com/bsorrentino/Mermaid4iPad/commit/894eb28bbae197b) bsorrentino)  
-  add new mermaidpreview package to manage web preview ([446a5](https://github.com/bsorrentino/Mermaid4iPad/commit/446a560f5386cb9) bsorrentino)  
-  add SwiftyMonaco package to implement Mermadi code Editor ([da4bd](https://github.com/bsorrentino/Mermaid4iPad/commit/da4bdba44f126a4) bsorrentino)  
-  remove need of orgid ([ad644](https://github.com/bsorrentino/Mermaid4iPad/commit/ad64422e071b2e9) bsorrentino)  
-  save drawing on dismiss ([5b79a](https://github.com/bsorrentino/Mermaid4iPad/commit/5b79a290163709c) bsorrentino)  
-  replace deprecated model gpt-4-vision-preview with gpt-4o ([a2795](https://github.com/bsorrentino/Mermaid4iPad/commit/a2795d8ea194514) bsorrentino)  
-  clear error on prompt editing ([28f55](https://github.com/bsorrentino/Mermaid4iPad/commit/28f55f4cd565de3) bsorrentino)  
-  enable scroll on drawing and disable finger draw when scrolling is enabled ([389c0](https://github.com/bsorrentino/Mermaid4iPad/commit/389c06a7be55a80) bsorrentino)  
-  lock/unlock drawing ([c8ea8](https://github.com/bsorrentino/Mermaid4iPad/commit/c8ea8f664868eb7) bsorrentino)  
-  complete demo using UI test process ([cc8c8](https://github.com/bsorrentino/Mermaid4iPad/commit/cc8c81247ff2be7) bsorrentino)  
-  add accessibilityIdentifier ([da3d5](https://github.com/bsorrentino/Mermaid4iPad/commit/da3d55087262599) bsorrentino)  
-  starting the DEMo using UI Automation ([b711c](https://github.com/bsorrentino/Mermaid4iPad/commit/b711c5570a44052) bsorrentino)  
-  enable drawing demo ([0d430](https://github.com/bsorrentino/Mermaid4iPad/commit/0d4307e99b5433f) bsorrentino)  
-  add new AIAgent workspace package that import externa LangGraph dep ([10344](https://github.com/bsorrentino/Mermaid4iPad/commit/103444b660b59a7) bsorrentino)  
-  add LangGraph workflow to manage image translation ([a2480](https://github.com/bsorrentino/Mermaid4iPad/commit/a248082994673e4) bsorrentino)  
-  add LangGraph implementation as internal package ([b13b5](https://github.com/bsorrentino/Mermaid4iPad/commit/b13b57d8e50512d) bsorrentino)  
-  save drawing ([fc00e](https://github.com/bsorrentino/Mermaid4iPad/commit/fc00eb3624fd59a) bsorrentino)  
-  add usage description to save in photos ([ab894](https://github.com/bsorrentino/Mermaid4iPad/commit/ab89425e66c7826) bsorrentino)  
-  add activity view ([38b9d](https://github.com/bsorrentino/Mermaid4iPad/commit/38b9dea32ffdc4f) bsorrentino)  
-  add load vision prompt from file resource ([7952a](https://github.com/bsorrentino/Mermaid4iPad/commit/7952a95fa5f8065) bsorrentino)  
-  add Errors enum ([b1da2](https://github.com/bsorrentino/Mermaid4iPad/commit/b1da221e5b5b920) bsorrentino)  
-  add activity view ([61e57](https://github.com/bsorrentino/Mermaid4iPad/commit/61e571c377770aa) bsorrentino)  
-  allow initialize new document with a custom text ([d10dd](https://github.com/bsorrentino/Mermaid4iPad/commit/d10ddff13c11328) bsorrentino)  
-  pass fileName to Document Proxy view ([03983](https://github.com/bsorrentino/Mermaid4iPad/commit/03983f5f778cb40) bsorrentino)  
-  add event to manage "generated script from vision api" ([23e33](https://github.com/bsorrentino/Mermaid4iPad/commit/23e330fc7e8b058) bsorrentino)  
-  set default content if document is new ([1aacf](https://github.com/bsorrentino/Mermaid4iPad/commit/1aacf06f0bff20d) bsorrentino)  
-  remove openaikit references ([4183e](https://github.com/bsorrentino/Mermaid4iPad/commit/4183e86e2b77927) bsorrentino)  
-  activate menu on new document ([69f43](https://github.com/bsorrentino/Mermaid4iPad/commit/69f432253f1daa4) bsorrentino)  
-  remove openaikit  in favor of openai ([26b1d](https://github.com/bsorrentino/Mermaid4iPad/commit/26b1d33855e38b4) bsorrentino)  
-  allow check if document is a new or not ([2a242](https://github.com/bsorrentino/Mermaid4iPad/commit/2a242ab2ae1f17d) bsorrentino)  
-  add PKCanvasView support ([ce999](https://github.com/bsorrentino/Mermaid4iPad/commit/ce999056e0a9e17) bsorrentino)  
-  add menu to choose HandDrawn or HandWritten diagram ([392bd](https://github.com/bsorrentino/Mermaid4iPad/commit/392bd5a8f49e965) bsorrentino)  
-  replace deprecated OpenAI model ([a3b16](https://github.com/bsorrentino/Mermaid4iPad/commit/a3b169074f1baf2) bsorrentino)  
-  update ai model ([0d242](https://github.com/bsorrentino/Mermaid4iPad/commit/0d2426236a28275) bsorrentino)  
-  manage the UI refresh on theme changing ([52f6f](https://github.com/bsorrentino/Mermaid4iPad/commit/52f6f6d8befd82e) bsorrentino)  
-  update plantuml snippet ([5826d](https://github.com/bsorrentino/Mermaid4iPad/commit/5826ddd10d6586d) bsorrentino)  
-  add gutter toggle support ([de21d](https://github.com/bsorrentino/Mermaid4iPad/commit/de21dcc519b8ec7) bsorrentino)  
-  add setting bundle ([d3912](https://github.com/bsorrentino/Mermaid4iPad/commit/d3912daf79b253c) bsorrentino)  
-  add settings.bundle ([a35e8](https://github.com/bsorrentino/Mermaid4iPad/commit/a35e8fa7491bfce) bsorrentino)  
-  add sequence snippets ([c3ffc](https://github.com/bsorrentino/Mermaid4iPad/commit/c3ffc74af18b6a2) bsorrentino)  
-  switch ace to plantuml syntax ([71b15](https://github.com/bsorrentino/Mermaid4iPad/commit/71b151d17d6bb4f) bsorrentino)  
-  update ace dist with plantuml syntax support ([fa7a0](https://github.com/bsorrentino/Mermaid4iPad/commit/fa7a015f5e7e619) bsorrentino)  
-  update sample ([3ba14](https://github.com/bsorrentino/Mermaid4iPad/commit/3ba1429f0c174ed) bsorrentino)  
-  add reload event ([10dd3](https://github.com/bsorrentino/Mermaid4iPad/commit/10dd331251de6cc) bsorrentino)  
-  use dot as alias of PlantUML ([4c08b](https://github.com/bsorrentino/Mermaid4iPad/commit/4c08becfda0fda8) bsorrentino)  
-  add navigationDelegate support ([bebfc](https://github.com/bsorrentino/Mermaid4iPad/commit/bebfcbbe9f3ef15) bsorrentino)  
-  add support for dynamic fontSize management ([bdb92](https://github.com/bsorrentino/Mermaid4iPad/commit/bdb9205f9b8fcdd) bsorrentino)  
-  substitute LineEditor with CodeViewer ([cfc66](https://github.com/bsorrentino/Mermaid4iPad/commit/cfc66afcb542a5a) bsorrentino)  
-  starting implement OpenAI extra settings ([b1f57](https://github.com/bsorrentino/Mermaid4iPad/commit/b1f574f69507991) Build Pipeline)  
-  allow input apikey and orgId ([6cf6a](https://github.com/bsorrentino/Mermaid4iPad/commit/6cf6a5690775ca8) bsorrentino)  
-  **AppSecureStorage**  add AppSecureStorage property wrapper ([48d2a](https://github.com/bsorrentino/Mermaid4iPad/commit/48d2a5fe63e7740) bsorrentino)  
-  add app preview video ([690a6](https://github.com/bsorrentino/Mermaid4iPad/commit/690a6b0b53a27ef) Build Pipeline)  
-  integrate new line_editor version ([d53a9](https://github.com/bsorrentino/Mermaid4iPad/commit/d53a9f5b3a97c48) Build Pipeline)  
-  simplify state management ([7a2bf](https://github.com/bsorrentino/Mermaid4iPad/commit/7a2bfec98e5a520) bsorrentino)  
-  integrate new line_editor version ([3667e](https://github.com/bsorrentino/Mermaid4iPad/commit/3667ef66ec516a4) bsorrentino)  
-  add clipboard and orientation management ([2911f](https://github.com/bsorrentino/Mermaid4iPad/commit/2911f42db7fa458) bsorrentino)  
-  update saving logic ([e74f6](https://github.com/bsorrentino/Mermaid4iPad/commit/e74f63fc5ae85de) Build Pipeline)  
-  add clipboard management ([d7a9b](https://github.com/bsorrentino/Mermaid4iPad/commit/d7a9b835f25d702) bsorrentino)  
-  add OpenAI apply/undo ([cefc7](https://github.com/bsorrentino/Mermaid4iPad/commit/cefc76979a1efba) bsorrentino)  
-  first draft OpenAI implementation ([08e8c](https://github.com/bsorrentino/Mermaid4iPad/commit/08e8c92a1e543e0) Build Pipeline)  
-  setup view for OpenAI ([9234e](https://github.com/bsorrentino/Mermaid4iPad/commit/9234ed158d9d31a) Build Pipeline)  
-  **OpenAI.xconfig**  set OpenAI configuration ([63e96](https://github.com/bsorrentino/Mermaid4iPad/commit/63e96f33f08c01c) Build Pipeline)  
-  **repo**  make git secret compliant ([7b511](https://github.com/bsorrentino/Mermaid4iPad/commit/7b511ea6534ffab) bsorrentino)  
-  add support for symbol reference ([f74a6](https://github.com/bsorrentino/Mermaid4iPad/commit/f74a6dcba0e4613) Build Pipeline)  
-  **plantuml_keyboard_data.json**  add new skinparam options ([39fed](https://github.com/bsorrentino/Mermaid4iPad/commit/39fed2e996a93a5) Build Pipeline)  
-  add new symbols on keyboard ([97dec](https://github.com/bsorrentino/Mermaid4iPad/commit/97decc9323f04dc) bsorrentino)  
-  integrate choice key button ([e367d](https://github.com/bsorrentino/Mermaid4iPad/commit/e367db38d227abd) bsorrentino)  
-  **plantuml_keyboard_data.json**  add activate, deactivate, return ([8aa96](https://github.com/bsorrentino/Mermaid4iPad/commit/8aa96d29fab115d) bsorrentino)  
-  **PlantUMLContentView**  update line_editor package ([0cdc3](https://github.com/bsorrentino/Mermaid4iPad/commit/0cdc336e12b22b7) bsorrentino)  
-  **PlantUMLContentView**  add saving state indicator ([a2ac0](https://github.com/bsorrentino/Mermaid4iPad/commit/a2ac033e07e874a) Build Pipeline)  
-  (SwiftUI+Conditional) add conditional view extension ([1f5b8](https://github.com/bsorrentino/Mermaid4iPad/commit/1f5b822dacbebb8) Build Pipeline)  
-  manage auto save document ([e1b9d](https://github.com/bsorrentino/Mermaid4iPad/commit/e1b9d4bccc235c6) bsorrentino)  
-  complete 'Save Custom Keyboard state' feature ([af060](https://github.com/bsorrentino/Mermaid4iPad/commit/af060cd8bbe8d21) bsorrentino)  
-  add support for color button on custom keyboard that opens a color picker ([e9368](https://github.com/bsorrentino/Mermaid4iPad/commit/e93686ee94a86ea) bsorrentino)  
-  **DebounceObject**  add Debounce utility ([7e17e](https://github.com/bsorrentino/Mermaid4iPad/commit/7e17ee05ade68b3) bsorrentino)  
-  start implementation of support for ColorPicker Key in custom keyboard ([f9196](https://github.com/bsorrentino/Mermaid4iPad/commit/f919613f397870d) Build Pipeline)  
-  **changelog**  add support of git-changelog-command-line for generating changelog ([230ae](https://github.com/bsorrentino/Mermaid4iPad/commit/230aefe2c86d148) Build Pipeline)  
-  integrate share diagram image ([faa8a](https://github.com/bsorrentino/Mermaid4iPad/commit/faa8a76bff81715) bsorrentino)  
-  convert View to UIImage ([a2cf3](https://github.com/bsorrentino/Mermaid4iPad/commit/a2cf3acf73eabd8) Build Pipeline)  
-  add Share popup management ([34d88](https://github.com/bsorrentino/Mermaid4iPad/commit/34d88d0445a1e38) Build Pipeline)  
-  **ContentView**  update scale_to_fit appearance ([d39bd](https://github.com/bsorrentino/Mermaid4iPad/commit/d39bd483d8f524b) bsorrentino)  
-  add appstore screenshots ([29d14](https://github.com/bsorrentino/Mermaid4iPad/commit/29d14c9f8b57a8d) Build Pipeline)  
-  **PlantUMLDiagramView**  add support for CachedAsyncImage in diagram view ([f9c2c](https://github.com/bsorrentino/Mermaid4iPad/commit/f9c2c6f1d1930c7) bsorrentino)  
-  support of device orientation ([d1168](https://github.com/bsorrentino/Mermaid4iPad/commit/d11680ce4149caf) bsorrentino)  
-  make editor & diagram mutually exclusive ([33f94](https://github.com/bsorrentino/Mermaid4iPad/commit/33f940ecede7282) Build Pipeline)  
-  integrate toggle line number ([752bb](https://github.com/bsorrentino/Mermaid4iPad/commit/752bb91848b68e4) Build Pipeline)  
-  increase / decrease font ([e064f](https://github.com/bsorrentino/Mermaid4iPad/commit/e064f01e1d724f3) bsorrentino)  
-  add divider ([7e12f](https://github.com/bsorrentino/Mermaid4iPad/commit/7e12f86718a3644) Build Pipeline)  
-  add json support ([04e2a](https://github.com/bsorrentino/Mermaid4iPad/commit/04e2afd82708103) bsorrentino)  
-  add localisation support ([602d8](https://github.com/bsorrentino/Mermaid4iPad/commit/602d8715144e49f) bsorrentino)  
-  integrated line_editor package ([717cc](https://github.com/bsorrentino/Mermaid4iPad/commit/717cc7ceabab2d5) bsorrentino)  
-  integrate LineEditorView from line_editor branch ([ca167](https://github.com/bsorrentino/Mermaid4iPad/commit/ca16700c6408fa3) bsorrentino)  
-  add new sequence symbol ([460eb](https://github.com/bsorrentino/Mermaid4iPad/commit/460eb949e88ec93) bsorrentino)  
-  propagate showingCustomKeybiard state ([5e184](https://github.com/bsorrentino/Mermaid4iPad/commit/5e1840cc7469007) bsorrentino)  
-  add - toggle editor visibility, toggle preview visibility, scale image to fit ([e2648](https://github.com/bsorrentino/Mermaid4iPad/commit/e2648ec0917f8be) bsorrentino)  
-  add result builder ([f674d](https://github.com/bsorrentino/Mermaid4iPad/commit/f674d7e3580ecec) bsorrentino)  
-  add deployment diagram symbols ([7679a](https://github.com/bsorrentino/Mermaid4iPad/commit/7679a32bbbe399f) bsorrentino)  
-  logging ([7e410](https://github.com/bsorrentino/Mermaid4iPad/commit/7e410d388a4571b) bsorrentino)  
-  add tabview on custom keyboard ([a4e38](https://github.com/bsorrentino/Mermaid4iPad/commit/a4e38b4c40ea902) bsorrentino)  
-  dismiss custom keyboard after press key ([f0f04](https://github.com/bsorrentino/Mermaid4iPad/commit/f0f0456ae49b6cb) bsorrentino)  
-  set minimum custom keyboard height ([68c09](https://github.com/bsorrentino/Mermaid4iPad/commit/68c0910db65bbbb) bsorrentino)  
-  addBelow / addAbove on top of keyboard ([78c5d](https://github.com/bsorrentino/Mermaid4iPad/commit/78c5d07c2acd1dd) bsorrentino)  
-  manage keyboard avoidance ([9428d](https://github.com/bsorrentino/Mermaid4iPad/commit/9428de398f8f6df) bsorrentino)  
-  draft implementation with UIViewRepresentable ([c3f63](https://github.com/bsorrentino/Mermaid4iPad/commit/c3f63a55035dc65) bsorrentino)  
-  add UIViewRepresentable(PlantUMLTextFieldWithCustomKeyboard) for managing inputView ([beb3a](https://github.com/bsorrentino/Mermaid4iPad/commit/beb3a38b32007aa) bsorrentino)  
-  add show custom keyboard on top of standard keyboard ([2b2b1](https://github.com/bsorrentino/Mermaid4iPad/commit/2b2b1bff53275d1) bsorrentino)  
-  **CustomKeyboardObject**  reduce height of custom keyboard avoiding hide standard keyboard topper ([695fc](https://github.com/bsorrentino/Mermaid4iPad/commit/695fc0a7e95542f) bsorrentino)  
-  **PlantUMLScript**  set CustomStringConvertible ([4063a](https://github.com/bsorrentino/Mermaid4iPad/commit/4063a47b34b923f) bsorrentino)  
-  set text field 'asciiCapableNumberPad' ([0faa2](https://github.com/bsorrentino/Mermaid4iPad/commit/0faa27534e7e795) bsorrentino)  
-  implement multiline command  - #2 ([1c8d4](https://github.com/bsorrentino/Mermaid4iPad/commit/1c8d48a710692b6) bsorrentino)  
-  custom keyboard refinements ([a3cbe](https://github.com/bsorrentino/Mermaid4iPad/commit/a3cbe78465471db) bsorrentino)  
-  add convenience init ([80fa9](https://github.com/bsorrentino/Mermaid4iPad/commit/80fa94d7da30703) bsorrentino)  
-  integrate use case to show a custom keyboard  - #1 ([e8a80](https://github.com/bsorrentino/Mermaid4iPad/commit/e8a80f951820e96) bsorrentino)  
-  integrate use case to show a custom keyboard ([a6e9c](https://github.com/bsorrentino/Mermaid4iPad/commit/a6e9c2f038e8478) bsorrentino)  
-  add PlantUMLKeyboard local package ([0f3a4](https://github.com/bsorrentino/Mermaid4iPad/commit/0f3a449195f3cd3) bsorrentino)  
-  add context menu ([329e8](https://github.com/bsorrentino/Mermaid4iPad/commit/329e835f228b857) bsorrentino)  

### Bug Fixes

-  pass user selected model to langgraph ([4f2e6](https://github.com/bsorrentino/Mermaid4iPad/commit/4f2e66199e5a336) bsorrentino)  
-  set the mermaid UTType ([45bdd](https://github.com/bsorrentino/Mermaid4iPad/commit/45bdd76293fcc51) bsorrentino)  
-  **mermaid-web**  update distribution ([5d8dd](https://github.com/bsorrentino/Mermaid4iPad/commit/5d8dd65543a8b26) bsorrentino)  
-  **mermaid-web**  set svg height = to parent height ([e88c4](https://github.com/bsorrentino/Mermaid4iPad/commit/e88c499d6524f22) bsorrentino)  
-  **AgentExecutor**  force usage of gpt4o ([a3df8](https://github.com/bsorrentino/Mermaid4iPad/commit/a3df861c22d39ea) bsorrentino)  
-  **AgentExecutor**  prompt refinement ([b15cc](https://github.com/bsorrentino/Mermaid4iPad/commit/b15cc89d669efba) bsorrentino)  
-  PKToolPicker lifecycle ([e2ec0](https://github.com/bsorrentino/Mermaid4iPad/commit/e2ec080f04e13e9) bsorrentino)  
-  resume after OpenAI error ([acf56](https://github.com/bsorrentino/Mermaid4iPad/commit/acf56ab58c66097) bsorrentino)  
-  manage update editor content ([9e736](https://github.com/bsorrentino/Mermaid4iPad/commit/9e736ecd9c16e39) bsorrentino)  
-  restore index.html ([f818c](https://github.com/bsorrentino/Mermaid4iPad/commit/f818cc9ee700a64) bsorrentino)  
-  set real version ([023b9](https://github.com/bsorrentino/Mermaid4iPad/commit/023b95cae90d385) Build Pipeline)  
-  update editor / diagram view ([b2bc6](https://github.com/bsorrentino/Mermaid4iPad/commit/b2bc6c131182181) bsorrentino)  
-  redraw view ([03774](https://github.com/bsorrentino/Mermaid4iPad/commit/03774a3a7138bbf) bsorrentino)  
-  **PlantUMLKeyboard**  dark mode support ([5922a](https://github.com/bsorrentino/Mermaid4iPad/commit/5922a0ae445c34a) Build Pipeline)  
-  **PlantUMLKeyboard**  add 'LineEditor' dependency ([39219](https://github.com/bsorrentino/Mermaid4iPad/commit/39219cd870d17fc) Build Pipeline)  
-  **changelog.mustache**  fix repository url ([1cb37](https://github.com/bsorrentino/Mermaid4iPad/commit/1cb371a60989ec1) Build Pipeline)  
-  remove iPhone from supported device ([84c4e](https://github.com/bsorrentino/Mermaid4iPad/commit/84c4e5cbee52c81) Build Pipeline)  
-  **keyboard**  onHide button within HStack ([99291](https://github.com/bsorrentino/Mermaid4iPad/commit/9929124a1dbf68f) Build Pipeline)  
-  set custom UTType ([66b1b](https://github.com/bsorrentino/Mermaid4iPad/commit/66b1bbf4f49fa44) Build Pipeline)  
-  revert Symbol implementation ([c2983](https://github.com/bsorrentino/Mermaid4iPad/commit/c29838f40f91d21) bsorrentino)  
-  keep safe update the characters ([92446](https://github.com/bsorrentino/Mermaid4iPad/commit/92446ea9e52c05e) bsorrentino)  
-  show custom keyboard over standard one - #3 #4 ([ed1f8](https://github.com/bsorrentino/Mermaid4iPad/commit/ed1f8c1e598f871) bsorrentino)  

### Other changes

**Merge branch 'release/1.0.0'**


[013c2](https://github.com/bsorrentino/Mermaid4iPad/commit/013c23de382cd70) bsorrentino *2024-11-02 15:16:06*

**Merge remote-tracking branch 'origin/main'**


[d7c88](https://github.com/bsorrentino/Mermaid4iPad/commit/d7c88e1409c7fa6) bsorrentino *2024-07-24 14:46:43*

**Initial commit**


[dfb0f](https://github.com/bsorrentino/Mermaid4iPad/commit/dfb0f1fe1211650) bsorrentino *2024-07-24 14:34:21*

**Merge branch 'main' into develop**


[cd188](https://github.com/bsorrentino/Mermaid4iPad/commit/cd188a3caa3a9f3) bsorrentino *2024-07-03 17:56:15*

**Merge branch 'hotfix/docs'**


[d7b6b](https://github.com/bsorrentino/Mermaid4iPad/commit/d7b6bb2203025f5) bsorrentino *2024-07-03 17:56:13*

**Merge tag 'v3.1.0_2' into develop**

* new release 

[0ebe0](https://github.com/bsorrentino/Mermaid4iPad/commit/0ebe05ee67a059e) bsorrentino *2024-07-03 17:53:35*

**Merge branch 'release/3.1.0_2'**


[0ea29](https://github.com/bsorrentino/Mermaid4iPad/commit/0ea294d494377e2) bsorrentino *2024-07-03 17:53:24*

**Merge tag 'v3.1.0_1' into develop**

* new beta release 

[b2f59](https://github.com/bsorrentino/Mermaid4iPad/commit/b2f59758bcd2381) bsorrentino *2024-07-01 14:55:20*

**Merge branch 'release/3.1.0_1'**


[44762](https://github.com/bsorrentino/Mermaid4iPad/commit/447623e2dc01d1f) bsorrentino *2024-07-01 14:54:57*

**Merge tag 'v3.0.0_1' into develop**

* new release 

[7b939](https://github.com/bsorrentino/Mermaid4iPad/commit/7b9396a31c76b4e) bsorrentino *2024-03-29 09:33:11*

**Merge branch 'release/3.0.0_1'**


[c6faf](https://github.com/bsorrentino/Mermaid4iPad/commit/c6faf43d0ec5aef) bsorrentino *2024-03-29 09:33:01*

**Merge branch 'feature/demo_uiautomation' into develop**


[7a21f](https://github.com/bsorrentino/Mermaid4iPad/commit/7a21f5a30712eb6) bsorrentino *2024-03-24 09:48:14*

**Merge branch 'feature/uiautomation_replay_draw' into develop**


[817df](https://github.com/bsorrentino/Mermaid4iPad/commit/817df130202a370) bsorrentino *2024-03-23 13:39:38*

**Merge branch 'feature/improve_navigation' into develop**


[d40f3](https://github.com/bsorrentino/Mermaid4iPad/commit/d40f3d1e4b95090) bsorrentino *2024-03-20 19:24:35*

**Merge branch 'feature/use_lang_graph' into develop**


[39065](https://github.com/bsorrentino/Mermaid4iPad/commit/39065da91f11dc6) bsorrentino *2024-03-12 19:25:13*

**Merge branch 'feature/save_drawing#26' into develop**


[507b5](https://github.com/bsorrentino/Mermaid4iPad/commit/507b56d2dd99a1f) bsorrentino *2024-03-07 19:59:36*

**Merge branch 'feature/vision_#25' into develop**


[69549](https://github.com/bsorrentino/Mermaid4iPad/commit/69549121cf05daa) bsorrentino *2023-12-31 16:16:22*

**Merge branch 'main' into develop**


[6fe19](https://github.com/bsorrentino/Mermaid4iPad/commit/6fe19b9b493f63e) bsorrentino *2023-09-12 16:26:30*

**Merge branch 'hotfix/changelog'**


[c8646](https://github.com/bsorrentino/Mermaid4iPad/commit/c86462fe54f028d) bsorrentino *2023-09-12 16:26:28*

**Merge tag 'v2.1.0_1' into develop**

* new release 

[53569](https://github.com/bsorrentino/Mermaid4iPad/commit/53569b4d9b565f5) bsorrentino *2023-09-12 16:25:29*

**Merge branch 'release/2.1.0_1'**


[aeb29](https://github.com/bsorrentino/Mermaid4iPad/commit/aeb2902de60035c) bsorrentino *2023-09-12 15:51:30*

**Merge branch 'feature/remove_deprecation#24' into develop**


[e9b20](https://github.com/bsorrentino/Mermaid4iPad/commit/e9b20c888a91557) bsorrentino *2023-09-12 15:13:06*

**Merge branch 'main' into develop**


[3e87f](https://github.com/bsorrentino/Mermaid4iPad/commit/3e87fffedc5b5ef) bsorrentino *2023-09-03 14:18:11*

**Merge branch 'hotfix/changelog'**


[674b6](https://github.com/bsorrentino/Mermaid4iPad/commit/674b6d7476ef8b1) bsorrentino *2023-09-03 14:18:09*

**Merge tag 'v2.0.0_5' into develop**

* new release 

[f6131](https://github.com/bsorrentino/Mermaid4iPad/commit/f6131913141e9b7) bsorrentino *2023-09-03 14:06:54*

**Merge branch 'release/2.0.0_5'**


[03263](https://github.com/bsorrentino/Mermaid4iPad/commit/03263cd9bc0b75a) bsorrentino *2023-09-03 14:06:45*

**Merge tag 'v2.0.0_4' into develop**

* new release 

[539ba](https://github.com/bsorrentino/Mermaid4iPad/commit/539bac57bce9c70) bsorrentino *2023-08-28 16:15:17*

**Merge branch 'release/2.0.0_4'**


[21cc4](https://github.com/bsorrentino/Mermaid4iPad/commit/21cc483790596be) bsorrentino *2023-08-28 16:15:07*

**Merge tag 'v2.0.0_3' into develop**

* new release 

[2d80c](https://github.com/bsorrentino/Mermaid4iPad/commit/2d80c5ac78fc293) bsorrentino *2023-08-27 16:44:58*

**Merge branch 'release/2.0.0_3'**


[16c80](https://github.com/bsorrentino/Mermaid4iPad/commit/16c80450b950580) bsorrentino *2023-08-27 16:44:50*

**Merge branch 'feature/settings_#23' into develop**


[7f2c0](https://github.com/bsorrentino/Mermaid4iPad/commit/7f2c0e6f87c16c7) bsorrentino *2023-08-27 16:44:21*

**Merge tag 'v2.0.0_2' into develop**

* new release 

[a9073](https://github.com/bsorrentino/Mermaid4iPad/commit/a907375f0230ac6) bsorrentino *2023-08-26 16:50:36*

**Merge branch 'release/2.0.0_2'**


[2575b](https://github.com/bsorrentino/Mermaid4iPad/commit/2575be19812c6b1) bsorrentino *2023-08-26 16:50:29*

**Merge branch 'feature/texteditor_issue22' into develop**


[eda23](https://github.com/bsorrentino/Mermaid4iPad/commit/eda2333721010f8) bsorrentino *2023-08-25 15:25:52*

**Merge branch 'main' into develop**


[60d84](https://github.com/bsorrentino/Mermaid4iPad/commit/60d841c9ea499f8) bsorrentino *2023-07-11 10:54:22*

**Merge branch 'hotfix/changelog'**


[50f1b](https://github.com/bsorrentino/Mermaid4iPad/commit/50f1b58aac0420c) bsorrentino *2023-07-11 10:54:20*

**Merge tag 'v1.4.1_1' into develop**

* new release 

[28e76](https://github.com/bsorrentino/Mermaid4iPad/commit/28e76f1351c0836) bsorrentino *2023-07-11 10:49:53*

**Merge branch 'release/1.4.1_1'**


[62880](https://github.com/bsorrentino/Mermaid4iPad/commit/628801e4a2acf59) bsorrentino *2023-07-11 10:49:43*

**Merge branch 'feature/issue20' into develop**


[d6c21](https://github.com/bsorrentino/Mermaid4iPad/commit/d6c2194dd87b097) bsorrentino *2023-07-10 17:16:51*

**feat(PlantUML+OpenAI.swift): input model**

* enable choosing of OpenAI model and save as preference 
* issue #20 

[56e5e](https://github.com/bsorrentino/Mermaid4iPad/commit/56e5e5c57f49e0e) bsorrentino *2023-07-10 17:16:02*

**Merge branch 'main' into develop**


[1f417](https://github.com/bsorrentino/Mermaid4iPad/commit/1f4172f7bc74d6b) bsorrentino *2023-05-25 20:42:35*

**Merge branch 'hotfix/changelog'**


[793a3](https://github.com/bsorrentino/Mermaid4iPad/commit/793a3fbcda3222a) bsorrentino *2023-05-25 20:42:33*

**Merge tag 'v1.4.0_4' into develop**

* new release with AI 

[d084b](https://github.com/bsorrentino/Mermaid4iPad/commit/d084bb0d28df0ba) bsorrentino *2023-05-25 20:25:54*

**Merge branch 'release/1.4.0_4'**


[4d511](https://github.com/bsorrentino/Mermaid4iPad/commit/4d5114d6044b07f) bsorrentino *2023-05-25 20:25:42*

**feat(PlantUML+OpenAI.swift): set focus on prompt after set credential**


[1046e](https://github.com/bsorrentino/Mermaid4iPad/commit/1046eda52a53ea3) bsorrentino *2023-05-24 18:08:28*

**Merge remote-tracking branch 'origin/develop' into develop**


[b3826](https://github.com/bsorrentino/Mermaid4iPad/commit/b3826adcd580879) Build Pipeline *2023-05-24 14:59:19*

**fix(PlantUML+OpenAI.swift): update state management**

* fix state management related to credentials validity 

[30288](https://github.com/bsorrentino/Mermaid4iPad/commit/3028836b6ca5071) Build Pipeline *2023-05-24 14:58:44*

**refactor(PlantUML+OpenAI.swift): remove binding compliance**

* refactor code because removing binding compliance of @AppSecureStorage 

[1f1eb](https://github.com/bsorrentino/Mermaid4iPad/commit/1f1eb7fa167aecf) Build Pipeline *2023-05-24 08:24:31*

**test generic update**


[b2059](https://github.com/bsorrentino/Mermaid4iPad/commit/b20590fd9216de9) bsorrentino *2023-05-20 21:23:33*

**feat(PlantUML+OpenAI.swift): manage secrets state**

* disable buttons id OpenAI credentials are empty 

[ae348](https://github.com/bsorrentino/Mermaid4iPad/commit/ae34889bcf2d955) bsorrentino *2023-05-19 20:48:10*

**feat(PlantUML+OpenAI.swift): read secrets**

* read secrets first from config  and then from keychain 

[9d86f](https://github.com/bsorrentino/Mermaid4iPad/commit/9d86fb30331b941) bsorrentino *2023-05-18 22:04:13*

**Merge branch 'feature/issue18' into develop**


[af4d2](https://github.com/bsorrentino/Mermaid4iPad/commit/af4d2cb23d58a36) bsorrentino *2023-05-13 15:09:11*

**Merge branch 'develop' into feature/issue18**


[8b7fd](https://github.com/bsorrentino/Mermaid4iPad/commit/8b7fd0af1cafb67) bsorrentino *2023-05-13 14:55:08*

**Merge tag 'v1.3.3_2' into develop**

* new release 

[9ed2e](https://github.com/bsorrentino/Mermaid4iPad/commit/9ed2e2efe2fe540) bsorrentino *2023-04-15 17:50:24*

**Merge branch 'release/1.3.3_2'**


[b83de](https://github.com/bsorrentino/Mermaid4iPad/commit/b83dee4d0f26614) bsorrentino *2023-04-15 17:50:14*

**Merge tag 'v1.3.3' into develop**

* new release 

[53b7e](https://github.com/bsorrentino/Mermaid4iPad/commit/53b7e288fdd7aa9) Build Pipeline *2023-04-12 16:16:45*

**Merge branch 'release/1.3.3'**


[7a9ba](https://github.com/bsorrentino/Mermaid4iPad/commit/7a9baac10961773) Build Pipeline *2023-04-12 16:16:35*

**feat(PlantUML+OpenAI.swift): refine OpenAI clipboard management**

* #18 

[6b2fe](https://github.com/bsorrentino/Mermaid4iPad/commit/6b2fea868b3079e) Build Pipeline *2023-04-03 15:27:17*

**feat(PlantUML+OpenAI.swift): add clear k LILOQueue**


[2b30d](https://github.com/bsorrentino/Mermaid4iPad/commit/2b30ddcdf973c94) bsorrentino *2023-04-01 22:29:15*

**feat(Window+Utils): add function getFirstScene()**


[a6985](https://github.com/bsorrentino/Mermaid4iPad/commit/a69858ec0720067) bsorrentino *2023-04-01 18:37:23*

**Merge branch 'main' into develop**


[aaec2](https://github.com/bsorrentino/Mermaid4iPad/commit/aaec287253ea92d) Build Pipeline *2023-03-14 10:35:08*

**Merge branch 'hotfix/doc'**


[290b6](https://github.com/bsorrentino/Mermaid4iPad/commit/290b65d7b535bb2) Build Pipeline *2023-03-14 10:35:05*

**Merge branch 'main' into develop**


[4783a](https://github.com/bsorrentino/Mermaid4iPad/commit/4783a7f1305b425) bsorrentino *2023-03-13 19:43:29*

**Merge branch 'hotfix/screenshot'**


[067f5](https://github.com/bsorrentino/Mermaid4iPad/commit/067f5bcf812263a) bsorrentino *2023-03-13 19:43:27*

**Merge tag 'v1.3.2' into develop**

* new release 

[c6abd](https://github.com/bsorrentino/Mermaid4iPad/commit/c6abdf99fb05718) Build Pipeline *2023-03-13 17:24:55*

**Merge branch 'release/1.3.2'**


[863af](https://github.com/bsorrentino/Mermaid4iPad/commit/863af067889f4eb) Build Pipeline *2023-03-13 17:24:44*

**fix(PlantUMLKeyboard+Choice.swift): choice label**


[5dad7](https://github.com/bsorrentino/Mermaid4iPad/commit/5dad7eff828e4d3) Build Pipeline *2023-03-13 17:24:31*

**refactor(PlantUMLKeyboard+Color.swift) implement ColorKeyButton using View**

* Replace  ColorKeyButton UIViewRepresentable  implementation with pure SwiftUI 

[572e8](https://github.com/bsorrentino/Mermaid4iPad/commit/572e88e95ce8ec2) bsorrentino *2023-03-12 19:38:28*

**Merge branch 'feature/issue15' into develop**


[1721a](https://github.com/bsorrentino/Mermaid4iPad/commit/1721a9ab40bdd6b) bsorrentino *2023-03-12 18:36:20*

**feat(PlantUMLKeyboard+Choice.swift) complete implementation**

* #15 

[08c6d](https://github.com/bsorrentino/Mermaid4iPad/commit/08c6dfbc15a78c7) bsorrentino *2023-03-12 18:35:47*

**feat(PlantUMLKeyboard+Choices.swift): present choice sheet**

* present choice sheet on to of root view controller 
* #15 

[9f44b](https://github.com/bsorrentino/Mermaid4iPad/commit/9f44b2a13d66a15) bsorrentino *2023-03-12 16:18:54*

**refactor(PlantUMLKeyboard+Color.swift): update code formatting**


[f6048](https://github.com/bsorrentino/Mermaid4iPad/commit/f6048fa6e8bb24b) bsorrentino *2023-03-12 16:17:49*

**reactor(SwiftUI+Conditional.swift): move to keyboard package**


[1919e](https://github.com/bsorrentino/Mermaid4iPad/commit/1919e67478b045e) bsorrentino *2023-03-12 16:17:05*

**feat(PlantUMLKeyboard+Choices.swift): setup Choice Key Button class**

* #15 

[eb1fd](https://github.com/bsorrentino/Mermaid4iPad/commit/eb1fd39ee76e062) bsorrentino *2023-03-11 19:35:13*

**Merge branch 'bugfix/issue13' into develop**


[cc689](https://github.com/bsorrentino/Mermaid4iPad/commit/cc6899d33e6ce2d) Build Pipeline *2023-01-26 16:17:32*

**Merge branch 'main' into develop**


[1a336](https://github.com/bsorrentino/Mermaid4iPad/commit/1a336118b6cfa81) Build Pipeline *2023-01-24 18:31:19*

**Merge branch 'hotfix/changelog'**


[4efd8](https://github.com/bsorrentino/Mermaid4iPad/commit/4efd84ee0889b40) Build Pipeline *2023-01-24 18:31:17*

**Merge tag 'v1.1.2' into develop**

* new release 

[8f4ba](https://github.com/bsorrentino/Mermaid4iPad/commit/8f4ba5101cdca3d) Build Pipeline *2023-01-24 10:08:07*

**Merge branch 'release/1.1.2'**


[cb7bd](https://github.com/bsorrentino/Mermaid4iPad/commit/cb7bd36f6f31e5f) Build Pipeline *2023-01-24 10:07:56*

**Merge branch 'feature/issue11' into develop**


[ff6d7](https://github.com/bsorrentino/Mermaid4iPad/commit/ff6d7910d8d59dd) bsorrentino *2023-01-17 17:28:27*

**Merge remote-tracking branch 'origin/main'**


[6ea65](https://github.com/bsorrentino/Mermaid4iPad/commit/6ea65d20f163c3b) Build Pipeline *2023-01-16 17:09:10*

**Merge branch 'feature/issue7' into develop**


[82e87](https://github.com/bsorrentino/Mermaid4iPad/commit/82e877b1f7f4481) bsorrentino *2023-01-09 16:29:00*

**Merge branch 'feature/issue12' into develop**


[20512](https://github.com/bsorrentino/Mermaid4iPad/commit/20512dd7b1ef47a) bsorrentino *2023-01-07 13:53:14*

**Merge tag 'v1.0.14' into develop**

* new release 

[19d3b](https://github.com/bsorrentino/Mermaid4iPad/commit/19d3bbc1041ecbf) Build Pipeline *2023-01-03 11:51:30*

**Merge branch 'release/1.0.14'**


[b92cd](https://github.com/bsorrentino/Mermaid4iPad/commit/b92cd5f9f8b557e) Build Pipeline *2023-01-03 11:51:22*

**Merge branch 'feature/issue6' into develop**


[7a128](https://github.com/bsorrentino/Mermaid4iPad/commit/7a128557adc8b95) bsorrentino *2022-12-25 21:39:49*

**Merge remote-tracking branch 'origin/develop' into develop**


[65979](https://github.com/bsorrentino/Mermaid4iPad/commit/659798f42586687) bsorrentino *2022-11-28 18:53:49*

**Merge remote-tracking branch 'refs/remotes/origin/develop'**


[1ac26](https://github.com/bsorrentino/Mermaid4iPad/commit/1ac2684fdd6472c) bsorrentino *2022-11-04 16:23:45*

**Merge branch 'feature/line_editor_integration' into develop**


[cc2f4](https://github.com/bsorrentino/Mermaid4iPad/commit/cc2f4bebbb0b412) bsorrentino *2022-10-20 16:20:18*

**Merge branch 'feature/inputview' into develop**


[5bdaa](https://github.com/bsorrentino/Mermaid4iPad/commit/5bdaa67c0cce55b) bsorrentino *2022-09-23 08:56:28*

**merge from develop**


[f6720](https://github.com/bsorrentino/Mermaid4iPad/commit/f6720b094715146) bsorrentino *2022-09-12 13:30:34*

**Merge branch 'feature/issue1' into develop**


[0c11a](https://github.com/bsorrentino/Mermaid4iPad/commit/0c11a58e12e77a8) bsorrentino *2022-09-11 11:20:52*

**add support for images within keyboard**


[961a3](https://github.com/bsorrentino/Mermaid4iPad/commit/961a329e9243e0f) bsorrentino *2022-09-11 11:20:31*

**add getFirstTextFieldResponder()**


[42679](https://github.com/bsorrentino/Mermaid4iPad/commit/4267991482fe8ee) bsorrentino *2022-09-10 16:21:16*

**fix typos**


[87885](https://github.com/bsorrentino/Mermaid4iPad/commit/8788538fe358ceb) Build Pipeline *2022-09-10 11:22:19*

**update ignore**


[cdcf7](https://github.com/bsorrentino/Mermaid4iPad/commit/cdcf77cecb3848b) Build Pipeline *2022-09-10 11:11:11*

**hide custom keyboard**


[c5e57](https://github.com/bsorrentino/Mermaid4iPad/commit/c5e5760629e7f35) bsorrentino *2022-09-09 15:30:35*

**remove emoji keyboard project sample**


[acd93](https://github.com/bsorrentino/Mermaid4iPad/commit/acd938a9e2c5e6d) bsorrentino *2022-09-07 15:49:43*

**update project layout**


[b9200](https://github.com/bsorrentino/Mermaid4iPad/commit/b9200b82a436753) bsorrentino *2022-09-07 15:48:53*

**rename preview class**


[d9c0c](https://github.com/bsorrentino/Mermaid4iPad/commit/d9c0c193e5dbdfa) Build Pipeline *2022-09-04 09:04:05*

**add emoji keyboard sample**


[26ca7](https://github.com/bsorrentino/Mermaid4iPad/commit/26ca791c6f65ffd) bsorrentino *2022-08-10 13:19:03*

**add emoji keyboard sample project**


[5ba55](https://github.com/bsorrentino/Mermaid4iPad/commit/5ba55e87d4f37e2) bsorrentino *2022-08-10 13:13:51*

**add a default line in PlantUMLDocument**


[cd2d5](https://github.com/bsorrentino/Mermaid4iPad/commit/cd2d5ed588cc598) bsorrentino *2022-08-07 10:58:32*

**add embedded preview**


[4448c](https://github.com/bsorrentino/Mermaid4iPad/commit/4448cdc699587c5) bsorrentino *2022-08-04 16:24:19*

**set    autocapitalization  and .font on PlantUMLTextField**


[029dd](https://github.com/bsorrentino/Mermaid4iPad/commit/029dd791eada3c1) bsorrentino *2022-08-03 18:13:38*

**update readme**


[2e9cb](https://github.com/bsorrentino/Mermaid4iPad/commit/2e9cb0490e84f68) bsorrentino *2022-08-03 16:47:42*

**Merge remote-tracking branch 'origin/main'**


[d5cc6](https://github.com/bsorrentino/Mermaid4iPad/commit/d5cc613663280be) bsorrentino *2022-08-03 16:28:43*

**Initial commit**


[7a216](https://github.com/bsorrentino/Mermaid4iPad/commit/7a2161bb51a3aeb) bsorrentino *2022-08-03 16:27:03*

**complete implementation with preview in the browser**


[a625b](https://github.com/bsorrentino/Mermaid4iPad/commit/a625be31acb595a) bsorrentino *2022-08-03 16:22:35*

**setup**


[ac89b](https://github.com/bsorrentino/Mermaid4iPad/commit/ac89b98a1e3a786) bsorrentino *2022-08-02 13:26:43*

**Initial Commit**


[47a07](https://github.com/bsorrentino/Mermaid4iPad/commit/47a0706be6934f3) bsorrentino *2022-08-01 17:51:16*


