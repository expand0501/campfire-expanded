# Campfire Expanded reliability update

Local test build derived from Campfire Expanded for GAMMA v2.1.1. Author and license notice for the supplied recordings still need to be identified before redistribution.

## Test plan

- Baseline on installed v2.1.1: inspect occupied Yanov jobs 05 and a camp-enabled control, Skadovsk 19, and a Duty seat at Rostok. Record job, faction, use_camp, cover position containment, registry ID, approved actions, role and sound theme. A save on the wrong level or an unoccupied seat is inconclusive.
- Fresh animpoint: normal scheme registration before and after filling approved actions yields one member with refreshed roles. Require observed story or joke playback for stalker, dolg and freedom at real jobs.
- Recovery: expired instrument start, late/wrong callback, and director departure return camp to idle and permit another sequence.
- Membership: repeated leave and transfer keep a single owner and correct counts, including interrupted/re-entered jobs.
- Playback: combat interrupts the sequence, group reactions finish before advancing, unrelated sounds do not hold the ending open.
- Props and poses: cancel after server creation and before client attachment, verify no orphan prop and a later attach succeeds. Verify cached pose holds for its interval.
- Save/load: load a pre-update save and verify current camp members and playable sequences are rebuilt.
- Manual inspection: voices, audibility, animations and displayed props. Capture baseline before targeted seat edits. No zone additions in this iteration.

## Audio filename changes

- bandit_1/talk/jokes/joke_ fills the gap at 23 with the consecutive higher-numbered files.
- bandit_2/talk/intros/intro_joke_ fills the gap at 6 with the consecutive higher-numbered files.
- csky_1/talk/intros/intro_joke_ fills the gap at 5 with the consecutive higher-numbered files.
- military_3/talk/intros/intro_joke_ fills the gap at 5 with the consecutive higher-numbered files.
- stalker_1/talk/intros/intro_joke_ fills the gap at 5 with the consecutive higher-numbered files.
- stalker_3/talk/jokes/joke_ fills the gap at 20 with the consecutive higher-numbered files.

## Validation

- Original v2.1.1 baseline, Claude Test, Quark, isolated copy claude_campfire_rostok, run 20261204-194100. Loaded l05_bar and completed, but no Duty NPC occupied a target job during the observation window. Result UNCLEAR.
- Version 2.1.2 passed the workspace static check with seven shared-file override warnings. ZIP integrity verified. All 446 source OGG hashes are present and every shipped numbered file is reachable with the packed Anomaly sound paths.
- Version 2.1.2 regression and playback are pending MO2 setup and launch. No job or zone edits were included.
- Version 2.1.2 live link, Claude Test, Quark, save claude_test in Truck Cemetery. Run 20261204-194854 passed basics (3 checks). Run 20261204-195104 passed membership (5), sequence_cleanup (3), hold_pose (1) and prop_cancel (4), with a successful save reload between scenarios.
- The four regression scenarios use fixtures inside the game. Natural playback at Yanov, Skadovsk and Rostok, and testing in G.A.M.M.A, are pending.

- Single Quark launch 20261204-210647 in Test Profile, v2.1.2 live link, supplied test_yanov, test_rostok, test_zaton, test_kordon and test_swamp. Natural jokes observed at Rostok (Duty), Skadovsk (Loner seat 21), Cordon (Loner), and the Great Swamps (Clear Sky). Yanov's seat 05 and Skadovsk's seat 19 were empty. Yanov seat 09 was occupied by a Freedom NPC inside zone 12481 with use_camp=false. The same NPC registered and played a scheduled joke when the test enabled the job in memory.
- The Test Profile spawn (Radio_Remastered.5) places table spots 05 and 09 within the 10.02 m jup_a_6_camp_mlr sphere, at 6.61 m and 9.74 m from its center. v2.1.3 applies fixed DLTX overrides for these two reached sections. The packaged override still needs a post-install game check.

## Additional Music

v2.2.0 incorporates the supplied combined Additional Music v2 folder. The engine's NPC pool uses 64 numbered slots and the supplied files start after gaps. The extended tracks use a dedicated asset folder and are opened one at a time when selected by a guitar or harmonica story. The selector weights the standard engine theme by its registered track count and each added recording equally. Playback is per camp and uses the existing camp cleanup paths.

Before a game launch, verify the packed filenames, original inventory hashes, and the lower and upper selectable index for both instruments. For an in-game regression, observe both instruments, interrupt one with combat or a camp exit, and listen for positional audio while moving around the NPC. Check concurrent playback in two nearby camps if the save permits. A missing instrument attempt is inconclusive.
- Static check passed with the seven existing shared-file override warnings. Package verification matched all 477 music hashes, retained the existing audio and confirmed both selectable ranges. The music_pool fixture and listening checks are pending a game launch.

