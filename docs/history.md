# Campfire Expanded: history

Version notes, build progress, test runs and regression plans, moved from `CLAUDE.md` on 2026-12-08.
New entries: a dated section at the end. Read only when a task needs the past.

## Test plan

- Baseline on installed v2.1.1: inspect occupied Yanov jobs 05 and a camp-enabled control, Skadovsk 19, and a Duty seat at Rostok. Record job, faction, use_camp, cover position containment, registry ID, approved actions, role and sound theme. A save on the wrong level or an unoccupied seat is inconclusive.
- Fresh animpoint: normal scheme registration before and after filling approved actions yields one member with refreshed roles. Require observed story or joke playback for stalker, dolg and freedom at real jobs.
- Recovery: expired instrument start, late/wrong callback, and director departure return camp to idle and permit another sequence.
- Membership: repeated leave and transfer keep a single owner and correct counts, including interrupted/re-entered jobs.
- Playback: combat interrupts the sequence, group reactions finish before advancing, unrelated sounds do not hold the ending open.
- Props and poses: cancel after server creation and before client attachment, verify no orphan prop and a later attach succeeds. Verify cached pose holds for its interval.
- Save/load: load a pre-update save and verify current camp members and playable sequences are rebuilt.
- Manual inspection: voices, audibility, animations and displayed props. Capture baseline before targeted seat edits. No zone additions in this iteration.

## Validation

- Original v2.1.1 baseline, Claude Test, Quark, isolated copy claude_campfire_rostok, run 20261204-194100. Loaded l05_bar and completed, but no Duty NPC occupied a target job during the observation window. Result UNCLEAR.
- Version 2.1.2 passed the workspace static check with seven shared-file override warnings. ZIP integrity verified. All 446 source OGG hashes are present and every shipped numbered file is reachable with the packed Anomaly sound paths.
- Version 2.1.2 regression and playback are pending MO2 setup and launch. No job or zone edits were included.
- Version 2.1.2 live link, Claude Test, Quark, save claude_test in Truck Cemetery. Run 20261204-194854 passed basics (3 checks). Run 20261204-195104 passed membership (5), sequence_cleanup (3), hold_pose (1) and prop_cancel (4), with a successful save reload between scenarios.
- The four regression scenarios use fixtures inside the game. Natural playback at Yanov, Skadovsk and Rostok, and testing in G.A.M.M.A, are pending.

- Single Quark launch 20261204-210647 in Test Profile, v2.1.2 live link, supplied test_yanov, test_rostok, test_zaton, test_kordon and test_swamp. Natural jokes observed at Rostok (Duty), Skadovsk (Loner seat 21), Cordon (Loner), and the Great Swamps (Clear Sky). Yanov's seat 05 and Skadovsk's seat 19 were empty. Yanov seat 09 was occupied by a Freedom NPC inside zone 12481 with use_camp=false. The same NPC registered and played a scheduled joke when the test enabled the job in memory.
- The Test Profile spawn (Radio_Remastered.5) places table spots 05 and 09 within the 10.02 m jup_a_6_camp_mlr sphere, at 6.61 m and 9.74 m from its center. v2.1.3 applies fixed DLTX overrides for these two reached sections. The packaged override still needs a post-install game check.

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

## 3.0.0 test runs

- Run `20261226-211102` (uncommitted 3.0.0, live link, profile `Claude Test`, Quark, save `rostok_dialog`): no scenario ran. Engine FATAL "Saved game doesn't correspond to the spawn". Setup problem, not the mod (verified): the save is from 2026-12-06, the `all.spawn` that wins since (`S.T.A.L.K.E.R. Anomaly Redux X Meadow update 1.6 PBR2`) was installed 2026-12-07, and its GUID isn't in the save. `test_rostok` and `claude_test` carry that GUID; the scenarios use `claude_test` now (Expand).
- Run `20261226-211721` (uncommitted 3.0.0, live link, profile `Claude Test`, Quark, save `claude_test`, Cordon, 15 scenarios, 6 min): 10 PASS, 4 FAIL, 1 UNCLEAR, no Lua error outside the runner's own steps, MCM values unchanged. All FAILs are runner bugs (verified in code): `music_pool` (stub of `math` without `floor`, harmonica pack numbers from before 2.5.1), `camp_rules` (fake NPC without `sound_prefix`), `request_song` / `request_story` (`tostring()` of a function that returned nothing, before the dialog opened). `camp_grief` UNCLEAR: no camp of 3 with a teller; the runner now takes a camp of 2 after 40 s. Fixed, not run again yet: asking a camp and mourning are still unproven in game. Mod fix found in the log: the "could not start theme" line printed `%d` literally (`sound_manager.script`).
- Run `20261226-212926` (same setup, retest of the 5 scenarios that didn't pass): `music_pool` 13 checks passed, then the game crashed before its RESULT line; the other 4 did not run. Crash `_g.script:2840` `clsid` nil from `irdws_float.script:122`: that mod (IRDWS Dynamic Water Surfaces 1.0.0) scans `db.storage`, where the test's fake NPC (`position` only) was still registered until the runner's next tick. Runner bug (verified in both scripts), no Campfire Expanded script in the stack. The runner now cleans up in the tick the last step ends.
- Run `20261226-213200` (same setup, 5 scenarios, 7.5 min): 3 PASS, 1 FAIL, 1 UNCLEAR, no Lua error from the mod, MCM values unchanged. PASS: `music_pool`, `camp_rules`, `request_song` (both topics in the real window, nothing during the talk, song 0.3 s after it; the seated NPC kept his seat and camp). `request_story` UNCLEAR: no teller with a listener within 60 s (the test now waits 150 s). `camp_grief`: story stopped 0.2 s after the death, request refused, burial line audible, no unfitting story; `grief_ends` FAIL = test bug (inference): the camp was empty by then (the only survivor had left to drag the body, CDR), `CCampManager:update` returns early without members, so the field `camp.grief` kept its old value until somebody sits down. The mourning script itself drops the entry on time; the test asks it now.
- Run `20261226-214230` (same setup, `request_story`, `camp_grief`, 4 min): 1 PASS, 1 UNCLEAR, no Lua error from the mod, MCM values unchanged. `request_story` 13 checks passed (story 0.3 s after the talk, told by another member than the asked one). `camp_grief` UNCLEAR: camp 926 had 2 members with tellers only for a short time around 20 s, while the test still wanted 3; it now takes 2 after 15 s. Still not seen in game: the end of mourning, the one fitting story after a death (offline tests cover both), a walking joke going on after the teller sat down, clicking the topics, looks and sound.
- Run `20261226-222445` (same setup plus the change "the asked NPC leads if he can", 3 scenarios, 6 min): `request_story` PASS (14 checks; the asked NPC told it himself although two could). `request_song` FAIL = test bug: the test picked a soldier hostile to the player (log: "npc 20395 is hostile"), who left his seat when the player appeared before him and answered "fight" (inference: the player was his `best_enemy`), which is the intended answer; the test skips hostile NPCs now. `camp_grief` UNCLEAR: only one member sat in camp 926; the test now takes a camp of 2 at once. No Lua error from the mod, MCM values unchanged.
