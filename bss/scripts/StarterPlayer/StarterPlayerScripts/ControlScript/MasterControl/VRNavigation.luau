-- Decompiled with Potassium's decompiler.

local VRService = game:GetService("VRService");
local UserInputService = game:GetService("UserInputService");
local RunService = game:GetService("RunService");
local Players = game:GetService("Players");
local PathfindingService = game:GetService("PathfindingService");
local ContextActionService = game:GetService("ContextActionService");
local StarterGui = game:GetService("StarterGui");
local script_Parent = require(script.Parent);
local u1 = nil;
local LocalPlayer = Players.LocalPlayer;
local v2 = {};
local u3 = nil;
local u4 = nil;
local u5 = nil;
local u6 = nil;
local u7 = nil;
local u8 = 0;
local u9 = Vector3.new(0, 0, 0);
local u10 = 0;
local u11 = tick();
local BindableEvent = Instance.new("BindableEvent");
BindableEvent.Name = "MovementUpdate";
BindableEvent.Parent = script;
coroutine.wrap(function() -- Line: 45
    -- upvalues: u1 (ref)
    local PathDisplay = script.Parent.Parent:WaitForChild("PathDisplay");

    if PathDisplay then
        u1 = require(PathDisplay);
    end;
end)();

local function setLaserPointerMode(u12) -- Line: 52
    -- upvalues: StarterGui (copy)
    pcall(function() -- Line: 53
        -- upvalues: StarterGui (ref), u12 (copy)
        StarterGui:SetCore("VRLaserPointerMode", u12);
    end);
end;

local function getLocalHumanoid() -- Line: 58
    -- upvalues: LocalPlayer (copy)
    local Character = LocalPlayer.Character;

    if Character then
        for _, child in pairs(Character:GetChildren()) do
            if child:IsA("Humanoid") then
                return child;
            end;
        end;

        return nil;
    end;
end;

local function hasBothHandControllers() -- Line: 72
    -- upvalues: VRService (copy)
    local v13 = VRService:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) and VRService:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand);

    return v13;
end;

local function hasAnyHandControllers() -- Line: 76
    -- upvalues: VRService (copy)
    return VRService:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) or VRService:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand);
end;

local function isMobileVR() -- Line: 80
    -- upvalues: UserInputService (copy)
    return UserInputService.TouchEnabled;
end;

local function hasGamepad() -- Line: 84
    -- upvalues: UserInputService (copy)
    return UserInputService.GamepadEnabled;
end;

local function shouldUseNavigationLaser() -- Line: 88
    -- upvalues: UserInputService (copy), VRService (copy)
    if UserInputService.TouchEnabled then
        return true;
    end;

    local v14 = VRService:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) and VRService:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand);

    if v14 then
        return false;
    end;

    return (VRService:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) or VRService:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand)) and true or not UserInputService.GamepadEnabled;
end;

local function IsFinite(p15) -- Line: 108
    local v16;

    if p15 == p15 and p15 ~= (1 / 0) then
        v16 = p15 ~= (-1 / 0);
    else
        v16 = false;
    end;

    return v16;
end;

local function IsFiniteVector3(p17) -- Line: 112
    local x = p17.x;
    local v18;

    if x == x and x ~= (1 / 0) then
        v18 = x ~= (-1 / 0);
    else
        v18 = false;
    end;

    if v18 then
        local y = p17.y;

        if y == y and y ~= (1 / 0) then
            v18 = y ~= (-1 / 0);
        else
            v18 = false;
        end;

        if v18 then
            local z = p17.z;

            if z == z and z ~= (1 / 0) then
                v18 = z ~= (-1 / 0);
            else
                v18 = false;
            end;
        end;
    end;

    return v18;
end;

local u19 = false;

