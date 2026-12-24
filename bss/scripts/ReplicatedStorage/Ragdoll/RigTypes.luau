-- Decompiled with Potassium's decompiler.

local v1 = {};

local function find(u2) -- Line: 7
    return function(u3) -- Line: 8
        -- upvalues: u2 (copy)
        return function(p4) -- Line: 9
            -- upvalues: u2 (ref), u3 (copy)
            local v5 = u2:FindFirstChild(u3[1]);
            local v6 = u2:FindFirstChild(p4[1]);

            if v5 and v6 then
                local v7 = v5:FindFirstChild(u3[2]);
                local v8 = v6:FindFirstChild(p4[2]);

                if v7 and (v8 and (v7:IsA("Attachment") and v8:IsA("Attachment"))) then
                    return { v7, v8 };
                end;
            end;
        end;
    end;
end;

function v1.GetAttachments(p9, u10, p11) -- Line: 24
    local function v18(u12) -- Line: 8
        -- upvalues: u10 (copy)
        return function(p13) -- Line: 9
            -- upvalues: u10 (ref), u12 (copy)
            local v14 = u10:FindFirstChild(u12[1]);
            local v15 = u10:FindFirstChild(p13[1]);

            if v14 and v15 then
                local v16 = v14:FindFirstChild(u12[2]);
                local v17 = v15:FindFirstChild(p13[2]);

                if v16 and (v17 and (v16:IsA("Attachment") and v17:IsA("Attachment"))) then
                    return { v16, v17 };
                end;
            end;
        end;
    end;

    if p11.RigType ~= Enum.HumanoidRigType.R6 then
        return p11.RigType == Enum.HumanoidRigType.R15 and {
            Head = v18({ "UpperTorso", "NeckRigAttachment" })({ "Head", "NeckRigAttachment" }),
            LowerTorso = v18({ "UpperTorso", "WaistRigAttachment" })({ "LowerTorso", "RootRigAttachment" }),
            LeftUpperArm = v18({ "UpperTorso", "LeftShoulderRigAttachment" })({ "LeftUpperArm", "LeftShoulderRigAttachment" }),
            LeftLowerArm = v18({ "LeftUpperArm", "LeftElbowRigAttachment" })({ "LeftLowerArm", "LeftElbowRigAttachment" }),
            LeftHand = v18({ "LeftLowerArm", "LeftWristRigAttachment" })({ "LeftHand", "LeftWristRigAttachment" }),
            RightUpperArm = v18({ "UpperTorso", "RightShoulderRigAttachment" })({ "RightUpperArm", "RightShoulderRigAttachment" }),
            RightLowerArm = v18({ "RightUpperArm", "RightElbowRigAttachment" })({ "RightLowerArm", "RightElbowRigAttachment" }),
            RightHand = v18({ "RightLowerArm", "RightWristRigAttachment" })({ "RightHand", "RightWristRigAttachment" }),
            LeftUpperLeg = v18({ "LowerTorso", "LeftHipRigAttachment" })({ "LeftUpperLeg", "LeftHipRigAttachment" }),
            LeftLowerLeg = v18({ "LeftUpperLeg", "LeftKneeRigAttachment" })({ "LeftLowerLeg", "LeftKneeRigAttachment" }),
            LeftFoot = v18({ "LeftLowerLeg", "LeftAnkleRigAttachment" })({ "LeftFoot", "LeftAnkleRigAttachment" }),
            RightUpperLeg = v18({ "LowerTorso", "RightHipRigAttachment" })({ "RightUpperLeg", "RightHipRigAttachment" }),
            RightLowerLeg = v18({ "RightUpperLeg", "RightKneeRigAttachment" })({ "RightLowerLeg", "RightKneeRigAttachment" }),
            RightFoot = v18({ "RightLowerLeg", "RightAnkleRigAttachment" })({ "RightFoot", "RightAnkleRigAttachment" })
        } or {};
    end;

    local Torso = u10:FindFirstChild("Torso");
    local v19;

    if Torso then
        v19 = "Torso";
    else
        u10:FindFirstChild("HumanoidRootPart");
        v19 = "HumanoidRootPart";
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Name = "RagdollRightLegAttachment";
    Attachment.Position = Vector3.new(0, 1, 0);
    Attachment.Parent = u10:FindFirstChild("Right Leg");
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Name = "RagdollLeftLegAttachment";
    Attachment2.Position = Vector3.new(0, 1, 0);
    Attachment2.Parent = u10:FindFirstChild("Left Leg");
    local Attachment3 = Instance.new("Attachment");
    Attachment3.Name = "RagdollTorsoLeftAttachment";
    Attachment3.Position = Vector3.new(-0.5, -1, 0);
    Attachment3.Parent = Torso;
    local Attachment4 = Instance.new("Attachment");
    Attachment4.Name = "RagdollTorsoRightAttachment";
    Attachment4.Position = Vector3.new(0.5, -1, 0);
    Attachment4.Parent = Torso;

    return {
        HumanoidRootPart = v18({ "HumanoidRootPart", "RootAttachment" })({ v19, "BodyFrontAttachment" }),
        Head = v18({ v19, "NeckAttachment" })({ "Head", "FaceCenterAttachment" }),
        ["Left Arm"] = v18({ v19, "LeftCollarAttachment" })({ "Left Arm", "LeftShoulderAttachment" }),
        ["Right Arm"] = v18({ v19, "RightCollarAttachment" })({ "Right Arm", "RightShoulderAttachment" }),
        ["Left Leg"] = { Attachment3, Attachment2 },
        ["Right Leg"] = { Attachment4, Attachment }
    };
end;

return v1;