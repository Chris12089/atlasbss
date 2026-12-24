-- Decompiled with Potassium's decompiler.

local function activeShopRef(p1) -- Line: 3
    return p1.PlayerGui:WaitForChild("Camera"):WaitForChild("Controllers").Shop.ActiveShop;
end;

return {
    Search = function(p2) -- Line: 11, Name: Search
        local Character = p2.Character;

        if Character == nil then
            return nil;
        end;

        local ActiveShop = p2.PlayerGui:WaitForChild("Camera"):WaitForChild("Controllers").Shop.ActiveShop;

        if ActiveShop.Value then
            return ActiveShop.Value;
        end;

        local Position = Character.PrimaryPart.Position;
        local X = Position.X;
        local Y = Position.Y;
        local Z = Position.Z;
        local PlaceType = require(game.ReplicatedFirst.PlaceInfo).PlaceType;
        local Children = game.Workspace.Shops:GetChildren();

        for _, v in ipairs(Children) do
            if (not v:FindFirstChild("PlaceType") and "Main" or v.PlaceType.Value) == PlaceType then
                local Floor = v:FindFirstChild("Floor");
                local v3 = Floor ~= nil and Floor.Value;

                if v3 then
                    local Position2 = v3.Position;
                    local v4 = v3.Size / 2;
                    local v5 = Position2 - v4;
                    local v6 = Position2 + v4 + Vector3.new(0, 14, 0);

                    if v5.X <= X and (v5.Y <= Y and (v5.Z <= Z and (X < v6.X and (Y < v6.Y and Z < v6.Z)))) then
                        return v;
                    end;
                end;

                local Terrain = v:FindFirstChild("Terrain");

                if Terrain ~= nil then
                    if Terrain:IsA("ObjectValue") then
                        Terrain = Terrain.Value;
                    end;

                    if require(game.ReplicatedStorage.Utils.PointIsInPart)(Position, Terrain) then
                        return v;
                    end;
                end;
            end;
        end;

        return nil;
    end,

    ButtonText = function(p7, p8) -- Line: 122, Name: ButtonText
        return p7.PlayerGui:WaitForChild("Camera"):WaitForChild("Controllers").Shop.ActiveShop.Value ~= p8 and "Open Shop" or nil;
    end,

    ButtonEffect = function(p9, p10) -- Line: 129, Name: ButtonEffect
        p9.PlayerGui.Camera.CamState.Value = "Shop";

        if p10 == p9.PlayerGui:WaitForChild("Camera"):WaitForChild("Controllers").Shop.ActiveShop.Value then
            p9.PlayerGui.Camera.Controllers.Shop.ActiveShop.Value = nil;

            return;
        end;

        p9.PlayerGui.Camera.Controllers.Shop.ActiveShop.Value = p10;
    end
};