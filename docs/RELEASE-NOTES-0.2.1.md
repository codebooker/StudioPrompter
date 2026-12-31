# StudioPrompter 0.2.1 · Audio startup hotfix

This Mac tester update improves voice-following startup with external USB audio interfaces, including the reported RØDECaster Pro setup on a Mac Studio.

- Validates that the selected microphone and channel are available before initializing the audio engine.
- Handles Objective-C audio-engine startup exceptions as readable errors instead of allowing them to terminate the app.
- Cleans up partially initialized audio capture safely after a startup failure.

The native Mac app builds successfully. Regression checks cover audio-format exceptions, unavailable devices, invalid channels, and isolation/resampling of planar and interleaved 20-channel audio. The reported Mac Studio/RØDECaster crash still requires testing on that hardware; its precise cause has not been confirmed from a crash report.

All existing 0.2.0 features remain, including iPad Companion output, Webcam Layout, and experimental hands-free commands. Scripts, bookmarks, downloaded models, and saved pairings remain outside the app bundle.

Apple silicon Mac, macOS 13.3 or later. This remains an ad-hoc signed, non-notarized tester release, distributed through the signature-verified tester update feed. Pause prompting and stop the mic, then choose **StudioPrompter → Check for Updates…** to install.
