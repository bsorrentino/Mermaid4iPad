# F002 - AI Settings configuration refinements

## Description

After apply the instruction in [F001 - Rethink the AI Settings configuration](F001_AI_SETTINGS.md), i want to refine the AI Settings configuration further to improve usability and flexibility.

## Updates

* Revert removing of the Tab `Settings` restoring the `Settings_Fragment` in the `OpenAIView` source file. From now the `Settings_Fragmentthe` view will contains only the selected provider that should be od `SYSTEM (BUILD IN MODEL) or `OPENAI  (<provider url>)`.
* In the new AI Settings sheet the for OpenAI Key input must be reused element `SecureToggleField` as in the previous implementation.
* The save and cancel actions in the AI Settings sheet must be both on up/right bar and swith thme from text to icons.

