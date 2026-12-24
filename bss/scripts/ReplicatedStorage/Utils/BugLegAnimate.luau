-- Decompiled with Potassium's decompiler.

return function(u1) -- Line: 2, Name: init
    local v2 = {
        u1["Left Leg1"]["Left Leg1"],
        u1["Left Leg2"]["Left Leg2"],
        u1["Left Leg3"]["Left Leg3"],
        u1["Right Leg1"]["Right Leg1"],
        u1["Right Leg2"]["Right Leg2"],
        u1["Right Leg3"]["Right Leg3"]
    };
    local v3 = {
        u1["Left Leg1"].Joint1,
        u1["Left Leg2"].Joint2,
        u1["Left Leg3"].Joint3,
        u1["Right Leg1"].Joint4,
        u1["Right Leg2"].Joint5,
        u1["Right Leg3"].Joint6
    };
    local Humanoid = u1.Parent.Humanoid;
    local Head = u1.Parent.Head;
    local WalkSpeed = Humanoid.WalkSpeed;
    local _ = WalkSpeed / 100;
    local u4 = u1.Parent:FindFirstChild("Torso") or u1.Parent:FindFirstChild("HumanoidRootPart");
    local u5 = {};

    for i = 1, 6 do
        local Motor = Instance.new("Motor");
        Motor.Part0 = u4;
        Motor.Part1 = v3[i];
        Motor.C0 = u4.CFrame:inverse() * v3[i].CFrame;
        Motor.Parent = u1;
        table.insert(u5, Motor);
        local _ = i;
    end;

    for i = 1, #v2 do
        local v6 = i;

        for _, child in pairs(v3[i].Parent:GetChildren()) do
            if child ~= v3[v6] and child:IsA("Part") or child:IsA("WedgePart") then
                local Motor = Instance.new("Motor");
                Motor.Part0 = v2[v6];
                Motor.Part1 = child;
                Motor.C0 = v2[v6].CFrame:inverse() * child.CFrame;
                Motor.Parent = u1;
            end;
        end;
    end;

    for _, child in pairs(u1.Parent:GetChildren()) do
        if child:IsA("Part") or child:IsA("WedgePart") then
            local Motor = Instance.new("Motor");
            Motor.Part0 = u4;
            Motor.Part1 = child;
            Motor.C0 = u4.CFrame:inverse() * child.CFrame;
            Motor.Parent = u1;
        end;
    end;

    local v7 = {};
    local u8 = false;

    for i = 1, 6 do
        local Motor6D = Instance.new("Motor6D");
        Motor6D.Part0 = v2[i];
        Motor6D.Part1 = v3[i];
        Motor6D.C0 = v2[i].CFrame:inverse() * v3[i].CFrame;
        Motor6D.Parent = u1;
        Motor6D.MaxVelocity = 0.1;
        table.insert(v7, Motor6D);
        local _ = i;
    end;

    local u9 = { v7[1], v7[3], v7[5] };
    local u10 = { v7[2], v7[4], v7[6] };

    local function DefaultPose() -- Line: 89
        -- upvalues: u1 (copy)
        for _, child in pairs(u1:GetChildren()) do
            if child:IsA("Motor6D") then
                child.DesiredAngle = 0;
            end;
        end;
    end;

    local u11 = false;

    local function LungeJump() -- Line: 100
        -- upvalues: u11 (ref), DefaultPose (copy), u10 (copy), u9 (copy), u5 (copy)
        u11 = true;
        DefaultPose();
        u10[1].DesiredAngle = 1.0471975511965976;
        u10[2].DesiredAngle = -1.0471975511965976;
        u10[3].DesiredAngle = -1.0471975511965976;
        u9[1].DesiredAngle = 1.0471975511965976;
        u9[2].DesiredAngle = 1.0471975511965976;
        u9[3].DesiredAngle = -1.0471975511965976;

        for i = 0, 1, 0.2 do
            task.wait();
            u5[1].C0 = u5[1].C0:lerp(u5[1].C0 * CFrame.fromEulerAnglesXYZ(0, 0.4, 0), i);
            u5[2].C0 = u5[2].C0:lerp(u5[2].C0 * CFrame.fromEulerAnglesXYZ(0, 0.4, 0), i);
            u5[3].C0 = u5[3].C0:lerp(u5[3].C0 * CFrame.fromEulerAnglesXYZ(0, 0.4, 0), i);
            u5[4].C0 = u5[4].C0:lerp(u5[4].C0 * CFrame.fromEulerAnglesXYZ(0, 0.4, 0), i);
            u5[5].C0 = u5[5].C0:lerp(u5[5].C0 * CFrame.fromEulerAnglesXYZ(0, 0.4, 0), i);
            u5[6].C0 = u5[6].C0:lerp(u5[6].C0 * CFrame.fromEulerAnglesXYZ(0, 0.4, 0), i);
            local _ = i;
        end;

        for i = 0, 1, 0.2 do
            task.wait();
            u5[1].C0 = u5[1].C0:lerp(u5[1].C0 * CFrame.fromEulerAnglesXYZ(0, -0.4, 0), i);
            u5[2].C0 = u5[2].C0:lerp(u5[2].C0 * CFrame.fromEulerAnglesXYZ(0, -0.4, 0), i);
            u5[3].C0 = u5[3].C0:lerp(u5[3].C0 * CFrame.fromEulerAnglesXYZ(0, -0.4, 0), i);
            u5[4].C0 = u5[4].C0:lerp(u5[4].C0 * CFrame.fromEulerAnglesXYZ(0, -0.4, 0), i);
            u5[5].C0 = u5[5].C0:lerp(u5[5].C0 * CFrame.fromEulerAnglesXYZ(0, -0.4, 0), i);
            u5[6].C0 = u5[6].C0:lerp(u5[6].C0 * CFrame.fromEulerAnglesXYZ(0, -0.4, 0), i);
            local _ = i;
        end;

        DefaultPose();
        u11 = false;
    end;

    local function Jump() -- Line: 132
        -- upvalues: u11 (ref), DefaultPose (copy), u5 (copy)
        u11 = true;
        DefaultPose();

        for i = 0, 1, 0.2 do
            task.wait();
            u5[1].C0 = u5[1].C0:lerp(u5[1].C0 * CFrame.fromEulerAnglesXYZ(0, 0.4, 0), i);
            u5[2].C0 = u5[2].C0:lerp(u5[2].C0 * CFrame.fromEulerAnglesXYZ(0, 0.4, 0), i);
            u5[3].C0 = u5[3].C0:lerp(u5[3].C0 * CFrame.fromEulerAnglesXYZ(0, 0.4, 0), i);
            u5[4].C0 = u5[4].C0:lerp(u5[4].C0 * CFrame.fromEulerAnglesXYZ(0, 0.4, 0), i);
            u5[5].C0 = u5[5].C0:lerp(u5[5].C0 * CFrame.fromEulerAnglesXYZ(0, 0.4, 0), i);
            u5[6].C0 = u5[6].C0:lerp(u5[6].C0 * CFrame.fromEulerAnglesXYZ(0, 0.4, 0), i);
            local _ = i;
        end;

        for i = 0, 1, 0.2 do
            task.wait();
            u5[1].C0 = u5[1].C0:lerp(u5[1].C0 * CFrame.fromEulerAnglesXYZ(0, -0.4, 0), i);
            u5[2].C0 = u5[2].C0:lerp(u5[2].C0 * CFrame.fromEulerAnglesXYZ(0, -0.4, 0), i);
            u5[3].C0 = u5[3].C0:lerp(u5[3].C0 * CFrame.fromEulerAnglesXYZ(0, -0.4, 0), i);
            u5[4].C0 = u5[4].C0:lerp(u5[4].C0 * CFrame.fromEulerAnglesXYZ(0, -0.4, 0), i);
            u5[5].C0 = u5[5].C0:lerp(u5[5].C0 * CFrame.fromEulerAnglesXYZ(0, -0.4, 0), i);
            u5[6].C0 = u5[6].C0:lerp(u5[6].C0 * CFrame.fromEulerAnglesXYZ(0, -0.4, 0), i);
            local _ = i;
        end;

        u11 = false;
    end;

    local u12 = 0;
    local u13 = false;

    local function Walk() -- Line: 160
        -- upvalues: u1 (copy), u8 (ref), u13 (ref), u11 (ref), u12 (ref), u10 (copy), u9 (copy), Walk (copy), DefaultPose (copy)
        if u1 == nil or u1.Parent == nil then
            return;
        end;

        if u8 == false or (u13 == true or u11 == true) then
            return;
        end;

        u12 = u12 + 1;

        if u12 > 2000000 then
            return;
        end;

        u13 = true;
        local math_clamp_ret = math.clamp(0.23 - u1.Parent.Humanoid.WalkSpeed / 250, 0.01, 2);
        task.wait(math_clamp_ret);

        if u11 == true then
            u13 = false;

            return;
        end;

        u10[1].DesiredAngle = 0.4487989505128276;
        u10[2].DesiredAngle = -0.4487989505128276;
        u10[3].DesiredAngle = -0.4487989505128276;
        u9[1].DesiredAngle = -0.4487989505128276;
        u9[2].DesiredAngle = 0;
        u9[3].DesiredAngle = 0;
        task.wait(math_clamp_ret);

        if u11 == true then
            u13 = false;

            return;
        end;

        u10[2].DesiredAngle = 0.4487989505128276;
        u10[1].DesiredAngle = 0;
        u10[3].DesiredAngle = 0;
        u9[1].DesiredAngle = 0.4487989505128276;
        u9[2].DesiredAngle = 0.4487989505128276;
        u9[3].DesiredAngle = -0.4487989505128276;
        u13 = false;

        if u8 == true then
            Walk();
        end;

        DefaultPose();
    end;

    Humanoid.Running:connect(function(p14) -- Line: 214
        -- upvalues: u11 (ref), Head (copy), WalkSpeed (copy), u8 (ref), Walk (copy)
        if p14 <= 1 or u11 ~= false then
            if Head:FindFirstChild("Running") then
                Head:FindFirstChild("Running"):pause();
            end;

            u8 = false;

            return;
        end;

        if Head:FindFirstChild("Running") then
            local Running = Head:FindFirstChild("Running");
            Running:play();
            Running.Pitch = WalkSpeed / 2.5;
        end;

        u8 = true;
        Walk();
    end);
    Humanoid.StateChanged:connect(function(p15, p16) -- Line: 233
        -- upvalues: u4 (copy), LungeJump (copy), Jump (copy)
        if p16 == Enum.HumanoidStateType.Jumping then
            if u4.Velocity.magnitude > 5 then
                LungeJump();

                return;
            end;

            Jump();
        end;
    end);
end;