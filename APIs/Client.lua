return {
    Version = "TTJYStudioERA@Client#1.1";
    Function = function(opts)
        opts = opts or {};

        local Players = game:GetService("Players");
        local RunService = game:GetService("RunService");
        local Lighting = game:GetService("Lighting");
        local Workspace = game:GetService("Workspace");
        local UserInputService = game:GetService("UserInputService");
        local ProximityPromptService = game:GetService("ProximityPromptService");

        local twait = task.wait;
        local tspawn = task.spawn;
        local tdefer = task.defer;
        local tinsert = table.insert;
        local tfind = table.find;
        local tremove = table.remove;
        local tclear = table.clear;
        local tunpack = table.unpack;

        local I9E = 9e9;
        local EMPTY_OBJECT = {Parent = nil, SeatPart = nil};
        local FLOAT_OFFSET = CFrame.new(0, -3.1, 0);
        local COLLIDE_PARTS = {HumanoidRootPart = true, UpperTorso = true, LowerTorso = true, Torso = true, Head = true};

        local Config = opts.Config;
        local CoruTask = opts.CoruTask;
        local selff = Players.LocalPlayer;
        local Cam = Workspace.CurrentCamera;

        local origExposure = Lighting.ExposureCompensation;
        local origHum, origWalkSpeed, origJumpPower, origUseJumpPower = nil, 16, 50, true;
        local PromptDurations = setmetatable({}, {__mode = "k"});

        local FloatPart = Instance.new("Part");
        FloatPart.Name = "selcRootX";
        FloatPart.Anchored = true;
        FloatPart.Transparency = 1;
        FloatPart.Size = Vector3.new(2, 0.2, 1.5);
        FloatPart.Material = Enum.Material.Grass;

        local ctx = {
            Player = selff;
            Char = EMPTY_OBJECT;
            Hum = EMPTY_OBJECT;
            Root = EMPTY_OBJECT;
            Parts = {};
            Cam = Cam;
            FloatPart = FloatPart;
            CoreConnections = {};
            CharConns = {};
            FlyControl = {F = 0, B = 0, L = 0, R = 0};
            Hooks = {};
            Actions = {};
            Callbacks = {
                Character = {};
                Stepped = {};
                Heartbeat = {};
                Prompt = {};
                Cleanup = {};
            };
        };

        local addCallback = function(list, fn, ...)
            if type(fn) ~= "function" then return nil; end;
            local entry = {fn = fn, n = select("#", ...), args = {...}};
            tinsert(list, entry);
            return function()
                local idx = tfind(list, entry);
                if idx then tremove(list, idx); end;
            end;
        end;

        function ctx:AddOnCharacter(fn, ...)
            return addCallback(ctx.Callbacks.Character, fn, ...);
        end;
        function ctx:AddOnStepped(fn, ...)
            return addCallback(ctx.Callbacks.Stepped, fn, ...);
        end;
        function ctx:AddOnHeartbeat(fn, ...)
            return addCallback(ctx.Callbacks.Heartbeat, fn, ...);
        end;
        function ctx:AddOnPrompt(fn, ...)
            return addCallback(ctx.Callbacks.Prompt, fn, ...);
        end;
        function ctx:AddOnCleanup(fn, ...)
            return addCallback(ctx.Callbacks.Cleanup, fn, ...);
        end;

        ctx.Actions.ApplyFullBright = function(on)
            Lighting.ExposureCompensation = on and 2 or origExposure;
        end;

        ctx.Actions.ApplyWalkSpeed = function()
            local hum = ctx.Hum;
            if not (hum and hum.Parent) then return; end;
            hum.WalkSpeed = Config.Client.EnableWalkSpeed and Config.Client.WalkSpeed or origWalkSpeed;
        end;

        ctx.Actions.ApplyJumpPower = function()
            local hum = ctx.Hum;
            if not (hum and hum.Parent) then return; end;
            if Config.Client.EnableJumpPower then
                hum.UseJumpPower = true;
                hum.JumpPower = Config.Client.JumpPower;
            else
                hum.JumpPower = origJumpPower;
                hum.UseJumpPower = origUseJumpPower;
            end;
        end;

        ctx.Actions.RestoreNoclip = function()
            local parts = ctx.Parts;
            for i = 1, #parts do
                local p = parts[i];
                if p and p.Parent and COLLIDE_PARTS[p.Name] then
                    p.CanCollide = true;
                end;
            end;
        end;

        ctx.Actions.Cleanup = function()
            if CoruTask then CoruTask.CoreDestroyed = true; end;
            local conns = ctx.CoreConnections;
            for i = 1, #conns do
                if conns[i] then conns[i]:Disconnect(); conns[i] = nil; end;
            end;
            local cconns = ctx.CharConns;
            for i = 1, #cconns do
                if cconns[i] then cconns[i]:Disconnect(); end;
            end;
            tclear(cconns);
            FloatPart.Parent = nil;
            ctx.Actions.ApplyFullBright(false);
            ctx.Actions.RestoreNoclip();
            local hum = ctx.Hum;
            if hum and hum.Parent then
                hum.WalkSpeed = origWalkSpeed;
                hum.JumpPower = origJumpPower;
                hum.UseJumpPower = origUseJumpPower;
            end;
            for prompt, origDur in next, PromptDurations do
                if prompt and prompt.Parent then
                    prompt.HoldDuration = origDur;
                end;
            end;
            ctx.FlyControl.F, ctx.FlyControl.B, ctx.FlyControl.L, ctx.FlyControl.R = 0, 0, 0, 0;
            local cbList = ctx.Callbacks.Cleanup;
            for i = 1, #cbList do
                local cb = cbList[i];
                cb.fn(ctx, tunpack(cb.args, 1, cb.n));
            end;
            if ctx.Hooks.OnCleanup then ctx.Hooks.OnCleanup(ctx); end;
        end;

        ctx.Actions.OnCharacter = function(char)
            local cconns = ctx.CharConns;
            for i = 1, #cconns do cconns[i]:Disconnect(); end;
            tclear(cconns);
            local parts = ctx.Parts;
            tclear(parts);

            ctx.Char = char;
            local root = char:WaitForChild("HumanoidRootPart", I9E);
            local hum = nil;
            if opts.AllowNoHumanoid then
                hum = char:FindFirstChildOfClass("Humanoid");
            else
                hum = char:WaitForChild("Humanoid", I9E);
            end;
            ctx.Hum = hum or EMPTY_OBJECT;
            ctx.Root = root or EMPTY_OBJECT;
            if not root or (not opts.AllowNoHumanoid and not hum) then return; end;
            if not char.Parent then
                char.AncestryChanged:Wait();
            end;

            if hum and origHum ~= hum then
                origHum = hum;
                origWalkSpeed = hum.WalkSpeed;
                origJumpPower = hum.JumpPower;
                origUseJumpPower = hum.UseJumpPower;
            end;

            if ctx.Hooks.BeforeCharacter then ctx.Hooks.BeforeCharacter(char, ctx); end;

            local desc = char:GetDescendants();
            for i = 1, #desc do
                local inst = desc[i];
                if inst:IsA("BasePart") then tinsert(parts, inst); end;
            end;
            cconns[1] = char.DescendantAdded:Connect(function(inst)
                if inst:IsA("BasePart") then tinsert(parts, inst); end;
            end);
            cconns[2] = char.DescendantRemoving:Connect(function(inst)
                local idx = tfind(parts, inst);
                if idx then tremove(parts, idx); end;
            end);
            if hum then
                cconns[3] = hum:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
                    if Config.Client.EnableWalkSpeed and hum.WalkSpeed ~= Config.Client.WalkSpeed then
                        hum.WalkSpeed = Config.Client.WalkSpeed;
                    end;
                end);
                cconns[4] = hum:GetPropertyChangedSignal("JumpPower"):Connect(function()
                    if Config.Client.EnableJumpPower and hum.JumpPower ~= Config.Client.JumpPower then
                        hum.UseJumpPower = true;
                        hum.JumpPower = Config.Client.JumpPower;
                    end;
                end);
                ctx.Actions.ApplyWalkSpeed();
                ctx.Actions.ApplyJumpPower();
            end;
            local cbList = ctx.Callbacks.Character;
            for i = 1, #cbList do
                local cb = cbList[i];
                cb.fn(ctx, char, tunpack(cb.args, 1, cb.n));
            end;
            if ctx.Hooks.AfterCharacter then ctx.Hooks.AfterCharacter(char, ctx); end;
            if CoruTask and Config.Client.EnableFly and not CoruTask.CoreDestroyed then
                CoruTask.Handle("Fly");
                tdefer(CoruTask.Handle, "Fly");
            end;
        end;

        if CoruTask then
            CoruTask.New("Fly", function()
                local BG, BV = nil, nil;
                local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled;
                local controlModule = nil;
                if isMobile then
                    local ps = selff:FindFirstChild("PlayerScripts");
                    local pm = ps and ps:FindFirstChild("PlayerModule");
                    if pm then
                        local ok, mod = pcall(function() return require(pm):GetControls(); end);
                        if ok then controlModule = mod; end;
                    end;
                end;

                while true do
                    local root, hum = ctx.Root, ctx.Hum;
                    if not Config.Client.EnableFly or CoruTask.CoreDestroyed or not (root and root.Parent) or not (hum and hum.Parent and hum.Health > 0) then
                        ctx.FlyControl.F, ctx.FlyControl.B, ctx.FlyControl.L, ctx.FlyControl.R = 0, 0, 0, 0;
                        if BG then BG:Destroy(); BG = nil; end;
                        if BV then BV:Destroy(); BV = nil; end;
                        CoruTask.Close("Fly");
                        continue;
                    end;
                    if not BG or BG.Parent ~= root then
                        if BG then BG:Destroy(); end;
                        BG = Instance.new("BodyGyro");
                        BG.P = 9e4;
                        BG.MaxTorque = Vector3.new(9e9, 1e9, 9e9);
                        BG.CFrame = root.CFrame;
                        BG.Parent = root;
                    end;
                    if not BV or BV.Parent ~= root then
                        if BV then BV:Destroy(); end;
                        BV = Instance.new("BodyVelocity");
                        BV.MaxForce = Vector3.new(9e9, 9e9, 9e9);
                        BV.Velocity = Vector3.zero;
                        BV.Parent = root;
                    end;

                    local speed = Config.Client.FlySpeed or 1;
                    if isMobile and controlModule then
                        local mv = controlModule:GetMoveVector();
                        local vel = Vector3.zero;
                        if mv.X ~= 0 then vel += Cam.CFrame.RightVector * (mv.X * speed * 50); end;
                        if mv.Z ~= 0 then vel -= Cam.CFrame.LookVector * (mv.Z * speed * 50); end;
                        BV.Velocity = vel;
                    else
                        local fc = ctx.FlyControl;
                        local fwd = (fc.F + fc.B) * speed;
                        local side = (fc.L + fc.R) * speed;
                        if fwd ~= 0 or side ~= 0 then
                            BV.Velocity = ((Cam.CFrame.LookVector * fwd) + (Cam.CFrame.RightVector * side)) * 50;
                        else
                            BV.Velocity = Vector3.zero;
                        end;
                    end;
                    BG.CFrame = Cam.CFrame;
                    twait(0.05);
                end;
            end);
        end;

        ctx.AutoData = {
            {type = "Toggle", EN = "Full Bright", EN2 = "Make the game brighter, easier to see or look around.", TH1 = "แมพสว่าง", TH2 = "มองเห็นง่ายขึ้น", Path = "FullBright", Callback = function(state)
                ctx.Actions.ApplyFullBright(state);
            end};
            {type = "Toggle", EN = "Instant Prompt", EN2 = "On some prompt/maps, this can flag anti cheat so remember to turn it off when you have to.", TH1 = "กด Prompt เร็วขึ้น", TH2 = "กดพวกปุ่มที่มันขึ้นมาให้กดเร็วขึ้น (Class:Prompt)", Path = "InstantPrompt"};
            {type = "Toggle", EN = "Float", EN2 = "Make your character float in the air.", TH1 = "ลอย", TH2 = "ทำให้ตัวละครเดินบนอากาศได้", Path = "Float", Callback = function(state)
                if not state then FloatPart.Parent = nil; end;
            end};
            {type = "Toggle", EN = "Noclip", EN2 = "Allow you to walk through walls.", TH1 = "เดินทะลุกำแพง", TH2 = "ต้องอธิบายด้วยหรอ", Path = "Noclip", Callback = function(state)
                if not state then ctx.Actions.RestoreNoclip(); end;
            end};
            {type = "Slider", EN = "Walk Speed", EN2 = "Change the speed of your walk.", TH1 = "ความเร็วในการเดิน", TH2 = "ปรับความเร็วการเดิน", Value = {Min = 1, Max = 100}, Path = "WalkSpeed", Callback = function()
                ctx.Actions.ApplyWalkSpeed();
            end};
            {type = "Toggle", EN = "Enable Walk Speed", EN2 = "Enable walk speed modification.", TH1 = "เปิดใช้งานความเร็วในการเดิน", TH2 = "ปรับความเร็วในการเดิน", Path = "EnableWalkSpeed", Callback = function()
                ctx.Actions.ApplyWalkSpeed();
            end};
            {type = "Slider", EN = "Teleport Walk Speed", EN2 = "Change the speed of teleport walk.", TH1 = "ความเร็วในการเดินแบบวาร์ป", TH2 = "ปรับความเร็วในการเดินแบบวาร์ป", Value = {Min = 1, Max = 10}, Path = "TeleportWalkSpeed"};
            {type = "Toggle", EN = "Enable Teleport Walk", EN2 = "Enable teleport walk.", TH1 = "เปิดใช้งานเดินแบบวาร์ป", TH2 = "เปิดใช้งานเดินโดยการวาร์ปไปเรื่อยๆ", Path = "EnableTeleportWalk"};
            {type = "Slider", EN = "Jump Power", EN2 = "Change the power of your jump.", TH1 = "ความแรงในการกระโดด", TH2 = "ปรับความแรงในการกระโดด", Value = {Min = 1, Max = 300}, Path = "JumpPower", Callback = function()
                ctx.Actions.ApplyJumpPower();
            end};
            {type = "Toggle", EN = "Enable Jump Power", EN2 = "Enable jump power modification.", TH1 = "เปิดใช้งานความแรงในการกระโดด", TH2 = "ปรับความแรงในการกระโดด", Path = "EnableJumpPower", Callback = function()
                ctx.Actions.ApplyJumpPower();
            end};
            {type = "Slider", EN = "Fly Speed", EN2 = "Change the speed of your flight.", TH1 = "ความเร็วในการบิน", TH2 = "ปรับความเร็วในการบิน", Value = {Min = 1, Max = 10}, Path = "FlySpeed"};
            {type = "Toggle", EN = "Enable Fly", EN2 = "Allow you to fly.", TH1 = "บิน", TH2 = "บินได้", Path = "EnableFly", Callback = function(state)
                if state and CoruTask then CoruTask.Handle("Fly"); end;
            end};
        };

        function ctx:InitConfig()
            Config.Client = Config.Client or {};
            if Config.Client.FullBright == nil then Config.Client.FullBright = false; end;
            if Config.Client.InstantPrompt == nil then Config.Client.InstantPrompt = false; end;
            if Config.Client.Float == nil then Config.Client.Float = false; end;
            if Config.Client.Noclip == nil then Config.Client.Noclip = false; end;
            if Config.Client.WalkSpeed == nil then Config.Client.WalkSpeed = 16; end;
            if Config.Client.EnableWalkSpeed == nil then Config.Client.EnableWalkSpeed = false; end;
            if Config.Client.TeleportWalkSpeed == nil then Config.Client.TeleportWalkSpeed = 1; end;
            if Config.Client.EnableTeleportWalk == nil then Config.Client.EnableTeleportWalk = false; end;
            if Config.Client.JumpPower == nil then Config.Client.JumpPower = 50; end;
            if Config.Client.EnableJumpPower == nil then Config.Client.EnableJumpPower = false; end;
            if Config.Client.FlySpeed == nil then Config.Client.FlySpeed = 1; end;
            if Config.Client.EnableFly == nil then Config.Client.EnableFly = false; end;
        end;

        function ctx:Start(WindUI)
            if CoruTask then CoruTask.CoreDestroyed = false; end;
            if selff.Character then
                tspawn(ctx.Actions.OnCharacter, selff.Character);
            end;
            ctx.Actions.ApplyFullBright(Config.Client.FullBright);

            local conns = ctx.CoreConnections;
            conns[1] = selff.CharacterAdded:Connect(ctx.Actions.OnCharacter);
            conns[2] = RunService.Stepped:Connect(function()
                if CoruTask and CoruTask.CoreDestroyed then
                    return ctx.Actions.Cleanup();
                end;
                local root = ctx.Root;
                if Config.Client.Float and root and root.Parent then
                    if FloatPart.Parent ~= Workspace then FloatPart.Parent = Workspace; end;
                    FloatPart.CFrame = root.CFrame * FLOAT_OFFSET;
                end;
                if Config.Client.Noclip then
                    local parts = ctx.Parts;
                    for i = 1, #parts do
                        parts[i].CanCollide = false;
                    end;
                end;
                local cbList = ctx.Callbacks.Stepped;
                for i = 1, #cbList do
                    local cb = cbList[i];
                    cb.fn(ctx, tunpack(cb.args, 1, cb.n));
                end;
                if ctx.Hooks.OnStepped then ctx.Hooks.OnStepped(ctx); end;
            end);
            conns[3] = RunService.Heartbeat:Connect(function(delta)
                if CoruTask and CoruTask.CoreDestroyed then
                    return ctx.Actions.Cleanup();
                end;
                local char, hum = ctx.Char, ctx.Hum;
                if Config.Client.EnableTeleportWalk and char and char.Parent and hum and hum.Parent and hum.MoveDirection.Magnitude > 0 then
                    char:TranslateBy(hum.MoveDirection * Config.Client.TeleportWalkSpeed * delta * 10);
                end;
                local cbList = ctx.Callbacks.Heartbeat;
                for i = 1, #cbList do
                    local cb = cbList[i];
                    cb.fn(ctx, delta, tunpack(cb.args, 1, cb.n));
                end;
                if ctx.Hooks.OnHeartbeat then ctx.Hooks.OnHeartbeat(delta, ctx); end;
            end);
            conns[4] = ProximityPromptService.PromptShown:Connect(function(prompt)
                if CoruTask and CoruTask.CoreDestroyed then return; end;
                local cbList = ctx.Callbacks.Prompt;
                for i = 1, #cbList do
                    local cb = cbList[i];
                    if cb.fn(ctx, prompt, tunpack(cb.args, 1, cb.n)) == false then return; end;
                end;
                if ctx.Hooks.OnPrompt and ctx.Hooks.OnPrompt(prompt, ctx) == false then return; end;
                if PromptDurations[prompt] == nil then
                    PromptDurations[prompt] = prompt.HoldDuration;
                end;
                prompt.HoldDuration = Config.Client.InstantPrompt and 0.03 or PromptDurations[prompt];
            end);
            conns[5] = UserInputService.InputBegan:Connect(function(input, gp)
                if gp or not Config.Client.EnableFly then return; end;
                local kc = input.KeyCode;
                if kc == Enum.KeyCode.W then ctx.FlyControl.F = 1;
                elseif kc == Enum.KeyCode.S then ctx.FlyControl.B = -1;
                elseif kc == Enum.KeyCode.A then ctx.FlyControl.L = -1;
                elseif kc == Enum.KeyCode.D then ctx.FlyControl.R = 1; end;
            end);
            conns[6] = UserInputService.InputEnded:Connect(function(input)
                local kc = input.KeyCode;
                if kc == Enum.KeyCode.W then ctx.FlyControl.F = 0;
                elseif kc == Enum.KeyCode.S then ctx.FlyControl.B = 0;
                elseif kc == Enum.KeyCode.A then ctx.FlyControl.L = 0;
                elseif kc == Enum.KeyCode.D then ctx.FlyControl.R = 0; end;
            end);

            if CoruTask then
                if not CoruTask.CoreReady then
                    CoruTask:Init(WindUI);
                end;
                if Config.Client.EnableFly then
                    CoruTask.Handle("Fly");
                end;
                CoruTask.FinishLoad = true;
            end;
        end;

        function ctx:Cleanup()
            ctx.Actions.Cleanup();
        end;

        return ctx;
    end;
};
