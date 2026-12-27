const Types = require("@s/types")
const Manager = require("@s/core/manager")
const StateConfig = require("@s/core/config").State
const Services = require("@s/services")
const Player = Services.LocalPlayer
const LobFeature = require("@s/features/lobs")
const BombIcons = LobFeature.BombIcons(Services.ReplicatedStorage)

const State = require("@s/state")
const Context = State.Context

const Field = require("@s/movement/field")
const FieldNames = Field.FieldNames
const FindField = Field.Find

const StateHooks = require("@s/listeners/state")
const Hooks = StateHooks.List
const Items = StateHooks.Items

const EnabledTasks = Manager.EnabledTasks
const CancelTask1 = Manager.CancelTask1
const CancelTask2 = Manager.CancelTask2

const Showers = Items.Shower
const Lobs = Items.Lob
const Bubbles = Items.Bubble
const CogSaws = Items.CogSaw
const Flames = Items.Flame

const CrabCoconuts = Items.CrabCoconut
const ComboCoconuts = Items.ComboCoconut
const Coconuts = Items.Coconut

const Precise = Items.Precise
const PreciseGroup = Items.PreciseGroup

const Fields = Items.Field
const server_time = workspace.ServerTime
const clock = os.clock

const Events = require("@s/remotes").Events
const func = getconnections(Events.LocalFX.OnClientEvent)[1].Function
local original: (...unknown) -> ...unknown

const IGNORED = {
	AquaWave = true,
	BeamShot = true,
	BubbleBloatCollect = true,
	CCRocket = true,
	CCRocketCrosshairs = true,
	CCRocketCrosshairsOld = true,
	DiamondDrain = true,
	EggShield = true,
	FallingCoal = true,
	FallingSnowflake = true,
	FieldRectPulses = true,
	GoldenRake = true,
	Gummyball = true,
	GummyStar = true,
	HoneyHammer = true,
	InspireStar = true,
	JellyBeanToss = true,
	KickableCoconut = true,
	KickedComboCoconut = true,
	MechsquitoShot = true,
	OrbExplode = true,
	PartyPopper = true,
	PetalShuriken = true,
	PopStar = true,
	PorcelainDipperAbility = true,
	["Precise Shot"] = true,
	RectPulse = true,
	RingPulse = true,
	ScorchingStar = true,
	SnowballThrow = true,
	SnowflakeBreeze = true,
	SpitBubble = true,
	SpotlightBeam = true,
	StarShowerGuide = true,
	StickerTokenBeam = true,
	SweepArch = true,
	WaterRipple = true,
}
--todo check these
--MarkMeter
--ScreenShake
--SlotSwap

--FieldStar = true,
--IceCube = true,

const function is_hidden(name: string): boolean
	return StateConfig.hide_particles and not StateConfig.hide_particles_bl[name]
end

