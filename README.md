<div align="center">
    <img src="docs/eis-icon.png" width=200 height=200>
    <h1>Eis</h1>
</div>

Eis is a menu bar management tool for macOS. Its primary function is hiding and showing menu bar items, alongside a range of other features for taking control of the menu bar.

[![Download](https://img.shields.io/badge/download-latest-brightgreen?style=flat-square)](https://github.com/schacon/eis/releases/latest)
![Platform](https://img.shields.io/badge/platform-macOS-blue?style=flat-square)
![Requirements](https://img.shields.io/badge/requirements-macOS%2014%2B-fa4e49?style=flat-square)
[![Website](https://img.shields.io/badge/Website-015FBA?style=flat-square)](https://schacon.github.io/eis/)
[![License](https://img.shields.io/github/license/schacon/eis?style=flat-square)](LICENSE)

> [!NOTE]
> Eis is a fork of [Ice](https://github.com/jordanbaird/Ice) by Jordan Baird, renamed to avoid confusion with the original. It carries the same GPL-3.0 licence and keeps upstream's feature set; see [What's different](#whats-different-from-ice) for the changes.

## Runs on the latest macOS

macOS 26 Tahoe moved status items out of process, which breaks several of upstream Ice's assumptions about the menu bar. Eis fixes those:

- **Fixed the launch crash.** `NSStatusBarWindow.windowNumber` returns `1 << 32` on macOS 26, which overflows `CGWindowID` and traps shortly after launch.
- **Fixed the empty Menu Bar Layout pane.** Every menu bar item window now reports Control Center as its owner, so Eis no longer recognised its own control items and cleared the item cache instead. Control items are matched on their window titles now.
- **Fixed repeated icons in the layout bar.** Item images were cached by namespace and title, which are no longer unique — many items share the Control Center namespace and a generic title like `Item-0`. The cache is keyed by window identifier instead. Saved arrangements are unaffected.
- **Fixed invisible items in the layout editor.** The editor drew its bars in the average colour of the menu bar, so white template glyphs disappeared against a light menu bar. It uses a fixed backdrop now. The Eis Bar still follows the menu bar colour, since it sits against the menu bar.

Earlier versions of macOS from Sonoma onward are still supported.

## Install

> [!IMPORTANT]
> No binary release has been published yet. Build from source for now.

### Build from source

Clone the repository and open `Ice.xcodeproj` in Xcode 15 or later, then build the `Ice` scheme. The Xcode project and source directory keep their original names; only the product and bundle identifier were renamed.

### Manual installation

Download the `Eis.zip` file from the [latest release](https://github.com/schacon/eis/releases/latest) and move the unzipped app into your `Applications` folder.

There is no Homebrew cask for Eis. The `jordanbaird-ice` cask installs upstream Ice, not this fork.

## Features/Roadmap

### Menu bar item management

- [x] Hide menu bar items
- [x] "Always-hidden" menu bar section
- [x] Show hidden menu bar items when hovering over the menu bar
- [x] Show hidden menu bar items when an empty area in the menu bar is clicked
- [x] Show hidden menu bar items by scrolling or swiping in the menu bar
- [x] Automatically rehide menu bar items
- [x] Hide application menus when they overlap with shown menu bar items
- [x] Drag and drop interface to arrange individual menu bar items
- [x] Display hidden menu bar items in a separate bar (e.g. for MacBooks with the notch)
- [x] Search menu bar items
- [x] Menu bar item spacing (BETA)
- [ ] Profiles for menu bar layout
- [ ] Individual spacer items
- [ ] Menu bar item groups
- [ ] Show menu bar items when trigger conditions are met

### Menu bar appearance

- [x] Menu bar tint (solid and gradient)
- [x] Menu bar shadow
- [x] Menu bar border
- [x] Custom menu bar shapes (rounded and/or split)
- [ ] Remove background behind menu bar
- [ ] Rounded screen corners
- [ ] Different settings for light/dark mode

### Hotkeys

- [x] Toggle individual menu bar sections
- [x] Show the search panel
- [x] Enable/disable the Eis Bar
- [x] Show/hide section divider icons
- [x] Toggle application menus
- [ ] Enable/disable auto rehide
- [ ] Temporarily show individual menu bar items

### Other

- [x] Launch at login
- [x] Automatic updates
- [ ] Menu bar widgets

## What's different from Ice

- Renamed to Eis, with a new app icon and bundle identifier, so it installs and runs alongside upstream Ice.
- The macOS 26 Tahoe fixes described [above](#runs-on-the-latest-macos).
- Upstream's sponsorship links have been dropped. If you want to support the work this is built on, sponsor [Jordan Baird](https://github.com/sponsors/jordanbaird).

## Why macOS 14 and later?

Eis uses a number of system APIs that are available starting in macOS 14. As such, there are no plans to support earlier versions of macOS.

## Gallery

Screenshots below come from upstream Ice. The interface is unchanged apart from the name and icon.

#### Show hidden menu bar items below the menu bar

![Eis Bar](https://github.com/user-attachments/assets/f1429589-6186-4e1b-8aef-592219d49b9b)

#### Drag-and-drop interface to arrange menu bar items

![Menu Bar Layout](https://github.com/user-attachments/assets/095442ba-f2d0-4bb4-9632-91e26ef8d45b)

#### Customize the menu bar's appearance

![Menu Bar Appearance](https://github.com/user-attachments/assets/8c22c185-c3d2-49bb-971e-e1fc17df04b3)

#### Menu bar item search

![Menu Bar Item Search](https://github.com/user-attachments/assets/d1a7df3a-4989-4077-a0b1-8e7d5a1ba5b8)

#### Custom menu bar item spacing

![Menu Bar Item Spacing](https://github.com/user-attachments/assets/b196aa7e-184a-4d4c-b040-502f4aae40a6)

## Credits

Eis is a fork of [Ice](https://github.com/jordanbaird/Ice), created by [Jordan Baird](https://github.com/jordanbaird). All of the original design and implementation work is theirs.

## License

Eis is available under the [GPL-3.0 license](LICENSE), inherited from Ice.
