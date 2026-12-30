# Planner 0.1 (iPod touch 2nd gen, iOS 4)

- `install/` is a tiny Cydia source. Serve this folder from the PC, add the PC's address in Cydia, install Planner.
- `src/` is the app (Objective-C, manual memory management, public APIs except one brightness call).
- `setup-toolchain.sh` (once), then `build.sh`, rebuild it on Ubuntu or WSL. A Mac is not needed.
- For a new version, raise `Version:` in `control` and the version in `Info.plist` so Cydia offers the update.

Events come from EventKit, so the app shows whatever the built-in Calendar has synced. Version 0.1 never changes them.
The connection test sends no personal data.
