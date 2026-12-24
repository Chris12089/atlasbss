-- Decompiled with Potassium's decompiler.

local Tiles = require(game.ReplicatedStorage.Gui.Tiles);
local u1 = {};
local v2 = {};

for _, child in ipairs(script:GetChildren()) do
    u1[child.Name] = require(child);
end;

local u3 = nil;
local u4 = nil;

function v2.Init(p5) -- Line: 60
    -- upvalues: Tiles (copy), u3 (ref), u4 (ref), u1 (copy)
    local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
    local ScreenSize, _ = ScreenInfo.GetScreenSize();
    local v6 = ScreenInfo.CheckIfMobile() and 32 or 38;
    local _, v7 = ScreenInfo.GetTileSize();
    local math_floor_ret = math.floor(ScreenSize / (v6 * v7));
    local v8 = Tiles.NewGrid(v6, math_floor_ret < 20 and 20 or math_floor_ret, 2, 0);
    u3 = v8;
    u4 = { v8 };
    v8.Obj.Parent = p5;
    v8.Obj.Position = UDim2.new(0, 0, 0, -v8.Obj.Size.Y.Offset * 0.5);
    v8.Obj.BackgroundTransparency = 1;
    local Active = require(game.ReplicatedStorage.Gui.PlayerActivesGui.PAGuiGrid).GetActive();
    local Pos = Active:GetPos();
    local v9 = ScreenInfo.CheckIfMobile();

    if not v9 then
        local BoundingBox, _, v10, _ = Active:GetBoundingBox();
        v9 = (v10 - BoundingBox) / ScreenSize > 0.4 and true or v9;
    end;

    local v11;

    if v9 then
        v11 = v8;
    else
        v11 = Tiles.NewGrid(v6 * 0.7894736842105263, 4, 8, 1.1428571428571428);
        local _ = v11.Obj.Size;
        local v12 = Active:GetWidth() * 0.5;
        v11.Obj.Position = UDim2.new(0.5, v12, 1, -v11.Obj.Size.Y.Offset);
        v11.Obj.Parent = p5;
        v11.Obj.BackgroundTransparency = 1;
        table.insert(u4, v11);
    end;

    local v13 = Tiles.NewGrid(v6 * 0.9473684210526315, 11, 2);
    local Size = v13.Obj.Size;
    local v14 = -Active:GetWidth() * 0.5;
    local v15 = Pos.Y.Offset - (Size.Y.Offset + 0.5 * Active:GetHeight());
    v13.Obj.Position = UDim2.new(0.5, v14, 1, v15);
    v13.Obj.Parent = p5;
    v13.Obj.BackgroundTransparency = 1;
    table.insert(u4, v13);
    local HidableDescendents = Active.HidableDescendents;

    if HidableDescendents then
        table.insert(HidableDescendents, v13.Obj);
    else
        Active.HidableDescendents = { v13.Obj };
    end;

    for _, v in pairs(u1) do
        v.RegisterListeners(v8, v11, v13);
    end;
end;

function v2.Show() -- Line: 217
    -- upvalues: u4 (ref)
    if not u4 then
        return;
    end;

    for _, v in ipairs(u4) do
        v.Obj.Visible = true;
    end;
end;

function v2.Hide() -- Line: 230
    -- upvalues: u4 (ref)
    if not u4 then
        return;
    end;

    for _, v in ipairs(u4) do
        v.Obj.Visible = false;
    end;
end;

return v2;