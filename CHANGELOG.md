# Campfire Expanded changelog

## 3.0.0

New:
- Ask an NPC sitting at a camp for a song or a story (two new dialog topics). He does it after you close the dialog, or another one at the camp if he can't. One request per camp every 5 minutes. MCM: "Ask for a song or story", on by default.
- After a death at a camp the others wait until the fight is over, and one of them says a few words. For 3 minutes the camp then tells no jokes, only a story that fits (long stories exist only in Russian). MCM: "Mourning time" (0 = off) and "Songs while mourning" (on).
- More music at night: from 21:00 to 05:00 camps choose songs more often. MCM switch, on by default.
- MCM slider for the volume of the Additional Music recordings.
- Fewer repeats: camps avoid the stories and Additional Music songs played recently.
- A message on screen after loading a save when another mod, such as G.A.M.M.A. No harmonica, overwrites the mod's scripts.

Fixed:
- A joke told on the way no longer breaks off when the teller sits down at a camp.
- Crash (`xr_walker.script:125`, `get_camp` is nil) when another mod overwrites the mod's `sr_camp.script`. Camp stories and songs still need Campfire Expanded below that mod in MO2.
- The installer and readme now say to put the mod at the bottom of the MO2 mod list.

## 2.6.1 (not published, part of 3.0.0)

- Fix a crash (`xr_walker.script:125`, `get_camp` is nil) when another mod, such as G.A.M.M.A. No harmonica, overwrites the mod's `sr_camp.script`. The game now keeps running and the log names the wrong load order; camp stories and songs still need Campfire Expanded below that mod in MO2.
- The installer and readme now say to put the mod at the bottom of the MO2 mod list.

## 2.6.0

- New MCM section "Merc voice language": English lines (on by default) and Russian lines (off by default). With both on, about half of the Mercs speak each language, and each Merc keeps one.
- Russian-speaking Mercs use the mod's 12 Merc joke and intro recordings, back in their own folder, and tell and react to the long camp stories.
- Fix the general "Russian lines" switch also silencing the Mercs' English jokes. Mercs now follow only their own switches.

## 2.5.1

- Removed 16 accordion tracks from the Additional Music harmonica pool; harmonica players now have 20 added recordings instead of 36.
- Upgrading: use MO2's Replace, or the old accordion files stay on disk.

## 2.5.0

- New MCM section "Voice language": Russian lines and Ukrainian lines can each be switched off.
- With both on, a slider sets how many NPCs tell jokes in Ukrainian (50 % by default), for everyone or per faction (Loners, Bandits, Army, Freedom, Clear Sky). Each NPC keeps one language instead of switching from joke to joke.
- The mod's 176 Ukrainian jokes and intros now have their own folders. Where they had replaced the game's Russian recordings, those play again.
- Upgrading: use MO2's Replace, or the old Ukrainian files stay and play as Russian ones.

## 2.4.1

- Mercs no longer speak Russian. The mod's 12 Merc joke and intro recordings are removed, so GAMMA's English ones play.
- Mercs no longer tell or react to the long camp stories: their lines exist only in Russian. Jokes, laughter and songs stay.

## 2.4.0

- An NPC who was in a fight now waits before telling a story, telling a walking joke or playing a song. New MCM setting "Pause after a fight": 30 s by default, 0 turns it off. Other NPCs who did not fight are not held back.

## 2.3.0

- Fix camp songs never starting: the camp gave up after 10 s, before the musician had put his weapon away and picked up the instrument. It now waits up to 45 s.
- Patrolling NPCs no longer get picked as musicians (their walk kept cancelling the song).
- Additional Music tracks keep playing when the musician greets you.
- A camp tells a story only when another NPC there can react to it. Songs still play without listeners.
- Squads walking near you sometimes tell a joke and laugh. Never in combat, while running or for a lone NPC.
- New MCM page: shortest and longest pause between camp events, music share, walking jokes on/off, pause per squad, debug log.
- Every story or song is followed by a pause; a story no longer keeps the camp busy after it ended.

## 2.2.6

- Fix camps staying silent when you walk into a place in a running game: a seated NPC asks for its camp only once, when it sits down. If the camp zone came online later, or replaced a destroyed one, the NPC stayed outside the camp. A camp zone now restarts such seats once, when it first updates, so the seat finds the camp.

## 2.2.5

- Fix camps losing a joke half way when another camp was telling one: jokes and intros are one slot for the whole game. A camp now starts a story only while its teller slot is free, and a line waiting for the slot is kept for up to 90 s instead of 10 s.

## 2.2.4

- Match camp stories and instrument sequences to tellers who have the required voice lines.
- Restore ownership of temporary animation props when loading a save made during an animation.
- Release camp memberships and seat reservations when campfire-point NPCs go offline.
- Let eligible listeners play group reactions together.
- Document how to keep GAMMA's Merc recordings alongside Campfire Expanded.

## 2.2.3 test build

- Use a shared camp roster for membership and sound playback. Calculate NPC roles in one pass.
- Use a scoped prop handler with the original animation manager for other animation actions.
- Extend the stock story and sound configurations through DLTX.

## 2.2.2 test build

- Retain borrowed props, release exact owned props, and reuse a single timer per request.
- Clean up the camp roster and audio when camps disappear. Track camp IDs in walker and campfire jobs.
- Validate story definitions, skip infeasible camp transitions, and retry blocked teller audio briefly.
- Preserve campfire spot reservations when NPCs change destinations.

## 2.2.1

- Add an MO2 FOMOD with Additional Music unchecked by default.
- Use stock music directly when the optional recordings are absent.

## 2.2.0 test build

- Bundle all 441 guitar and 36 harmonica recordings from Additional Music v2 with source credits.
- Select added recordings alongside stock music and open them only for the NPC playing the instrument.

## 2.1.3 test build

- Enable camp participation at Yanov table spots 05 and 09 inside the existing shared camp zone.

## 2.1.2 test build

- Refresh camp roles after animpoint actions become available.
- Recover from missing instrument callbacks and director departures.
- Keep camp membership consistent when NPCs leave or transfer.
- Hold selected seated poses and cancel pending props when animations end.
- Track audio started by the story and cancel it when the storyteller enters combat.
- Restore 35 inaccessible joke and intro variants and retain legacy sound theme names.
