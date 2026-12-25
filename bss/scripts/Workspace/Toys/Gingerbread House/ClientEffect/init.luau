-- Decompiled with Potassium's decompiler.

return function() -- Line: 3, Name: run
    task.spawn(function() -- Line: 16
        task.wait();
        script.SoundOpen:Play();
        task.wait(1);
        script.SoundMoney:Play();
    end);
end;