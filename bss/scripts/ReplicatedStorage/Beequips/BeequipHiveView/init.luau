-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = {};
local u3 = {};
local BeequipTypes = require(game.ReplicatedStorage.Beequips.BeequipTypes);
local u4 = 0;
u1.INITIATED = false;
u1.VISIBLE = false;
local TweenService = game:GetService("TweenService");
local TweenInfo_new_ret = TweenInfo.new(0.05, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(1, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out);
local TweenInfo_new_ret3 = TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true);
local UDim2_new_ret = UDim2.new(0, 0, 0, 0);
local Size = script.BeequipAttachPart.BeequipAttach.BillboardGui.Frame.ImageLabel.Size;
local UDim2_new_ret2 = UDim2.new(Size.X.Scale * 1.33, 0, Size.Y.Scale * 1.33, 0);
local u5 = {};
u5.__index = u5;

function u5.GetBillboard(p6) -- Line: 38
    return p6.Attach.BillboardGui;
end;

function u5.GetFrame(p7) -- Line: 42
    return p7.Attach.BillboardGui.Frame;
end;

function u5.GetIcon(p8) -- Line: 46
    return p8.Attach.BillboardGui.Frame.ImageLabel;
end;

function u5.CancelRotation(p9) -- Line: 50
    if p9.TweenRotate then
        p9.TweenRotate:Cancel();
        p9.TweenRotate:Destroy();
        p9.TweenRotate = nil;
        p9:GetFrame().Rotation = 0;
    end;
end;

local u10 = 0;

local function _privateUpdate(p11, p12) -- Line: 65
    -- upvalues: u10 (ref), u2 (copy), u3 (copy), u1 (copy), u5 (copy), TweenService (copy), TweenInfo_new_ret (copy), UDim2_new_ret (copy), BeequipTypes (copy), TweenInfo_new_ret2 (copy), Size (copy), u4 (ref)
    local v13 = not p11;
    u10 = u10 + 1;
    local v14 = u10;
    local Honeycombs = workspace:WaitForChild("Honeycombs");

    for _, child in ipairs(Honeycombs:GetChildren()) do
        local Cells = child:WaitForChild("Cells");

        for i, child2 in ipairs(Cells:GetChildren()) do
            local Value = child2.BeequipType.Value;
            local v15;

            if p12 or Value ~= (u2[child2] or "None") then
                u2[child2] = Value;
                local u16 = u3[child2];

                if not u16 then
                    local v17 = script.BeequipAttachPart.BeequipAttach:Clone();
                    v17.BillboardGui.Frame.Visible = u1.VISIBLE;
                    v17.Parent = child2.Backplate;
                    u16 = {
                        Attach = v17,
                        Tweens = {}
                    };
                    setmetatable(u16, u5);
                    u3[child2] = u16;
                end;

                if #u16.Tweens > 0 then
                    v15 = i;

                    for _, v in ipairs(u16.Tweens) do
                        v:Cancel();
                        v:Destroy();
                    end;
                else
                    v15 = i;
                end;

                u16.Tweens = {};
                local ImageLabel = u16.Attach.BillboardGui.Frame.ImageLabel;

                if Value == "None" then
                    if u1.VISIBLE then
                        local v18 = TweenService:Create(ImageLabel, TweenInfo_new_ret, {
                            Size = UDim2_new_ret
                        });
                        v18.Completed:Connect(function(p19) -- Line: 122
                            -- upvalues: u16 (ref)
                            if p19 == Enum.PlaybackState.Completed then
                                u16.Attach.BillboardGui.Frame.ImageLabel.Visible = false;
                            end;
                        end);
                        v18:Play();
                        table.insert(u16.Tweens, v18);
                    else
                        ImageLabel.Visible = false;
                    end;
                else
                    ImageLabel.Image = BeequipTypes.Get(Value).Icon;

                    if u1.VISIBLE then
                        ImageLabel.Size = UDim2_new_ret;
                        local v20 = TweenService:Create(ImageLabel, TweenInfo_new_ret2, {
                            Size = Size
                        });
                        v20:Play();
                        table.insert(u16.Tweens, v20);
                    else
                        ImageLabel.Size = Size;
                    end;

                    ImageLabel.Visible = true;
                end;
            else
                v15 = i;
            end;

            if v13 and v15 % 5 == 0 then
                task.wait(0.05);

                if u10 ~= v14 then
                    return;
                end;
            end;
        end;

        if v13 then
            task.wait(0.1);

            if u10 ~= v14 then
                return;
            end;
        end;
    end;

    u4 = tick();
