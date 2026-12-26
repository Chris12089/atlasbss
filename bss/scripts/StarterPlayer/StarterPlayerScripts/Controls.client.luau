-- Decompiled with Potassium's decompiler.

local Events = require(game.ReplicatedStorage.Events);
local Parachutes = require(game.ReplicatedStorage.Parachutes);
local UserInputService = game:GetService("UserInputService");
local LocalPlayer = game.Players.LocalPlayer;
local u1 = nil;
local u2 = nil;
local u3 = false;
local u4 = false;
local u5 = nil;
local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);

local function getParachuteModel(p6) -- Line: 25
    -- upvalues: ClientStatCache (copy)
    local v7 = ClientStatCache:Get("EquippedParachute");

    if v7 == "None" then
        return nil;
    end;

    local Character = p6.Character;

    if Character == nil then
        return nil;
    end;

    return Character:FindFirstChild(v7), v7;
end;

local u8 = 0;
local u9 = 0;
local u10 = nil;

local function destroyParachuteController(p11) -- Line: 46
    -- upvalues: u10 (ref)
    u10 = nil;
    local SteeringVelocity = p11.PrimaryPart:FindFirstChild("SteeringVelocity");

    if SteeringVelocity then
        SteeringVelocity:Destroy();
    end;
end;

local function parachuteControl(p12, p13, p14) -- Line: 55
    -- upvalues: u10 (ref), Parachutes (copy)
    local EquippedParachute = p13.EquippedParachute;

    if EquippedParachute == nil or EquippedParachute == "None" then
        return;
    end;

    local Character = p12.Character;

    if not Character then
        return;
    end;

    local v15 = Character:FindFirstChildOfClass("Humanoid");

    if not v15 then
        return;
    end;

    if not v15:FindFirstChild("InitiatedStateChange") then
        local BoolValue = Instance.new("BoolValue");
        BoolValue.Name = "InitiatedStateChange";
        BoolValue.Parent = v15;
        v15.StateChanged:connect(function(p16, p17) -- Line: 74
            -- upvalues: Character (copy), u10 (ref)
            if p17 ~= Enum.HumanoidStateType.Freefall and p17 ~= Enum.HumanoidStateType.Jumping then
                u10 = nil;
                local SteeringVelocity = Character.PrimaryPart:FindFirstChild("SteeringVelocity");

                if SteeringVelocity then
                    SteeringVelocity:Destroy();
                end;
            end;
        end);
    end;

    if p14 ~= "Close" then
        if p14 == "Open" then
            u10 = Parachutes.Get(p13.EquippedParachute);
            local SteeringVelocity = Character.PrimaryPart:FindFirstChild("SteeringVelocity");

            if not SteeringVelocity then
                SteeringVelocity = Instance.new("BodyVelocity");
                SteeringVelocity.Name = "SteeringVelocity";
                SteeringVelocity.Velocity = Vector3.new();
                SteeringVelocity.MaxForce = Vector3.new(99999, 99999, 99999);
                SteeringVelocity.P = 1250;
                SteeringVelocity.Parent = Character.PrimaryPart;
            end;

            task.spawn(function() -- Line: 111
                -- upvalues: u10 (ref), SteeringVelocity (ref), Character (copy)
                while task.wait(0.1) and (u10 ~= nil and SteeringVelocity ~= nil) do
                    local v18 = Character.PrimaryPart and Character:GetPrimaryPartCFrame();

                    if v18 then
                        local v19 = v18.lookVector * u10.Speed;
                        SteeringVelocity.Velocity = Vector3.new(v19.X, u10.Float, v19.Z);
                    end;
                end;
            end);
        end;

        return;
    end;

    u10 = nil;
    local SteeringVelocity = Character.PrimaryPart:FindFirstChild("SteeringVelocity");

    if SteeringVelocity then
        SteeringVelocity:Destroy();
    end;
end;

function onJumpRequest()
    -- upvalues: u1 (ref), u2 (ref), u8 (ref), u9 (ref), u3 (ref), ClientStatCache (copy), u10 (ref), parachuteControl (copy), LocalPlayer (copy), Events (copy)
    if not (u1 and (u2 and (u1:IsDescendantOf(workspace) and u2:GetState() ~= Enum.HumanoidStateType.Dead))) then
        return;
    end;

    u8 = u8 + 1;

    if tick() - u9 < 0.15 then
        return;
    end;

    if u3 and u8 > 1 then
        local v20 = ClientStatCache:Get();
        local EquippedParachute = v20.EquippedParachute;

        if EquippedParachute and EquippedParachute ~= "None" then
            local v21 = u10 and "Close" or "Open";
            parachuteControl(LocalPlayer, v20, v21);
            Events.ClientCall("ParachuteCommand", v21);
            u9 = tick();
        end;
    end;
end;

local function characterAdded(p22) -- Line: 225
    -- upvalues: u1 (ref), u2 (ref), u4 (ref), u3 (ref), u5 (ref), LocalPlayer (copy), ClientStatCache (copy), Events (copy), u8 (ref)
    u1 = p22;
    u2 = p22:WaitForChild("Humanoid");
    u4 = false;
    u3 = false;
    u5 = u2.JumpPower;
    u2.StateChanged:connect(function(p23, p24) -- Line: 232
        -- upvalues: u3 (ref), LocalPlayer (ref), ClientStatCache (ref), Events (ref), u8 (ref)
        if p24 == Enum.HumanoidStateType.Freefall or p24 == Enum.HumanoidStateType.Jumping then
            if p24 == Enum.HumanoidStateType.Freefall then
                task.wait(0.2);
                u3 = true;
            end;

            return;
        end;

        if u3 then
            u3 = false;
            local v25 = LocalPlayer;
            local v26 = ClientStatCache:Get("EquippedParachute");
            local v27;

            if v26 == "None" then
                v27 = nil;
            else
                local Character = v25.Character;

                if Character == nil then
                    v27 = nil;
                else
                    v27 = Character:FindFirstChild(v26);
                end;
            end;

            if v27 then
                Events.ClientCall("ParachuteCommand", "Close");
            end;
        end;

        u8 = 0;
    end);
end;

if LocalPlayer.Character then
    local Character = LocalPlayer.Character;
    u1 = Character;
    u2 = Character:WaitForChild("Humanoid");
    u4 = false;
    u3 = false;
    u5 = u2.JumpPower;
    u2.StateChanged:connect(function(p28, p29) -- Line: 232
        -- upvalues: u3 (ref), LocalPlayer (copy), ClientStatCache (copy), Events (copy), u8 (ref)
        if p29 == Enum.HumanoidStateType.Freefall or p29 == Enum.HumanoidStateType.Jumping then
            if p29 == Enum.HumanoidStateType.Freefall then
                task.wait(0.2);
                u3 = true;
            end;

            return;
        end;

        if u3 then
            u3 = false;
            local v30 = LocalPlayer;
            local v31 = ClientStatCache:Get("EquippedParachute");
            local v32;

            if v31 == "None" then
                v32 = nil;
            else
                local Character2 = v30.Character;

                if Character2 == nil then
                    v32 = nil;
                else
                    v32 = Character2:FindFirstChild(v31);
                end;
            end;

            if v32 then
                Events.ClientCall("ParachuteCommand", "Close");
            end;
        end;

        u8 = 0;
    end);
end;

LocalPlayer.CharacterAdded:connect(characterAdded);
UserInputService.JumpRequest:connect(onJumpRequest);