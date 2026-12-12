<div align="center">

<img src="media/logo.png" alt="Simple Quest Plates logo" width="144">

# <span style="color:#58be81">S</span>imple <span style="color:#58be81">Q</span>uest <span style="color:#58be81">P</span>lates<span style="color:#58be81">!</span>

### <span style="color:#e67e23">Quest progress, right on the nameplate</span>

[![Release](https://img.shields.io/github/v/release/RGXMods/SimpleQuestPlates?style=for-the-badge&logo=github&color=58be81)](https://github.com/RGXMods/SimpleQuestPlates/releases)
[![WoW Retail](https://img.shields.io/badge/WoW-Retail-148eff?style=for-the-badge&logo=worldofwarcraft&logoColor=white)](https://worldofwarcraft.blizzard.com/)
[![License](https://img.shields.io/github/license/RGXMods/SimpleQuestPlates?style=for-the-badge&color=2dc26b)](LICENSE)

[![CurseForge](https://img.shields.io/badge/CurseForge-Download-f16436?style=flat-square&logo=curseforge&logoColor=white)](https://www.curseforge.com/wow/addons/simplequestplates)
[![Wago](https://img.shields.io/badge/Wago-Download-b96ad9?style=flat-square)](https://addons.wago.io/addons/simplequestplates)
[![Discord](https://img.shields.io/badge/Discord-RealmGX-5865f2?style=flat-square&logo=discord&logoColor=white)](https://discord.gg/N7kdKAHVVF)

**[Features](#features) | [Installation](#installation) | [Commands](#commands) | [Compatibility](#compatibility) | [Support](#support)**

</div>

---

## <span style="color:#58be81">What Is SQP?</span>

**SQP** overlays the progress of your active quests on the enemy nameplates
you are already looking at. Kill counts, item pickups, and objective progress
appear as a compact icon and text pair, so you never have to open the quest
log to decide which mob to pull next.

One package serves Retail, WoW Forever, Classic Era, Anniversary/TBC, and
Mists; the client differences are gated at runtime instead of shipping
separate downloads.

## <span style="color:#58be81">Features</span>

| | Feature | What it provides |
|---|---|---|
| | **Quest progress icons** | Kill, item, and objective counts attached to enemy nameplates |
| | **Item priority** | Shows remaining item pickups before kill counts when a quest needs both |
| | **Automatic detection** | Tracks the active quests in your area without configuration |
| | **Live preview** | Shows style changes in the options panel as you make them |
| | **Full styling control** | Icon scale, X/Y offset, anchor side, font size, outline, shadow, and tinting |
| | **Per-type colors** | Separate colors for kill, item, and progress objectives |
| | **Combat and instance hiding** | Optional suppression during combat or inside instances |
| | **Account-wide settings** | One configuration shared across characters |
| | **Twelve client locales** | Native text for every supported WoW language, with English fallback |

> SQP works with Blizzard's default nameplates and with nameplate addons that
> leave the standard nameplate unit frames in place.

## <span style="color:#58be81">Commands</span>

```text
/sqp                    # Opens the options panel
/sqp help               # Displays available commands
/sqp on | off           # Enables or disables SQP
/sqp status             # Shows current settings and detection state
/sqp version            # Shows the installed version
/sqp test               # Tests quest detection on current nameplates
/sqp scale <0.5-2.0>    # Sets icon scale
/sqp offset <x> <y>     # Sets icon position offset
/sqp anchor <LEFT|RIGHT># Chooses the nameplate side
/sqp reset              # Restores default settings
/sqp debug              # Toggles diagnostics
```

## <span style="color:#58be81">Compatibility and Requirements</span>

SQP supports these clients from one package. The interface values live in
[`SimpleQuestPlates.toc`](SimpleQuestPlates.toc), which is the source of truth.

- **Retail** — `120107`, `120105`
- **WoW Forever** — `16001`
- **Classic Era** — `11509`
- **Anniversary / TBC** — `20506`
- **Mists of Pandaria Classic** — `50504`
- [RGX-Framework](https://github.com/RGXMods/RGX-Framework) is required.

## <span style="color:#58be81">Installation</span>

1. Install SQP from [CurseForge](https://www.curseforge.com/wow/addons/simplequestplates), [Wago](https://addons.wago.io/addons/simplequestplates), or [GitHub Releases](https://github.com/RGXMods/SimpleQuestPlates/releases).
2. Install the required [RGX-Framework](https://github.com/RGXMods/RGX-Framework) dependency if your addon manager does not resolve it automatically.
3. Launch the client you play and enable both addons in the AddOns menu.
4. Type `/sqp` and tune the icons until they read cleanly against your UI.

Manual installs belong in the client's `Interface/AddOns` folder:

- Retail: `World of Warcraft/_retail_/Interface/AddOns`
- Classic clients: the matching `_classic_era_`, `_classic_`, or anniversary folder

## <span style="color:#58be81">Configuration</span>

The options panel groups display, detection, and behavior settings on one
page. Scale and offsets are also available as commands, and every change
applies immediately so you can judge it on a live nameplate.

Account-wide settings persist between sessions and across characters. If a
nameplate addon replaces Blizzard's nameplate unit frames entirely, SQP may
not find a frame to attach to; test with `/sqp test` and add an exception for
that addon.

## <span style="color:#58be81">Troubleshooting</span>

- **No icons appear** — run `/sqp test`; confirm the mob belongs to an active quest and that your nameplate addon keeps the standard nameplate frames.
- **Icons are misplaced** — adjust `anchor`, `scale`, or `offset`; a UI scale change can make an old offset look wrong.
- **Settings look stale after an update** — use `/sqp reset`, then reapply your preferences.
- **Errors after a patch** — update SQP and RGX-Framework together; both are versioned for the current interfaces.

## <span style="color:#58be81">Support</span>

- **Discord:** [RealmGX](https://discord.gg/N7kdKAHVVF)
- **Issues and source:** [GitHub](https://github.com/RGXMods/SimpleQuestPlates)
- **Development:** [GitLab](https://gitlab.dicematrix.cloud/rgxmods/warcraft/SimpleQuestPlates)

## <span style="color:#58be81">License</span>

See [`LICENSE`](LICENSE).

---

<div align="center">

**Part of the [RealmGX](https://realmgx.com) community project.**

</div>