end;

function u1.Update(u21, u22) -- Line: 174
    -- upvalues: _privateUpdate (copy)
    local success, result = pcall(function() -- Line: 176
        -- upvalues: _privateUpdate (ref), u21 (copy), u22 (copy)
        _privateUpdate(u21, u22);
    end);

    if not success then
        warn("BeequipHiveView update errored: " .. result);
    end;
end;

local u23 = false;
local u24 = false;

local function applyVisible() -- Line: 189
    -- upvalues: u23 (ref), u24 (ref), u1 (copy), u3 (copy)
    local v25 = u23 or u24;

    if v25 == u1.VISIBLE then
        return;
    end;

    u1.VISIBLE = v25;

    for _, v in pairs(u3) do
        v.Attach.BillboardGui.Frame.Visible = v25;
    end;
end;

function u1.SetVisible(p26) -- Line: 198
    -- upvalues: u23 (ref), u24 (ref), u1 (copy), u3 (copy)
    u23 = p26;
    local v27 = u23 or u24;

    if v27 == u1.VISIBLE then
        return;
    end;

    u1.VISIBLE = v27;

    for _, v in pairs(u3) do
        v.Attach.BillboardGui.Frame.Visible = v27;
    end;
end;

function u1.SetHeldVisible(p28) -- Line: 203
    -- upvalues: u24 (ref), u23 (ref), u1 (copy), u3 (copy)
    u24 = p28;
    local v29 = u23 or u24;

    if v29 == u1.VISIBLE then
        return;
    end;

    u1.VISIBLE = v29;

    for _, v in pairs(u3) do
        v.Attach.BillboardGui.Frame.Visible = v29;
    end;
end;

function u1.Init() -- Line: 210
    -- upvalues: u1 (copy)
    if u1.INITIATED then
        return;
    end;

    u1.INITIATED = true;
    u1.Update(true, false);
    task.spawn(function() -- Line: 217
        -- upvalues: u1 (ref)
        while task.wait(1) do
            pcall(function() -- Line: 221
                -- upvalues: u1 (ref)
                u1.Update(false, false);
            end);
        end;
    end);
end;

local function getCellManager(p30, p31) -- Line: 231
    -- upvalues: u3 (copy)
    local LocalPlayerCell = require(game.ReplicatedStorage.HoneycombTools).GetLocalPlayerCell(p30, p31);

    if not LocalPlayerCell then
        return;
    end;

    local Body = LocalPlayerCell.Body;

    if Body then
        return u3[Body];
    end;
end;

function u1.HighlightCell(p32, p33) -- Line: 244
    -- upvalues: u3 (copy), UDim2_new_ret2 (copy), TweenService (copy), TweenInfo_new_ret3 (copy)
    local LocalPlayerCell = require(game.ReplicatedStorage.HoneycombTools).GetLocalPlayerCell(p32, p33);
    local v34;

    if LocalPlayerCell then
        local Body = LocalPlayerCell.Body;

        if Body then
            v34 = u3[Body];
        else
            v34 = nil;
        end;
    else
        v34 = nil;
    end;

    if not v34 then
        return;
    end;

    v34:CancelRotation();
    local Frame = v34:GetFrame();
    Frame.Size = UDim2_new_ret2;
    Frame.Rotation = -5;
    v34.TweenRotate = TweenService:Create(Frame, TweenInfo_new_ret3, {
        Rotation = 5
    });
    v34.TweenRotate:Play();
    v34:GetBillboard().AlwaysOnTop = true;
end;

function u1.UnhighlightCell(p35, p36) -- Line: 264
    -- upvalues: u3 (copy), Size (copy)
    local LocalPlayerCell = require(game.ReplicatedStorage.HoneycombTools).GetLocalPlayerCell(p35, p36);
    local v37;

    if LocalPlayerCell then
        local Body = LocalPlayerCell.Body;

        if Body then
            v37 = u3[Body];
        else
            v37 = nil;
        end;
    else
        v37 = nil;
    end;

    if not v37 then
        return;
    end;

    v37:CancelRotation();
    v37:GetBillboard().AlwaysOnTop = false;
    v37:GetFrame().Size = Size;
end;

return u1;