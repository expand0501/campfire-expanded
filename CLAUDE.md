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
