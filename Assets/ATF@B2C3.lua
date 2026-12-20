local Workspace = game:GetService("Workspace");
local Players = game:GetService("Players");
local TeleportService = game:GetService("TeleportService");
local VirtualInputManager = game:GetService("VirtualInputManager");

local selff = Players.LocalPlayer;
local W = Workspace;

local V3 = Vector3.new;
local CF = CFrame.new;
local CFLookAt = CFrame.lookAt;
local fromRGB = Color3.fromRGB;
local twait = task.wait;
local tspawn = task.spawn;
local osclock = os.clock;

local FindFirstChild = game.FindFirstChild;
local GetChildren = game.GetChildren;
local IsA = game.IsA;
local GetAttribute = game.GetAttribute;
local GetPropertyChangedSignal = game.GetPropertyChangedSignal;

local WHITE = fromRGB(255, 255, 255);
local SPAWN_POS = V3(-540, 21, 174);
local S1_CUTSCENE_POS = V3(-40, 45, 178);
local S1_STUCK_DOOR_POS = V3(-73.2, 11.0, -542.6);
local S25_ENTRY_POS = V3(-4152.7, 29.0, -1722.7);
local S25_BOAT_AREA_POS = V3(4240.4, 8.3, -1961.9);
local S3_ENTRY_POS = V3(1001.1, 10.5, -2174.0);
local S4_ENTRY_POS = V3(1463.3, 20.7, 4075.7);
local S45_ENTRY_POS = V3(2085.3, 5.9, 5886.4);
local S5_ENTRY_POS = V3(1602.6, 18.5, -805.7);
local S5_BOSS_POS = V3(3009, 18.5, -416.0);
local S6_SPAWN_CF = CF(-2717.1, 172.5, 8059.8);
local S6_TRIGGER_POS = V3(-2625.2, 172.4, 8020.1);
local S6_RUN_CF = CF(-1600, 245.8, 7806.0);
local LOBBY_PLACE_ID = 6243699076;

local activeToken = 0;

local StopATF = function()
    activeToken += 1;
end;