## Optional music installer

The 2.2.1 FOMOD always installs the base mod. The Additional Music checkbox starts off and installs 477 recordings plus their credits when selected. The mandatory data stays at src/gamedata to preserve the existing MO2 development junction. The numbered option folder holds only the additional assets. A fresh game session discovers the optional pack lazily, once per instrument. An absent pack uses the standard theme before any extended track is selected. A missing selected recording in a partial pack falls back to the stock theme.

Test the two installer selections against the packed file manifest. For the game runner, exercise absent and present options with identical stock registrations, and have the fixture remove a selected file from the simulated VFS to verify fallback. Installing over an older merged copy should use MO2 Replace so old files do not remain.
- Manifest checks on the built ZIP: 455 default files with no additional tracks, or 933 files when Additional Music is selected. All 923 audio hashes match v2.2.0. Both FOMOD XML files parse. Static script checks passed with the existing seven override warnings. MO2 UI and playback tests are pending.

## Reliability follow-up

- Props: existing inventory item remains after detach. A temporary prop is removed only if its section and owner still match. Cancel between creation and online attachment. A retry keeps its original queue key. Test camp exit and actor unload as cleanup paths.
- Camp lifecycle: remove a camp with an active story, then attempt a stale member update and a new registration. Expect stopped audio, cleared affiliation and harmless late calls. Test leaving and returning to a live camp and changing levels.
- Sound: a rejected teller line retries within a fixed deadline, an unregistered instrument cannot direct a camp, and an unavailable transition can yield to another eligible event. Listener reactions remain best-effort.
- Validate story definitions once on first use. Missing or nonconsecutive definitions must never enter playback.
- Navigation: a spot reservation follows the accepted destination and is released on exit. Check two NPCs whose first choice is the same slot.
- v2.2.2, Test Profile, Quark, one run 20261204-230414 across test_swamp, test_yanov and test_rostok. Eleven PASS, one UNCLEAR, 45 individual checks passed and zero failed. Yanov Freedom table 09, Rostok Duty and Great Swamps Clear Sky all played natural jokes. Yanov table 05 was empty and no Duty NPC occupied a Yanov target job.
- The Great Swamps profile sample counted two full camp lookups in 30 seconds with 41 online zones at the start. It does not establish a frame-time bottleneck or cover a campfire-point-heavy save. No spatial indexing or broad override rewrite in this build.
- Static checks and both FOMOD selections passed package validation. All 923 audio hashes match v2.2.1. Optional recording playback and the G.A.M.M.A profile have yet to be checked in game.

## Simplification pass

- Verify one mutable roster is shared by the camp and its sound manager. Transfer, departure and teardown must remove the correct speaker from both consumers. Keep separate rosters for standalone sound managers.
- Verify one pass over approved actions recognizes both string names and animpoint entries. Repeated registration after the approved list fills refreshes all roles. Preserve the existing director and listener selection rules.
- Load the upstream animation manager and apply a camp prop wrapper at game start. Confirm that a prop-only action uses the existing ownership and retry behavior, and that a mixed animation action also forwards its non-prop fields to the upstream handler. Keep the existing story and instrument playback regression scenarios.
- Replaced the two full sound config copies with DLTX edits. Check that the game loads a modified story and the new sound theme, and still exposes the old theme IDs. Simulating both patches over Anomaly’s reference files reproduced every previous sound and story setting.
- v2.2.3, Quark, Test Profile, one run 20261204-231652 with test_swamp, test_yanov and test_rostok. Ten PASS and one UNCLEAR, 50 individual checks passed and zero failed. Verified the upstream animation manager, prop wrapper and mixed-action forwarding, shared roster, effective DLTX story and sound edits, and ownership, sound and navigation regressions.
- Natural joke playback at Yanov table 09 (Freedom) and Great Swamps (Clear Sky). Rostok Duty played a joke after the runner scheduled the story. Yanov table 05 remained unoccupied and no Duty NPC occupied a target job. No fatal or Lua runtime errors in the game log.
- Archive integrity verified. All 923 audio hashes match v2.2.2. The three focused replacements ship 1,040 fewer lines than the retired shared overrides. G.A.M.M.A profile and audible playback of optional recordings remain unverified.

## 2.2.4 review follow-up

