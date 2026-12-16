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
    Version = "TTJYStudioERA@5995470825#1.0";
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
            {type = "Toggle", EN = "Third Person", EN2 = "Switch camera between first person and third person.", TH1 = "à¸¡à¸¸à¸¡à¸¡à¸­à¸‡à¸šà¸¸à¸„à¸„à¸¥à¸—à¸µà¹ˆà¸ªà¸²à¸¡", TH2 = "à¹€à¸›à¸¥à¸µà¹ˆà¸¢à¸™à¸¡à¸¸à¸¡à¸à¸¥à¹‰à¸­à¸‡à¹€à¸›à¹‡à¸™à¸šà¸¸à¸„à¸„à¸¥à¸—à¸µà¹ˆà¸ªà¸²à¸¡", VN1 = "GÃ³c nhÃ¬n thá»© 3", VN2 = "Chuyá»ƒn gÃ³c nhÃ¬n giá»¯a thá»© nháº¥t vÃ  thá»© ba.", Bindable = "+", Path = "ThirdPerson", Indicator = "Third Person", Callback = function(state)
                DataLib:ApplyThirdPerson(state);
            end};
            {type = "Toggle", EN = "No Render", EN2 = "Disable 3D rendering to boost FPS while AFK.", TH1 = "à¸›à¸´à¸”à¸à¸²à¸£ Render", TH2 = "à¹€à¸›à¸¥à¸µà¹ˆà¸¢à¸™à¸à¸¥à¹‰à¸­à¸‡à¹à¸¥à¸°à¸›à¸´à¸”à¸à¸²à¸£ render 3D", VN1 = "Táº¯t káº¿t xuáº¥t 3D", VN2 = "Táº¯t hiá»ƒn thá»‹ 3D Ä‘á»ƒ tÄƒng FPS khi treo mÃ¡y.", Bindable = "+", Path = "NoRender", Indicator = "No Render", Callback = function(state)
                DataLib:ApplyNoRender(state);
            end};
            {type = "Toggle", EN = "Instant Reload", EN2 = "Accelerate weapon reload animations.", TH1 = "à¸£à¸µà¹‚à¸«à¸¥à¸”à¸›à¸·à¸™à¸—à¸±à¸™à¸—à¸µ", TH2 = "à¹€à¸£à¹ˆà¸‡à¸„à¸§à¸²à¸¡à¹€à¸£à¹‡à¸§à¹à¸­à¸™à¸´à¹€à¸¡à¸Šà¸±à¸™à¸£à¸µà¹‚à¸«à¸¥à¸”à¸›à¸·à¸™", VN1 = "Náº¡p Ä‘áº¡n tá»©c thÃ¬", VN2 = "TÄƒng tá»‘c hoáº¡t áº£nh náº¡p Ä‘áº¡n vÅ© khÃ­.", Bindable = "+", Path = "InstantReload", Indicator = "Instant Reload", Callback = function(state)
                if state then CoruTask.Handle("Instant-Reload"); end;
            end};
            {type = "Space"};
            {type = "Toggle", EN = baseClient[1].EN, EN2 = baseClient[1].EN2, TH1 = baseClient[1].TH1, TH2 = baseClient[1].TH2, VN1 = "Báº£n Ä‘á»“ sÃ¡ng", VN2 = "LÃ m báº£n Ä‘á»“ sÃ¡ng hÆ¡n Ä‘á»ƒ dá»… quan sÃ¡t.", Bindable = "+", Path = baseClient[1].Path, Indicator = "Full Bright", Callback = baseClient[1].Callback};
        };

        local AutoData = {
            Welcome = GG.WelcomeExport();
            Clients = ClientTabData;
            SilentAim = {
                {type = "Dropdown", EN = "Target", EN2 = "Select where Silent Aim should aim at.", TH1 = "à¹€à¸›à¹‰à¸²à¸«à¸¡à¸²à¸¢", TH2 = "à¹€à¸¥à¸·à¸­à¸à¸ˆà¸¸à¸”à¸—à¸µà¹ˆà¸ªà¸„à¸£à¸´à¸›à¸„à¸§à¸£à¹€à¸¥à¹‡à¸‡", VN1 = "Má»¥c tiÃªu", VN2 = "Chá»n bá»™ pháº­n má»¥c tiÃªu cho Silent Aim.", Values = {"Head", "HumanoidRootPart"}, Path = "Target"};
                {type = "Toggle", EN = "Wall Check", EN2 = "Check line of sight before locking onto targets.", TH1 = "à¹€à¸Šà¹‡à¸„à¸à¸³à¹à¸žà¸‡", TH2 = "à¸•à¸£à¸§à¸ˆà¸ªà¸­à¸šà¸ªà¸´à¹ˆà¸‡à¸à¸µà¸”à¸‚à¸§à¸²à¸‡à¸à¹ˆà¸­à¸™à¹€à¸¥à¹‡à¸‡", VN1 = "Kiá»ƒm tra tÆ°á»ng", VN2 = "Kiá»ƒm tra váº­t cáº£n trÆ°á»›c khi nháº¯m má»¥c tiÃªu.", Path = "WallCheck", Indicator = "SA Wall Check"};
                {type = "Toggle", EN = "Ignore Bots", EN2 = "Ignore bot entities.", TH1 = "à¹„à¸¡à¹ˆà¸ªà¸™à¹ƒà¸ˆà¸šà¸­à¸—", TH2 = "à¹„à¸¡à¹ˆà¹€à¸¥à¹‡à¸‡à¸šà¸­à¸—", VN1 = "Bá» qua Bot", VN2 = "KhÃ´ng nháº¯m vÃ o Bot.", Path = "IgnoreBots"};
                {type = "Toggle", EN = "Ignore Players", EN2 = "Ignore player characters.", TH1 = "à¹„à¸¡à¹ˆà¸ªà¸™à¹ƒà¸ˆà¸œà¸¹à¹‰à¹€à¸¥à¹ˆà¸™", TH2 = "à¹„à¸¡à¹ˆà¹€à¸¥à¹‡à¸‡à¸œà¸¹à¹‰à¹€à¸¥à¹ˆà¸™", VN1 = "Bá» qua NgÆ°á»i chÆ¡i", VN2 = "KhÃ´ng nháº¯m vÃ o ngÆ°á»i chÆ¡i.", Path = "IgnorePlayers"};
                {type = "Space"};
                {type = "Toggle", EN = "No Spread", EN2 = "Remove bullet spread when firing.", TH1 = "à¹„à¸¡à¹ˆà¸¡à¸µà¹à¸£à¸‡à¸à¸£à¸°à¸ˆà¸²à¸¢à¸à¸£à¸°à¸ªà¸¸à¸™", TH2 = "à¸¥à¸”à¸à¸²à¸£à¸à¸£à¸°à¸ˆà¸²à¸¢à¸‚à¸­à¸‡à¸à¸£à¸°à¸ªà¸¸à¸™à¹€à¸›à¹‡à¸™à¸¨à¸¹à¸™à¸¢à¹Œ", VN1 = "KhÃ´ng táº£n Ä‘áº¡n", VN2 = "Loáº¡i bá» Ä‘á»™ táº£n Ä‘áº¡n khi báº¯n.", Bindable = "+", Path = "NoSpread", Indicator = "No Spread"};
                {type = "Toggle", EN = "No Recoil", EN2 = "Remove camera and weapon recoil.", TH1 = "à¹„à¸¡à¹ˆà¸¡à¸µà¹à¸£à¸‡à¸”à¸µà¸”à¸›à¸·à¸™", TH2 = "à¸›à¸´à¸”à¹à¸£à¸‡à¸”à¸µà¸”à¸‚à¸­à¸‡à¸à¸¥à¹‰à¸­à¸‡à¹à¸¥à¸°à¸›à¸·à¸™", VN1 = "KhÃ´ng giáº­t", VN2 = "Loáº¡i bá» Ä‘á»™ giáº­t cá»§a camera vÃ  vÅ© khÃ­.", Bindable = "+", Path = "NoRecoil", Indicator = "No Recoil"};
                {type = "Toggle", EN = "Auto Fire", EN2 = "Automatically fire when a target is visible.", TH1 = "à¸¢à¸´à¸‡à¸­à¸±à¸•à¹‚à¸™à¸¡à¸±à¸•à¸´", TH2 = "à¸¢à¸´à¸‡à¸­à¸±à¸•à¹‚à¸™à¸¡à¸±à¸•à¸´à¹€à¸¡à¸·à¹ˆà¸­à¹€à¸«à¹‡à¸™à¹€à¸›à¹‰à¸²à¸«à¸¡à¸²à¸¢", VN1 = "Tá»± Ä‘á»™ng báº¯n", VN2 = "Tá»± Ä‘á»™ng báº¯n khi cÃ³ má»¥c tiÃªu.", Bindable = "+", Path = "AutoFire", Indicator = "Auto Fire", Callback = function(state)
                    if state and Config.SilentAim.Enable then CoruTask.Handle("SilentAim-AutoFire"); end;
                end};
                {type = "Toggle", EN = "Enable", EN2 = "Enable Silent Aim.", TH1 = "à¹€à¸›à¸´à¸”à¹ƒà¸Šà¹‰à¸‡à¸²à¸™", TH2 = "à¹€à¸›à¸´à¸”à¹ƒà¸Šà¹‰à¸‡à¸²à¸™ Silent Aim", VN1 = "Báº­t Silent Aim", VN2 = "KÃ­ch hoáº¡t Silent Aim.", Bindable = "+", Path = "Enable", Indicator = "Silent Aim", Callback = function(state)
                    if state and Config.SilentAim.AutoFire then
                        CoruTask.Handle("SilentAim-AutoFire");
                    elseif not state then
                        GTarget = nil;
                    end;
                end};
            };
            Aimbot = {
                {type = "Dropdown", EN = "Target", EN2 = "Select where Aimbot should aim at.", TH1 = "à¹€à¸›à¹‰à¸²à¸«à¸¡à¸²à¸¢", TH2 = "à¹€à¸¥à¸·à¸­à¸à¸ˆà¸¸à¸”à¸—à¸µà¹ˆà¸ªà¸„à¸£à¸´à¸›à¸„à¸§à¸£à¹€à¸¥à¹‡à¸‡", VN1 = "Má»¥c tiÃªu", VN2 = "Chá»n bá»™ pháº­n má»¥c tiÃªu cho Aimbot.", Values = {"Head", "HumanoidRootPart"}, Path = "Target"};
                {type = "Toggle", EN = "Wall Check", EN2 = "Check line of sight before locking.", TH1 = "à¹€à¸Šà¹‡à¸„à¸à¸³à¹à¸žà¸‡", TH2 = "à¸•à¸£à¸§à¸ˆà¸ªà¸­à¸šà¸ªà¸´à¹ˆà¸‡à¸à¸µà¸”à¸‚à¸§à¸²à¸‡à¸à¹ˆà¸­à¸™à¸¥à¹‡à¸­à¸à¹€à¸›à¹‰à¸²", VN1 = "Kiá»ƒm tra tÆ°á»ng", VN2 = "Kiá»ƒm tra váº­t cáº£n trÆ°á»›c khi khÃ³a má»¥c tiÃªu.", Path = "WallCheck"};
                {type = "Toggle", EN = "Ignore Bots", EN2 = "Ignore bot entities.", TH1 = "à¹„à¸¡à¹ˆà¸ªà¸™à¹ƒà¸ˆà¸šà¸­à¸—", TH2 = "à¹„à¸¡à¹ˆà¹€à¸¥à¹‡à¸‡à¸šà¸­à¸—", VN1 = "Bá» qua Bot", VN2 = "KhÃ´ng nháº¯m vÃ o Bot.", Path = "IgnoreBots"};
                {type = "Toggle", EN = "Ignore Players", EN2 = "Ignore player characters.", TH1 = "à¹„à¸¡à¹ˆà¸ªà¸™à¹ƒà¸ˆà¸œà¸¹à¹‰à¹€à¸¥à¹ˆà¸™", TH2 = "à¹„à¸¡à¹ˆà¹€à¸¥à¹‡à¸‡à¸œà¸¹à¹‰à¹€à¸¥à¹ˆà¸™", VN1 = "Bá» qua NgÆ°á»i chÆ¡i", VN2 = "KhÃ´ng nháº¯m vÃ o ngÆ°á»i chÆ¡i.", Path = "IgnorePlayers"};
                {type = "Space"};
                {type = "Slider", EN = "Circle Size", EN2 = "Adjust Aimbot FOV circle radius.", TH1 = "à¸‚à¸™à¸²à¸”à¸§à¸‡à¸à¸¥à¸¡", TH2 = "à¸›à¸£à¸±à¸šà¸‚à¸™à¸²à¸”à¸£à¸±à¸¨à¸¡à¸µà¸§à¸‡à¸à¸¥à¸¡ Aimbot", VN1 = "KÃ­ch thÆ°á»›c vÃ²ng trÃ²n", VN2 = "Äiá»u chá»‰nh bÃ¡n kÃ­nh vÃ²ng FOV Aimbot.", Value = {Min = 1, Max = 360}, Step = 0.1, Path = "CircleSize"};
                {type = "Toggle", EN = "Show Circle", EN2 = "Display the Aimbot FOV circle.", TH1 = "à¹à¸ªà¸”à¸‡à¸§à¸‡à¸à¸¥à¸¡", TH2 = "à¹à¸ªà¸”à¸‡à¸§à¸‡à¸à¸¥à¸¡ Aimbot à¸šà¸™à¸«à¸™à¹‰à¸²à¸ˆà¸­", VN1 = "Hiá»‡n vÃ²ng trÃ²n", VN2 = "Hiá»ƒn thá»‹ vÃ²ng trÃ²n FOV Aimbot.", Path = "ShowCircle", Indicator = "FOV Circle"};
                {type = "Space"};
                {type = "Toggle", EN = "Enable", EN2 = "Hold your bound key to lock onto targets.", TH1 = "à¹€à¸›à¸´à¸”à¹ƒà¸Šà¹‰à¸‡à¸²à¸™", TH2 = "à¸à¸”à¸„à¹‰à¸²à¸‡à¸›à¸¸à¹ˆà¸¡à¸—à¸µà¹ˆà¸•à¸±à¹‰à¸‡à¹„à¸§à¹‰à¹€à¸žà¸·à¹ˆà¸­à¸¥à¹‡à¸­à¸à¹€à¸›à¹‰à¸²à¸«à¸¡à¸²à¸¢", VN1 = "Báº­t Aimbot", VN2 = "Giá»¯ phÃ­m Ä‘Ã£ gÃ¡n Ä‘á»ƒ khÃ³a má»¥c tiÃªu.", Bindable = "++", BindToGlobal = "AimKey", Path = "Enable", Indicator = "Aimbot", Callback = function(state)
                    if not state then cancelAimbot(); end;
                end};
            };
            GameESP = {
                {type = "Toggle", EN = "Bots", EN2 = "Highlight enemy bots across the map.", TH1 = "ESP à¸šà¸­à¸—", TH2 = "à¹€à¸›à¸´à¸”à¹ƒà¸Šà¹‰à¸‡à¸²à¸™ ESP à¸šà¸­à¸—", VN1 = "ESP Bot", VN2 = "ÄÃ¡nh dáº¥u bot Ä‘á»‹ch trÃªn báº£n Ä‘á»“.", Bindable = "+", Path = "Bots", Indicator = "Bots ESP", Callback = function(state)
                    if state then CoruTask.Handle("ESP-Main"); else ESP.Visible("Bots", false); end;
                end};
                {type = "Toggle", EN = "Players", EN2 = "Highlight enemy players across the map.", TH1 = "ESP à¸œà¸¹à¹‰à¹€à¸¥à¹ˆà¸™", TH2 = "à¹€à¸›à¸´à¸”à¹ƒà¸Šà¹‰à¸‡à¸²à¸™ ESP à¸œà¸¹à¹‰à¹€à¸¥à¹ˆà¸™", VN1 = "ESP NgÆ°á»i chÆ¡i", VN2 = "ÄÃ¡nh dáº¥u ngÆ°á»i chÆ¡i Ä‘á»‹ch trÃªn báº£n Ä‘á»“.", Bindable = "+", Path = "Players", Indicator = "Players ESP", Callback = function(state)
                    if state then CoruTask.Handle("ESP-Main"); else ESP.Visible("Players", false); end;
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
                {Title = "Bots",    EN = "Bots",    TH1 = "à¸šà¸­à¸—",     VN1 = "Bot",        Class = "Bots",    Pointer = "ESP", TextPath = "Bots/ShowText",    SizePath = "Bots/TextSize",    ScalePath = "Bots/TextScale",    ColorPath = "Bots/TextColor",    DefaultColor = NodeColors.Bots,    Open = true};
                {Title = "Players", EN = "Players", TH1 = "à¸œà¸¹à¹‰à¹€à¸¥à¹ˆà¸™", VN1 = "NgÆ°á»i chÆ¡i", Class = "Players", Pointer = "ESP", TextPath = "Players/ShowText", SizePath = "Players/TextSize", ScalePath = "Players/TextScale", ColorPath = "Players/TextColor", DefaultColor = NodeColors.Players, Open = false};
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
                Author = "-# TTJYStudioERA@5995470825#1.0 #-";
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

