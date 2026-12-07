var/global/datum/game_system/time/sys_time = new

/datum/game_system/time
	name       = "Time"
	sys_flags  = 0
	tick_delay = 60 SECONDS

	var/const/day_length = 4 HOURS                  // 4 IG days / 1 RL day - 2 hours of daylight, 2 hours of evening.
	var/const/week_length = (24 HOURS) / day_length //  1 RL day /  4 IG days to an IG week.
	var/const/season_length = 28                    // 7 RL days / 28 IG days to a season.

	var/current_year
	var/current_season
	var/current_day
	var/current_hour

	var/list/seasons = list(
		"Summer",
		"Autumn",
		"Winter",
		"Spring"
	)

	var/list/hours = list(
		"midnight",
		"before dawn",
		"dawn",
		"early morning",
		"morning",
		"mid morning",
		"midday",
		"early afternoon",
		"mid-afternoon",
		"late afternoon",
		"twilight",
		"night",
		"late at night"
	)

/datum/game_system/time/New()
	UpdateTime()
	..()

/datum/game_system/time/Tick()
	UpdateTime()

#define IG_SEASON 28
#define RL_DAY    864000
#define IG_DAY    (RL_DAY/4)
#define IG_WEEK   (IG_SEASON/length(seasons))

/datum/game_system/time/proc/UpdateTime()
	var/list/current_time = GetIGTime()
	current_year   = current_time[1]
	current_season = current_time[2]
	current_day    = current_time[3]
	current_hour   = current_time[4]

/datum/game_system/time/proc/GetIGTime(_real_time = world.realtime)
	var/total_days = floor(_real_time / RL_DAY) + 1
	return list(
		(floor(total_days / 28)),
		(seasons[floor((total_days % IG_SEASON) / IG_WEEK)+1]),
		(floor((_real_time % RL_DAY) / IG_DAY)+1),
		(hours[floor(((_real_time % IG_DAY) / IG_DAY) * length(hours)) + 1])
	)

/client/verb/TestTime()
	set name = "Test Time"
	set category = "Debug"
	set src = usr

	to_chat(src, STYLE_NOTICE("It is [sys_time.current_hour] on the [sys_time.current_day]\th day of [sys_time.current_season] in the [sys_time.current_year]\th year."))
