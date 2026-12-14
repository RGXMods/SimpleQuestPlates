# SimpleQuestPlates v2.2.6 - 2026-12-13

- Match BLU’s 8px column gutter and use Framework 2.28.4 for the native header band.

# SimpleQuestPlates v2.2.5 - 2026-12-13

- Use the same section headers as BLU, with leading icons, aligned titles and theme-aware card bands.

# v2.2.4 - 2026-12-13 — options pages share the framework grid

- Custom SQP pages now use the same 14px page inset and 14px column gutter as framework-built RGX pages, so cards and the page header line up with BLU and RGX-Hello instead of running to the panel edge.
- Verified live on WoW Forever 1.60.1.71346 against BLU 9.1.10 and RGX-Hello 1.8.42.

# v2.2.3 - 2026-12-12 — legacy saved data actually migrates

- Returning Forever/Classic players now get their old settings back: the migration guard compared against a database the framework had already filled with defaults, so it never seeded a real install.
- The adopted settings are copied, so the legacy `SQPForeverSettings`/`SQPClassicSettings` block stays an untouched snapshot instead of aliasing live settings.
- Verified live on Burning Crusade Anniversary 2.5.6.71321: a legacy-only file migrates `scale = 1.35` into `SQPSettings` and the legacy block is preserved.

# v2.2.2 - 2026-12-11 — centered Classic type buttons

- Centers the Kill/Loot/% selector under the Classic preview nameplate.
- Verified live on Classic Era 1.15.9.71313.

# v2.2.1 - 2026-12-11 — Classic preview label fit

- Classic Era now shows the full Kill/Loot/% type labels inside the preview banner.
- Verified live on Classic Era 1.15.9.71313.

# v2.2.0 - 2026-12-10 — one package for Retail, Forever and Classic

- `SimpleQuestPlates.toc` now advertises Retail, Forever, Classic Era, Anniversary/TBC and Mists.
- Forever and Classic saved data migrate into `SQPSettings` once, only on an install that has never written its own settings.
- The shared runtime gates client differences through `data/compat.lua` and `data/compat_mop.lua`.
- Added a consolidated-flavor contract test.

## v2.1.26 - 2026-12-10

- Kill, Loot and Percent fit without scrolling again. Hide Main Icon shares the Text Mode row and keeps the original card height.
- Hide Main Icon uses a tick box, follows Global until changed, and stores an explicit per-type override when you choose the opposite.
- Hidden main backgrounds stay hidden during enabled animation in the live nameplates and options preview; count text and task icons remain visible.
- Selected preview buttons keep SQP's highlight instead of taking another addon's theme colour.

## v2.1.24 - 2026-11-19

- The options preview refreshes through the framework's timers instead of ones SQP made itself, so they stop when the preview closes.

## v2.1.23 - 2026-11-18
- Quest plates in dungeons show the number left instead of a question mark. Inside dungeons the game hides mob names from addons, so SQP now reads the quest objective from the mob's tooltip when it can and otherwise from your quests on the current map, instead of giving up.
- The colour swatches open the RGX colour picker (with RGX-Framework 2.19.0) instead of the game's.
- The options follow the RGX-Framework theme override (beta, off by default) live, including the headings that were always green. With the override off SQP looks as before. Requires RGX-Framework 2.19.0.
- Opening the options no longer changes the colour of other RGX addons.
- The version shown in chat is read from the addon (it showed 2.1.20).

## v2.1.22 - 2026-11-11
- The framework theme is optional: when "Apply the framework theme to addons" is switched off on the RGX-Framework settings page, SQP keeps its own colours.

## v2.1.21 - 2026-11-11
- SQP's options follow the main colour chosen on the RGX-Framework settings page (Theme tab). Until a colour is chosen there, SQP keeps its own green. A colour change applies after a /reload.

## v2.1.20 - 2026-11-07
- The minimap icon re-apply step no longer force-shows a button that a minimap-button collector addon has taken over, so it cannot fight the collector's own bar. A hide you chose is still enforced.

## v2.1.19 - 2026-11-07
- Fixed raid target markers (and classification icons) appearing on every enemy nameplate after opening the SQP options. Closing the options preview force-showed the pooled nameplate frame's marker and classification frames, so they showed on plates that had no marker. They are now handed back to the client to decide: a marker only shows on a unit that has one. If it is already happening, /reload once after updating.

## v2.1.18 - 2026-11-06
- The minimap icon choice is now saved the moment you change it, even if the button was not built yet, and it is re-applied at login and after every loading screen. Another addon re-showing the button can no longer bring back an icon you hid, and a failed first setup is retried at login instead of being skipped for the whole session.

## v2.1.17 - 2026-11-06
- Fixed enemy nameplate debuffs (and classification and raid-target icons) disappearing on some nameplates after you had opened the SQP options. The options preview reuses one of the game's pooled nameplate frames and hid its aura frame with a hook that was never removed, so a live nameplate that later received that frame kept its debuffs hidden. The hook now only acts while the preview owns the frame, and the frame is handed back with its decorations shown when the preview closes.

## v2.1.16 - 2026-11-05
- Fixed the options preview showing the nameplate but no questplate until an options control was clicked: the preview now refreshes again on the next frames after it opens, once the client has laid the preview nameplate out.

## v2.1.15 - 2026-11-05
- Fixed the Minimap Icon option showing the wrong state after the icon was hidden with Ctrl+Right-click or `/sqp icon off`: the checkbox now follows the saved setting, so the next click no longer undoes it.

## v2.1.14 - 2026-11-04
- Fixed "?" showing instead of the remaining count on drop-item and uniquely named item quests. When the game marks an enemy as quest-related but its tooltip has no objective line, the plate now resolves the unfinished item objective from your quest log and shows the real count.
- Tooltip data is fully resolved before it is read, so objective lines are no longer missed on clients that defer line text.
- Retail 12.1.5 / Interface `120105` and Forever `16001` unchanged.
