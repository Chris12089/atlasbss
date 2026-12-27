type Config = {
	read king_beetle: boolean?,
	read tunnel_bear: boolean?,
	read crab: boolean?,
	read snail: boolean?,
	read mondo: boolean?,
	read vicious: boolean?,
	read vicious_gifted: boolean?,
	read vicious_daily: boolean?,
	read vicious_ignore: boolean?,
	read vicious_min: number?,
	read vicious_max: number?,
	read aphid: boolean?,
	read ladybug: boolean?,
	read beetle: boolean?,
	read spider: boolean?,
	read mantis: boolean?,
	read scorpion: boolean?,
	read werewolf: boolean?,
	read ant: boolean?,
	read quest_enabled: boolean?,
	read quest_mobs: boolean?,
	read quest_ants: boolean?,
}

export type Boss = { Name: string, Key: string, Spawner: string, Config: string, Field: string? }
export type CombatQuest = { read Type: string, read MonsterType: string? }

const BOSSES: { Boss } = {
	{ Name = "King Beetle", Key = "KingBeetle", Spawner = "King Beetle Cave", Config = "king_beetle" },
	{ Name = "Tunnel Bear", Key = "TunnelBear", Spawner = "TunnelBear", Config = "tunnel_bear" },
	{ Name = "Coconut Crab", Key = "CocoCrab", Spawner = "CoconutCrab", Config = "crab", Field = "Coconut Field" },
	{ Name = "Stump Snail", Key = "StumpSnail", Spawner = "StumpSnail", Config = "snail", Field = "Stump Field" },
}

const MOBS: { [string]: string } = {
	Ladybug = "ladybug",
	["Rhino Beetle"] = "beetle",
	Spider = "spider",
	Mantis = "mantis",
	Scorpion = "scorpion",
	Werewolf = "werewolf",
}

const function mob_config(name: string): string?
	for key, config in MOBS do
		if name:lower():find(key:lower(), 1, true) then
			return config
		end
	end
	return nil
end

const function quest_mob(name: string, quests: { read CombatQuest }?): boolean
	if not quests then
		return false
	end
	for _, quest in quests do
		if quest.Type == "Mob" and quest.MonsterType and name:lower():find(quest.MonsterType:lower(), 1, true) then
			return true
		end
	end
	return false
end

const function quest_ant(quests: { read CombatQuest }?): boolean
	if not quests then
		return false
	end
	for _, quest in quests do
		if quest.Type == "Ant" then
			return true
		end
	end
	return false
end

const function vicious(
	config: Config,
	level: number,
	gifted: boolean,
	last: number?,
	now: number,
	requested: boolean?
): boolean
	if not config.vicious and not requested then
		return false
	end
	if requested and not config.vicious then
		return true
	end
	if config.vicious_gifted and not gifted then
		return false
	end
	if config.vicious_min and level < config.vicious_min or config.vicious_max and level > config.vicious_max then
		return false
	end
	if config.vicious_daily and not (config.vicious_ignore and gifted) and last and now - last < 86400 then
		return false
	end
	return true
end

return { Bosses = BOSSES, MobConfig = mob_config, QuestMob = quest_mob, QuestAnt = quest_ant, Vicious = vicious }