local function startFollowingPath(p20) -- Line: 118
    -- upvalues: u6 (ref), u7 (ref), u8 (ref), u19 (ref), u11 (ref), getLocalHumanoid (copy), u10 (ref), BindableEvent (copy), u5 (ref)
    u6 = p20;
    u7 = u6:GetPointCoordinates();
    u8 = 1;
    u19 = true;
    u11 = tick();
    local v21 = getLocalHumanoid();

    if v21 and (v21.Torso and #u7 >= 1) then
        u10 = (u7[1] - v21.Torso.Position).magnitude / v21.WalkSpeed;
    end;

    BindableEvent:Fire("targetPoint", u5);
end;

local function goToPoint(p22) -- Line: 135
    -- upvalues: u6 (ref), u7 (ref), u8 (ref), u19 (ref), getLocalHumanoid (copy), u11 (ref), u10 (ref), BindableEvent (copy)
    u6 = true;
    u7 = { p22 };
    u8 = 1;
    u19 = true;
    local v23 = getLocalHumanoid();
    local v24 = (v23.Torso.Position - p22).magnitude / v23.WalkSpeed;
    u11 = tick();
    u10 = v24;
    BindableEvent:Fire("targetPoint", p22);
end;

local function stopFollowingPath() -- Line: 151
    -- upvalues: u6 (ref), u7 (ref), u8 (ref), u19 (ref), script_Parent (copy), u9 (ref)
    u6 = nil;
    u7 = nil;
    u8 = 0;
    u19 = false;
    script_Parent:AddToPlayerMovement(-u9);
    u9 = Vector3.new(0, 0, 0);
end;

local function tryComputePath(p25, p26) -- Line: 160
    -- upvalues: PathfindingService (copy)
    local v27 = nil;
    local v28 = 0;

    while not v27 and v28 < 5 do
        v27 = PathfindingService:ComputeSmoothPathAsync(p25, p26, 200);
        v28 = v28 + 1;

        if v27.Status == Enum.PathStatus.ClosestNoPath or v27.Status == Enum.PathStatus.ClosestOutOfRange then
            return nil;
        end;

        if v27 and v27.Status == Enum.PathStatus.FailStartNotEmpty then
            p25 = p25 + (p26 - p25).unit;
            v27 = nil;
        end;

        if v27 and v27.Status == Enum.PathStatus.FailFinishNotEmpty then
            p26 = p26 + Vector3.new(0, 1, 0);
            v27 = nil;
        end;
    end;

    return v27;
end;

local function onNavigationRequest(p29, p30) -- Line: 187
    -- upvalues: u5 (ref), getLocalHumanoid (copy), goToPoint (copy), tryComputePath (copy), startFollowingPath (copy), u1 (ref), u7 (ref), u6 (ref), u8 (ref), u19 (ref), script_Parent (copy), u9 (ref)
    local p = p29.p;
    local v31 = u5;
    local x = p.x;
    local v32;

    if x == x and x ~= (1 / 0) then
        v32 = x ~= (-1 / 0);
    else
        v32 = false;
    end;

    if v32 then
        local y = p.y;

        if y == y and y ~= (1 / 0) then
            v32 = y ~= (-1 / 0);
        else
            v32 = false;
        end;

        if v32 then
            local z = p.z;

            if z == z and z ~= (1 / 0) then
                v32 = z ~= (-1 / 0);
            else
                v32 = false;
            end;
        end;
    end;

    if not v32 then
        return;
    end;

    u5 = p;
    local v33 = getLocalHumanoid();

    if not (v33 and v33.Torso) then
        return;
    end;

    local Position = v33.Torso.Position;

    if (u5 - Position).magnitude < 12 then
        goToPoint(u5);

        return;
    end;

    if v31 and (u5 - v31).magnitude <= 4 then
        if u19 then
            u7[#u7] = u5;

            return;
        end;

        goToPoint(u5);
    else
        local v34 = tryComputePath(Position, u5);

        if v34 then
            startFollowingPath(v34);

            if u1 then
                u1.setCurrentPoints(u7);
                u1.renderPath();
            end;
        else
            u6 = nil;
            u7 = nil;
            u8 = 0;
            u19 = false;
            script_Parent:AddToPlayerMovement(-u9);
            u9 = Vector3.new(0, 0, 0);

            if u1 then
                u1.clearRenderedPath();
            end;
        end;
    end;
end;

local u35 = false;

local function onJumpAction(p36, p37, p38) -- Line: 234
    -- upvalues: script_Parent (copy)
    if p37 == Enum.UserInputState.Begin then
        script_Parent:DoJump();
    end;
end;

local function bindJumpAction(p39) -- Line: 240
    -- upvalues: u35 (ref), ContextActionService (copy), onJumpAction (copy)
    if p39 then
        if not u35 then
            u35 = true;
            ContextActionService:BindAction("VRJumpAction", onJumpAction, false, Enum.KeyCode.ButtonA);
        end;
    elseif u35 then
        u35 = false;
        ContextActionService:UnbindAction("VRJumpAction");
    end;
end;

local u40 = false;

local function u50(p41, p42, p43) -- Line: 255
    -- upvalues: script_Parent (copy), u9 (ref), u6 (ref), u7 (ref), u8 (ref), u19 (ref), u1 (ref), UserInputService (copy), VRService (copy), u35 (ref), ContextActionService (copy), onJumpAction (copy), StarterGui (copy), u40 (ref), BindableEvent (copy)
    if p43.KeyCode ~= Enum.KeyCode.Thumbstick1 then
        return;
    end;

    if p42 ~= Enum.UserInputState.Cancel then
        if p42 == Enum.UserInputState.End then
            script_Parent:AddToPlayerMovement(-u9);
            u9 = Vector3.new(0, 0, 0);
            local v44;

            if UserInputService.TouchEnabled then
                v44 = true;
            else
                local v45 = VRService:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) and VRService:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand);

                if v45 then
                    v44 = false;
                else
                    v44 = (VRService:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) or VRService:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand)) and true or not UserInputService.GamepadEnabled;
                end;
            end;

            if v44 then
                if u35 then
                    u35 = false;
                    ContextActionService:UnbindAction("VRJumpAction");
                end;

                local u46 = "Navigation";
                pcall(function() -- Line: 53
                    -- upvalues: StarterGui (ref), u46 (copy)
                    StarterGui:SetCore("VRLaserPointerMode", u46);
                end);
            end;

            if u40 then
                u40 = false;
                BindableEvent:Fire("offtrack");
            end;
        else
            u6 = nil;
            u7 = nil;
            u8 = 0;
            u19 = false;
            script_Parent:AddToPlayerMovement(-u9);
            u9 = Vector3.new(0, 0, 0);

            if u1 then
                u1.clearRenderedPath();
            end;

            local v47;

            if UserInputService.TouchEnabled then
                v47 = true;
            else
                local v48 = VRService:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) and VRService:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand);

                if v48 then
                    v47 = false;
                else
                    v47 = (VRService:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) or VRService:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand)) and true or not UserInputService.GamepadEnabled;
                end;
            end;

            if v47 then
                if not u35 then
                    u35 = true;
                    ContextActionService:BindAction("VRJumpAction", onJumpAction, false, Enum.KeyCode.ButtonA);
                end;

                local u49 = "Hidden";
                pcall(function() -- Line: 53
                    -- upvalues: StarterGui (ref), u49 (copy)
                    StarterGui:SetCore("VRLaserPointerMode", u49);
                end);
            end;

            if p43.Position.magnitude > 0.22 then
                script_Parent:AddToPlayerMovement(-u9);
                u9 = Vector3.new(p43.Position.X, 0, -p43.Position.Y);

                if u9.magnitude > 0 then
                    u9 = u9.unit * math.min(1, p43.Position.magnitude);
                end;

                script_Parent:AddToPlayerMovement(u9);
                u40 = true;

                return;
            end;
        end;

        return;
    end;

    script_Parent:AddToPlayerMovement(-u9);
    u9 = Vector3.new(0, 0, 0);
