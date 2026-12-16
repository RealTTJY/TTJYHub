local GG = GG; if not GG then return game:GetService("Players").LocalPlayer:Kick("TTJY_IDGG"); end;

local HTTPSBASE = "https://";
local FOLBASE = "TTJYStudio/";
local GITBASE2 = "raw.githubusercontent.com/RealTTJY/TTJYHub/refs/heads/main/";

local SetStreamerMode = GG.SetStreamerMode;
local LoadWithVersion = GG.LoadWithVersion;
local emptyfunction = function() end;
local Config = GG.Configs;

local str = string;
local twait = task.wait;
local tspawn = task.spawn;
local tsort = table.sort;
local tinsert = table.insert;
local tclear = table.clear;
local mclamp = math.clamp;
local mhuge = math.huge;
local osclock = os.clock;
local Instancen = Instance.new;
local V2 = Vector2.new;
local V3 = Vector3.new;
local CF = CFrame.new;
local fromRGB = Color3.fromRGB;

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local UserInputService = game:GetService("UserInputService");
local Workspace = game:GetService("Workspace");

local IsA = game.IsA;
local Raycast = Workspace.Raycast;
local GetChildren = game.GetChildren;
local WaitForChild = game.WaitForChild;
local FindFirstChild = game.FindFirstChild;
local IsDescendantOf = game.IsDescendantOf;
local GetMouseLocation = UserInputService.GetMouseLocation;
local FindFirstChildOfClass = game.FindFirstChildOfClass;
local FindFirstAncestorOfClass = game.FindFirstAncestorOfClass;

