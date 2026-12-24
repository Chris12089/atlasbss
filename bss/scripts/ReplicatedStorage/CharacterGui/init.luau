-- Decompiled with Potassium's decompiler.

local u1 = {};

function u1.ClientInit() -- Line: 11
    -- upvalues: u1 (copy)
    require(game.ReplicatedStorage.Events).ClientListen("CharacterGuiEvent", function(p2, p3, p4) -- Line: 14
        -- upvalues: u1 (ref)
        u1.DisplayPopUp(p2, p3, p4);
    end);
end;

function u1.Fetch(p5) -- Line: 20
    if not p5 then
        return nil;
    end;

    if typeof(p5) ~= "Vector3" then
        if not p5:FindFirstChild("Head") then
            return nil;
        end;

        if p5.Head:FindFirstChild("GuiAttachment") then
            return p5.Head.GuiAttachment:FindFirstChild("Gui"), true;
        end;

        return nil;
    end;

    local Attachment = Instance.new("Attachment");
    local Baseplate = game.Workspace.Baseplate;
    Attachment.Name = "GuiAttachment";
    Attachment.Parent = Baseplate;
    Attachment.Position = p5 - Baseplate.Position;
    local v6 = script.Gui:Clone();
    v6.Parent = Attachment;

    return v6, false;
end;

function u1.Make(p7) -- Line: 59
    -- upvalues: u1 (copy)
    local v8, v9 = u1.Fetch(p7);

    if v8 then
        return v8, v9;
    end;

    if not (p7 and p7:FindFirstChild("Head")) then
        return nil;
    end;

    local GuiAttachment = p7.Head:FindFirstChild("GuiAttachment");

    if not GuiAttachment then
        GuiAttachment = Instance.new("Attachment");
        GuiAttachment.Name = "GuiAttachment";
        GuiAttachment.Position = Vector3.new(0, 2.5, 0);
        GuiAttachment.Parent = p7.Head;
    end;

    local v10 = script.Gui:Clone();
    v10.Parent = GuiAttachment;

    return v10, true;
end;

local function iconIsInWorkspace(p11) -- Line: 82
    if p11 then
        return p11:IsDescendantOf(workspace);
    end;

    return false;
end;