local StartATF = function(Loader)
    Loader = Loader or {};
    activeToken += 1;
    local runToken = activeToken;

    local Client = Loader.Client;
    local Functions = Loader.Functions;
    local Configs = Loader.Config or Loader.Configs or {};
    local PSG = Loader.PSG or FindFirstChild(selff, "PlayerGui");
    local Tp = Loader.Tp;
    local dist = Loader.dist;
    local getRoot = Loader.getRoot;
    local getHum = Loader.getHum;
    local getChar = Loader.getChar;
    local getBP = Loader.getBP;
    local QueueInfo = Loader.QueueInfo;
    local SetForceFloat = Loader.SetForceFloat;
    local IsRunningFn = Loader.IsRunning;

    local IsActive = function()
        if activeToken ~= runToken then return false; end;
        if IsRunningFn then return IsRunningFn() == true; end;
        return true;
    end;

    local GetChar = function()
        if getChar then return getChar(); end;
        if Client and Client.Char and Client.Char.Parent then return Client.Char; end;
        local char = selff.Character;
        return (char and char.Parent) and char or nil;
    end;

    local GetHRP = function()
        if getRoot then return getRoot(); end;
        if Client and Client.Root and Client.Root.Parent then return Client.Root; end;
        local char = GetChar();
        return char and (FindFirstChild(char, "HumanoidRootPart") or char.PrimaryPart) or nil;
    end;

    local GetHum = function()
        if getHum then return getHum(); end;
        if Client and Client.Hum and Client.Hum.Parent then return Client.Hum; end;
        local char = GetChar();
        return char and FindFirstChild(char, "Humanoid") or nil;
    end;

    local GetDist = function(pos)
        if dist then return dist(pos); end;
        local hrp = GetHRP();
        return hrp and (hrp.Position - pos).Magnitude or 9e9;
    end;

    local Teleport = function(cf, t)
        local hrp = GetHRP();
        if not hrp or not cf then return false; end;
        if Tp then
            Tp(hrp, cf, t);
        else
            hrp.CFrame = cf;
            if t and t > 0 then twait(t); end;
        end;
        return true;
    end;

    local PivotCharacter = function(cf)
        if not cf then return false; end;
        local char = GetChar();
        if char then
            char:PivotTo(cf);
            return true;
        end;
        return Teleport(cf);
    end;

    local WaitChild = function(parent, name, timeout)
        if not parent then return nil; end;
        local startTime = osclock();
        local child = FindFirstChild(parent, name);
        while not child and IsActive() do
            if timeout and (osclock() - startTime) >= timeout then return nil; end;
            twait(0.1);
            if not parent.Parent then return nil; end;
            child = FindFirstChild(parent, name);
        end;
        return IsActive() and child or nil;
    end;

    local WaitPos = function(pos, maxDist, timeout)
        local startTime = osclock();
        while GetDist(pos) > maxDist do
            if not IsActive() then return false; end;
            if timeout and (osclock() - startTime) >= timeout then return false; end;
            twait(0.1);
        end;
        return IsActive();
    end;

    local WaitUnanchored = function()
        while IsActive() do
            local hrp = GetHRP();
            if hrp and not hrp.Anchored then return true; end;
            twait(0.15);
        end;
        return false;
    end;

    local WaitProp = function(obj, prop, targetVal, timeout)
        if not obj then return false; end;
        if obj[prop] == targetVal then return true; end;
        local done = false;
        local conn = GetPropertyChangedSignal(obj, prop):Connect(function()
            if obj[prop] == targetVal then done = true; end;
        end);
        local startTime = osclock();
        while not done and obj[prop] ~= targetVal and IsActive() do
            if timeout and (osclock() - startTime) >= timeout then break; end;
            twait(0.1);
        end;
        if conn then conn:Disconnect(); end;
        return obj[prop] == targetVal and IsActive();
    end;

    local SafeFirePrompt = function(prompt, amount)
        if not prompt or not prompt.Parent or not prompt.Enabled then return false; end;
        fireproximityprompt(prompt, amount or 1);
        return true;
    end;

    local EquipNamedTool = function(toolKey, toolName)
        if Functions and Functions.ToolNow then
            local t = Functions:ToolNow(toolKey);
            if t then return t; end;
        end;
        local char = GetChar();
        if not char then return nil; end;
        local inChar = FindFirstChild(char, toolName);
        if inChar then return inChar; end;
        local bp = (getBP and getBP()) or FindFirstChild(selff, "Backpack");
        local inBP = bp and FindFirstChild(bp, toolName);
        local hum = GetHum();
        if inBP and hum then
            hum:EquipTool(inBP);
            twait(0.2);
            return inBP;
        end;
        return nil;
    end;

    local GetTorchLit = function(torchTool)
        local handle = torchTool and FindFirstChild(torchTool, "Handle");
        local flames = handle and FindFirstChild(handle, "Flames");
        local fire1 = flames and FindFirstChild(flames, "Fire1");
        return fire1 and fire1.Enabled == true or false;
    end;

    local ReturnToLobby = function()
        StopATF();
        if QueueInfo then QueueInfo({J3 = true, ATFPlay = true}); end;
        TeleportService:Teleport(LOBBY_PLACE_ID, selff);
    end;

    local ClearFatherUIs = function(CamScript)
        local h03 = FindFirstChild(PSG, "03_Handler");
        if h03 and h03.Enabled then
            if CamScript then CamScript.Enabled = false; end;
            h03.Enabled = false;
            if CamScript then CamScript.Enabled = true; end;
        end;
        local skillCheck = FindFirstChild(PSG, "03_SkillCheck");
        if skillCheck and skillCheck.Enabled then
            skillCheck.Enabled = false;
        end;
    end;

    local SetFloat = function(val)
        if SetForceFloat then SetForceFloat(val); end;
    end;

    local LoadingTime = (Configs.AFKPlays and Configs.AFKPlays.LoadingTime)
        or (Configs.VIP and Configs.VIP.Auto_Farm_Coins and Configs.VIP.Auto_Farm_Coins.Loading_Time)
        or 0;

    if not PSG then PSG = WaitChild(selff, "PlayerGui"); end;
    if not IsActive() or not PSG then return; end;

    tspawn(function()
        while IsActive() do
            pcall(function()
                if Functions and Functions.FreeYourself then
                    Functions:FreeYourself();
                else
                    local qt = FindFirstChild(PSG, "QuickTime");
                    local grabUI = qt and FindFirstChild(qt, "GrabbedUI");
                    if grabUI and grabUI.Visible then
                        VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.E, false, W);
                        twait(0.03);
                        VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.E, false, W);
                    end;
                end;
            end);
            twait(0.1);
        end;
    end);

    tspawn(function()
        while IsActive() do
            twait(3);
            if not IsActive() then break; end;
            local clientGui = FindFirstChild(PSG, "Client");
            local popups = clientGui and FindFirstChild(clientGui, "Popups");
            local revivePopup = popups and FindFirstChild(popups, "Revive");
            if revivePopup and revivePopup.Visible then
                ReturnToLobby();
                break;
            end;
        end;
    end);

    local clientGui = WaitChild(PSG, "Client");
    local effectsGui = WaitChild(clientGui, "Effects");
    local CutsceneUI = WaitChild(effectsGui, "Cutscene");
    local FadeEffect = WaitChild(effectsGui, "Fade");
    local popupsGui = WaitChild(clientGui, "Popups");
    local DialogueUI = WaitChild(popupsGui, "Dialogue");
    local PlayerScriptsGui = FindFirstChild(PSG, "PlayerScripts");
    local CamScript = PlayerScriptsGui and FindFirstChild(PlayerScriptsGui, "Camera");
    if not IsActive() then return; end;

    if not WaitUnanchored() then return; end;

    if GetDist(SPAWN_POS) <= 251 then
        Functions:B2C3Func("Gozu");
        if not WaitPos(S1_CUTSCENE_POS, 30) then return; end;
        if not WaitProp(CutsceneUI, "Visible", false) then return; end;
    end;
    if not IsActive() then return; end;

    local Section1 = WaitChild(W, "Section1");
    local Puzzle = WaitChild(Section1, "Puzzle");
    local OpenDoor = WaitChild(Puzzle, "OpenDoor");
    local spinModel = WaitChild(Puzzle, "SpinModel");
    local spinTop = WaitChild(spinModel, "Top");
    local spinPrompt = WaitChild(spinModel, "ProximityPrompt");
    if not IsActive() or not spinModel or not spinTop or not spinPrompt then return; end;

    local IsPuzzleDone = function()
        if OpenDoor and GetAttribute(OpenDoor, "Open") == true then return true; end;
        local arm = FindFirstChild(spinModel, "armscare2");
        return not (arm and FindFirstChild(arm, "BeatingHeart"));
    end;

    while IsActive() and not IsPuzzleDone() do
        PivotCharacter(spinTop.CFrame);
        spinPrompt.Enabled = true;
        twait(0.3);
        SafeFirePrompt(spinPrompt, 1);
        twait(0.5);
    end;
    if not IsActive() then return; end;

    local Chase = WaitChild(Section1, "Chase");
    local Pentagram = WaitChild(Chase, "Pentagram");
    local Symbol = WaitChild(Pentagram, "Symbol");
    WaitChild(Chase, "GhostOrb");
    if not IsActive() or not Symbol then return; end;

    twait(1);
    while IsActive() and Symbol.Transparency == 1 do
        pcall(function() Functions:B2C3Func("Heart/TriggerChase", Chase); end);
        twait(0.2);
    end;
    if not IsActive() then return; end;

    Functions:B2C3Func("Heart/Run");
    while IsActive() and (FindFirstChild(Chase, "GrinDemonNMChase") or FindFirstChild(Chase, "GrinDemonChase")) do
        twait(0.3);
    end;
    if not IsActive() then return; end;

    local Maze = WaitChild(Section1, "Maze");
    local grinName = (Functions.GameMode == "Normal") and "GrinDemon" or "GrinDemonNM";
    local GrinDemon = WaitChild(Maze, grinName);
    local GrinDemonHRP = WaitChild(GrinDemon, "HumanoidRootPart");
    local mazeDoors = WaitChild(Maze, "Doors");
    if not IsActive() then return; end;

    local DoorEscape = FindFirstChild(Maze, "DoorEscape");
    while IsActive() and not (DoorEscape and GetAttribute(DoorEscape, "Open") == true) do
        local char = GetChar();
        local bp = (getBP and getBP()) or FindFirstChild(selff, "Backpack");
        local hasTorch = (bp and FindFirstChild(bp, "Torch")) or (char and FindFirstChild(char, "Torch"));

        if not hasTorch then
            pcall(function() Functions:B2C3Func("Maze/Craft"); end);
            twait(0.3);
        else
            local torchTool = EquipNamedTool("Torch", "Torch");
            if not GetTorchLit(torchTool) then
                EquipNamedTool("Torch", "Torch");
                twait(0.2);
                pcall(function() Functions:B2C3Func("Maze/Fire"); end);
                twait(0.3);
            else
                pcall(function()
                    local curGrin = FindFirstChild(Maze, grinName) or GrinDemon;
                    local curHRP = curGrin and (FindFirstChild(curGrin, "HumanoidRootPart") or GrinDemonHRP) or GrinDemonHRP;
                    local hitbox = (curGrin and FindFirstChild(curGrin, "Hitbox")) or curHRP;
                    if hitbox and hitbox.Position.Y > 30 and mazeDoors then
                        local doors = GetChildren(mazeDoors);
                        for i = 1, #doors do
                            local door = doors[i];
                            local main = FindFirstChild(door, "MAIN");
                            local prox = main and FindFirstChild(main, "ProximityPrompt");
                            local isOpen = (GetAttribute(door, "Open") == true) or (prox and prox.ActionText == "Close");
                            if prox and not isOpen and (main.Position - S1_STUCK_DOOR_POS).Magnitude <= 23 then
                                PivotCharacter(main.CFrame);
                                twait(0.2);
                                SafeFirePrompt(prox, 1);
                                twait(0.15);
                            end;
                        end;
                    end;
                end);
                if not IsActive() then break; end;

                pcall(function()
                    if CamScript then CamScript.Enabled = false; end;
                    SetFloat(true);
                    twait(0.1);
                    local cam = W.CurrentCamera;
                    repeat
                        local cChar = GetChar();
                        local hrp = GetHRP();
                        local curGrin = FindFirstChild(Maze, grinName) or GrinDemon;
                        local curHRP = curGrin and (FindFirstChild(curGrin, "HumanoidRootPart") or GrinDemonHRP) or GrinDemonHRP;
                        local hitbox = (curGrin and FindFirstChild(curGrin, "Hitbox")) or curHRP;
                        if cChar and hrp and hitbox then
                            local targetPos = hitbox.Position;
                            local behindPos = targetPos - (hitbox.CFrame.LookVector * 12);
                            local lookCF = CFLookAt(behindPos, targetPos);
                            PivotCharacter(lookCF);
                            local head = FindFirstChild(cChar, "Head");
                            if cam and head then cam.CFrame = CFLookAt(head.Position, targetPos); end;
                            hrp.CFrame = CFLookAt(hrp.Position, targetPos);
                            twait(0.15);
                            local curTorch = FindFirstChild(cChar, "Torch");
                            if curTorch and GetTorchLit(curTorch) then curTorch:Activate(); end;
                        end;
                        twait(0.1);
                        local checkChar = GetChar();
                        torchTool = checkChar and FindFirstChild(checkChar, "Torch");
                    until not IsActive() or not torchTool or not GetTorchLit(torchTool);
                end);
                SetFloat("None");
                if CamScript then CamScript.Enabled = true; end;
            end;
        end;
        DoorEscape = FindFirstChild(Maze, "DoorEscape");
        twait(0.2);
    end;
    if not IsActive() then return; end;

    Functions:B2C3Func("Maze/Escape");
    Functions:B2C3Func("Bell/Zone");

    while IsActive() do
        if EquipNamedTool("BoneSword", "Bone Sword") then break; end;
        twait(0.2);
    end;
    if not IsActive() then return; end;

    twait(1);
    Functions:B2C3Func("Bell/Flys");
    if not IsActive() then return; end;

    local Section2 = WaitChild(W, "Section2");
    local S2Monster = WaitChild(Section2, "Monster");
    local Dodomeki = WaitChild(S2Monster, "Dodomeki");
    local DodoHead = WaitChild(Dodomeki, "Head");
    if not IsActive() or not DodoHead then return; end;
    local InitialDodoCF = DodoHead.CFrame;

    Functions:B2C3Func("Bell/Auto");
    if not IsActive() then return; end;

    while IsActive() and not DialogueUI.Visible do
        PivotCharacter(InitialDodoCF);
        twait(0.2);
    end;
    while IsActive() and DialogueUI.Visible do
        PivotCharacter(InitialDodoCF);
        twait(0.2);
    end;

    while IsActive() and GetDist(S25_ENTRY_POS) > 200 do
        pcall(function() Functions:B2C3Func("Bell/Puzzle"); end);
        twait(0.5);
    end;
    if not IsActive() then return; end;

    twait(1);
    if not WaitProp(CutsceneUI, "Visible", false) then return; end;
    if not WaitUnanchored() then return; end;

    Functions:B2C3Func("Bell/Run");

    local s25 = WaitChild(W, "Section2.5", 10);
    local chaseSeq = s25 and WaitChild(s25, "ChaseSequence", 10);
    local endChase = chaseSeq and WaitChild(chaseSeq, "EndChase", 10);
    local retryTime = 0;
    while IsActive() and GetDist(S25_BOAT_AREA_POS) > 60 and retryTime < 8 do
        if endChase then PivotCharacter(endChase.CFrame); end;
        twait(0.5);
        retryTime += 0.5;
    end;
    if not IsActive() then return; end;

    if not WaitUnanchored() then return; end;
    if not WaitPos(S25_BOAT_AREA_POS, 60) then return; end;

    twait(10 + LoadingTime);
    if not IsActive() then return; end;

    Functions:B2C3Func("Enzukai/Enter");

    local enzukaiDone = false;
    tspawn(function()
        while IsActive() and not enzukaiDone do
            twait(1);
            local ok, res = pcall(function() return Functions:B2C3Func("Enzukai/Auto"); end);
            if ok and res then enzukaiDone = true; break; end;
        end;
    end);

    if not WaitPos(S3_ENTRY_POS, 200) then return; end;
    enzukaiDone = true;
    if not WaitUnanchored() then return; end;
    ClearFatherUIs(CamScript);

    local Section3 = WaitChild(W, "Section3");
    local S3Jumpscare = Section3 and WaitChild(Section3, "Jumpscare", 5);
    local senzai = S3Jumpscare and WaitChild(S3Jumpscare, "senzai", 5);
    if senzai then WaitChild(senzai, "Trigger", 5); end;
    if Section3 then WaitChild(Section3, "GameStart", 5); end;
    if not IsActive() then return; end;

    local Section35 = WaitChild(W, "Section3.5");
    local GhostTrain = WaitChild(Section35, "GhostTrain");
    local MonsterTrain = WaitChild(GhostTrain, "MonsterTrain");
    if not IsActive() or not MonsterTrain then return; end;

    while IsActive() and not FindFirstChild(GhostTrain, "TrainTrigger") do
        ClearFatherUIs(CamScript);
        PivotCharacter(MonsterTrain:GetPivot());
        twait(0.1);
    end;
    if not IsActive() then return; end;

    local teleStart = WaitChild(GhostTrain, "TeleportStart");
    while IsActive() and teleStart and not FindFirstChild(GhostTrain, "TeleportEnd") do
        ClearFatherUIs(CamScript);
        Functions:B2C3Func("Train");
        twait(0.2);
        PivotCharacter(teleStart.CFrame);
        twait(0.5);
    end;
    if not IsActive() then return; end;

    if not WaitPos(S4_ENTRY_POS, 100) then return; end;
    if not WaitUnanchored() then return; end;
    ClearFatherUIs(CamScript);

    local Section4 = WaitChild(W, "Section4");
    if not IsActive() or not Section4 then return; end;

    local s4Door = nil;
    while IsActive() do
        s4Door = FindFirstChild(Section4, "Door");
        local doorPrompt = s4Door and FindFirstChild(s4Door, "Prompt");
        if doorPrompt and doorPrompt.Enabled then break; end;
        pcall(function()
            local proxPart = Section4.Map.BabyFaceNPC.ProxPart;
            local ch = GetChildren(proxPart);
            for i = 1, #ch do
                local v = ch[i];
                if IsA(v, "ProximityPrompt") and v.Enabled then
                    Teleport(v.Parent.CFrame, 0.3);
                    SafeFirePrompt(v, 1);
                    break;
                end;
            end;
            twait(0.1);
            Functions:B2C3Func("Larves");
        end);
        twait(0.3);
    end;
    if not IsActive() or not s4Door then return; end;

    twait(6 + LoadingTime * 0.5);
    if not IsActive() then return; end;
    PivotCharacter(s4Door.CFrame);
    twait(0.3);
    SafeFirePrompt(FindFirstChild(s4Door, "Prompt"), 1);

    if not WaitPos(S45_ENTRY_POS, 100) then return; end;
    if not WaitUnanchored() then return; end;

    twait(LoadingTime);
    local Section45 = WaitChild(W, "Section4.5");
    local mudTp = Section45 and WaitChild(Section45, "TeleportToSection5", 5);
    if not mudTp then
        SetFloat(true);
        Teleport(CF(2384.36, -50, 6115.16), 0.5);
        SetFloat("None");
        mudTp = Section45 and WaitChild(Section45, "TeleportToSection5");
    end;
    twait(LoadingTime);
    while IsActive() and GetDist(S5_ENTRY_POS) > 100 do
        Functions:B2C3Func("Mud");
        twait(0.5);
    end;
    twait(LoadingTime + 3);
    if not IsActive() then return; end;

    local Section5 = WaitChild(W, "Section5");
    local ISPY = WaitChild(Section5, "ISPY");
    local Houses = WaitChild(ISPY, "Houses");
    local S5Gui = WaitChild(PSG, "Section5");
    local S5Text = WaitChild(S5Gui, "TextLabel");
    if not IsActive() or not Houses or not S5Text then return; end;

    local RunISPYHouse = function(houseName)
        if not IsActive() then return; end;
        Functions.OneRunHouseClicked = {};
        local house = WaitChild(Houses, houseName);
        local playerNpc = WaitChild(house, "Player");
        local hrp = WaitChild(playerNpc, "HumanoidRootPart");
        local prox = WaitChild(hrp, "ProximityPrompt");
        if not IsActive() or not prox then return; end;

        PivotCharacter(hrp.CFrame);
        twait(0.5);
        SafeFirePrompt(prox, 1);
        twait(2);

        while IsActive() and not S5Text.Visible do
            PivotCharacter(hrp.CFrame);
            SafeFirePrompt(prox, 1);
            twait(0.5);
        end;
        twait(0.3);

        while IsActive() and S5Text.Visible do
            pcall(function() Functions:B2C3Func("Yurei/Click"); end);
            twait(0.3);
        end;
        twait(0.7);
    end;

    RunISPYHouse("House2");
    RunISPYHouse("House3");
    RunISPYHouse("House4");
    if not IsActive() then return; end;

    local BossFightUI = WaitChild(PSG, "BossFight");
    while IsActive() and not BossFightUI.Enabled do twait(0.1); end;
    if not WaitPos(S5_BOSS_POS, 200) then return; end;
    if not WaitUnanchored() then return; end;

    Functions:B2C3Func("Boss/TpSafe");

    local S5Boss = WaitChild(Section5, "Boss");
    local MonsterFolder = WaitChild(S5Boss, "MonsterFolder");
    local yureiName = (Functions.GameMode == "Normal") and "Yurei" or "YureiNM";
    local YureiBoss = WaitChild(MonsterFolder, yureiName);
    local YureiBody = WaitChild(YureiBoss, "Body");
    if not IsActive() or not YureiBody then return; end;

    SetFloat(true);
    while IsActive() and BossFightUI.Enabled do
        pcall(function()
            local char = GetChar();
            local bp = (getBP and getBP()) or FindFirstChild(selff, "Backpack");
            local katanaTool = (bp and FindFirstChild(bp, "Katana")) or (char and FindFirstChild(char, "Katana"));
            if not katanaTool then
                if CamScript then CamScript.Enabled = true; end;
                Functions:B2C3Func("Boss/Katanas");
            else
                Functions.Katana = katanaTool;
                if Functions:ToolNow("Katana") then
                    SetFloat(true);
                    if CamScript then CamScript.Enabled = false; end;
                    PivotCharacter(YureiBody.CFrame * CF(0, -40, 0));
                    local cam = W.CurrentCamera;
                    local head = char and FindFirstChild(char, "Head");
                    if cam and head then cam.CFrame = CFLookAt(head.Position, YureiBody.Position); end;
                    twait(0.2);
                    Functions:ToolActive("Katana");
                end;
            end;
        end);
        twait(0.2);
    end;
    Functions:B2C3Func("Boss/TpSafe");
    if CamScript then CamScript.Enabled = true; end;
    twait(0.2);
    SetFloat("None");
    if not IsActive() then return; end;

    local deathAnim = WaitChild(S5Boss, "DeathAnimation");
    local treePortal = WaitChild(deathAnim, "TreePortal");
    local portalPart = WaitChild(treePortal, "Part");
    local portalPrompt = WaitChild(portalPart, "ProximityPrompt");
    if not IsActive() or not portalPrompt then return; end;

    while IsActive() and not (portalPrompt.Enabled and portalPart.Position.Y >= 14) do
        twait(0.1);
    end;
    if not IsActive() then return; end;

    PivotCharacter(portalPart.CFrame);
    twait(5);
    SafeFirePrompt(portalPrompt, 1);

    if not WaitPos(S6_SPAWN_CF.Position, 500) then return; end;
    if not WaitUnanchored() then return; end;

    twait(LoadingTime);
    if not IsActive() then return; end;
    Teleport(S6_SPAWN_CF);

    local Section6 = WaitChild(W, "Section6");
    local triggerCutscene = Section6 and WaitChild(Section6, "TriggerCutscene", 10);
    if not IsActive() then return; end;
    if triggerCutscene then
        PivotCharacter(triggerCutscene.CFrame);
        twait(0.5);
    end;
    if CutsceneUI.Visible and not WaitProp(CutsceneUI, "Visible", false) then return; end;
    if not WaitUnanchored() then return; end;
    if not WaitPos(S6_TRIGGER_POS, 40) then return; end;
    if CutsceneUI.Visible and not WaitProp(CutsceneUI, "Visible", false) then return; end;
    if not WaitUnanchored() then return; end;

    SetFloat(true);
    for _ = 1, 20 do
        if not IsActive() or FadeEffect.BackgroundColor3 == WHITE then break; end;
        pcall(function() Teleport(S6_RUN_CF, 0.3); end);
    end;
    while IsActive() and FadeEffect.BackgroundColor3 ~= WHITE do
        pcall(function() Functions:B2C3Func("Hell/Run"); end);
        twait(0.25);
    end;
    SetFloat("None");
    if not IsActive() then return; end;

    twait(20);
    if IsActive() then ReturnToLobby(); end;
end;

return {
    Version = "TTJYStudioERA@ATFB2C3#1.2";
    Function = function()
        return {
            Start = StartATF;
            Stop = StopATF;
        };
    end;
};