local GetFiles = function(Folder, Read)
    local Branch = FOLBASE .. Folder .. "/";
    if not isfolder(FOLBASE) then makefolder(FOLBASE); end;
    if not isfolder(Branch) then
        makefolder(Branch);
        twait(0.2);
    end;

    local Files = listfiles(Branch);
    local Pures = {};
    for i = 1, #Files do
        local File = str.gsub(tostring(Files[i]), "\\", "/");
        local Pure = str.match(File, "([^/]+)$") or str.sub(File, #Branch + 1);
        if Pure == "" then continue; end;
        if Read then return Pure; end;
        tinsert(Pures, Pure);
    end; tsort(Pures);
    return Pures;
end;

return {
    Version = "TTJYStudioERA@9294074907#1.0";
    Function = function(...)
        local CoruLib = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "APIs/Coru.lua", "Coru.lua", "TTJYStudioERA@Coru#1.1");
        local ClientLib = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "APIs/Client.lua", "Client.lua", "TTJYStudioERA@Client#1.1");
        local ESPLib = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "APIs/ESP.lua", "ESP.lua", "TTJYStudioERA@ESP#1.0");
        local WindyLib = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "UILibrary/Windy.lua", "Windy.lua", "Windy1.7.0");

        local CoruTask = CoruLib();
        local Client = ClientLib({Config = Config, CoruTask = CoruTask});
        local ESP = ESPLib({Config = Config, Method = Config.Loader and Config.Loader.ESPMode});
        local Windy, Window, CurrentConfig = nil, nil, "DefaultUniversal";

        GG.ESPF_ChangeMode = ESP.Method;

        local SetTargetConfig = function(name)
            name = str.gsub(tostring(name or ""), "[/\\]", "");
            name = str.gsub(name, "%.json$", "");
            if name == "" then name = "DefaultUniversal"; end;
            CurrentConfig = name;
            Window:SetConfigName(FOLBASE .. "Configs/" .. CurrentConfig);
        end;
        local RefreshConfigs = function(clearSelection)
            local files = GetFiles("Configs");
            local drp = Windy.ScriptCache.ConfigList;
            if drp then
                drp.Values = files;
                if clearSelection then drp:Select(nil); else drp:Refresh(files); end;
            end;
            return files;
        end;

        local selff = Client.Player or Players.LocalPlayer;
        local hookfn = hookfunction or replaceclosure or hookfunc;
        local HasDrawing = type(Drawing) == "table" and type(Drawing.new) == "function";

        local VoidPart = Instancen("Part");
        VoidPart.Anchored = true;
        VoidPart.CanCollide = false;
        VoidPart.Transparency = 1;
        VoidPart.Size = V3(1, 1, 1);

        local VEC2 = V3(2, 2, 2);
        local VEC0M0 = V3(0, mhuge, 0);
        local RED = fromRGB(255, 0, 0);
        local WHITE = fromRGB(255, 255, 255);

        local NodeColors = {
            Players = RED;
        };

        local GTarget = nil;
        local AimbotTarget = nil;
        local AimRunning = false;
        local TimerC = 0;
        local hooksInstalled = false;
        local MainGamePacketsRef = nil;
        local ByteNetReliableRef = nil;
        local DeathscreenRef = nil;
        local RESPAWNBUFF = buffer.fromstring("\028\001");
        local VECNUM = {};
        local RaycastIgnoreList = {nil, nil, nil};
        local runtimeConns = {};

        local AimbotCircle = nil;
        if HasDrawing then
            local ok, circle = pcall(Drawing.new, "Circle");
            if ok and circle then
                circle.Thickness = 1.5;
                circle.NumSides = 64;
                circle.Filled = false;
                circle.Color = WHITE;
                circle.Radius = 90;
                circle.Visible = false;
                AimbotCircle = circle;
            end;
        end;

        local params = RaycastParams.new();
        params.FilterType = Enum.RaycastFilterType.Exclude;
        params.IgnoreWater = true;

        local getCam = function()
            return Workspace.CurrentCamera;
        end;

        local isWall = function(fromPos, targetPart, ignore)
            local dir = targetPart.Position - fromPos;
            params.FilterDescendantsInstances = ignore or {};
            local result = Raycast(Workspace, fromPos, dir, params);
            if not result then return true; end;
            if result.Instance == targetPart then return true; end;
            local model = FindFirstAncestorOfClass(targetPart, "Model");
            if model and IsDescendantOf(result.Instance, model) then return true; end;
            return false;
        end;

        local isInSight = function(targetPart)
            local cam = getCam();
            if not cam then return false; end;
            local char = Client.Char;
            if char and targetPart.Parent == char then return true; end;
            local _, onScreen = cam:WorldToViewportPoint(targetPart.Position);
            if not onScreen then return false; end;
            return isWall(cam.CFrame.Position, targetPart, {cam, targetPart.Parent, char});
        end;

        local getNearestPlayer = function()
            local cam = getCam();
            local root = Client.Root;
            local char = Client.Char;
            if not (cam and root and root.Parent) then return nil; end;

            local targetName = (Config.SilentAim and Config.SilentAim.Target) or "Head";
            local nearestTarget, shortestDist = nil, mhuge;
            local chs = GetChildren(Workspace);
            for i = 1, #chs do
                local v = chs[i];
                if v ~= char and IsA(v, "Model") then
                    local hum = FindFirstChildOfClass(v, "Humanoid");
                    local targetPart = FindFirstChild(v, targetName);
                    if targetPart and hum and hum.Health > 0 and isInSight(targetPart) then
                        local d = (targetPart.Position - root.Position).Magnitude;
                        if d < shortestDist then
                            shortestDist = d;
                            nearestTarget = v;
                        end;
                    end;
                end;
            end;
            return nearestTarget;
        end;

        local cancelAimbot = function()
            AimbotTarget = nil;
            if AimbotCircle then AimbotCircle.Color = WHITE; end;
        end;

        local updateAimbot = function()
            local cam = getCam();
            if not cam then return; end;
            local char = Client.Char;
            local mousePos = GetMouseLocation(UserInputService);
            local requiredDist = (Config.Aimbot and Config.Aimbot.CircleSize) or 90;
            local targetName = (Config.Aimbot and Config.Aimbot.Target) or "Head";

            if not AimbotTarget then
                local chs = GetChildren(Workspace);
                for i = 1, #chs do
                    local v = chs[i];
                    if v ~= char and v.Parent and IsA(v, "Model") then
                        local targetPart = FindFirstChild(v, targetName);
                        local hum = FindFirstChildOfClass(v, "Humanoid");
                        if targetPart and hum and hum.Health > 0 then
                            local vec, onScreen = cam:WorldToViewportPoint(targetPart.Position);
                            local dist2D = (V2(mousePos.X, mousePos.Y) - V2(vec.X, vec.Y)).Magnitude;
                            if onScreen and dist2D < requiredDist then
                                RaycastIgnoreList[1] = cam;
                                RaycastIgnoreList[2] = targetPart.Parent;
                                RaycastIgnoreList[3] = char;
                                if isWall(cam.CFrame.Position, targetPart, RaycastIgnoreList) then
                                    requiredDist = dist2D;
                                    AimbotTarget = v;
                                end;
                            end;
                        end;
                    end;
                end;
            else
                local targetPart = FindFirstChild(AimbotTarget, targetName);
                local hum = FindFirstChildOfClass(AimbotTarget, "Humanoid");
                if not targetPart or not hum or hum.Health <= 0 then
                    return cancelAimbot();
                end;
                local vec = cam:WorldToViewportPoint(targetPart.Position);
                if (V2(mousePos.X, mousePos.Y) - V2(vec.X, vec.Y)).Magnitude > requiredDist then
                    return cancelAimbot();
                end;
            end;
        end;

        local applySpin = function(bool, num)
            local root = Client.Root;
            if not (root and root.Parent) then return; end;
            local existing = FindFirstChild(root, "SPIN_AB");
            if bool and existing then
                num = tonumber(num) or 20;
                if not VECNUM[num] then VECNUM[num] = V3(0, num, 0); end;
                existing.AngularVelocity = VECNUM[num];
                return;
            end;
            local chs = GetChildren(root);
            for i = 1, #chs do
                local v = chs[i];
                if v.Parent and v.Name == "SPIN_AB" then
                    v:Destroy();
                end;
            end;
            if not bool then return; end;
            num = tonumber(num) or 20;
            if not VECNUM[num] then VECNUM[num] = V3(0, num, 0); end;
            local spin = Instancen("BodyAngularVelocity", root);
            spin.Name = "SPIN_AB";
            spin.MaxTorque = VEC0M0;
            spin.AngularVelocity = VECNUM[num];
        end;

        local applyThirdPerson = function(state)
            if not state then
                selff.CameraMode = Enum.CameraMode.LockFirstPerson;
                selff.CameraMaxZoomDistance = 0.5;
                selff.CameraMinZoomDistance = 0.5;
            else
                selff.CameraMode = Enum.CameraMode.Classic;
                selff.CameraMaxZoomDistance = 128;
                selff.CameraMinZoomDistance = 10;
            end;
        end;

        local applyNoRender = function(state)
            RunService:Set3dRenderingEnabled(not state);
            local cam = getCam();
            if cam then
                cam.CameraSubject = state and VoidPart or Client.Hum;
            end;
        end;

        local tryRespawn = function()
            if not (DeathscreenRef and DeathscreenRef.Parent) then
                local psg = FindFirstChild(selff, "PlayerGui");
                local gi = psg and FindFirstChild(psg, "Game Interface");
                DeathscreenRef = gi and FindFirstChild(gi, "Deathscreen");
            end;
            if not (DeathscreenRef and DeathscreenRef.Visible) then return; end;
            if MainGamePacketsRef and MainGamePacketsRef.respawn and MainGamePacketsRef.respawn.send then
                MainGamePacketsRef.respawn.send(true);
            elseif ByteNetReliableRef and ByteNetReliableRef.Parent then
                ByteNetReliableRef:FireServer(RESPAWNBUFF);
            end;
        end;

        local installHooks = function()
            if hooksInstalled then return; end;
            hooksInstalled = true;
            tspawn(function()
                local hookedUseWeapon = false;
                local hookUseWeapon = function(sendFn)
                    if hookedUseWeapon or type(sendFn) ~= "function" or not hookfn then return false; end;
                    hookedUseWeapon = true;
                    local oldSend;
                    oldSend = hookfn(sendFn, function(packet)
                        local char = Client.Char;
                        if Config.SilentAim and Config.SilentAim.Enable and GTarget and GTarget.Parent and char and char.Parent and type(packet) == "table" then
                            local head = FindFirstChild(char, "Head");
                            if head then
                                local origin = head.Position;
                                local targetPos = GTarget.Position;
                                local delta = targetPos - origin;
                                if delta.Magnitude > 0 then
                                    packet.origin = origin;
                                    packet.direction = delta.Unit;
                                    packet.position = targetPos;
                                    packet.hitPart = GTarget;
                                    packet.hitResult = FindFirstAncestorOfClass(GTarget, "Model");
                                    packet.was360 = true;
                                    packet.quickscope = true;
                                end;
                            end;
                        end;
                        return oldSend(packet);
                    end);
                    return true;
                end;

                local common = WaitForChild(ReplicatedStorage, "Common", 15);
                local packets = common and WaitForChild(common, "Packets", 15);
                if packets then
                    local mgpMod = FindFirstChild(packets, "MainGamePackets");
                    if mgpMod then
                        local ok, mod = pcall(require, mgpMod);
                        if ok then MainGamePacketsRef = mod; end;
                    end;
                    local wpMod = FindFirstChild(packets, "WeaponPackets");
                    if wpMod then
                        local ok, wp = pcall(require, wpMod);
                        if ok and wp and wp.useWeapon then
                            hookUseWeapon(wp.useWeapon.send);
                        end;
                    end;
                end;

                ByteNetReliableRef = FindFirstChild(ReplicatedStorage, "ByteNetReliable");

                local pss = WaitForChild(selff, "PlayerScripts", 15);
                local pStart = pss and WaitForChild(pss, "Start", 15);
                local sGame = pStart and WaitForChild(pStart, "Game", 15);
                local wcMod = sGame and WaitForChild(sGame, "WeaponClient", 15);
                if wcMod and hookfn then
                    local ok, wc = pcall(require, wcMod);
                    if ok and wc then
                        if type(wc.getBullets) == "function" then
                            local oldGetBullets;
                            oldGetBullets = hookfn(wc.getBullets, function(...)
                                if Config.Client and Config.Client.NoReload then
                                    return 10;
                                end;
                                return oldGetBullets(...);
                            end);
                        end;
                        if not hookedUseWeapon and type(wc.fire) == "function" and debug and debug.getupvalues then
                            local deadline = osclock() + 15;
                            while not hookedUseWeapon and osclock() < deadline do
                                local ups = debug.getupvalues(wc.fire);
                                for i = 1, #ups do
                                    local inner = ups[i];
                                    if type(inner) == "function" then
                                        local ups2 = debug.getupvalues(inner);
                                        for j = 1, #ups2 do
                                            local uv = ups2[j];
                                            if type(uv) == "table" and type(rawget(uv, "send")) == "function" then
                                                if hookUseWeapon(uv.send) then break; end;
                                            end;
                                        end;
                                    end;
                                    if hookedUseWeapon then break; end;
                                end;
                                if not hookedUseWeapon then twait(0.2); end;
                            end;
                        end;
                    end;
                end;
            end);
        end;

        local matchesAimKey = function(input)
            local aimKey = (GG.GlobalBinds and GG.GlobalBinds.AimKey) or "RightMouseButton";
            if input.KeyCode.Name == aimKey or input.UserInputType.Name == aimKey then
                return true;
            end;
            if aimKey == "RightMouseButton" and input.UserInputType == Enum.UserInputType.MouseButton2 then
                return true;
            end;
            return false;
        end;

        local clearRuntimeConns = function()
            for i = 1, #runtimeConns do
                local c = runtimeConns[i];
                if c and c.Connected then c:Disconnect(); end;
            end;
            tclear(runtimeConns);
        end;

        CoruTask.New("Spin", function()
            while true do
                if CoruTask.CoreDestroyed or not (Config.Client and Config.Client.Spin) then
                    applySpin(false);
                    CoruTask.Close("Spin");
                end;
                applySpin(true, Config.Client.SpinSpeed);
                twait(0.1);
            end;
        end);

        CoruTask.New("ESP", function()
            while true do
                if CoruTask.CoreDestroyed or not (Config.GameESP and Config.GameESP.Players) then
                    ESP.Visible("Players", false);
                    CoruTask.Close("ESP");
                end;
                local char = Client.Char;
                local chs = GetChildren(Workspace);
                for i = 1, #chs do
                    local v = chs[i];
                    if v ~= char and v.Parent and IsA(v, "Model") and FindFirstChild(v, "HumanoidRootPart") then
                        ESP.ESP("Players", v, {Color = RED, Size = VEC2, Text = v.Name});
                    end;
                end;
                ESP.Visible("Players", true);
                twait(0.15);
            end;
        end);

        CoruTask.New("OneTap-Main", function()
            while true do
                if CoruTask.CoreDestroyed or not ((Config.SilentAim and Config.SilentAim.Enable) or (Config.Client and Config.Client.AutoRespawn)) then
                    GTarget = nil;
                    CoruTask.Close("OneTap-Main");
                end;
                if Config.SilentAim and Config.SilentAim.Enable then
                    local targetChar = getNearestPlayer();
                    if targetChar then
                        local hitbox = FindFirstChild(targetChar, "Hitbox");
                        local targetName = Config.SilentAim.Target or "Head";
                        if targetName == "Head" and hitbox then
                            GTarget = FindFirstChild(hitbox, "Hitbox_Head") or FindFirstChild(targetChar, "Head");
                        else
                            GTarget = FindFirstChild(targetChar, targetName);
                        end;
                        if GTarget and Config.SilentAim.AutoFire and mouse1click and (osclock() - TimerC) >= 0.25 then
                            TimerC = osclock();
                            mouse1click();
                        end;
                    else
                        GTarget = nil;
                    end;
                else
                    GTarget = nil;
                end;
                if Config.Client and Config.Client.AutoRespawn then
                    tryRespawn();
                end;
                twait(0.1);
            end;
        end);

        Client:AddOnCharacter(function()
            if Config.Client and Config.Client.NoRender then
                applyNoRender(true);
            end;
            if Config.Client and Config.Client.Spin then
                CoruTask.Handle("Spin");
            end;
        end);

        Client:AddOnCleanup(function()
            clearRuntimeConns();
            GTarget = nil;
            AimbotTarget = nil;
            AimRunning = false;
            applySpin(false);
            applyNoRender(false);
            if AimbotCircle then
                pcall(function() AimbotCircle.Visible = false; AimbotCircle:Remove(); end);
                AimbotCircle = nil;
            end;
            ESP.Cleanup();
        end);

        local baseClient = Client.AutoData;
        local ClientTabData = {
            {type = "Toggle", EN = "Third Person", EN2 = "Change the camera perspective to third person.", TH1 = "à¸¡à¸¸à¸¡à¸¡à¸­à¸‡à¸šà¸¸à¸„à¸„à¸¥à¸—à¸µà¹ˆ 3", TH2 = "à¸ªà¸¥à¸±à¸šà¸¡à¸¸à¸¡à¸¡à¸­à¸‡à¹€à¸›à¹‡à¸™à¹à¸šà¸šà¸šà¸¸à¸„à¸„à¸¥à¸—à¸µà¹ˆ 3", VN1 = "GÃ³c nhÃ¬n thá»© 3", VN2 = "Chuyá»ƒn gÃ³c nhÃ¬n camera sang gÃ³c nhÃ¬n thá»© ba.", Bindable = "+", Path = "ThirdPerson", Indicator = "Third Person", Callback = function(state)
                applyThirdPerson(state);
            end};
            {type = "Toggle", EN = "Auto Respawn", EN2 = "Automatically respawn when on the death screen.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¹€à¸à¸´à¸”à¹ƒà¸«à¸¡à¹ˆ", TH2 = "à¹€à¸›à¸´à¸”à¹ƒà¸Šà¹‰à¸‡à¸²à¸™à¸­à¸­à¹‚à¸•à¹‰à¹€à¸à¸´à¸”à¹ƒà¸«à¸¡à¹ˆ", VN1 = "Tá»± Ä‘á»™ng há»“i sinh", VN2 = "Tá»± Ä‘á»™ng há»“i sinh khi á»Ÿ mÃ n hÃ¬nh cháº¿t.", Bindable = "+", Path = "AutoRespawn", Indicator = "Auto Respawn", Callback = function(state)
                if state then CoruTask.Handle("OneTap-Main"); end;
            end};
            {type = "Toggle", EN = "No Reload", EN2 = "Turns off weapon reloading.", TH1 = "à¸›à¸´à¸”à¹ƒà¸Šà¹‰à¸‡à¸²à¸™à¸à¸²à¸£à¸£à¸µà¹‚à¸«à¸¥à¸”", TH2 = "à¸›à¸´à¸”à¹ƒà¸Šà¹‰à¸‡à¸²à¸™à¸à¸²à¸£à¸£à¸µà¹‚à¸«à¸¥à¸”à¸›à¸·à¸™", VN1 = "KhÃ´ng cáº§n náº¡p Ä‘áº¡n", VN2 = "Táº¯t thá»i gian náº¡p Ä‘áº¡n cá»§a vÅ© khÃ­.", Bindable = "+", Path = "NoReload", Indicator = "No Reload"};
            {type = "Toggle", EN = "No Render", EN2 = "Disable 3D rendering to boost FPS while AFK.", TH1 = "à¸›à¸´à¸”à¸à¸²à¸£ Render", TH2 = "à¹€à¸›à¸¥à¸µà¹ˆà¸¢à¸™à¸à¸¥à¹‰à¸­à¸‡à¹à¸¥à¸°à¸›à¸´à¸”à¸à¸²à¸£ render 3D", VN1 = "Táº¯t káº¿t xuáº¥t 3D", VN2 = "Táº¯t hiá»ƒn thá»‹ 3D Ä‘á»ƒ tÄƒng FPS khi treo mÃ¡y.", Bindable = "+", Path = "NoRender", Indicator = "No Render", Callback = function(state)
                applyNoRender(state);
            end};
            {type = "Space"};
            {type = "Slider", EN = "Spin Speed", EN2 = "Change the speed of character spin.", TH1 = "à¸„à¸§à¸²à¸¡à¹€à¸£à¹‡à¸§à¹ƒà¸™à¸à¸²à¸£à¸«à¸¡à¸¸à¸™", TH2 = "à¸›à¸£à¸±à¸šà¸„à¸§à¸²à¸¡à¹€à¸£à¹‡à¸§à¹ƒà¸™à¸à¸²à¸£à¸«à¸¡à¸¸à¸™", VN1 = "Tá»‘c Ä‘á»™ xoay", VN2 = "Äiá»u chá»‰nh tá»‘c Ä‘á»™ xoay nhÃ¢n váº­t.", Value = {Min = 1, Max = 100}, Step = 1, Path = "SpinSpeed", Callback = function(val)
                if Config.Client.Spin then applySpin(true, val); end;
            end};
            {type = "Toggle", EN = "Spin", EN2 = "Spin your character.", TH1 = "à¸«à¸¡à¸¸à¸™", TH2 = "à¸«à¸¡à¸¸à¸™à¸•à¸±à¸§à¸¥à¸°à¸„à¸£", VN1 = "Xoay nhÃ¢n váº­t", VN2 = "LÃ m nhÃ¢n váº­t xoay liÃªn tá»¥c.", Bindable = "+", Path = "Spin", Indicator = "Spin", Callback = function(state)
                if state then CoruTask.Handle("Spin"); else applySpin(false); end;
            end};
            {type = "Space"};
            {type = "Toggle", EN = baseClient[1].EN, EN2 = baseClient[1].EN2, TH1 = baseClient[1].TH1, TH2 = baseClient[1].TH2, VN1 = "Báº£n Ä‘á»“ sÃ¡ng", VN2 = "LÃ m báº£n Ä‘á»“ sÃ¡ng hÆ¡n Ä‘á»ƒ dá»… quan sÃ¡t.", Bindable = "+", Path = baseClient[1].Path, Indicator = "Full Bright", Callback = baseClient[1].Callback};
            {type = "Toggle", EN = baseClient[3].EN, EN2 = baseClient[3].EN2, TH1 = baseClient[3].TH1, TH2 = baseClient[3].TH2, VN1 = "Äi trÃªn khÃ´ng", VN2 = "Táº¡o bá»‡ vÃ´ hÃ¬nh dÆ°á»›i chÃ¢n Ä‘á»ƒ Ä‘i trÃªn khÃ´ng.", Bindable = "+", Path = baseClient[3].Path, Indicator = "Float", Callback = baseClient[3].Callback};
            {type = "Toggle", EN = baseClient[4].EN, EN2 = baseClient[4].EN2, TH1 = baseClient[4].TH1, TH2 = baseClient[4].TH2, VN1 = "Äi xuyÃªn tÆ°á»ng", VN2 = "Cho phÃ©p nhÃ¢n váº­t Ä‘i xuyÃªn qua tÆ°á»ng.", Bindable = "+", Path = baseClient[4].Path, Indicator = "Noclip", Callback = baseClient[4].Callback};
            {type = "Space"};
            {type = "Slider", EN = baseClient[5].EN, EN2 = baseClient[5].EN2, TH1 = baseClient[5].TH1, TH2 = baseClient[5].TH2, VN1 = "Tá»‘c Ä‘á»™ Ä‘i bá»™", VN2 = "Thay Ä‘á»•i tá»‘c Ä‘á»™ di chuyá»ƒn cá»§a nhÃ¢n váº­t.", Value = baseClient[5].Value, Path = baseClient[5].Path, Callback = baseClient[5].Callback};
            {type = "Toggle", EN = baseClient[6].EN, EN2 = baseClient[6].EN2, TH1 = baseClient[6].TH1, TH2 = baseClient[6].TH2, VN1 = "Báº­t tá»‘c Ä‘á»™ Ä‘i bá»™", VN2 = "Báº­t/táº¯t tÃ¹y chá»‰nh tá»‘c Ä‘á»™ Ä‘i bá»™.", Bindable = "+", Path = baseClient[6].Path, Indicator = "Walk Speed", Callback = baseClient[6].Callback};
            {type = "Slider", EN = baseClient[7].EN, EN2 = baseClient[7].EN2, TH1 = baseClient[7].TH1, TH2 = baseClient[7].TH2, VN1 = "Tá»‘c Ä‘á»™ dá»‹ch chuyá»ƒn bÆ°á»›c", VN2 = "Thay Ä‘á»•i tá»‘c Ä‘á»™ khi báº­t Teleport Walk.", Value = baseClient[7].Value, Path = baseClient[7].Path};
            {type = "Toggle", EN = baseClient[8].EN, EN2 = baseClient[8].EN2, TH1 = baseClient[8].TH1, TH2 = baseClient[8].TH2, VN1 = "Báº­t Ä‘i bá»™ dá»‹ch chuyá»ƒn", VN2 = "Di chuyá»ƒn nhanh báº±ng cÃ¡ch dá»‹ch chuyá»ƒn liÃªn tá»¥c.", Bindable = "+", Path = baseClient[8].Path, Indicator = "Teleport Walk"};
            {type = "Slider", EN = baseClient[9].EN, EN2 = baseClient[9].EN2, TH1 = baseClient[9].TH1, TH2 = baseClient[9].TH2, VN1 = "Lá»±c nháº£y", VN2 = "Äiá»u chá»‰nh lá»±c nháº£y cá»§a nhÃ¢n váº­t.", Value = baseClient[9].Value, Path = baseClient[9].Path, Callback = baseClient[9].Callback};
            {type = "Toggle", EN = baseClient[10].EN, EN2 = baseClient[10].EN2, TH1 = baseClient[10].TH1, TH2 = baseClient[10].TH2, VN1 = "Báº­t lá»±c nháº£y", VN2 = "Báº­t/táº¯t tÃ¹y chá»‰nh lá»±c nháº£y.", Bindable = "+", Path = baseClient[10].Path, Indicator = "Jump Power", Callback = baseClient[10].Callback};
            {type = "Slider", EN = baseClient[11].EN, EN2 = baseClient[11].EN2, TH1 = baseClient[11].TH1, TH2 = baseClient[11].TH2, VN1 = "Tá»‘c Ä‘á»™ bay", VN2 = "Äiá»u chá»‰nh tá»‘c Ä‘á»™ khi bay.", Value = baseClient[11].Value, Path = baseClient[11].Path};
            {type = "Toggle", EN = baseClient[12].EN, EN2 = baseClient[12].EN2, TH1 = baseClient[12].TH1, TH2 = baseClient[12].TH2, VN1 = "Báº­t cháº¿ Ä‘á»™ bay", VN2 = "Cho phÃ©p nhÃ¢n váº­t bay tá»± do.", Bindable = "+", Path = baseClient[12].Path, Indicator = "Fly", Callback = baseClient[12].Callback};
        };

        local AutoData = {
            Welcome = GG.WelcomeExport();
            Clients = ClientTabData;
            SilentAim = {
                {type = "Paragraph", EN = "Wall Check & Look Direction", EN2 = "These 2 are forced by the script due to Anti Cheat.", TH1 = "à¹€à¸Šà¹‡à¸„à¸à¸³à¹à¸žà¸‡ & à¸—à¸´à¸¨à¸—à¸²à¸‡à¸—à¸µà¹ˆà¸¡à¸­à¸‡", TH2 = "à¸ªà¸­à¸‡à¸­à¸¢à¹ˆà¸²à¸‡à¸™à¸µà¹‰à¸ªà¸„à¸£à¸´à¸›à¸ˆà¸°à¸šà¸±à¸‡à¸„à¸±à¸šà¹ƒà¸Šà¹‰à¹€à¸™à¸·à¹ˆà¸­à¸‡à¸ˆà¸²à¸à¸à¸±à¸™à¹‚à¸›à¸£", VN1 = "Kiá»ƒm tra tÆ°á»ng & HÆ°á»›ng nhÃ¬n", VN2 = "Hai tÃ­nh nÄƒng nÃ y Ä‘Æ°á»£c báº­t báº¯t buá»™c Ä‘á»ƒ trÃ¡nh Anti-Cheat."};
                {type = "Dropdown", EN = "Target", EN2 = "Select where Silent Aim should aim at.", TH1 = "à¹€à¸›à¹‰à¸²à¸«à¸¡à¸²à¸¢", TH2 = "à¹€à¸¥à¸·à¸­à¸à¸ˆà¸¸à¸”à¸—à¸µà¹ˆà¸ªà¸„à¸£à¸´à¸›à¸„à¸§à¸£à¹€à¸¥à¹‡à¸‡", VN1 = "Má»¥c tiÃªu", VN2 = "Chá»n bá»™ pháº­n má»¥c tiÃªu cho Silent Aim.", Values = {"Head", "HumanoidRootPart"}, Path = "Target"};
                {type = "Toggle", EN = "Self-Shot [Patched]", EN2 = "Allow you to shoot at your own character.", TH1 = "à¸¢à¸´à¸‡à¸•à¸±à¸§à¹€à¸­à¸‡", TH2 = "à¹à¸žà¸•à¸Šà¹Œà¹à¸¥à¹‰à¸§", VN1 = "Tá»± báº¯n [ÄÃ£ vÃ¡]", VN2 = "TÃ­nh nÄƒng Ä‘Ã£ bá»‹ vÃ¡.", Locked = true, Path = "SelfShot"};
                {type = "Toggle", EN = "Auto Fire", EN2 = "Automatically fire when the target is in sight.", TH1 = "à¸¢à¸´à¸‡à¸­à¸±à¸•à¹‚à¸™à¸¡à¸±à¸•à¸´", TH2 = "à¸¢à¸´à¸‡à¸­à¸±à¸•à¹‚à¸™à¸¡à¸±à¸•à¸´à¹€à¸¡à¸·à¹ˆà¸­à¹€à¸›à¹‰à¸²à¸«à¸¡à¸²à¸¢à¸­à¸¢à¸¹à¹ˆà¹ƒà¸™à¸ªà¸²à¸¢à¸•à¸²", VN1 = "Tá»± Ä‘á»™ng báº¯n", VN2 = "Tá»± Ä‘á»™ng báº¯n khi má»¥c tiÃªu trong táº§m ngáº¯m.", Bindable = "+", Path = "AutoFire", Indicator = "Auto Fire"};
                {type = "Toggle", EN = "Enable", EN2 = "Enable Silent Aim.", TH1 = "à¹€à¸›à¸´à¸”à¹ƒà¸Šà¹‰à¸‡à¸²à¸™", TH2 = "à¹€à¸›à¸´à¸”à¹ƒà¸Šà¹‰à¸‡à¸²à¸™ Silent Aim", VN1 = "Báº­t Silent Aim", VN2 = "KÃ­ch hoáº¡t Silent Aim.", Bindable = "+", Path = "Enable", Indicator = "Silent Aim", Callback = function(state)
                    if state then CoruTask.Handle("OneTap-Main"); else GTarget = nil; end;
                end};
            };
            Aimbot = {
                {type = "Paragraph", EN = "Wall Check & Look Direction", EN2 = "These 2 are forced by the script due to Anti Cheat.", TH1 = "à¹€à¸Šà¹‡à¸„à¸à¸³à¹à¸žà¸‡ & à¸—à¸´à¸¨à¸—à¸²à¸‡à¸—à¸µà¹ˆà¸¡à¸­à¸‡", TH2 = "à¸ªà¸­à¸‡à¸­à¸¢à¹ˆà¸²à¸‡à¸™à¸µà¹‰à¸ªà¸„à¸£à¸´à¸›à¸ˆà¸°à¸šà¸±à¸‡à¸„à¸±à¸šà¹ƒà¸Šà¹‰à¹€à¸™à¸·à¹ˆà¸­à¸‡à¸ˆà¸²à¸à¸à¸±à¸™à¹‚à¸›à¸£", VN1 = "Kiá»ƒm tra tÆ°á»ng & HÆ°á»›ng nhÃ¬n", VN2 = "Hai tÃ­nh nÄƒng nÃ y Ä‘Æ°á»£c báº­t báº¯t buá»™c Ä‘á»ƒ trÃ¡nh Anti-Cheat."};
                {type = "Dropdown", EN = "Target", EN2 = "Select where Aimbot should aim at.", TH1 = "à¹€à¸›à¹‰à¸²à¸«à¸¡à¸²à¸¢", TH2 = "à¹€à¸¥à¸·à¸­à¸à¸ˆà¸¸à¸”à¸—à¸µà¹ˆà¸ªà¸„à¸£à¸´à¸›à¸„à¸§à¸£à¹€à¸¥à¹‡à¸‡", VN1 = "Má»¥c tiÃªu", VN2 = "Chá»n bá»™ pháº­n má»¥c tiÃªu cho Aimbot.", Values = {"Head", "HumanoidRootPart"}, Path = "Target"};
                {type = "Space"};
                {type = "Slider", EN = "Circle Size", EN2 = "Adjust Aimbot FOV circle radius.", TH1 = "à¸‚à¸™à¸²à¸”à¸§à¸‡à¸à¸¥à¸¡", TH2 = "à¸›à¸£à¸±à¸šà¸‚à¸™à¸²à¸”à¸£à¸±à¸¨à¸¡à¸µà¸§à¸‡à¸à¸¥à¸¡ Aimbot", VN1 = "KÃ­ch thÆ°á»›c vÃ²ng trÃ²n", VN2 = "Äiá»u chá»‰nh bÃ¡n kÃ­nh vÃ²ng FOV Aimbot.", Value = {Min = 1, Max = 360}, Step = 0.1, Path = "CircleSize"};
                {type = "Toggle", EN = "Show Circle", EN2 = "Display the Aimbot FOV circle.", TH1 = "à¹à¸ªà¸”à¸‡à¸§à¸‡à¸à¸¥à¸¡", TH2 = "à¹à¸ªà¸”à¸‡à¸§à¸‡à¸à¸¥à¸¡ Aimbot à¸šà¸™à¸«à¸™à¹‰à¸²à¸ˆà¸­", VN1 = "Hiá»‡n vÃ²ng trÃ²n", VN2 = "Hiá»ƒn thá»‹ vÃ²ng trÃ²n FOV Aimbot.", Path = "ShowCircle", Indicator = "FOV Circle"};
                {type = "Space"};
                {type = "Toggle", EN = "Enable", EN2 = "Hold your bound key to lock onto targets.", TH1 = "à¹€à¸›à¸´à¸”à¹ƒà¸Šà¹‰à¸‡à¸²à¸™", TH2 = "à¸à¸”à¸„à¹‰à¸²à¸‡à¸›à¸¸à¹ˆà¸¡à¸—à¸µà¹ˆà¸•à¸±à¹‰à¸‡à¹„à¸§à¹‰à¹€à¸žà¸·à¹ˆà¸­à¸¥à¹‡à¸­à¸à¹€à¸›à¹‰à¸²à¸«à¸¡à¸²à¸¢", VN1 = "Báº­t Aimbot", VN2 = "Giá»¯ phÃ­m Ä‘Ã£ gÃ¡n Ä‘á»ƒ khÃ³a má»¥c tiÃªu.", Bindable = "++", BindToGlobal = "AimKey", Path = "Enable", Indicator = "Aimbot", Callback = function(state)
                    if not state then cancelAimbot(); end;
                end};
            };
            GameESP = {
                {type = "Toggle", EN = "Players", EN2 = "Highlight enemy players across the map.", TH1 = "ESP à¸œà¸¹à¹‰à¹€à¸¥à¹ˆà¸™", TH2 = "à¹€à¸›à¸´à¸”à¹ƒà¸Šà¹‰à¸‡à¸²à¸™ ESP à¸œà¸¹à¹‰à¹€à¸¥à¹ˆà¸™", VN1 = "ESP NgÆ°á»i chÆ¡i", VN2 = "ÄÃ¡nh dáº¥u ngÆ°á»i chÆ¡i khÃ¡c trÃªn báº£n Ä‘á»“.", Bindable = "+", Path = "Players", Indicator = "Players ESP", Callback = function(state)
                    if state then
                        CoruTask.Handle("ESP");
                    else
                        ESP.Visible("Players", false);
                    end;
                end};
            };
            Core = {
                {Title = "General", EN = "General", TH1 = "à¸•à¸±à¹‰à¸‡à¸„à¹ˆà¸²à¸—à¸±à¹ˆà¸§à¹„à¸›", VN1 = "CÃ i Ä‘áº·t chung", Open = true, dat = {
                    {type = "Dropdown", EN = "Language", EN2 = "Switch UI display language", TH1 = "à¸ à¸²à¸©à¸²", TH2 = "à¹€à¸›à¸¥à¸µà¹ˆà¸¢à¸™à¸ à¸²à¸©à¸²à¸—à¸µà¹ˆà¹à¸ªà¸”à¸‡à¸šà¸™ UI", VN1 = "NgÃ´n ngá»¯", VN2 = "Chuyá»ƒn Ä‘á»•i ngÃ´n ngá»¯ hiá»ƒn thá»‹ giao diá»‡n", Values = {"English (US)", "Thai", "Vietnamese"}, Path = "Language", Callback = function(lang)
                        if Window and Window.SetLanguage then
                            Window:SetLanguage(lang);
                        elseif Windy and Windy.SetLanguage then
                            Windy:SetLanguage(lang);
                        end;
                    end};
                    {type = "Keybind", EN = "UI Toggle Key", EN2 = "Key to hide/show the menu.", TH1 = "à¸›à¸¸à¹ˆà¸¡à¹€à¸›à¸´à¸”/à¸›à¸´à¸”à¹€à¸¡à¸™à¸¹", TH2 = "à¸›à¸¸à¹ˆà¸¡à¸ªà¸³à¸«à¸£à¸±à¸šà¸‹à¹ˆà¸­à¸™à¸«à¸£à¸·à¸­à¹à¸ªà¸”à¸‡à¹€à¸¡à¸™à¸¹", VN1 = "PhÃ­m báº­t/táº¯t menu", VN2 = "PhÃ­m Ä‘á»ƒ áº©n hoáº·c hiá»‡n menu.", Path = "UIKeybind", Callback = function(key)
                        if Window and Window.SetToggleKey then
                            Window:SetToggleKey(Enum.KeyCode[key] or Enum.KeyCode.RightControl);
                        end;
                    end};
                    {type = "Toggle", EN = "Streamer Mode", EN2 = "Hiding your name from CoreGuis", TH1 = "à¸ªà¸•à¸£à¸µà¸¡à¹€à¸¡à¸­à¸£à¹Œà¹‚à¸«à¸¡à¸”", TH2 = "à¸‹à¹ˆà¸­à¸™à¸Šà¸·à¹ˆà¸­à¸ˆà¸²à¸ CoreGuis", VN1 = "Cháº¿ Ä‘á»™ Streamer", VN2 = "áº¨n tÃªn cá»§a báº¡n khá»i CoreGuis", Path = "StreamerMode", Indicator = "Streamer Mode", Callback = function(state)
                        if SetStreamerMode then SetStreamerMode(state); end;
                    end};
                    {type = "Toggle", EN = "Log Errors", EN2 = "Write script warnings and errors to error.log", TH1 = "à¸šà¸±à¸™à¸—à¸¶à¸à¸‚à¹‰à¸­à¸œà¸´à¸”à¸žà¸¥à¸²à¸”", TH2 = "à¸šà¸±à¸™à¸—à¸¶à¸à¸›à¸£à¸°à¸§à¸±à¸•à¸´à¸‚à¹‰à¸­à¸œà¸´à¸”à¸žà¸¥à¸²à¸”à¸¥à¸‡à¹„à¸Ÿà¸¥à¹Œ error.log", VN1 = "Ghi nháº­t kÃ½ lá»—i", VN2 = "Ghi cáº£nh bÃ¡o vÃ  lá»—i script vÃ o error.log", Path = "LogErrors"};
                    {type = "Toggle", EN = "Kick On Fatal Error", EN2 = "Kick player instead of warning when fatal loader errors occur", TH1 = "à¹€à¸•à¸°à¹€à¸¡à¸·à¹ˆà¸­à¹€à¸à¸´à¸”à¸‚à¹‰à¸­à¸œà¸´à¸”à¸žà¸¥à¸²à¸”à¸£à¹‰à¸²à¸¢à¹à¸£à¸‡", TH2 = "à¹€à¸•à¸°à¸œà¸¹à¹‰à¹€à¸¥à¹ˆà¸™à¹à¸—à¸™à¸à¸²à¸£à¹à¸ˆà¹‰à¸‡à¹€à¸•à¸·à¸­à¸™à¹€à¸¡à¸·à¹ˆà¸­à¸žà¸šà¸‚à¹‰à¸­à¸œà¸´à¸”à¸žà¸¥à¸²à¸”à¸£à¹‰à¸²à¸¢à¹à¸£à¸‡", VN1 = "Kick khi gáº·p lá»—i nghiÃªm trá»ng", VN2 = "Kick ngÆ°á»i chÆ¡i thay vÃ¬ cáº£nh bÃ¡o khi xáº£y ra lá»—i nghiÃªm trá»ng", Path = "KickOnError"};
                }};
                {Title = "Configs", EN = "Configs", TH1 = "à¸ˆà¸±à¸”à¸à¸²à¸£à¸„à¸­à¸™à¸Ÿà¸´à¸", VN1 = "Quáº£n lÃ½ cáº¥u hÃ¬nh", Open = true, dat = {
                    {type = "Dropdown", EN = "Saved Configs", EN2 = "Select a config from " .. FOLBASE .. "Configs", TH1 = "à¸„à¸­à¸™à¸Ÿà¸´à¸à¸—à¸µà¹ˆà¸šà¸±à¸™à¸—à¸¶à¸à¹„à¸§à¹‰", TH2 = "à¹€à¸¥à¸·à¸­à¸à¸„à¸­à¸™à¸Ÿà¸´à¸à¸ˆà¸²à¸ " .. FOLBASE .. "Configs", VN1 = "Cáº¥u hÃ¬nh Ä‘Ã£ lÆ°u", VN2 = "Chá»n cáº¥u hÃ¬nh tá»« " .. FOLBASE .. "Configs", Global = "ConfigList", SearchBarEnabled = true, AllowNone = true, Values = GetFiles("Configs"), Flag = nil, Callback = function(v)
                        if not v or v == "" then return; end;
                        SetTargetConfig(v);
                        if Windy.ScriptCache.ConfigNameInput then Windy.ScriptCache.ConfigNameInput:Set(CurrentConfig); end;
                    end, RECall = {EN = "Refresh Configs", TH1 = "à¸£à¸µà¹€à¸Ÿà¸£à¸Šà¸£à¸²à¸¢à¸à¸²à¸£à¸„à¸­à¸™à¸Ÿà¸´à¸", VN1 = "LÃ m má»›i cáº¥u hÃ¬nh", Icon = "refresh-cw", Flag = nil, RECall = function()
                        return RefreshConfigs(false);
                    end}};
                    {type = "Space"};
                    {type = "Input", EN = "Config Name", EN2 = "Config name under " .. FOLBASE .. "Configs", TH1 = "à¸Šà¸·à¹ˆà¸­à¹„à¸Ÿà¸¥à¹Œà¸„à¸­à¸™à¸Ÿà¸´à¸", TH2 = "à¸Šà¸·à¹ˆà¸­à¹„à¸Ÿà¸¥à¹Œà¸„à¸­à¸™à¸Ÿà¸´à¸à¸ à¸²à¸¢à¹ƒà¸•à¹‰ " .. FOLBASE .. "Configs", VN1 = "TÃªn cáº¥u hÃ¬nh", VN2 = "TÃªn tá»‡p cáº¥u hÃ¬nh trong " .. FOLBASE .. "Configs", Global = "ConfigNameInput", Placeholder = "DefaultUniversal", Value = "DefaultUniversal", Flag = nil, Callback = function(v)
                        SetTargetConfig(v);
                    end};
                    {type = "Toggle", EN = "Save & Load Bindable Keys", EN2 = "Include toggle keybinds when saving or loading config", TH1 = "à¸šà¸±à¸™à¸—à¸¶à¸à¹à¸¥à¸°à¹‚à¸«à¸¥à¸”à¸›à¸¸à¹ˆà¸¡à¸¥à¸±à¸”", TH2 = "à¸£à¸§à¸¡à¸›à¸¸à¹ˆà¸¡à¸¥à¸±à¸”à¹€à¸¡à¸·à¹ˆà¸­à¸šà¸±à¸™à¸—à¸¶à¸à¸«à¸£à¸·à¸­à¹‚à¸«à¸¥à¸”à¸„à¸­à¸™à¸Ÿà¸´à¸", VN1 = "LÆ°u & Táº£i phÃ­m táº¯t", VN2 = "Bao gá»“m phÃ­m táº¯t khi lÆ°u hoáº·c táº£i cáº¥u hÃ¬nh", Value = true, IsSaveBindableToggle = true, Flag = nil};
                    {type = "Button", EN = "Save Config", TH1 = "à¸šà¸±à¸™à¸—à¸¶à¸à¸„à¸­à¸™à¸Ÿà¸´à¸", VN1 = "LÆ°u cáº¥u hÃ¬nh", Icon = "save", Justify = "Center", Color = "Green", IsConfigSave = true, Flag = nil, Callback = function()
                        RefreshConfigs(false);
                    end};
                    {type = "Button", EN = "Load Config", TH1 = "à¹‚à¸«à¸¥à¸”à¸„à¸­à¸™à¸Ÿà¸´à¸", VN1 = "Táº£i cáº¥u hÃ¬nh", Icon = "upload", Justify = "Center", Color = "Blue", IsConfigLoad = true, Flag = nil};
                    {type = "Button", EN = "Delete Config", TH1 = "à¸¥à¸šà¸„à¸­à¸™à¸Ÿà¸´à¸", VN1 = "XÃ³a cáº¥u hÃ¬nh", Icon = "trash-2", Justify = "Center", Color = "Red", IsConfigDelete = true, Flag = nil, Callback = function()
                        RefreshConfigs(true);
                    end};
                }};
            };
            ESP = {
                {Title = "Global ESP", EN = "Global ESP", TH1 = "à¸•à¸±à¹‰à¸‡à¸„à¹ˆà¸² ESP à¸—à¸±à¹ˆà¸§à¹„à¸›", VN1 = "CÃ i Ä‘áº·t ESP chung", Open = true, dat = {
                    {type = "Dropdown", EN = "ESP Mode", EN2 = "Change global ESP rendering mode.", TH1 = "à¹‚à¸«à¸¡à¸” ESP", TH2 = "à¹€à¸›à¸¥à¸µà¹ˆà¸¢à¸™à¸£à¸¹à¸›à¹à¸šà¸šà¸à¸²à¸£à¹à¸ªà¸”à¸‡à¸œà¸¥ ESP", VN1 = "Cháº¿ Ä‘á»™ ESP", VN2 = "Thay Ä‘á»•i cháº¿ Ä‘á»™ hiá»ƒn thá»‹ ESP chung.", Values = {"Box", "Highlight", "2D"}, Path = "Mode", Callback = function(mode)
                        if Config.Loader then Config.Loader.ESPMode = mode; end;
                        ESP.Method(mode);
                    end};
                }};
            };
            ESPCustom = {
                {Title = "Players", EN = "Players", TH1 = "à¸œà¸¹à¹‰à¹€à¸¥à¹ˆà¸™", VN1 = "NgÆ°á»i chÆ¡i", Class = "Players", Pointer = "ESP", TextPath = "Players/ShowText", SizePath = "Players/TextSize", ScalePath = "Players/TextScale", ColorPath = "Players/TextColor", DefaultColor = NodeColors.Players, Open = true};
            };
            UI = {
                {Title = "Appearance", EN = "Appearance", TH1 = "à¸£à¸¹à¸›à¸¥à¸±à¸à¸©à¸“à¹Œ UI", VN1 = "Giao diá»‡n UI", Open = true, dat = {
                    {type = "Dropdown", EN = "Theme", EN2 = "Switch UI color theme", TH1 = "à¸˜à¸µà¸¡", TH2 = "à¹€à¸›à¸¥à¸µà¹ˆà¸¢à¸™à¸˜à¸µà¸¡à¸ªà¸µà¸‚à¸­à¸‡ UI", VN1 = "Chá»§ Ä‘á»", VN2 = "Äá»•i báº£ng mÃ u giao diá»‡n UI", SearchBarEnabled = true, Values = {"Dark", "Light", "Rose", "Plant", "Red", "Indigo", "Sky", "Violet", "Amber", "Emerald", "Midnight", "Crimson", "Monokai Pro", "Cotton Candy", "Rainbow"}, Path = "Theme", Callback = function(themeName)
                        Windy:SetTheme(themeName);
                    end};
                    {type = "Toggle", EN = "Window Transparency", EN2 = "Toggle frosted background transparency", TH1 = "à¸„à¸§à¸²à¸¡à¹‚à¸›à¸£à¹ˆà¸‡à¹ƒà¸ªà¸‚à¸­à¸‡à¸«à¸™à¹‰à¸²à¸•à¹ˆà¸²à¸‡", TH2 = "à¹€à¸›à¸´à¸”/à¸›à¸´à¸”à¸žà¸·à¹‰à¸™à¸«à¸¥à¸±à¸‡à¸«à¸™à¹‰à¸²à¸•à¹ˆà¸²à¸‡à¹à¸šà¸šà¹‚à¸›à¸£à¹ˆà¸‡à¹à¸ªà¸‡", VN1 = "Äá»™ trong suá»‘t cá»­a sá»•", VN2 = "Báº­t/táº¯t ná»n cá»­a sá»• trong suá»‘t", Global = "UITransparency", Path = "Transparent", Callback = function(state)
                        Window:ToggleTransparency(state);
                    end};
                    {type = "Toggle", EN = "Acrylic Blur", EN2 = "Toggle glass DepthOfField blur behind window", TH1 = "à¹€à¸šà¸¥à¸­à¸žà¸·à¹‰à¸™à¸«à¸¥à¸±à¸‡à¹à¸šà¸š Acrylic", TH2 = "à¹€à¸›à¸´à¸”/à¸›à¸´à¸”à¹€à¸­à¸Ÿà¹€à¸Ÿà¸à¸•à¹Œà¹€à¸šà¸¥à¸­à¸”à¹‰à¸²à¸™à¸«à¸¥à¸±à¸‡à¸«à¸™à¹‰à¸²à¸•à¹ˆà¸²à¸‡", VN1 = "LÃ m má» Acrylic", VN2 = "Báº­t/táº¯t hiá»‡u á»©ng lÃ m má» kÃ­nh phÃ­a sau cá»­a sá»•", Path = "Acrylic", Callback = function(state)
                        Windy:ToggleAcrylic(state);
                        if state and not Window.Transparent and Windy.ScriptCache.UITransparency then Windy.ScriptCache.UITransparency:Set(true); end;
                    end};
                }};
                {Title = "Indicator HUD", EN = "Indicator HUD", TH1 = "à¹à¸œà¸‡à¸ªà¸–à¸²à¸™à¸° Indicator", VN1 = "Báº£ng tráº¡ng thÃ¡i Indicator", Open = true, dat = {
                    {type = "Toggle", EN = "Show Indicator", EN2 = "Display active toggles & keybind pills on screen", TH1 = "à¹à¸ªà¸”à¸‡à¹à¸œà¸‡ Indicator", TH2 = "à¹à¸ªà¸”à¸‡à¸£à¸²à¸¢à¸à¸²à¸£à¸Ÿà¸±à¸‡à¸à¹Œà¸Šà¸±à¸™à¸—à¸µà¹ˆà¹€à¸›à¸´à¸”à¹ƒà¸Šà¹‰à¸‡à¸²à¸™à¹à¸¥à¸°à¸›à¸¸à¹ˆà¸¡à¸¥à¸±à¸”à¸šà¸™à¸«à¸™à¹‰à¸²à¸ˆà¸­", VN1 = "Hiá»‡n Indicator", VN2 = "Hiá»ƒn thá»‹ cÃ¡c tÃ­nh nÄƒng Ä‘ang báº­t vÃ  phÃ­m táº¯t trÃªn mÃ n hÃ¬nh", Path = "IndicatorEnabled", Callback = function(state)
                        Windy:SetIndicatorEnabled(state);
                    end};
                    {type = "Dropdown", EN = "Indicator Position", EN2 = "Corner alignment for the active module list", TH1 = "à¸•à¸³à¹à¸«à¸™à¹ˆà¸‡ Indicator", TH2 = "à¹€à¸¥à¸·à¸­à¸à¸¡à¸¸à¸¡à¸«à¸™à¹‰à¸²à¸ˆà¸­à¸ªà¸³à¸«à¸£à¸±à¸šà¹à¸ªà¸”à¸‡à¸£à¸²à¸¢à¸à¸²à¸£à¸Ÿà¸±à¸‡à¸à¹Œà¸Šà¸±à¸™", VN1 = "Vá»‹ trÃ­ Indicator", VN2 = "Chá»n gÃ³c mÃ n hÃ¬nh hiá»ƒn thá»‹ danh sÃ¡ch tÃ­nh nÄƒng", Values = {"TopRight", "TopLeft", "BottomRight", "BottomLeft"}, Path = "IndicatorPosition", Callback = function(pos)
                        Windy:SetIndicatorPosition(pos);
                    end};
                }};
                {Title = "Watermark HUD", EN = "Watermark HUD", TH1 = "à¸¥à¸²à¸¢à¸™à¹‰à¸³ (Watermark)", VN1 = "HÃ¬nh má» (Watermark)", Open = true, dat = {
                    {type = "Toggle", EN = "Show Watermark", EN2 = "Show draggable developer HUD (FPS, Ping, User, Time)", TH1 = "à¹à¸ªà¸”à¸‡à¸¥à¸²à¸¢à¸™à¹‰à¸³", TH2 = "à¹à¸ªà¸”à¸‡à¹à¸–à¸šà¸‚à¹‰à¸­à¸¡à¸¹à¸¥à¸œà¸¹à¹‰à¸žà¸±à¸’à¸™à¸²à¹à¸šà¸šà¸¥à¸²à¸à¹„à¸”à¹‰ (FPS, Ping, à¸Šà¸·à¹ˆà¸­, à¹€à¸§à¸¥à¸²)", VN1 = "Hiá»‡n Watermark", VN2 = "Hiá»ƒn thá»‹ thanh thÃ´ng tin cÃ³ thá»ƒ kÃ©o (FPS, Ping, TÃªn, Thá»i gian)", Path = "WatermarkEnabled", Callback = function(state)
                        Windy:SetWatermarkEnabled(state);
                    end};
                    {type = "Dropdown", EN = "Watermark Position", EN2 = "Corner alignment for the watermark bar", TH1 = "à¸•à¸³à¹à¸«à¸™à¹ˆà¸‡à¸¥à¸²à¸¢à¸™à¹‰à¸³", TH2 = "à¹€à¸¥à¸·à¸­à¸à¸¡à¸¸à¸¡à¸ªà¸³à¸«à¸£à¸±à¸šà¹à¸ªà¸”à¸‡à¹à¸–à¸šà¸¥à¸²à¸¢à¸™à¹‰à¸³", VN1 = "Vá»‹ trÃ­ Watermark", VN2 = "Chá»n gÃ³c hiá»ƒn thá»‹ thanh Watermark", Values = {"TopLeft", "TopRight", "BottomLeft", "BottomRight"}, Path = "WatermarkPosition", Callback = function(pos)
                        Windy:SetWatermarkPosition(pos);
                    end};
                    {type = "Input", EN = "Watermark Title", EN2 = "Custom label displayed on the watermark HUD", TH1 = "à¸Šà¸·à¹ˆà¸­à¸šà¸™à¸¥à¸²à¸¢à¸™à¹‰à¸³", TH2 = "à¸‚à¹‰à¸­à¸„à¸§à¸²à¸¡à¸«à¸¥à¸±à¸à¸—à¸µà¹ˆà¹à¸ªà¸”à¸‡à¸šà¸™à¹à¸–à¸šà¸¥à¸²à¸¢à¸™à¹‰à¸³", VN1 = "TiÃªu Ä‘á» Watermark", VN2 = "NhÃ£n tÃ¹y chá»‰nh hiá»ƒn thá»‹ trÃªn thanh Watermark", Placeholder = "TTJY Studio", Path = "WatermarkTitle", Callback = function(text)
                        Windy:SetWatermarkTitle(text);
                    end};
                    {type = "Toggle", EN = "Record Mode (Hide Name)", EN2 = "Mask Roblox username on watermark and profile card", TH1 = "à¹‚à¸«à¸¡à¸”à¸­à¸±à¸”à¸§à¸´à¸”à¸µà¹‚à¸­ (à¸‹à¹ˆà¸­à¸™à¸Šà¸·à¹ˆà¸­)", TH2 = "à¸‹à¹ˆà¸­à¸™à¸Šà¸·à¹ˆà¸­à¸œà¸¹à¹‰à¹ƒà¸Šà¹‰ Roblox à¸šà¸™à¸¥à¸²à¸¢à¸™à¹‰à¸³à¹à¸¥à¸°à¸à¸²à¸£à¹Œà¸”à¹‚à¸›à¸£à¹„à¸Ÿà¸¥à¹Œ", VN1 = "Cháº¿ Ä‘á»™ quay video (áº¨n tÃªn)", VN2 = "áº¨n tÃªn ngÆ°á»i dÃ¹ng Roblox trÃªn Watermark vÃ  tháº» há»“ sÆ¡", Path = "WatermarkRecordMode", Callback = function(state)
                        Windy:SetWatermarkRecordMode(state);
                        if Window.User and Window.User.SetAnonymous then Window.User:SetAnonymous(state); end;
                    end};
                }};
            };
        };

        local LSecureConfig = function()
            Config.Core = Config.Core or {};
            if Config.Core.Language == nil then Config.Core.Language = (Config.Loader and Config.Loader.ThaiLanguage and "Thai") or "English (US)"; end;
            if Config.Core.UIKeybind == nil then Config.Core.UIKeybind = (Config.Loader and Config.Loader.UIKeybind) or "RightControl"; end;
            if Config.Core.StreamerMode == nil then Config.Core.StreamerMode = (Config.Loader and Config.Loader.StreamerMode == true) or false; end;
            if Config.Core.LogErrors == nil then Config.Core.LogErrors = not (Config.Loader and Config.Loader.LogErrors == false); end;
            if Config.Core.KickOnError == nil then Config.Core.KickOnError = not (Config.Loader and Config.Loader.KickOnError == false); end;

            Config.UI = Config.UI or {};
            if Config.UI.Theme == nil then Config.UI.Theme = "Dark"; end;
            if Config.UI.Transparent == nil then Config.UI.Transparent = false; end;
            if Config.UI.Acrylic == nil then Config.UI.Acrylic = false; end;
            if Config.UI.IndicatorEnabled == nil then Config.UI.IndicatorEnabled = true; end;
            if Config.UI.IndicatorPosition == nil then Config.UI.IndicatorPosition = "TopRight"; end;
            if Config.UI.WatermarkEnabled == nil then Config.UI.WatermarkEnabled = false; end;
            if Config.UI.WatermarkPosition == nil then Config.UI.WatermarkPosition = "TopLeft"; end;
            if Config.UI.WatermarkTitle == nil then Config.UI.WatermarkTitle = "TTJY Studio"; end;
            if Config.UI.WatermarkRecordMode == nil then Config.UI.WatermarkRecordMode = false; end;

            Client:InitConfig();
            if Config.Client.ThirdPerson == nil then Config.Client.ThirdPerson = false; end;
            if Config.Client.AutoRespawn == nil then Config.Client.AutoRespawn = false; end;
            if Config.Client.NoReload == nil then Config.Client.NoReload = false; end;
            if Config.Client.NoRender == nil then Config.Client.NoRender = false; end;
            if Config.Client.Spin == nil then Config.Client.Spin = false; end;
            if Config.Client.SpinSpeed == nil then Config.Client.SpinSpeed = 20; end;
            Config.Client.SpinSpeed = mclamp(Config.Client.SpinSpeed, 1, 100);

            Config.SilentAim = Config.SilentAim or {};
            if Config.SilentAim.Target == nil then Config.SilentAim.Target = "Head"; end;
            if Config.SilentAim.SelfShot == nil then Config.SilentAim.SelfShot = false; end;
            if Config.SilentAim.AutoFire == nil then Config.SilentAim.AutoFire = false; end;
            if Config.SilentAim.Enable == nil then Config.SilentAim.Enable = false; end;

            Config.Aimbot = Config.Aimbot or {};
            if Config.Aimbot.Target == nil then Config.Aimbot.Target = "Head"; end;
            if Config.Aimbot.CircleSize == nil then Config.Aimbot.CircleSize = 90; end;
            Config.Aimbot.CircleSize = mclamp(Config.Aimbot.CircleSize, 1, 360);
            if Config.Aimbot.ShowCircle == nil then Config.Aimbot.ShowCircle = false; end;
            if Config.Aimbot.Enable == nil then Config.Aimbot.Enable = false; end;

            Config.GameESP = Config.GameESP or {};
            if Config.GameESP.Players == nil then Config.GameESP.Players = false; end;

            Config.ESP = Config.ESP or {};
            if Config.ESP.Mode == nil then Config.ESP.Mode = (Config.Loader and Config.Loader.ESPMode) or "Box"; end;
            ESP:InitConfig(AutoData.ESPCustom);
            ESP.Method(Config.ESP.Mode);
        end;

        local LSecureUI = function()
            Windy = WindyLib(); GG.Windy = Windy;
            Windy:SetAttachRoot(Config);

            Window = Windy:CreateWindow({
                Title = "[FPS] OneTap";
                Author = "-# TTJYStudioERA@9294074907#1.0 #-";
                Folder = "TTJYStudio";
                Size = UDim2.new(0, 620, 0, 480);
                MinSize = Vector2.new(560, 350);
                MaxSize = Vector2.new(880, 620);
                SideBarWidth = 200;
                Topbar = {Height = 52, ButtonsType = "Mac"};
                User = {Enabled = false, Anonymous = false, Callback = emptyfunction};
                Theme = Config.UI.Theme;
                Transparent = Config.UI.Transparent;
                NewElements = true;
                HideSearchBar = false;
                ScrollBarEnabled = true;
                HidePanelBackground = false;
                AutoScale = true;
                Resizable = true;
                ToggleKey = Enum.KeyCode[Config.Core.UIKeybind] or Enum.KeyCode.RightControl;
                OpenButton = {
                    Title = "TTJY Studio";
                    Icon = "sparkles";
                    Enabled = true;
                    Draggable = true;
                    OnlyMobile = false;
                    CornerRadius = UDim.new(1, 0);
                    StrokeThickness = 2;
                    Color = ColorSequence.new(Color3.fromHex("#ff003c"), Color3.fromHex("#800000"));
                };
            }); if not Window then return; end;

            SetTargetConfig(CurrentConfig);

            local Tabs = {
                Welcome = Window:Tab({Title = "Welcome", Icon = "smile"});
                VClients = Window:Section({Title = "Players", Icon = "layers", Opened = false});
                VMain = Window:Section({Title = "OneTap", Icon = "layers", Opened = true});
                LastDiv = Window:Divider();
                VSettings = Window:Section({Title = "Settings", Icon = "layers", Opened = false});
            };

            local VClients = {
                Client = Tabs.VClients:Tab({Title = "Client", Icon = "user"});
            };

            local VMain = {
                SilentAim = Tabs.VMain:Tab({Title = "Silent Aim", Icon = "skull"});
                Aimbot = Tabs.VMain:Tab({Title = "Aimbot", Icon = "crosshair"});
                ESP = Tabs.VMain:Tab({Title = "ESP", Icon = "eye"});
            };

            local VSettings = {
                CoreBHVR = Tabs.VSettings:Tab({Title = "Core Settings", Icon = "settings", IconColor = Color3.fromHex("#ff003c")});
                ESPBHVR = Tabs.VSettings:Tab({Title = "ESP Settings", Icon = "settings", IconColor = Color3.fromHex("#001aff")});
                UIBHVR = Tabs.VSettings:Tab({Title = "UI Settings", Icon = "settings", IconColor = Color3.fromHex("#00ff00")});
            };

            Windy:CreateComponent(Tabs.Welcome, AutoData.Welcome);
            Windy:CreateComponent(VClients.Client, AutoData.Clients, "Client");
            Windy:CreateComponent(VMain.SilentAim, AutoData.SilentAim, "SilentAim");
            Windy:CreateComponent(VMain.Aimbot, AutoData.Aimbot, "Aimbot");
            Windy:CreateComponent(VMain.ESP, AutoData.GameESP, "GameESP");
            Windy:CreateGroupComponent(VSettings.CoreBHVR, {AutoData.Core[1]}, "Core");
            Windy:CreateGroupComponent(VSettings.CoreBHVR, {AutoData.Core[2]});
            Windy:CreateGroupComponent(VSettings.ESPBHVR, AutoData.ESP, "ESP");
            ESP:DynamicU(Windy, VSettings.ESPBHVR, AutoData.ESPCustom);
            Windy:CreateGroupComponent(VSettings.UIBHVR, {AutoData.UI[1]}, "UI");
            Windy:CreateGroupComponent(VSettings.UIBHVR, {AutoData.UI[2]}, "UI");
            Windy:CreateGroupComponent(VSettings.UIBHVR, {AutoData.UI[3]}, "UI");

            Windy:SetTheme(Config.UI.Theme);
            Window:SetLanguage(Config.Core.Language);
            Window:ToggleTransparency(Config.UI.Transparent);
            Windy:ToggleAcrylic(Config.UI.Acrylic);
            Windy:SetIndicatorEnabled(Config.UI.IndicatorEnabled);
            Windy:SetIndicatorPosition(Config.UI.IndicatorPosition);
            Windy:SetWatermarkEnabled(Config.UI.WatermarkEnabled);
            Windy:SetWatermarkPosition(Config.UI.WatermarkPosition);
            Windy:SetWatermarkTitle(Config.UI.WatermarkTitle);
            Windy:SetWatermarkRecordMode(Config.UI.WatermarkRecordMode);

            Window:SelectTab(1);
            if Window.OnDestroy then
                Window:OnDestroy(Client.Actions.Cleanup);
            end;
            if Windy.FinishLoad then
                Windy.FinishLoad();
            end;
        end;

        local LSecureLoad = function()
            if Window then
                local oldWin = Window;
                Window = nil; Windy = nil;
                Client:Cleanup();
                if not oldWin.Destroyed and oldWin.Destroy then
                    oldWin:Destroy();
                end;
            end;
            LSecureConfig(); LSecureUI();
            if SetStreamerMode then SetStreamerMode(Config.Core.StreamerMode); end;
            Client:Start(Windy);
            installHooks();

            clearRuntimeConns();
            tinsert(runtimeConns, UserInputService.InputBegan:Connect(function(input)
                if CoruTask.CoreDestroyed then return; end;
                if matchesAimKey(input) then
                    AimRunning = true;
                end;
            end));
            tinsert(runtimeConns, UserInputService.InputEnded:Connect(function(input)
                if matchesAimKey(input) then
                    AimRunning = false;
                    cancelAimbot();
                end;
            end));
            tinsert(runtimeConns, RunService.RenderStepped:Connect(function()
                if CoruTask.CoreDestroyed then return; end;
                if AimbotCircle then
                    AimbotCircle.Radius = (Config.Aimbot and Config.Aimbot.CircleSize) or 90;
                    AimbotCircle.Visible = (Config.Aimbot and Config.Aimbot.ShowCircle) == true;
                    AimbotCircle.Position = GetMouseLocation(UserInputService);
                end;
                if not (Config.Aimbot and Config.Aimbot.Enable and AimRunning) then return; end;
                updateAimbot();
                local cam = getCam();
                local targetName = (Config.Aimbot and Config.Aimbot.Target) or "Head";
                local targetPart = AimbotTarget and FindFirstChild(AimbotTarget, targetName);
                if cam and targetPart then
                    cam.CFrame = CF(cam.CFrame.Position, targetPart.Position);
                    if AimbotCircle then AimbotCircle.Color = RED; end;
                end;
            end));

            if Config.Client.NoRender then
                applyNoRender(true);
            end;
            if Config.Client.ThirdPerson then
                applyThirdPerson(true);
            end;
            if Config.Client.Spin then
                CoruTask.Handle("Spin");
            end;
            if Config.GameESP.Players then
                CoruTask.Handle("ESP");
            end;
            if Config.SilentAim.Enable or Config.Client.AutoRespawn then
                CoruTask.Handle("OneTap-Main");
            end;

            if GG.LoadingSignal then
                GG.LoadingSignal:Fire(100);
            end;
        end;

        GG.LSecureLoad = LSecureLoad;
        return LSecureLoad;
    end;
};

