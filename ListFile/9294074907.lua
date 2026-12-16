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
            {type = "Toggle", EN = "Third Person", EN2 = "Change the camera perspective to third person.", TH1 = "มุมมองบุคคลที่ 3", TH2 = "สลับมุมมองเป็นแบบบุคคลที่ 3", VN1 = "Góc nhìn thứ 3", VN2 = "Chuyển góc nhìn camera sang góc nhìn thứ ba.", Bindable = "+", Path = "ThirdPerson", Indicator = "Third Person", Callback = function(state)
                applyThirdPerson(state);
            end};
            {type = "Toggle", EN = "Auto Respawn", EN2 = "Automatically respawn when on the death screen.", TH1 = "ออโต้เกิดใหม่", TH2 = "เปิดใช้งานออโต้เกิดใหม่", VN1 = "Tự động hồi sinh", VN2 = "Tự động hồi sinh khi ở màn hình chết.", Bindable = "+", Path = "AutoRespawn", Indicator = "Auto Respawn", Callback = function(state)
                if state then CoruTask.Handle("OneTap-Main"); end;
            end};
            {type = "Toggle", EN = "No Reload", EN2 = "Turns off weapon reloading.", TH1 = "ปิดใช้งานการรีโหลด", TH2 = "ปิดใช้งานการรีโหลดปืน", VN1 = "Không cần nạp đạn", VN2 = "Tắt thời gian nạp đạn của vũ khí.", Bindable = "+", Path = "NoReload", Indicator = "No Reload"};
            {type = "Toggle", EN = "No Render", EN2 = "Disable 3D rendering to boost FPS while AFK.", TH1 = "ปิดการ Render", TH2 = "เปลี่ยนกล้องและปิดการ render 3D", VN1 = "Tắt kết xuất 3D", VN2 = "Tắt hiển thị 3D để tăng FPS khi treo máy.", Bindable = "+", Path = "NoRender", Indicator = "No Render", Callback = function(state)
                applyNoRender(state);
            end};
            {type = "Space"};
            {type = "Slider", EN = "Spin Speed", EN2 = "Change the speed of character spin.", TH1 = "ความเร็วในการหมุน", TH2 = "ปรับความเร็วในการหมุน", VN1 = "Tốc độ xoay", VN2 = "Điều chỉnh tốc độ xoay nhân vật.", Value = {Min = 1, Max = 100}, Step = 1, Path = "SpinSpeed", Callback = function(val)
                if Config.Client.Spin then applySpin(true, val); end;
            end};
            {type = "Toggle", EN = "Spin", EN2 = "Spin your character.", TH1 = "หมุน", TH2 = "หมุนตัวละคร", VN1 = "Xoay nhân vật", VN2 = "Làm nhân vật xoay liên tục.", Bindable = "+", Path = "Spin", Indicator = "Spin", Callback = function(state)
                if state then CoruTask.Handle("Spin"); else applySpin(false); end;
            end};
            {type = "Space"};
            {type = "Toggle", EN = baseClient[1].EN, EN2 = baseClient[1].EN2, TH1 = baseClient[1].TH1, TH2 = baseClient[1].TH2, VN1 = "Bản đồ sáng", VN2 = "Làm bản đồ sáng hơn để dễ quan sát.", Bindable = "+", Path = baseClient[1].Path, Indicator = "Full Bright", Callback = baseClient[1].Callback};
            {type = "Toggle", EN = baseClient[3].EN, EN2 = baseClient[3].EN2, TH1 = baseClient[3].TH1, TH2 = baseClient[3].TH2, VN1 = "Đi trên không", VN2 = "Tạo bệ vô hình dưới chân để đi trên không.", Bindable = "+", Path = baseClient[3].Path, Indicator = "Float", Callback = baseClient[3].Callback};
            {type = "Toggle", EN = baseClient[4].EN, EN2 = baseClient[4].EN2, TH1 = baseClient[4].TH1, TH2 = baseClient[4].TH2, VN1 = "Đi xuyên tường", VN2 = "Cho phép nhân vật đi xuyên qua tường.", Bindable = "+", Path = baseClient[4].Path, Indicator = "Noclip", Callback = baseClient[4].Callback};
            {type = "Space"};
            {type = "Slider", EN = baseClient[5].EN, EN2 = baseClient[5].EN2, TH1 = baseClient[5].TH1, TH2 = baseClient[5].TH2, VN1 = "Tốc độ đi bộ", VN2 = "Thay đổi tốc độ di chuyển của nhân vật.", Value = baseClient[5].Value, Path = baseClient[5].Path, Callback = baseClient[5].Callback};
            {type = "Toggle", EN = baseClient[6].EN, EN2 = baseClient[6].EN2, TH1 = baseClient[6].TH1, TH2 = baseClient[6].TH2, VN1 = "Bật tốc độ đi bộ", VN2 = "Bật/tắt tùy chỉnh tốc độ đi bộ.", Bindable = "+", Path = baseClient[6].Path, Indicator = "Walk Speed", Callback = baseClient[6].Callback};
            {type = "Slider", EN = baseClient[7].EN, EN2 = baseClient[7].EN2, TH1 = baseClient[7].TH1, TH2 = baseClient[7].TH2, VN1 = "Tốc độ dịch chuyển bước", VN2 = "Thay đổi tốc độ khi bật Teleport Walk.", Value = baseClient[7].Value, Path = baseClient[7].Path};
            {type = "Toggle", EN = baseClient[8].EN, EN2 = baseClient[8].EN2, TH1 = baseClient[8].TH1, TH2 = baseClient[8].TH2, VN1 = "Bật đi bộ dịch chuyển", VN2 = "Di chuyển nhanh bằng cách dịch chuyển liên tục.", Bindable = "+", Path = baseClient[8].Path, Indicator = "Teleport Walk"};
            {type = "Slider", EN = baseClient[9].EN, EN2 = baseClient[9].EN2, TH1 = baseClient[9].TH1, TH2 = baseClient[9].TH2, VN1 = "Lực nhảy", VN2 = "Điều chỉnh lực nhảy của nhân vật.", Value = baseClient[9].Value, Path = baseClient[9].Path, Callback = baseClient[9].Callback};
            {type = "Toggle", EN = baseClient[10].EN, EN2 = baseClient[10].EN2, TH1 = baseClient[10].TH1, TH2 = baseClient[10].TH2, VN1 = "Bật lực nhảy", VN2 = "Bật/tắt tùy chỉnh lực nhảy.", Bindable = "+", Path = baseClient[10].Path, Indicator = "Jump Power", Callback = baseClient[10].Callback};
            {type = "Slider", EN = baseClient[11].EN, EN2 = baseClient[11].EN2, TH1 = baseClient[11].TH1, TH2 = baseClient[11].TH2, VN1 = "Tốc độ bay", VN2 = "Điều chỉnh tốc độ khi bay.", Value = baseClient[11].Value, Path = baseClient[11].Path};
            {type = "Toggle", EN = baseClient[12].EN, EN2 = baseClient[12].EN2, TH1 = baseClient[12].TH1, TH2 = baseClient[12].TH2, VN1 = "Bật chế độ bay", VN2 = "Cho phép nhân vật bay tự do.", Bindable = "+", Path = baseClient[12].Path, Indicator = "Fly", Callback = baseClient[12].Callback};
        };

        local AutoData = {
            Welcome = GG.WelcomeExport();
            Clients = ClientTabData;
            SilentAim = {
                {type = "Paragraph", EN = "Wall Check & Look Direction", EN2 = "These 2 are forced by the script due to Anti Cheat.", TH1 = "เช็คกำแพง & ทิศทางที่มอง", TH2 = "สองอย่างนี้สคริปจะบังคับใช้เนื่องจากกันโปร", VN1 = "Kiểm tra tường & Hướng nhìn", VN2 = "Hai tính năng này được bật bắt buộc để tránh Anti-Cheat."};
                {type = "Dropdown", EN = "Target", EN2 = "Select where Silent Aim should aim at.", TH1 = "เป้าหมาย", TH2 = "เลือกจุดที่สคริปควรเล็ง", VN1 = "Mục tiêu", VN2 = "Chọn bộ phận mục tiêu cho Silent Aim.", Values = {"Head", "HumanoidRootPart"}, Path = "Target"};
                {type = "Toggle", EN = "Self-Shot [Patched]", EN2 = "Allow you to shoot at your own character.", TH1 = "ยิงตัวเอง", TH2 = "แพตช์แล้ว", VN1 = "Tự bắn [Đã vá]", VN2 = "Tính năng đã bị vá.", Locked = true, Path = "SelfShot"};
                {type = "Toggle", EN = "Auto Fire", EN2 = "Automatically fire when the target is in sight.", TH1 = "ยิงอัตโนมัติ", TH2 = "ยิงอัตโนมัติเมื่อเป้าหมายอยู่ในสายตา", VN1 = "Tự động bắn", VN2 = "Tự động bắn khi mục tiêu trong tầm ngắm.", Bindable = "+", Path = "AutoFire", Indicator = "Auto Fire"};
                {type = "Toggle", EN = "Enable", EN2 = "Enable Silent Aim.", TH1 = "เปิดใช้งาน", TH2 = "เปิดใช้งาน Silent Aim", VN1 = "Bật Silent Aim", VN2 = "Kích hoạt Silent Aim.", Bindable = "+", Path = "Enable", Indicator = "Silent Aim", Callback = function(state)
                    if state then CoruTask.Handle("OneTap-Main"); else GTarget = nil; end;
                end};
            };
            Aimbot = {
                {type = "Paragraph", EN = "Wall Check & Look Direction", EN2 = "These 2 are forced by the script due to Anti Cheat.", TH1 = "เช็คกำแพง & ทิศทางที่มอง", TH2 = "สองอย่างนี้สคริปจะบังคับใช้เนื่องจากกันโปร", VN1 = "Kiểm tra tường & Hướng nhìn", VN2 = "Hai tính năng này được bật bắt buộc để tránh Anti-Cheat."};
                {type = "Dropdown", EN = "Target", EN2 = "Select where Aimbot should aim at.", TH1 = "เป้าหมาย", TH2 = "เลือกจุดที่สคริปควรเล็ง", VN1 = "Mục tiêu", VN2 = "Chọn bộ phận mục tiêu cho Aimbot.", Values = {"Head", "HumanoidRootPart"}, Path = "Target"};
                {type = "Space"};
                {type = "Slider", EN = "Circle Size", EN2 = "Adjust Aimbot FOV circle radius.", TH1 = "ขนาดวงกลม", TH2 = "ปรับขนาดรัศมีวงกลม Aimbot", VN1 = "Kích thước vòng tròn", VN2 = "Điều chỉnh bán kính vòng FOV Aimbot.", Value = {Min = 1, Max = 360}, Step = 0.1, Path = "CircleSize"};
                {type = "Toggle", EN = "Show Circle", EN2 = "Display the Aimbot FOV circle.", TH1 = "แสดงวงกลม", TH2 = "แสดงวงกลม Aimbot บนหน้าจอ", VN1 = "Hiện vòng tròn", VN2 = "Hiển thị vòng tròn FOV Aimbot.", Path = "ShowCircle", Indicator = "FOV Circle"};
                {type = "Space"};
                {type = "Toggle", EN = "Enable", EN2 = "Hold your bound key to lock onto targets.", TH1 = "เปิดใช้งาน", TH2 = "กดค้างปุ่มที่ตั้งไว้เพื่อล็อกเป้าหมาย", VN1 = "Bật Aimbot", VN2 = "Giữ phím đã gán để khóa mục tiêu.", Bindable = "++", BindToGlobal = "AimKey", Path = "Enable", Indicator = "Aimbot", Callback = function(state)
                    if not state then cancelAimbot(); end;
                end};
            };
            GameESP = {
                {type = "Toggle", EN = "Players", EN2 = "Highlight enemy players across the map.", TH1 = "ESP ผู้เล่น", TH2 = "เปิดใช้งาน ESP ผู้เล่น", VN1 = "ESP Người chơi", VN2 = "Đánh dấu người chơi khác trên bản đồ.", Bindable = "+", Path = "Players", Indicator = "Players ESP", Callback = function(state)
                    if state then
                        CoruTask.Handle("ESP");
                    else
                        ESP.Visible("Players", false);
                    end;
                end};
            };
            Core = {
                {Title = "General", EN = "General", TH1 = "ตั้งค่าทั่วไป", VN1 = "Cài đặt chung", Open = true, dat = {
                    {type = "Dropdown", EN = "Language", EN2 = "Switch UI display language", TH1 = "ภาษา", TH2 = "เปลี่ยนภาษาที่แสดงบน UI", VN1 = "Ngôn ngữ", VN2 = "Chuyển đổi ngôn ngữ hiển thị giao diện", Values = {"English (US)", "Thai", "Vietnamese"}, Path = "Language", Callback = function(lang)
                        if Window and Window.SetLanguage then
                            Window:SetLanguage(lang);
                        elseif Windy and Windy.SetLanguage then
                            Windy:SetLanguage(lang);
                        end;
                    end};
                    {type = "Keybind", EN = "UI Toggle Key", EN2 = "Key to hide/show the menu.", TH1 = "ปุ่มเปิด/ปิดเมนู", TH2 = "ปุ่มสำหรับซ่อนหรือแสดงเมนู", VN1 = "Phím bật/tắt menu", VN2 = "Phím để ẩn hoặc hiện menu.", Path = "UIKeybind", Callback = function(key)
                        if Window and Window.SetToggleKey then
                            Window:SetToggleKey(Enum.KeyCode[key] or Enum.KeyCode.RightControl);
                        end;
                    end};
                    {type = "Toggle", EN = "Streamer Mode", EN2 = "Hiding your name from CoreGuis", TH1 = "สตรีมเมอร์โหมด", TH2 = "ซ่อนชื่อจาก CoreGuis", VN1 = "Chế độ Streamer", VN2 = "Ẩn tên của bạn khỏi CoreGuis", Path = "StreamerMode", Indicator = "Streamer Mode", Callback = function(state)
                        if SetStreamerMode then SetStreamerMode(state); end;
                    end};
                    {type = "Toggle", EN = "Log Errors", EN2 = "Write script warnings and errors to error.log", TH1 = "บันทึกข้อผิดพลาด", TH2 = "บันทึกประวัติข้อผิดพลาดลงไฟล์ error.log", VN1 = "Ghi nhật ký lỗi", VN2 = "Ghi cảnh báo và lỗi script vào error.log", Path = "LogErrors"};
                    {type = "Toggle", EN = "Kick On Fatal Error", EN2 = "Kick player instead of warning when fatal loader errors occur", TH1 = "เตะเมื่อเกิดข้อผิดพลาดร้ายแรง", TH2 = "เตะผู้เล่นแทนการแจ้งเตือนเมื่อพบข้อผิดพลาดร้ายแรง", VN1 = "Kick khi gặp lỗi nghiêm trọng", VN2 = "Kick người chơi thay vì cảnh báo khi xảy ra lỗi nghiêm trọng", Path = "KickOnError"};
                }};
                {Title = "Configs", EN = "Configs", TH1 = "จัดการคอนฟิก", VN1 = "Quản lý cấu hình", Open = true, dat = {
                    {type = "Dropdown", EN = "Saved Configs", EN2 = "Select a config from " .. FOLBASE .. "Configs", TH1 = "คอนฟิกที่บันทึกไว้", TH2 = "เลือกคอนฟิกจาก " .. FOLBASE .. "Configs", VN1 = "Cấu hình đã lưu", VN2 = "Chọn cấu hình từ " .. FOLBASE .. "Configs", Global = "ConfigList", SearchBarEnabled = true, AllowNone = true, Values = GetFiles("Configs"), Flag = nil, Callback = function(v)
                        if not v or v == "" then return; end;
                        SetTargetConfig(v);
                        if Windy.ScriptCache.ConfigNameInput then Windy.ScriptCache.ConfigNameInput:Set(CurrentConfig); end;
                    end, RECall = {EN = "Refresh Configs", TH1 = "รีเฟรชรายการคอนฟิก", VN1 = "Làm mới cấu hình", Icon = "refresh-cw", Flag = nil, RECall = function()
                        return RefreshConfigs(false);
                    end}};
                    {type = "Space"};
                    {type = "Input", EN = "Config Name", EN2 = "Config name under " .. FOLBASE .. "Configs", TH1 = "ชื่อไฟล์คอนฟิก", TH2 = "ชื่อไฟล์คอนฟิกภายใต้ " .. FOLBASE .. "Configs", VN1 = "Tên cấu hình", VN2 = "Tên tệp cấu hình trong " .. FOLBASE .. "Configs", Global = "ConfigNameInput", Placeholder = "DefaultUniversal", Value = "DefaultUniversal", Flag = nil, Callback = function(v)
                        SetTargetConfig(v);
                    end};
                    {type = "Toggle", EN = "Save & Load Bindable Keys", EN2 = "Include toggle keybinds when saving or loading config", TH1 = "บันทึกและโหลดปุ่มลัด", TH2 = "รวมปุ่มลัดเมื่อบันทึกหรือโหลดคอนฟิก", VN1 = "Lưu & Tải phím tắt", VN2 = "Bao gồm phím tắt khi lưu hoặc tải cấu hình", Value = true, IsSaveBindableToggle = true, Flag = nil};
                    {type = "Button", EN = "Save Config", TH1 = "บันทึกคอนฟิก", VN1 = "Lưu cấu hình", Icon = "save", Justify = "Center", Color = "Green", IsConfigSave = true, Flag = nil, Callback = function()
                        RefreshConfigs(false);
                    end};
                    {type = "Button", EN = "Load Config", TH1 = "โหลดคอนฟิก", VN1 = "Tải cấu hình", Icon = "upload", Justify = "Center", Color = "Blue", IsConfigLoad = true, Flag = nil};
                    {type = "Button", EN = "Delete Config", TH1 = "ลบคอนฟิก", VN1 = "Xóa cấu hình", Icon = "trash-2", Justify = "Center", Color = "Red", IsConfigDelete = true, Flag = nil, Callback = function()
                        RefreshConfigs(true);
                    end};
                }};
            };
            ESP = {
                {Title = "Global ESP", EN = "Global ESP", TH1 = "ตั้งค่า ESP ทั่วไป", VN1 = "Cài đặt ESP chung", Open = true, dat = {
                    {type = "Dropdown", EN = "ESP Mode", EN2 = "Change global ESP rendering mode.", TH1 = "โหมด ESP", TH2 = "เปลี่ยนรูปแบบการแสดงผล ESP", VN1 = "Chế độ ESP", VN2 = "Thay đổi chế độ hiển thị ESP chung.", Values = {"Box", "Highlight", "2D"}, Path = "Mode", Callback = function(mode)
                        if Config.Loader then Config.Loader.ESPMode = mode; end;
                        ESP.Method(mode);
                    end};
                }};
            };
            ESPCustom = {
                {Title = "Players", EN = "Players", TH1 = "ผู้เล่น", VN1 = "Người chơi", Class = "Players", Pointer = "ESP", TextPath = "Players/ShowText", SizePath = "Players/TextSize", ScalePath = "Players/TextScale", ColorPath = "Players/TextColor", DefaultColor = NodeColors.Players, Open = true};
            };
            UI = {
                {Title = "Appearance", EN = "Appearance", TH1 = "รูปลักษณ์ UI", VN1 = "Giao diện UI", Open = true, dat = {
                    {type = "Dropdown", EN = "Theme", EN2 = "Switch UI color theme", TH1 = "ธีม", TH2 = "เปลี่ยนธีมสีของ UI", VN1 = "Chủ đề", VN2 = "Đổi bảng màu giao diện UI", SearchBarEnabled = true, Values = {"Dark", "Light", "Rose", "Plant", "Red", "Indigo", "Sky", "Violet", "Amber", "Emerald", "Midnight", "Crimson", "Monokai Pro", "Cotton Candy", "Rainbow"}, Path = "Theme", Callback = function(themeName)
                        Windy:SetTheme(themeName);
                    end};
                    {type = "Toggle", EN = "Window Transparency", EN2 = "Toggle frosted background transparency", TH1 = "ความโปร่งใสของหน้าต่าง", TH2 = "เปิด/ปิดพื้นหลังหน้าต่างแบบโปร่งแสง", VN1 = "Độ trong suốt cửa sổ", VN2 = "Bật/tắt nền cửa sổ trong suốt", Global = "UITransparency", Path = "Transparent", Callback = function(state)
                        Window:ToggleTransparency(state);
                    end};
                    {type = "Toggle", EN = "Acrylic Blur", EN2 = "Toggle glass DepthOfField blur behind window", TH1 = "เบลอพื้นหลังแบบ Acrylic", TH2 = "เปิด/ปิดเอฟเฟกต์เบลอด้านหลังหน้าต่าง", VN1 = "Làm mờ Acrylic", VN2 = "Bật/tắt hiệu ứng làm mờ kính phía sau cửa sổ", Path = "Acrylic", Callback = function(state)
                        Windy:ToggleAcrylic(state);
                        if state and not Window.Transparent and Windy.ScriptCache.UITransparency then Windy.ScriptCache.UITransparency:Set(true); end;
                    end};
                }};
                {Title = "Indicator HUD", EN = "Indicator HUD", TH1 = "แผงสถานะ Indicator", VN1 = "Bảng trạng thái Indicator", Open = true, dat = {
                    {type = "Toggle", EN = "Show Indicator", EN2 = "Display active toggles & keybind pills on screen", TH1 = "แสดงแผง Indicator", TH2 = "แสดงรายการฟังก์ชันที่เปิดใช้งานและปุ่มลัดบนหน้าจอ", VN1 = "Hiện Indicator", VN2 = "Hiển thị các tính năng đang bật và phím tắt trên màn hình", Path = "IndicatorEnabled", Callback = function(state)
                        Windy:SetIndicatorEnabled(state);
                    end};
                    {type = "Dropdown", EN = "Indicator Position", EN2 = "Corner alignment for the active module list", TH1 = "ตำแหน่ง Indicator", TH2 = "เลือกมุมหน้าจอสำหรับแสดงรายการฟังก์ชัน", VN1 = "Vị trí Indicator", VN2 = "Chọn góc màn hình hiển thị danh sách tính năng", Values = {"TopRight", "TopLeft", "BottomRight", "BottomLeft"}, Path = "IndicatorPosition", Callback = function(pos)
                        Windy:SetIndicatorPosition(pos);
                    end};
                }};
                {Title = "Watermark HUD", EN = "Watermark HUD", TH1 = "ลายน้ำ (Watermark)", VN1 = "Hình mờ (Watermark)", Open = true, dat = {
                    {type = "Toggle", EN = "Show Watermark", EN2 = "Show draggable developer HUD (FPS, Ping, User, Time)", TH1 = "แสดงลายน้ำ", TH2 = "แสดงแถบข้อมูลผู้พัฒนาแบบลากได้ (FPS, Ping, ชื่อ, เวลา)", VN1 = "Hiện Watermark", VN2 = "Hiển thị thanh thông tin có thể kéo (FPS, Ping, Tên, Thời gian)", Path = "WatermarkEnabled", Callback = function(state)
                        Windy:SetWatermarkEnabled(state);
                    end};
                    {type = "Dropdown", EN = "Watermark Position", EN2 = "Corner alignment for the watermark bar", TH1 = "ตำแหน่งลายน้ำ", TH2 = "เลือกมุมสำหรับแสดงแถบลายน้ำ", VN1 = "Vị trí Watermark", VN2 = "Chọn góc hiển thị thanh Watermark", Values = {"TopLeft", "TopRight", "BottomLeft", "BottomRight"}, Path = "WatermarkPosition", Callback = function(pos)
                        Windy:SetWatermarkPosition(pos);
                    end};
                    {type = "Input", EN = "Watermark Title", EN2 = "Custom label displayed on the watermark HUD", TH1 = "ชื่อบนลายน้ำ", TH2 = "ข้อความหลักที่แสดงบนแถบลายน้ำ", VN1 = "Tiêu đề Watermark", VN2 = "Nhãn tùy chỉnh hiển thị trên thanh Watermark", Placeholder = "TTJY Studio", Path = "WatermarkTitle", Callback = function(text)
                        Windy:SetWatermarkTitle(text);
                    end};
                    {type = "Toggle", EN = "Record Mode (Hide Name)", EN2 = "Mask Roblox username on watermark and profile card", TH1 = "โหมดอัดวิดีโอ (ซ่อนชื่อ)", TH2 = "ซ่อนชื่อผู้ใช้ Roblox บนลายน้ำและการ์ดโปรไฟล์", VN1 = "Chế độ quay video (Ẩn tên)", VN2 = "Ẩn tên người dùng Roblox trên Watermark và thẻ hồ sơ", Path = "WatermarkRecordMode", Callback = function(state)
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

