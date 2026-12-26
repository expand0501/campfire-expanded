# Campfire Expanded 3.0.0 plan (2026-12-26)

All parts coded 2026-12-26, offline tests `tests/unit/camp_test.lua`, in-game runs in `history.md` ("3.0.0 test runs"). Built 2026-12-26 on Expand's request, not published. Includes the unpublished 2.6.1 (get_camp crash, log warning, installer note).

## Agreed by Expand

- No repeats: remember recent stories and extra songs across all camps, not saved, jokes exempt. **Fixed**: about 5 stories, 30 songs.
- Music volume for the Additional Music tracks only: **MCM** slider, 100 %. `sound_object.volume`, set after `play_at_pos`.
- On-screen warning for the wrong load order: one PDA-style message after loading a save. **Fixed**, no switch.
- Ask a seated camp NPC for a song or a story: the camp makes it its next event, or the NPC declines. **MCM** on/off, on. **Fixed**: free, cooldown about 5 min per camp. New lines in English and Russian (skill `gamma-dialogue`).
- More music at night, stories by day: **MCM** switch, on by default (Expand).
- Walking joke cut off when the teller sits down. Cause (read in code, not reproduced): `xr_animpoint:start` registers him in the camp, `can_talk` in `campfire_expanded_walk_talk` fails on `registred_camp`, `sound_manager:update` cancels the story. Agreed (Expand, 2026-12-26): that check only when a talk starts; the camp starts no event or idle line while its member is in `current_talk()`.

- After a death at the camp, for about 3 min (**MCM** slider, 0 = off):
  - Agreed: songs go on (**MCM** switch, on by default); fitting short lines from Corpse Dragging's grave list (`mods/corpse-dragging/docs/grave-lines.md`, `cdr_lines.script`: per voice, checked by recording length, spoken through the NPC's own sound player, so lips and NPC Subtitles work).
  - The time (slider, 3 min by default, real time) counts from the moment the camp is calm; another death starts it again; not saved.
  - No jokes, also no walking jokes by its members. Once the camp is calm one member says one short line, once per death; after that only `s_story_8` (Lianov's group), `s_story_9` (vanished at the Radar) or `s_story_4` (Dark Stalker, "maybe I'll die tomorrow too"), one per death. Russian only: otherwise just the short line.
  - The lines get their own copy here: Campfire Expanded must work without Corpse Dragging.
  - An NPC in combat has usually left the camp before he dies (inference): remember each NPC's last camp for a few minutes (**fixed**), don't rely on `registred_camp` at death. Dead attackers don't count.

## Lines of the camp request (approved by Expand 2026-12-26, coded)

The topics are offered only by a member of a camp. Not offered: the song at a music share of 0 %, the story at 100 %.
Topics: `on_specific_character_dialog_list` (works on both engines, used by Immersive Tasks). Ecologists get their own dialog with «вы».

| When | English | Russian | Ecologists, if different |
|---|---|---|---|
| Player asks for a song | Play something. | Сыграй что-нибудь. | Сыграйте что-нибудь. |
| Player asks for a story | Tell us something. | Расскажи что-нибудь. | Расскажите что-нибудь. |
| Accepted, song | All right. Give us a minute. | Ладно. Сейчас. | |
| Accepted, song | Fine. Sit down, then. | Можно. Садись тогда. | Можно. Садитесь тогда. |
| Accepted, story or joke | All right. Listen, then. | Ладно. Слушай тогда. | Хорошо. Слушайте тогда. |
| Accepted, story or joke | Fine. There's one. | Можно. Есть одна. | |
| Nobody can play | Nobody here plays. | Здесь никто не играет. | |
| Nobody can tell one, or nobody to react | Not here. Nobody's got anything to tell. | Не здесь. Рассказывать некому. | |
| A story or song is on, or about to start | Let this one finish first. | Пусть сначала это закончится. | |
| Asked within 5 min of the last request | Again? Come back later. | Опять? Попозже подходи. | Опять? Подойдите попозже. |
| Those who could are fresh from a fight | Not now. The fight's barely over. | Не сейчас. Только из боя. | |
| Mourning: story, or song with songs switched off | Not now. We just lost one of ours. | Не сейчас. Мы только что своего потеряли. | |

## Rejected

- Silence during emissions. Subtitles here (NPC Subtitles has them).
