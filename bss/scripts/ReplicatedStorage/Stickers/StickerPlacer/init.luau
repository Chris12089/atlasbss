-- Decompiled with Potassium's decompiler.

local u1 = {};
local StickerFile = require(script.Parent.StickerFile);
local u2 = nil;
local u3 = nil;
u1.FileToPart = {};

function u1.ClientInit() -- Line: 38
    -- upvalues: u2 (ref)
    if u2 then
        return;
    end;

    u2 = {};
end;

function u1.Init() -- Line: 45
end;

function u1.LoadHive() -- Line: 51
end;

function u1.SelectSticker() -- Line: 57
end;

function u1.GetClickableStickers(p4) -- Line: 64
    return p4 and { workspace.PublicStickers, p4.Stickers } or { workspace.PublicStickers };
end;

function u1.RayToSticker(p5, p6) -- Line: 82
    local Stickers = p6:FindFirstChild("Stickers");

    if not Stickers then
        return nil;
    end;

    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
    RaycastParams_new_ret.FilterDescendantsInstances = { Stickers };
    RaycastParams_new_ret.IgnoreWater = true;
    local v7 = workspace:Raycast(p5.Origin, p5.Direction * 200, RaycastParams_new_ret);

    if not v7 then
        return nil;
    end;

    local Instance2 = v7.Instance;
    local StickerIds = Instance2:FindFirstChild("StickerIds");

    if not StickerIds then
        return nil;
    end;

    local v8 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v8 then
        return nil;
    end;

    local Value = StickerIds.Id1.Value;
    local Value2 = StickerIds.Id2.Value;
    local v9 = nil;

    for _, v in ipairs(v8.Stickers.Book) do
        if v[1] == Value and v[2] == Value2 then
            v9 = v;
            break;
        end;
    end;

    if v9 then
        return Instance2, v9;
    end;

    return nil;
end;

function u1.RayToCanvasPoint(p10, p11) -- Line: 138
    -- upvalues: u1 (copy)
    local PlaceableCanvases = u1.GetPlaceableCanvases(p11);

    if #PlaceableCanvases <= 0 then
        return nil;
    end;

    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
    RaycastParams_new_ret.FilterDescendantsInstances = PlaceableCanvases;
    RaycastParams_new_ret.IgnoreWater = true;
    local v12 = workspace:Raycast(p10.Origin, p10.Direction * 200, RaycastParams_new_ret);

    if not v12 then
        return nil;
    end;

    local Instance2 = v12.Instance;

    if Instance2:FindFirstChild("Negation") and Instance2.Negation.Value then
        return nil;
    end;

    local TrueCanvas = Instance2:FindFirstChild("TrueCanvas");

    if not (TrueCanvas and TrueCanvas.Value) then
        return nil;
    end;

    local Value = TrueCanvas.Value;
    local v13 = Value.CFrame:PointToObjectSpace(v12.Position);

    return v12, v13.X, v13.Y, Value;
end;

function u1.GetMouseRay() -- Line: 217
    local Mouse = game:GetService("Players").LocalPlayer:GetMouse();

    if Mouse == nil then
        return nil;
    end;

    return Mouse.UnitRay;
end;

function u1.GetCanvasTouchPoint(p14) -- Line: 228
    -- upvalues: u1 (copy)
    local Mouse = game:GetService("Players").LocalPlayer:GetMouse();

    if Mouse == nil then
        return nil;
    end;

    return u1.RayToCanvasPoint(Mouse.UnitRay, p14);
end;

