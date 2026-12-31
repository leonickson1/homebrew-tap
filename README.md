# Homebrew tap for Swiftlet

[Swiftlet](https://github.com/leonickson1/Swiftlet) runs 35B and 80B Qwen
Mixture-of-Experts models on Apple Silicon by keeping the small dense core in
memory and streaming the experts from the SSD.

```bash
brew install leonickson1/tap/swiftlet
```

For the Mac chat app, which installs the formula with it:

```bash
brew install --cask leonickson1/tap/swiftlet-chat
```

The formula installs `swiftlet`, `swiftlet-repack` and `swiftlet-server` from the
prebuilt release for Apple Silicon. The prebuilt binaries need macOS 26 or
later; on macOS 14 or 15, build from source for now. See the
[Swiftlet README](https://github.com/leonickson1/Swiftlet#quick-start-try-it-on-a-mac)
for downloading a model and running it.