end;

local function onHeartbeat(p51) -- Line: 301
    -- upvalues: u9 (ref), getLocalHumanoid (copy), u19 (ref), u7 (ref), u8 (ref), u6 (ref), script_Parent (copy), u1 (ref), u10 (ref), u11 (ref), BindableEvent (copy)
    local v52 = u9;
    local v53 = getLocalHumanoid();

    if not (v53 and v53.Torso) then
        return;
    end;

    if u19 and u7 then
        local Position = v53.Torso.Position;
        local v54 = (u7[1] - Position) * Vector3.new(1, 0, 1);
        local magnitude = v54.magnitude;
        local v55 = v54 / magnitude;

        if magnitude < 1 then
            local v56 = u7[1];
            local v57 = 0;

            for i, v in pairs(u7) do
                if i ~= 1 then
                    v57 = v57 + (v - v56).magnitude / v53.WalkSpeed;
                    v56 = v;
                end;
            end;

            table.remove(u7, 1);
            u8 = u8 + 1;

            if #u7 == 0 then
                u6 = nil;
                u7 = nil;
                u8 = 0;
                u19 = false;
                script_Parent:AddToPlayerMovement(-u9);
                u9 = Vector3.new(0, 0, 0);

                if u1 then
                    u1.clearRenderedPath();
                end;

                return;
            end;

            if u1 then
                u1.setCurrentPoints(u7);
                u1.renderPath();
            end;

            u10 = (u7[1] - Position).magnitude / v53.WalkSpeed;
            u11 = tick();
        else
            local v58 = { game.Players.LocalPlayer.Character, workspace.CurrentCamera };
            local Ray_new_ret = Ray.new(Position - Vector3.new(0, 1, 0), v55 * 3);
            local v59, v60, _ = workspace:FindPartOnRayWithIgnoreList(Ray_new_ret, v58);

            if v59 then
                local Ray_new_ret2 = Ray.new(v60 + v55 * 0.5 + Vector3.new(0, 100, 0), Vector3.new(-0, -100, -0));
                local _, v61, _ = workspace:FindPartOnRayWithIgnoreList(Ray_new_ret2, v58);
                local v62 = v61.Y - Position.Y;

                if v62 < 6 and v62 > -2 then
                    v53.Jump = true;
                end;
            end;

            if tick() - u11 > u10 + 2 then
                u6 = nil;
                u7 = nil;
                u8 = 0;
                u19 = false;
                script_Parent:AddToPlayerMovement(-u9);
                u9 = Vector3.new(0, 0, 0);

                if u1 then
                    u1.clearRenderedPath();
                end;

                BindableEvent:Fire("offtrack");
            end;

            v52 = u9:Lerp(v55, p51 * 10);
        end;
    end;

    local x = v52.x;
    local v63;

    if x == x and x ~= (1 / 0) then
        v63 = x ~= (-1 / 0);
    else
        v63 = false;
    end;

    if v63 then
        local y = v52.y;

        if y == y and y ~= (1 / 0) then
            v63 = y ~= (-1 / 0);
        else
            v63 = false;
        end;

        if v63 then
            local z = v52.z;

            if z == z and z ~= (1 / 0) then
                v63 = z ~= (-1 / 0);
            else
                v63 = false;
            end;
        end;
    end;

    if v63 then
        script_Parent:AddToPlayerMovement(v52 - u9);
        u9 = v52;
    end;