function u1.PlaceSticker(p15, p16, p17, p18, p19, p20) -- Line: 241
    -- upvalues: u1 (copy)
    local X = p16.Size.X;
    local Y = p16.Size.Y;
    local v21 = (p17 + X / 2) / X;
    local v22 = (p18 + Y / 2) / Y;
    local v23 = u1.PartToCanvasID(p16);

    if not v23 then
        return nil, false;
    end;

    if p19 then
        local v24 = require(game.ReplicatedStorage.ClientStatCache):Get();

        if not v24 then
            return nil, false;
        end;

        local v25 = p15:Clone();
        v25.CanvasID = v23;
        v25:SetNormalizedX(v21);
        v25:SetNormalizedY(v22);

        return u1.UpdateStickerPart(v25, p16, v24, nil, p19);
    end;

    local Stickers = require(game.ReplicatedStorage.Stickers);

    if Stickers.CANVAS_ID_PUBLIC <= v23 then
        u1.DisablePreviewParts();
        local v26 = require(game.ReplicatedStorage.PublicStickerBoard).ConfirmClientPlacement(p15, p20);
        u1.DestroyStickerPart(p15);
        u1.EnablePreviewParts();

        if not v26 then
            return nil, false;
        end;
    elseif p15:GetCosmeticType() == "Sticker" then
        local v27 = require(game.ReplicatedStorage.ClientStatCache):Get();

        if Stickers.CountStickersOnHive(v27) >= 50 then
            if p20 then
                p20.HiddenForPopUp = true;
                p20.Obj.Visible = false;
            end;

            require(game.ReplicatedStorage.Gui.MessagePromptBox).Show("You may only place up to 50 Stickers on the Hive at a time");

            return nil, false;
        end;
    end;

    p15.CanvasID = v23;
    p15:SetNormalizedX(v21);
    p15:SetNormalizedY(v22);
    require(game.ReplicatedStorage.Events).ClientCall("StickerPlacement", p15, v23, v21, v22);

    return nil, true;
end;

function u1.LocalToWorldPos(p28, p29, p30) -- Line: 349
    local Vector3_new_ret = Vector3.new(p29, p30, p28.Size.Z * -0.5);

    return p28.CFrame:PointToWorldSpace(Vector3_new_ret);
end;

function u1.PlaceStickerAtCanvasTouchPoint(p31, p32) -- Line: 363
    -- upvalues: u1 (copy)
    local CanvasTouchPoint, v33, v34, v35 = u1.GetCanvasTouchPoint(p32);

    if not CanvasTouchPoint then
        return nil;
    end;

    u1.PlaceSticker(p31, v35, v33, v34);
end;

function u1.GetLocalPlayerCanvasSet() -- Line: 379
    -- upvalues: u3 (ref), u1 (copy)
    if u3 then
        return u3;
    end;

    local LocalPlayerHoneycomb = require(game.ReplicatedStorage.HoneycombTools).GetLocalPlayerHoneycomb();

    if not LocalPlayerHoneycomb then
        return nil;
    end;

    local Value = LocalPlayerHoneycomb.StickerCanvas.Value;
    u3 = Value;
    u3.Stickers.ChildAdded:Connect(function(p36) -- Line: 397
        -- upvalues: u1 (ref)
        if not p36:IsA("BasePart") then
            return;
        end;

        if p36:FindFirstChild("LP") then
            return;
        end;

        local Name = p36.Name;
        local v37 = u1.FileToPart[Name];

        if v37 then
            v37:Destroy();
            u1.FileToPart[Name] = nil;
        end;
    end);

    return Value;
end;

function u1.GetPublicCanvases() -- Line: 423
    local v38 = {};

    if require(game.ReplicatedFirst.PlaceInfo).IsHiveHub then
        table.insert(v38, workspace.HiveHub["Public Sticker Board"].StickerCanvas);
    end;

    return v38;
end;

function u1.GetPlaceableCanvases(p39) -- Line: 433
    -- upvalues: u1 (copy)
    local PublicCanvases = u1.GetPublicCanvases();
    local v40 = p39 or u1.GetLocalPlayerCanvasSet();

    if v40 then
        for _, child in ipairs(v40.PlaceableSurfaces:GetChildren()) do
            table.insert(PublicCanvases, child);
        end;
    end;

    return PublicCanvases;
end;

function u1.PartToCanvasID(p41) -- Line: 445
    -- upvalues: u1 (copy)
    if p41:FindFirstChild("CanvasID") then
        return p41.CanvasID.Value, p41;
    end;

    local TrueCanvas = p41:FindFirstChild("TrueCanvas");

    if TrueCanvas then
        return u1.PartToCanvasID(TrueCanvas.Value);
    end;

    return nil;
