# 🐉 DragonUI

A modular, fully customizable UI for World of Warcraft 5.4.8, with retail and WoW Forever styles.

<div align="center">
<img alt="WoW 5.4.8" src="https://shieldcn.dev/badge/WoW-3.3.5a.svg?logo=ri:GiCrossedSwords&amp;split=true&amp;color=fe7d37&amp;labelColor=3f3f46&amp;logoColor=fff&amp;labelTextColor=fff&amp;size=xs">
<a href="https://github.com/NeticSoul/DragonUI/releases/latest"><img alt="Version" src="https://shieldcn.dev/github/release/NeticSoul/DragonUI.svg?label=Version&amp;logo=ri:GoTag&amp;split=true&amp;color=94d82d&amp;labelColor=3f3f46&amp;logoColor=fff&amp;labelTextColor=fff&amp;size=xs"></a>
<a href="https://github.com/NeticSoul/DragonUI/releases"><img alt="Downloads" src="https://shieldcn.dev/github/downloads/NeticSoul/DragonUI.svg?label=Downloads&amp;logo=ri:GoDownload&amp;split=true&amp;color=a400ff&amp;labelColor=3f3f46&amp;logoColor=fff&amp;labelTextColor=fff&amp;valueTextColor=fff&amp;size=xs"></a>
<a href="https://discord.gg/C9PDJEr2uh"><img alt="Discord" src="https://shieldcn.dev/discord/members/C9PDJEr2uh.svg?label=Discord&amp;logo=discord&amp;split=true&amp;color=5865F2&amp;labelColor=3f3f46&amp;logoColor=fff&amp;labelTextColor=fff&amp;valueTextColor=fff&amp;size=xs"></a>
<a href="LICENSE"><img alt="License: MIT" src="https://shieldcn.dev/badge/License-MIT.svg?logo=ri:GoLaw&amp;split=true&amp;color=dfb317&amp;labelColor=3f3f46&amp;logoColor=fff&amp;labelTextColor=fff&amp;size=xs"></a>
<a href="https://ko-fi.com/neticsoul"><img alt="Support on Ko-fi" src="https://shieldcn.dev/badge/Support-Ko--fi.svg?logo=kofi&amp;split=true&amp;color=ff5e5b&amp;labelColor=3f3f46&amp;logoColor=fff&amp;labelTextColor=fff&amp;valueTextColor=fff&amp;size=xs"></a>
</div>

<kbd><img alt="DragonUI in game" src=".github/readme/cover.jpg"></kbd>

<details>
<summary><strong>See more screenshots (click to expand)</strong></summary>

<kbd><img alt="Edit Mode" src=".github/readme/editor-mode.jpg"></kbd>

<kbd><img alt="Alternative layout" src=".github/readme/layout.jpg"></kbd>

<kbd><img alt="Settings" src=".github/readme/settings.jpg"></kbd>

</details>

## 📦 Installation

1. Download the ZIP and extract it.
2. Copy both `DragonUI` and `DragonUI_Options` to `World of Warcraft/Interface/AddOns/`.
3. Start the game and check that both are enabled in the AddOns list.
4. Open the settings with `/dui`.

**Upgrading from an old version?**

1. Delete the old `DragonUI` and `DragonUI_Options` folders from `Interface/AddOns/`.
2. Install the new version with the steps above.
3. In game, type `/dui`, open **Profiles** and click **Reset Profile** to start from the new defaults. This erases your previous settings and frame positions.

## ✨ Features

### ⚙️ Core UI

- 🧩 **Modular system:** enable or disable any major UI component independently.
- 🎛️ **Settings panel** with hundreds of options, profiles and a search box that takes you straight to any of them.
- ✏️ **Edit Mode:** move nearly every UI element, with live X/Y coordinates, pixel-by-pixel controls and each frame's settings right next to it.
- 📋 **Layout Presets:** save, load, import and export full UI layouts using shareable codes.
- 👁️ **Visibility rules:** show frames on hover or only in combat, hide them in combat or keep them hidden.
- 🔍 **Custom UI scale** from 0.40 to 1.15, past Blizzard's own limits.
- 🌍 **Localization** for English, Spanish (ES/MX), German, French, Portuguese, Russian, Korean, and Simplified and Traditional Chinese.

### 🖼️ Frames and Bars

- 💚 **Unit frames** for player, target, focus, party, pet, ToT and ToF in retail HD or WoW Forever art, plus boss frames.
- 🐉 **Unit frame extras:** elite dragon decoration, class and race portraits, fat health bar mode and a portrait-off mode (beta).
- 🩹 **Unit Frame Layers:** heal prediction, absorb shields and animated health loss overlays.
- 🏷️ **Nameplates** in a Modern or Heritage style, with cast bars, debuffs, threat colors, quest and rare icons, and a name-only mode for friendly nameplates.
- 🎯 **Action bars** with configurable grid layouts, visibility rules and button spacing, plus stance, pet, totem, vehicle and extra bars.
- 🔮 **Cast bars** for player, target and focus, with simple and detailed display modes, retail interrupts, and latency and global cooldown indicators for the player.
- 🔥 **Combo points** in the retail and WoW Forever styles.
- ⏱️ **Personal Resource Display** and **swing timers**.
- 📊 **XP and reputation bars** in two styles, independently movable.
- ✨ **Auras** with custom borders, timers and layout options.

### 🪟 Panels

- 🗺️ **World map** with a quest log side panel.
- 🛡️ **Character panel** with equipment sets that swap with your spec.
- 📖 **Spellbook**, plus **talents and glyphs**.
- 🔨 **Professions** window with recipe favorites, filters and search.
- 🐾 **Pets & Mounts** collection.
- ❗ Retail-style **quest dialogs, vendor, mailbox, flight map and loot window**.
- 📦 **Addon manager** in the Esc menu.

### 🎒 Inventory and Navigation

- 👜 **Bags:** a retail skin or the all-in-one **Bagster** window.
- 🧹 **Sorting** for bags, bank and guild bank, with slot locking.
- 🧭 **Minimap:** retail or WoW Forever style, round or square (compatible with SexyMap), with animated border decorations, an addon button collector and Farm Mode.
- 📜 **Quest tracker** with clickable quest items and tracked recipes.

### 🧰 Utility and Quality of Life

- 💬 **Chat enhancements:** style skins, editbox position and opacity, URL detection, chat copy, link tooltips and class-colored names.
- 💎 **Item quality borders** and item levels on gear.
- 💡 **Enhanced tooltips** with class-colored borders, and a **range indicator**.
- 🌙 **Dark Mode** with three intensity presets and a custom color picker.
- 🤖 **Automation:** auto repair, sell junk, accept invites from friends or guild, and greed or disenchant at max level.
- ⌨️ **Interactive keybinding mode** and casting on key down.
- 🎉 **Level-up banner** that shows what each new level unlocks.
- 🖥️ **DirectX 9Ex** support (`SET gxApi "d3d9ex"`).

...and many more customization options inside the settings panel (`/dui`).

## 🔧 Commands

| Command | Action |
|---------|--------|
| `/dui` | Open the settings |
| `/dui edit` | Toggle Edit Mode |
| `/dui farm` | Toggle the minimap's Farm Mode |
| `/dui help` | List every command |
| `/sort` | Sort your bags |
| `/tt <message>` | Whisper your current target |
| `/rl` | Reload the UI |

## 💬 Whitemane
Backported version of the 3.3.5a into 5.4.8. Made for Whitemane Stormstout realm.

Made by Xecksi
