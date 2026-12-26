# Campfire Expanded reliability update

Local test build derived from Campfire Expanded for GAMMA v2.1.1. Author and license notice for the supplied recordings still need to be identified before redistribution.

## Audio filename changes

- bandit_1/talk/jokes/joke_ fills the gap at 23 with the consecutive higher-numbered files.
- bandit_2/talk/intros/intro_joke_ fills the gap at 6 with the consecutive higher-numbered files.
- csky_1/talk/intros/intro_joke_ fills the gap at 5 with the consecutive higher-numbered files.
- military_3/talk/intros/intro_joke_ fills the gap at 5 with the consecutive higher-numbered files.
- stalker_1/talk/intros/intro_joke_ fills the gap at 5 with the consecutive higher-numbered files.
- stalker_3/talk/jokes/joke_ fills the gap at 20 with the consecutive higher-numbered files.

## Additional Music

v2.2.0 incorporates the supplied combined Additional Music v2 folder. The engine's NPC pool uses 64 numbered slots and the supplied files start after gaps. The extended tracks use a dedicated asset folder and are opened one at a time when selected by a guitar or harmonica story. The selector weights the standard engine theme by its registered track count and each added recording equally. Playback is per camp and uses the existing camp cleanup paths.

Before a game launch, verify the packed filenames, original inventory hashes, and the lower and upper selectable index for both instruments. For an in-game regression, observe both instruments, interrupt one with combat or a camp exit, and listen for positional audio while moving around the NPC. Check concurrent playback in two nearby camps if the save permits. A missing instrument attempt is inconclusive.
- Static check passed with the seven existing shared-file override warnings. Package verification matched all 477 music hashes, retained the existing audio and confirmed both selectable ranges. The music_pool fixture and listening checks are pending a game launch.

## Optional music installer

The 2.2.1 FOMOD always installs the base mod. The Additional Music checkbox starts off and installs 477 recordings plus their credits when selected. The mandatory data stays at src/gamedata to preserve the existing MO2 development junction. The numbered option folder holds only the additional assets. A fresh game session discovers the optional pack lazily, once per instrument. An absent pack uses the standard theme before any extended track is selected. A missing selected recording in a partial pack falls back to the stock theme.

Test the two installer selections against the packed file manifest. For the game runner, exercise absent and present options with identical stock registrations, and have the fixture remove a selected file from the simulated VFS to verify fallback. Installing over an older merged copy should use MO2 Replace so old files do not remain.
- Manifest checks on the built ZIP: 455 default files with no additional tracks, or 933 files when Additional Music is selected. All 923 audio hashes match v2.2.0. Both FOMOD XML files parse. Static script checks passed with the existing seven override warnings. MO2 UI and playback tests are pending.

## 2.3.0 songs, listeners, pacing, walking talk (2026-12-08)

Expand's requests: stories only when someone can react (songs always), songs never heard, squads talk while walking (never in combat, running or alone; MCM), MCM for story and music frequency. Design approved by Expand on 2026-12-08 with the defaults below.

