-- Decompiled with Potassium's decompiler.

local function checkReqs(p1, p2) -- Line: 4
    local Requirements = p2:FindFirstChild("Requirements");

    if Requirements == nil then
        return true;
    end;

    local v3 = require(Requirements);
    local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
    local StatReqs = require(game.ReplicatedStorage.StatReqs);
    local v4 = ClientStatCache:Get();

    return StatReqs.Check(v4, v3), v3;
end;

local u5 = nil;

local function checkOffCooldown(p6, p7, p8) -- Line: 25
    local v9 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if v9 then
        local ToyTimes = v9.ToyTimes;

        if not ToyTimes then
            ToyTimes = {};
            v9.ToyTimes = ToyTimes;
        end;

        local v10 = require(game.ReplicatedStorage.OsTime)();
        local math_floor_ret = math.floor(v10);

        if p7:FindFirstChild("Cooldown") then
            local Value = p7.Cooldown.Value;
            local v11 = math_floor_ret - (ToyTimes[p7.Name] or 0);

            if v11 < Value then
                return false, Value - v11;
            end;
        end;

        if p7:FindFirstChild("PlaytimeCooldown") then
            local Value = p7.PlaytimeCooldown.Value;
            local ToyPlaytimes = v9.ToyPlaytimes;

            if not ToyPlaytimes then
                ToyPlaytimes = {};
                v9.ToyPlaytimes = ToyPlaytimes;
            end;

            local v12 = ToyPlaytimes[p7.Name] or 0;
            local v13 = require(game.ReplicatedStorage.StatTools).GetTotalPlaytime(v9, true) or 0;
            local v14 = v13 - v12;

            if v14 < Value then
                return false, Value - v14, true;
            end;

            if p8 then
                ToyPlaytimes[p7.Name] = v13;
            end;
        end;

        if p8 then
            ToyTimes[p7.Name] = math_floor_ret;
        end;

        return true;
    end;
end;

return {
    Search = function(p15) -- Line: 94, Name: Search
        -- upvalues: u5 (ref)
        local Character = p15.Character;

        if Character == nil then
            return nil;
        end;

        if not Character.PrimaryPart then
            return nil;
        end;

        if p15:GetAttribute("CurrentZone") == nil then
            if not u5 then
                u5 = {};
                local PlaceInfo = require(game.ReplicatedFirst.PlaceInfo);

                local function findValidToys(p16, p17) -- Line: 110
                    -- upvalues: PlaceInfo (copy), u5 (ref), findValidToys (copy)
                    if p16:IsA("Model") then
                        p17 = false;

                        if (not p16:FindFirstChild("PlaceType") and "Main" or p16.PlaceType.Value) == PlaceInfo.PlaceType then
                            table.insert(u5, p16);
                        end;
                    end;

                    if p17 and p16:IsA("Folder") then
                        for _, child in pairs(p16:GetChildren()) do
                            findValidToys(child, p17);
                        end;
                    end;

                    return nil;
                end;

                findValidToys(game.Workspace.Toys, true);
            end;

            local Position = Character.PrimaryPart.Position;
            local X = Position.X;
            local Y = Position.Y;
            local Z = Position.Z;

            for _, v in pairs(u5) do
                local Platform = v:FindFirstChild("Platform");

                if Platform then
                    local Position2 = Platform.Position;

                    if Position2.Y <= Y and Y < Position2.Y + 10 then
                        local v18 = Vector2.new(Position2.X, Position2.Z) - Vector2.new(X, Z);

                        if v18:Dot(v18) <= 144 then
                            local HideRequirements = v:FindFirstChild("HideRequirements");
                            local v19;

                            if HideRequirements then
                                local v20 = require(HideRequirements);
                                local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
                                local StatReqs = require(game.ReplicatedStorage.StatReqs);
                                local v21 = ClientStatCache:Get();
                                v19 = StatReqs.Check(v21, v20);
                            else
                                v19 = false;
                            end;

                            if not v19 then
                                return v;
                            end;
                        end;
                    end;
                end;
            end;

            return nil;
        end;
    end,

    ButtonText = function(p22, p23) -- Line: 179, Name: ButtonText
        -- upvalues: checkReqs (copy), checkOffCooldown (copy)
        if p23:FindFirstChild("Busy") and p23.Busy.Value then
            local BusyMessage = p23:FindFirstChild("BusyMessage");

            return not BusyMessage and "A challenge is in progress" or BusyMessage.Value, "Red", true;
        end;

        local RBCDisable = p23:FindFirstChild("RBCDisable");

        if RBCDisable and RBCDisable.Value then
            local v24 = require(game.ReplicatedStorage.ClientStatCache):Get();

            if v24 and require(game.ReplicatedStorage.StatTools).CheckIfRoboBearChallengeRoundIsRunning(v24) then
                return "You can\'t use this during a Robo Bear Challenge round", "Red", true;
            end;
        end;

        local v25, v26 = checkReqs(p22, p23);
        local v27 = nil;
        local v28 = false;
        local UseMessage = p23:FindFirstChild("UseMessage");
        local v29;

        if UseMessage then
            if UseMessage:IsA("StringValue") then
                v29 = UseMessage.Value;
            elseif UseMessage:IsA("ModuleScript") then
                local v30;
                v29, v27, v28, v30 = require(UseMessage)();

                if v30 then
                    return v29, v27, v28, true;
                end;
            else
                v29 = "Error, tell Onett";
            end;
        else
            v29 = "Use the " .. p23.Name;
        end;

        if v25 then
            local v31, v32, v33 = checkOffCooldown(p22, p23);

            if not v31 then
                v27 = "Red";
                local v34 = v29 .. " (" .. require(game.ReplicatedStorage.TimeString)((math.floor(v32)));

                if v33 then
                    v29 = v34 .. " Playtime)";
                else
                    v29 = v34 .. ")";
                end;

                v28 = true;
            end;

            return v29, v27, v28, true;
        end;

        local v35 = "Red";
        local v36 = true;

        if not v26 then
            return "error", v35, v36;
        end;

        local v37 = require(game.ReplicatedStorage.StatReqs).Desc(v26);

        if v37 then
            v29 = v37 .. " to " .. v29;
        end;

        return v29, v35, true;
    end,

    ButtonEffect = function(p38, p39) -- Line: 301, Name: ButtonEffect
        -- upvalues: checkReqs (copy), checkOffCooldown (copy)
        if p39:FindFirstChild("Busy") and p39.Busy.Value then
            return;
        end;

        if not checkReqs(p38, p39) then
            return;
        end;

        if not checkOffCooldown(p38, p39, true) then
            return;
        end;

        if p39:FindFirstChild("ClientEffect") then
            require(p39.ClientEffect)();
        end;

        if p39:FindFirstChild("ServerEffect") then
            require(game.ReplicatedStorage.Events).ClientCall("ToyEvent", p39.Name);
        end;
    end
};