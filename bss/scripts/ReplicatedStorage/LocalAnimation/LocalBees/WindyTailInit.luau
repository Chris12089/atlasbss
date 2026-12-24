-- Decompiled with Potassium's decompiler.

function windyTailInit(u1)
    local Body = u1.Body;
    task.spawn(function() -- Line: 5
        -- upvalues: Body (copy), u1 (copy)
        task.wait(0.1);

        if Body.Parent == nil then
            return;
        end;

        if not u1.Body or u1.Body ~= Body then
            return;
        end;

        local u2 = {};
        local u3 = {};

        local function makeWisp(p4, p5) -- Line: 16
            -- upvalues: u2 (ref), u3 (ref)
            local Part = Instance.new("Part");
            table.insert(u2, Part);
            Part.Transparency = 1;
            Part.CanCollide = false;
            Part.Anchored = false;
            Part.Size = Vector3.new();
            Part.CFrame = p4.WorldCFrame;
            local Attachment = Instance.new("Attachment");
            Attachment.Parent = Part;
            Part.Parent = game.Workspace.Particles;
            local AlignPosition = Instance.new("AlignPosition");
            AlignPosition.Parent = Attachment;
            AlignPosition.Attachment0 = Attachment;
            AlignPosition.Attachment1 = p4;
            AlignPosition.Responsiveness = p5;
            AlignPosition.Enabled = false;
            p4.Wisp.Attachment0 = Attachment;
            p4.Wisp.Enabled = false;
            local AlignOrientation = Instance.new("AlignOrientation");
            AlignOrientation.Parent = Attachment;
            AlignOrientation.Attachment0 = Attachment;
            AlignOrientation.Attachment1 = p4;
            AlignOrientation.Responsiveness = 25;
            AlignOrientation.Enabled = false;
            u3[Part] = p4.Wisp;
        end;

        makeWisp(Body.Trail1A, 14);
        makeWisp(Body.Trail2A, 12);
        makeWisp(Body.Trail3A, 12);
        makeWisp(Body.Trail4A, 10);
        Body:GetPropertyChangedSignal("Parent"):connect(function() -- Line: 58
            -- upvalues: Body (ref), u2 (ref), u3 (ref)
            if Body.Parent == nil then
                for _, v in ipairs(u2) do
                    v:Destroy();
                end;

                u3 = nil;
                u2 = nil;
            end;
        end);
        task.wait(0.1);

        for _, v in ipairs(u2) do
            v.Position = Body.Position;
            v.Attachment.AlignPosition.Enabled = true;
            v.Attachment.AlignOrientation.Enabled = true;
            u3[v].Enabled = true;
        end;
    end);
end;

return windyTailInit;