end;

local u64 = nil;

local function onUserCFrameEnabled() -- Line: 386
    -- upvalues: UserInputService (copy), VRService (copy), u35 (ref), ContextActionService (copy), StarterGui (copy), onJumpAction (copy)
    local v65;

    if UserInputService.TouchEnabled then
        v65 = true;
    else
        local v66 = VRService:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) and VRService:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand);

        if v66 then
            v65 = false;
        else
            v65 = (VRService:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) or VRService:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand)) and true or not UserInputService.GamepadEnabled;
        end;
    end;

    if v65 then
        if u35 then
            u35 = false;
            ContextActionService:UnbindAction("VRJumpAction");
        end;

        local u67 = "Navigation";
        pcall(function() -- Line: 53
            -- upvalues: StarterGui (ref), u67 (copy)
            StarterGui:SetCore("VRLaserPointerMode", u67);
        end);

        return;
    end;

    if not u35 then
        u35 = true;
        ContextActionService:BindAction("VRJumpAction", onJumpAction, false, Enum.KeyCode.ButtonA);
    end;

    local u68 = "Hidden";
    pcall(function() -- Line: 53
        -- upvalues: StarterGui (ref), u68 (copy)
        StarterGui:SetCore("VRLaserPointerMode", u68);
    end);
end;