end;

function u1.GetCanvasPart(p42, p43) -- Line: 464
    -- upvalues: u1 (copy)
    local PlaceableCanvases = u1.GetPlaceableCanvases(p43);

    for _, v in ipairs(PlaceableCanvases) do
        if u1.PartToCanvasID(v) == p42 then
            return v;
        end;
    end;

    return nil;
end;

function u1.GetCanvasPartMap(p44) -- Line: 477
    -- upvalues: u1 (copy)
    local PlaceableCanvases = u1.GetPlaceableCanvases(p44);
    local v45 = {};

    for _, v in ipairs(PlaceableCanvases) do
        local v46, v47 = u1.PartToCanvasID(v);

        if v46 then
            v45[v46] = v47;
        end;
    end;

    return v45;
end;

function u1.ResolveCanvasTouch(p48) -- Line: 504
    -- upvalues: u1 (copy)
    local CanvasTouchPoint, _, _, _ = u1.GetCanvasTouchPoint(p48);

    if not CanvasTouchPoint then
        return nil;
    end;
end;

function u1.AttemptPlacement(p49, p50, p51) -- Line: 512
    -- upvalues: u1 (copy)
    local LocalPlayerCanvasSet = u1.GetLocalPlayerCanvasSet();
    local v52 = p50 or u1.GetMouseRay();
    local v53, v54, v55, v56 = u1.RayToCanvasPoint(v52, LocalPlayerCanvasSet);

    if v53 then
        return u1.PlaceSticker(p49, v56, v54, v55, false, p51);
    end;

    return false;
end;

local u57 = -1;
local u58 = nil;

function u1.ResolveMouseClick(p59) -- Line: 537
    -- upvalues: u1 (copy), u58 (ref), u57 (ref)
    local LocalPlayerCanvasSet = u1.GetLocalPlayerCanvasSet();

    if not LocalPlayerCanvasSet then
        return nil;
    end;

    local v60 = p59 or u1.GetMouseRay();
    local _, v61 = u1.RayToSticker(v60, LocalPlayerCanvasSet);

    if not v61 then
        u58 = nil;

        return;
    end;

    if u58 ~= v61 then
        u58 = v61;
        u57 = time();

        return;
    end;

    local v62 = time();
    local v63 = v62 - u57;
    u57 = v62;

    if v63 > 0.4 then
        return;
    end;

    require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).OpenToInspectSticker(v61);
end;

local u64 = true;

function u1.DisablePreviewParts() -- Line: 585
    -- upvalues: u64 (ref)
    u64 = false;
end;

function u1.EnablePreviewParts() -- Line: 590
    -- upvalues: u64 (ref)
    u64 = true;
end;

function u1.PreviewPart(p65, p66, p67) -- Line: 594
    -- upvalues: u64 (ref), u1 (copy)
    if not u64 then
        return nil, false;
    end;

    local LocalPlayerCanvasSet = u1.GetLocalPlayerCanvasSet();
    local v68 = game.Workspace.CurrentCamera:ScreenPointToRay(p66.X, p66.Y, 0);
    local v69, v70, v71, v72 = u1.RayToCanvasPoint(v68, LocalPlayerCanvasSet);

    if v69 then
        local v73, v74 = u1.PlaceSticker(p65, v72, v70, v71, true, p67);

        return v73, v74;
    end;

    u1.DestroyStickerPart(p65);

    return nil, false;
end;

function u1.CanvasSpaceToWorldSpace(p75, p76, p77, p78) -- Line: 648
    local Vector3_new_ret = Vector3.new(p76 * p75.Size.X - p75.Size.X / 2, p77 * p75.Size.Y - p75.Size.Y / 2, -(0.01 + p78 * 0.001));

    return p75.CFrame:PointToWorldSpace(Vector3_new_ret);
end;

function u1.PartToStickerFile(p79) -- Line: 667
    -- upvalues: StickerFile (copy)
    local StickerIds = p79:FindFirstChild("StickerIds");

    if StickerIds then
        return StickerFile.FromData({
            StickerIds.Id1.Value,
            StickerIds.Id2.Value,
            StickerIds.Id3.Value,
            0
        });
    end;

    return nil;
