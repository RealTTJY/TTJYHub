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
local masin = math.asin;
local matan2 = math.atan2;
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
local GetPlayers = Players.GetPlayers;
local GetChildren = game.GetChildren;
local WaitForChild = game.WaitForChild;
local GetAttribute = game.GetAttribute;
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
    Version = "TTJYStudioERA@5995470825#1.1";
    Function = function(...)
        local CoruLib = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "APIs/Coru.lua", "Coru.lua", "TTJYStudioERA@Coru#1.1");
        local ClientLib = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "APIs/Client.lua", "Client.lua", "TTJYStudioERA@Client#1.1");
        local ESPLib = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "APIs/ESP.lua", "ESP.lua", "TTJYStudioERA@ESP#1.1");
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

        local VEC232 = V3(2, 3, 2);
        local RED = fromRGB(255, 0, 0);
        local ORANGE = fromRGB(255, 140, 0);
        local WHITE = fromRGB(255, 255, 255);

        local NodeColors = {
            Bots = ORANGE;
            Players = RED;
        };

        local GTarget = nil;
        local AimbotTarget = nil;
        local AimRunning = false;
        local TimerC = 0;
        local IgnoreModel = nil;
        local EntitiesFolder = nil;
        local ActionHandlerRef = nil;
        local EntityClientRef = nil;
        local ClientCharactersRef = nil;
        local RaycastIgnoreList = {nil, nil, nil, nil};
        local runtimeConns = {};

        local AimbotCircle = nil;
        if HasDrawing then
            local ok, circle = pcall(Drawing.new, "Circle");
            if ok and circle then
                circle.Thickness = 2;
                circle.NumSides = 64;
                circle.Filled = false;
                circle.Color = WHITE;
                circle.Radius = 180;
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

        local getLocalChar = function()
            if EntityClientRef and EntityClientRef.GetLocalModel then
                local m = EntityClientRef:GetLocalModel();
                if m and m.Parent then return m; end;
            end;
            if ClientCharactersRef and ClientCharactersRef.GetCharacter then
                local m = ClientCharactersRef:GetCharacter(selff);
                if m and m.Parent then return m; end;
            end;
            if not (EntitiesFolder and EntitiesFolder.Parent) then
                EntitiesFolder = FindFirstChild(Workspace, "Entities");
            end;
            if EntitiesFolder then
                local m = FindFirstChild(EntitiesFolder, selff.Name);
                if m and m.Parent then return m; end;
            end;
            local c = Client.Char;
            return (c and c.Parent) and c or nil;
        end;

        local getLocalHum = function()
            local c = getLocalChar();
            return c and FindFirstChildOfClass(c, "Humanoid") or nil;
        end;

        local isSameTeam = function(targetModel)
            local char = getLocalChar();
            if not (targetModel and char) then return false; end;
            local team = GetAttribute(targetModel, "Team");
            if team == nil or team == -1 then return false; end;
            return team == GetAttribute(char, "Team");
        end;

        local isWall = function(fromPos, targetPart, ignore)
            params.FilterDescendantsInstances = ignore or {};
            local dir = targetPart.Position - fromPos;
            local result = Raycast(Workspace, fromPos, dir, params);
            if not result then return true; end;
            if result.Instance == targetPart then return true; end;
            local model = FindFirstAncestorOfClass(targetPart, "Model");
            if model and IsDescendantOf(result.Instance, model) then return true; end;
            return false;
        end;

        local isInSight = function(targetPart, wallCheck)
            local cam = getCam();
            if not cam then return false; end;
            local _, onScreen = cam:WorldToViewportPoint(targetPart.Position);
            if not onScreen then return false; end;
            if not wallCheck then return true; end;
            RaycastIgnoreList[1] = cam;
            RaycastIgnoreList[2] = targetPart.Parent;
            RaycastIgnoreList[3] = getLocalChar();
            RaycastIgnoreList[4] = IgnoreModel;
            return isWall(cam.CFrame.Position, targetPart, RaycastIgnoreList);
        end;

        local isPlayerModel = function(model)
            if not model then return false; end;
            if ClientCharactersRef and ClientCharactersRef.GetPlayerFromCharacter then
                if ClientCharactersRef:GetPlayerFromCharacter(model) then return true; end;
            end;
            return FindFirstChild(Players, model.Name) ~= nil;
        end;

        local collectCandidates = function(ignoreBots, ignorePlayers)
            local list = {};
            local seen = {};
            if not (EntitiesFolder and EntitiesFolder.Parent) then
                EntitiesFolder = FindFirstChild(Workspace, "Entities");
            end;
            if EntitiesFolder then
                local chs = GetChildren(EntitiesFolder);
                for i = 1, #chs do
                    local v = chs[i];
                    if v and v.Parent and v.ClassName == "Model" then
                        local isPlr = isPlayerModel(v);
                        if (isPlr and not ignorePlayers) or (not isPlr and not ignoreBots) then
                            seen[v] = true;
                            tinsert(list, v);
                        end;
                    end;
                end;
            end;
            if not ignoreBots then
                local mobsFolder = FindFirstChild(Workspace, "Mobs");
                if mobsFolder then
                    local chs = GetChildren(mobsFolder);
                    for i = 1, #chs do
                        local v = chs[i];
                        if v and not seen[v] then
                            seen[v] = true;
                            tinsert(list, v);
                        end;
                    end;
                end;
            end;
            if not ignorePlayers then
                local plrs = GetPlayers(Players);
                for i = 1, #plrs do
                    local plr = plrs[i];
                    if plr ~= selff then
                        local charModel = (ClientCharactersRef and ClientCharactersRef.GetCharacter and ClientCharactersRef:GetCharacter(plr))
                            or plr.Character
                            or FindFirstChild(Workspace, plr.Name);
                        if charModel and not seen[charModel] then
                            seen[charModel] = true;
                            tinsert(list, charModel);
                        end;
                    end;
                end;
            end;
            return list;
        end;

        local getNearestTarget = function()
            local cam = getCam();
            local char = getLocalChar();
            if not cam then return nil; end;
            local cfg = Config.SilentAim or {};
            local targetName = cfg.Target or "Head";
            local wallCheck = cfg.WallCheck == true;
            local candidates = collectCandidates(cfg.IgnoreBots, cfg.IgnorePlayers);
            local camPos = cam.CFrame.Position;
            local closest, closestDist = nil, mhuge;

            for i = 1, #candidates do
                local v = candidates[i];
                if v and v.Parent and v ~= char and IsA(v, "Model") and not isSameTeam(v) then
                    local hum = FindFirstChildOfClass(v, "Humanoid");
                    local targetPart = FindFirstChild(v, targetName);
                    if targetPart and hum and hum.Health > 0 and isInSight(targetPart, wallCheck) then
                        local d = (targetPart.Position - camPos).Magnitude;
                        if d < closestDist then
                            closestDist = d;
                            closest = targetPart;
                        end;
                    end;
                end;
            end;
            return closest;
        end;

        local cancelAimbot = function()
            AimbotTarget = nil;
            if AimbotCircle then AimbotCircle.Color = WHITE; end;
        end;

        local updateAimbot = function()
            local cam = getCam();
            local char = getLocalChar();
            if not (cam and char and char.Parent) then return; end;
            local cfg = Config.Aimbot or {};
            local requiredDist = cfg.CircleSize or 180;
            local targetName = cfg.Target or "Head";
            local wallCheck = cfg.WallCheck == true;
            local mousePos = GetMouseLocation(UserInputService);
            local mouseXY = V2(mousePos.X, mousePos.Y);

            if not AimbotTarget then
                local candidates = collectCandidates(cfg.IgnoreBots, cfg.IgnorePlayers);
                for i = 1, #candidates do
                    local v = candidates[i];
                    if v and v.Parent and v ~= char and IsA(v, "Model") and not isSameTeam(v) then
                        local hum = FindFirstChildOfClass(v, "Humanoid");
                        local targetPart = FindFirstChild(v, targetName);
                        if targetPart and hum and hum.Health > 0 then
                            local vec, onScreen = cam:WorldToViewportPoint(targetPart.Position);
                            local dist2D = (mouseXY - V2(vec.X, vec.Y)).Magnitude;
                            if onScreen and dist2D < requiredDist and isInSight(targetPart, wallCheck) then
                                requiredDist = dist2D;
                                AimbotTarget = v;
                            end;
                        end;
                    end;
                end;
            else
                local hum = FindFirstChildOfClass(AimbotTarget, "Humanoid");
                local targetPart = FindFirstChild(AimbotTarget, targetName);
                if not AimbotTarget.Parent or not targetPart or not hum or hum.Health <= 0 then
                    return cancelAimbot();
                end;
                local vec = cam:WorldToViewportPoint(targetPart.Position);
                if (mouseXY - V2(vec.X, vec.Y)).Magnitude > requiredDist then
                    return cancelAimbot();
                end;
            end;
        end;

        local DataLib = {
            HooksInstalled = false;
            ShotClient = nil;
            WeaponSim = nil;
            MouseData = nil;
            RecoilMod = nil;
        };

        function DataLib:UpdateCamState(target, force)
            if not force and not (Config.Client and Config.Client.ThirdPerson) then return; end;
            if not (ActionHandlerRef and ActionHandlerRef.ToggleCamUpdate) then return; end;
            pcall(function()
                ActionHandlerRef:ToggleCamUpdate(target);
                if force then return; end;
                if ActionHandlerRef.ToggleCharTransparency then
                    ActionHandlerRef:ToggleCharTransparency(target and 1 or 0);
                end;
                if ActionHandlerRef.HideModel then
                    ActionHandlerRef:HideModel(not target);
                end;
            end);
        end;

        function DataLib:ApplyThirdPerson(state)
            self:UpdateCamState(not state);
            local cam = getCam();
            local hum = getLocalHum();
            if cam then
                cam.CameraType = state and Enum.CameraType.Custom or Enum.CameraType.Scriptable;
                if hum and hum.Parent then
                    cam.CameraSubject = hum;
                end;
            end;
            if state then
                selff.CameraMode = Enum.CameraMode.Classic;
                selff.CameraMinZoomDistance = 8;
                selff.CameraMaxZoomDistance = 40;
            elseif ActionHandlerRef and ActionHandlerRef.ToggleCamUpdate then
                selff.CameraMinZoomDistance = 0.5;
                pcall(function()
                    ActionHandlerRef:ToggleCamUpdate(true);
                    if ActionHandlerRef.ToggleCharTransparency then
                        ActionHandlerRef:ToggleCharTransparency(1);
                    end;
                    if ActionHandlerRef.HideModel then
                        ActionHandlerRef:HideModel(true);
                    end;
                end);
            end;
        end;

        function DataLib:ApplyNoRender(state)
            RunService:Set3dRenderingEnabled(not state);
            local cam = getCam();
            if cam then
                cam.CameraSubject = state and VoidPart or getLocalHum();
            end;
        end;

        function DataLib:InstallHooks()
            if self.HooksInstalled then return; end;
            self.HooksInstalled = true;
            tspawn(function()
                IgnoreModel = WaitForChild(Workspace, "IgnoreThese", 15);
                EntitiesFolder = FindFirstChild(Workspace, "Entities") or WaitForChild(Workspace, "Entities", 15);
                local modulesFolder = FindFirstChild(ReplicatedStorage, "Modules");
                local ccMod = modulesFolder and FindFirstChild(modulesFolder, "ClientCharacters");
                if ccMod then
                    local okCC, cc = pcall(require, ccMod);
                    if okCC and cc then ClientCharactersRef = cc; end;
                end;
                local entityFolder = WaitForChild(ReplicatedStorage, "Entity", 15);
                local ecMod = entityFolder and FindFirstChild(entityFolder, "EntityClient");
                if ecMod then
                    local okEC, ec = pcall(require, ecMod);
                    if okEC and ec then EntityClientRef = ec; end;
                end;
                local scMod = entityFolder and FindFirstChild(entityFolder, "ShotClient");
                local wsMod = entityFolder and FindFirstChild(entityFolder, "WeaponSim");

                if scMod and hookfn then
                    local ok, sc = pcall(require, scMod);
                    if ok and sc and type(sc.AimDirection) == "function" then
                        self.ShotClient = sc;
                        local oldAimDir;
                        oldAimDir = hookfn(sc.AimDirection, function(selfArg, origin, ...)
                            if Config.SilentAim and Config.SilentAim.Enable then
                                GTarget = getNearestTarget();
                                if GTarget and GTarget.Parent and typeof(origin) == "Vector3" then
                                    local delta = GTarget.Position - origin;
                                    if delta.Magnitude > 0 then
                                        return delta.Unit;
                                    end;
                                end;
                            end;
                            return oldAimDir(selfArg, origin, ...);
                        end);
                    end;
                end;

                if wsMod and hookfn then
                    local ok, ws = pcall(require, wsMod);
                    if ok and ws and type(ws.ConsumeSpread) == "function" then
                        self.WeaponSim = ws;
                        local oldSpread;
                        oldSpread = hookfn(ws.ConsumeSpread, function(...)
                            if Config.SilentAim and Config.SilentAim.NoSpread then
                                return 0;
                            end;
                            return oldSpread(...);
                        end);
                    end;
                end;

                local psg = WaitForChild(selff, "PlayerGui", 15);
                local gameUI = psg and FindFirstChild(psg, "GameUI");
                local gameUIMod = gameUI and FindFirstChild(gameUI, "GameUIMod");
                local mdMod = gameUIMod and FindFirstChild(gameUIMod, "MouseData");
                if mdMod and hookfn then
                    local ok, md = pcall(require, mdMod);
                    if ok and md and type(md.GetMousePos) == "function" then
                        self.MouseData = md;
                        local oldMousePos;
                        oldMousePos = hookfn(md.GetMousePos, function(...)
                            if Config.SilentAim and Config.SilentAim.Enable then
                                GTarget = getNearestTarget();
                                if GTarget and GTarget.Parent then
                                    return GTarget.Position;
                                end;
                            end;
                            return oldMousePos(...);
                        end);
                    end;
                end;

                local fpGui = psg and FindFirstChild(psg, "FirstPersonGUI");
                local ahMod = fpGui and FindFirstChild(fpGui, "ActionHandler");
                if ahMod then
                    local ok, ah = pcall(require, ahMod);
                    if ok and ah then ActionHandlerRef = ah; end;
                    local vm = FindFirstChild(ahMod, "ViewModel");
                    local recMod = vm and FindFirstChild(vm, "Recoil");
                    if recMod and hookfn then
                        local okR, rec = pcall(require, recMod);
                        if okR and rec and type(rec.WeaponRecoil) == "function" then
                            self.RecoilMod = rec;
                            local oldRecoil;
                            oldRecoil = hookfn(rec.WeaponRecoil, function(...)
                                if Config.SilentAim and Config.SilentAim.NoRecoil then
                                    return;
                                end;
                                return oldRecoil(...);
                            end);
                        end;
                    end;
                end;
            end);
        end;

        function DataLib:Init()
            self:InstallHooks();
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

        CoruTask.New("Instant-Reload", function()
            while true do
                if CoruTask.CoreDestroyed or not (Config.Client and Config.Client.InstantReload) then
                    CoruTask.Close("Instant-Reload");
                end;
                if not (IgnoreModel and IgnoreModel.Parent) then
                    IgnoreModel = FindFirstChild(Workspace, "IgnoreThese");
                end;
                local arms = IgnoreModel and FindFirstChild(IgnoreModel, "MyArms");
                local ctrl = arms and FindFirstChild(arms, "AnimationController");
                local anim = ctrl and FindFirstChildOfClass(ctrl, "Animator");
                if anim and anim.Parent then
                    local tracks = anim:GetPlayingAnimationTracks();
                    for i = 1, #tracks do
                        local tr = tracks[i];
                        if tr then pcall(tr.AdjustSpeed, tr, 9e9); end;
                    end;
                end;
                twait(0.1);
            end;
        end);

        CoruTask.New("SilentAim-AutoFire", function()
            while true do
                if CoruTask.CoreDestroyed or not (Config.SilentAim and Config.SilentAim.Enable and Config.SilentAim.AutoFire) then
                    CoruTask.Close("SilentAim-AutoFire");
                end;
                local target = getNearestTarget();
                GTarget = target;
                if target and target.Parent and mouse1click and (osclock() - TimerC) >= 0.15 then
                    TimerC = osclock();
                    mouse1click();
                end;
                twait(0.05);
            end;
        end);

        CoruTask.New("ESP-Main", function()
            while true do
                local espCfg = Config.GameESP or {};
                if CoruTask.CoreDestroyed or not (espCfg.Bots or espCfg.Players) then
                    ESP.Visible("Bots", false);
                    ESP.Visible("Players", false);
                    CoruTask.Close("ESP-Main");
                end;
                local char = getLocalChar();
                if char and char.Parent then
                    if not (EntitiesFolder and EntitiesFolder.Parent) then
                        EntitiesFolder = FindFirstChild(Workspace, "Entities");
                    end;
                    if espCfg.Bots then
                        if EntitiesFolder then
                            local chs = GetChildren(EntitiesFolder);
                            for i = 1, #chs do
                                local v = chs[i];
                                if v.Parent and v.ClassName == "Model" and v ~= char and not isPlayerModel(v) and not isSameTeam(v) and FindFirstChild(v, "HumanoidRootPart") then
                                    ESP.ESP("Bots", v, {Color = ORANGE, Size = VEC232, Text = v.Name});
                                end;
                            end;
                        end;
                        local mobsFolder = FindFirstChild(Workspace, "Mobs");
                        if mobsFolder then
                            local chs = GetChildren(mobsFolder);
                            for i = 1, #chs do
                                local v = chs[i];
                                if v.Parent and v.ClassName == "Model" and not isSameTeam(v) and FindFirstChild(v, "HumanoidRootPart") then
                                    ESP.ESP("Bots", v, {Color = ORANGE, Size = VEC232, Text = v.Name});
                                end;
                            end;
                        end;
                        ESP.Visible("Bots", true);
                    else
                        ESP.Visible("Bots", false);
                    end;

                    if espCfg.Players then
                        if EntitiesFolder then
                            local chs = GetChildren(EntitiesFolder);
                            for i = 1, #chs do
                                local v = chs[i];
                                if v.Parent and v.ClassName == "Model" and v ~= char and isPlayerModel(v) and not isSameTeam(v) and FindFirstChild(v, "HumanoidRootPart") then
                                    ESP.ESP("Players", v, {Color = RED, Size = VEC232, Text = v.Name});
                                end;
                            end;
                        end;
                        ESP.Visible("Players", true);
                    else
                        ESP.Visible("Players", false);
                    end;
                end;
                twait(0.15);
            end;
        end);

        Client:AddOnCharacter(function()
            if Config.Client and Config.Client.NoRender then
                DataLib:ApplyNoRender(true);
            end;
            if Config.Client and Config.Client.ThirdPerson then
                DataLib:ApplyThirdPerson(true);
            end;
        end);

        Client:AddOnCleanup(function()
            pcall(RunService.UnbindFromRenderStep, RunService, "TTJY_Aimbot");
            clearRuntimeConns();
            GTarget = nil;
            AimbotTarget = nil;
            AimRunning = false;
            DataLib:ApplyNoRender(false);
            if AimbotCircle then
                pcall(function() AimbotCircle.Visible = false; AimbotCircle:Remove(); end);
                AimbotCircle = nil;
            end;
            ESP.Cleanup();
        end);

        local baseClient = Client.AutoData;
        local ClientTabData = {
            {type = "Toggle", EN = "Third Person", EN2 = "Switch camera between first person and third person.", TH1 = "Ã Â¸Â¡Ã Â¸Â¸Ã Â¸Â¡Ã Â¸Â¡Ã Â¸Â­Ã Â¸â€¡Ã Â¸Å¡Ã Â¸Â¸Ã Â¸â€žÃ Â¸â€žÃ Â¸Â¥Ã Â¸â€”Ã Â¸ÂµÃ Â¹Ë†Ã Â¸ÂªÃ Â¸Â²Ã Â¸Â¡", TH2 = "Ã Â¹â‚¬Ã Â¸â€ºÃ Â¸Â¥Ã Â¸ÂµÃ Â¹Ë†Ã Â¸Â¢Ã Â¸â„¢Ã Â¸Â¡Ã Â¸Â¸Ã Â¸Â¡Ã Â¸ÂÃ Â¸Â¥Ã Â¹â€°Ã Â¸Â­Ã Â¸â€¡Ã Â¹â‚¬Ã Â¸â€ºÃ Â¹â€¡Ã Â¸â„¢Ã Â¸Å¡Ã Â¸Â¸Ã Â¸â€žÃ Â¸â€žÃ Â¸Â¥Ã Â¸â€”Ã Â¸ÂµÃ Â¹Ë†Ã Â¸ÂªÃ Â¸Â²Ã Â¸Â¡", VN1 = "GÃƒÂ³c nhÃƒÂ¬n thÃ¡Â»Â© 3", VN2 = "ChuyÃ¡Â»Æ’n gÃƒÂ³c nhÃƒÂ¬n giÃ¡Â»Â¯a thÃ¡Â»Â© nhÃ¡ÂºÂ¥t vÃƒÂ  thÃ¡Â»Â© ba.", Bindable = "+", Path = "ThirdPerson", Indicator = "Third Person", Callback = function(state)
                DataLib:ApplyThirdPerson(state);
            end};
            {type = "Toggle", EN = "No Render", EN2 = "Disable 3D rendering to boost FPS while AFK.", TH1 = "Ã Â¸â€ºÃ Â¸Â´Ã Â¸â€Ã Â¸ÂÃ Â¸Â²Ã Â¸Â£ Render", TH2 = "Ã Â¹â‚¬Ã Â¸â€ºÃ Â¸Â¥Ã Â¸ÂµÃ Â¹Ë†Ã Â¸Â¢Ã Â¸â„¢Ã Â¸ÂÃ Â¸Â¥Ã Â¹â€°Ã Â¸Â­Ã Â¸â€¡Ã Â¹ÂÃ Â¸Â¥Ã Â¸Â°Ã Â¸â€ºÃ Â¸Â´Ã Â¸â€Ã Â¸ÂÃ Â¸Â²Ã Â¸Â£ render 3D", VN1 = "TÃ¡ÂºÂ¯t kÃ¡ÂºÂ¿t xuÃ¡ÂºÂ¥t 3D", VN2 = "TÃ¡ÂºÂ¯t hiÃ¡Â»Æ’n thÃ¡Â»â€¹ 3D Ã„â€˜Ã¡Â»Æ’ tÃ„Æ’ng FPS khi treo mÃƒÂ¡y.", Bindable = "+", Path = "NoRender", Indicator = "No Render", Callback = function(state)
                DataLib:ApplyNoRender(state);
            end};
            {type = "Toggle", EN = "Instant Reload", EN2 = "Accelerate weapon reload animations.", TH1 = "Ã Â¸Â£Ã Â¸ÂµÃ Â¹â€šÃ Â¸Â«Ã Â¸Â¥Ã Â¸â€Ã Â¸â€ºÃ Â¸Â·Ã Â¸â„¢Ã Â¸â€”Ã Â¸Â±Ã Â¸â„¢Ã Â¸â€”Ã Â¸Âµ", TH2 = "Ã Â¹â‚¬Ã Â¸Â£Ã Â¹Ë†Ã Â¸â€¡Ã Â¸â€žÃ Â¸Â§Ã Â¸Â²Ã Â¸Â¡Ã Â¹â‚¬Ã Â¸Â£Ã Â¹â€¡Ã Â¸Â§Ã Â¹ÂÃ Â¸Â­Ã Â¸â„¢Ã Â¸Â´Ã Â¹â‚¬Ã Â¸Â¡Ã Â¸Å Ã Â¸Â±Ã Â¸â„¢Ã Â¸Â£Ã Â¸ÂµÃ Â¹â€šÃ Â¸Â«Ã Â¸Â¥Ã Â¸â€Ã Â¸â€ºÃ Â¸Â·Ã Â¸â„¢", VN1 = "NÃ¡ÂºÂ¡p Ã„â€˜Ã¡ÂºÂ¡n tÃ¡Â»Â©c thÃƒÂ¬", VN2 = "TÃ„Æ’ng tÃ¡Â»â€˜c hoÃ¡ÂºÂ¡t Ã¡ÂºÂ£nh nÃ¡ÂºÂ¡p Ã„â€˜Ã¡ÂºÂ¡n vÃ…Â© khÃƒÂ­.", Bindable = "+", Path = "InstantReload", Indicator = "Instant Reload", Callback = function(state)
                if state then CoruTask.Handle("Instant-Reload"); end;
            end};
            {type = "Space"};
            {type = "Toggle", EN = baseClient[1].EN, EN2 = baseClient[1].EN2, TH1 = baseClient[1].TH1, TH2 = baseClient[1].TH2, VN1 = "BÃ¡ÂºÂ£n Ã„â€˜Ã¡Â»â€œ sÃƒÂ¡ng", VN2 = "LÃƒÂ m bÃ¡ÂºÂ£n Ã„â€˜Ã¡Â»â€œ sÃƒÂ¡ng hÃ†Â¡n Ã„â€˜Ã¡Â»Æ’ dÃ¡Â»â€¦ quan sÃƒÂ¡t.", Bindable = "+", Path = baseClient[1].Path, Indicator = "Full Bright", Callback = baseClient[1].Callback};
        };

        local AutoData = {
            Welcome = GG.WelcomeExport();
            Clients = ClientTabData;
            SilentAim = {
                {type = "Dropdown", EN = "Target", EN2 = "Select where Silent Aim should aim at.", TH1 = "Ã Â¹â‚¬Ã Â¸â€ºÃ Â¹â€°Ã Â¸Â²Ã Â¸Â«Ã Â¸Â¡Ã Â¸Â²Ã Â¸Â¢", TH2 = "Ã Â¹â‚¬Ã Â¸Â¥Ã Â¸Â·Ã Â¸Â­Ã Â¸ÂÃ Â¸Ë†Ã Â¸Â¸Ã Â¸â€Ã Â¸â€”Ã Â¸ÂµÃ Â¹Ë†Ã Â¸ÂªÃ Â¸â€žÃ Â¸Â£Ã Â¸Â´Ã Â¸â€ºÃ Â¸â€žÃ Â¸Â§Ã Â¸Â£Ã Â¹â‚¬Ã Â¸Â¥Ã Â¹â€¡Ã Â¸â€¡", VN1 = "MÃ¡Â»Â¥c tiÃƒÂªu", VN2 = "ChÃ¡Â»Ân bÃ¡Â»â„¢ phÃ¡ÂºÂ­n mÃ¡Â»Â¥c tiÃƒÂªu cho Silent Aim.", Values = {"Head", "HumanoidRootPart"}, Path = "Target"};
                {type = "Toggle", EN = "Wall Check", EN2 = "Check line of sight before locking onto targets.", TH1 = "Ã Â¹â‚¬Ã Â¸Å Ã Â¹â€¡Ã Â¸â€žÃ Â¸ÂÃ Â¸Â³Ã Â¹ÂÃ Â¸Å¾Ã Â¸â€¡", TH2 = "Ã Â¸â€¢Ã Â¸Â£Ã Â¸Â§Ã Â¸Ë†Ã Â¸ÂªÃ Â¸Â­Ã Â¸Å¡Ã Â¸ÂªÃ Â¸Â´Ã Â¹Ë†Ã Â¸â€¡Ã Â¸ÂÃ Â¸ÂµÃ Â¸â€Ã Â¸â€šÃ Â¸Â§Ã Â¸Â²Ã Â¸â€¡Ã Â¸ÂÃ Â¹Ë†Ã Â¸Â­Ã Â¸â„¢Ã Â¹â‚¬Ã Â¸Â¥Ã Â¹â€¡Ã Â¸â€¡", VN1 = "KiÃ¡Â»Æ’m tra tÃ†Â°Ã¡Â»Âng", VN2 = "KiÃ¡Â»Æ’m tra vÃ¡ÂºÂ­t cÃ¡ÂºÂ£n trÃ†Â°Ã¡Â»â€ºc khi nhÃ¡ÂºÂ¯m mÃ¡Â»Â¥c tiÃƒÂªu.", Path = "WallCheck", Indicator = "SA Wall Check"};
                {type = "Toggle", EN = "Ignore Bots", EN2 = "Ignore bot entities.", TH1 = "Ã Â¹â€žÃ Â¸Â¡Ã Â¹Ë†Ã Â¸ÂªÃ Â¸â„¢Ã Â¹Æ’Ã Â¸Ë†Ã Â¸Å¡Ã Â¸Â­Ã Â¸â€”", TH2 = "Ã Â¹â€žÃ Â¸Â¡Ã Â¹Ë†Ã Â¹â‚¬Ã Â¸Â¥Ã Â¹â€¡Ã Â¸â€¡Ã Â¸Å¡Ã Â¸Â­Ã Â¸â€”", VN1 = "BÃ¡Â»Â qua Bot", VN2 = "KhÃƒÂ´ng nhÃ¡ÂºÂ¯m vÃƒÂ o Bot.", Path = "IgnoreBots"};
                {type = "Toggle", EN = "Ignore Players", EN2 = "Ignore player characters.", TH1 = "Ã Â¹â€žÃ Â¸Â¡Ã Â¹Ë†Ã Â¸ÂªÃ Â¸â„¢Ã Â¹Æ’Ã Â¸Ë†Ã Â¸Å“Ã Â¸Â¹Ã Â¹â€°Ã Â¹â‚¬Ã Â¸Â¥Ã Â¹Ë†Ã Â¸â„¢", TH2 = "Ã Â¹â€žÃ Â¸Â¡Ã Â¹Ë†Ã Â¹â‚¬Ã Â¸Â¥Ã Â¹â€¡Ã Â¸â€¡Ã Â¸Å“Ã Â¸Â¹Ã Â¹â€°Ã Â¹â‚¬Ã Â¸Â¥Ã Â¹Ë†Ã Â¸â„¢", VN1 = "BÃ¡Â»Â qua NgÃ†Â°Ã¡Â»Âi chÃ†Â¡i", VN2 = "KhÃƒÂ´ng nhÃ¡ÂºÂ¯m vÃƒÂ o ngÃ†Â°Ã¡Â»Âi chÃ†Â¡i.", Path = "IgnorePlayers"};
                {type = "Space"};
                {type = "Toggle", EN = "No Spread", EN2 = "Remove bullet spread when firing.", TH1 = "Ã Â¹â€žÃ Â¸Â¡Ã Â¹Ë†Ã Â¸Â¡Ã Â¸ÂµÃ Â¹ÂÃ Â¸Â£Ã Â¸â€¡Ã Â¸ÂÃ Â¸Â£Ã Â¸Â°Ã Â¸Ë†Ã Â¸Â²Ã Â¸Â¢Ã Â¸ÂÃ Â¸Â£Ã Â¸Â°Ã Â¸ÂªÃ Â¸Â¸Ã Â¸â„¢", TH2 = "Ã Â¸Â¥Ã Â¸â€Ã Â¸ÂÃ Â¸Â²Ã Â¸Â£Ã Â¸ÂÃ Â¸Â£Ã Â¸Â°Ã Â¸Ë†Ã Â¸Â²Ã Â¸Â¢Ã Â¸â€šÃ Â¸Â­Ã Â¸â€¡Ã Â¸ÂÃ Â¸Â£Ã Â¸Â°Ã Â¸ÂªÃ Â¸Â¸Ã Â¸â„¢Ã Â¹â‚¬Ã Â¸â€ºÃ Â¹â€¡Ã Â¸â„¢Ã Â¸Â¨Ã Â¸Â¹Ã Â¸â„¢Ã Â¸Â¢Ã Â¹Å’", VN1 = "KhÃƒÂ´ng tÃ¡ÂºÂ£n Ã„â€˜Ã¡ÂºÂ¡n", VN2 = "LoÃ¡ÂºÂ¡i bÃ¡Â»Â Ã„â€˜Ã¡Â»â„¢ tÃ¡ÂºÂ£n Ã„â€˜Ã¡ÂºÂ¡n khi bÃ¡ÂºÂ¯n.", Bindable = "+", Path = "NoSpread", Indicator = "No Spread"};
                {type = "Toggle", EN = "No Recoil", EN2 = "Remove camera and weapon recoil.", TH1 = "Ã Â¹â€žÃ Â¸Â¡Ã Â¹Ë†Ã Â¸Â¡Ã Â¸ÂµÃ Â¹ÂÃ Â¸Â£Ã Â¸â€¡Ã Â¸â€Ã Â¸ÂµÃ Â¸â€Ã Â¸â€ºÃ Â¸Â·Ã Â¸â„¢", TH2 = "Ã Â¸â€ºÃ Â¸Â´Ã Â¸â€Ã Â¹ÂÃ Â¸Â£Ã Â¸â€¡Ã Â¸â€Ã Â¸ÂµÃ Â¸â€Ã Â¸â€šÃ Â¸Â­Ã Â¸â€¡Ã Â¸ÂÃ Â¸Â¥Ã Â¹â€°Ã Â¸Â­Ã Â¸â€¡Ã Â¹ÂÃ Â¸Â¥Ã Â¸Â°Ã Â¸â€ºÃ Â¸Â·Ã Â¸â„¢", VN1 = "KhÃƒÂ´ng giÃ¡ÂºÂ­t", VN2 = "LoÃ¡ÂºÂ¡i bÃ¡Â»Â Ã„â€˜Ã¡Â»â„¢ giÃ¡ÂºÂ­t cÃ¡Â»Â§a camera vÃƒÂ  vÃ…Â© khÃƒÂ­.", Bindable = "+", Path = "NoRecoil", Indicator = "No Recoil"};
                {type = "Toggle", EN = "Auto Fire", EN2 = "Automatically fire when a target is visible.", TH1 = "Ã Â¸Â¢Ã Â¸Â´Ã Â¸â€¡Ã Â¸Â­Ã Â¸Â±Ã Â¸â€¢Ã Â¹â€šÃ Â¸â„¢Ã Â¸Â¡Ã Â¸Â±Ã Â¸â€¢Ã Â¸Â´", TH2 = "Ã Â¸Â¢Ã Â¸Â´Ã Â¸â€¡Ã Â¸Â­Ã Â¸Â±Ã Â¸â€¢Ã Â¹â€šÃ Â¸â„¢Ã Â¸Â¡Ã Â¸Â±Ã Â¸â€¢Ã Â¸Â´Ã Â¹â‚¬Ã Â¸Â¡Ã Â¸Â·Ã Â¹Ë†Ã Â¸Â­Ã Â¹â‚¬Ã Â¸Â«Ã Â¹â€¡Ã Â¸â„¢Ã Â¹â‚¬Ã Â¸â€ºÃ Â¹â€°Ã Â¸Â²Ã Â¸Â«Ã Â¸Â¡Ã Â¸Â²Ã Â¸Â¢", VN1 = "TÃ¡Â»Â± Ã„â€˜Ã¡Â»â„¢ng bÃ¡ÂºÂ¯n", VN2 = "TÃ¡Â»Â± Ã„â€˜Ã¡Â»â„¢ng bÃ¡ÂºÂ¯n khi cÃƒÂ³ mÃ¡Â»Â¥c tiÃƒÂªu.", Bindable = "+", Path = "AutoFire", Indicator = "Auto Fire", Callback = function(state)
                    if state and Config.SilentAim.Enable then CoruTask.Handle("SilentAim-AutoFire"); end;
                end};
                {type = "Toggle", EN = "Enable", EN2 = "Enable Silent Aim.", TH1 = "Ã Â¹â‚¬Ã Â¸â€ºÃ Â¸Â´Ã Â¸â€Ã Â¹Æ’Ã Â¸Å Ã Â¹â€°Ã Â¸â€¡Ã Â¸Â²Ã Â¸â„¢", TH2 = "Ã Â¹â‚¬Ã Â¸â€ºÃ Â¸Â´Ã Â¸â€Ã Â¹Æ’Ã Â¸Å Ã Â¹â€°Ã Â¸â€¡Ã Â¸Â²Ã Â¸â„¢ Silent Aim", VN1 = "BÃ¡ÂºÂ­t Silent Aim", VN2 = "KÃƒÂ­ch hoÃ¡ÂºÂ¡t Silent Aim.", Bindable = "+", Path = "Enable", Indicator = "Silent Aim", Callback = function(state)
                    if state and Config.SilentAim.AutoFire then
                        CoruTask.Handle("SilentAim-AutoFire");
                    elseif not state then
                        GTarget = nil;
                    end;
                end};
            };
            Aimbot = {
                {type = "Dropdown", EN = "Target", EN2 = "Select where Aimbot should aim at.", TH1 = "Ã Â¹â‚¬Ã Â¸â€ºÃ Â¹â€°Ã Â¸Â²Ã Â¸Â«Ã Â¸Â¡Ã Â¸Â²Ã Â¸Â¢", TH2 = "Ã Â¹â‚¬Ã Â¸Â¥Ã Â¸Â·Ã Â¸Â­Ã Â¸ÂÃ Â¸Ë†Ã Â¸Â¸Ã Â¸â€Ã Â¸â€”Ã Â¸ÂµÃ Â¹Ë†Ã Â¸ÂªÃ Â¸â€žÃ Â¸Â£Ã Â¸Â´Ã Â¸â€ºÃ Â¸â€žÃ Â¸Â§Ã Â¸Â£Ã Â¹â‚¬Ã Â¸Â¥Ã Â¹â€¡Ã Â¸â€¡", VN1 = "MÃ¡Â»Â¥c tiÃƒÂªu", VN2 = "ChÃ¡Â»Ân bÃ¡Â»â„¢ phÃ¡ÂºÂ­n mÃ¡Â»Â¥c tiÃƒÂªu cho Aimbot.", Values = {"Head", "HumanoidRootPart"}, Path = "Target"};
                {type = "Toggle", EN = "Wall Check", EN2 = "Check line of sight before locking.", TH1 = "Ã Â¹â‚¬Ã Â¸Å Ã Â¹â€¡Ã Â¸â€žÃ Â¸ÂÃ Â¸Â³Ã Â¹ÂÃ Â¸Å¾Ã Â¸â€¡", TH2 = "Ã Â¸â€¢Ã Â¸Â£Ã Â¸Â§Ã Â¸Ë†Ã Â¸ÂªÃ Â¸Â­Ã Â¸Å¡Ã Â¸ÂªÃ Â¸Â´Ã Â¹Ë†Ã Â¸â€¡Ã Â¸ÂÃ Â¸ÂµÃ Â¸â€Ã Â¸â€šÃ Â¸Â§Ã Â¸Â²Ã Â¸â€¡Ã Â¸ÂÃ Â¹Ë†Ã Â¸Â­Ã Â¸â„¢Ã Â¸Â¥Ã Â¹â€¡Ã Â¸Â­Ã Â¸ÂÃ Â¹â‚¬Ã Â¸â€ºÃ Â¹â€°Ã Â¸Â²", VN1 = "KiÃ¡Â»Æ’m tra tÃ†Â°Ã¡Â»Âng", VN2 = "KiÃ¡Â»Æ’m tra vÃ¡ÂºÂ­t cÃ¡ÂºÂ£n trÃ†Â°Ã¡Â»â€ºc khi khÃƒÂ³a mÃ¡Â»Â¥c tiÃƒÂªu.", Path = "WallCheck"};
                {type = "Toggle", EN = "Ignore Bots", EN2 = "Ignore bot entities.", TH1 = "Ã Â¹â€žÃ Â¸Â¡Ã Â¹Ë†Ã Â¸ÂªÃ Â¸â„¢Ã Â¹Æ’Ã Â¸Ë†Ã Â¸Å¡Ã Â¸Â­Ã Â¸â€”", TH2 = "Ã Â¹â€žÃ Â¸Â¡Ã Â¹Ë†Ã Â¹â‚¬Ã Â¸Â¥Ã Â¹â€¡Ã Â¸â€¡Ã Â¸Å¡Ã Â¸Â­Ã Â¸â€”", VN1 = "BÃ¡Â»Â qua Bot", VN2 = "KhÃƒÂ´ng nhÃ¡ÂºÂ¯m vÃƒÂ o Bot.", Path = "IgnoreBots"};
                {type = "Toggle", EN = "Ignore Players", EN2 = "Ignore player characters.", TH1 = "Ã Â¹â€žÃ Â¸Â¡Ã Â¹Ë†Ã Â¸ÂªÃ Â¸â„¢Ã Â¹Æ’Ã Â¸Ë†Ã Â¸Å“Ã Â¸Â¹Ã Â¹â€°Ã Â¹â‚¬Ã Â¸Â¥Ã Â¹Ë†Ã Â¸â„¢", TH2 = "Ã Â¹â€žÃ Â¸Â¡Ã Â¹Ë†Ã Â¹â‚¬Ã Â¸Â¥Ã Â¹â€¡Ã Â¸â€¡Ã Â¸Å“Ã Â¸Â¹Ã Â¹â€°Ã Â¹â‚¬Ã Â¸Â¥Ã Â¹Ë†Ã Â¸â„¢", VN1 = "BÃ¡Â»Â qua NgÃ†Â°Ã¡Â»Âi chÃ†Â¡i", VN2 = "KhÃƒÂ´ng nhÃ¡ÂºÂ¯m vÃƒÂ o ngÃ†Â°Ã¡Â»Âi chÃ†Â¡i.", Path = "IgnorePlayers"};
                {type = "Space"};
                {type = "Slider", EN = "Circle Size", EN2 = "Adjust Aimbot FOV circle radius.", TH1 = "Ã Â¸â€šÃ Â¸â„¢Ã Â¸Â²Ã Â¸â€Ã Â¸Â§Ã Â¸â€¡Ã Â¸ÂÃ Â¸Â¥Ã Â¸Â¡", TH2 = "Ã Â¸â€ºÃ Â¸Â£Ã Â¸Â±Ã Â¸Å¡Ã Â¸â€šÃ Â¸â„¢Ã Â¸Â²Ã Â¸â€Ã Â¸Â£Ã Â¸Â±Ã Â¸Â¨Ã Â¸Â¡Ã Â¸ÂµÃ Â¸Â§Ã Â¸â€¡Ã Â¸ÂÃ Â¸Â¥Ã Â¸Â¡ Aimbot", VN1 = "KÃƒÂ­ch thÃ†Â°Ã¡Â»â€ºc vÃƒÂ²ng trÃƒÂ²n", VN2 = "Ã„ÂiÃ¡Â»Âu chÃ¡Â»â€°nh bÃƒÂ¡n kÃƒÂ­nh vÃƒÂ²ng FOV Aimbot.", Value = {Min = 1, Max = 360}, Step = 0.1, Path = "CircleSize"};
                {type = "Toggle", EN = "Show Circle", EN2 = "Display the Aimbot FOV circle.", TH1 = "Ã Â¹ÂÃ Â¸ÂªÃ Â¸â€Ã Â¸â€¡Ã Â¸Â§Ã Â¸â€¡Ã Â¸ÂÃ Â¸Â¥Ã Â¸Â¡", TH2 = "Ã Â¹ÂÃ Â¸ÂªÃ Â¸â€Ã Â¸â€¡Ã Â¸Â§Ã Â¸â€¡Ã Â¸ÂÃ Â¸Â¥Ã Â¸Â¡ Aimbot Ã Â¸Å¡Ã Â¸â„¢Ã Â¸Â«Ã Â¸â„¢Ã Â¹â€°Ã Â¸Â²Ã Â¸Ë†Ã Â¸Â­", VN1 = "HiÃ¡Â»â€¡n vÃƒÂ²ng trÃƒÂ²n", VN2 = "HiÃ¡Â»Æ’n thÃ¡Â»â€¹ vÃƒÂ²ng trÃƒÂ²n FOV Aimbot.", Path = "ShowCircle", Indicator = "FOV Circle"};
                {type = "Space"};
                {type = "Toggle", EN = "Enable", EN2 = "Hold your bound key to lock onto targets.", TH1 = "Ã Â¹â‚¬Ã Â¸â€ºÃ Â¸Â´Ã Â¸â€Ã Â¹Æ’Ã Â¸Å Ã Â¹â€°Ã Â¸â€¡Ã Â¸Â²Ã Â¸â„¢", TH2 = "Ã Â¸ÂÃ Â¸â€Ã Â¸â€žÃ Â¹â€°Ã Â¸Â²Ã Â¸â€¡Ã Â¸â€ºÃ Â¸Â¸Ã Â¹Ë†Ã Â¸Â¡Ã Â¸â€”Ã Â¸ÂµÃ Â¹Ë†Ã Â¸â€¢Ã Â¸Â±Ã Â¹â€°Ã Â¸â€¡Ã Â¹â€žÃ Â¸Â§Ã Â¹â€°Ã Â¹â‚¬Ã Â¸Å¾Ã Â¸Â·Ã Â¹Ë†Ã Â¸Â­Ã Â¸Â¥Ã Â¹â€¡Ã Â¸Â­Ã Â¸ÂÃ Â¹â‚¬Ã Â¸â€ºÃ Â¹â€°Ã Â¸Â²Ã Â¸Â«Ã Â¸Â¡Ã Â¸Â²Ã Â¸Â¢", VN1 = "BÃ¡ÂºÂ­t Aimbot", VN2 = "GiÃ¡Â»Â¯ phÃƒÂ­m Ã„â€˜ÃƒÂ£ gÃƒÂ¡n Ã„â€˜Ã¡Â»Æ’ khÃƒÂ³a mÃ¡Â»Â¥c tiÃƒÂªu.", Bindable = "++", BindToGlobal = "AimKey", Path = "Enable", Indicator = "Aimbot", Callback = function(state)
                    if not state then cancelAimbot(); end;
                end};
            };
            GameESP = {
                {type = "Toggle", EN = "Bots", EN2 = "Highlight enemy bots across the map.", TH1 = "ESP Ã Â¸Å¡Ã Â¸Â­Ã Â¸â€”", TH2 = "Ã Â¹â‚¬Ã Â¸â€ºÃ Â¸Â´Ã Â¸â€Ã Â¹Æ’Ã Â¸Å Ã Â¹â€°Ã Â¸â€¡Ã Â¸Â²Ã Â¸â„¢ ESP Ã Â¸Å¡Ã Â¸Â­Ã Â¸â€”", VN1 = "ESP Bot", VN2 = "Ã„ÂÃƒÂ¡nh dÃ¡ÂºÂ¥u bot Ã„â€˜Ã¡Â»â€¹ch trÃƒÂªn bÃ¡ÂºÂ£n Ã„â€˜Ã¡Â»â€œ.", Bindable = "+", Path = "Bots", Indicator = "Bots ESP", Callback = function(state)
                    if state then CoruTask.Handle("ESP-Main"); else ESP.Visible("Bots", false); end;
                end};
                {type = "Toggle", EN = "Players", EN2 = "Highlight enemy players across the map.", TH1 = "ESP Ã Â¸Å“Ã Â¸Â¹Ã Â¹â€°Ã Â¹â‚¬Ã Â¸Â¥Ã Â¹Ë†Ã Â¸â„¢", TH2 = "Ã Â¹â‚¬Ã Â¸â€ºÃ Â¸Â´Ã Â¸â€Ã Â¹Æ’Ã Â¸Å Ã Â¹â€°Ã Â¸â€¡Ã Â¸Â²Ã Â¸â„¢ ESP Ã Â¸Å“Ã Â¸Â¹Ã Â¹â€°Ã Â¹â‚¬Ã Â¸Â¥Ã Â¹Ë†Ã Â¸â„¢", VN1 = "ESP NgÃ†Â°Ã¡Â»Âi chÃ†Â¡i", VN2 = "Ã„ÂÃƒÂ¡nh dÃ¡ÂºÂ¥u ngÃ†Â°Ã¡Â»Âi chÃ†Â¡i Ã„â€˜Ã¡Â»â€¹ch trÃƒÂªn bÃ¡ÂºÂ£n Ã„â€˜Ã¡Â»â€œ.", Bindable = "+", Path = "Players", Indicator = "Players ESP", Callback = function(state)
                    if state then CoruTask.Handle("ESP-Main"); else ESP.Visible("Players", false); end;
                end};
            };
            Core = {
                {Title = "General", EN = "General", TH1 = "Ã Â¸â€¢Ã Â¸Â±Ã Â¹â€°Ã Â¸â€¡Ã Â¸â€žÃ Â¹Ë†Ã Â¸Â²Ã Â¸â€”Ã Â¸Â±Ã Â¹Ë†Ã Â¸Â§Ã Â¹â€žÃ Â¸â€º", VN1 = "CÃƒÂ i Ã„â€˜Ã¡ÂºÂ·t chung", Open = true, dat = {
                    {type = "Dropdown", EN = "Language", EN2 = "Switch UI display language", TH1 = "Ã Â¸Â Ã Â¸Â²Ã Â¸Â©Ã Â¸Â²", TH2 = "Ã Â¹â‚¬Ã Â¸â€ºÃ Â¸Â¥Ã Â¸ÂµÃ Â¹Ë†Ã Â¸Â¢Ã Â¸â„¢Ã Â¸Â Ã Â¸Â²Ã Â¸Â©Ã Â¸Â²Ã Â¸â€”Ã Â¸ÂµÃ Â¹Ë†Ã Â¹ÂÃ Â¸ÂªÃ Â¸â€Ã Â¸â€¡Ã Â¸Å¡Ã Â¸â„¢ UI", VN1 = "NgÃƒÂ´n ngÃ¡Â»Â¯", VN2 = "ChuyÃ¡Â»Æ’n Ã„â€˜Ã¡Â»â€¢i ngÃƒÂ´n ngÃ¡Â»Â¯ hiÃ¡Â»Æ’n thÃ¡Â»â€¹ giao diÃ¡Â»â€¡n", Values = {"English (US)", "Thai", "Vietnamese"}, Path = "Language", Callback = function(lang)
                        if Window and Window.SetLanguage then
                            Window:SetLanguage(lang);
                        elseif Windy and Windy.SetLanguage then
                            Windy:SetLanguage(lang);
                        end;
                    end};
                    {type = "Keybind", EN = "UI Toggle Key", EN2 = "Key to hide/show the menu.", TH1 = "Ã Â¸â€ºÃ Â¸Â¸Ã Â¹Ë†Ã Â¸Â¡Ã Â¹â‚¬Ã Â¸â€ºÃ Â¸Â´Ã Â¸â€/Ã Â¸â€ºÃ Â¸Â´Ã Â¸â€Ã Â¹â‚¬Ã Â¸Â¡Ã Â¸â„¢Ã Â¸Â¹", TH2 = "Ã Â¸â€ºÃ Â¸Â¸Ã Â¹Ë†Ã Â¸Â¡Ã Â¸ÂªÃ Â¸Â³Ã Â¸Â«Ã Â¸Â£Ã Â¸Â±Ã Â¸Å¡Ã Â¸â€¹Ã Â¹Ë†Ã Â¸Â­Ã Â¸â„¢Ã Â¸Â«Ã Â¸Â£Ã Â¸Â·Ã Â¸Â­Ã Â¹ÂÃ Â¸ÂªÃ Â¸â€Ã Â¸â€¡Ã Â¹â‚¬Ã Â¸Â¡Ã Â¸â„¢Ã Â¸Â¹", VN1 = "PhÃƒÂ­m bÃ¡ÂºÂ­t/tÃ¡ÂºÂ¯t menu", VN2 = "PhÃƒÂ­m Ã„â€˜Ã¡Â»Æ’ Ã¡ÂºÂ©n hoÃ¡ÂºÂ·c hiÃ¡Â»â€¡n menu.", Path = "UIKeybind", Callback = function(key)
                        if Window and Window.SetToggleKey then
                            Window:SetToggleKey(Enum.KeyCode[key] or Enum.KeyCode.RightControl);
                        end;
                    end};
                    {type = "Toggle", EN = "Streamer Mode", EN2 = "Hiding your name from CoreGuis", TH1 = "Ã Â¸ÂªÃ Â¸â€¢Ã Â¸Â£Ã Â¸ÂµÃ Â¸Â¡Ã Â¹â‚¬Ã Â¸Â¡Ã Â¸Â­Ã Â¸Â£Ã Â¹Å’Ã Â¹â€šÃ Â¸Â«Ã Â¸Â¡Ã Â¸â€", TH2 = "Ã Â¸â€¹Ã Â¹Ë†Ã Â¸Â­Ã Â¸â„¢Ã Â¸Å Ã Â¸Â·Ã Â¹Ë†Ã Â¸Â­Ã Â¸Ë†Ã Â¸Â²Ã Â¸Â CoreGuis", VN1 = "ChÃ¡ÂºÂ¿ Ã„â€˜Ã¡Â»â„¢ Streamer", VN2 = "Ã¡ÂºÂ¨n tÃƒÂªn cÃ¡Â»Â§a bÃ¡ÂºÂ¡n khÃ¡Â»Âi CoreGuis", Path = "StreamerMode", Indicator = "Streamer Mode", Callback = function(state)
                        if SetStreamerMode then SetStreamerMode(state); end;
                    end};
                    {type = "Toggle", EN = "Log Errors", EN2 = "Write script warnings and errors to error.log", TH1 = "Ã Â¸Å¡Ã Â¸Â±Ã Â¸â„¢Ã Â¸â€”Ã Â¸Â¶Ã Â¸ÂÃ Â¸â€šÃ Â¹â€°Ã Â¸Â­Ã Â¸Å“Ã Â¸Â´Ã Â¸â€Ã Â¸Å¾Ã Â¸Â¥Ã Â¸Â²Ã Â¸â€", TH2 = "Ã Â¸Å¡Ã Â¸Â±Ã Â¸â„¢Ã Â¸â€”Ã Â¸Â¶Ã Â¸ÂÃ Â¸â€ºÃ Â¸Â£Ã Â¸Â°Ã Â¸Â§Ã Â¸Â±Ã Â¸â€¢Ã Â¸Â´Ã Â¸â€šÃ Â¹â€°Ã Â¸Â­Ã Â¸Å“Ã Â¸Â´Ã Â¸â€Ã Â¸Å¾Ã Â¸Â¥Ã Â¸Â²Ã Â¸â€Ã Â¸Â¥Ã Â¸â€¡Ã Â¹â€žÃ Â¸Å¸Ã Â¸Â¥Ã Â¹Å’ error.log", VN1 = "Ghi nhÃ¡ÂºÂ­t kÃƒÂ½ lÃ¡Â»â€”i", VN2 = "Ghi cÃ¡ÂºÂ£nh bÃƒÂ¡o vÃƒÂ  lÃ¡Â»â€”i script vÃƒÂ o error.log", Path = "LogErrors"};
                    {type = "Toggle", EN = "Kick On Fatal Error", EN2 = "Kick player instead of warning when fatal loader errors occur", TH1 = "Ã Â¹â‚¬Ã Â¸â€¢Ã Â¸Â°Ã Â¹â‚¬Ã Â¸Â¡Ã Â¸Â·Ã Â¹Ë†Ã Â¸Â­Ã Â¹â‚¬Ã Â¸ÂÃ Â¸Â´Ã Â¸â€Ã Â¸â€šÃ Â¹â€°Ã Â¸Â­Ã Â¸Å“Ã Â¸Â´Ã Â¸â€Ã Â¸Å¾Ã Â¸Â¥Ã Â¸Â²Ã Â¸â€Ã Â¸Â£Ã Â¹â€°Ã Â¸Â²Ã Â¸Â¢Ã Â¹ÂÃ Â¸Â£Ã Â¸â€¡", TH2 = "Ã Â¹â‚¬Ã Â¸â€¢Ã Â¸Â°Ã Â¸Å“Ã Â¸Â¹Ã Â¹â€°Ã Â¹â‚¬Ã Â¸Â¥Ã Â¹Ë†Ã Â¸â„¢Ã Â¹ÂÃ Â¸â€”Ã Â¸â„¢Ã Â¸ÂÃ Â¸Â²Ã Â¸Â£Ã Â¹ÂÃ Â¸Ë†Ã Â¹â€°Ã Â¸â€¡Ã Â¹â‚¬Ã Â¸â€¢Ã Â¸Â·Ã Â¸Â­Ã Â¸â„¢Ã Â¹â‚¬Ã Â¸Â¡Ã Â¸Â·Ã Â¹Ë†Ã Â¸Â­Ã Â¸Å¾Ã Â¸Å¡Ã Â¸â€šÃ Â¹â€°Ã Â¸Â­Ã Â¸Å“Ã Â¸Â´Ã Â¸â€Ã Â¸Å¾Ã Â¸Â¥Ã Â¸Â²Ã Â¸â€Ã Â¸Â£Ã Â¹â€°Ã Â¸Â²Ã Â¸Â¢Ã Â¹ÂÃ Â¸Â£Ã Â¸â€¡", VN1 = "Kick khi gÃ¡ÂºÂ·p lÃ¡Â»â€”i nghiÃƒÂªm trÃ¡Â»Âng", VN2 = "Kick ngÃ†Â°Ã¡Â»Âi chÃ†Â¡i thay vÃƒÂ¬ cÃ¡ÂºÂ£nh bÃƒÂ¡o khi xÃ¡ÂºÂ£y ra lÃ¡Â»â€”i nghiÃƒÂªm trÃ¡Â»Âng", Path = "KickOnError"};
                }};
                {Title = "Configs", EN = "Configs", TH1 = "Ã Â¸Ë†Ã Â¸Â±Ã Â¸â€Ã Â¸ÂÃ Â¸Â²Ã Â¸Â£Ã Â¸â€žÃ Â¸Â­Ã Â¸â„¢Ã Â¸Å¸Ã Â¸Â´Ã Â¸Â", VN1 = "QuÃ¡ÂºÂ£n lÃƒÂ½ cÃ¡ÂºÂ¥u hÃƒÂ¬nh", Open = true, dat = {
                    {type = "Dropdown", EN = "Saved Configs", EN2 = "Select a config from " .. FOLBASE .. "Configs", TH1 = "Ã Â¸â€žÃ Â¸Â­Ã Â¸â„¢Ã Â¸Å¸Ã Â¸Â´Ã Â¸ÂÃ Â¸â€”Ã Â¸ÂµÃ Â¹Ë†Ã Â¸Å¡Ã Â¸Â±Ã Â¸â„¢Ã Â¸â€”Ã Â¸Â¶Ã Â¸ÂÃ Â¹â€žÃ Â¸Â§Ã Â¹â€°", TH2 = "Ã Â¹â‚¬Ã Â¸Â¥Ã Â¸Â·Ã Â¸Â­Ã Â¸ÂÃ Â¸â€žÃ Â¸Â­Ã Â¸â„¢Ã Â¸Å¸Ã Â¸Â´Ã Â¸ÂÃ Â¸Ë†Ã Â¸Â²Ã Â¸Â " .. FOLBASE .. "Configs", VN1 = "CÃ¡ÂºÂ¥u hÃƒÂ¬nh Ã„â€˜ÃƒÂ£ lÃ†Â°u", VN2 = "ChÃ¡Â»Ân cÃ¡ÂºÂ¥u hÃƒÂ¬nh tÃ¡Â»Â« " .. FOLBASE .. "Configs", Global = "ConfigList", SearchBarEnabled = true, AllowNone = true, Values = GetFiles("Configs"), Flag = nil, Callback = function(v)
                        if not v or v == "" then return; end;
                        SetTargetConfig(v);
                        if Windy.ScriptCache.ConfigNameInput then Windy.ScriptCache.ConfigNameInput:Set(CurrentConfig); end;
                    end, RECall = {EN = "Refresh Configs", TH1 = "Ã Â¸Â£Ã Â¸ÂµÃ Â¹â‚¬Ã Â¸Å¸Ã Â¸Â£Ã Â¸Å Ã Â¸Â£Ã Â¸Â²Ã Â¸Â¢Ã Â¸ÂÃ Â¸Â²Ã Â¸Â£Ã Â¸â€žÃ Â¸Â­Ã Â¸â„¢Ã Â¸Å¸Ã Â¸Â´Ã Â¸Â", VN1 = "LÃƒÂ m mÃ¡Â»â€ºi cÃ¡ÂºÂ¥u hÃƒÂ¬nh", Icon = "refresh-cw", Flag = nil, RECall = function()
                        return RefreshConfigs(false);
                    end}};
                    {type = "Space"};
                    {type = "Input", EN = "Config Name", EN2 = "Config name under " .. FOLBASE .. "Configs", TH1 = "Ã Â¸Å Ã Â¸Â·Ã Â¹Ë†Ã Â¸Â­Ã Â¹â€žÃ Â¸Å¸Ã Â¸Â¥Ã Â¹Å’Ã Â¸â€žÃ Â¸Â­Ã Â¸â„¢Ã Â¸Å¸Ã Â¸Â´Ã Â¸Â", TH2 = "Ã Â¸Å Ã Â¸Â·Ã Â¹Ë†Ã Â¸Â­Ã Â¹â€žÃ Â¸Å¸Ã Â¸Â¥Ã Â¹Å’Ã Â¸â€žÃ Â¸Â­Ã Â¸â„¢Ã Â¸Å¸Ã Â¸Â´Ã Â¸ÂÃ Â¸Â Ã Â¸Â²Ã Â¸Â¢Ã Â¹Æ’Ã Â¸â€¢Ã Â¹â€° " .. FOLBASE .. "Configs", VN1 = "TÃƒÂªn cÃ¡ÂºÂ¥u hÃƒÂ¬nh", VN2 = "TÃƒÂªn tÃ¡Â»â€¡p cÃ¡ÂºÂ¥u hÃƒÂ¬nh trong " .. FOLBASE .. "Configs", Global = "ConfigNameInput", Placeholder = "DefaultUniversal", Value = "DefaultUniversal", Flag = nil, Callback = function(v)
                        SetTargetConfig(v);
                    end};
                    {type = "Toggle", EN = "Save & Load Bindable Keys", EN2 = "Include toggle keybinds when saving or loading config", TH1 = "Ã Â¸Å¡Ã Â¸Â±Ã Â¸â„¢Ã Â¸â€”Ã Â¸Â¶Ã Â¸ÂÃ Â¹ÂÃ Â¸Â¥Ã Â¸Â°Ã Â¹â€šÃ Â¸Â«Ã Â¸Â¥Ã Â¸â€Ã Â¸â€ºÃ Â¸Â¸Ã Â¹Ë†Ã Â¸Â¡Ã Â¸Â¥Ã Â¸Â±Ã Â¸â€", TH2 = "Ã Â¸Â£Ã Â¸Â§Ã Â¸Â¡Ã Â¸â€ºÃ Â¸Â¸Ã Â¹Ë†Ã Â¸Â¡Ã Â¸Â¥Ã Â¸Â±Ã Â¸â€Ã Â¹â‚¬Ã Â¸Â¡Ã Â¸Â·Ã Â¹Ë†Ã Â¸Â­Ã Â¸Å¡Ã Â¸Â±Ã Â¸â„¢Ã Â¸â€”Ã Â¸Â¶Ã Â¸ÂÃ Â¸Â«Ã Â¸Â£Ã Â¸Â·Ã Â¸Â­Ã Â¹â€šÃ Â¸Â«Ã Â¸Â¥Ã Â¸â€Ã Â¸â€žÃ Â¸Â­Ã Â¸â„¢Ã Â¸Å¸Ã Â¸Â´Ã Â¸Â", VN1 = "LÃ†Â°u & TÃ¡ÂºÂ£i phÃƒÂ­m tÃ¡ÂºÂ¯t", VN2 = "Bao gÃ¡Â»â€œm phÃƒÂ­m tÃ¡ÂºÂ¯t khi lÃ†Â°u hoÃ¡ÂºÂ·c tÃ¡ÂºÂ£i cÃ¡ÂºÂ¥u hÃƒÂ¬nh", Value = true, IsSaveBindableToggle = true, Flag = nil};
                    {type = "Button", EN = "Save Config", TH1 = "Ã Â¸Å¡Ã Â¸Â±Ã Â¸â„¢Ã Â¸â€”Ã Â¸Â¶Ã Â¸ÂÃ Â¸â€žÃ Â¸Â­Ã Â¸â„¢Ã Â¸Å¸Ã Â¸Â´Ã Â¸Â", VN1 = "LÃ†Â°u cÃ¡ÂºÂ¥u hÃƒÂ¬nh", Icon = "save", Justify = "Center", Color = "Green", IsConfigSave = true, Flag = nil, Callback = function()
                        RefreshConfigs(false);
                    end};
                    {type = "Button", EN = "Load Config", TH1 = "Ã Â¹â€šÃ Â¸Â«Ã Â¸Â¥Ã Â¸â€Ã Â¸â€žÃ Â¸Â­Ã Â¸â„¢Ã Â¸Å¸Ã Â¸Â´Ã Â¸Â", VN1 = "TÃ¡ÂºÂ£i cÃ¡ÂºÂ¥u hÃƒÂ¬nh", Icon = "upload", Justify = "Center", Color = "Blue", IsConfigLoad = true, Flag = nil};
                    {type = "Button", EN = "Delete Config", TH1 = "Ã Â¸Â¥Ã Â¸Å¡Ã Â¸â€žÃ Â¸Â­Ã Â¸â„¢Ã Â¸Å¸Ã Â¸Â´Ã Â¸Â", VN1 = "XÃƒÂ³a cÃ¡ÂºÂ¥u hÃƒÂ¬nh", Icon = "trash-2", Justify = "Center", Color = "Red", IsConfigDelete = true, Flag = nil, Callback = function()
                        RefreshConfigs(true);
                    end};
                }};
            };
            ESP = {
                {Title = "Global ESP", EN = "Global ESP", TH1 = "Ã Â¸â€¢Ã Â¸Â±Ã Â¹â€°Ã Â¸â€¡Ã Â¸â€žÃ Â¹Ë†Ã Â¸Â² ESP Ã Â¸â€”Ã Â¸Â±Ã Â¹Ë†Ã Â¸Â§Ã Â¹â€žÃ Â¸â€º", VN1 = "CÃƒÂ i Ã„â€˜Ã¡ÂºÂ·t ESP chung", Open = true, dat = {
                    {type = "Dropdown", EN = "ESP Mode", EN2 = "Change global ESP rendering mode.", TH1 = "Ã Â¹â€šÃ Â¸Â«Ã Â¸Â¡Ã Â¸â€ ESP", TH2 = "Ã Â¹â‚¬Ã Â¸â€ºÃ Â¸Â¥Ã Â¸ÂµÃ Â¹Ë†Ã Â¸Â¢Ã Â¸â„¢Ã Â¸Â£Ã Â¸Â¹Ã Â¸â€ºÃ Â¹ÂÃ Â¸Å¡Ã Â¸Å¡Ã Â¸ÂÃ Â¸Â²Ã Â¸Â£Ã Â¹ÂÃ Â¸ÂªÃ Â¸â€Ã Â¸â€¡Ã Â¸Å“Ã Â¸Â¥ ESP", VN1 = "ChÃ¡ÂºÂ¿ Ã„â€˜Ã¡Â»â„¢ ESP", VN2 = "Thay Ã„â€˜Ã¡Â»â€¢i chÃ¡ÂºÂ¿ Ã„â€˜Ã¡Â»â„¢ hiÃ¡Â»Æ’n thÃ¡Â»â€¹ ESP chung.", Values = {"Box", "Highlight", "2D"}, Path = "Mode", Callback = function(mode)
                        if Config.Loader then Config.Loader.ESPMode = mode; end;
                        ESP.Method(mode);
                    end};
                }};
            };
            ESPCustom = {
                {Title = "Bots",    EN = "Bots",    TH1 = "Ã Â¸Å¡Ã Â¸Â­Ã Â¸â€”",     VN1 = "Bot",        Class = "Bots",    Pointer = "ESP", TextPath = "Bots/ShowText",    SizePath = "Bots/TextSize",    ScalePath = "Bots/TextScale",    ColorPath = "Bots/TextColor",    DefaultColor = NodeColors.Bots,    Open = true};
                {Title = "Players", EN = "Players", TH1 = "Ã Â¸Å“Ã Â¸Â¹Ã Â¹â€°Ã Â¹â‚¬Ã Â¸Â¥Ã Â¹Ë†Ã Â¸â„¢", VN1 = "NgÃ†Â°Ã¡Â»Âi chÃ†Â¡i", Class = "Players", Pointer = "ESP", TextPath = "Players/ShowText", SizePath = "Players/TextSize", ScalePath = "Players/TextScale", ColorPath = "Players/TextColor", DefaultColor = NodeColors.Players, Open = false};
            };
            UI = {
                {Title = "Appearance", EN = "Appearance", TH1 = "Ã Â¸Â£Ã Â¸Â¹Ã Â¸â€ºÃ Â¸Â¥Ã Â¸Â±Ã Â¸ÂÃ Â¸Â©Ã Â¸â€œÃ Â¹Å’ UI", VN1 = "Giao diÃ¡Â»â€¡n UI", Open = true, dat = {
                    {type = "Dropdown", EN = "Theme", EN2 = "Switch UI color theme", TH1 = "Ã Â¸ËœÃ Â¸ÂµÃ Â¸Â¡", TH2 = "Ã Â¹â‚¬Ã Â¸â€ºÃ Â¸Â¥Ã Â¸ÂµÃ Â¹Ë†Ã Â¸Â¢Ã Â¸â„¢Ã Â¸ËœÃ Â¸ÂµÃ Â¸Â¡Ã Â¸ÂªÃ Â¸ÂµÃ Â¸â€šÃ Â¸Â­Ã Â¸â€¡ UI", VN1 = "ChÃ¡Â»Â§ Ã„â€˜Ã¡Â»Â", VN2 = "Ã„ÂÃ¡Â»â€¢i bÃ¡ÂºÂ£ng mÃƒÂ u giao diÃ¡Â»â€¡n UI", SearchBarEnabled = true, Values = {"Dark", "Light", "Rose", "Plant", "Red", "Indigo", "Sky", "Violet", "Amber", "Emerald", "Midnight", "Crimson", "Monokai Pro", "Cotton Candy", "Rainbow"}, Path = "Theme", Callback = function(themeName)
                        Windy:SetTheme(themeName);
                    end};
                    {type = "Toggle", EN = "Window Transparency", EN2 = "Toggle frosted background transparency", TH1 = "Ã Â¸â€žÃ Â¸Â§Ã Â¸Â²Ã Â¸Â¡Ã Â¹â€šÃ Â¸â€ºÃ Â¸Â£Ã Â¹Ë†Ã Â¸â€¡Ã Â¹Æ’Ã Â¸ÂªÃ Â¸â€šÃ Â¸Â­Ã Â¸â€¡Ã Â¸Â«Ã Â¸â„¢Ã Â¹â€°Ã Â¸Â²Ã Â¸â€¢Ã Â¹Ë†Ã Â¸Â²Ã Â¸â€¡", TH2 = "Ã Â¹â‚¬Ã Â¸â€ºÃ Â¸Â´Ã Â¸â€/Ã Â¸â€ºÃ Â¸Â´Ã Â¸â€Ã Â¸Å¾Ã Â¸Â·Ã Â¹â€°Ã Â¸â„¢Ã Â¸Â«Ã Â¸Â¥Ã Â¸Â±Ã Â¸â€¡Ã Â¸Â«Ã Â¸â„¢Ã Â¹â€°Ã Â¸Â²Ã Â¸â€¢Ã Â¹Ë†Ã Â¸Â²Ã Â¸â€¡Ã Â¹ÂÃ Â¸Å¡Ã Â¸Å¡Ã Â¹â€šÃ Â¸â€ºÃ Â¸Â£Ã Â¹Ë†Ã Â¸â€¡Ã Â¹ÂÃ Â¸ÂªÃ Â¸â€¡", VN1 = "Ã„ÂÃ¡Â»â„¢ trong suÃ¡Â»â€˜t cÃ¡Â»Â­a sÃ¡Â»â€¢", VN2 = "BÃ¡ÂºÂ­t/tÃ¡ÂºÂ¯t nÃ¡Â»Ân cÃ¡Â»Â­a sÃ¡Â»â€¢ trong suÃ¡Â»â€˜t", Global = "UITransparency", Path = "Transparent", Callback = function(state)
                        Window:ToggleTransparency(state);
                    end};
                    {type = "Toggle", EN = "Acrylic Blur", EN2 = "Toggle glass DepthOfField blur behind window", TH1 = "Ã Â¹â‚¬Ã Â¸Å¡Ã Â¸Â¥Ã Â¸Â­Ã Â¸Å¾Ã Â¸Â·Ã Â¹â€°Ã Â¸â„¢Ã Â¸Â«Ã Â¸Â¥Ã Â¸Â±Ã Â¸â€¡Ã Â¹ÂÃ Â¸Å¡Ã Â¸Å¡ Acrylic", TH2 = "Ã Â¹â‚¬Ã Â¸â€ºÃ Â¸Â´Ã Â¸â€/Ã Â¸â€ºÃ Â¸Â´Ã Â¸â€Ã Â¹â‚¬Ã Â¸Â­Ã Â¸Å¸Ã Â¹â‚¬Ã Â¸Å¸Ã Â¸ÂÃ Â¸â€¢Ã Â¹Å’Ã Â¹â‚¬Ã Â¸Å¡Ã Â¸Â¥Ã Â¸Â­Ã Â¸â€Ã Â¹â€°Ã Â¸Â²Ã Â¸â„¢Ã Â¸Â«Ã Â¸Â¥Ã Â¸Â±Ã Â¸â€¡Ã Â¸Â«Ã Â¸â„¢Ã Â¹â€°Ã Â¸Â²Ã Â¸â€¢Ã Â¹Ë†Ã Â¸Â²Ã Â¸â€¡", VN1 = "LÃƒÂ m mÃ¡Â»Â Acrylic", VN2 = "BÃ¡ÂºÂ­t/tÃ¡ÂºÂ¯t hiÃ¡Â»â€¡u Ã¡Â»Â©ng lÃƒÂ m mÃ¡Â»Â kÃƒÂ­nh phÃƒÂ­a sau cÃ¡Â»Â­a sÃ¡Â»â€¢", Path = "Acrylic", Callback = function(state)
                        Windy:ToggleAcrylic(state);
                        if state and not Window.Transparent and Windy.ScriptCache.UITransparency then Windy.ScriptCache.UITransparency:Set(true); end;
                    end};
                }};
                {Title = "Indicator HUD", EN = "Indicator HUD", TH1 = "Ã Â¹ÂÃ Â¸Å“Ã Â¸â€¡Ã Â¸ÂªÃ Â¸â€“Ã Â¸Â²Ã Â¸â„¢Ã Â¸Â° Indicator", VN1 = "BÃ¡ÂºÂ£ng trÃ¡ÂºÂ¡ng thÃƒÂ¡i Indicator", Open = true, dat = {
                    {type = "Toggle", EN = "Show Indicator", EN2 = "Display active toggles & keybind pills on screen", TH1 = "Ã Â¹ÂÃ Â¸ÂªÃ Â¸â€Ã Â¸â€¡Ã Â¹ÂÃ Â¸Å“Ã Â¸â€¡ Indicator", TH2 = "Ã Â¹ÂÃ Â¸ÂªÃ Â¸â€Ã Â¸â€¡Ã Â¸Â£Ã Â¸Â²Ã Â¸Â¢Ã Â¸ÂÃ Â¸Â²Ã Â¸Â£Ã Â¸Å¸Ã Â¸Â±Ã Â¸â€¡Ã Â¸ÂÃ Â¹Å’Ã Â¸Å Ã Â¸Â±Ã Â¸â„¢Ã Â¸â€”Ã Â¸ÂµÃ Â¹Ë†Ã Â¹â‚¬Ã Â¸â€ºÃ Â¸Â´Ã Â¸â€Ã Â¹Æ’Ã Â¸Å Ã Â¹â€°Ã Â¸â€¡Ã Â¸Â²Ã Â¸â„¢Ã Â¹ÂÃ Â¸Â¥Ã Â¸Â°Ã Â¸â€ºÃ Â¸Â¸Ã Â¹Ë†Ã Â¸Â¡Ã Â¸Â¥Ã Â¸Â±Ã Â¸â€Ã Â¸Å¡Ã Â¸â„¢Ã Â¸Â«Ã Â¸â„¢Ã Â¹â€°Ã Â¸Â²Ã Â¸Ë†Ã Â¸Â­", VN1 = "HiÃ¡Â»â€¡n Indicator", VN2 = "HiÃ¡Â»Æ’n thÃ¡Â»â€¹ cÃƒÂ¡c tÃƒÂ­nh nÃ„Æ’ng Ã„â€˜ang bÃ¡ÂºÂ­t vÃƒÂ  phÃƒÂ­m tÃ¡ÂºÂ¯t trÃƒÂªn mÃƒÂ n hÃƒÂ¬nh", Path = "IndicatorEnabled", Callback = function(state)
                        Windy:SetIndicatorEnabled(state);
                    end};
                    {type = "Dropdown", EN = "Indicator Position", EN2 = "Corner alignment for the active module list", TH1 = "Ã Â¸â€¢Ã Â¸Â³Ã Â¹ÂÃ Â¸Â«Ã Â¸â„¢Ã Â¹Ë†Ã Â¸â€¡ Indicator", TH2 = "Ã Â¹â‚¬Ã Â¸Â¥Ã Â¸Â·Ã Â¸Â­Ã Â¸ÂÃ Â¸Â¡Ã Â¸Â¸Ã Â¸Â¡Ã Â¸Â«Ã Â¸â„¢Ã Â¹â€°Ã Â¸Â²Ã Â¸Ë†Ã Â¸Â­Ã Â¸ÂªÃ Â¸Â³Ã Â¸Â«Ã Â¸Â£Ã Â¸Â±Ã Â¸Å¡Ã Â¹ÂÃ Â¸ÂªÃ Â¸â€Ã Â¸â€¡Ã Â¸Â£Ã Â¸Â²Ã Â¸Â¢Ã Â¸ÂÃ Â¸Â²Ã Â¸Â£Ã Â¸Å¸Ã Â¸Â±Ã Â¸â€¡Ã Â¸ÂÃ Â¹Å’Ã Â¸Å Ã Â¸Â±Ã Â¸â„¢", VN1 = "VÃ¡Â»â€¹ trÃƒÂ­ Indicator", VN2 = "ChÃ¡Â»Ân gÃƒÂ³c mÃƒÂ n hÃƒÂ¬nh hiÃ¡Â»Æ’n thÃ¡Â»â€¹ danh sÃƒÂ¡ch tÃƒÂ­nh nÃ„Æ’ng", Values = {"TopRight", "TopLeft", "BottomRight", "BottomLeft"}, Path = "IndicatorPosition", Callback = function(pos)
                        Windy:SetIndicatorPosition(pos);
                    end};
                }};
                {Title = "Watermark HUD", EN = "Watermark HUD", TH1 = "Ã Â¸Â¥Ã Â¸Â²Ã Â¸Â¢Ã Â¸â„¢Ã Â¹â€°Ã Â¸Â³ (Watermark)", VN1 = "HÃƒÂ¬nh mÃ¡Â»Â (Watermark)", Open = true, dat = {
                    {type = "Toggle", EN = "Show Watermark", EN2 = "Show draggable developer HUD (FPS, Ping, User, Time)", TH1 = "Ã Â¹ÂÃ Â¸ÂªÃ Â¸â€Ã Â¸â€¡Ã Â¸Â¥Ã Â¸Â²Ã Â¸Â¢Ã Â¸â„¢Ã Â¹â€°Ã Â¸Â³", TH2 = "Ã Â¹ÂÃ Â¸ÂªÃ Â¸â€Ã Â¸â€¡Ã Â¹ÂÃ Â¸â€“Ã Â¸Å¡Ã Â¸â€šÃ Â¹â€°Ã Â¸Â­Ã Â¸Â¡Ã Â¸Â¹Ã Â¸Â¥Ã Â¸Å“Ã Â¸Â¹Ã Â¹â€°Ã Â¸Å¾Ã Â¸Â±Ã Â¸â€™Ã Â¸â„¢Ã Â¸Â²Ã Â¹ÂÃ Â¸Å¡Ã Â¸Å¡Ã Â¸Â¥Ã Â¸Â²Ã Â¸ÂÃ Â¹â€žÃ Â¸â€Ã Â¹â€° (FPS, Ping, Ã Â¸Å Ã Â¸Â·Ã Â¹Ë†Ã Â¸Â­, Ã Â¹â‚¬Ã Â¸Â§Ã Â¸Â¥Ã Â¸Â²)", VN1 = "HiÃ¡Â»â€¡n Watermark", VN2 = "HiÃ¡Â»Æ’n thÃ¡Â»â€¹ thanh thÃƒÂ´ng tin cÃƒÂ³ thÃ¡Â»Æ’ kÃƒÂ©o (FPS, Ping, TÃƒÂªn, ThÃ¡Â»Âi gian)", Path = "WatermarkEnabled", Callback = function(state)
                        Windy:SetWatermarkEnabled(state);
                    end};
                    {type = "Dropdown", EN = "Watermark Position", EN2 = "Corner alignment for the watermark bar", TH1 = "Ã Â¸â€¢Ã Â¸Â³Ã Â¹ÂÃ Â¸Â«Ã Â¸â„¢Ã Â¹Ë†Ã Â¸â€¡Ã Â¸Â¥Ã Â¸Â²Ã Â¸Â¢Ã Â¸â„¢Ã Â¹â€°Ã Â¸Â³", TH2 = "Ã Â¹â‚¬Ã Â¸Â¥Ã Â¸Â·Ã Â¸Â­Ã Â¸ÂÃ Â¸Â¡Ã Â¸Â¸Ã Â¸Â¡Ã Â¸ÂªÃ Â¸Â³Ã Â¸Â«Ã Â¸Â£Ã Â¸Â±Ã Â¸Å¡Ã Â¹ÂÃ Â¸ÂªÃ Â¸â€Ã Â¸â€¡Ã Â¹ÂÃ Â¸â€“Ã Â¸Å¡Ã Â¸Â¥Ã Â¸Â²Ã Â¸Â¢Ã Â¸â„¢Ã Â¹â€°Ã Â¸Â³", VN1 = "VÃ¡Â»â€¹ trÃƒÂ­ Watermark", VN2 = "ChÃ¡Â»Ân gÃƒÂ³c hiÃ¡Â»Æ’n thÃ¡Â»â€¹ thanh Watermark", Values = {"TopLeft", "TopRight", "BottomLeft", "BottomRight"}, Path = "WatermarkPosition", Callback = function(pos)
                        Windy:SetWatermarkPosition(pos);
                    end};
                    {type = "Input", EN = "Watermark Title", EN2 = "Custom label displayed on the watermark HUD", TH1 = "Ã Â¸Å Ã Â¸Â·Ã Â¹Ë†Ã Â¸Â­Ã Â¸Å¡Ã Â¸â„¢Ã Â¸Â¥Ã Â¸Â²Ã Â¸Â¢Ã Â¸â„¢Ã Â¹â€°Ã Â¸Â³", TH2 = "Ã Â¸â€šÃ Â¹â€°Ã Â¸Â­Ã Â¸â€žÃ Â¸Â§Ã Â¸Â²Ã Â¸Â¡Ã Â¸Â«Ã Â¸Â¥Ã Â¸Â±Ã Â¸ÂÃ Â¸â€”Ã Â¸ÂµÃ Â¹Ë†Ã Â¹ÂÃ Â¸ÂªÃ Â¸â€Ã Â¸â€¡Ã Â¸Å¡Ã Â¸â„¢Ã Â¹ÂÃ Â¸â€“Ã Â¸Å¡Ã Â¸Â¥Ã Â¸Â²Ã Â¸Â¢Ã Â¸â„¢Ã Â¹â€°Ã Â¸Â³", VN1 = "TiÃƒÂªu Ã„â€˜Ã¡Â»Â Watermark", VN2 = "NhÃƒÂ£n tÃƒÂ¹y chÃ¡Â»â€°nh hiÃ¡Â»Æ’n thÃ¡Â»â€¹ trÃƒÂªn thanh Watermark", Placeholder = "TTJY Studio", Path = "WatermarkTitle", Callback = function(text)
                        Windy:SetWatermarkTitle(text);
                    end};
                    {type = "Toggle", EN = "Record Mode (Hide Name)", EN2 = "Mask Roblox username on watermark and profile card", TH1 = "Ã Â¹â€šÃ Â¸Â«Ã Â¸Â¡Ã Â¸â€Ã Â¸Â­Ã Â¸Â±Ã Â¸â€Ã Â¸Â§Ã Â¸Â´Ã Â¸â€Ã Â¸ÂµÃ Â¹â€šÃ Â¸Â­ (Ã Â¸â€¹Ã Â¹Ë†Ã Â¸Â­Ã Â¸â„¢Ã Â¸Å Ã Â¸Â·Ã Â¹Ë†Ã Â¸Â­)", TH2 = "Ã Â¸â€¹Ã Â¹Ë†Ã Â¸Â­Ã Â¸â„¢Ã Â¸Å Ã Â¸Â·Ã Â¹Ë†Ã Â¸Â­Ã Â¸Å“Ã Â¸Â¹Ã Â¹â€°Ã Â¹Æ’Ã Â¸Å Ã Â¹â€° Roblox Ã Â¸Å¡Ã Â¸â„¢Ã Â¸Â¥Ã Â¸Â²Ã Â¸Â¢Ã Â¸â„¢Ã Â¹â€°Ã Â¸Â³Ã Â¹ÂÃ Â¸Â¥Ã Â¸Â°Ã Â¸ÂÃ Â¸Â²Ã Â¸Â£Ã Â¹Å’Ã Â¸â€Ã Â¹â€šÃ Â¸â€ºÃ Â¸Â£Ã Â¹â€žÃ Â¸Å¸Ã Â¸Â¥Ã Â¹Å’", VN1 = "ChÃ¡ÂºÂ¿ Ã„â€˜Ã¡Â»â„¢ quay video (Ã¡ÂºÂ¨n tÃƒÂªn)", VN2 = "Ã¡ÂºÂ¨n tÃƒÂªn ngÃ†Â°Ã¡Â»Âi dÃƒÂ¹ng Roblox trÃƒÂªn Watermark vÃƒÂ  thÃ¡ÂºÂ» hÃ¡Â»â€œ sÃ†Â¡", Path = "WatermarkRecordMode", Callback = function(state)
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
            if Config.Client.NoRender == nil then Config.Client.NoRender = false; end;
            if Config.Client.InstantReload == nil then Config.Client.InstantReload = false; end;

            Config.SilentAim = Config.SilentAim or {};
            if Config.SilentAim.Target == nil then Config.SilentAim.Target = "Head"; end;
            if Config.SilentAim.WallCheck == nil then Config.SilentAim.WallCheck = true; end;
            if Config.SilentAim.IgnoreBots == nil then Config.SilentAim.IgnoreBots = false; end;
            if Config.SilentAim.IgnorePlayers == nil then Config.SilentAim.IgnorePlayers = false; end;
            if Config.SilentAim.NoSpread == nil then Config.SilentAim.NoSpread = false; end;
            if Config.SilentAim.NoRecoil == nil then Config.SilentAim.NoRecoil = false; end;
            if Config.SilentAim.AutoFire == nil then Config.SilentAim.AutoFire = false; end;
            if Config.SilentAim.Enable == nil then Config.SilentAim.Enable = false; end;

            Config.Aimbot = Config.Aimbot or {};
            if Config.Aimbot.Target == nil then Config.Aimbot.Target = "Head"; end;
            if Config.Aimbot.WallCheck == nil then Config.Aimbot.WallCheck = false; end;
            if Config.Aimbot.IgnoreBots == nil then Config.Aimbot.IgnoreBots = false; end;
            if Config.Aimbot.IgnorePlayers == nil then Config.Aimbot.IgnorePlayers = false; end;
            if Config.Aimbot.CircleSize == nil then Config.Aimbot.CircleSize = 180; end;
            Config.Aimbot.CircleSize = mclamp(Config.Aimbot.CircleSize, 1, 360);
            if Config.Aimbot.ShowCircle == nil then Config.Aimbot.ShowCircle = false; end;
            if Config.Aimbot.Enable == nil then Config.Aimbot.Enable = false; end;

            Config.GameESP = Config.GameESP or {};
            if Config.GameESP.Bots == nil then Config.GameESP.Bots = false; end;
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
                Title = "Hypershot";
                Author = "-# TTJYStudioERA@5995470825#1.1 #-";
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
                VMain = Window:Section({Title = "Hypershot", Icon = "layers", Opened = true});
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
            DataLib:Init();
            Client:Start(Windy);

            pcall(RunService.UnbindFromRenderStep, RunService, "TTJY_Aimbot");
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
            RunService:BindToRenderStep("TTJY_Aimbot", Enum.RenderPriority.Camera.Value + 5, function()
                if CoruTask.CoreDestroyed then return; end;
                if AimbotCircle then
                    AimbotCircle.Radius = (Config.Aimbot and Config.Aimbot.CircleSize) or 180;
                    AimbotCircle.Visible = (Config.Aimbot and Config.Aimbot.ShowCircle) == true;
                    AimbotCircle.Position = GetMouseLocation(UserInputService);
                end;
                if not (Config.Aimbot and Config.Aimbot.Enable and AimRunning) then return; end;
                updateAimbot();
                local cam = getCam();
                local targetName = (Config.Aimbot and Config.Aimbot.Target) or "Head";
                local targetPart = AimbotTarget and FindFirstChild(AimbotTarget, targetName);
                if cam and targetPart then
                    local camPos = cam.CFrame.Position;
                    local delta = targetPart.Position - camPos;
                    if delta.Magnitude > 0 then
                        local dir = delta.Unit;
                        cam.CFrame = CF(camPos, targetPart.Position);
                        if ActionHandlerRef and ActionHandlerRef.UpdateCamRot then
                            pcall(ActionHandlerRef.UpdateCamRot, ActionHandlerRef, V2(matan2(-dir.X, -dir.Z), masin(mclamp(dir.Y, -1, 1))), 0, 0);
                        end;
                    end;
                    if AimbotCircle then AimbotCircle.Color = RED; end;
                end;
            end);

            if Config.Client.NoRender then
                DataLib:ApplyNoRender(true);
            end;
            if Config.Client.ThirdPerson then
                DataLib:ApplyThirdPerson(true);
            end;
            if Config.Client.InstantReload then
                CoruTask.Handle("Instant-Reload");
            end;
            if Config.GameESP.Bots or Config.GameESP.Players then
                CoruTask.Handle("ESP-Main");
            end;
            if Config.SilentAim.Enable and Config.SilentAim.AutoFire then
                CoruTask.Handle("SilentAim-AutoFire");
            end;

            if GG.LoadingSignal then
                GG.LoadingSignal:Fire(100);
            end;
        end;

        GG.LSecureLoad = LSecureLoad;
        return LSecureLoad;
    end;
};