const function on_event(name: string, t: unknown): ...unknown
	if name == "FallingStar" or name == "BeesmasLightsFallingStar" then
		const data = t :: Types.ShowerEventData

		if data.Target == Player and StateConfig.showers then
			const now = clock()
			Showers[data.Pos] = {
				Start = now,
				End = now + 2,
			}

			EnabledTasks.showers = true
			CancelTask2("showers")
		end

		if is_hidden("Showers") then
			return
		end
	elseif name == "PluckedPetal" then
		const data = t :: Types.PetalEventData

		if (StateConfig.petals or StateConfig.blooms or StateConfig.quest_petals) and FieldNames[data.ZoneName] then
			local bucket = Fields[data.ZoneName] :: Types.FieldBucket
			bucket.Petal[data.GoalPos] = {
				End = clock() + data.Duration,
				Color = data.Color,
			}

			EnabledTasks.petals = true
			CancelTask2("petals")
		end

		if is_hidden("Petals") then
			return
		end
	elseif name == "Lob" then
		if type(t) ~= "table" then
			return original(name, t)
		end
		const data = t :: Types.LobEventData
		if data.Caught ~= nil then
			LobFeature.Caught(Lobs, data.Caught)
		elseif data.Bounce ~= nil then
			if StateConfig.lobs and LobFeature.Bounce(Lobs, data, workspace:GetServerTimeNow(), clock()) then
				CancelTask2("lobs")
			end
		elseif StateConfig.lobs and data.ID ~= nil then
			const lob = LobFeature.Spawn(data, workspace:GetServerTimeNow(), clock(), BombIcons)
			if lob then
				Lobs[data.ID] = lob
				EnabledTasks.lobs = true
				CancelTask2("lobs")
			end
		end

		if is_hidden("Lobs") then
			return
		end
	elseif name == "Bubble" then
		const data = t :: Types.BubbleEventData
		const action = data.Action or "Spawn"

		if action == "Pop" then
			Bubbles[data.ID] = nil
		elseif action == "TurnGold" then
			const bubble = Bubbles[data.ID]
			if bubble then
				bubble.Gold = true
			end
		elseif
			action == "Spawn"
			and (StateConfig.bubbles or StateConfig.pop_star or StateConfig.face_bubbles or StateConfig.face_gbubbles)
		then
			Bubbles[data.ID] = {
				Position = data.Pos,
				Gold = data.Gold,
				End = clock() + (data.Dur or 4),
			}

			EnabledTasks.bubbles = true
			CancelTask2("bubbles")
		end

		if is_hidden("Bubbles") then
			return
		end
	elseif name == "CogSawProjectile" then
		const data = t :: Types.CogSawEventData

		const cog_saw = {
			Start = data.Pos1,
			EndPos = data.Pos2,
			End = clock() + (data.EndTime - server_time.Value),
		}

		CogSaws[cog_saw] = true
		const t1 = State.Task1

		if State.Status == "farm" and t1 and t1.Name == "rbc" then
			Context.Cancelled2 = true
		end
	elseif name == "FallingCoconut" then
		const data = t :: Types.CoconutEventData
		const radius = data.Radius

		if data.Target == Player or data.Combo then
			if radius == 20 then
				CrabCoconuts[data.Pos] = {
					Start = clock(),
					End = clock() + data.FallDuration,
				}

				if State.Status == "farm" then
					Context.Cancelled2 = true
				end
			elseif radius == 13 and data.Friendly then
				if data.Points and StateConfig.combo then
					ComboCoconuts[data.Pos] = {
						End = clock() + data.Dur,
						Points = data.Points,
					}

					EnabledTasks.combo = true
					if StateConfig.combo_field then
						EnabledTasks.combococonutfield = true
						CancelTask1("combococonutfield")
					else
						CancelTask2("combo")
					end
				elseif StateConfig.coconuts or StateConfig.convert_coconut_stand then
					Coconuts[data.Pos] = {
						Start = clock(),
						End = clock() + data.Dur,
					}

					EnabledTasks.coconuts = true
					CancelTask2("coconuts")
				end
			end
		end

		if radius ~= 20 and is_hidden(data.Combo and "Combo Coconuts" or "Coconuts") then
			return
		end
	elseif name == "PrecisionPopUp" then
		const data = t :: Types.TargetEventData

		if data.Player ~= Player or is_hidden("Precise Targets") then
			return
		end
	elseif name == "LocalTargetPracticeBeam" then
		const data = t :: Types.TargetEventData
		const action = data.Action

		if action == "Make" then
			if
				data.Player == Player
				and (
					StateConfig.precise
					or StateConfig.precise_mark
					or StateConfig.convert_precise_stand
					or StateConfig.xflame
				)
			then
				local pos = data.Pos
				local field = FindField(pos)

				if field then
					local id = data.ID
					PreciseGroup[id] = data.FEID

					Precise[id] = {
						Field = field,
						Position = pos,
						End = clock() + 2.5,
						Mark = data.Mark,
					}

					EnabledTasks.precise = true
					EnabledTasks.preciseavoid = true
					EnabledTasks.precisemaintain = true
					CancelTask2("preciseavoid")
				end
			end

			if data.Player ~= Player or is_hidden("Precise Targets") then
				return
			end
		elseif action == "Touch" then
			const target = Precise[data.ID]
			if target then
				target.Touched = true
			end

			if is_hidden("Precise Targets") then
				return
			end
		elseif action == "TurnPurple" and is_hidden("Precise Targets") then
			return
		end
	elseif name == "LocalFlames" then
		const data = t :: Types.FlameEventData

		if data.PID == Player.UserId and (StateConfig.flames or StateConfig.scorching or StateConfig.face_fires) then
			const id = data.P
			const flame = Flames[id]
			const end_time = clock() + math.min(data.T, 12)

			if not flame then
				Flames[id] = {
					Active = true,
					Position = id,

					Dark = data.D,
					End = end_time,
				}

				EnabledTasks.flames = true
				if StateConfig.scorching then
					CancelTask2("xflame")
				end
				CancelTask2("flames")
			else
				flame.Active = true
				flame.Dark = data.D
				flame.End = end_time
			end
		end

		if is_hidden("Flames") then
			return
		end
	elseif name == "FieldStar" then
		const data = t :: Types.GuidingStarEventData
		if data.Type == "Guiding Star" and type(data.Zone) == "string" then
			if data.Action == "Make" then
				const bounds = data.BoundingBox
				Items.Guiding[data.Zone] = {
					Field = data.Zone,
					Position = if bounds then (bounds.Min + bounds.Max) * 0.5 else nil,
				}
				Manager.Cancel("setfield", StateConfig.guiding, State.Task1, "Cancelled")
			elseif data.Action == "Destroy" then
				Items.Guiding[data.Zone] = nil
				for key, star in Items.Guiding do
					if star and star.Field == data.Zone then
						Items.Guiding[key] = nil
					end
				end
			end
		end
	elseif name == "PuffshroomSporeThrow" and StateConfig.puffs_enabled then
		--todo puffs
		--[[ for i,data in pairs(items.puffshroom) do
			export type SporeFXData = {
				read Start: Vector3,
				read End: Vector3,
			}

			export type PuffshroomData = {
				read Position: Vector3,
				read timeleft: TextLabel,
				read rarity: number,
				read level: number,
				Field: string?,
			}

			export type PuffshroomSporeData = {
				read End: number,
				Field: string?,
			}

			if data.Position.X == instance.Start.X and data.Position.Z == instance.Start.Z then
				local timeleft2 = 0
				local time = data.timeleft.Text
				local _,count = string.gsub(time, ":", "")

				if count > 0 or string.find(time, "s", 1, true) then
					local mins, secs
					if count == 1 then mins, secs = string.match(time, "(%d+):(%d+)")
					else secs = string.match(time, "%d+") end

					if mins then timeleft2 += tonumber(mins) * 60 end
					if secs then timeleft2 += tonumber(secs) end
				end

				if timeleft2 < atlas.puffshrooms.mintime or data.level > atlas.puffshrooms.max or data.level < atlas.puffshrooms.min then
					break
				end

				if not data.Field then
					data.Field = findfield(data.Position)
					if not data.Field then items.puffshroom[i] = nil break end
				end

				if atlas.puffshrooms.fieldsbl and atlas.puffshrooms.fieldsbl[data.Field] or
					data.rarity < rarities[atlas.puffshrooms.rarity] or
					data.Field == "Stump Field" and ismobready("StumpSnail") or
					data.Field == "Coconut Field" and ismobready("CoconutCrab") or
					data.Field == "Mountain Top Field" and items.mondo
				then break end

				local time = math.pow((instance.End - instance.Start).magnitude, 0.7) / 6 + 0.2
				items.puffshroomspore[instance.End] = {
					End = os.clock() + time
				}

				manager.tasks.puffshrooms = true
				if manager.task1 and manager.priority.puffshrooms < manager.task1.priority then manager.context.cancelled = true end
				break
			end
		end ]]
	elseif name == "MythicMeteor" then
		--todo meteors
		--[[ local meteor = {
			Position = instance.Pos,
			Size = Vector2.new(instance.Radius, 0),
		}

		items.meteor[meteor] = true
		task.delay(instance.FallDuration, function()
			if items then
				items.meteor[meteor] = nil
			end
		end) ]]
	elseif name == "Triangulate" then
		--todo triangulate
	elseif name == "StarSaw" then
		if is_hidden("Star Saw") then
			return
		end
	elseif IGNORED[name] and StateConfig.hide_particles then
		return
	end

	--[[ if name == "MarkMeter" or name == "ScreenShake" or name == "SlotSwap" then
		setthreadidentity(8)
		const console = assert(State.Console)
		console.Log(name)
		console.Table(t)
		setthreadidentity(2)
	end ]]

	return original(name, t)
end

if func then
	original = hookfunction(func, newcclosure(on_event))
	Hooks[func] = true
end
return true
