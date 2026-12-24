-- Decompiled with Potassium's decompiler.

local NPCs = require(game.ReplicatedStorage.NPCs);

return {
    Search = function(p1) -- Line: 5, Name: Search
        -- upvalues: NPCs (copy)
        if game.ReplicatedStorage.NPCs.IgnoreNPCs.Value then
            return nil;
        end;

        local Character = p1.Character;

        if Character == nil then
            return nil;
        end;

        local Position = Character.PrimaryPart.Position;
        local X = Position.X;
        local Y = Position.Y;
        local Z = Position.Z;
        local Children = game.Workspace.NPCs:GetChildren();
        require(game.ReplicatedStorage.NPCs);

        for _, v in ipairs(Children) do
            if not v:FindFirstChild("Available") or v.Available.Value then
                local Platform = v:FindFirstChild("Platform");

                if Platform then
                    local Position2 = Platform.Position;

                    if Position2.Y <= Y and (Y < Position2.Y + 10 and (Vector2.new(Position2.X, Position2.Z) - Vector2.new(X, Z)).Magnitude <= 10) then
                        local v2 = NPCs.Get(v.NPC.Value);

                        if v2 and (v2.TalkReqs and not require(game.ReplicatedStorage.ClientStatTools).CheckReqs(v2.TalkReqs)) then
                            return nil;
                        end;

                        return v;
                    end;
                end;
            end;
        end;

        return nil;
    end,

    ButtonText = function(p3, p4) -- Line: 58, Name: ButtonText
        -- upvalues: NPCs (copy)
        if p4 == nil or p4.Parent == nil then
            return nil;
        end;

        if p3.PlayerGui.Camera.Controllers.NPC.ActiveNPC.Value == p4 then
            return nil;
        end;

        local v5 = not p4:FindFirstChild("ActionPrefix") and "Talk to" or p4.ActionPrefix.Value;
        local v6 = NPCs.Get(p4.NPC.Value);

        if not v6 then
            return nil;
        end;

        local v7;

        if v6.DisplayName then
            v7 = v6.DisplayName;
        else
            v7 = p4.NPC.Value;
        end;

        return v5 .. " " .. v7;
    end,

    ButtonEffect = function(p8, p9) -- Line: 90, Name: ButtonEffect
        if game.ReplicatedStorage.NPCs.IgnoreNPCs.Value then
            return nil;
        end;

        if p9 == nil or p9.Parent == nil then
            return;
        end;

        p8.PlayerGui.Camera.CamState.Value = "NPC";

        if p9 == p8.PlayerGui.Camera.Controllers.NPC.ActiveNPC.Value then
            p8.PlayerGui.Camera.Controllers.NPC.ActiveNPC.Value = nil;

            return;
        end;

        p8.PlayerGui.Camera.Controllers.NPC.ActiveNPC.Value = p9;
    end
};