end;

function u1.PartToIDString(p80) -- Line: 681
    -- upvalues: u1 (copy)
    local v81 = u1.PartToStickerFile(p80);

    if v81 then
        return v81:GetIDString();
    end;

    return nil;
end;

function u1.UpdateStickerPart(p82, p83, p84, p85, p86, p87) -- Line: 687
    -- upvalues: u1 (copy)
    if not p85 then
        if not p84 then
            return;
        end;

        local CanvasID = p82.CanvasID;
        p85 = 1;

        for _, v in ipairs(p84.Stickers.Book) do
            if not p82:Equals(v) and v.CanvasID == CanvasID then
                p85 = p85 + 1;
            end;
        end;

        p82.CanvasIndex = p85 % 512;
    end;

    if p83:FindFirstChild("TrueCanvas") then
        p83 = p83.TrueCanvas.Value;
    end;

    local v88 = u1.CanvasSpaceToWorldSpace(p83, p82:GetNormalizedX(), p82:GetNormalizedY(), p85);
    local IDString = p82:GetIDString();
    local v89 = u1.FileToPart[IDString];
    local v90 = false;

    if v89 then
        if p87 then
            v89.Parent = workspace;
        end;
    else
        v90 = true;
        v89 = script.StickerPartDecal:Clone();
        v89.Name = IDString;

        if p82:IsOnHive() and not p82:GetCosmeticTypeDef().HasStickerPart then
            v89.Transparency = 1;
            v89.Decal.Transparency = 1;
            v89.Size = Vector3.new(0, 0, 0);
        end;

        v89.StickerIds.Id1.Value = p82[1];
        v89.StickerIds.Id2.Value = p82[2];
        v89.StickerIds.Id3.Value = p82[3];
        v89.StickerIds.Id4.Value = p82[4];

        if p86 and not v89:FindFirstChild("LP") then
            local BoolValue = Instance.new("BoolValue");
            BoolValue.Name = "LP";
            BoolValue.Value = true;
            BoolValue.Parent = v89;
        end;

        u1.FileToPart[IDString] = v89;
    end;

    v89.Decal.Texture = p82:GetImage();
    v89.Orientation = p83.Orientation;
    v89.Position = v88;
    local v91;

    if p83:FindFirstChild("StickerContainer") then
        v91 = p83.StickerContainer.Value;
    else
        print("NO STICKER CONTAINER assigned to canvas", p83.Name, p83);
        v91 = workspace;
    end;

    v89.Parent = v91;

    return v89, v90;
end;

function u1.StickerToPart(p92) -- Line: 791
    -- upvalues: u1 (copy)
    local IDString = p92:GetIDString();

    return u1.FileToPart[IDString], IDString;
end;

function u1.DestroyStickerPart(p93) -- Line: 797
    -- upvalues: u1 (copy)
    local v94, v95 = u1.StickerToPart(p93);

    if not v94 then
        return false, v95;
    end;

    v94:Destroy();
    u1.FileToPart[v95] = nil;

    return true, v95;
end;

function u1.MakeCanvasSurfacesVisible(p96) -- Line: 812
    -- upvalues: u1 (copy)
    local PlaceableCanvases = u1.GetPlaceableCanvases(p96);

    if #PlaceableCanvases <= 0 then
        return;
    end;

    local Color3_fromRGB_ret = Color3.fromRGB(14, 159, 72);

    for _, v in ipairs(PlaceableCanvases) do
        if not v:FindFirstChild("Negation") then
            v.Transparency = 0;
            v.Color = Color3_fromRGB_ret;
        end;
    end;
end;

function u1.MakeCanvasSurfacesInvisible(p97) -- Line: 836
    -- upvalues: u1 (copy)
    local PlaceableCanvases = u1.GetPlaceableCanvases(p97);

    if #PlaceableCanvases <= 0 then
        return;
    end;

    Color3.fromRGB(37, 222, 96);

    for _, v in ipairs(PlaceableCanvases) do
        v.Transparency = 1;
    end;
end;

return u1;