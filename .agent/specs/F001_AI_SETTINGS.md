# F001 - Rethink the AI Settings configuration

## Description - AI IS

Currently the App use for AI Settings the `PreferenceSpecifiers` where there is the following configuration:

```xml
		<dict>
			<key>Title</key>
			<string>AI</string>
			<key>Type</key>
			<string>PSGroupSpecifier</string>
		</dict>
		<dict>
			<key>DefaultValue</key>
			<string>gpt-3.5-turbo</string>
			<key>Key</key>
			<string>openaiModel</string>
			<key>Title</key>
			<string>Prompt Model</string>
			<key>Titles</key>
			<array>
				<string>gpt-4o-mini</string>
				<string>gpt-3.5-turbo</string>
			</array>
			<key>Type</key>
			<string>PSMultiValueSpecifier</string>
			<key>Values</key>
			<array>
				<string>gpt-3.5-turbo</string>
				<string>gpt-4</string>
			</array>
		</dict>
		<dict>
			<key>DefaultValue</key>
			<string>gpt-4o</string>
			<key>Key</key>
			<string>visionModel</string>
			<key>Title</key>
			<string>Vision Model</string>
			<key>Titles</key>
			<array>
				<string>gpt-4o</string>
			</array>
			<key>Type</key>
			<string>PSMultiValueSpecifier</string>
			<key>Values</key>
			<array>
				<string>gpt-4o</string>
			</array>
		</dict>

```

Now you can select only `OpenAI` models with `vision` and `thinking` capabilities.

## Description - TO BE

I want tha AI Settings will be moved in app settings view rather than using `PreferenceSpecifiers`.
The application already provide a settings view `Settings_Fragment` in `OpenAIView` source file, where users can configure just the OPENAI_API_KEY. Now I want that this view will be replace by a new Settings view this view will be replaced by the custom AI Settings view.
Instead to present such view when user touches settings the App must present a custom AI Settings view as modal sheet.

### Settings View requirements

- The AI Settings view must be presented as a modal sheet when the user touches the settings option.
- The view should allow users to configure the kind of AI provider and choice must be bewtween `System` (that mean using the device's built-in AI capabilities) and `OpenAI` (that means every OpenAI compatible API).
- Only and only if the user choose `OpenAI` The view should allow users to configure:
  - The provider URL (by deault `https://api.openai.com/v1`) - Mandatory
  - The `OPENAI_API_KEY` as procteded/hidden input - Optional (can be left empty if not needed like when using a local inference engine like Ollama)
  - AI models for both `vision` (by default gpt-6-sol) and `thinking` (by default gpt-6-astra) capabilities.
- The view should replace the existing `Settings_Fragment` in the `OpenAIView` source file.
- The view should provide a user-friendly (similar to build-in settings view) interface for selecting AI preferences.
- The view should persist the selected settings appropriately within the application preferences, reuse the existing preference storage mechanism.