local function successOrFailAnim(p12, p13, p14, p15) -- Line: 89
    local TweenService = game:GetService("TweenService");
    local TweenInfo_new_ret = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    TweenService:Create(p12, TweenInfo_new_ret, {
        ImageTransparency = 0
    }):Play();
    local v16;

    if p12 then
        v16 = p12:IsDescendantOf(workspace);
    else
        v16 = false;
    end;

    if not v16 then
        return;
    end;

    p12:TweenSizeAndPosition(UDim2.new(1.3, 0, 1.3, 0), UDim2.new(-0.15, 0, -0.4, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.15, true, nil);
    task.wait(0.25);
    local v17;

    if p12 then
        v17 = p12:IsDescendantOf(workspace);
    else
        v17 = false;
    end;

    if not v17 then
        return;
    end;

    p12.Size = UDim2.new(1, 0, 1, 0);
    p12:TweenSize(UDim2.new(1.3, 0, 1.3, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 0.5, true, nil);
    local v18;

    if p13 then
        v18 = script.WaxSuccessMark:Clone();
    else
        v18 = script.WaxFailMark:Clone();
    end;

    local Size = v18.Size;
    v18.Size = UDim2.new(0, 0, 0, 0);
    v18.Visible = true;
    v18.Parent = p12;
    v18:TweenSize(Size, Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 1, true, nil);
    task.wait(1);
    local v19;

    if p12 then
        v19 = p12:IsDescendantOf(workspace);
    else
        v19 = false;
    end;

    if not v19 then
        return;
    end;

    v18:TweenSize(UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.1, true, nil);
    p12:TweenSizeAndPosition(UDim2.new(1, 0, 1, 0), UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.12, true, nil);
    TweenService:Create(p12, TweenInfo_new_ret, {
        ImageTransparency = 1
    }):Play();
    task.wait(0.2);

    if p14 then
        p12:Destroy();

        return;
    end;

    p15.Parent:Destroy();
end;

function u1.DisplayPopUp(p20, p21, p22) -- Line: 134
    -- upvalues: u1 (copy), successOrFailAnim (copy)
    local u23, u24 = u1.Make(p20);

    if not u23 then
        return nil;
    end;

    local u25 = u23.ImageLabel:Clone();
    u25.Parent = u23;
    u25.Image = p21;
    local v26;

    if u25 then
        v26 = u25:IsDescendantOf(workspace);
    else
        v26 = false;
    end;

    if v26 then
        if p22 == "DoublePop" then
            task.spawn(function() -- Line: 160
                -- upvalues: u25 (copy), u24 (copy), u23 (copy)
                task.wait();
                local v27 = u25;
                local v28;

                if v27 then
                    v28 = v27:IsDescendantOf(workspace);
                else
                    v28 = false;
                end;

                if not v28 then
                    return;
                end;

                local TweenService = game:GetService("TweenService");
                local TweenInfo_new_ret = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                TweenService:Create(u25, TweenInfo_new_ret, {
                    ImageTransparency = 0
                }):Play();
                u25:TweenSizeAndPosition(UDim2.new(1.3, 0, 1.3, 0), UDim2.new(-0.15, 0, -0.4, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.12, true, nil);
                task.wait(0.12);
                local v29 = u25;
                local v30;

                if v29 then
                    v30 = v29:IsDescendantOf(workspace);
                else
                    v30 = false;
                end;

                if not v30 then
                    return;
                end;

                u25:TweenSizeAndPosition(UDim2.new(1.1, 0, 1.1, 0), UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.1, true, nil);
                task.wait(0.1);
                local v31 = u25;
                local v32;

                if v31 then
                    v32 = v31:IsDescendantOf(workspace);
                else
                    v32 = false;
                end;

                if not v32 then
                    return;
                end;

                u25:TweenSizeAndPosition(UDim2.new(1.3, 0, 1.3, 0), UDim2.new(-0.15, 0, -0.4, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.15, true, nil);
                task.wait(0.25);
                local v33 = u25;
                local v34;

                if v33 then
                    v34 = v33:IsDescendantOf(workspace);
                else
                    v34 = false;
                end;

                if not v34 then
                    return;
                end;

                u25:TweenSizeAndPosition(UDim2.new(1, 0, 1, 0), UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.12, true, nil);
                TweenService:Create(u25, TweenInfo_new_ret, {
                    ImageTransparency = 1
                }):Play();
                task.wait(0.2);

                if u24 then
                    u25:Destroy();

                    return;
                end;

                u23.Parent:Destroy();
            end);

            return u25;
        end;

        if p22 == "SinglePop" then
            task.spawn(function() -- Line: 191
                -- upvalues: u25 (copy), u24 (copy), u23 (copy)
                task.wait();
                local v35 = u25;
                local v36;

                if v35 then
                    v36 = v35:IsDescendantOf(workspace);
                else
                    v36 = false;
                end;

                if not v36 then
                    return;
                end;

                local TweenService = game:GetService("TweenService");
                local TweenInfo_new_ret = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                TweenService:Create(u25, TweenInfo_new_ret, {
                    ImageTransparency = 0
                }):Play();
                u25:TweenSizeAndPosition(UDim2.new(1.3, 0, 1.3, 0), UDim2.new(-0.15, 0, -0.4, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 0.5, true, nil);
                task.wait(0.44);
                local v37 = u25;
                local v38;

                if v37 then
                    v38 = v37:IsDescendantOf(workspace);
                else
                    v38 = false;
                end;

                if not v38 then
                    return;
                end;

                u25:TweenSizeAndPosition(UDim2.new(1, 0, 1, 0), UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.15, true, nil);
                TweenService:Create(u25, TweenInfo_new_ret, {
                    ImageTransparency = 1
                }):Play();
                task.wait(0.2);

                if u24 then
                    u25:Destroy();

                    return;
                end;

                u23.Parent:Destroy();
            end);

            return u25;
        end;

        if p22 == "LongDisplay" then
            task.spawn(function() -- Line: 218
                -- upvalues: u25 (copy), u24 (copy), u23 (copy)
                task.wait();
                local TweenService = game:GetService("TweenService");
                local TweenInfo_new_ret = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                TweenService:Create(u25, TweenInfo_new_ret, {
                    ImageTransparency = 0
                }):Play();
                local v39 = u25;
                local v40;

                if v39 then
                    v40 = v39:IsDescendantOf(workspace);
                else
                    v40 = false;
                end;

                if not v40 then
                    return;
                end;

                u25:TweenSizeAndPosition(UDim2.new(1.3, 0, 1.3, 0), UDim2.new(-0.15, 0, -0.4, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.15, true, nil);
                task.wait(1.5);
                local v41 = u25;
                local v42;

                if v41 then
                    v42 = v41:IsDescendantOf(workspace);
                else
                    v42 = false;
                end;

                if not v42 then
                    return;
                end;

                u25:TweenSizeAndPosition(UDim2.new(1, 0, 1, 0), UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.12, true, nil);
                TweenService:Create(u25, TweenInfo_new_ret, {
                    ImageTransparency = 1
                }):Play();
                task.wait(0.2);

                if u24 then
                    u25:Destroy();

                    return;
                end;

                u23.Parent:Destroy();
            end);

            return u25;
        end;

        if p22 == "LargeLongDisplay" then
            task.spawn(function() -- Line: 243
                -- upvalues: u25 (copy), u24 (copy), u23 (copy)
                task.wait();
                local TweenService = game:GetService("TweenService");
                local TweenInfo_new_ret = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                local v43 = u25;
                local v44;

                if v43 then
                    v44 = v43:IsDescendantOf(workspace);
                else
                    v44 = false;
                end;

                if not v44 then
                    return;
                end;

                TweenService:Create(u25, TweenInfo_new_ret, {
                    ImageTransparency = 0
                }):Play();
                u25:TweenSizeAndPosition(UDim2.new(2.8, 0, 2.8, 0), UDim2.new(-0.7, 0, -0.4, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.15, true, nil);
                task.wait(2);
                local v45 = u25;
                local v46;

                if v45 then
                    v46 = v45:IsDescendantOf(workspace);
                else
                    v46 = false;
                end;

                if not v46 then
                    return;
                end;

                u25:TweenSizeAndPosition(UDim2.new(1, 0, 1, 0), UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.12, true, nil);
                TweenService:Create(u25, TweenInfo_new_ret, {
                    ImageTransparency = 1
                }):Play();
                task.wait(0.2);

                if u24 then
                    u25:Destroy();

                    return;
                end;

                u23.Parent:Destroy();
            end);

            return u25;
        end;

        if p22 == "SpinIn" then
            task.spawn(function() -- Line: 267
                -- upvalues: u25 (copy), u24 (copy), u23 (copy)
                task.wait();
                u25.ImageTransparency = 0;
                u25.AnchorPoint = Vector2.new(0.5, 0.5);
                u25.Position = UDim2.new(0.5, 0, 0, 0);
                game:GetService("TweenService");
                TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                u25.Size = UDim2.new(0, 0, 1.3, 0);
                u25:TweenSize(UDim2.new(1.3, 0, 1.3, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true, nil);
                task.wait(1.5);
                local v47 = u25;
                local v48;

                if v47 then
                    v48 = v47:IsDescendantOf(workspace);
                else
                    v48 = false;
                end;

                if not v48 then
                    return;
                end;

                u25:TweenSize(UDim2.new(0, 0, 1.3, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.2, true, nil);
                task.wait(0.2);

                if u24 then
                    u25:Destroy();

                    return;
                end;

                u23.Parent:Destroy();
            end);

            return u25;
        end;

        if p22 == "WaxSuccess" then
            task.spawn(function() -- Line: 294
                -- upvalues: successOrFailAnim (ref), u25 (copy), u24 (copy), u23 (copy)
                task.wait();
                successOrFailAnim(u25, true, u24, u23);
            end);

            return u25;
        end;

        if p22 == "WaxFail" then
            task.spawn(function() -- Line: 301
                -- upvalues: successOrFailAnim (ref), u25 (copy), u24 (copy), u23 (copy)
                task.wait();
                successOrFailAnim(u25, false, u24, u23);
            end);

            return u25;
        end;

        task.spawn(function() -- Line: 308
            -- upvalues: u25 (copy), u24 (copy), u23 (copy)
            task.wait();
            local TweenService = game:GetService("TweenService");
            local TweenInfo_new_ret = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
            TweenService:Create(u25, TweenInfo_new_ret, {
                ImageTransparency = 0
            }):Play();
            u25:TweenSizeAndPosition(UDim2.new(1.3, 0, 1.3, 0), UDim2.new(-0.15, 0, -0.4, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.15, true, nil);
            task.wait(0.75);

            if not u25.Parent then
                return;
            end;

            u25:TweenSizeAndPosition(UDim2.new(1, 0, 1, 0), UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.12, true, nil);
            TweenService:Create(u25, TweenInfo_new_ret, {
                ImageTransparency = 1
            }):Play();
            task.wait(0.2);

            if u24 then
                u25:Destroy();

                return;
            end;

            u23.Parent:Destroy();
        end);

        return u25;
    end;
end;

return u1;