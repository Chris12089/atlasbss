-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;

function u1.new(p2) -- Line: 5
    -- upvalues: u1 (copy)
    local v3 = {
        Tradable = nil,
        Tile = nil,
        Obj = p2 or script.ItemInspector:Clone()
    };
    setmetatable(v3, u1);

    return v3;
end;

function u1.SetTile(p4, p5) -- Line: 24
    if not p5.Tradable then
        print("no tradable for tile");

        return false;
    end;

    if p4.Tile == p5 then
        print("already set to tile");

        return true;
    end;

    p4.Tile = p5;
    p4:SetTradable(p5.Tradable);
end;

function u1.SetTradable(p6, p7) -- Line: 44
    p6.Tradable = p7;
    local InspectorGui, v8 = p7:GetInspectorGui();

    if not InspectorGui then
        p6:Clear();

        return;
    end;

    p6.Obj.TitleBar.TitleLabel.Text = v8;
    p6.Obj.TitleBar.TitleShadow.Text = v8;
    local Content = p6.Obj.Content;

    for _, child in ipairs(Content:GetChildren()) do
        child:Destroy();
    end;

    InspectorGui.Parent = Content;
    local v9 = Content.AbsoluteSize.X * 0.95 / InspectorGui.AbsoluteSize.X;
    local UIScale = Instance.new("UIScale");
    UIScale.Scale = v9;
    UIScale.Parent = InspectorGui;
    print("uiScale", v9);
    InspectorGui.Position = UDim2.new(0, 0, 0, 0);
    Content.CanvasPosition = Vector2.new(0, 0);
end;

function u1.Clear(p10) -- Line: 169
    p10.Obj.TitleBar.TitleLabel.Text = "";
    p10.Obj.TitleBar.TitleShadow.Text = "";

    for _, child in ipairs(p10.Obj.Content:GetChildren()) do
        child:Destroy();
    end;
end;

function u1.Show(p11) -- Line: 180
end;

function u1.Hide(p12) -- Line: 185
end;

return u1;