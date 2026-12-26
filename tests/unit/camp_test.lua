-- Camp events of 3.0.0 without the game: mourning, no repeats, night music, the walking joke that goes on at the camp.
-- Runs the real sr_camp, mourning, walk_talk and sound_manager scripts; voices, seats and the engine are small models.
local T = require("harness")

local function class(name)
	local env, c = getfenv(2), {}
	c.__index = c
	env[name] = setmetatable(c, { __call = function(_, ...)
		local o = setmetatable({}, c)
		o:__init(...)
		return o
	end })
end

local STORIES = "s_story_1, s_story_2, s_story_3, s_story_4, s_story_5, s_story_6, s_story_7, s_story_8, s_story_9, s_story_10, s_story_11, test_story"

local function world(cfg)
	local w = { now = 1000, hour = 12, told = {}, lines = 0, joking = false, fighting = {}, cb = {}, busy = 0 }
	cfg = cfg or {}
	local values = { pause_min_ms = 1000, pause_max_ms = 1000, music_share = cfg.music_share or 0, night_music = cfg.night_music,
		grief_ms = cfg.grief_ms or 180000, grief_songs = cfg.grief_songs ~= false, music_volume = 1, requests = true, walk_talk = true, walk_pause_ms = 0 }
	local settings = { get = function() return values end, log = function() end }
	w.storage = {}
	for id = 1, 3 do
		local scheme = { approved_actions = { { name = "sit" }, { name = "play_guitar" } } }
		w.storage[id] = { active_scheme = "camp", camp = scheme, object = { id = function() return id end, alive = function() return w.dead ~= id end,
			best_enemy = function() return w.fighting[id] end, movement_type = function() return 0 end, mental_state = function() return 0 end } }
	end
	local stubs = {
		class = class, time_global = function() return w.now end, db = { storage = w.storage }, printf = function() end,
		campfire_expanded_settings = settings, level = { get_time_hours = function() return w.hour end },
		parse_names = function(s) local t = {} for n in s:gmatch("[%w_]+") do t[#t + 1] = n end return t end,
		ini_file = function() return { r_string_ex = function(_, _, k) return k == "stories" and STORIES or k == "guitar_themes" and "test_guitar" or "none" end } end,
		RegisterScriptCallback = function(n, f) w.cb[n] = f end, xr_sound = { sound_table = {}, set_sound_play = function() end },
		campfire_expanded_fight = { rested = function(id) return not w.fighting[id] end },
		campfire_expanded_walk_talk = { talks_in_camp = function() return w.joking end },
		campfire_expanded_grief_lines = { start = function() w.lines = w.lines + 1 return { ends = w.now + 3000 } end,
			step = function(s, now) return now < s.ends end },
		move = { walk = 0, run = 1 }, anim = { danger = 1 }, IsWounded = function() return false end,
		xr_meet = { is_meet = function(npc) return w.facing == npc:id() end },
	}
	stubs.sound_manager = {
		eligible_speaker = function(id) return w.facing ~= id and w.storage[id].object:alive() and not w.fighting[id] end,
		story_available = function(id) return id ~= "none" end,
		can_tell_story = function() return true end, can_react = function() return true end, can_play_theme = function(_, n) return n == "play_guitar" end,
		sound_manager = function() return {
			is_finished = function() return w.now >= w.busy end, update = function() end, cancel_story = function() w.busy = 0 end,
			set_storyteller = function() end, unregister_npc = function() end,
			set_story = function(_, id) w.told[#w.told + 1] = id w.busy = w.now + 5000 return true end } end,
	}
	w.mourning = T.load_script("campfire_expanded_mourning", stubs)
	stubs.campfire_expanded_mourning = w.mourning
	stubs.bind_camp = { camps = {}, camp_binder = {} }
	w.sr = T.load_script("sr_camp", stubs)
	w.mourning.on_game_start()
	w.camp = w.sr.CCampManager({ id = function() return 77 end, inside = function() return false end })
	stubs.bind_camp.camps[77] = { object = w.camp.object, camp = w.camp }
	w.stubs = stubs
	for id = 1, 3 do w.camp:register_npc(id) end
	function w.run(ms)
		for _ = 1, ms / 250 do
			w.now = w.now + 250
			w.camp:update()
		end
	end
	return w
end

T.test("long stories do not repeat within five, jokes keep their share", function()
	math.randomseed(7)
	local w = world()
	w.run(30000 * 1000 / 4)
	T.ok(#w.told > 400, "stories told: " .. #w.told)
	local recent, jokes = {}, 0
	for _, id in ipairs(w.told) do
		if id == "test_story" then
			jokes = jokes + 1
		else
			for _, r in ipairs(recent) do T.ok(r ~= id, id .. " repeated") end
			recent[#recent + 1] = id
			if #recent > 5 then table.remove(recent, 1) end
		end
	end
	T.near(jokes / #w.told, 4 / 15, 0.06, "joke share")
end)

T.test("a death stops the event, then one line, one fitting story, no jokes until the time is over", function()
	local w = world()
	w.run(8000)
	T.eq(#w.told, 1)
	w.dead, w.fighting[1], w.fighting[2] = 3, true, true
	w.cb.squad_on_npc_death(nil, { id = 3 })
	w.camp:unregister_npc(3)
	w.run(250)
	T.eq(w.busy, 0, "running story stopped")
	w.run(60000)
	T.eq(#w.told, 1, "quiet in the fight")
	T.eq(w.lines, 0)
	w.fighting = {}
	w.run(170000)
	T.eq(w.lines, 1)
	T.eq(#w.told, 2, "one story")
	T.ok(({ s_story_4 = 1, s_story_8 = 1, s_story_9 = 1 })[w.told[2]], w.told[2])
	T.ok(w.mourning.in_grief(1))
	w.run(60000)
	T.ok(not w.mourning.in_grief(1), "over")
	T.ok(#w.told > 2, "normal again")
end)

T.test("a member who left to fight still counts, a stranger and a late death do not", function()
	local w = world()
	w.camp:unregister_npc(3)
	w.cb.npc_on_death_callback({ id = function() return 9 end })
	T.ok(not w.mourning.in_grief(1), "stranger")
	w.now = w.now + 301000
	w.cb.npc_on_death_callback(w.storage[3].object)
	T.ok(not w.mourning.in_grief(1), "late")
	w.camp:register_npc(3)
	w.camp:unregister_npc(3)
	w.cb.npc_on_death_callback(w.storage[3].object)
	T.ok(w.mourning.in_grief(1), "member")
end)

T.test("the camp is not calm while members who left still fight; old visitors are no members", function()
	local w = world()
	w.camp:unregister_npc(1)
	w.now = w.now + 301000
	w.camp:unregister_npc(2)
	w.fighting[2] = true
	w.cb.squad_on_npc_death(nil, { id = 3 })
	T.ok(not w.mourning.in_grief(1), "left long ago")
	T.ok(w.mourning.in_grief(2), "left to fight")
	w.run(30000)
	T.eq(w.lines, 0)
	w.fighting[2] = nil
	w.run(2000)
	T.eq(w.lines, 1)
end)

T.test("mourning off", function()
	local w = world({ grief_ms = 0 })
	w.cb.squad_on_npc_death(nil, { id = 3 })
	T.ok(not w.mourning.in_grief(1))
end)

T.test("songs while mourning follow the switch", function()
	for _, on in ipairs({ true, false }) do
		local w = world({ music_share = 100, grief_songs = on })
		w.cb.squad_on_npc_death(nil, { id = 3 })
		w.run(12000)
		T.eq(w.camp.active_state, on and "guitar" or "idle")
	end
end)

T.test("night raises the music share, never from 0", function()
	local function share(cfg, hour)
		local w, songs = world(cfg), 0
		w.hour = hour
		for _ = 1, 3000 do
			w.camp:start_next_event()
			if w.camp.active_state == "guitar" then songs = songs + 1 end
			w.camp:reset_to_idle()
		end
		return songs / 3000
	end
	T.near(share({ music_share = 35, night_music = true }, 12), 0.35, 0.04)
	T.near(share({ music_share = 35, night_music = true }, 23), 0.67, 0.04)
	T.near(share({ music_share = 35, night_music = false }, 23), 0.35, 0.04)
	T.eq(share({ music_share = 0, night_music = true }, 23), 0)
end)

T.test("the camp waits for a walking joke", function()
	local w = world()
	w.joking = true
	w.run(60000)
	T.eq(#w.told, 0)
	w.joking = false
	w.run(20000)
	T.ok(#w.told > 0)
end)

T.test("a walking joke goes on at a camp, a new one does not start there", function()
	local w = world()
	local eligible
	w.stubs.alife_object = function() return { group_id = 5 } end
	w.stubs.db.actor = { position = function() return {} end }
	w.stubs.db.OnlineStalkers = { 1, 2 }
	local pos = { distance_to_sqr = function() return 1 end }
	w.stubs.db.actor.position = function() return pos end
	for id = 1, 2 do w.storage[id].object.position = function() return pos end w.storage[id].registred_camp = nil end
	w.stubs.sound_manager.sound_manager = function(_, roster, check)
		eligible = check
		return { npc = roster, set_storyteller = function() end, set_story = function() return true end, update = function() end,
			is_finished = function() return false end, cancel_story = function() end }
	end
	local talk = T.load_script("campfire_expanded_walk_talk", w.stubs)
	talk.on_game_start()
	w.now = 100000
	w.cb.actor_on_update()
	T.ok(talk.current_talk(), "started")
	T.ok(not talk.talks_in_camp(77))
	w.storage[1].registred_camp = 77
	T.ok(eligible(1), "goes on")
	T.ok(not talk.can_talk(1), "no new talk")
	T.ok(talk.talks_in_camp(77))
	w.fighting[1] = true
	T.ok(not eligible(1), "a fight ends it")
end)

T.test("added recordings do not repeat, the small pack too", function()
	for theme, c in pairs({ play_guitar = { 30, 124 }, play_harmonica = { 10, 19 } }) do
		local played, volume = {}, nil
		local w = world()
		w.stubs.campfire_expanded_settings = { get = function() return { music_volume = 0.5 } end }
		w.stubs.sound_theme = { theme = { [theme] = { class_id = "npc_sound", npc = { [1] = { max = 0 } } } } }
		w.stubs.getFS = function() return { exist = function() return true end } end
		w.storage[1].object.position = function() return {} end
		w.stubs.sound_object = setmetatable({ s3d = 0 }, { __call = function(_, path)
			played[#played + 1] = path
			local s = { play_at_pos = function() end }
			return setmetatable(s, { __newindex = function(_, k, v) if k == "volume" then volume = v end end })
		end })
		local sm = T.load_script("sound_manager", w.stubs)
		local m = sm.sound_manager("x")
		for _ = 1, 2000 do m:play_extended_music(1, theme) end
		T.ok(#played > 1500)
		T.eq(volume, 0.5)
		for i = 1, #played do
			for k = math.max(1, i - c[1]), i - 1 do T.ok(played[k] ~= played[i], theme .. " repeated") end
		end
	end
end)

-- The request dialogs on top of the camp model.
local function request_world(cfg)
	local w = world(cfg)
	w.talking = false
	w.stubs.db.actor = { is_talking = function() return w.talking end }
	w.stubs.sr_camp = w.sr
	w.community = "stalker"
	w.stubs.character_community = function() return w.community end
	w.stubs.dialogs = { who_is_npc = function(_, npc) return npc end }
	w.stubs.game = { translate_string = function(id) return id end }
	w.camp.object.inside = function() return w.inside ~= false end
	w.camp.active_state_time = 1e9 -- no event of its own
	for id = 1, 3 do w.storage[id].object.position = function() return {} end end
	w.req = T.load_script("campfire_expanded_request", w.stubs)
	function w.ask(kind, id)
		w.req["ask_" .. kind](nil, w.storage[id or 1].object)
		return (w.req.get_answer():gsub("st_campfire_expanded_", ""))
	end
	return w
end

T.test("a requested story starts after the dialog, then the camp wants a pause", function()
	local w = request_world()
	w.talking = true
	T.ok(w.ask("story"):find("^yes_story_%d$"), w.req.get_answer())
	T.eq(w.ask("story"), "busy")
	w.run(60000)
	T.eq(#w.told, 0, "waits for the end of the talk")
	w.talking = false
	w.run(7000)
	T.eq(#w.told, 1)
	T.eq(w.ask("story"), "busy")
	while w.camp.active_state ~= "idle" do w.run(250) end
	T.eq(w.ask("story"), "again")
	w.community = "ecolog"
	T.eq(w.ask("story"), "again_polite")
	w.now = w.now + 300000
	T.ok(w.ask("story"):find("^yes"))
end)

T.test("a requested song: the camp takes the instrument, a request nobody can start ends", function()
	local w = request_world()
	T.ok(w.ask("song"):find("^yes_song"))
	w.run(1000)
	T.eq(w.camp.active_state, "guitar")
	w.sr.start_guitar(w.storage[w.camp.director].object)
	T.eq(w.camp.request, nil)
	w = request_world()
	w.ask("song")
	w.fighting = { true, true, true }
	w.run(31000)
	T.eq(w.camp.request, nil)
	T.eq(w.camp.active_state, "idle")
end)

T.test("the asked NPC counts although the talk took him out of his seat", function()
	local w = request_world({ music_share = 35 })
	w.camp:unregister_npc(1)
	for id = 2, 3 do w.camp:unregister_npc(id) w.storage[id].camp.approved_actions = { { name = "sit" } } w.camp:register_npc(id) end
	T.ok(w.req.song_offered(nil, w.storage[1].object), "topic stays")
	T.ok(w.ask("song", 1):find("^yes"), "he can play")
	w = request_world()
	for id = 1, 3 do w.camp:unregister_npc(id) w.storage[id].camp.approved_actions = { { name = "sit" } } w.camp:register_npc(id) end
	T.eq(w.ask("song"), "nobody_song")
end)

T.test("the asked NPC does it himself; another one only when he can't, or stays busy for 10 s", function()
	for _, kind in ipairs({ "song", "story" }) do
		for id = 1, 3 do
			for _ = 1, 10 do
				local w = request_world()
				w.ask(kind, id)
				w.run(1000)
				T.eq(w.camp.director, id, kind)
			end
		end
	end
	local w = request_world()
	w.camp:unregister_npc(1) w.storage[1].camp.approved_actions = { { name = "sit" } } w.camp:register_npc(1)
	T.ok(w.ask("song", 1):find("^yes"))
	w.run(1000)
	T.ok(w.camp.director == 2 or w.camp.director == 3, "he can't play: another one at once")
	w = request_world()
	w.facing = 1
	w.ask("song", 1)
	w.run(5000)
	T.eq(w.camp.active_state, "idle", "waits for him")
	w.facing = nil
	w.run(1500)
	T.eq(w.camp.director, 1)
	w = request_world()
	w.facing = 1
	w.ask("song", 1)
	w.run(12000)
	T.ok(w.camp.director == 2 or w.camp.director == 3, "he stays busy: another one")
end)

T.test("the only player of the camp still faces the player: the song waits for him", function()
	local w = request_world()
	for id = 2, 3 do w.camp:unregister_npc(id) w.storage[id].camp.approved_actions = { { name = "sit" } } w.camp:register_npc(id) end
	w.facing = 1
	T.ok(w.ask("song"):find("^yes"))
	w.run(60000)
	T.eq(w.camp.active_state, "idle")
	w.facing = nil
	w.run(2000)
	T.eq(w.camp.active_state, "guitar")
	w = request_world()
	w.ask("song")
	w.fighting = { true, true, true }
	w.run(31000)
	w.fighting = {}
	T.ok(w.ask("song"):find("^yes"), "a dropped request costs no pause")
end)

T.test("a fight is the reason only when someone able fought; no yes before the camp is calm", function()
	local w = request_world()
	for id = 1, 3 do w.camp:unregister_npc(id) w.storage[id].camp.approved_actions = { { name = "sit" } } w.camp:register_npc(id) end
	w.fighting[2] = true
	T.eq(w.ask("song"), "nobody_song")
	w = request_world()
	w.fighting[2] = true
	w.cb.squad_on_npc_death(nil, { id = 3 })
	w.run(2000)
	T.eq(w.ask("song"), "fight")
end)

T.test("fight and mourning refuse, songs by the switch", function()
	local w = request_world()
	w.fighting = { true, true, true }
	T.eq(w.ask("story"), "fight")
	for _, songs in ipairs({ true, false }) do
		w = request_world({ grief_songs = songs })
		w.cb.squad_on_npc_death(nil, { id = 3 })
		w.run(5000)
		T.eq(w.ask("story"), "mourning")
		T.eq(w.ask("song") == "mourning", not songs)
	end
end)

T.test("which topics are offered", function()
	local w = request_world({ music_share = 35 })
	local npc, q = w.storage[1].object, w.req
	T.ok(q.song_offered(nil, npc) and q.story_offered(nil, npc) and not q.song_offered_polite(nil, npc))
	w.community = "ecolog"
	T.ok(not q.song_offered(nil, npc) and q.story_offered_polite(nil, npc))
	w.community = "stalker"
	w.camp:unregister_npc(1)
	w.inside = false
	T.ok(not q.song_offered(nil, npc), "left the camp")
	T.ok(not request_world({ music_share = 0 }).req.song_offered(nil, npc), "share 0")
	w = request_world({ music_share = 100 })
	T.ok(not w.req.story_offered(nil, w.storage[1].object), "share 100")
	w.stubs.sr_camp = {}
	T.ok(not w.req.song_offered(nil, w.storage[1].object), "another sr_camp")
end)

T.test("every answer has a line in both languages", function()
	for _, lang in ipairs({ "eng", "rus" }) do
		local f = assert(io.open(os.getenv("LUA_TEST_SRC") .. "/../configs/text/" .. lang .. "/st_campfire_expanded_dialogs.xml", "rb"))
		local xml = f:read("*a")
		f:close()
		for id in ("ask_song ask_song_polite ask_story ask_story_polite yes_song_1 yes_song_2 yes_song_2_polite yes_story_1 yes_story_1_polite " ..
			"yes_story_2 nobody_song nobody_story busy again again_polite fight mourning"):gmatch("%S+") do
			T.ok(xml:find('"st_campfire_expanded_' .. id .. '"', 1, true), lang .. " " .. id)
		end
	end
end)

return T.run()
