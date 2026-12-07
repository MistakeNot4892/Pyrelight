/sing/mob_stat
	abstract_type = /sing/mob_stat
	var/name
	var/desc
	var/min_value = 0
	var/max_value = 1.#INF
	var/default_value = 5

/datum/mob_stat_modifier
	var/name
	var/sing/mob_stat/stat
	var/value

/datum/mob_stat_modifier/New()
	stat = RESOLVE_TO_SINGLETON(stat)
	..()

/sing/mob_stat/poise
	name = "Poise"
	desc = "Preparedness and mobility; your ability to dodge, maneuver and strike in combat. Poise is spent to dodge attacks, and to hit enemies with attacks of your own."

/sing/mob_stat/resilience
	name = "Resilience"
	desc = "Physical and mental toughness; your ability to withstand assault. Resilience must be beaten for an attack to wound you, is reduced by successful attacks, and when it reaches zero, you will be defeated."

/sing/mob_stat/spirit
	name = "Spirit"
	desc = "Connection to and understanding of the deeper nature of the world; your ability to shape and fuel workings."

/mob/physical
	VAR_PRIVATE/list/stat_modifiers
	VAR_PRIVATE/alist/stat_scores

/mob/physical/proc/CheckStat(sing/mob_stat/_stat, _threshold)
	return GetStat(_stat) >= _threshold

/mob/physical/proc/GetStat(sing/mob_stat/_stat)
	_stat = RESOLVE_TO_SINGLETON(_stat)
	if(isnull(stat_scores))
		RefreshStats()
	return stat_scores[_stat] || _stat.default_value

/mob/physical/proc/RefreshStats()
	stat_scores = alist()
	for(var/sing/mob_stat/stat as anything in sys_singletons.GetSingletonsOfType(/sing/mob_stat))
		stat_scores[stat] = stat.default_value
	for(var/datum/mob_stat_modifier/mod in stat_modifiers)
		stat_scores[mod.stat] += mod.value
	for(var/sing/mob_stat/stat as anything in stat_scores)
		stat_scores[stat] = clamp(stat_scores[stat], stat.min_value, stat.max_value)