function v2.Enable(p69) -- Line: 396
    -- upvalues: u3 (ref), VRService (copy), onNavigationRequest (copy), u4 (ref), RunService (copy), onHeartbeat (copy), ContextActionService (copy), u50 (copy), u64 (ref), onUserCFrameEnabled (copy), UserInputService (copy), u35 (ref), StarterGui (copy), onJumpAction (copy)
    u3 = VRService.NavigationRequested:connect(onNavigationRequest);
    u4 = RunService.Heartbeat:connect(onHeartbeat);
    ContextActionService:BindAction("MoveThumbstick", u50, false, Enum.KeyCode.Thumbstick1);
    ContextActionService:BindActivate(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonR2);
    u64 = VRService.UserCFrameEnabled:connect(onUserCFrameEnabled);
    local v70;

    if UserInputService.TouchEnabled then
        v70 = true;
    else
        local v71 = VRService:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) and VRService:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand);

        if v71 then
            v70 = false;
        else
            v70 = (VRService:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) or VRService:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand)) and true or not UserInputService.GamepadEnabled;
        end;
    end;

    if v70 then
        if u35 then
            u35 = false;
            ContextActionService:UnbindAction("VRJumpAction");
        end;

        local u72 = "Navigation";
        pcall(function() -- Line: 53
            -- upvalues: StarterGui (ref), u72 (copy)
            StarterGui:SetCore("VRLaserPointerMode", u72);
        end);
    else
        if not u35 then
            u35 = true;
            ContextActionService:BindAction("VRJumpAction", onJumpAction, false, Enum.KeyCode.ButtonA);
        end;

        local u73 = "Hidden";
        pcall(function() -- Line: 53
            -- upvalues: StarterGui (ref), u73 (copy)
            StarterGui:SetCore("VRLaserPointerMode", u73);
        end);
    end;

    pcall(function() -- Line: 406
        -- upvalues: VRService (ref)
        VRService:SetTouchpadMode(Enum.VRTouchpad.Left, Enum.VRTouchpadMode.VirtualThumbstick);
        VRService:SetTouchpadMode(Enum.VRTouchpad.Right, Enum.VRTouchpadMode.ABXY);
    end);
end;

function v2.Disable(p74) -- Line: 412
    -- upvalues: u6 (ref), u7 (ref), u8 (ref), u19 (ref), script_Parent (copy), u9 (ref), ContextActionService (copy), u35 (ref), StarterGui (copy), u3 (ref), u4 (ref), u64 (ref)
    u6 = nil;
    u7 = nil;
    u8 = 0;
    u19 = false;
    script_Parent:AddToPlayerMovement(-u9);
    u9 = Vector3.new(0, 0, 0);
    ContextActionService:UnbindAction("MoveThumbstick");
    ContextActionService:UnbindActivate(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonR2);

    if u35 then
        u35 = false;
        ContextActionService:UnbindAction("VRJumpAction");
    end;

    local u75 = "Disabled";
    pcall(function() -- Line: 53
        -- upvalues: StarterGui (ref), u75 (copy)
        StarterGui:SetCore("VRLaserPointerMode", u75);
    end);

    if u3 then
        u3:disconnect();
        u3 = nil;
    end;

    if u4 then
        u4:disconnect();
        u4 = nil;
    end;

    if u64 then
        u64:disconnect();
        u64 = nil;
    end;
end;

return v2;