- Songs (finding, log-verified that the deadline fired while the director had the instrument action; that the transition needs more than 10 s is inference): music starts only from the animation callback `{f = sr_camp.start_guitar}` after weapon strap, pose change and the "into" clip. 2.1.2 added a 10 s deadline; vanilla has none. Fixed constant now 45 s; the timeout line logs the director's state_mgr target and animation.
- Walkers: 2.1.2 passed `true` to the instrument predicates in `xr_walker`, so patrolling NPCs got the instrument role and their move manager overrode the animation (inference). Back to vanilla: walkers are listeners only.
- Extended music (verified in code): the winning `xr_meet` (Modular Tweaks) plays hello/bye through `xr_sound`; a stock theme holds the slot, an extended track doesn't, and 2.2.x stopped the track when another line played. Removed; combat and dialog still stop it through the storyteller check.
- Listener rule (fixed): a story is chosen and started only if another eligible camp member can voice at least one reaction line of that story (`sound_manager.can_react`). If listeners leave mid-story the teller finishes. Songs need nobody.
- Pacing (MCM): after every event a pause of `pause_min`..`pause_max` s (25/120); next event is a song with `music_share` % (35), else a story; if the chosen kind has no director the other kind plays, except at 0 % / 100 %. The old transition table (story then music 80 % without pause, story state held 30-120 s) is gone; an event ends with its sequence.
- Walking talk (`campfire_expanded_walk_talk.script`, MCM on/off + pause per squad 180 s): every 5 s (fixed) the online-NPC list is searched for 2+ members of one squad walking within 40 m of the player; a teller who can tell `test_story` and a listener within 15 m who can laugh. One talk at a time; cancelled when the teller fights, runs, is alerted, wounded, in a dialog or joins a camp. Expand approved this scan on 2026-12-08. Companions are included.
- Settings: `campfire_expanded_settings.script` holds the defaults table (MCM `def` reads it) and converts values once (on load and Apply).
- Seat restart (2.2.6 adoption) clears `approved_actions` so vanilla `start()` doesn't duplicate it.
- Tests (runner `zzz_claude_autotest_campfire`): `mcm_page`, `camp_rules`, `walk_rules` (fixtures, any save); `cordon_music`, `cordon_story`, `cordon_walk` (save `test_cordon`, from Expand). Natural song start and walking jokes need the world scenarios; listening by ear stays with Expand.
- Run `20261208-085627` (2.3.0 live link, profile `Claude Test`, Quark, save `test_cordon`): 12 PASS, 1 UNCLEAR, 0 FAIL; no Lua errors from the mod (the FATAL blocks in the log are base GAMMA's non-fatal `dotmarks_on_before_secondary_action` callback message). All 7 older fixtures still pass.
  - `cordon_music`: camp 923, animpoint director 18498, two guitar starts after **12.5 s and 28.1 s** (both would have been cancelled by the old 10 s deadline: confirms the 2.3.0 song fix), intro audio played both times, 0 timeouts. Stock music (Additional Music not installed in that profile).
  - `cordon_story`: one story (camp 929, `test_story`) with 1 listener; none without.
  - `cordon_walk`: UNCLEAR, no eligible walking squad came within 40 m in 4 min. Walking jokes are untested in the world (fixtures only).
  - MCM wrote the new page's defaults into `axr_options.ltx` (normal MCM behavior, values = defaults); nothing else changed.
  - Still for Expand: hearing a song and a walking joke in game, the MCM page in English and Russian.

## 2.4.0 pause after a fight (2026-12-09)

- Rule: an NPC who fought (had a `best_enemy`) waits `fight_pause` s (MCM, 30; 0 = off) before leading a camp story, a song or a walking joke. Listeners and idle camp lines are not held back; with walking jokes off only the camp part applies.
- `campfire_expanded_fight.script`: fight times from `on_enemy_eval` (no polling), per NPC, not saved. A camp with a resting member and no other leader retries every 5 s (fixed) instead of starting a new full pause.
- Expand tested 2.4.1 in game (2026-12-09).

## Merc voice language (2.6.0, replaces the English-only rule of 2.4.1)

- Rules approved by Expand on 2026-12-22 (`merc_theme` in `campfire_expanded_language.script`; MCM `merc_en` on, `merc_ru` off). Mercs (`killer`) ignore `lang_ru` / `lang_ua`.
  - English only: installed Merc jokes and intros (`joke`, `intro_joke`), no `strange_story_*` (teller or reaction; no English version exists).
  - Russian only: `campfire_expanded_joke_merc_ru` / `_intro_joke_merc_ru`, plus the long stories.
  - Both: one language per Merc, `(id * 61) % 100 < 50` = Russian (fixed). Both off: no jokes or stories; songs and laughter stay.
- The 12 recordings removed in 2.4.1 are back in `human\killer_1\talk\campfire_expanded_ru\`, shared by all Merc voices (`npc_prefix = false`), so they never override the English files.
- Out of scope: combat shouts and greetings (other mods).
- Expand tested 2.6.0 in game (2026-12-22); released as v2.6.0.

## 2.5.0 voice language (2026-12-12)

- The original recordings mix Russian and Ukrainian: 176 files are byte-identical to the `human_ukr` sets of AnomalyVoiceMixer / RU_UA Voice Profiles. They live in `human\<voice>\talk\campfire_expanded_ua\` (themes `campfire_expanded_joke_ua`, `campfire_expanded_intro_joke_ua`).
- Rules (`campfire_expanded_language.script`; MCM `lang_ru`, `lang_ua` on, `ua_share` 50, `ua_per_faction` off, five faction shares): one language per NPC (`(id * 61) % 100 < share`). A voice set needs Ukrainian jokes and intros, else Russian (so `ecolog_3` is Russian only; its 5 Ukrainian intros are unused). Russian off: no long stories, and NPCs without Ukrainian tell nothing. NPCs given a `human_ukr` voice by a voice mod follow the Ukrainian switch. Mercs have their own switches (above).
- Expand tested 2.5.0 in game (2026-12-12); released as v2.5.0.

## Accordion tracks (2.5.1)

- A user reported accordion music on the harmonica. Expand listened and named the old `harmonica_37`-`50`, `52`, `53`; they are removed, `51`/`54` became `37`/`38` (pool 19-38, `count = 20`; the selector needs no gaps). Expand tested 2.5.1 in game; released as v2.5.1.

## Publication provenance

Expand confirmed that the original Campfire Expanded author gave him permission to modify the freeware mod and post the modified version publicly. The original package did not carry a license file. Preserve upstream attribution and avoid assigning a new license to upstream material. Expand confirmed that the permission also covers the 477 recordings bundled in the Additional Music option.

## More detail (read only the section the task needs)
- `docs/history.md` (versions, build progress, test runs, regression plans): "Test plan"; "Validation"; "Reliability follow-up"; "Simplification pass"; "2.2.4 review follow-up"; "2.2.5 group sound slot"; "2.2.6 late camp zone"

## Load order (2.6.1)

- Must sit below G.A.M.M.A. No harmonica in MO2: that mod ships `sr_camp.script` and `xr_campfire_point.script` too. The installer's info entry and both readmes say "bottom of the MO2 list".
- When it wins anyway: `xr_walker` calls `sr_camp.get_camp` only with a `camp_id` (the stock camp has no `id`, so walkers join no camp and nothing crashes) and `campfire_expanded_settings` logs one warning at game start. Player crash report 2026-12-26; the mixed state is traced in code, not tested in game.

## 3.0.0 (built 2026-12-26, not published)

- What is agreed, open and rejected: `docs/plan-3.0.0.md`. 2.6.1 is committed but not published; its fix ships with 3.0.0. In-game autotests of 3.0.0 (2026-12-26): 14 of 15 scenarios have passed; open: `camp_grief`, i.e. the end of mourning and the story after a death (`docs/history.md`, "3.0.0 test runs").
- New files: `campfire_expanded_mourning.script` (after a death), `campfire_expanded_grief_lines.script` (burial lines, copy of the list in Corpse Dragging's `cdr_lines.script`: change both). Offline tests: `tests/unit/camp_test.lua`.
- Asking a camp (MCM `requests`, on): `campfire_expanded_request.script` (topics, answers), `dialogs_campfire_expanded.xml`, `CCampManager:ask` / `serve_request` in `sr_camp.script`. The asked NPC leads the event if he can; another member only when he can't or stays busy 10 s after the talk (fixed; Expand 2026-12-26).
