-- Decompiled with Potassium's decompiler.

require(game.ReplicatedStorage.Events).ClientListen("YesNoPromptPopUp", function(p1) -- Line: 6
    return require(game.ReplicatedStorage.Gui.QuestionBox).Ask(p1, true);
end);

return {};