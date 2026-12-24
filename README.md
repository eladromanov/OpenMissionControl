# Open Mission Control Local

This fork of [Open Mission Control](https://github.com/nohackjustnoobb/OpenMissionControl) adds window controls to Mission Control on multiple displays. It installs as a separate app and has no built-in updater.

![Demo](demo.gif)

## Features

- **Window Overlays**: Shows a small control panel over each window in Mission Control.
- **Window Actions**:
  - **Close**: Close windows directly from Mission Control.
  - **Minimize**: Minimize windows without leaving the view.
  - **Zoom/Maximize**: Quickly resize windows.
- **Customizable Buttons**: Toggle which control buttons appear via app settings.
- **Keyboard Shortcuts**: Hover over a window and use shortcuts to quickly manage it:
  - **Quit**: `⌘Q`
  - **Close**: `⌘W`
  - **Minimize**: `⌘M`
  - **Maximize/Zoom**: `⌘F`
- **Mouse Shortcuts**: Hover over a window and assign an action to either mouse shortcut:
  - **Right-click**: Minimize, Maximize, Close, Quit, or None.
  - **Middle-click**: Minimize, Maximize, Close, Quit, or None.

## Build and install

Use Xcode on macOS. From the repository root, run the following to build the Release app and reveal it in Finder.

```bash
./build.sh --app-only && open -R "build/Build/Products/Release/Open Mission Control Local.app"
```

1. If you use the original app or an earlier build of this fork, turn off **Launch at Login** in that copy and quit it. Both apps monitor the same mouse and keyboard events, so run only one at a time.
2. Drag **Open Mission Control Local.app** into **Applications** and open it from there. The original app can stay installed.
3. Grant the requested accessibility permission for the new copy. Choose your preferred settings and enable **Launch at Login** if desired.

Release uses `dev.local.OpenMissionControl` and Debug uses `dev.local.OpenMissionControl.debug`. They keep separate preferences. Launching either local build quits the other local build.

### Updates

Quit the local app, run `git pull --ff-only`, then rebuild and replace the local copy in Applications. Homebrew and the upstream release downloads install the original app.

To package a disk image, run `./build.sh` without arguments. This step requires Node.js and produces `OpenMissionControlLocal.dmg`.

### Developer Note

This repository includes a pre-commit hook that formats staged Swift files and increments the Xcode build number. Enable it after cloning with:

```bash
git config core.hooksPath .githooks
```

## Troubleshooting

### Permission appears missing after an update

If Open Mission Control Local asks you to grant permission after an update even though System Settings shows it as enabled, remove the existing entry and grant access again.

1. Quit Open Mission Control Local.
2. In System Settings, open **Device Control and Data Access** on macOS 27 or **Accessibility** on earlier versions. Select **Open Mission Control Local** and remove it from the list.
3. Reopen Open Mission Control Local and follow the prompt to grant permission again. If needed, open the app's settings and click **Grant** under **Permissions**.

## Credits

This project stands on the shoulders of giants. Some parts of the code are borrowed from or inspired by the following amazing open-source projects:

- [ejbills/DockDoor](https://github.com/ejbills/DockDoor)
- [lwouis/alt-tab-macos](https://github.com/lwouis/alt-tab-macos)