- Check an occupied Rostok camp with Snitch and an eligible joke teller. Include a candidate who has the intro but lacks a later line.
- Save with a spawned instrument or food prop attached. Reload and verify recorded items are reclaimed or removed by exact ID, and that borrowed items survive.
- Take a campfire-point occupant offline while its camp stays loaded. Verify both membership and vertex are cleared and a new NPC can sit there.
- Run a group reaction with two eligible listeners and listen for both voices. Verify story cleanup waits for its participants.
- Keep Campfire Expanded above No harmonica. Players can put G.A.M.M.A. Better Mercs Voices above Campfire Expanded to keep its overlapping recordings.

- Validation: workspace static checks passed. LuaJIT 2.0 fixtures passed storyteller eligibility, concurrent reactions, restored prop ownership, and repeated offline cleanup. Archive verification passed both options and matched all 923 audio hashes to 2.2.3. Expand confirmed that 2.2.4 was tested in game before the stable release.

## 2.2.5 group sound slot

- Finding (verified): `joke` and `intro_joke` use `group_snd = true`. In vanilla `sound_theme.script` the flag `can_play_group_sound` belongs to the theme, so one NPC anywhere speaks it at a time. It is set when a line starts and cleared in `npc_sound:callback` when the sound ends.
- Reference run `20261206-080149` (v2.2.4, profile `v35 - anti-stutter`, Quark, save `rostok_dialog`, scenario `bar_diag`): with camps 17270, 17271 and 17272 talking at once, the second camp's intro played, its joke was rejected for 10 s and the story was cancelled ("could not start theme joke", also seen in Expand's own session for NPC 58929 of camp 17272). Each cancellation fell inside another camp's joke by the timeline.
- Fix: `sound_manager:set_story` refuses a story while one of its teller themes has a busy group slot. A pending teller line keeps waiting up to 90 s (10 s for other rejections) before the story is cancelled.
- Not changed in 2.2.5: instrument timeouts ("Instrument start timed out"). The note here said the director's animpoint picked another action in that window. **Wrong** (corrected 2026-12-08): in run `20261206-080149` the director switched to the instrument action (`animpoint_sit_knee_guitar`, `animpoint_sit_ass_harmonica`) and left it only when the 10 s deadline reset the camp. See 2.3.0.
- Test: scenario `group_busy` (fixtures). Natural playback with two overlapping camps still needs a listen in game.
- Reproduce the 2.2.4 problem: load `rostok_dialog`, wait for two camps to tell jokes within the same minute; the later camp plays its intro, then goes quiet.

## 2.2.6 late camp zone

- Report (Expand and another user, 2026-12-06): camps talk when a save is loaded inside a crowded place, not when the player walks in during a running game.
- Verified in code: vanilla `xr_animpoint:start` asks `get_current_camp(vertex_position)` once. `start` runs when the NPC begins the seat (`action_animpoint:initialize`, or `execute` while `started` is false) and is never repeated while the seat stays started. `xr_walker` and `xr_campfire_point` re-check every update and heal themselves; only animpoint seats (every logged Bar seat) do not.
- Inference, not observed: an NPC that starts its seat before the camp zone object is online, or whose zone went offline and came back (the old camp is `destroyed`, the seat keeps its `camp` field), stays outside the camp. Loading a save brings zones before NPCs (lower ids), so it never shows.
- Fix: `sr_camp.script` `adopt_seated_npcs`, run once on the zone's first `update()`. It scans `db.storage` once (online NPCs only, no per-frame work) for animpoint seats with `use_camp`, `started`, no live camp and a seat position inside the zone, and calls the seat's own `stop()`. The vanilla `execute()` then calls `start()` and registers the camp. Logs "Camp <id> adopts seated NPC <id> that started before the zone" for each restart. If that line never shows in real play, the lead was wrong.
- Test: scenario `late_camp` (fixtures: campless, destroyed-camp, live-camp, outside, not-started and opted-out seats; runs once per zone). Real proof is a walk-in in game: approach the Bar from another level, then look for the log line and for jokes.
- Expand confirmed in game on 2026-12-06 ("works") that 2.2.6 fixes the walk-in silence; 2.2.5 and 2.2.6 were released together as 2.2.6. Which of the two fixes (group slot, late zone) mattered in his test is not separated.
- Reproduce: walk from the Garbage into the Rostok Bar (or leave and re-enter its zone area), wait one story period (25-120 s idle) near a table.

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

## Publication provenance

Expand confirmed that the original Campfire Expanded author gave him permission to modify the freeware mod and post the modified version publicly. The original package did not carry a license file. Preserve upstream attribution and avoid assigning a new license to upstream material. Expand confirmed that the permission also covers the 477 recordings bundled in the Additional Music option.
