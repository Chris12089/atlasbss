-- Decompiled with Potassium's decompiler.

local Value = game.ReplicatedStorage.WindShrineCooldown.Value;

return function(p1) -- Line: 5, Name: init
    -- upvalues: Value (copy)
    p1:AddOverrideEvent({
        StartReqs = { {
                Type = "Have Bees",
                Amount = 1
            } },
        FinishReqs = {
            {
                Type = "System Cooldown",
                Tag = "WindShrine",
                Length = Value
            }
        },
        Start = {
            Say = { function() -- Line: 20
                    -- upvalues: Value (ref)
                    local v2 = require(game.ReplicatedStorage.ClientStatCache):Get();

                    if not v2 then
                        return "You may only donate once per hour.";
                    end;

                    local StatTools = require(game.ReplicatedStorage.StatTools);
                    local v3 = Value - (require(game.ReplicatedStorage.OsTime)() - (StatTools.GetLastCooldownTime(v2, "WindShrine") or 0));

                    return "You may only donate once an hour (Come back in " .. require(game.ReplicatedStorage.TimeString)(v3) .. ")";
                end }
        }
    });
    p1:AddEvent({
        Ongoing = {
            Say = { "Would you like to make an offering to the Wind Shrine?", function() -- Line: 100
                    require(game.ReplicatedStorage.Gui.WindShrineGui).Open();

                    return "#Invisible";
                end },

            OnComplete = function() -- Line: 109, Name: OnComplete
                require(game.ReplicatedStorage.Events).ClientCall("WindShrineTrigger");
            end
        }
    });
    p1:AddEvent({
        Ongoing = {
            Say = { "You may only donate once an hour." }
        }
    });
    p1:AddEvent({
        Ongoing = {
            Say = { "Errors blow all around you?" }
        }
    });
end;