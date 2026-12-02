![Meetings — a dinosaur with glasses taking a call](app_icon_wide.png)

# Meetings

**Be in the conversation. Keep the notes.**

Meetings is a Mac app for recording conversations, turning them into searchable transcripts, and keeping track of what comes next. Use it for online calls or meetings in the room. No meeting bot to invite.

## Get Meetings

[**Download from GitHub Releases**](https://github.com/rb81/meetings/releases)

Requires **macOS 15 or later**. Signed Mac builds will be published on the Releases page; if there isn't a release yet, the first build is still on its way. Download the app, move it to Applications, and open it.

## What it does

- **Record online or in person.** Capture your microphone and call audio, or the voices around the table.
- **See the conversation as it happens.** Live transcripts, speaker labels, and names you can edit.
- **Tidy speakers quickly.** ⌘-click or ⇧-click to select many lines and move or remove them at once, move a whole speaker or everything after a point in one step, and undo any change.
- **No headphones? No problem.** When the call leaks from your speakers into your microphone, Meetings spots it and drops the duplicated lines. Tap **Mute Me** (⇧⌘M) during a call where you're only listening.
- **Find the important bits.** Search past meetings, flag moments, and revisit the recording alongside the transcript.
- **Get optional AI help.** Summaries, action items, and questions about your meeting, using Apple Intelligence, Ollama, OpenRouter, or an OpenAI-compatible provider you choose.
- **Keep your day in view.** Connect Calendar for upcoming meetings and optional reminders, or start a recording straight from the menu bar.

## Your first meeting

1. Download the speech model when prompted. It's saved on your Mac for future use.
2. Allow microphone access. Online calls also need the macOS permission for screen/system audio recording. Connect Calendar only if you want upcoming events.
3. Choose **Online** or **In Person**, then start recording. In-person speaker labels need an additional one-time model download of about 430 MB.
4. Pause whenever you need to. Stop when you're done to keep the transcript and recording. AI notes are optional; you don't need an API key to transcribe.

Always let people know you're recording and get the consent required where you are.

For calendar calls, choose **Join & Record** to open the meeting link, or **Record** if you've already joined. Record captures the call without reopening it. These choices are also available in the menu bar and meeting reminders.

Set **Settings → Profile → Your name** to replace the online microphone's **You** label in transcripts and AI requests. Leave it blank to keep **You**. This applies to past transcripts too, but doesn't identify in-person speakers or rewrite existing AI notes; regenerate notes to use the current name. AI can still make mistakes, so review names, decisions, and action items against the transcript.

## Your meetings stay yours

Recordings and transcripts are saved on your Mac, in a folder you can choose. Transcription and speaker separation run locally after the models are downloaded. API keys are kept in macOS Keychain.

Cloud AI is optional. If you choose a cloud provider, the meeting text needed for that request is sent to that provider. For local AI, use Apple Intelligence (on supported Macs) or a local Ollama server.

**Offline mode** blocks remote AI and update checks. Model downloads still work when you explicitly request them. Links you open launch in your browser.

You can keep recordings or automatically delete the audio after transcription or after a set period.

macOS keeps a compiled copy of the speech models in the app's cache. Meetings removes stale and half-finished copies on launch, and **Settings → Storage** shows the cache size with a button to clear it.

## Building from source

Open `Meetings.xcodeproj` in Xcode and run the **Meetings** scheme. Tests run with ⌘U from the same shared scheme.

For signing with your own Apple Developer team, copy `Config/Signing.example.xcconfig` to `Config/Signing.local.xcconfig` and set `DEVELOPMENT_TEAM` there. Both build configurations load this optional, Git-ignored file for the app and its tests. Keep signing identities out of the shared project settings.

## Updates

Meetings checks this repository's public GitHub Releases once a day while it's running and shows a notice when a newer stable version is available. You can also check in **Settings → Updates**, or turn automatic checks off.

Update checks send no meeting content to GitHub. Updates are never installed automatically: the notice takes you to the release so you can download it yourself.

## Issues

Found a problem or have an idea? [Open an issue](https://github.com/rb81/meetings/issues). Please leave out private recordings, transcripts, API keys, and personal details.

## License

[MIT](LICENSE). Built with [FluidAudio](https://github.com/FluidInference/FluidAudio). Dependencies and speech models have their own licenses.