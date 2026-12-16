local GG = GG; if not GG then return game:GetService("Players").LocalPlayer:Kick("TTJY_IDGG"); end;

local HTTPSBASE = "https://";
local FOLBASE = "TTJYStudio/";
local GITBASE2 = "raw.githubusercontent.com/RealTTJY/TTJYHub/refs/heads/main/";

local SetStreamerMode = GG.SetStreamerMode;
local LoadWithVersion = GG.LoadWithVersion;
local emptyfunction = function() end;
local Config = GG.Configs;
local QUEUE_INFO = GG.QUEUE_INFO or {};

local str = string;
local tble = table;
local twait = task.wait;
local tspawn = task.spawn;
local tdefer = task.defer;
local tdelay = task.delay;
local tsort = tble.sort;
local tinsert = tble.insert;
local tfind = tble.find;
local tclear = tble.clear;
local tunpack = tble.unpack;
local mclamp = math.clamp;
local mrandom = math.random;
local osclock = os.clock;
local Instancen = Instance.new;
local V3 = Vector3.new;
local CF = CFrame.new;
local fromRGB = Color3.fromRGB;
local TwInfo = TweenInfo.new;
local LinearStyle = Enum.EasingStyle.Linear;
local OutDir = Enum.EasingDirection.Out;
local PERSISTENT = Enum.ModelStreamingMode.Persistent;

local HttpService = game:GetService("HttpService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local Stats = game:GetService("Stats");
local TeleportService = game:GetService("TeleportService");
local TextChatService = game:GetService("TextChatService");
local TweenService = game:GetService("TweenService");
local VirtualInputManager = game:GetService("VirtualInputManager");
local Workspace = game:GetService("Workspace");

local IsA = game.IsA;
local GetPivot = Workspace.GetPivot;
local GetChildren = game.GetChildren;
local GetDescendants = game.GetDescendants;
local GetAttribute = game.GetAttribute;
local WaitForChild = game.WaitForChild;
local FindFirstChild = game.FindFirstChild;
local PropChangeSignal = game.GetPropertyChangedSignal;
local FindFirstChildOfClass = game.FindFirstChildOfClass;
local FindFirstChildWhichIsA = game.FindFirstChildWhichIsA;
local GetAttributeChangedSignal = game.GetAttributeChangedSignal;

local VEC2 = V3(2, 2, 2);
local VEC10 = V3(10, 10, 10);
local RED = fromRGB(255, 0, 0);
local BLUE = fromRGB(0, 0, 255);
local GREEN = fromRGB(0, 255, 0);
local YELLOW = fromRGB(255, 255, 0);
local WHITE = fromRGB(255, 255, 255);
local PURPLE = fromRGB(77, 23, 129);
local DIM0010 = UDim2.new(0, 0, 1, 0);
local EMPTY_OBJECT = {Parent = nil, SeatPart = nil};
local FLOAT_OFFSET = CF(0, -3.1, 0);
local HUGE99 = 9e9;

local PlaceId = game.PlaceId;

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

local ScriptData = {
    Sections = {
        B1C1 = {
            [1] = (PlaceId == 6296321810 or PlaceId == 6479231833) and { i = "Map1", dat = {
                [1] = { i = "Spawn", C = CF(269.3022155761719, 3, -1.3705496788024902) };
                [2] = { i = "Jigoku", C = CF(316.1304626464844, 3.2333202362060547, 316.0523681640625) };
                [3] = { i = "Key 1", C = CF(670.4268798828125, 3.049999713897705, 484.9584655761719) };
                [4] = { i = "Key 2", C = CF(860.452880859375, 3.1949996948242188, 219.03762817382812) };
                [5] = { i = "Entrance Maze", C = CF(3164.7529296875, 37.40338134765625, -1586.5648193359375) };
                [6] = { i = "Key 3", C = CF(3317.523681640625, 37.64610290527344, -1764.0106201171875) };
                [7] = { i = "Exit Maze", C = CF(3416.580322265625, 37.646121978759766, -1538.938720703125) };
            }} or {};
            [2] = (PlaceId == 6301638949 or PlaceId == 6480994221) and { i = "Map2", dat = {
                [1] = { i = "Spawn", C = CF(284.4999084472656, 73.06249237060547, 101.47504425048828) };
                [2] = { i = "Cave House", C = CF(32.434173583984375, 94.35484313964844, -1233.511962890625) };
                [3] = { i = "Entrance Main House", C = CF(-112.36238861083984, 91.99998474121094, -2021.73974609375) };
                [4] = { i = "Spawn Hotel", C = CF(-268.7034606933594, 91.63571166992188, -3243.083251953125) };
                [5] = { i = "Spawn Hotel 2nd Floor", C = CF(-248.93421936035156, 128.62155151367188, -2547.898193359375) };
                [6] = { i = "Spawn Hotel 3rd Floor", C = CF(237.497314453125, 199.52268981933594, -2568.7646484375) };
                [7] = { i = "Exit Hotel", C = CF(1274.949951171875, 199.5399932861328, -2537.929931640625) };
                [8] = { i = "Spawn Outside Hotel", C = CF(2139.439453125, 257.1267395019531, -2504.615966796875) };
                [9] = { i = "Chapter 2 Entrance Gate", C = CF(2138.8232421875, 257.12353515625, -2742.88427734375) };
            }} or {};
        };
        B1C2 = {
            [1] = { i = "Map1", dat = {
                [1] = { i = "Spawn", C = CF(31.30192756652832, 14.765870094299316, -50.99848937988281) };
                [2] = { i = "Key 1", C = CF(146.7581329345703, 26.52265739440918, -429.7537841796875) };
                [3] = { i = "Lever Room", C = CF(136.9575653076172, 14.773530006408691, -340.3115234375) };
                [4] = { i = "Exit Hallway", C = CF(196.88290405273438, 26.39544677734375, -703.8648071289062) };
                [5] = { i = "Exit Samurai", C = CF(234.37767028808594, 51.09593200683594, -1297.229736328125) };
                [6] = { i = "Butterfly 1", C = CF(234.37767028808594, 51.09593200683594, -1297.229736328125) };
                [7] = { i = "Butterfly 2", C = CF(220.61093139648438, 52.18296813964844, -1644.1612548828125) };
            }};
            [2] = { i = "Map2", dat = {
                [1] = { i = "Spawn", C = CF(400.1822814941406, -47.07728958129883, 909.1865234375) };
                [2] = { i = "Butterfly Outside", C = CF(431.97601318359375, 60.81093215942383, 380.8719787597656) };
                [3] = { i = "Key", C = CF(161.5194091796875, 101.88359069824219, -562.4013671875) };
                [4] = { i = "Butterfly Inside", C = CF(258.27105712890625, 94.61199188232422, -848.0752563476562) };
                [5] = { i = "Exit Door", C = CF(235.35060119628906, 101.9432373046875, -551.535888671875) };
            }};
            [3] = { i = "Map3", dat = {
                [1] = { i = "Spawn", C = CF(-96.32198333740234, 75.3413314819336, -22.335594177246094) };
                [2] = { i = "Butterfly", C = CF(671.8909912109375, 78.17596435546875, -115.32154083251953) };
                [3] = { i = "Exit", C = CF(827.9335327148438, 75.3413314819336, -352.0482482910156) };
            }};
        };
        B1C3 = {
            [1] = { i = "Map1", dat = {
                [1] = { i = "Spawn", C = CF(1112.6671142578125, 83.19374084472656, -359.1717834472656) };
                [2] = { i = "Cave Spawn", C = CF(1899.2449951171875, 4.8473639488220215, 281.3607177734375) };
                [3] = { i = "Kaito Entrance", C = CF(2047.682861328125, -0.4862976670265198, 561.9852294921875) };
                [4] = { i = "Kaito Exit", C = CF(2314.2900390625, 5.150242328643799, 818.3004760742188) };
                [5] = { i = "Hand Entrance", C = CF(2408.81396484375, -23.031116485595703, 1459.683837890625) };
                [6] = { i = "Hand Exit", C = CF(2413.467529296875, -23.03111457824707, 1816.749267578125) };
            }};
            [2] = { i = "Map2", dat = {
                [1] = { i = "Spawn", C = CF(39.31187057495117, 36.4764518737793, 84.27843475341797) };
                [2] = { i = "Blade", C = CF(79.64765930175781, 36.359718322753906, 87.4922866821289) };
                [3] = { i = "Butterfly", C = CF(128.96363830566406, 36.35921859741211, 98.9471435546875) };
                [4] = { i = "Rose", C = CF(322.61297607421875, 37.51033401489258, 78.7746810913086) };
                [5] = { i = "Bell Safe Spot", C = CF(210.59703063964844, 31.717370986938477, 407.951416015625) };
            }};
        };
    };
};

return {
    Version = "TTJYStudioERA@2294168059#1.3";
    Function = function(...)
        local CoruLib = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "APIs/Coru.lua", "Coru.lua", "TTJYStudioERA@Coru#1.1");
        local ClientLib = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "APIs/Client.lua", "Client.lua", "TTJYStudioERA@Client#1.1");
        local ESPLib = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "APIs/ESP.lua", "ESP.lua", "TTJYStudioERA@ESP#1.0");
        local WindyLib = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "UILibrary/Windy.lua", "Windy.lua", "Windy1.7.0");
        local PaintingsLib = (PlaceId == 96354063422506) and LoadWithVersion(HTTPSBASE .. GITBASE2 .. "Assets/Paintings.lua", "Paintings.lua", "TTJYStudioERA@Paintings#1.0") or nil;
        local ATFB2C3Lib = (PlaceId == 15962819441) and LoadWithVersion(HTTPSBASE .. GITBASE2 .. "Assets/ATF@B2C3.lua", "ATF@B2C3.lua", "TTJYStudioERA@ATFB2C3#1.1") or nil;

        local CoruTask = CoruLib();
        local Client = ClientLib({Config = Config, CoruTask = CoruTask});
        local ESP = ESPLib({Config = Config, Method = Config.Loader and Config.Loader.ESPMode});
        local Windy, Window, CurrentConfig = nil, nil, "DefaultUniversal";
        local PaintingsData = PaintingsLib and PaintingsLib() or nil;
        local ATFB2C3Data = ATFB2C3Lib and ATFB2C3Lib() or nil;

        GG.ESPF_ChangeMode = ESP.Method;

        local SetTargetConfig = function(name)
            name = str.gsub(tostring(name or ""), "[/\\]", "");
            name = str.gsub(name, "%.json$", "");
            if name == "" then name = "DefaultUniversal"; end;
            CurrentConfig = name;
            if Window and Window.SetConfigName then
                Window:SetConfigName(FOLBASE .. "Configs/" .. CurrentConfig);
            end;
        end;
        local RefreshConfigs = function(clearSelection)
            local files = GetFiles("Configs");
            local drp = Windy and Windy.ScriptCache and Windy.ScriptCache.ConfigList;
            if drp then
                drp.Values = files;
                if clearSelection then drp:Select(nil); else drp:Refresh(files); end;
            end;
            return files;
        end;

        local selff = Client.Player;
        local PSG = selff.PlayerGui;
        local PSS = WaitForChild(selff, "PlayerScripts", HUGE99);
        local DataPing = Stats.Network.ServerStatsItem["Data Ping"];
        local VOIDPART = Instancen("Part");

        local ForceFloat = "None";
        local CAMERAOBJECT = EMPTY_OBJECT;
        local GameAI, GameAI2 = nil, nil;
        local ESPPropSignals = setmetatable({}, {__mode = "k"});
        local ArgsCraft = {[1] = 0, [2] = {["__args"] = {}, ["__tree"] = {[1] = "CraftingService", [2] = "Interact"}, ["__callType"] = 0}};

        local Chapter = if PlaceId == 6296321810 or PlaceId == 6479231833 or PlaceId == 6301638949 or PlaceId == 6480994221 then "B1C1"
            elseif PlaceId == 6373539583 or PlaceId == 6485055338 or PlaceId == 6406571212 or PlaceId == 6485055836 or PlaceId == 6425178683 or PlaceId == 6485056556 then "B1C2"
            elseif PlaceId == 6472459099 or PlaceId == 6688734180 or PlaceId == 6682163754 or PlaceId == 6688734313 or PlaceId == 6682164423 or PlaceId == 6688734395 then "B1C3"
            elseif PlaceId == 7251865082 or PlaceId == 7265396387 or PlaceId == 7251866503 or PlaceId == 7265396805 or PlaceId == 7251867155 or PlaceId == 7265397072 or PlaceId == 7251867574 or PlaceId == 7265397848 then "B1C4"
            elseif PlaceId == 8056702588 then "B2C1"
            elseif PlaceId == 13489800654 then "B2C2"
            elseif PlaceId == 15962819441 then "B2C3"
            elseif PlaceId == 96354063422506 then "B2C4"
            elseif PlaceId == 128715637193371 or PlaceId == 91058462594174 then "B3C1"
            elseif PlaceId == 7618863566 then "Jigoku"
            elseif PlaceId == 7068738088 or PlaceId == 7068951438 or PlaceId == 7068739000 or PlaceId == 7068951914 or PlaceId == 7068740106 or PlaceId == 7068952294 then "WitchTrial"
            elseif PlaceId == 7633631103 or PlaceId == 7633631351 or PlaceId == 7633631511 then "HalloweenTrial"
            elseif PlaceId == 8311299084 then "ChristmasTrial"
            elseif PlaceId == 11126398230 then "NMCS"
            elseif PlaceId == 16750505007 then "Ken"
            elseif PlaceId == 6243699076 then "Lobby"
            elseif PlaceId == 7068737459 then "GLobby"
            else nil;

        local notify = function(title, content, icon, duration)
            if Windy and Windy.Notify then
                Windy:Notify({
                    Title = title,
                    Content = tostring(content),
                    Icon = icon or "bell",
                    Duration = duration or 3,
                });
            end;
        end;

        local getRoot = function()
            return Client.Root and Client.Root.Parent and Client.Root or nil;
        end;
        local getHum = function()
            return Client.Hum and Client.Hum.Parent and Client.Hum or nil;
        end;
        local getChar = function()
            return Client.Char and Client.Char.Parent and Client.Char or nil;
        end;
        local getBP = function()
            return selff.Backpack or EMPTY_OBJECT;
        end;
        local dist = function(pos)
            local root = getRoot();
            if not root then return HUGE99; end;
            return (root.Position - pos).Magnitude;
        end;
        local distOf = function(a, b, maxDist)
            if not (a and a.Parent and b and b.Parent) then return false; end;
            local d = (a.Position - b.Position).Magnitude;
            return maxDist and (d <= maxDist) or false;
        end;
        local Tp = function(part, cf, waitTime)
            local target = part and part.Parent and part or getRoot();
            if not target or not cf then return; end;
            target.CFrame = cf;
            if waitTime and waitTime > 0 then twait(waitTime); end;
        end;
        local Tween = function(opts)
            local primary = opts and opts.primary or getRoot();
            local goal = opts and opts.goal;
            if not (primary and primary.Parent and goal) then return; end;
            local info = opts.info or TwInfo(1.5, LinearStyle, OutDir);
            local tw = TweenService:Create(primary, info, goal);
            tw:Play();
            tw.Completed:Wait();
        end;
        local Anchored = function(part, state)
            local target = part and part.Parent and part or getRoot();
            if target then target.Anchored = state; end;
        end;
        local HumanoidEquip = function(hum, tool)
            local h = hum and hum.Parent and hum or getHum();
            if h and tool and tool.Parent then
                h:EquipTool(tool);
            end;
        end;

        local QueueOnTp = queue_on_teleport or queueonteleport or queue_on_tp or queueontp or (syn and syn.queue_on_teleport);
        local LOADER_URL = str.format("%q", HTTPSBASE .. GITBASE2 .. "APIs/Internal.lua");
        local LAST_QUEUE_CHUNK = nil;
        local QueueInfo = function(flags)
            if not QueueOnTp then return; end;
            local sens = Config.Loader and Config.Loader.SensitivePackage;
            if sens and sens.AllowQueue == false then return; end;
            local q = (type(flags) == "table") and flags or QUEUE_INFO;
            local okCfg, encCfg = pcall(HttpService.JSONEncode, HttpService, Config);
            local okQ, encQ = pcall(HttpService.JSONEncode, HttpService, q);
            local hasCfg = okCfg and type(encCfg) == "string";
            local hasQ = okQ and type(encQ) == "string";
            local chunk = "if not game:IsLoaded() then game.Loaded:Wait(); end;\n"
                .. "local _G2 = (getgenv and getgenv()) or _G or shared;\n"
                .. "if _G2._TTJY_Q then return; end; _G2._TTJY_Q = true;\n"
                .. ((hasCfg or hasQ) and "local _HS = game:GetService(\"HttpService\");\n" or "")
                .. (hasCfg and ("local _oc, _dc = pcall(_HS.JSONDecode, _HS, " .. str.format("%q", encCfg) .. "); if _oc then _G2.Configs = _dc; end;\n") or "")
                .. (hasQ and ("local _oq, _dq = pcall(_HS.JSONDecode, _HS, " .. str.format("%q", encQ) .. "); if _oq then _G2.QUEUE_INFO = _dq; end;\n") or "")
                .. "loadstring(game:HttpGet(" .. LOADER_URL .. "))();";
            if chunk == LAST_QUEUE_CHUNK then return; end;
            LAST_QUEUE_CHUNK = chunk;
            pcall(QueueOnTp, chunk);
        end;

        local Functions = {
            Paints = PaintingsData and PaintingsData.Paints or nil;
            PaintPoses = PaintingsData and PaintingsData.Poses or nil;
            ATFB2C3 = ATFB2C3Data and ATFB2C3Data.Start or nil;
            ATFB2C3Stop = ATFB2C3Data and ATFB2C3Data.Stop or nil;
        };

        Functions.SKey = function(_, key)
            return VirtualInputManager:SendKeyEvent(true, key, false, Workspace);
        end;
        Functions.OKey = function(_, key)
            return VirtualInputManager:SendKeyEvent(false, key, false, Workspace);
        end;
        Functions.CKey = function(self, _, key, holdTime, afterTime)
            self:SKey(key);
            twait(holdTime or 0);
            self:OKey(key);
            twait(afterTime or 0);
        end;
        Functions.GetPing = function()
            return DataPing:GetValue() / 1000;
        end;
        Functions.GameValidate = function(self)
            local char = getChar();
            local bp = getBP();
            if PlaceId == 6243699076 and char then
                WaitForChild(char, "AntiFly", HUGE99).Enabled = false;
            end;
            if Chapter == "B1C4" or Chapter == "WitchTrial" then
                WaitForChild(PSS, "Anti-Fly", HUGE99).Enabled = false;
                WaitForChild(PSS, "Anti-Speed", HUGE99).Enabled = false;
            end;
            if PlaceId == 7251867574 or PlaceId == 7265397848 then
                local Katana = FindFirstChild(bp, "Katana") or (char and FindFirstChild(char, "Katana"));
                if not Katana then Katana = WaitForChild(bp, "Katana", HUGE99); end;
                self.Katana = Katana;
            end;
            if Chapter == "B2C3" then
                local GrabbedUI = WaitForChild(PSG, "QuickTime", HUGE99);
                local BoneSword = FindFirstChild(bp, "Bone Sword") or (char and FindFirstChild(char, "Bone Sword"));
                if not BoneSword then
                    tdefer(function() self.BoneSword = WaitForChild(bp, "Bone Sword", HUGE99); end);
                else
                    self.BoneSword = BoneSword;
                end;
                self.GrabbedUI = FindFirstChild(GrabbedUI, "GrabbedUI");
            end;
            if Chapter == "B2C4" then
                local GrabbedUI = FindFirstChild(PSG, "QuickTime");
                local Bow = FindFirstChild(bp, "SpiritBow") or (char and FindFirstChild(char, "SpiritBow"));
                if not Bow then
                    tdefer(function() self.Bow = WaitForChild(bp, "SpiritBow", HUGE99); end);
                else
                    self.Bow = Bow;
                end;
                self.GrabbedUI = GrabbedUI and FindFirstChild(GrabbedUI, "GrabbedUI") or nil;
            end;
            if Chapter == "B3C1" then
                local Gun = FindFirstChild(bp, "Gun") or (char and FindFirstChild(char, "Gun"));
                if not Gun then
                    tdefer(function() self.Gun = WaitForChild(bp, "Gun", HUGE99); end);
                else
                    self.Gun = Gun;
                end;
            end;
            if self.AlreadyInit then return; end;
            self.AlreadyInit = true;
            if Chapter == "B2C1" or Chapter == "B2C2" then
                local DynamicControl, GCs = nil, getgc(true);
                repeat
                    for i = 1, #GCs do
                        local v = GCs[i];
                        if type(v) == "function" then
                            if debug.info(v, "n") == "DynamicControl" then
                                DynamicControl = v;
                                break;
                            end;
                        elseif type(v) == "table" and rawget(v, "TakeOver") then
                            self.TakeOver = v;
                        end;
                    end;
                    if not DynamicControl then GCs = getgc(true); end;
                    twait(2);
                until self.TakeOver and DynamicControl;
                local UPs = getupvalues(DynamicControl);
                for i = 1, #UPs do
                    local f1 = UPs[i];
                    if type(f1) == "function" then
                        local UPs2 = getupvalues(f1);
                        for i2 = 1, #UPs2 do
                            local v = UPs2[i2];
                            if type(v) == "table" and (v.Interactable or v.Safe) then
                                self.u18 = v;
                                break;
                            end;
                        end;
                    end;
                end;
            elseif Chapter == "B2C3" then
                local GamemodeMode = GetAttribute(Workspace, "GamemodeMode");
                if not GamemodeMode then
                    GetAttributeChangedSignal(Workspace, "GamemodeMode"):Once(function()
                        self.GameMode = GetAttribute(Workspace, "GamemodeMode");
                    end);
                end;
                self.GameMode = GamemodeMode;
                self.OneRunHouseClicked = {};
            elseif Chapter == "B2C4" then
                self.AnsweredMother = {
                    ["cult name?"] = "Kiiroibara Cult";
                    ["I bloom"] = "Cherry Blossom";
                    ["Four I shaped in shadows direâ€”"] = "Evil God";
                    ["pink"] = " Hiachi Masashige";
                    ["quietly"] = "Torii Gate";
                    ["pathetic"] = "Me";
                    ["in ink"] = "A brush";
                    ["Flames"] = "Enzukai";
                    ["guard"] = "A komainu";
                };
                tspawn(function()
                    local Section4 = WaitForChild(Workspace, "Section4", HUGE99);
                    tspawn(function() self.Tsukiya2 = WaitForChild(WaitForChild(Section4, "Monster4", HUGE99), "Tsukiya2", HUGE99); end);
                    tspawn(function() self.Tenome2 = WaitForChild(WaitForChild(Section4, "Monster3", HUGE99), "Tenome2", HUGE99); end);
                    tspawn(function() self.Rin2 = WaitForChild(WaitForChild(Section4, "Monster2", HUGE99), "Rin2", HUGE99); end);
                end);
            end;
        end;
        Functions.FreeCam = function(self, isFree)
            local cam = Workspace.CurrentCamera;
            if self.TakeOver then self.TakeOver:TakeOver(not isFree); end;
            if Chapter == "B2C1" and isFree and cam then
                cam.CameraType = Enum.CameraType.Scriptable;
            end;
        end;
        Functions.FreeYourself = function(self)
            if not self.GrabbedUI or not self.GrabbedUI.Visible then return; end;
            self:CKey(VirtualInputManager, Enum.KeyCode.E, 0.03);
        end;
        Functions.FirePrompt = function(self, args)
            local Prompt = args.Prompt;
            local EndAt = args.EndAt;
            local LookAt = args.LookAt;
            if not Prompt then return; end;
            local Max = Prompt.MaxActivationDistance;
            Prompt.MaxActivationDistance = 250;
            Prompt.RequiresLineOfSight = false;
            local cam = Workspace.CurrentCamera;
            self:FreeCam(true);
            if cam then cam.CFrame = CF(EndAt.Position, LookAt); end;
            Tp(getRoot(), EndAt, 0.3);
            Prompt:InputHoldBegin();
            RunService.RenderStepped:Wait();
            Tp(getRoot(), args.Safe);
            tdelay(Prompt.HoldDuration - 0.2, function() Tp(getRoot(), EndAt); end);
            twait(Prompt.HoldDuration);
            Prompt:InputHoldEnd();
            twait(0.1);
            self:FreeCam(false);
            Prompt.MaxActivationDistance = Max;
        end;
        local ToolNameMap = {Bow = "SpiritBow", BoneSword = "Bone Sword"};
        Functions.ToolNow = function(self, index)
            local char = getChar();
            if not char then return false; end;
            local Tool = self[index];
            if not (Tool and Tool.Parent) then
                local toolName = ToolNameMap[index] or index;
                Tool = FindFirstChild(getBP(), toolName) or FindFirstChild(char, toolName);
                self[index] = Tool;
            end;
            if Tool and Tool.Parent ~= char then
                HumanoidEquip(getHum(), Tool);
            elseif not Tool then
                return false;
            end;
            return Tool;
        end;
        Functions.ToolActive = function(self, index)
            local Tool = self:ToolNow(index);
            if Tool then return Tool:Activate(); end;
        end;
        Functions.JoinChapter = function(chapter, isATF)
            local flags = {[chapter] = true};
            if isATF then flags.ATFPlay = true; end;
            QueueInfo(flags);
            local book, chapterNumber = chapter:sub(1, 1), chapter:sub(2, 2);
            local books = {J = "Jealousy", R = "Rage", C = "Control"};
            ReplicatedStorage.LobbyInterface.Networking.Lobby:FireServer("SingleplayerTeleport", {
                Chapter = chapterNumber,
                Book = books[book] or "Control",
                Mode = Config.AFKPlays.NightmareMode and "Nightmare" or "Normal",
            });
            twait(10);
        end;
        Functions.RunATFB2C3 = function(self)
            if self.ATFB2C3Running or Chapter ~= "B2C3" then return; end;
            if not self.ATFB2C3 then
                local lib = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "Assets/ATF@B2C3.lua", "ATF@B2C3.lua", "TTJYStudioERA@ATFB2C3#1.1", false, true);
                local data = lib and lib() or nil;
                self.ATFB2C3 = data and data.Start or nil;
                self.ATFB2C3Stop = data and data.Stop or nil;
            end;
            if not self.ATFB2C3 then
                notify("<font color='rgb(255,255,0)'>Full Auto Play</font>", "Failed to load ATF@B2C3 asset.", "circle-alert", 6);
                return;
            end;
            self.ATFB2C3Running = true;
            local ok, err = pcall(self.ATFB2C3, {
                Client = Client;
                CoruTask = CoruTask;
                Functions = self;
                Config = Config;
                QUEUE_INFO = QUEUE_INFO;
                PSG = PSG;
                Windy = Windy;
                Tp = Tp;
                dist = dist;
                getRoot = getRoot;
                getHum = getHum;
                getChar = getChar;
                getBP = getBP;
                QueueInfo = QueueInfo;
                SetForceFloat = function(val) ForceFloat = val; end;
                IsRunning = function()
                    return not CoruTask.CoreDestroyed and ((Config.AFKPlays and Config.AFKPlays.FullAutoPlay) or QUEUE_INFO.J3 == true);
                end;
            });
            self.ATFB2C3Running = false;
            ForceFloat = "None";
            if not ok then warn("[ATFB2C3]", err); end;
        end;
        Functions.GetGameProcess = function(self)
            if self.AlwaysFalseProcess then return false; end;
            if Chapter == "B1C1" then
                if (PlaceId == 6301638949 or PlaceId == 6480994221) and dist(V3(2139, 263, -2742)) <= 30 then
                    self.AlwaysFalseProcess = true;
                    return false;
                end;
                return true;
            elseif Chapter == "B1C2" then
                if (PlaceId == 6425178683 or PlaceId == 6485056556) and dist(V3(829.97, 72.49, -353.46)) <= 30 then
                    self.AlwaysFalseProcess = true;
                    return false;
                end;
                return true;
            elseif Chapter == "B1C3" then
                if (PlaceId == 6682164423 or PlaceId == 6688734395) and dist(V3(-644.07, 947.82, -1490)) <= 30 then
                    self.AlwaysFalseProcess = true;
                    return false;
                end;
                return true;
            elseif Chapter == "B1C4" then
                if PlaceId == 7251867574 or PlaceId == 7265397848 then
                    local SAMASPAWN = self.SAMASPAWN;
                    if PSG.Status.Enabled or (SAMASPAWN and dist(SAMASPAWN) <= 30) then
                        return "Sama";
                    end;
                    return "Saigomo";
                end;
                return "InstantWin";
            end;
        end;
        Functions.AutoCompleteBook1 = function()
            local root = getRoot();
            if not root then return; end;
            if PlaceId == 6296321810 or PlaceId == 6479231833 then
                return Tp(root, CF(3507, 37.65, -1539.45));
            elseif PlaceId == 6301638949 or PlaceId == 6480994221 then
                Tp(root, CF(1274.95, 199.54, -2537.93));
                twait(1 + mclamp(Functions.GetPing(), 0, 100));
                return Tp(root, CF(2139, 263, -2742));
            elseif PlaceId == 6373539583 or PlaceId == 6485055338 then
                return Tp(root, CF(64.88, 55.28, -1590));
            elseif PlaceId == 6406571212 or PlaceId == 6485055836 then
                return Tp(root, CF(235.17, 101.94, -590));
            elseif PlaceId == 6425178683 or PlaceId == 6485056556 then
                return Tp(root, CF(829.97, 72.49, -353.46));
            elseif PlaceId == 6472459099 or PlaceId == 6688734180 then
                return Tp(root, CF(2411.93, -23.03, 2300));
            elseif PlaceId == 6682163754 or PlaceId == 6688734313 then
                return Tp(root, CF(245.69, 31.72, 450));
            elseif PlaceId == 6682164423 or PlaceId == 6688734395 then
                Tp(root, CF(-651, 648.99, -1014.35), 5);
                return Tp(root, CF(-644.07, 947.82, -1490));
            elseif PlaceId == 7251865082 or PlaceId == 7265396387 then
                return Tp(root, CF(91, -48.35, -1416.24));
            elseif PlaceId == 7251866503 or PlaceId == 7265396805 then
                local CHs = GetChildren(Workspace.Butterflies);
                for i = 1, #CHs do
                    local v = CHs[i];
                    if v.Parent then
                        Tp(root, v.CFrame, 0.3);
                        fireproximityprompt(v.ProximityPrompt, 1);
                    end;
                end;
            elseif PlaceId == 7251867155 or PlaceId == 7265397072 then
                local CHs = GetChildren(Workspace.GameInfo.PuzzleItems);
                for i = 1, #CHs do
                    local v = CHs[i];
                    if v.Parent and v.ProximityPrompt.Enabled then
                        Tp(root, v.CFrame, 0.3);
                        fireproximityprompt(v.ProximityPrompt);
                    end;
                end;
                Tp(root, CF(688.41, 28.37, 2251.57), 0.3);
                local Burner = Workspace.Well.Burner;
                for _ = 1, 6 do fireproximityprompt(Burner.ProximityPrompt); end;
            end;
        end;
        Functions.ESPMonsterBook1 = function(state)
            if not state then return ESP.Visible("Monster", false); end;
            if GameAI then
                local CHs = GetChildren(GameAI);
                for i = 1, #CHs do
                    local v = CHs[i];
                    if v.Parent then ESP.ESP("Monster", v, {Color = RED, Text = v.Name}); end;
                end;
            end;
            if GameAI2 then
                local CHs = GetChildren(GameAI2);
                for i = 1, #CHs do
                    local v = CHs[i];
                    if v.Parent and v.ClassName == "Model" then ESP.ESP("Monster", v, {Color = RED, Text = v.Name}); end;
                end;
            end;
            if Chapter == "B1C3" then
                local Omu = FindFirstChild(Workspace, "omukadeMAIN");
                local DMGP = Omu and FindFirstChild(Omu, "damagepart");
                if DMGP then
                    DMGP.Transparency = 0;
                    ESP.ESP("Monster", DMGP, {Color = RED, Text = "Train Chu Chu LOL"});
                end;
            end;
            ESP.Visible("Monster", true, true);
        end;
        Functions.ESPItemsBook1 = function(state)
            if not state then return ESP.Visible("Items", false); end;
            local Givers = FindFirstChild(Workspace, "Givers");
            if Givers then
                local CHs = GetChildren(Givers);
                for i = 1, #CHs do
                    local v = CHs[i];
                    if v.Parent and v.ClassName == "Model" then ESP.ESP("Items", v, {Color = WHITE, Text = v.Name}); end;
                end;
            end;
            if Chapter == "B1C2" or PlaceId == 6682164423 or PlaceId == 6688734395 then
                local CHs = GetChildren(Workspace);
                for i = 1, #CHs do
                    local v = CHs[i];
                    if v.Parent and v.ClassName == "Model" and (v.Name == "Key1" or v.Name == "Butterfly" or FindFirstChild(v, "ProxPart")) then
                        ESP.ESP("Items", v, {Color = WHITE, Text = v.Name});
                    end;
                end;
            elseif PlaceId == 6472459099 or PlaceId == 6688734180 then
                local CHs = GetChildren(Workspace);
                for i = 1, #CHs do
                    local v = CHs[i];
                    if v.Parent and (v.Name == "Butterfly" or v.Name == "Crowbar" or v.Name == "Blade") then
                        ESP.ESP("Items", v, {Color = WHITE, Text = v.Name});
                    end;
                end;
                ESP.ESP("Items", FindFirstChild(Workspace.OfferItem, "Sword"), {Color = GREEN, Text = "Place sword here"});
            elseif PlaceId == 6682163754 or PlaceId == 6688734313 then
                local CHs = GetChildren(Workspace.BellFolder);
                for i = 1, #CHs do
                    local v = CHs[i];
                    local Prox = v.Parent and FindFirstChild(v, "ProximityPrompt");
                    if Prox then
                        local obj = ESP.ESP("Items", v, {Color = Prox.Enabled and YELLOW or GREEN, Text = v.Name});
                        if obj and not ESPPropSignals[Prox] then
                            ESPPropSignals[Prox] = PropChangeSignal(Prox, "Enabled"):Connect(function()
                                obj.UpdateColor(Prox.Enabled and YELLOW or GREEN);
                            end);
                        end;
                    end;
                end;
            elseif PlaceId == 7251865082 or PlaceId == 7265396387 then
                local CHs = GetChildren(Workspace);
                for i = 1, #CHs do
                    local v = CHs[i];
                    if v.Parent then
                        local Prox = FindFirstChild(v, "ProxPart");
                        if Prox then
                            ESP.ESP("Items", Prox, {Color = WHITE, Text = Prox.ProximityPrompt.ObjectText});
                        elseif FindFirstChild(v, "Model") and FindFirstChild(v.Model, "Model") then
                            local Prox2 = FindFirstChild(v.Model.Model, "ProxPart", true);
                            if Prox2 then ESP.ESP("Items", Prox2, {Color = WHITE, Text = Prox2.ProximityPrompt.ObjectText}); end;
                        end;
                    end;
                end;
            elseif PlaceId == 7251866503 or PlaceId == 7265396805 then
                local CHs = GetChildren(Workspace.Butterflies);
                for i = 1, #CHs do
                    local v = CHs[i];
                    if v.Parent then ESP.ESP("Items", v, {Color = WHITE, Text = v.Name}); end;
                end;
            elseif PlaceId == 7251867155 or PlaceId == 7265397072 then
                local CHs, CHs2 = GetChildren(Workspace), GetChildren(Workspace.GameInfo.PuzzleItems);
                for i = 1, #CHs do
                    local v = CHs[i];
                    if v.Parent and v.ClassName == "Model" then
                        if v.Name == "Model" and FindFirstChild(v, "Spirit") then
                            ESP.ESP("Items", v.Spirit.ProxPart, {Color = WHITE, Text = "Butterfly"});
                        elseif v.Name == "Key" then
                            ESP.ESP("Items", v, {Color = WHITE, Text = v.Name});
                        end;
                    end;
                end;
                for i = 1, #CHs2 do
                    local v = CHs2[i];
                    local Prox = v.Parent and FindFirstChild(v, "ProximityPrompt");
                    if Prox then
                        local obj = ESP.ESP("Items", v, {Color = Prox.Enabled and YELLOW or GREEN, Text = "Cursed Item"});
                        if obj and not ESPPropSignals[Prox] then
                            ESPPropSignals[Prox] = PropChangeSignal(Prox, "Enabled"):Connect(function()
                                obj.UpdateColor(Prox.Enabled and YELLOW or GREEN);
                            end);
                        end;
                    end;
                end;
            elseif PlaceId == 7251867574 or PlaceId == 7265397848 then
                local CHs = GetChildren(Workspace.GameHearts);
                for i = 1, #CHs do
                    local v = CHs[i];
                    local HPs = v.Parent and FindFirstChild(v, "Health");
                    if HPs then
                        local obj = ESP.ESP("Items", v, {Color = HPs.Value > 0 and YELLOW or GREEN, Text = v.Name});
                        if obj and not ESPPropSignals[HPs] then
                            ESPPropSignals[HPs] = PropChangeSignal(HPs, "Value"):Connect(function()
                                obj.UpdateColor(HPs.Value > 0 and YELLOW or GREEN);
                            end);
                        end;
                    end;
                end;
            end;
            ESP.Visible("Items", true, true);
        end;
        Functions.B2C1Validate = function(self, obj, from)
            if self[obj] then return true; end;
            local Connections = getconnections(obj[from]);
            for i = 1, #Connections do
                local vf = Connections[i];
                if type(vf.Function) == "function" then
                    local Cons = getconstants(vf.Function);
                    for ri = 1, #Cons do
                        local Con = Cons[ri];
                        if type(Con) == "string" then
                            local Lowerest = str.lower(Con);
                            if Lowerest == "billboardgui" or Lowerest == "highlight" then
                                debug.setconstant(vf.Function, ri, "TJYS");
                            end;
                        end;
                    end;
                end;
            end;
            self[obj] = true;
            return true;
        end;
        Functions.B2C1Get = function(self, obj)
            local B2C1Cache = self.B2C1Cache;
            if not B2C1Cache then
                B2C1Cache = {};
                self.B2C1Cache = B2C1Cache;
            end;
            if not B2C1Cache[obj] then
                local parts = str.split(obj, ".");
                local resolvedParts = {};
                local skipNext = false;
                for i = 1, #parts do
                    if skipNext then
                        skipNext = false;
                    else
                        local part = parts[i];
                        if i < #parts and tonumber(parts[i + 1]) and not tonumber(part) then
                            part = part .. "." .. parts[i + 1];
                            skipNext = true;
                        end;
                        tinsert(resolvedParts, part);
                    end;
                end;
                local current, startIdx = game, 1;
                if resolvedParts[1] == "Workspace" or resolvedParts[1] == "workspace" then
                    current = Workspace;
                    startIdx = 2;
                end;
                for i = startIdx, #resolvedParts do
                    local name = resolvedParts[i];
                    local scrambled = self.u18 and self.u18[name] or name;
                    current = current and FindFirstChild(current, scrambled);
                    if not current then break; end;
                end;
                B2C1Cache[obj] = current;
            end;
            return B2C1Cache[obj];
        end;
        Functions.B2C1Func = function(self, where)
            local root = getRoot();
            if not root then return; end;
            if where == "City/Complete" then
                return Tp(root, CF(-1783, 11, -4297));
            elseif where == "Rat/Book" then
                local Object = self:B2C1Get("Workspace.Section2.BookRead.Book");
                local Interact = Object and FindFirstChild(Object, "Interact");
                local Prox = Interact and FindFirstChildOfClass(Interact, "ProximityPrompt");
                if not Prox or not Prox.Enabled then return; end;
                Tp(root, Interact.CFrame, 0.3);
                return fireproximityprompt(Prox);
            elseif where == "Rat/Rat" then
                local Object = self:B2C1Get("Workspace.Section2.Rats");
                local Well = self:B2C1Get("Workspace.Section2.Interactable.PoisonedWell.ProximityPrompt");
                local Bell = self:B2C1Get("Workspace.Section2.Interactable.Bell.ProximityPrompt");
                if not Object or not Well or not Bell then return; end;
                local CHs = GetChildren(Object);
                for i = 1, #CHs do
                    local v = CHs[i];
                    local Cube = v.Parent and FindFirstChild(v, "Cube");
                    local Prox = Cube and FindFirstChildOfClass(Cube, "ProximityPrompt");
                    if Prox then
                        Tp(root, Prox.Parent.CFrame, 0.3);
                        fireproximityprompt(Prox);
                        Tp(root, Well.Parent.CFrame, 0.3);
                        fireproximityprompt(Well);
                        twait(5);
                        Tp(root, Bell.Parent.CFrame, 0.3);
                        fireproximityprompt(Bell);
                        break;
                    end;
                end;
            elseif where == "Rat/Exit" then
                local Object = self:B2C1Get("Workspace.Section2.Interactable.Exit.ProximityPrompt");
                if not Object or not Object.Enabled then return; end;
                Tp(root, Object.Parent.CFrame, 0.3);
                fireproximityprompt(Object);
            elseif where == "Rat/Run" then
                Tween({primary = root, goal = {CFrame = CF(-960.842529, -44.0736237, -3597.06372)}});
            elseif where == "Nagisa/Auto" then
                ForceFloat = true;
                Tween({primary = root, goal = {CFrame = CF(208.665894, 573.239563, -345.685211)}});
                twait(3);
                Tween({primary = root, goal = {CFrame = CF(595.243896, 582.230713, -344.577911)}});
                ForceFloat = "None";
            elseif where == "Nagisa/Run" then
                ForceFloat = true;
                Tween({primary = root, goal = {CFrame = CF(3868.31982, 153.007477, 17.1698914)}});
                ForceFloat = "None";
            elseif where == "Vil/Zone" then
                Tween({primary = root, goal = {CFrame = CF(4590.5249, 507.557373, 4480.6499)}});
            elseif where == "Vil/Talk" then
                Tp(root, CF(-326.344421, 23.1051254, 3662.32056));
            elseif where == "Vil/Key" then
                Tp(root, CF(-401.797424, 3070.25, 3864.77979), 1);
                local Object = self:B2C1Get("Workspace.Section4");
                local Items = Object and FindFirstChild(Object, "Items");
                local Key = Items and FindFirstChild(Items, "Key1");
                local Prox = Key and FindFirstChildOfClass(Key, "ProximityPrompt");
                if not Prox then return; end;
                Tp(root, Key.CFrame, 0.3);
                fireproximityprompt(Prox);
            elseif where == "Vil/PaintTp" then
                Tp(root, CF(-249.45462, 3067.58838, 4218.84766));
            elseif where == "Vil/Pics" then
                local Object = self:B2C1Get("Workspace.Section4.Puzzle.Hints");
                if not Object then return; end;
                local CHs = GetChildren(Object);
                if not self.Hints then
                    self.Hints = Object.ChildAdded:Connect(function(v)
                        if v.ClassName == "Model" then v.ModelStreamingMode = PERSISTENT; end;
                    end);
                    for i = 1, #CHs do
                        local v = CHs[i];
                        if v.Parent and v.ClassName == "Model" then v.ModelStreamingMode = PERSISTENT; end;
                    end;
                    self.Cords = {
                        CF(-267.697571, 3070.85718, 4213.41504),
                        CF(590.236572, 3070.94922, 4420.93457),
                        CF(-675.159424, 3071.0813, 4998.77686),
                        CF(-392.277039, 3071.03931, 3888.39697),
                        CF(-10.6637068, 3070.17041, 4711.52637),
                    };
                end;
                for i = 1, #self.Cords do Tp(root, self.Cords[i], 2); end;
            elseif where == "Vil/House" then
                local Object = self:B2C1Get("Workspace.Section4.HouseTeleporters.MainHouse.Enter.Teleporter.ProximityPrompt");
                if not Object or not Object.Enabled then return; end;
                Tp(root, Object.Parent.CFrame, 0.3);
                for _ = 1, 2 do fireproximityprompt(Object); twait(0.3); end;
            elseif where == "Vil/Candle" then
                local Hints = self:B2C1Get("Workspace.Section4.Puzzle.Hints");
                local Images = self:B2C1Get("Workspace.Section4.Puzzle.Frames");
                local Candles = self:B2C1Get("Workspace.Section4.Puzzle.Candles");
                if not Hints or not Images or not Candles then return; end;
                local Orb = self:B2C1Get("Workspace.Section4.Puzzle.Gem.Seishin.Orb.ProximityPrompt");
                if not Orb then
                    local Pics4, Names = {}, {};
                    local CHs = GetChildren(Hints);
                    for i = 1, #CHs do
                        local Image = CHs[i].Parent and FindFirstChild(CHs[i], "Image");
                        if Image then tinsert(Pics4, Image.Decal.Texture); end;
                    end;
                    CHs = GetChildren(Images);
                    for i = 1, #CHs do
                        local v = CHs[i];
                        local Image = v.Parent and FindFirstChild(v, "Image");
                        if Image and tfind(Pics4, Image.Decal.Texture) then tinsert(Names, v.Name); end;
                    end;
                    CHs = GetChildren(Candles);
                    for i = 1, #CHs do
                        local v = CHs[i];
                        if v.Parent and tfind(Names, v.Name) then
                            local Candle = FindFirstChild(v, "Candle");
                            local Wax = Candle and FindFirstChild(Candle, "Wax");
                            local Prox = Wax and FindFirstChildOfClass(Wax, "ProximityPrompt");
                            if Prox and Prox.Enabled then Tp(root, Wax.CFrame, 0.3); fireproximityprompt(Prox); end;
                        end;
                    end;
                    twait(1);
                end;
                Orb = self:B2C1Get("Workspace.Section4.Puzzle.Gem.Seishin.Orb.ProximityPrompt");
                if Orb and Orb.Enabled then
                    Tp(root, Orb.Parent.CFrame, 0.3);
                    fireproximityprompt(Orb);
                end;
                self:B2C1Func("Vil/Talk");
            elseif where == "Ship/Enter" then
                Tp(root, CF(-1250, 4, 6299.65));
            elseif where == "Ship/Candle" then
                local Rituals = self:B2C1Get("Workspace.Section5.RitualLight");
                if not Rituals then return; end;
                local CHs = GetChildren(Rituals);
                if not self.Rituals then
                    self.Rituals = Rituals.ChildAdded:Connect(function(v)
                        if v.ClassName == "Model" then v.ModelStreamingMode = PERSISTENT; end;
                    end);
                    for i = 1, #CHs do
                        local v = CHs[i];
                        if v.Parent and v.ClassName == "Model" then v.ModelStreamingMode = PERSISTENT; end;
                    end;
                    self.Cords = {CF(-6064, 547, 7146), CF(-6821, 759, 6431), CF(-5443, 461, 6336)};
                    for i = 1, #self.Cords do Tp(root, self.Cords[i], 0.3); end;
                    CHs = GetChildren(Rituals);
                end;
                for i = 1, #CHs do
                    local v = CHs[i];
                    local Prox = v.Parent and FindFirstChildWhichIsA(v, "ProximityPrompt", true);
                    if Prox and Prox.Enabled then
                        ForceFloat = true;
                        self:FirePrompt({
                            Safe = Prox.Parent.CFrame * CF(0, -10, 0),
                            Prompt = Prox,
                            LookAt = Prox.Parent.Position,
                            EndAt = Prox.Parent.CFrame * CF(0, 3, 0),
                        });
                    end;
                    ForceFloat = "None";
                end;
            elseif where == "Ship/Run" then
                Tp(root, CF(-6318.51, 418.696014, 6332.39));
            end;
        end;
        Functions.B2C1ESP = function(self, where, state)
            if not state then return ESP.Visible(where, false); end;
            if where == "City/Key" then
                local Object = self:B2C1Get("Workspace.Section1.Items.Key");
                if Object then ESP.ESP(where, Object, {Color = WHITE, Text = "Key"}); end;
            elseif where == "Rat/Book" then
                local Object = self:B2C1Get("Workspace.Section2.BookRead.Book");
                if Object then
                    local obj = ESP.ESP(where, Object, {Color = YELLOW, Text = "Book"});
                    local Interact = FindFirstChild(Object, "Interact");
                    if Interact and obj then
                        Interact.Destroying:Connect(function() obj.UpdateColor(GREEN); end);
                    elseif obj then
                        obj.UpdateColor(GREEN);
                    end;
                end;
            elseif where == "Rat/Futakuchi" then
                local Object = self:B2C1Get("Workspace.Section2.Monsters.Futakuchi");
                if Object and self:B2C1Validate(Object, "DescendantAdded") then
                    ESP.ESP(where, Object, {Color = RED, Text = "Futakuchi"});
                end;
            elseif where == "Rat/Rat" then
                local Object = self:B2C1Get("Workspace.Section2.Rats");
                if Object then
                    local CHs = GetChildren(Object);
                    for i = 1, #CHs do
                        local Cube = CHs[i].Parent and FindFirstChild(CHs[i], "Cube");
                        local Prox = Cube and FindFirstChildOfClass(Cube, "ProximityPrompt");
                        if Prox then
                            local obj = ESP.ESP(where, Prox.Parent, {Color = Prox.Enabled and YELLOW or GREEN, Text = "Rat"});
                            if obj and not ESPPropSignals[Prox] then
                                ESPPropSignals[Prox] = PropChangeSignal(Prox, "Enabled"):Connect(function()
                                    obj.UpdateColor(Prox.Enabled and YELLOW or GREEN);
                                end);
                            end;
                        end;
                    end;
                end;
            elseif where == "Vil/Kurobozu" then
                local Object = self:B2C1Get("Workspace.Section4.Monsters.Kurobozu");
                if Object and self:B2C1Validate(Object, "DescendantAdded") then
                    ESP.ESP(where, Object, {Color = RED, Text = "Kurobozu"});
                end;
            elseif where == "Vil/Ohaguro" then
                local Object = self:B2C1Get("Workspace.Section4.Monsters.Ohaguro");
                if Object and self:B2C1Validate(Object, "DescendantAdded") then
                    ESP.ESP(where, Object, {Color = RED, Text = "Ohaguro"});
                end;
            elseif where == "Ship/Monsters" then
                local Object = self:B2C1Get("Workspace.Section5.Monsters");
                if Object then
                    local CHs = GetChildren(Object);
                    for i = 1, #CHs do
                        local v = CHs[i];
                        if v.Parent and self:B2C1Validate(v, "DescendantAdded") then
                            ESP.ESP(where, v, {Color = RED, Text = v.Name});
                        end;
                    end;
                end;
            end;
            ESP.Visible(where, true, true);
        end;
        Functions.GetFromCook = function(Givers, name)
            local Object = Givers and FindFirstChild(Givers, name);
            local Handle = Object and FindFirstChild(Object, "Handle");
            local Prox = Handle and FindFirstChildOfClass(Handle, "ProximityPrompt");
            if not Prox then return; end;
            Tp(getRoot(), Handle.CFrame, 0.3);
            fireproximityprompt(Prox);
        end;
        Functions.PlaceCoun = function(Counter)
            local CHs = GetChildren(Counter);
            for i = 1, #CHs do
                local v = CHs[i];
                local Prox = v.Parent and FindFirstChildOfClass(v, "ProximityPrompt");
                if Prox then
                    Tp(getRoot(), Prox.Parent.CFrame, 0.3);
                    return fireproximityprompt(Prox);
                end;
            end;
        end;
        Functions.ToStove = function(Prox)
            Tp(getRoot(), Prox.Parent.CFrame, 0.3);
            fireproximityprompt(Prox);
        end;
        Functions.TurnInFood = function(prompt)
            prompt.Parent.Parent.CanCollide = false;
            prompt.Enabled = true;
            Tp(getRoot(), prompt.Parent.Parent.CFrame * CF(0, -3, 0), 0.3);
            fireproximityprompt(prompt);
        end;
        Functions.B2C2Func = function(self, where)
            local root = getRoot();
            if not root then return; end;
            if where == "Statue" then
                local Object = self:B2C1Get("Workspace.Section1.UmiBozuSeeking_Intro_02");
                if not Object then return; end;
                local Hitbox = FindFirstChild(Object, "Hitbox_Entrance");
                if Hitbox and FindFirstChild(Hitbox, "TouchInterest") then firetouchinterest(root, Hitbox, 0); end;
                Tween({primary = root, goal = {CFrame = CF(-520, 30, -87.29)}});
                Tp(root, CF(-520, 30, -87.2), 0.3);
                Anchored(root, true);
                Tp(root, CF(-520, 30, -87.2), 30);
                Anchored(root, false);
                Tp(root, CF(-551, 30, -87.29));
            elseif where == "Crounch" then
                local DoorA = self:B2C1Get("Workspace.Section2.Build.ProxDoorA.DoorFrame.ProximityPrompt");
                if DoorA then
                    Tp(root, DoorA.Parent.CFrame, 0.3);
                    fireproximityprompt(DoorA);
                    ForceFloat = true;
                    repeat twait(0.1); until self:B2C1Get("Workspace.Section2.Build.ProxDoorB.DoorFrame");
                    local DoorB = self:B2C1Get("Workspace.Section2.Build.ProxDoorB.DoorFrame.ProximityPrompt");
                    if DoorB then Tp(root, DoorB.Parent.CFrame, 0.3); fireproximityprompt(DoorB); end;
                    ForceFloat = false;
                end;
                Tp(root, CF(-3952.85, 700, 317.7), 70);
                local DoorL = self:B2C1Get("Workspace.Section2.TeleportDoor.PROMPTINHERE.ProximityPrompt");
                if DoorL then Tp(root, DoorL.Parent.CFrame, 0.3); fireproximityprompt(DoorL); end;
            elseif where == "Meat/Talk" then
                Tp(root, CF(-4443, 711, 1164));
                notify("<font color='rgb(255,0,0)'>ALERT</font>", "If you just collected meats, wait 11 seconds before talk to this NPC", "circle-alert", 11);
            elseif where == "Meat/TpMeat" then
                local MeatRF = self:B2C1Get("Workspace.Section2.Rooms");
                if not MeatRF then return; end;
                local rooms = GetChildren(MeatRF);
                for i = 1, #rooms do
                    local v = rooms[i];
                    if v.Name == "RestaurantRoom" then
                        local MeatF = FindFirstChild(v, "Meat");
                        if MeatF then
                            local meats = GetChildren(MeatF);
                            for m = 1, #meats do
                                if meats[m].Transparency == 0 then return Tp(root, meats[m].CFrame); end;
                            end;
                        end;
                    end;
                end;
            elseif where == "Meat/Exit" then
                local Object = self:B2C1Get("Workspace.Section2.Rooms.EndRoom.DoorTele.DoorFrame.ProximityPrompt");
                if Object then Tp(root, Object.Parent.CFrame, 0.3); fireproximityprompt(Object); end;
            elseif where == "Meat/Run" then
                ForceFloat = false;
                Tp(root, CF(-4590, 843.64, -35.54));
                twait(14);
                ForceFloat = true;
                tspawn(function() Tween({primary = root, goal = {CFrame = CF(-5364, 682.12, 29.63)}}); end);
                twait(2);
                ForceFloat = "None";
            elseif where == "Lever/Enter" then
                Tp(root, CF(-11035, -81.4, -12.56));
            elseif where == "Lever/Auto" then
                local Object = self:B2C1Get("Workspace.Section3.GATE_SYSTEM_01.Levers");
                if not Object then return; end;
                local CHs = GetChildren(Object);
                for i = 1, #CHs do
                    local v = CHs[i];
                    local Lever = v.Parent and FindFirstChild(v, "Lever");
                    local Prox = Lever and FindFirstChildOfClass(Lever, "ProximityPrompt");
                    if Prox and Prox.Enabled then Tp(root, Lever.CFrame, 0.3); fireproximityprompt(Prox); end;
                end;
                twait(6);
                return Tp(root, CF(-10060, 484.1, -9.52));
            elseif where == "Math" then
                Tp(root, CF(-2005.8, 968.25, -4909.48));
            elseif where == "Cook/Run" then
                Tween({primary = root, goal = {CFrame = CF(-3345.78, 1205, -6794.84)}, info = TwInfo(3, LinearStyle, OutDir, 0, false, 0)});
                twait(4);
                return Tp(root, CF(-3347.32, 1205, -6824));
            elseif where == "Cursed/1" then
                Tween({primary = root, goal = {CFrame = CF(-4250.71, 613.7, -968.13)}});
            elseif where == "Cursed/2" then
                Tween({primary = root, goal = {CFrame = CF(-4079.71, 613.7, -968.13)}});
            elseif where == "Cursed/Remove" then
                local Object = self:B2C1Get("Workspace.Section3.5.GAMESTART");
                if Object then Object.CanTouch = false; end;
            elseif where == "Kid/Find" then
                local Object = self:B2C1Get("Workspace.Section4.Daughter.IndicatorPic");
                if not Object then return; end;
                Tp(root, Object.CFrame, 0.3);
                Tp(root, CF(-4334.81299, 690.94397, -2363.2771));
            elseif where == "Kid/Gate" then
                local Object = self:B2C1Get("Workspace.Section4.Door.Glowing");
                if Object then Tp(root, Object.CFrame); end;
            elseif where == "Kid/Notes" then
                local Object = self:B2C1Get("Workspace.Section4.SlenderGame.Notes");
                if not Object then return; end;
                local CHs = GetChildren(Object);
                for i = 1, #CHs do
                    local v = CHs[i];
                    local Prox = v.Parent and FindFirstChildOfClass(v, "ProximityPrompt");
                    if Prox and Prox.Enabled then Tp(root, v.CFrame, 0.3); fireproximityprompt(Prox); end;
                end;
            end;
        end;
        Functions.B2C2ESP = function(self, where, state)
            if not state then return ESP.Visible(where, false); end;
            if where == "Meat/Ashina" then
                local Object = self:B2C1Get("Workspace.Section2.Monsters.Ashina");
                if Object and self:B2C1Validate(Object, "DescendantAdded") then ESP.ESP(where, Object, {Color = RED, Text = "Ashina"}); end;
            elseif where == "Meat/Meats" then
                local MeatRF = self:B2C1Get("Workspace.Section2.Rooms");
                if MeatRF then
                    local rooms = GetChildren(MeatRF);
                    for i = 1, #rooms do
                        local v = rooms[i];
                        if v.Name == "RestaurantRoom" then
                            local MeatF = FindFirstChild(v, "Meat");
                            if MeatF then
                                local meats = GetChildren(MeatF);
                                for m = 1, #meats do
                                    if meats[m].Transparency == 0 then ESP.ESP(where, meats[m], {Color = WHITE, Text = "Meat"}); end;
                                end;
                            end;
                        end;
                    end;
                end;
            elseif where == "Lever/Levers" then
                local Object = self:B2C1Get("Workspace.Section3.GATE_SYSTEM_01.Levers");
                if Object then
                    local CHs = GetChildren(Object);
                    for i = 1, #CHs do
                        local v = CHs[i];
                        local Lever = v.Parent and FindFirstChild(v, "Lever");
                        local Prox = Lever and FindFirstChildOfClass(Lever, "ProximityPrompt");
                        if Prox and Prox.Enabled then ESP.ESP(where, Lever, {Color = WHITE, Text = "Lever"}); end;
                    end;
                end;
            elseif where == "Math" then
                local MidANumber, MidBNumber = nil, nil;
                local SymbolsAImage1, SymbolsAImage2 = nil, nil;
                local SymbolsBImage1, SymbolsBImage2 = nil, nil;
                local SymbolsANumber1, SymbolsANumber2 = nil, nil;
                local SymbolsBNumber1, SymbolsBNumber2 = nil, nil;
                local Descen = GetDescendants(Workspace);
                for _, v in ipairs(Descen) do
                    if v.ClassName == "TextLabel" and v.Parent.ClassName == "SurfaceGui" then
                        if v.Parent.Parent.Name == "MiddleNumber" and v.Parent.Parent.Parent.Name == "SymbolsA" then MidANumber = v.Text; end;
                        if v.Parent.Parent.Name == "MiddleNumber" and v.Parent.Parent.Parent.Name == "SymbolsB" then MidBNumber = v.Text; end;
                    elseif v.ClassName == "ImageLabel" and v.Parent.ClassName == "SurfaceGui" then
                        if v.Parent.Parent.Name == "SymbolHolder" and v.Parent.Parent.Parent.Name == "SymbolsA" then SymbolsAImage1 = v.Image; end;
                        if v.Parent.Parent.Name == "SymbolHolder" and v.Parent.Parent.Parent.Name == "SymbolsB" then SymbolsBImage1 = v.Image; end;
                    end;
                end;
                for _, v in ipairs(Descen) do
                    if v.ClassName == "ImageLabel" and v.Parent.ClassName == "SurfaceGui" then
                        if v.Parent.Parent.Name == "SymbolHolder" and v.Parent.Parent.Parent.Name == "SymbolsA" and v.Image ~= SymbolsAImage1 then SymbolsAImage2 = v.Image; end;
                        if v.Parent.Parent.Name == "SymbolHolder" and v.Parent.Parent.Parent.Name == "SymbolsB" and v.Image ~= SymbolsBImage1 then SymbolsBImage2 = v.Image; end;
                    end;
                end;
                for _, v in ipairs(Descen) do
                    if v.ClassName == "ImageLabel" and FindFirstChild(v.Parent, "TextLabel") then
                        local txt = v.Parent.TextLabel.Text;
                        if v.Image == SymbolsAImage1 then SymbolsANumber1 = txt; end;
                        if v.Image == SymbolsAImage2 then SymbolsANumber2 = txt; end;
                        if v.Image == SymbolsBImage1 then SymbolsBNumber1 = txt; end;
                        if v.Image == SymbolsBImage2 then SymbolsBNumber2 = txt; end;
                    end;
                end;
                local Answer1 = tostring(tonumber(MidANumber) - (tonumber(SymbolsANumber1) + tonumber(SymbolsANumber2)));
                local Answer2 = tostring(tonumber(MidBNumber) - (tonumber(SymbolsBNumber1) + tonumber(SymbolsBNumber2)));
                for _, v in ipairs(Descen) do
                    if v.ClassName == "TextLabel" and v.Parent.Parent.Parent.Name == "Kanji" then
                        for _, sec in ipairs(Descen) do
                            if sec.Name == "SymbolHolder[Empty]" and sec.Parent.Name == "SymbolsA" and v.Text == Answer1 then
                                v.Parent:Clone().Parent = sec;
                            elseif sec.Name == "SymbolHolder[Empty]" and sec.Parent.Name == "SymbolsB" and v.Text == Answer2 then
                                v.Parent:Clone().Parent = sec;
                            end;
                        end;
                    end;
                end;
                return;
            elseif where == "Kid/Mother" then
                local Object = self:B2C1Get("Workspace.Section4.Monsters.Mother.HumanoidRootPart");
                if Object and self:B2C1Validate(Object, "DescendantAdded") then ESP.ESP(where, Object, {Color = RED, Text = "Mother"}); end;
            end;
            ESP.Visible(where, true, true);
        end;
        Functions.INVBP = function()
            PSG.Inventory.LocalScript.Enabled = false;
            PSG.Inventory.LocalScript.Enabled = true;
        end;
        Functions.B2C3CanCraft = function(CHs)
            local Count = 0;
            for i = 1, #CHs do
                local v = CHs[i];
                if v.Parent and (v.Name == "Stick" or v.Name == "Cloth") then Count += 1; end;
            end;
            return Count >= 3;
        end;
        Functions.B2C3Click = function(self, name)
            if not tfind(self.OneRunHouseClicked, name) then
                tinsert(self.OneRunHouseClicked, name);
                ReplicatedStorage.Packages.Packet.PacketFunction:InvokeServer(0, {
                    __args = {[1] = name},
                    __tree = {[1] = "IspyService", [2] = "Clicked"},
                    __callType = 0,
                });
                twait();
            end;
        end;
        Functions.B2C3Func = function(self, where, ...)
            local root = getRoot();
            if not root then return; end;
            if where == "Gozu" then
                Tp(root, CF(-582, 38, 417));
            elseif where == "Heart/Talk" then
                local s1 = FindFirstChild(Workspace, "Section1");
                local npc = s1 and FindFirstChild(s1, "NPC");
                local trig = npc and FindFirstChild(npc, "Trigger");
                Tp(root, trig and trig.CFrame or CF(-132.16, 45, 92.32));
            elseif where == "Heart/Auto" then
                local s1 = FindFirstChild(Workspace, "Section1");
                local puz = s1 and FindFirstChild(s1, "Puzzle");
                local heartsFolder = puz and FindFirstChild(puz, "Hearts");
                local Hearts = heartsFolder and GetChildren(heartsFolder) or {};
                for i = 1, #Hearts do
                    local v = Hearts[i];
                    local Prox = v.Parent and FindFirstChild(v, "ProximityPrompt");
                    if Prox and Prox.Enabled then Tp(root, v.Heart.CFrame, 0.3); fireproximityprompt(Prox); end;
                end;
                local spinModel = puz and FindFirstChild(puz, "SpinModel");
                local CHs = spinModel and GetChildren(spinModel) or {};
                for i = 1, #CHs do
                    local arm = CHs[i];
                    if arm.Parent and arm.ClassName == "Model" then
                        local BeatingHeart = FindFirstChild(arm, "BeatingHeart");
                        local Heart = BeatingHeart and FindFirstChild(BeatingHeart, "Heart");
                        local Prox = Heart and FindFirstChild(Heart, "ProximityPrompt");
                        if Prox and Prox.Enabled then
                            local BPHeart = FindFirstChild(getBP(), "Heart");
                            if BPHeart then HumanoidEquip(getHum(), BPHeart); end;
                            Tp(root, Heart.CFrame, 0.3);
                            fireproximityprompt(Prox);
                        end;
                    end;
                end;
            elseif where == "Heart/TriggerChase" then
                local Chase = ... or Workspace.Section1.Chase;
                local GhostOrb = Chase and FindFirstChild(Chase, "GhostOrb");
                if GhostOrb then
                    local char = getChar();
                    local hum = getHum();
                    local bp = getBP();
                    local tool = (char and FindFirstChildWhichIsA(char, "Tool")) or (bp and FindFirstChildWhichIsA(bp, "Tool"));
                    if hum and tool then
                        if tool.Parent == char then
                            hum:UnequipTools();
                            twait(0.1);
                        end;
                        HumanoidEquip(hum, tool);
                    end;
                    Tp(root, GhostOrb.CFrame, 0.4);
                    if hum and char and FindFirstChildWhichIsA(char, "Tool") then
                        hum:UnequipTools();
                        twait(0.1);
                    end;
                    Tp(root, GhostOrb.CFrame * CF(0, 10, 0), 0.1);
                end;
            elseif where == "Heart/Run" then
                ForceFloat = true;
                Tp(root, CF(-101, 42, -395), 0.3);
                local CHs = GetChildren(Workspace.Section1.Maze.Doors2);
                for i = 1, #CHs do
                    local Main = CHs[i].Parent and FindFirstChild(CHs[i], "MAIN");
                    if Main and dist(Main.Position) <= 30 then
                        fireproximityprompt(Main.ProximityPrompt);
                        break;
                    end;
                end;
                ForceFloat = "None";
            elseif where == "Maze/Craft" then
                local Holes = GetChildren(Workspace.Section1.Maze.Holes);
                local Tables = GetChildren(Workspace.Section1.Maze.Crafting.Tables);
                ForceFloat = true;
                for i = 1, #Holes do
                    local v = Holes[i];
                    local Prox = v.Parent and FindFirstChild(v, "ProximityPrompt");
                    if Prox and Prox.Enabled then Tp(root, v.CFrame, 0.3); fireproximityprompt(Prox); end;
                    if self.B2C3CanCraft(GetChildren(getBP())) then break; end;
                end;
                Tp(root, CF(-78, 4, -442), 1);
                for i = 1, #Tables do
                    local v = Tables[i];
                    local Root = v.Parent and FindFirstChild(v, "RootPart");
                    local Prox = Root and dist(Root.Position) <= 30 and FindFirstChild(Root, "ProximityPrompt");
                    if Prox and Prox.Enabled then
                        Tp(root, Root.CFrame, 0.3);
                        fireproximityprompt(Prox);
                        ReplicatedStorage.Packages.Packet.PacketFunction:InvokeServer(tunpack(ArgsCraft));
                        twait(0.3);
                        PSG.Crafting.Frame.Visible = false;
                        break;
                    end;
                end;
                ForceFloat = "None";
            elseif where == "Maze/Fire" then
                local Maze = Workspace.Section1.Maze;
                local GrinDemon = (self.GameMode == "Normal") and Maze.GrinDemon or Maze.GrinDemonNM;
                local CHs = GetChildren(Maze.Crafting.ArmFlames);
                for i = 1, #CHs do
                    local v = CHs[i];
                    local Flame = v.Parent and FindFirstChild(v, "UndyingFlame");
                    if Flame and not distOf(Flame, GrinDemon.HumanoidRootPart, 20) then
                        local Prox = FindFirstChild(Flame, "ProximityPrompt");
                        if Prox and Prox.Enabled then Tp(root, Flame.CFrame, 0.3); fireproximityprompt(Prox); break; end;
                    end;
                end;
            elseif where == "Maze/Escape" then
                Tp(root, CF(-74, 5.2, -880));
            elseif where == "Bell/Zone" then
                Tp(root, CF(-325.5, 15, -1114));
            elseif where == "Bell/Flys" then
                for _ = 1, 2 do
                    local Flies = GetChildren(Workspace.Section2.FlyNoobs.Flies);
                    for i = 1, #Flies do
                        local Area = Flies[i];
                        if Area.Parent then
                            local CHs = GetChildren(Area);
                            for ri = 1, #CHs do
                                local v = CHs[ri];
                                local Hitbox = v.Parent and v.ClassName == "Model" and FindFirstChild(v, "FlyHitbox");
                                if Hitbox and v.eyes.Transparency ~= 1 and self:ToolNow("BoneSword") then
                                    Tp(root, Hitbox.CFrame);
                                    self:ToolActive("BoneSword");
                                    twait(3);
                                end;
                            end;
                        end;
                    end;
                end;
            elseif where == "Bell/Auto" then
                local Bells = Workspace.Section2.Bells;
                local Colors = {Black = fromRGB(17, 17, 17), White = fromRGB(248, 248, 248), Red = fromRGB(248, 0, 0)};
                local IsSoundPlay = function(sound) return sound.IsPlaying or sound.TimePosition > 0; end;
                local Remote = ReplicatedStorage.Packages.Packet.PacketFunction;
                local AddChild = function(Bell)
                    local Buttons = WaitForChild(Bell, "2", 10);
                    local Base = WaitForChild(Buttons, "Base");
                    local Select = WaitForChild(Base, "Select");
                    local BellModel = WaitForChild(Bell, "BellModel");
                    local BellAnimationController = WaitForChild(BellModel, "AnimationController");
                    local HandMinions = WaitForChild(Bell, "HandMinions");
                    local IsFinished = false;
                    BellAnimationController.AnimationPlayed:Once(function() IsFinished = true; end);
                    local ThreadLoop, Pattern, Threads = false, {}, {};
                    local CHs = GetChildren(Buttons);
                    for i = 1, #CHs do
                        local Button = CHs[i];
                        if Button.Parent and Button.Name == "Buttons" then
                            Threads[#Threads + 1] = PropChangeSignal(Button, "Color"):Connect(function()
                                if Button.Color == Colors.White then
                                    tdelay(0.1 + mclamp(self.GetPing(), 0, 0.5), function()
                                        if IsSoundPlay(Select) then Pattern[#Pattern + 1] = Button; end;
                                    end);
                                elseif Button.Color == Colors.Red then
                                    Pattern = {};
                                end;
                            end);
                        end;
                    end;
                    Threads[#Threads + 1] = RunService.Heartbeat:Connect(function()
                        if GetAttribute(HandMinions, "Health") <= 0 or GetAttribute(HandMinions, "CanDamage") then
                            IsFinished = true;
                            tdefer(function()
                                for i = 1, #Threads do Threads[i]:Disconnect(); end;
                            end);
                        end;
                        if IsFinished then return; end;
                        if #Pattern >= 5 and not ThreadLoop then
                            ThreadLoop = true;
                            twait(1 + mclamp(self.GetPing(), 0, 0.5));
                            for index = 1, #Pattern do
                                Remote:InvokeServer(0, {__args = {[1] = Pattern[index]}, __tree = {[1] = "PuzzleService", [2] = "Clicked"}, __callType = 0});
                                twait(0.03);
                            end;
                            Remote:InvokeServer(0, {__args = {}, __tree = {"PuzzleService", "ExitPuzzle"}, __callType = 0});
                            twait(0.3);
                            Pattern = {};
                            ThreadLoop = false;
                        end;
                    end);
                end;
                local CHs = GetChildren(Bells);
                for i = 1, #CHs do
                    if CHs[i].Parent then AddChild(CHs[i]); end;
                end;
                local Monster = FindFirstChild(Workspace.Section2, "Monster");
                local Dodomeki = Monster and FindFirstChild(Monster, "Dodomeki");
                local DodoMeki = Dodomeki and FindFirstChild(Dodomeki, "Head");
                local DodoDead = function() return not DodoMeki or not DodoMeki.Parent or DodoMeki.Position.Y <= 60; end;
                repeat
                    local AllCompleted = true;
                    local CHs2 = GetChildren(Bells);
                    for i = 1, #CHs2 do
                        local v = CHs2[i];
                        local Obj2 = v.Parent and FindFirstChild(v, "2");
                        local HandMinions = v.Parent and FindFirstChild(v, "HandMinions");
                        if Obj2 and HandMinions then
                            local Base = FindFirstChild(Obj2, "Base");
                            local Prompt = Base and FindFirstChild(Base, "ProximityPrompt");
                            local Hitbox = FindFirstChild(HandMinions, "Hitbox1");
                            if Prompt and Hitbox and GetAttribute(HandMinions, "Health") > 0 then
                                AllCompleted = false;
                                while GetAttribute(HandMinions, "Health") > 0 and v.Parent do
                                    if DodoDead() then return; end;
                                    if not GetAttribute(HandMinions, "CanDamage") then
                                        Tp(root, Base.CFrame, 0.5);
                                        if Prompt.Enabled then fireproximityprompt(Prompt); twait(5.3); end;
                                    elseif not PSG.QuickTime.GrabbedUI.Visible and self:ToolNow("BoneSword") then
                                        Tp(root, Hitbox.CFrame);
                                        self:ToolActive("BoneSword");
                                    end;
                                    twait(0.1);
                                end;
                            end;
                        end;
                    end;
                    twait(1);
                until DodoDead() or AllCompleted;
            elseif where == "Bell/Puzzle" then
                local CHs = GetChildren(Workspace.Section2.PuzzleDoor.Doors);
                for i = 1, #CHs do
                    local v = CHs[i];
                    local Shapes = v.Parent and FindFirstChild(v, "Shapes");
                    local Combos = Shapes and FindFirstChild(Shapes, "Combos");
                    local SurfaceGui = Combos and Combos.Position.Y >= 0 and FindFirstChild(Combos, "SurfaceGui");
                    local CHs2 = SurfaceGui and GetChildren(SurfaceGui);
                    if CHs2 and #CHs2 > 0 then
                        local rv = {};
                        for ri = 1, #CHs2 do tinsert(rv, CHs2[ri].Name); end;
                        Tp(root, Combos.CFrame, 0.3);
                        fireproximityprompt(v.DoorDetector.ProximityPrompt);
                        return ReplicatedStorage.Packages.Packet.PacketFunction:InvokeServer(0, {__args = {[1] = rv}, __tree = {[1] = "DoorPuzzleService", [2] = "Clicked"}, __callType = 0});
                    end;
                end;
            elseif where == "Bell/TpDoor" then
                local CHs = GetChildren(Workspace.Section2.PuzzleDoor.Doors);
                for i = 1, #CHs do
                    local v = CHs[i];
                    local Shapes = v.Parent and FindFirstChild(v, "Shapes");
                    local Combos = Shapes and FindFirstChild(Shapes, "Combos");
                    local SurfaceGui = Combos and Combos.Position.Y >= 0 and FindFirstChild(Combos, "SurfaceGui");
                    if SurfaceGui and #GetChildren(SurfaceGui) > 0 then return Tp(root, Combos.CFrame, 0.3); end;
                end;
            elseif where == "Bell/Run" then
                Tp(root, CF(-3888, -55, -2289), 0.5);
                local s25 = WaitForChild(Workspace, "Section2.5", 10);
                local chase = s25 and WaitForChild(s25, "ChaseSequence", 10);
                local endChase = chase and WaitForChild(chase, "EndChase", 10);
                if endChase then Tp(root, endChase.CFrame, 1); end;
            elseif where == "Enzukai/Enter" then
                local CHs = {Workspace["Section2.5"].MindGame.Intro.Trigger, Workspace["Section2.5"].MindGame.Intro.Trigger2};
                for i = 1, #CHs do
                    if CHs[i].Parent then Tp(root, CHs[i].CFrame, 0.3); end;
                end;
            elseif where == "Enzukai/Auto" then
                local CHs = GetChildren(Workspace["Section2.5"].MindGame.Boats);
                for i = 1, #CHs do
                    local v = CHs[i];
                    local Assign = v.Parent and FindFirstChild(v, "AssignedPlayer");
                    if Assign and Assign.Value == selff then
                        local Enzukai = FindFirstChild(v, "EnzukaiGame");
                        local Root = Enzukai and FindFirstChild(Enzukai, "RootPart");
                        local ProxAt = Root and FindFirstChild(Root, "PromptAttachment");
                        local Prox = ProxAt and FindFirstChild(ProxAt, "ProximityPrompt");
                        while Prox and Prox.Parent and Enzukai.Parent do
                            if Prox.Enabled then fireproximityprompt(Prox); end;
                            twait(0.1);
                        end;
                        return true;
                    end;
                end;
                return false;
            elseif where == "Father/Isamu" then
                local s3 = FindFirstChild(Workspace, "Section3");
                local isamu = s3 and FindFirstChild(s3, "IsamuAI");
                local hb = isamu and FindFirstChild(isamu, "Hitbox");
                if hb then hb.CanTouch = false; end;
            elseif where == "Father/Fix" then
                local ps = FindFirstChild(PSG, "PlayerScripts");
                local camScript = ps and FindFirstChild(ps, "Camera");
                local h03 = FindFirstChild(PSG, "03_Handler");
                if camScript then camScript.Enabled = false; end;
                if h03 then h03.Enabled = not h03.Enabled; end;
                if camScript then camScript.Enabled = true; end;
            elseif where == "Father/Auto" then
                Tp(root, CF(1136, 30, -2400));
            elseif where == "Train" then
                local s35 = FindFirstChild(Workspace, "Section3.5");
                local gt = s35 and FindFirstChild(s35, "GhostTrain");
                local trig = gt and FindFirstChild(gt, "TrainTrigger");
                if trig then Tp(root, trig.CFrame); end;
            elseif where == "Larves" then
                local s4 = FindFirstChild(Workspace, "Section4");
                local hp = s4 and FindFirstChild(s4, "HotPotato");
                local givers = hp and FindFirstChild(hp, "Givers");
                local CHs = givers and GetChildren(givers) or {};
                for i = 1, #CHs do
                    local v = CHs[i];
                    local Root = v.Parent and FindFirstChild(v, "RootPart");
                    local Prox = Root and FindFirstChild(Root, "ProximityPrompt");
                    if Prox and Prox.Enabled then Tp(root, Root.CFrame, 0.3); fireproximityprompt(Prox); break; end;
                end;
                local dogWall = s4 and FindFirstChild(s4, "DogWall");
                local dogRoot = dogWall and FindFirstChild(dogWall, "RootPart");
                local Dog = dogRoot and FindFirstChild(dogRoot, "ProximityPrompt");
                if Dog and Dog.Parent then
                    Tp(root, Dog.Parent.CFrame, 0.3);
                    fireproximityprompt(Dog);
                end;
            elseif where == "Mud" then
                local s45 = FindFirstChild(Workspace, "Section4.5");
                local tpPart = s45 and FindFirstChild(s45, "TeleportToSection5");
                if tpPart then Tp(root, tpPart.CFrame); end;
            elseif where == "Yurei/House" then
                self.OneRunHouseClicked = {};
                local CHs = GetChildren(Workspace.Section5.ISPY.Houses);
                for i = 1, #CHs do
                    local v = CHs[i];
                    local Player = v.Parent and FindFirstChild(v, "Player");
                    local Root = Player and FindFirstChild(Player, "HumanoidRootPart");
                    local Prox = Root and FindFirstChild(Root, "ProximityPrompt");
                    if Prox and Prox.Enabled then Tp(root, Root.CFrame, 0.3); fireproximityprompt(Prox); break; end;
                end;
            elseif where == "Yurei/Click" then
                local CHs = GetChildren(Workspace.Section5.ISPY.Houses);
                local mapNames = {
                    ["Teddy Bear"] = "TeddyBear",
                    ["Traditional Lantern"] = "TraditionalLantern",
                    ["Japanese Stone Lantern"] = "JapaneseStoneLantern",
                    ["Rubber Duck"] = "RubberDuck",
                    ["Working Lantern"] = "WorkingLantern",
                    ["Sun Symbol"] = "SunSymbol",
                    ["Kintoru Head"] = "KintoruHead",
                    ["Mail Box"] = "MailBox",
                    ["Rice Barrel"] = "RiceBarrel",
                };
                for i = 1, #CHs do
                    local v = CHs[i];
                    local Player = v.Parent and FindFirstChild(v, "Player");
                    local Root = Player and FindFirstChild(Player, "HumanoidRootPart");
                    if Root and dist(Root.Position) <= 50 then
                        local Items = GetChildren(v.Items);
                        local Text = PSG.Section5.TextLabel.Text;
                        for index = 1, #Items do
                            local ItemName = Items[index].Name;
                            local matched = str.find(Text, ItemName);
                            if not matched then
                                for display, internal in next, mapNames do
                                    if ItemName == internal and str.find(Text, display) then matched = true; break; end;
                                end;
                            end;
                            if matched then self:B2C3Click(ItemName, v.Name); end;
                            twait(0.3);
                        end;
                    end;
                end;
            elseif where == "Boss/TpSafe" then
                if self:B2C3Func("Boss/Map") then Tp(root, CF(3078, 17, -540)); end;
            elseif where == "Boss/Map" or where == "Boss/Clear" then
                if self.MapC then return true; end;
                self.MapC = true;
                local CHs = GetChildren(Workspace.Section5.Boss.Build);
                for i = 1, #CHs do
                    local v = CHs[i];
                    if v.Parent and (v.Name == "c01-15k" or v.Name == "InvisWall") then v:Destroy(); end;
                end;
                return true;
            elseif where == "Boss/Katanas" then
                if self:B2C3Func("Boss/Map") then
                    local CHs, CO = GetChildren(Workspace.Section5.Boss.Katanas), 0;
                    for i = 1, #CHs do
                        if CO > 4 then return; end;
                        ForceFloat = true;
                        local v = CHs[i];
                        if v.Parent and v.Transparency == 0 then
                            Tp(root, v.CFrame * CF(15, 0, 0), 0.3);
                            fireproximityprompt(v.ProximityPrompt);
                            CO += 1;
                        end;
                        ForceFloat = "None";
                    end;
                    self:B2C3Func("Boss/TpSafe");
                end;
            elseif where == "Hell/Run" then
                Tp(root, CF(-1697, 246, 7806));
            elseif where == "Heart/ForceSpin" then
                local s1 = FindFirstChild(Workspace, "Section1");
                local Puzzle = s1 and WaitForChild(s1, "Puzzle", 10);
                if not Puzzle then return; end;
                local Door = WaitForChild(Puzzle, "OpenDoor", 10);
                local SpinModel = WaitForChild(Puzzle, "SpinModel", 10);
                while SpinModel and SpinModel.Parent do
                    local arm = FindFirstChild(SpinModel, "armscare2");
                    local hasBeatingHeart = arm and FindFirstChild(arm, "BeatingHeart");
                    if Door and GetAttribute(Door, "Open") then break; end;
                    if not Door and not hasBeatingHeart then break; end;
                    local Top = FindFirstChild(SpinModel, "Top");
                    if Top then Tp(root, Top.CFrame, 0.3); end;
                    local Prox = FindFirstChild(SpinModel, "ProximityPrompt");
                    if Prox then Prox.Enabled = true; fireproximityprompt(Prox); end;
                    twait(0.5);
                end;
            end;
        end;
        Functions.B2C3ESP = function(self, where, state)
            if not state then return ESP.Visible(where, false); end;
            if where == "Maze/GrinDemon" then
                local Maze = Workspace.Section1.Maze;
                local GrinDemon = (self.GameMode == "Normal") and Maze.GrinDemon or Maze.GrinDemonNM;
                if GrinDemon then ESP.ESP(where, GrinDemon, {Color = RED, Text = "Grin Demon"}); end;
            elseif where == "Larves/Larves" then
                local CHs = GetChildren(Workspace.Section4.HotPotato.Givers);
                for i = 1, #CHs do
                    local v = CHs[i];
                    local Root = v.Parent and FindFirstChild(v, "RootPart");
                    local Prox = Root and FindFirstChild(Root, "ProximityPrompt");
                    if Prox then
                        local obj = ESP.ESP(where, Root, {Color = Prox.Enabled and YELLOW or GREEN, Text = "Larves"});
                        if obj and not ESPPropSignals[Prox] then
                            ESPPropSignals[Prox] = PropChangeSignal(Prox, "Enabled"):Connect(function()
                                obj.UpdateColor(Prox.Enabled and YELLOW or GREEN);
                            end);
                        end;
                    end;
                end;
            elseif where == "Larves/Soldier" then
                local CMs = {Workspace.Section4.StatueMonsters.Left, Workspace.Section4.StatueMonsters.Right};
                for i = 1, #CMs do
                    local CHs = GetChildren(CMs[i]);
                    for ri = 1, #CHs do
                        if CHs[ri].Parent then ESP.ESP(where, CHs[ri], {Color = RED, Text = "Soldier"}); end;
                    end;
                end;
            elseif where == "Larves/Boogey" then
                local BoogeymanAI = FindFirstChild(Workspace.Section4.Monster, "BoogeymanAI");
                if BoogeymanAI then ESP.ESP(where, BoogeymanAI, {Color = RED, Text = "Boogeyman"}); end;
            end;
            ESP.Visible(where, true, true);
        end;
        Functions.B2C4BP1 = function()
            local ScreenGui = FindFirstChild(PSG, "ScreenGui");
            if ScreenGui then
                ScreenGui.Enabled = false;
                local Frame = FindFirstChild(ScreenGui, "Frame");
                if Frame then Frame.Visible = false; end;
            end;
            local Remote = FindFirstChild(Workspace.Section1.PlayerObjective, "Remote");
            if Remote then Remote:FireServer(1); end;
        end;
        Functions.B2C4BP2 = function()
            local spr = require(ReplicatedStorage._Libraries.spr);
            local Controllers = require(ReplicatedStorage.Client.Controllers);
            local targetScript = PSG["S2.5"].LocalScript;
            local Section = Workspace:WaitForChild("Section2.5");
            local TriviaGame = Section:WaitForChild("ChihiroMinigame"):WaitForChild("Trivia");
            local MonsterMother = TriviaGame:WaitForChild("Monster", HUGE99):WaitForChild("Mother", HUGE99);
            local SignalRemote = TriviaGame:WaitForChild("Signal");
            local TriviaUI = targetScript.Parent;
            local CreateCornerElement = function(isTop, isLeft)
                local canvasGroup = Instancen("CanvasGroup");
                canvasGroup.BackgroundTransparency = 1;
                canvasGroup.BorderSizePixel = 0;
                canvasGroup.ZIndex = 2;
                canvasGroup.Size = UDim2.fromScale(0.5, 0.5);
                canvasGroup.Position = UDim2.fromScale(isLeft and 0 or 1, isTop and 0 or 1);
                canvasGroup.Name = "";
                local aspectRatio = Instancen("UIAspectRatioConstraint");
                aspectRatio.AspectRatio = 1;
                aspectRatio.Parent = canvasGroup;
                local CreateFrame = function(isHorizontal)
                    local frame = Instancen("Frame");
                    frame.Size = UDim2.fromScale(isHorizontal and 1 or 0.1, isHorizontal and 0.1 or 1);
                    frame.BorderSizePixel = 0;
                    frame.BackgroundColor3 = WHITE;
                    frame.Name = "";
                    local corner = Instancen("UICorner");
                    corner.CornerRadius = UDim.new(0.5, 0);
                    corner.Parent = frame;
                    return frame;
                end;
                local horizontalFrame = CreateFrame(false);
                horizontalFrame.Position = UDim2.fromScale(isLeft and 0 or 1, 0);
                horizontalFrame.AnchorPoint = Vector2.new(isLeft and 0 or 1, 0);
                horizontalFrame.Parent = canvasGroup;
                local verticalFrame = CreateFrame(true);
                verticalFrame.Position = UDim2.fromScale(0, isTop and 0 or 1);
                verticalFrame.AnchorPoint = Vector2.new(0, isTop and 0 or 1);
                verticalFrame.Parent = canvasGroup;
                return {group = canvasGroup, x = horizontalFrame, y = verticalFrame, top = isTop, left = isLeft};
            end;
            local CreateCornerFolder = function(parent)
                local folder = Instancen("Folder");
                folder.Name = "";
                local cornerData = {corners = {}};
                for i = 1, 4 do
                    local corner = CreateCornerElement(i < 3, i % 2 ~= 0);
                    local group = corner.group;
                    group.AnchorPoint = Vector2.new(corner.left and 0 or 1, corner.top and 0 or 1);
                    group.GroupTransparency = 1;
                    group.Parent = folder;
                    tinsert(cornerData.corners, corner);
                end;
                function cornerData:animatePop()
                    for _, corner in self.corners do
                        local animOffset = Vector2.new(0.2, 0.2);
                        spr.target(corner.group, 0.5, 2, {AnchorPoint = Vector2.new(corner.left and 0 or 1, corner.top and 0 or 1) + animOffset * Vector2.new(corner.left and 1 or -1, corner.top and 1 or -1)});
                        tdelay(0.25, function()
                            local nextOffset = Vector2.new(0.25, 0.25);
                            spr.target(corner.group, 0.5, 3, {AnchorPoint = Vector2.new(corner.left and 0 or 1, corner.top and 0 or 1) + nextOffset * Vector2.new(corner.left and 1 or -1, corner.top and 1 or -1)});
                        end);
                    end;
                end;
                function cornerData:animateIn()
                    for _, corner in self.corners do
                        spr.target(corner.group, 1, 2, {AnchorPoint = Vector2.new(corner.left and 0 or 1, corner.top and 0 or 1), GroupTransparency = 1});
                    end;
                end;
                function cornerData:animateOut()
                    for _, corner in self.corners do
                        local animOffset = Vector2.new(0.25, 0.25);
                        spr.target(corner.group, 0.9, 2, {AnchorPoint = Vector2.new(corner.left and 0 or 1, corner.top and 0 or 1) + animOffset * Vector2.new(corner.left and 1 or -1, corner.top and 1 or -1), GroupTransparency = 0});
                    end;
                end;
                function cornerData:animateOutDrag()
                    for _, corner in self.corners do
                        local animOffset = Vector2.new(0.4, 0.4);
                        spr.target(corner.group, 1, 2, {AnchorPoint = Vector2.new(corner.left and 0 or 1, corner.top and 0 or 1) + animOffset * Vector2.new(corner.left and 1 or -1, corner.top and 1 or -1), GroupTransparency = 0});
                        tdelay(0.1, function() spr.target(corner.group, 1, 3, {GroupTransparency = 1}); end);
                    end;
                end;
                folder.Parent = parent;
                return cornerData;
            end;
            local cornerAnimation1 = CreateCornerFolder(TriviaUI.Questions);
            local cornerAnimation2 = CreateCornerFolder(TriviaUI.Questions);
            local cornerAnimation3 = CreateCornerFolder(TriviaUI.Questions);
            local buttons, buttonCallbacks, isInteractionEnabled = {}, {}, true;
            local ResetButtons = function()
                for _, callback in buttonCallbacks do callback(); end;
                for _, buttonData in buttons do
                    spr.stop(buttonData.Button);
                    spr.stop(buttonData.Button.UIStroke);
                    buttonData.Button.BackgroundTransparency = 0.1;
                    buttonData.Button.UIStroke.Transparency = 0.3;
                    buttonData.Button.UIStroke.Color = WHITE;
                    buttonData.Button.Size = UDim2.fromScale(1, 1);
                    spr.target(buttonData.Button.UIStroke, 1, 3, {Color = fromRGB(0, 0, 0)});
                    spr.target(buttonData.Button, 1, 3, {Size = UDim2.fromScale(0.8, 0.8)});
                    buttonData:SetAttribute("Selected", false);
                end;
            end;
            for index, buttonFrame in TriviaUI.Selectors:GetChildren() do
                if buttonFrame:IsA("Frame") then
                    local UpdateButtonState = function()
                        local isSelected = buttonFrame:GetAttribute("Selected");
                        spr.target(buttonFrame.Button.UIStroke, 1, 3, {Color = isSelected and WHITE or fromRGB(0, 0, 0)});
                        spr.target(buttonFrame.Button, 1, 3, {Size = isSelected and UDim2.fromScale(0.9, 0.9) or UDim2.fromScale(0.8, 0.8)});
                    end;
                    tinsert(buttonCallbacks, UpdateButtonState);
                    buttonFrame:GetAttributeChangedSignal("Selected"):Connect(UpdateButtonState);
                    buttonFrame.Button.Activated:Connect(function()
                        if not isInteractionEnabled then
                            isInteractionEnabled = true;
                            SignalRemote:FireServer(1, index);
                            buttonFrame:SetAttribute("Selected", true);
                            cornerAnimation1:animatePop();
                            twait(0.4);
                            cornerAnimation1:animateIn();
                        end;
                    end);
                    tinsert(buttons, buttonFrame);
                end;
            end;
            local buttonPositions = {};
            for index, button in buttons do
                buttonPositions[index] = {Position = button.Position, AnchorPoint = button.AnchorPoint, From = button};
            end;
            local timerValue, isGlitchActive = 0, false;
            local StartTriviaGame = function(questionText, answers, glitchEnabled)
                if isInteractionEnabled then
                    tdelay(0.1, function()
                        cornerAnimation2:animateOutDrag();
                        twait(0.1);
                        cornerAnimation3:animateOutDrag();
                        twait(0.6);
                        cornerAnimation2:animateIn();
                        cornerAnimation3:animateIn();
                    end);
                end;
                TriviaUI.Questions.Visible = true;
                TriviaUI.Selectors.Visible = true;
                isInteractionEnabled = false;
                ResetButtons();
                isGlitchActive = glitchEnabled or false;
                for _, buttonData in buttonPositions do
                    buttonData.From.Position = buttonData.Position;
                    buttonData.From.AnchorPoint = buttonData.AnchorPoint;
                end;
                if timerValue == 0 then
                    tdefer(function()
                        while timerValue > 0 do
                            twait(1);
                            TriviaUI.Questions.Timer.Text = tostring(timerValue);
                            if isGlitchActive and (timerValue % 5 == 0 and #buttonPositions > 1) then
                                targetScript.GlitchSFX:Play();
                                local index1 = mrandom(1, #buttonPositions);
                                local index2;
                                repeat index2 = mrandom(1, #buttonPositions); until index2 and index2 ~= index1;
                                local button1, button2 = buttonPositions[index1], buttonPositions[index2];
                                local tempPos, tempAnchor = button2.From.Position, button2.From.AnchorPoint;
                                button2.From.Position = button1.From.Position;
                                button2.From.AnchorPoint = button1.From.AnchorPoint;
                                button1.From.Position = tempPos;
                                button1.From.AnchorPoint = tempAnchor;
                                button1.From.Button.Label.TextColor3 = fromRGB(0, 123, 255);
                                button2.From.Button.Label.TextColor3 = fromRGB(0, 123, 255);
                                tdelay(0.08333333333333333, function()
                                    button1.From.Button.Label.TextColor3 = WHITE;
                                    button2.From.Button.Label.TextColor3 = WHITE;
                                end);
                            end;
                            timerValue -= 1;
                        end;
                    end);
                end;
                timerValue = 20;
                TriviaUI.Questions.Timer.Text = tostring(timerValue);
                cornerAnimation1:animateOut();
                cornerAnimation1:animatePop();
                spr.target(TriviaUI.Questions, 1, 3, {BackgroundTransparency = 0.2});
                spr.target(TriviaUI.Questions.UIStroke, 1, 3, {Transparency = 0.3});
                spr.target(TriviaUI.Questions.Question, 1, 3, {TextTransparency = 0});
                spr.target(TriviaUI.Questions.Question.UIStroke, 1, 3, {Transparency = 0});
                TriviaUI.Questions.Question.Text = questionText;
                for index, answer in answers do buttons[index].Button.Label.Text = answer; end;
            end;
            local CurrentCamera, cameraConnection = Workspace.CurrentCamera, nil;
            local UpdateCamera = function()
                if TriviaGame:GetAttribute("Game") then
                    if not (cameraConnection and cameraConnection.Connected) then
                        cameraConnection = RunService.Heartbeat:Connect(function()
                            local cameraCFrame = CF(CurrentCamera.CFrame.Position, MonsterMother:GetPivot().Position + V3(0, 3, 0));
                            local x, y, _ = cameraCFrame:ToOrientation();
                            Controllers.camera:Enforce(Vector2.new(math.deg(x), math.deg(y)));
                        end);
                    end;
                elseif cameraConnection then
                    cameraConnection:Disconnect();
                    cameraConnection = nil;
                end;
            end;
            TriviaGame:GetAttributeChangedSignal("Game"):Connect(UpdateCamera);
            UpdateCamera();
            TriviaUI.Questions.BackgroundTransparency = 1;
            TriviaUI.Questions.UIStroke.Transparency = 1;
            TriviaUI.Questions.Question.TextTransparency = 1;
            TriviaUI.Questions.Question.UIStroke.Transparency = 1;
            SignalRemote.OnClientEvent:Connect(function(eventType, ...)
                if eventType == 0 then
                    StartTriviaGame(...);
                elseif eventType == 1 then
                    spr.target(TriviaUI.Questions, 1, 3, {BackgroundTransparency = 1});
                    spr.target(TriviaUI.Questions.UIStroke, 1, 3, {Transparency = 1});
                    spr.target(TriviaUI.Questions.Question, 1, 3, {TextTransparency = 1});
                    spr.target(TriviaUI.Questions.Question.UIStroke, 1, 3, {Transparency = 1});
                    TriviaUI.Selectors.Visible = false;
                elseif eventType == 2 then
                    TriviaUI:Destroy();
                elseif eventType == 3 then
                    local isCorrect = ...;
                    if isCorrect then TriviaGame.Correct:Play(); else TriviaGame.Wrong:Play(); end;
                end;
            end);
        end;
        Functions.GetBowLook = function(pos, spr)
            if not spr then return; end;
            local eye = spr.Handle.MagicArrow.CFrame.Position;
            return CF(eye, pos).LookVector;
        end;
        Functions.MagicArrowHit = function(self, Bow, Pos, cd)
            if not Bow or self.OnGoingArrow then return; end;
            self.OnGoingArrow = true;
            Bow.RemoteEvent:FireServer(0, true);
            twait(cd or 1);
            Bow.RemoteEvent:FireServer(0, false, self.GetBowLook(Pos, Bow));
            self.OnGoingArrow = false;
        end;
        Functions.B2C4Func = function(self, where)
            local root = getRoot();
            if not root then return; end;
            if where == "Cave" then
                Tp(root, Workspace.Section0.Cutscene.Trigger.CFrame);
            elseif where == "City/Auto" then
                Tp(root, Workspace.Section1.EnzukaiSneakSequence.GameStart.CFrame, 0.3);
                Tp(root, Workspace.Section1.OfficeTeleA.CFrame);
            elseif where == "City/Glass" then
                local CHs = GetChildren(Workspace.Section1.EnzukaiSneakSequence.Activators);
                for i = 1, #CHs do
                    if CHs[i].Parent then CHs[i]:Destroy(); end;
                end;
            elseif where == "Office/Talk" then
                Tp(root, CF(4449, 44, 1660));
            elseif where == "Office/Auto" then
                local Numbs = Workspace.Section1.PlayerObjective.CodeNumbers;
                local codextxt = {
                    [6] = Numbs["1stFloor"].SurfaceGui.Random,
                    [5] = Numbs["2ndFloor"].SurfaceGui.Random,
                    [4] = Numbs["3rdFloor"].SurfaceGui.Random,
                    [3] = Numbs["4thFloor"].SurfaceGui.Random,
                    [2] = Numbs["5thFloor"].SurfaceGui.Random,
                    [1] = Numbs["6thFloor"].SurfaceGui.Random,
                };
                Workspace.Section1.PlayerObjective.CodeDoor.Remote:FireServer(1, {});
                local c = {};
                for i = 1, 6 do tinsert(c, tonumber(codextxt[i].Text)); end;
                return Workspace.Section1.PlayerObjective.CodeDoor.Remote:FireServer(1, c);
            elseif where == "Office/Top" then
                local CHs = GetChildren(Workspace.Section1.Map.Barriers);
                for i = 1, #CHs do
                    if CHs[i].Parent then CHs[i]:Destroy(); end;
                end;
                local PieceA = Workspace.WHITE_FLAME_LANTERN.PieceA;
                local Ladder = Workspace.Section1.PlayerObjective.LADDERPROMPT;
                Tp(root, PieceA.CFrame, 0.3);
                fireproximityprompt(PieceA.ProximityPrompt);
                Tp(root, Ladder.CFrame, 0.3);
                fireproximityprompt(Ladder.ProximityPrompt);
            elseif where == "Mall/Talk" then
                local CHs = GetChildren(Workspace.Section2.WalkieTalkis);
                for i = 1, #CHs do
                    local v = CHs[i];
                    if v.Parent and v.Name == "WalkieTalkie" then Tp(root, v.CFrame, 0.3); fireproximityprompt(v.ProximityPrompt); end;
                end;
            elseif where == "Mall/Trigger" then
                Tp(root, Workspace.Section2.Floor1.TRIGGER.CFrame);
            elseif where == "Mall/Eyes" then
                local folders = GetChildren(Workspace.Section2.Floor1.TimedTrial);
                for i = 1, #folders do
                    local folder = folders[i];
                    if folder.Parent and folder.ClassName == "Folder" then
                        local CHs = GetChildren(folder);
                        for ir = 1, #CHs do
                            local v = CHs[ir];
                            local Root = v.Parent and v.Name == "EyePunch" and FindFirstChild(v, "RootPart");
                            local Prox = Root and FindFirstChild(Root, "ProximityPrompt");
                            if Prox then Tp(root, Root.CFrame, 0.3); fireproximityprompt(Prox); end;
                        end;
                    end;
                end;
            elseif where == "Mall/Grab" then
                local Base = Workspace.Section2.Speaker.SPEAKER;
                Tp(root, Base.CFrame, 0.3);
                fireproximityprompt(Base["Pick Up"]);
            elseif where == "Mall/Place" then
                Tp(root, CF(-1351, -120, -942), 0.3);
                Workspace.Section2.Speaker.Signal:FireServer();
            elseif where == "Mall/Chase1" then
                local CHs = {
                    CF(-2925, -154, -117), CF(-2925, -152, 20), CF(-2971, -153, 90), CF(-3010, -156, 58),
                    CF(-3010, -157, 1), CF(-3075, -161, 0), CF(-3078, -156, 44), CF(-3147, -163, 67),
                    CF(-3156, -165, 6), CF(-3231, -169, 8), CF(-3325, -174, 8), CF(-3373, -177, -8),
                    CF(-3452, -182, -41), CF(-3444, -182, -88), CF(-3424, -182, -148), CF(-3393, -181, -212),
                    CF(-3353, -181, -297), CF(-3319, -180, -374), CF(-3343, -183, -464), CF(-3401, -186, -505),
                    CF(-3392, -187, -558), CF(-3441, -191, -584), CF(-3468, -190, -531), CF(-3543, -195, -551),
                    CF(-3582, -197, -524), CF(-3619, -200, -608), CF(-3656, -203, -680), CF(-3710, -208, -784),
                    CF(-3671, -207, -880), CF(-3601, -206, -1059), CF(-3449, -197, -999), CF(-3241, -200, -902),
                };
                Tp(root, Workspace["Section2.5"].ChaseSequence.StartPoint.CFrame, 0.3);
                local TWEENINFONOW = TwInfo(1.3);
                for i = 1, #CHs do Tween({primary = root, goal = {CFrame = CHs[i]}, info = TWEENINFONOW}); end;
                Tween({primary = root, goal = {CFrame = Workspace["Section2.5"].ChaseSequence.EndPoint.CFrame}});
            elseif where == "Mall/Chase2" then
                Tp(root, Workspace["Section2.5"].ChaseSequence.SecondChaseStuff.ElevatorHit.CFrame);
            elseif where == "Car/Collect" then
                local CHs, Count = GetChildren(Workspace["Section2.5"].ChihiroMinigame.CarFixObjective.CarParts), 0;
                for i = 1, #CHs do
                    local v = CHs[i];
                    if v.Parent and IsA(v, "BasePart") then
                        local Prox = FindFirstChild(v, "ProximityPrompt");
                        if Prox and Prox.Enabled then
                            Count += 1;
                            Tp(root, v.CFrame, 0.3);
                            fireproximityprompt(Prox, 1);
                            if Count > 2 then break; end;
                        end;
                    end;
                end;
                local V8 = FindFirstChild(Workspace["Section2.5"].ChihiroMinigame.CarFixObjective.CarParts, "V8 Engine");
                local Base = V8 and V8["Meshes/ls9_Cube (2)"];
                if Base then Tp(root, Base.CFrame, 0.3); fireproximityprompt(Base.ProximityPrompt); end;
                Tp(root, CF(-1924, -96, 1597));
            elseif where == "Car/Answer" then
                if not self.MotherLabels then
                    self.MotherLabels = {
                        PSG["S2.5"].Selectors["3"].Button.Label,
                        PSG["S2.5"].Selectors["2"].Button.Label,
                        PSG["S2.5"].Selectors["1"].Button.Label,
                    };
                end;
                local Answers, Labels = self.AnsweredMother, self.MotherLabels;
                for i, answer in next, Answers do
                    if str.find(PSG["S2.5"].Questions.Question.Text, i) then
                        for ri = 1, 3 do
                            if Labels[ri].Text == answer then
                                Workspace["Section2.5"].ChihiroMinigame.Trivia.Signal:FireServer(1, tonumber(Labels[ri].Parent.Parent.Name));
                                return pcall(function() TextChatService.TextChannels.RBXGeneral:SendAsync(answer); end);
                            end;
                        end;
                    end;
                end;
            elseif where == "Draw/Outside" then
                Tp(root, CF(-35, -431, 9154));
            elseif where == "Draw/Inside" then
                Tp(root, CF(87, -430, 9267));
            elseif where == "Draw/Tp" then
                local PaintStations = Workspace.Section3.PaintPuzzle;
                local CHs = {
                    PaintStations.PaintStation_A.Pad,
                    PaintStations.PaintStation_B.Pad,
                    PaintStations.PaintStation_C.Pad,
                    PaintStations.PaintStation_D.Pad,
                };
                for i = 1, #CHs do
                    local Prox = CHs[i].Parent and FindFirstChild(CHs[i], "Draw");
                    if Prox and Prox.Enabled then return Tp(root, Prox.Parent.CFrame); end;
                end;
            elseif where == "Draw/Draw" then
                if not self.Paints then
                    local pLib = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "Assets/Paintings.lua", "Paintings.lua", "TTJYStudioERA@Paintings#1.0");
                    local pData = pLib and pLib() or nil;
                    self.Paints = pData and pData.Paints or nil;
                    self.PaintPoses = pData and pData.Poses or nil;
                end;
                local Paints = self.Paints;
                if not Paints then return; end;
                local CHs = GetChildren(Workspace.Section3.PaintPuzzle);
                for i = 1, #CHs do
                    local Pad = CHs[i].Parent and FindFirstChild(CHs[i], "Pad");
                    if Pad and dist(Pad.Position) <= 10 then
                        local obj = FindFirstChildWhichIsA(Pad, "Decal");
                        local target = obj and tonumber(obj.Texture:gsub("rbxassetid://", ""));
                        local Pos = target and self.PaintPoses and self.PaintPoses[target];
                        if Pos and Paints[target] then
                            for _, p in next, Paints[target] do Pad.Controls.Draw:FireServer(Pos, p[1], p[2]); end;
                        end;
                    end;
                end;
            elseif where == "Draw/Pillar" then
                local CHs = GetChildren(Workspace.Section3.MagicPillars);
                for i = 1, #CHs do
                    local v = CHs[i];
                    if v.Parent and v.Name == "Pillar" and not v.Text.SurfaceGui.Enabled then
                        return Tp(root, v.PillarBase.CFrame);
                    end;
                end;
            elseif where == "Draw/Item" then
                local CHs = GetChildren(Workspace.WHITE_FLAME_LANTERN.PieceDnE);
                for i = 1, #CHs do
                    local v = CHs[i];
                    if v.Parent and (v.Name == "PieceD" or v.Name == "PieceE") then
                        local Prox = FindFirstChild(v, "ProximityPrompt");
                        if Prox then Tp(root, v.CFrame, 0.3); fireproximityprompt(Prox); end;
                    end;
                end;
            elseif where == "Godmode" then
                if sethiddenproperty then
                    pcall(sethiddenproperty, selff, "MaxSimulationRadius", 10000);
                    pcall(sethiddenproperty, selff, "SimulationRadius", 10000);
                end;
                local CHs = {self.Tsukiya2, self.Rin2, self.Tenome2};
                for i = 1, #CHs do
                    local v = CHs[i];
                    if v and v.Parent then
                        local Root = FindFirstChild(v, "HumanoidRootPart");
                        local Hitbox = FindFirstChild(v, "Hitbox");
                        if Root then Root.CanTouch = false; end;
                        if Hitbox then Hitbox.CanTouch = false; end;
                    end;
                end;
                local EnzukaiRyu = FindFirstChild(Workspace.Section4.BossMonster, "EnzukaiRyu");
                local EnzHit1 = EnzukaiRyu and FindFirstChild(EnzukaiRyu, "Hitbox");
                local Enzukai2 = FindFirstChild(Workspace.Section4.Monster, "Enzukai2");
                local EnzHit2 = Enzukai2 and FindFirstChild(Enzukai2, "Hitbox");
                if EnzHit1 then EnzHit1.CanTouch = false; end;
                if EnzHit2 then EnzHit2.CanTouch = false; end;
            elseif where == "Survivors" then
                local CHs = GetChildren(Workspace.Section4.Rescue.NPCs);
                for i = 1, #CHs do
                    local v = CHs[i];
                    if v.Parent and v.Name == "Pose" then
                        local Base = FindFirstChild(v, "HumanoidRootPart");
                        local Prox = Base and FindFirstChild(Base, "ProximityPrompt");
                        if Prox then Tp(root, Base.CFrame, 0.3); fireproximityprompt(Prox); end;
                        if i > 4 then break; end;
                    end;
                end;
                Tp(root, CF(-98, 3, -2338));
            end;
        end;
        Functions.B2C4ESP = function(self, where, state)
            if not state then return ESP.Visible(where, false); end;
            if where == "City/Glass" then
                local CHs = GetChildren(Workspace.Section1.EnzukaiSneakSequence.Activators);
                for i = 1, #CHs do
                    if CHs[i].Parent then ESP.ESP(where, CHs[i], {Color = RED, Text = "Glass"}); end;
                end;
            elseif where == "City/Enzukai" then
                ESP.ESP(where, Workspace.Section1.EnzukaiSneakSequence.Monster.Enzukai, {Color = RED, Text = "Enzukai"});
            elseif where == "Mall/Coins" then
                local CHs = GetChildren(Workspace.Section2.Floor2.Coins);
                for i = 1, #CHs do
                    local v = CHs[i];
                    local Prox = v.Parent and FindFirstChild(v, "ProximityPrompt");
                    if Prox then
                        local obj = ESP.ESP(where, v, {Color = (not Prox.Enabled) and GREEN or YELLOW, Text = "Coin"});
                        if obj and not ESPPropSignals[Prox] then
                            ESPPropSignals[Prox] = PropChangeSignal(Prox, "Enabled"):Connect(function()
                                obj.UpdateColor((not Prox.Enabled) and GREEN or YELLOW);
                            end);
                        end;
                    end;
                end;
            elseif where == "Mall/Talk" then
                local CHs = GetChildren(Workspace.Section2.WalkieTalkis);
                for i = 1, #CHs do
                    local v = CHs[i];
                    if v.Parent and v.Name == "WalkieTalkie" and FindFirstChild(v, "ProximityPrompt") then
                        ESP.ESP(where, v, {Color = WHITE, Text = v.Name});
                    end;
                end;
            elseif where == "Mall/Monsters" then
                local CHs = {
                    Workspace.Section2.Floor3.Monster.Tsukiya,
                    Workspace.Section2.Floor1.Monster.Tenome,
                    Workspace.Section2.Floor2.Monster.Rin,
                };
                for i = 1, #CHs do
                    if CHs[i] and CHs[i].Parent then ESP.ESP(where, CHs[i], {Color = RED, Text = CHs[i].Name}); end;
                end;
            elseif where == "Draw/Senzai" then
                local Senzai = FindFirstChild(Workspace.Section3.Monster, "Senzai");
                if Senzai then ESP.ESP(where, Senzai, {Color = RED, Text = "Senzai"}); end;
            elseif where == "Draw/Ingredients" then
                local CHs = GetChildren(Workspace.Section3.PaintPuzzle.Ingredients);
                for i = 1, #CHs do
                    local v = CHs[i];
                    local Prox = v.Parent and FindFirstChild(v, "ProximityPrompt");
                    if Prox then
                        local col = (v.Name == "Orchid") and (Prox.Enabled and PURPLE or WHITE) or (Prox.Enabled and BLUE or WHITE);
                        local obj = ESP.ESP(where, v, {Color = col, Text = v.Name});
                        if obj and not ESPPropSignals[Prox] then
                            ESPPropSignals[Prox] = PropChangeSignal(Prox, "Enabled"):Connect(function()
                                if not Prox.Enabled then return obj.UpdateColor(WHITE); end;
                                obj.UpdateColor((v.Name == "Orchid") and PURPLE or BLUE);
                            end);
                        end;
                    end;
                end;
            elseif where == "Draw/Drawings" then
                local PaintStations = Workspace.Section3.PaintPuzzle;
                local CHs = {
                    PaintStations.PaintStation_A.Pad,
                    PaintStations.PaintStation_B.Pad,
                    PaintStations.PaintStation_C.Pad,
                    PaintStations.PaintStation_D.Pad,
                };
                for i = 1, #CHs do
                    local v = CHs[i];
                    local Prox = v.Parent and FindFirstChild(v, "Draw");
                    if Prox then
                        local obj = ESP.ESP(where, v, {Color = Prox.Enabled and YELLOW or GREEN, Text = v.Name});
                        if obj and not ESPPropSignals[Prox] then
                            ESPPropSignals[Prox] = PropChangeSignal(Prox, "Enabled"):Connect(function()
                                obj.UpdateColor(Prox.Enabled and YELLOW or GREEN);
                            end);
                        end;
                    end;
                end;
            elseif where == "Survivors" then
                local CHs = GetChildren(Workspace.Section4.Rescue.NPCs);
                for i = 1, #CHs do
                    local v = CHs[i];
                    if v.Parent and v.Name == "Pose" then ESP.ESP(where, v, {Color = GREEN, Text = v.Name}); end;
                end;
            elseif where == "Followers" then
                local CHs = {self.Tsukiya2, self.Rin2, self.Tenome2};
                for i = 1, #CHs do
                    local v = CHs[i];
                    if v and v.Parent then ESP.ESP(where, v, {Color = RED, Text = v.Name}); end;
                end;
            end;
            ESP.Visible(where, true, true);
        end;
        Functions.B3C1Func = function(self, where)
            local root = getRoot();
            if not root then return; end;
            if where == "City/Kill" then
                local CHs = GetChildren(Workspace.Section1.Grunts);
                for i = 1, #CHs do
                    local v = CHs[i];
                    local sRE = v.Parent and v.ClassName == "Model" and FindFirstChild(v, "RemoteEvent");
                    if sRE then
                        while v.Parent and sRE.Parent do
                            if self:ToolNow("Gun") then
                                Tp(root, GetPivot(v) * CF(0, 40, 0));
                                ReplicatedStorage.GunAction:FireServer("fire");
                                sRE:FireServer();
                            end;
                            twait();
                        end;
                    end;
                end;
            elseif where == "City/Body" then
                local Bodies = GetChildren(Workspace.Section1.DeadCivilians);
                for i = 1, #Bodies do
                    local v = Bodies[i];
                    local rPart = v.Parent and FindFirstChild(v, "HumanoidRootPart");
                    local Prox = rPart and FindFirstChild(rPart, "ProximityPrompt");
                    if Prox then Tp(root, Prox.Parent.CFrame, 0.3); fireproximityprompt(Prox); end;
                end;
                return Tp(root, CF(81, 9.3, 224));
            elseif where == "City/Mika" then
                Tp(root, Workspace.Section1.Monster.Trigger.CFrame);
            elseif where == "City/Hideo" then
                Tp(root, GetPivot(Workspace.Section1.HideoScene.Hideo2));
            elseif where == "City/Cutter" then
                local Prox = Workspace.Section1.SchoolGatePart.Truck.BoltCutter.Main.ProximityPrompt;
                Tp(root, Prox.Parent.CFrame);
                fireproximityprompt(Prox);
            elseif where == "City/Cut" then
                local Prox = Workspace.Section1.SchoolGatePart.Gate.Chain.PromptPart.ProximityPrompt;
                Tp(root, Prox.Parent.CFrame, 0.3);
                for _ = 1, 4 do fireproximityprompt(Prox); end;
            elseif where == "School/Med" then
                fireproximityprompt(Workspace.Section2.Items.Bandage.Handle.ProximityPrompt);
            elseif where == "School/Heal" then
                local sRE = ReplicatedStorage.modules.Packet.Reliable;
                sRE:FireServer("Section2/HideoMinigameStarted");
                sRE:FireServer("Section2/HideoHealed");
                return sRE:FireServer("Section2/HideoMinigameEnded");
            elseif where == "School/Note" then
                Tp(root, CF(142, 20, 504), 0.3);
                fireproximityprompt(Workspace.Section2.MAINOBJECTIVE.Locker.LockerDoor.ProximityPart.ProximityPrompt);
                Tp(root, CF(142, 20, 504), 0.3);
                fireproximityprompt(Workspace.Section2.MAINOBJECTIVE.Diary.ProximityPrompt, 0.3);
            elseif where == "School/Freeze" then
                local CHs = GetChildren(Workspace.Section2.MAINOBJECTIVE2.Spiders);
                for i = 1, #CHs do
                    local v = CHs[i];
                    local RootPart = v.Name == "AkariSpider" and FindFirstChild(v, "RootPart");
                    local Bones = RootPart and FindFirstChild(RootPart, "Bone");
                    if Bones then Bones:Destroy(); end;
                end;
            elseif where == "School/Spider" then
                local obj2 = FindFirstChild(Workspace.Section2, "MAINOBJECTIVE2");
                local spiders = obj2 and FindFirstChild(obj2, "Spiders");
                if not spiders then return; end;
                local s2Monster = FindFirstChild(Workspace.Section2, "Monster");
                local s2Rage = FindFirstChild(Workspace.Section2, "Rage");
                local Akari = (s2Monster and (FindFirstChild(s2Monster, "AkariNM") or FindFirstChild(s2Monster, "Akari")))
                    or (s2Rage and (FindFirstChild(s2Rage, "AkariRageNM", true) or FindFirstChild(s2Rage, "AkariRage", true)));
                local akariHit = Akari and Akari.Parent and (FindFirstChild(Akari, "Hitbox") or FindFirstChild(Akari, "HumanoidRootPart"));
                local CHs = GetChildren(spiders);
                for i = 1, #CHs do
                    local v = CHs[i];
                    if v.Parent and v.Name == "AkariSpider" then
                        local Hitbox = FindFirstChild(v, "Hitbox");
                        local sRE = Hitbox and FindFirstChild(Hitbox, "RemoteEvent");
                        if Hitbox and sRE and not (akariHit and distOf(akariHit, Hitbox, 60)) then
                            Tp(root, Hitbox.CFrame, 0.3);
                            for _ = 1, 50 do
                                if not Hitbox.Parent or not sRE.Parent then break; end;
                                if akariHit and akariHit.Parent and distOf(akariHit, root, 60) then Tp(root, CF(142, 20, 504)); break; end;
                                if self:ToolNow("Gun") then
                                    Tp(root, Hitbox.CFrame);
                                    ReplicatedStorage.GunAction:FireServer("fire");
                                    sRE:FireServer();
                                    twait();
                                end;
                            end;
                        end;
                    end;
                end;
            elseif where == "School/Exit" then
                Tp(root, CF(175, 8, 508), 0.3);
                fireproximityprompt(Workspace.Section2.School.Doors.ExitDoor.ProxPart.ProximityPrompt);
            elseif where == "School/Forest" then
                Tp(root, CF(-197, 50, 338));
            elseif where == "Forest/Cave" then
                Tp(root, Workspace.Section3.Trigger.CFrame, 1);
                Tp(root, Workspace.Section3.OBJECTIVE.Trigger2.CFrame);
            elseif where == "Forest/Generator" then
                local CHs = GetChildren(Workspace.Section3.OBJECTIVE.Circuits);
                for i = 1, #CHs do
                    local v = CHs[i];
                    if v.Parent and v.Name == "CircuitPillar" then
                        v.CollisionPart.CanCollide = false;
                        Tp(root, v.CollisionPart.CFrame, 0.3);
                        fireproximityprompt(v.PromptPart.ProximityPrompt);
                        for _ = 1, 3 do
                            if GetAttribute(v, "CurrentRound") == 4 then return; end;
                            ReplicatedStorage.modules.Packet.Reliable:FireServer("Section3/CircuitRoundComplete", v);
                        end;
                    end;
                end;
            elseif where == "IJO/Keycard" then
                local Prompt = Workspace.Section4.Lab.Floor1.Entrance.IDCARD.ProximityPrompt;
                Tp(root, Prompt.Parent.CFrame, 0.3);
                fireproximityprompt(Prompt);
            elseif where == "IJO/PASS" then
                ReplicatedStorage.modules.Packet.Unreliable:FireServer("Section4/LaptopSubmit", Workspace.Section4.Lab.Floor1.Objective.StickyNote.PASSWORD.SurfaceGui.RandomNumber.Text);
            elseif where == "IJO/C4" then
                local CHs = GetChildren(Workspace.Section4.Lab.Floor1.Objective2.C4Explode);
                for i = 1, #CHs do
                    local v = CHs[i];
                    local Prox = v.Parent and v.Name == "C4Bomb" and FindFirstChild(v, "ProximityPrompt");
                    if Prox and Prox.Enabled then Tp(root, v.CFrame, 0.3); fireproximityprompt(Prox, 1); end;
                end;
            elseif where == "IJO/C4_2" then
                Tween({primary = root, goal = {CFrame = CF(-4147, 107, 2154)}, info = TwInfo(3)});
                Tween({primary = root, goal = {CFrame = CF(-4143, 107, 2501)}, info = TwInfo(3)});
                local CHs = GetChildren(Workspace.Section4.Lab.Floor1.Objective3.C4Explode);
                for i = 1, #CHs do
                    local v = CHs[i];
                    local Prox = v.Parent and v.Name == "C4Bomb" and FindFirstChild(v, "ProximityPrompt");
                    if Prox and Prox.Enabled then Tp(root, v.CFrame, 0.3); fireproximityprompt(Prox, 1); end;
                end;
            elseif where == "IJO/Exit" then
                Tp(root, CF(-3379, -300, 4451));
            elseif where == "IJO/Terminal" then
                local HogoGuntai = FindFirstChild(Workspace.Section4.Monster, "HogoGuntai");
                local CHs = GetChildren(Workspace.Section4.Lab.CleanseRoomObjective.ShapeTerminals);
                for i = 1, #CHs do
                    local v = CHs[i];
                    if v.Parent and str.find(v.Name, "Terminal") then
                        local PromptPart = FindFirstChild(v, "PromptPart");
                        local Prox = PromptPart and FindFirstChild(PromptPart, "ProximityPrompt");
                        if Prox and Prox.Enabled and not (HogoGuntai and distOf(HogoGuntai.Hitbox, Prox.Parent, 60)) then
                            Tp(root, Prox.Parent.CFrame, 0.3);
                            fireproximityprompt(Prox);
                            twait(0.3);
                            Tp(root, CF(-3389, -298, 4390), 1);
                            ReplicatedStorage.modules.Packet.Reliable:FireServer("ShapeTerminal/RoundComplete", v);
                            ReplicatedStorage.modules.Packet.Reliable:FireServer("ShapeTerminal/Release", v);
                        end;
                    end;
                end;
                Tp(root, CF(-3389, -298, 4390));
            elseif where == "IJO/Valve" then
                local HogoGuntai = FindFirstChild(Workspace.Section4.Monster, "HogoGuntai");
                local CHs = GetChildren(Workspace.Section4.Lab.CleanseRoomObjective.Valves);
                for i = 1, #CHs do
                    local v = CHs[i];
                    if v.Parent and v.ClassName == "Model" then
                        local Icon = v.Notification.Icon;
                        if Icon.Enabled then
                            local Chs = GetChildren(v);
                            while Icon.Enabled do
                                Tp(root, Icon.Parent.CFrame);
                                for c = 1, #Chs do
                                    local v2 = Chs[c];
                                    if v2 and v2.Name == "Turners" then
                                        local Prompt = FindFirstChild(v2, "Right");
                                        if Prompt and HogoGuntai and distOf(HogoGuntai.Hitbox, Prompt.Parent, 60) then
                                            return Tp(root, CF(-3389, -298, 4390));
                                        elseif Prompt then
                                            Tp(root, Icon.Parent.CFrame);
                                            fireproximityprompt(Prompt);
                                        end;
                                    end;
                                end; twait(0.03);
                            end;
                        end;
                    end;
                end;
            elseif where == "IJO/Threat" then
                ReplicatedStorage.modules.Packet.Reliable:FireServer("Section4/LockdownSkillCheckHit");
            elseif where == "Water/Stair" then
                Tp(root, Workspace.Section5.StairsSection.EndTrigger.CFrame);
            elseif where == "Water/Main" then
                local MainSwitch = Workspace.Section5.MainObjective.PowerSwitch.RootPart.ProximityPrompt;
                Tp(root, MainSwitch.Parent.CFrame, 0.3);
                fireproximityprompt(MainSwitch, 1);
            elseif where == "Water/Wire" then
                local sRE = ReplicatedStorage.modules.Packet.Reliable;
                local CHs = GetChildren(Workspace.Section5.MainObjective.Boxes);
                for i = 1, #CHs do
                    local box = CHs[i];
                    if box.Parent and box.Name == "WireBox" and box.PromptPart.ProximityPrompt.Enabled then
                        sRE:FireServer("Section5/WireBoxClaim", box);
                        sRE:FireServer("Section5/WireBoxClaim", box);
                        for _, v in next, GetChildren(box.Bolt) do
                            if v.Name == "Screw" then sRE:FireServer("Section5/WireBoxScrewDone", v); end;
                        end;
                        for _, v in next, GetChildren(box.Cuttable) do
                            if v.Name == "Cut" then sRE:FireServer("Section5/WireBoxCutDone", v); end;
                        end;
                        sRE:FireServer("Section5/WireBoxComplete", box);
                    end;
                end;
            end;
        end;
        Functions.B3C1ESP = function(self, where, state)
            if not state then return ESP.Visible(where, false); end;
            if where == "City/Gatas" then
                local CHs = GetChildren(Workspace.Section1.Grunts);
                for i = 1, #CHs do
                    local v = CHs[i];
                    if v.Parent and v.ClassName == "Model" then ESP.ESP(where, v, {Color = RED, Text = v.Name}); end;
                end;
            elseif where == "City/Bodies" then
                local Bodies = GetChildren(Workspace.Section1.DeadCivilians);
                for i = 1, #Bodies do
                    local v = Bodies[i];
                    if v.Parent then
                        local rPart = FindFirstChild(v, "HumanoidRootPart");
                        local Prox = rPart and FindFirstChild(rPart, "ProximityPrompt");
                        local obj = ESP.ESP(where, v, {Color = Prox and YELLOW or GREEN, Text = v.Name});
                        if Prox and obj and not ESPPropSignals[Prox] then
                            ESPPropSignals[Prox] = Prox.Destroying:Once(function() obj.UpdateColor(GREEN); end);
                        end;
                    end;
                end;
            elseif where == "Akari" then
                local Akari = FindFirstChild(Workspace.Section2.Monster, "AkariNM") or FindFirstChild(Workspace.Section2.Monster, "Akari")
                    or FindFirstChild(Workspace.Section2.Rage, "AkariRageNM", true) or FindFirstChild(Workspace.Section2.Rage, "AkariRage", true);
                if Akari then ESP.ESP(where, Akari, {Color = RED, Text = Akari.Name}); end;
            elseif where == "Mizuno" then
                local Mizuno = FindFirstChild(Workspace.Section3.Monster, "Mizuno") or FindFirstChild(Workspace.Section3.Monster, "MizunoNM");
                if Mizuno then ESP.ESP(where, Mizuno, {Color = RED, Text = "Mizuno"}); end;
            elseif where == "Terminal" then
                local CHs = GetChildren(Workspace.Section4.Lab.CleanseRoomObjective.ShapeTerminals);
                for i = 1, #CHs do
                    local v = CHs[i];
                    if v.Parent and v.Name == "Terminal" then ESP.ESP(where, v, {Color = WHITE, Text = "Terminal"}); end;
                end;
            elseif where == "BoulderSeal" then
                ESP.ESP(where, Workspace.Section4.Lab.Floor1.Objective2.C4Explode.BoulderSeal, {Color = GREEN, Text = "Seal"});
            elseif where == "HogoGuntai" then
                ESP.ESP(where, Workspace.Section4.Monster.HogoGuntai, {Color = RED, Text = "HogoGuntai"});
            elseif where == "Baigai" then
                ESP.ESP(where, Workspace.Section5.Monster.Baigai, {Color = RED, Text = "Baigai"});
            end;
            ESP.Visible(where, true, true);
        end;
        Functions.NMCSFunc = function(self, where, tbl)
            local REs = ReplicatedStorage.modules.Packet.Reliable;
            local root = getRoot();
            if where == "1/Darts" then
                local Cords = {
                    {-0.88143342681816828, 0.87117157036754522}, {-0.40142137418766055, 0.91716707364216832},
                    {0.041346730334789528, 0.8769210384745052}, {0.39722330242307746, 0.87692111900152425},
                    {0.91447760427951508, 0.93441523638199131}, {0.88964793123131491, 0.17548872773929206},
                    {0.46343281770698325, 0.071998462868049354}, {-0.074516259216243566, 0.066249321902104238},
                    {-0.35176052119367995, 0.049001199425790821}, {-0.89798600124604222, 0.16398952981256001},
                    {-0.90212515911099733, -0.84791254881688827}, {-0.41797322414554394, -0.84791254881688827},
                    {0.086870269239940817, -0.84791287092496448}, {0.3848092483265671, -0.84791279039794543},
                    {0.85654341990915883, -0.8594110018686939},
                };
                for i = 1, #Cords do
                    REs:FireServer("Section1/DartsThrow", Cords[i][1], Cords[i][2]);
                    twait(0.3);
                end;
            elseif where == "1/Ring" then
                local Cords = {
                    {0.025000014497587892, 0.075852090323513199}, {-0.48124999568487214, 0.090211719613183625},
                    {0.43541668060546079, 0.089783043685284517}, {0.0083333444781597057, 0.4083325663073496},
                    {-0.35625002564241487, 0.43911111371761014}, {0.45416664673636364, 0.39147921583869238},
                };
                for i = 1, #Cords do
                    REs:FireServer("Section1/RingThrow", Cords[i][1], Cords[i][2]);
                    twait(1);
                end;
            elseif where == "1/Clowns" then
                for i = 1, #tbl do
                    local v = tbl[i];
                    if v.Parent and GetAttribute(v, "Active") then REs:FireServer("Section1/Whack", v); end;
                end;
            elseif where == "1/Hammer" then
                return REs:FireServer("Section1/HighStrikerClick");
            elseif where == "1/Dunk" then
                return REs:FireServer("Section1/DunkThrow", 0.27402551854143786, -0.0085155691596274265);
            elseif where == "1/Basketball" then
                REs:FireServer("Section1/BasketballHold");
                twait(0.997);
                REs:FireServer("Section1/BasketballRelease", 0.997);
            elseif where == "1/Golf" then
                Workspace.Section1.Games.MiniGolf.GolfBall.CFrame = Workspace.Section1.Games.MiniGolf.Hole.CFrame;
            elseif where == "2/Moon" then
                local P3 = Workspace.Section2.MainObjective.Puzzle3;
                if GetAttribute(P3, "Complete") then return; end;
                local Prox = P3.PromptPart.ProximityPrompt;
                Tp(root, Prox.Parent.CFrame, 0.3);
                fireproximityprompt(Prox);
                for i = 1, 8 do REs:FireServer("Section2/MoonPuzzleProgress", i); end;
                REs:FireServer("Section2/MoonPuzzleComplete");
            elseif where == "2/Star" then
                local P4 = Workspace.Section2.MainObjective.Puzzle1;
                if GetAttribute(P4, "Complete") then return; end;
                local Prox = P4.PromptPart.ProximityPrompt;
                Tp(root, Prox.Parent.CFrame, 0.3);
                fireproximityprompt(Prox);
                for i = 1, 5 do REs:FireServer("Section2/StarPuzzleProgress", i); end;
                REs:FireServer("Section2/StarPuzzleComplete");
            elseif where == "2/Tarrot" then
                local P4 = Workspace.Section2.MainObjective.Puzzle4;
                if GetAttribute(P4, "Complete") then return; end;
                local Prox = P4.PromptPart.ProximityPrompt;
                Tp(root, Prox.Parent.CFrame, 0.3);
                fireproximityprompt(Prox);
                twait(0.3);
                for i = 1, 5 do REs:FireServer("Section2/TarotPuzzleProgress", i); end;
                REs:FireServer("Section2/TarotPuzzleComplete");
            elseif where == "2/Statue" then
                local CProx, Orders, Eyes = self.EYEConduct, self.Orders, self.Eyes;
                if not CProx or not CProx.Enabled or not Orders or #Orders == 0 then return; end;
                for i = 1, #Orders do
                    local Eye = Eyes[Orders[i]];
                    if Eye then Tp(root, Eye.S.Part.CFrame, 0.3); fireproximityprompt(Eye.S.Prompt.ProximityPrompt); end;
                end;
                tclear(Orders);
                twait(2);
            elseif where == "3/Boss" then
                Tp(root, Workspace.Section3.DimitraBOSS.PlayerHitbox.CFrame);
                REs:FireServer("MagicAxe/SwingHit");
            end;
        end;
        Functions.KenFunc = function(self, where)
            local root = getRoot();
            if not root then return; end;
            if where == "Lever" then
                local Base = Workspace.Intro.Task.Lever.Base;
                CAMERAOBJECT = Base;
                Tp(root, Base.CFrame, 0.3);
                tdelay(0.5, function() fireproximityprompt(Base.ProximityPrompt); end);
                self:CKey(VirtualInputManager, Enum.KeyCode.E);
                CAMERAOBJECT = EMPTY_OBJECT;
            elseif where == "Note" then
                local Note = Workspace.Note.Note;
                CAMERAOBJECT = Note;
                Tp(root, Note.CFrame, 0.3);
                tdelay(0.5, function() fireproximityprompt(Note.ProximityPrompt); end);
                self:CKey(VirtualInputManager, Enum.KeyCode.E);
                CAMERAOBJECT = EMPTY_OBJECT;
            elseif where == "TpLab" then
                Tp(root, CF(27, 3, 104));
            elseif where == "TpWire" then
                Tp(root, CF(105, 3, -133));
            elseif where == "TpExit" then
                Tp(root, CF(16, 3, -214));
            elseif where == "RealExit" then
                Tp(root, CF(340, 4, -513));
            end;
        end;
        Functions.JigokuFunc = function(self, where)
            local root = getRoot();
            if where == "AutoFind" then
                if Chapter == "Lobby" then
                    QueueInfo({Jigoku = true});
                    ReplicatedStorage.LobbyInterface.Networking.Lobby:FireServer("SingleplayerTeleport", {Chapter = 1, Mode = "Nightmare", Book = "Control"});
                elseif PlaceId == 6479231833 then
                    local IdleNPC = WaitForChild(Workspace, "IdleNPC", 5 + mclamp(self.GetPing(), 0, 100));
                    if not Config.Jigoku.AutoFind then return; end;
                    if not IdleNPC then
                        QueueInfo({Jigoku = true});
                        TeleportService:Teleport(6243699076, selff);
                        return;
                    end;
                    Tp(root, WaitForChild(IdleNPC, "HumanoidRootPart").CFrame, 0.3);
                    fireproximityprompt(IdleNPC.HumanoidRootPart.PromptPoint.ProximityPrompt);
                    twait(0.3 + mclamp(self.GetPing(), 0, 100));
                    ReplicatedStorage.Dialog.Complete:FireServer();
                    ReplicatedStorage.Option.Vote:FireServer("3");
                end;
            elseif where == "Talk" then
                Tp(root, CF(607.54, 11.91, 1080));
            elseif where == "Complete" then
                local CHs = GameAI and GetChildren(GameAI.Souls) or {};
                for i = 1, #CHs do
                    local v = CHs[i];
                    local Prox = v.Parent and FindFirstChild(v, "ProximityPrompt");
                    if Prox and Prox.Enabled then Tp(root, v.CFrame, 0.3); fireproximityprompt(Prox); end;
                end;
            end;
        end;
        Functions.JigokuESP = function(where, state)
            if not state then return ESP.Visible(where, false); end;
            if where == "Souls" then
                local CHs = GameAI and GetChildren(GameAI.Souls) or {};
                for i = 1, #CHs do
                    local v = CHs[i];
                    local Prox = v.Parent and FindFirstChild(v, "ProximityPrompt");
                    if Prox and Prox.Enabled then ESP.ESP(where, v, {Color = WHITE, Text = "."}); end;
                end;
            elseif where == "Shinigami" then
                ESP.ESP(where, Workspace.GameAI.AI.HumanoidRootPart, {Color = RED, Text = "Shinigami"});
            end;
            ESP.Visible(where, true, true);
        end;
        Functions.EgaoFunc = function(where, count)
            local root = getRoot();
            if where == "AutoFind" then
                if Chapter == "Lobby" then
                    QueueInfo({Egao = true});
                    ReplicatedStorage.LobbyInterface.Networking.Lobby:FireServer("SingleplayerTeleport", {Chapter = 1, Mode = "Normal", Book = "Rage"});
                elseif Chapter == "B3C1" then
                    if count == nil then
                        local Intro = WaitForChild(Workspace, "IntroCutscene", HUGE99);
                        repeat twait(0.1); until not Intro or not Intro.Parent or not FindFirstChild(Intro, "SpawnBox");
                    end;
                    if Config.Egao.AutoFind then
                        if count == nil then
                            Tween({primary = root, goal = {CFrame = CF(-175, 7, -80)}, info = TwInfo(3)});
                            Tween({primary = root, goal = {CFrame = CF(-175, 7, -21)}, info = TwInfo(3)});
                        elseif count == 1 then
                            for _ = 1, 3 do Tp(root, CF(-3652, 8, 295), 1); end;
                            Tween({primary = root, goal = {CFrame = CF(-3658, 8, 372)}, info = TwInfo(3)});
                        end;
                        pcall(function() firetouchinterest(root, Workspace.EgaoSpawns.Part, 0); end);
                        local ISEGAO = false;
                        PSG.EgaoPulseText.Frame:GetPropertyChangedSignal("Visible"):Connect(function() ISEGAO = true; end);
                        tdelay(5 + mclamp(Functions.GetPing(), 0, 100), function()
                            if not ISEGAO then
                                if count == nil then
                                    Functions.EgaoFunc("AutoFind", 1);
                                elseif count == 1 then
                                    QueueInfo({Egao = true});
                                    TeleportService:Teleport(6243699076, selff);
                                end;
                            else
                                notify("<font color='rgb(255,0,0)'>EGAO</font>", "IS HERE!", "circle-alert", 5);
                            end;
                        end);
                    end;
                end;
            elseif where == "AutoLook" then
                local Egao = FindFirstChild(Workspace, "EgaoEventRig");
                local Root = Egao and FindFirstChild(Egao, "RootPart");
                local cam = Workspace.CurrentCamera;
                if Root and cam then
                    local CamCF = cam.CFrame;
                    Root.Position = CamCF.Position + CamCF.LookVector * 10;
                end;
            end;
        end;
        Functions.WitchTrialFunc = function(where)
            local root = getRoot();
            if where == "Complete" then
                local GameTPTWT = FindFirstChild(Workspace, "Game Teleporter", true);
                if GameTPTWT then ForceFloat = true; return Tp(root, GameTPTWT.CFrame); end;
            elseif where == "Fire1" then
                return Tp(root, CF(2621.90186, 111.203804, 1453.71765));
            elseif where == "Fire2" then
                return Tp(root, CF(2426.72583, 185.146057, 1457.37292));
            elseif where == "Butterfly" then
                local CHs = GameAI and GetChildren(GameAI) or {};
                for i = 1, #CHs do
                    local v = CHs[i];
                    local TWTPRompt = v.Parent and FindFirstChildWhichIsA(v, "ProximityPrompt", true);
                    if TWTPRompt then
                        Tp(root, TWTPRompt.Parent.CFrame + (TWTPRompt.Parent.CFrame.LookVector * -9), 0.3);
                        fireproximityprompt(TWTPRompt);
                    end;
                end;
            end;
        end;
        Functions.WitchTrialESP = function(where, state)
            if not state then return ESP.Visible(where, false); end;
            if where == "Monsters" then
                local CHs = GameAI and GetChildren(GameAI) or GetChildren(Workspace);
                for i = 1, #CHs do
                    local v = CHs[i];
                    if v.Parent and v.ClassName == "Model" and (str.find(v.Name, "AI") or v.Parent == GameAI) and FindFirstChild(v, "AI") then
                        ESP.ESP(where, v, {Color = RED, Text = v.Name});
                    end;
                end;
            end;
            ESP.Visible(where, true, true);
        end;
        Functions.HalloweenTrialFunc = function(self, where)
            local root = getRoot();
            if type(self) == "string" then where = self; end;
            if where == "Candy" then
                local CHs = GetChildren(Workspace.Candy);
                for i = 1, #CHs do
                    local v = CHs[i];
                    local Prox = v.Parent and FindFirstChild(v, "ProximityPrompt");
                    if Prox and Prox.Parent then Tp(root, v.CFrame, 0.3); fireproximityprompt(Prox); end;
                end;
            elseif PlaceId == 7633631103 then
                local CHs = GetChildren(Workspace.GameInfo.PuzzleItems);
                for i = 1, #CHs do
                    local v = CHs[i];
                    local Prox = v.Parent and FindFirstChild(v, "ProximityPrompt");
                    if Prox and Prox.Enabled then Tp(root, v.CFrame, 0.3); fireproximityprompt(Prox); end;
                end;
                local Prox = Workspace.Map.Well.Burner.ProximityPrompt;
                Tp(root, Prox.Parent.CFrame, 0.3);
                for _ = 1, 3 do fireproximityprompt(Prox); end;
            elseif PlaceId == 7633631351 then
                local CHs = GetChildren(Workspace.Candles);
                for i = 1, #CHs do
                    local v = CHs[i];
                    local Candles = v.Parent and v.ClassName == "Model" and FindFirstChild(v, "Candles");
                    local Prox = Candles and FindFirstChild(Candles, "ProximityPrompt");
                    if Prox and Prox.Enabled then Tp(root, Candles.CFrame, 0.3); fireproximityprompt(Prox); end;
                end;
                Tp(root, CF(395, 206, -98));
            elseif where == "Potion" then
                local CProx = Workspace.MainObjective.Cauldron.Main.ProximityPrompt;
                local Collection = nil;
                ReplicatedStorage.StateInfo.OnClientEvent:Once(function(Type, data)
                    if Type == "Collection" then Collection = data; end;
                end);
                Tp(root, CProx.Parent.CFrame, 0.3);
                fireproximityprompt(CProx);
                twait(0.2 + mclamp(Functions.GetPing(), 0, 100));
                local state = {Roses = 0, Eyes = 0, Bats = 0, Snakes = 0};
                local Need = {Roses = 3, Eyes = 2, Bats = 2, Snakes = 1};
                if Collection then
                    for i = 1, #Collection do state[Collection[i]] += 1; end;
                end;
                local MHs = GetChildren(Workspace.MainObjective.Ingredients);
                for i = 1, #MHs do
                    local Folder = MHs[i];
                    if Folder and state[Folder.Name] < Need[Folder.Name] then
                        local CHs = GetChildren(Folder);
                        for i2 = 1, #CHs do
                            if state[Folder.Name] == Need[Folder.Name] then break; end;
                            local v = CHs[i2];
                            if v.Parent then
                                if v.Name ~= "Bat" then
                                    local Prox = FindFirstChild(v, "ProximityPrompt");
                                    if Prox and Prox.Enabled then Tp(root, v.CFrame, 0.3); fireproximityprompt(Prox); state[Folder.Name] += 1; end;
                                elseif FindFirstChild(v, "Torso") then
                                    local Prox = FindFirstChild(v.Torso, "ProximityPrompt");
                                    if Prox and Prox.Enabled then Tp(root, Prox.Parent.CFrame, 0.3); fireproximityprompt(Prox); state[Folder.Name] += 1; end;
                                end;
                            end;
                        end;
                    end;
                end;
                Tp(root, CProx.Parent.CFrame, 0.3);
                fireproximityprompt(CProx);
            end;
        end;
        Functions.HalloweenTrialESP = function(where, state)
            if not state then return ESP.Visible(where, false); end;
            if where == "Monster" then
                local CHs = GetChildren(Workspace.GameAI);
                for i = 1, #CHs do
                    if CHs[i].Parent then ESP.ESP(where, CHs[i], {Color = RED, Text = CHs[i].Name}); end;
                end;
            elseif where == "AI" then
                local CHs = GetChildren(Workspace.AI);
                for i = 1, #CHs do
                    if CHs[i].Parent and CHs[i].ClassName == "Model" then ESP.ESP(where, CHs[i], {Color = RED, Text = CHs[i].Name}); end;
                end;
            elseif where == "Candy" then
                local CHs = GetChildren(Workspace.Candy);
                for i = 1, #CHs do
                    local v = CHs[i];
                    local Prox = v.Parent and FindFirstChild(v, "ProximityPrompt");
                    if Prox and Prox.Parent then ESP.ESP(where, Prox.Parent, {Color = GREEN, Text = v.Name}); end;
                end;
            end;
            ESP.Visible(where, true, true);
        end;
        Functions.CTFunc = function(self, where)
            local root = getRoot();
            local CTQuests = Workspace.Quests;
            local fireCT = function(obj)
                CAMERAOBJECT = obj;
                Tp(root, obj.CFrame, 0.3);
                tdelay(0.5, function() fireproximityprompt(obj.ObjectivePrompt); CAMERAOBJECT = EMPTY_OBJECT; end);
                self:CKey(VirtualInputManager, Enum.KeyCode.E);
                twait(0.5);
            end;
            if where == "Repair" then
                local Q1 = CTQuests["1"];
                self:CTFunc("Talk");
                local RepairPoint = Q1.Items.RepairPoint;
                if FindFirstChild(Q1.Items, "Controls") then fireCT(Q1.Items.Controls); end;
                if FindFirstChild(Q1.Items, "Ropes") then fireCT(Q1.Items.Ropes); end;
                if FindFirstChild(Q1.Items, "Extinguisher") then fireCT(Q1.Items.Extinguisher); end;
                if FindFirstChild(Q1.Items, "RepairPoint") then fireCT(RepairPoint); end;
                local Event = ReplicatedStorage.modules.Packet.Reliable;
                for _ = 1, 3 do
                    twait(0.2 + mclamp(self.GetPing(), 0, 100));
                    Event:FireServer("Christmas/RepairRound", true);
                    fireproximityprompt(RepairPoint.ObjectivePrompt);
                end;
            elseif where == "Collect" then
                local CHs = GetChildren(CTQuests["2"].CollectToys);
                for i = 1, #CHs do
                    if CHs[i].Parent then fireCT(CHs[i]); end;
                    if i == 3 then break; end;
                end;
                local Sack = Workspace["Santas sack"];
                CAMERAOBJECT = Sack;
                Tp(root, Sack.CFrame * CF(0, -10, 0), 0.3);
                tdelay(0.5, function() CAMERAOBJECT = EMPTY_OBJECT; fireproximityprompt(Sack.ObjectivePrompt); end);
                self:CKey(VirtualInputManager, Enum.KeyCode.E);
            elseif where == "Talk" then
                Tp(root, Workspace.NPCs.Elf.Elf.RootPart.CFrame, 0.3);
                return fireproximityprompt(Workspace.NPCs.Elf.Elf.RootPart.ObjectivePrompt, 1, true);
            elseif where == "Key" then
                local krampusH = GameAI.Krampus.HumanoidRootPart;
                CAMERAOBJECT = krampusH;
                krampusH.KeyAttachment.ObjectivePrompt.MaxActivationDistance = 20;
                local connection = RunService.RenderStepped:Connect(function()
                    Tp(root, krampusH.CFrame + (krampusH.CFrame.LookVector * -9), 0.3);
                end);
                tdelay(2, function() CAMERAOBJECT = EMPTY_OBJECT; fireproximityprompt(krampusH.KeyAttachment.ObjectivePrompt); end);
                self:CKey(VirtualInputManager, Enum.KeyCode.E);
                twait(2);
                connection:Disconnect();
                Tp(root, CF(-222, -14, -93), 0.3);
                local Santa = Workspace.NPCs.Santa.RootPart;
                fireCT(Santa);
                local Event = ReplicatedStorage.modules.Packet.Reliable;
                for _ = 1, 2 do
                    twait(0.2 + mclamp(self.GetPing(), 0, 100));
                    Event:FireServer("Christmas/RepairRound", true);
                    fireproximityprompt(Santa.ObjectivePrompt);
                end;
            end;
        end;
        Functions.CTESP = function(state, where)
            if not state then return ESP.Visible(where, false); end;
            if where == "Krampus" then
                ESP.ESP(where, GameAI.Krampus, {Color = RED, Text = "Krampus"});
            elseif where == "Toys" then
                for _, v in next, GetChildren(Workspace.Quests["2"].CollectToys) do
                    ESP.ESP(where, v, {Color = GREEN, Text = v.Name});
                end;
            end;
            ESP.Visible(where, true, true);
        end;

        local BuildSectionsTab = function()
            if not (Config.Loader and Config.Loader.TheMimicLoader and Config.Loader.TheMimicLoader.Load_Sections ~= false) then return nil; end;
            local secList = Chapter and ScriptData.Sections[Chapter];
            if not secList then return nil; end;
            local items = {};
            for i = 1, #secList do
                local sec = secList[i];
                if sec and sec.dat then
                    for i2 = 1, #sec.dat do
                        local entry = sec.dat[i2];
                        tinsert(items, {
                            type = "Button",
                            EN = (sec.i .. " - " .. entry.i),
                            TH1 = (sec.i .. " - " .. entry.i),
                            VN1 = (sec.i .. " - " .. entry.i),
                            Callback = function() Tp(getRoot(), entry.C); end,
                        });
                    end;
                end;
            end;
            return #items > 0 and items or nil;
        end;

        local AutoData = {
            Welcome = GG.WelcomeExport and GG.WelcomeExport() or {
                {type = "Image", Image = "rbxassetid://110112625984312", AspectRatio = "16:9", Height = 180};
                {type = "Space"};
                {type = "Paragraph", Title = "Information", Desc = "The Mimic script is now Internal Base which make it smoother and safer to use. To unlock other tab like Control I or Rage I, you must join the main game first. There are a few settings in Core Settings that you can use for The Mimic."};
            };
            Clients = {
                {type = "Toggle", EN = "Auto Free Yourself", EN2 = "Automatically press E when grabbed.", TH1 = "à¸›à¸¥à¸”à¸›à¸¥à¹ˆà¸­à¸¢à¸•à¸±à¸§à¹€à¸­à¸‡à¸­à¸±à¸•à¹‚à¸™à¸¡à¸±à¸•à¸´", TH2 = "à¸­à¸­à¹‚à¸•à¹‰à¸à¸” E à¹€à¸¡à¸·à¹ˆà¸­à¸–à¸¹à¸à¸ˆà¸±à¸š", VN1 = "Tá»± Ä‘á»™ng thoÃ¡t", VN2 = "Tá»± Ä‘á»™ng nháº¥n E khi bá»‹ báº¯t.", Bindable = "+", Path = "AutoFreeYourself", Indicator = "Auto Free Yourself"};
                {type = "Toggle", EN = "Instant Prompt", EN2 = "Instantly activate proximity prompts.", TH1 = "à¸à¸”à¸›à¸¸à¹ˆà¸¡à¸—à¸±à¸™à¸—à¸µ", TH2 = "à¸¥à¸”à¹€à¸§à¸¥à¸²à¸à¸”à¸„à¹‰à¸²à¸‡à¸›à¸¸à¹ˆà¸¡à¹‚à¸•à¹‰à¸•à¸­à¸šà¸—à¸±à¹‰à¸‡à¸«à¸¡à¸”", VN1 = "TÆ°Æ¡ng tÃ¡c tá»©c thÃ¬", VN2 = "KÃ­ch hoáº¡t ngay cÃ¡c nÃºt tÆ°Æ¡ng tÃ¡c.", Bindable = "+", Path = "InstantPrompt", Indicator = "Instant Prompt"};
                {type = "Toggle", EN = "No Render", EN2 = "Disable 3D rendering to save CPU/GPU.", TH1 = "à¸›à¸´à¸”à¸à¸²à¸£ Render", TH2 = "à¹€à¸›à¸¥à¸µà¹ˆà¸¢à¸™à¸à¸¥à¹‰à¸­à¸‡à¹à¸¥à¸°à¸›à¸´à¸”à¸à¸²à¸£ render 3D", VN1 = "Táº¯t Render 3D", VN2 = "Táº¯t hiá»ƒn thá»‹ 3D Ä‘á»ƒ giáº£m táº£i.", Bindable = "+", Path = "NoRender", Indicator = "No Render", Callback = function(state)
                    RunService:Set3dRenderingEnabled(not state);
                    local cam = Workspace.CurrentCamera;
                    if cam then cam.CameraSubject = state and VOIDPART or getHum(); end;
                end};
                {type = "Toggle", EN = "Full Bright", EN2 = "Increase lighting exposure.", TH1 = "à¹à¸¡à¸žà¸ªà¸§à¹ˆà¸²à¸‡", TH2 = "à¸—à¸³à¹ƒà¸«à¹‰à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™à¹ƒà¸™à¸—à¸µà¹ˆà¸¡à¸·à¸”à¸‡à¹ˆà¸²à¸¢à¸‚à¸¶à¹‰à¸™", VN1 = "SÃ¡ng toÃ n báº£n Ä‘á»“", VN2 = "TÄƒng Ä‘á»™ sÃ¡ng giÃºp nhÃ¬n rÃµ hÆ¡n.", Bindable = "+", Path = "FullBright", Indicator = "Full Bright", Callback = function(state)
                    Client.Actions.ApplyFullBright(state);
                end};
                {type = "Toggle", EN = "Float", EN2 = "Keep an invisible floor beneath your character.", TH1 = "à¸¥à¸­à¸¢", TH2 = "à¸—à¸³à¹ƒà¸«à¹‰à¸•à¸±à¸§à¸¥à¸°à¸„à¸£à¹€à¸”à¸´à¸™à¸šà¸™à¸­à¸²à¸à¸²à¸¨à¹„à¸”à¹‰", VN1 = "Äi trÃªn khÃ´ng", VN2 = "Táº¡o máº·t sÃ n vÃ´ hÃ¬nh dÆ°á»›i chÃ¢n.", Bindable = "+", Path = "Float", Indicator = "Float"};
                {type = "Toggle", EN = "Noclip", EN2 = "Allow walking through walls.", TH1 = "à¹€à¸”à¸´à¸™à¸—à¸°à¸¥à¸¸à¸à¸³à¹à¸žà¸‡", TH2 = "à¹€à¸”à¸´à¸™à¸—à¸°à¸¥à¸¸à¸ªà¸´à¹ˆà¸‡à¸à¸µà¸”à¸‚à¸§à¸²à¸‡à¸—à¸±à¹‰à¸‡à¸«à¸¡à¸”", VN1 = "Äi xuyÃªn tÆ°á»ng", VN2 = "Cho phÃ©p Ä‘i xuyÃªn tÆ°á»ng.", Bindable = "+", Path = "Noclip", Indicator = "Noclip", Callback = function(state)
                    if not state then Client.Actions.RestoreNoclip(); end;
                end};
                {type = "Space"};
                {type = "Slider", EN = "Walk Speed", EN2 = "Adjust character walk speed.", TH1 = "à¸„à¸§à¸²à¸¡à¹€à¸£à¹‡à¸§à¹ƒà¸™à¸à¸²à¸£à¹€à¸”à¸´à¸™", TH2 = "à¸›à¸£à¸±à¸šà¸„à¸§à¸²à¸¡à¹€à¸£à¹‡à¸§à¹ƒà¸™à¸à¸²à¸£à¹€à¸”à¸´à¸™", VN1 = "Tá»‘c Ä‘á»™ Ä‘i bá»™", VN2 = "Äiá»u chá»‰nh tá»‘c Ä‘á»™ di chuyá»ƒn.", Value = {Min = 1, Max = 100}, Path = "WalkSpeed", Callback = function()
                    Client.Actions.ApplyWalkSpeed();
                end};
                {type = "Toggle", EN = "Enable Walk Speed", EN2 = "Apply custom walk speed.", TH1 = "à¹€à¸›à¸´à¸”à¹ƒà¸Šà¹‰à¸‡à¸²à¸™à¸„à¸§à¸²à¸¡à¹€à¸£à¹‡à¸§à¹€à¸”à¸´à¸™", TH2 = "à¹€à¸›à¸´à¸”à¹ƒà¸Šà¹‰à¸„à¸§à¸²à¸¡à¹€à¸£à¹‡à¸§à¹€à¸”à¸´à¸™à¸—à¸µà¹ˆà¸à¸³à¸«à¸™à¸”", VN1 = "Báº­t tá»‘c Ä‘á»™ Ä‘i bá»™", VN2 = "Ãp dá»¥ng tá»‘c Ä‘á»™ Ä‘i bá»™ tÃ¹y chá»‰nh.", Bindable = "+", Path = "EnableWalkSpeed", Locked = Chapter == "B3C1", Indicator = "Walk Speed", Callback = function()
                    Client.Actions.ApplyWalkSpeed();
                end};
                {type = "Slider", EN = "Teleport Walk Speed", EN2 = "Adjust teleport walk speed.", TH1 = "à¸„à¸§à¸²à¸¡à¹€à¸£à¹‡à¸§à¹€à¸”à¸´à¸™à¹à¸šà¸šà¸§à¸²à¸£à¹Œà¸›", TH2 = "à¸›à¸£à¸±à¸šà¸„à¸§à¸²à¸¡à¹€à¸£à¹‡à¸§à¹ƒà¸™à¸à¸²à¸£à¹€à¸”à¸´à¸™à¹à¸šà¸šà¸§à¸²à¸£à¹Œà¸›", VN1 = "Tá»‘c Ä‘á»™ dá»‹ch chuyá»ƒn", VN2 = "Äiá»u chá»‰nh tá»‘c Ä‘á»™ Ä‘i bá»™ dá»‹ch chuyá»ƒn.", Value = {Min = 1, Max = 10}, Path = "TeleportWalkSpeed"};
                {type = "Toggle", EN = "Enable Teleport Walk", EN2 = "Translate character forward while moving.", TH1 = "à¹€à¸›à¸´à¸”à¹€à¸”à¸´à¸™à¹à¸šà¸šà¸§à¸²à¸£à¹Œà¸›", TH2 = "à¸‚à¸¢à¸±à¸šà¸•à¸±à¸§à¸¥à¸°à¸„à¸£à¹„à¸›à¸‚à¹‰à¸²à¸‡à¸«à¸™à¹‰à¸²à¹à¸šà¸šà¸§à¸²à¸£à¹Œà¸›", VN1 = "Báº­t Ä‘i bá»™ dá»‹ch chuyá»ƒn", VN2 = "Dá»‹ch chuyá»ƒn ngáº¯n khi di chuyá»ƒn.", Bindable = "+", Path = "EnableTeleportWalk", Indicator = "Teleport Walk"};
                {type = "Slider", EN = "Jump Power", EN2 = "Adjust jump power.", TH1 = "à¸„à¸§à¸²à¸¡à¹à¸£à¸‡à¸à¸£à¸°à¹‚à¸”à¸”", TH2 = "à¸›à¸£à¸±à¸šà¸„à¸§à¸²à¸¡à¹à¸£à¸‡à¹ƒà¸™à¸à¸²à¸£à¸à¸£à¸°à¹‚à¸”à¸”", VN1 = "Lá»±c nháº£y", VN2 = "Äiá»u chá»‰nh Ä‘á»™ cao khi nháº£y.", Value = {Min = 1, Max = 300}, Path = "JumpPower", Callback = function()
                    Client.Actions.ApplyJumpPower();
                end};
                {type = "Toggle", EN = "Enable Jump Power", EN2 = "Apply custom jump power.", TH1 = "à¹€à¸›à¸´à¸”à¸„à¸§à¸²à¸¡à¹à¸£à¸‡à¸à¸£à¸°à¹‚à¸”à¸”", TH2 = "à¹€à¸›à¸´à¸”à¹ƒà¸Šà¹‰à¸„à¸§à¸²à¸¡à¹à¸£à¸‡à¸à¸£à¸°à¹‚à¸”à¸”à¸—à¸µà¹ˆà¸à¸³à¸«à¸™à¸”", VN1 = "Báº­t lá»±c nháº£y", VN2 = "Ãp dá»¥ng lá»±c nháº£y tÃ¹y chá»‰nh.", Bindable = "+", Path = "EnableJumpPower", Indicator = "Jump Power", Callback = function()
                    Client.Actions.ApplyJumpPower();
                end};
                {type = "Slider", EN = "Fly Speed", EN2 = "Adjust fly speed.", TH1 = "à¸„à¸§à¸²à¸¡à¹€à¸£à¹‡à¸§à¸à¸²à¸£à¸šà¸´à¸™", TH2 = "à¸›à¸£à¸±à¸šà¸„à¸§à¸²à¸¡à¹€à¸£à¹‡à¸§à¹ƒà¸™à¸à¸²à¸£à¸šà¸´à¸™", VN1 = "Tá»‘c Ä‘á»™ bay", VN2 = "Äiá»u chá»‰nh tá»‘c Ä‘á»™ bay.", Value = {Min = 1, Max = 10}, Path = "FlySpeed"};
                {type = "Toggle", EN = "Enable Fly", EN2 = "Fly freely with WASD.", TH1 = "à¹€à¸›à¸´à¸”à¹ƒà¸Šà¹‰à¸‡à¸²à¸™à¸à¸²à¸£à¸šà¸´à¸™", TH2 = "à¸šà¸´à¸™à¹„à¸”à¹‰à¸­à¸¢à¹ˆà¸²à¸‡à¸­à¸´à¸ªà¸£à¸°à¸”à¹‰à¸§à¸¢à¸›à¸¸à¹ˆà¸¡ WASD", VN1 = "Báº­t cháº¿ Ä‘á»™ bay", VN2 = "Bay tá»± do báº±ng WASD.", Bindable = "+", Path = "EnableFly", Indicator = "Fly", Callback = function(state)
                    if state then CoruTask.Handle("Fly"); end;
                end};
            };
            Core = {
                {Title = "General", EN = "General", TH1 = "à¸•à¸±à¹‰à¸‡à¸„à¹ˆà¸²à¸—à¸±à¹ˆà¸§à¹„à¸›", VN1 = "CÃ i Ä‘áº·t chung", Open = true, dat = {
                    {type = "Dropdown", EN = "Language", EN2 = "Switch UI display language", TH1 = "à¸ à¸²à¸©à¸²", TH2 = "à¹€à¸›à¸¥à¸µà¹ˆà¸¢à¸™à¸ à¸²à¸©à¸²à¸—à¸µà¹ˆà¹à¸ªà¸”à¸‡à¸šà¸™ UI", VN1 = "NgÃ´n ngá»¯", VN2 = "Chuyá»ƒn Ä‘á»•i ngÃ´n ngá»¯ hiá»ƒn thá»‹ giao diá»‡n", Values = {"English (US)", "Thai", "Vietnamese"}, Path = "Language", Callback = function(lang)
                        if Window and Window.SetLanguage then Window:SetLanguage(lang); elseif Windy and Windy.SetLanguage then Windy:SetLanguage(lang); end;
                    end};
                    {type = "Keybind", EN = "UI Toggle Key", EN2 = "Key to hide/show the menu.", TH1 = "à¸›à¸¸à¹ˆà¸¡à¹€à¸›à¸´à¸”/à¸›à¸´à¸”à¹€à¸¡à¸™à¸¹", TH2 = "à¸›à¸¸à¹ˆà¸¡à¸ªà¸³à¸«à¸£à¸±à¸šà¸‹à¹ˆà¸­à¸™à¸«à¸£à¸·à¸­à¹à¸ªà¸”à¸‡à¹€à¸¡à¸™à¸¹", VN1 = "PhÃ­m báº­t/táº¯t menu", VN2 = "PhÃ­m Ä‘á»ƒ áº©n hoáº·c hiá»‡n menu.", Path = "UIKeybind", Callback = function(key)
                        if Window and Window.SetToggleKey then Window:SetToggleKey(Enum.KeyCode[key] or Enum.KeyCode.RightControl); end;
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
                    {type = "Button", EN = "Save Config", TH1 = "à¸šà¸±à¸™à¸—à¸¶à¸à¸„à¸­à¸™à¸Ÿà¸´à¸", VN1 = "LÆ°u cáº¥u hÃ¬nh", Icon = "save", Justify = "Center", Color = "Green", IsConfigSave = true, Flag = nil, Callback = function() RefreshConfigs(false); end};
                    {type = "Button", EN = "Load Config", TH1 = "à¹‚à¸«à¸¥à¸”à¸„à¸­à¸™à¸Ÿà¸´à¸", VN1 = "Táº£i cáº¥u hÃ¬nh", Icon = "upload", Justify = "Center", Color = "Blue", IsConfigLoad = true, Flag = nil};
                    {type = "Button", EN = "Delete Config", TH1 = "à¸¥à¸šà¸„à¸­à¸™à¸Ÿà¸´à¸", VN1 = "XÃ³a cáº¥u hÃ¬nh", Icon = "trash-2", Justify = "Center", Color = "Red", IsConfigDelete = true, Flag = nil, Callback = function() RefreshConfigs(true); end};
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
                {Title = "Monster", EN = "Monster", TH1 = "à¸œà¸µ", VN1 = "QuÃ¡i váº­t", Class = "Monster", Pointer = "ESP", TextPath = "Monster/ShowText", SizePath = "Monster/TextSize", ScalePath = "Monster/TextScale", ColorPath = "Monster/TextColor", DefaultColor = RED, Open = true};
                {Title = "Items", EN = "Items", TH1 = "à¹„à¸­à¹€à¸—à¸¡", VN1 = "Váº­t pháº©m", Class = "Items", Pointer = "ESP", TextPath = "Items/ShowText", SizePath = "Items/TextSize", ScalePath = "Items/TextScale", ColorPath = "Items/TextColor", DefaultColor = WHITE, Open = false};
                {Title = "Yen", EN = "Yen", TH1 = "à¹€à¸‡à¸´à¸™ Yen", VN1 = "Tiá»n Yen", Class = "Yen", Pointer = "ESP", TextPath = "Yen/ShowText", SizePath = "Yen/TextSize", ScalePath = "Yen/TextScale", ColorPath = "Yen/TextColor", DefaultColor = BLUE, Open = false};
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

        local BuildChapterTabs = function()
            local result = {};
            local add = function(sectionTitle, sectionIcon, tabTitle, tabIcon, path, items)
                tinsert(result, {
                    Section = sectionTitle,
                    SectionIcon = sectionIcon,
                    Title = tabTitle,
                    Icon = tabIcon,
                    Path = path,
                    Items = items,
                });
            end;

            if Chapter == "Lobby" then
                add("Main", "star", "Information", "info", nil, {
                    {type = "Paragraph", Title = "Information", Desc = "The Mimic script is now Internal Base which make it smoother and safer to use. To unlock other tab like Control I or Rage I, you must join the main game first. There are a few settings in Core Settings that you can use for The Mimic."};
                });
            end;

            add("Automations", "sparkles", "Full Auto Play", "play", "AFKPlays", {
                {type = "Dropdown", EN = "Select Chapter", EN2 = "Select a chapter to do a full auto play.", TH1 = "à¹€à¸¥à¸·à¸­à¸à¸”à¹ˆà¸²à¸™", TH2 = "à¹€à¸¥à¸·à¸­à¸à¸”à¹ˆà¸²à¸™à¸—à¸µà¹ˆà¸ˆà¸°à¸­à¸­à¹‚à¸•à¹‰à¹€à¸¥à¹ˆà¸™", VN1 = "Chá»n chÆ°Æ¡ng", VN2 = "Chá»n chÆ°Æ¡ng Ä‘á»ƒ tá»± Ä‘á»™ng chÆ¡i.", Path = "SelectChapter", Values = {"C1", "C2", "C3", "C4", "J3"}};
                {type = "Slider", EN = "Loading Time", EN2 = "Extra wait time (seconds) for slow loading between sections.", TH1 = "à¹€à¸§à¸¥à¸²à¹‚à¸«à¸¥à¸”à¹€à¸žà¸´à¹ˆà¸¡", TH2 = "à¹€à¸§à¸¥à¸²à¸«à¸™à¹ˆà¸§à¸‡à¹€à¸žà¸´à¹ˆà¸¡à¹€à¸•à¸´à¸¡ (à¸§à¸´à¸™à¸²à¸—à¸µ) à¸£à¸°à¸«à¸§à¹ˆà¸²à¸‡à¹€à¸›à¸¥à¸µà¹ˆà¸¢à¸™à¸”à¹ˆà¸²à¸™", VN1 = "Thá»i gian táº£i thÃªm", VN2 = "Thá»i gian chá» thÃªm (giÃ¢y) giá»¯a cÃ¡c khu vá»±c.", Value = {Min = 0, Max = 30}, Path = "LoadingTime"};
                {type = "Toggle", EN = "Make It Nightmare", EN2 = "Play in nightmare mode.", TH1 = "à¸ªà¸¥à¸±à¸šà¹€à¸›à¹‡à¸™à¸à¸±à¸™à¸£à¹‰à¸²à¸¢", TH2 = "à¹€à¸£à¸´à¹ˆà¸¡à¹€à¸à¸¡à¸”à¹‰à¸§à¸¢à¹‚à¸«à¸¡à¸”à¸à¸±à¸™à¸£à¹‰à¸²à¸¢", VN1 = "Cháº¿ Ä‘á»™ Ãc Má»™ng", VN2 = "ChÆ¡i á»Ÿ cháº¿ Ä‘á»™ Nightmare.", Path = "NightmareMode", Indicator = "Nightmare Mode"};
                {type = "Toggle", EN = "Auto Join Chapter", EN2 = "Auto start the game in singleplayer mode.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¹€à¸£à¸´à¹ˆà¸¡à¹€à¸à¸¡", TH2 = "à¸­à¸­à¹‚à¸•à¹‰à¹€à¸‚à¹‰à¸²à¸”à¹ˆà¸²à¸™à¸™à¸±à¹‰à¸™à¹†à¹à¸šà¸šà¸œà¸¹à¹‰à¹€à¸¥à¹ˆà¸™à¹€à¸”à¸µà¹ˆà¸¢à¸§", VN1 = "Tá»± Ä‘á»™ng vÃ o chÆ°Æ¡ng", VN2 = "Tá»± Ä‘á»™ng báº¯t Ä‘áº§u cháº¿ Ä‘á»™ chÆ¡i Ä‘Æ¡n.", Path = "AutoJoinChapter", Indicator = "Auto Join Chapter"};
                {type = "Toggle", EN = "Full Auto Play", EN2 = "Auto play the game and you can afk.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¹€à¸¥à¹ˆà¸™à¹€à¸à¸¡", TH2 = "à¸­à¸­à¹‚à¸•à¹‰à¸—à¸³à¸—à¸¸à¸à¸­à¸¢à¹ˆà¸²à¸‡", VN1 = "Tá»± Ä‘á»™ng chÆ¡i toÃ n bá»™", VN2 = "Tá»± Ä‘á»™ng hoÃ n thÃ nh mÃ n chÆ¡i khi AFK.", Path = "FullAutoPlay", Indicator = "Full Auto Play", Callback = function(state)
                    if state then
                        CoruTask.Handle("ATF@Global");
                    else
                        QUEUE_INFO.J3 = nil;
                        if Functions.ATFB2C3Stop then Functions.ATFB2C3Stop(); end;
                    end;
                end};
            });

            if Chapter and (str.find(Chapter, "B2") or str.find(Chapter, "B3")) then
                add("Automations", "sparkles", "Yen", "coins", "Yen", {
                    {type = "Toggle", EN = "Collect All Yen", EN2 = "Teleport & collect spawned yen.", TH1 = "à¹€à¸à¹‡à¸šà¹€à¸‡à¸´à¸™à¸—à¸±à¹‰à¸‡à¸«à¸¡à¸”", TH2 = "à¸§à¸²à¸›à¹„à¸›à¹€à¸à¹‡à¸šà¹€à¸‡à¸´à¸™à¸—à¸±à¹‰à¸‡à¸«à¸¡à¸”à¸—à¸µà¹ˆà¹€à¸à¸´à¸”à¸­à¸¢à¸¹à¹ˆ", VN1 = "Nháº·t táº¥t cáº£ Yen", VN2 = "Dá»‹ch chuyá»ƒn vÃ  nháº·t toÃ n bá»™ Yen Ä‘Ã£ xuáº¥t hiá»‡n.", Path = "Auto", Indicator = "Auto Yen", Callback = function(state)
                        if state then CoruTask.Handle("UNIFIED-Yen"); end;
                    end};
                    {type = "Toggle", EN = "Yen Aura", EN2 = "Auto collect nearby Yen.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¹€à¸à¹‡à¸šà¹€à¸‡à¸´à¸™", TH2 = "à¸­à¸­à¹‚à¸•à¹‰à¹€à¸à¹‡à¸šà¹€à¸‡à¸´à¸™à¹ƒà¸™à¸£à¸°à¸¢à¸°", VN1 = "HÃºt Yen xung quanh", VN2 = "Tá»± Ä‘á»™ng nháº·t Yen á»Ÿ gáº§n.", Path = "Aura", Indicator = "Yen Aura", Callback = function(state)
                        if state then CoruTask.Handle("UNIFIED-Yen"); end;
                    end};
                    {type = "Toggle", EN = "ESP Yen", EN2 = "Show Yen boxes.", TH1 = "ESP à¹€à¸‡à¸´à¸™", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™à¹€à¸‡à¸´à¸™", VN1 = "ESP Yen", VN2 = "Hiá»ƒn thá»‹ khung Ä‘Ã¡nh dáº¥u Yen.", Path = "ESP", Indicator = "ESP Yen", Callback = function(state)
                        if state then CoruTask.Handle("UNIFIED-Yen"); else ESP.Visible("Yen", false); end;
                    end};
                });
            end;

            local secItems = BuildSectionsTab();
            if secItems then
                add("Chapter", "book-open", "Sections", "map-pinned", nil, secItems);
            end;

            if Chapter == "Lobby" then
                add("Special", "skull", "Jigoku", "skull", "Jigoku", {
                    {type = "Toggle", EN = "Auto Find Hell Place", EN2 = "Start & rejoin the game to find hell for you.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸«à¸²à¸”à¹ˆà¸²à¸™", TH2 = "à¸­à¸­à¹‚à¸•à¹‰à¸à¸”à¹€à¸£à¸´à¹ˆà¸¡à¹€à¸à¸¡à¹à¸¥à¸°à¸­à¸­à¸à¹€à¸à¸¡à¹€à¸žà¸·à¹ˆà¸­à¸«à¸²à¸”à¹ˆà¸²à¸™à¸™à¸£à¸", VN1 = "Tá»± Ä‘á»™ng tÃ¬m Jigoku", VN2 = "Tá»± Ä‘á»™ng vÃ o láº¡i Ä‘á»ƒ tÃ¬m mÃ n Äá»‹a Ngá»¥c.", Path = "AutoFind", Indicator = "Auto Find Jigoku", Callback = function(state)
                        if state then Functions:JigokuFunc("AutoFind"); end;
                    end};
                });
                add("Special", "skull", "Egao", "smile", "Egao", {
                    {type = "Toggle", EN = "Auto Find Egao", EN2 = "Start & rejoin the game to find egao for you.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸«à¸²à¸”à¹ˆà¸²à¸™", TH2 = "à¸­à¸­à¹‚à¸•à¹‰à¸à¸”à¹€à¸£à¸´à¹ˆà¸¡à¹€à¸à¸¡à¹à¸¥à¸°à¸­à¸­à¸à¹€à¸à¸¡à¹€à¸žà¸·à¹ˆà¸­à¸«à¸² Egao", VN1 = "Tá»± Ä‘á»™ng tÃ¬m Egao", VN2 = "Tá»± Ä‘á»™ng vÃ o láº¡i Ä‘á»ƒ tÃ¬m Egao.", Path = "AutoFind", Indicator = "Auto Find Egao", Callback = function(state)
                        if state then Functions.EgaoFunc("AutoFind"); end;
                    end};
                    {type = "Toggle", EN = "Auto Look", EN2 = "Look at the Egao for you.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸¡à¸­à¸‡", TH2 = "à¸­à¸­à¹‚à¸•à¹‰à¸¡à¸­à¸‡ Egao", VN1 = "Tá»± Ä‘á»™ng nhÃ¬n Egao", VN2 = "Tá»± Ä‘á»™ng hÆ°á»›ng gÃ³c nhÃ¬n vá» Egao.", Path = "AutoLook", Indicator = "Auto Look Egao"};
                });
            elseif Chapter == "Jigoku" then
                add("Chapter", "skull", "Main", "skull", "Jigoku", {
                    {type = "Button", EN = "Auto Complete", EN2 = "Talk & collect all souls with a safe timer.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸ˆà¸šà¹€à¸à¸¡", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸„à¸¸à¸¢à¸à¸±à¸š Shinigami à¹à¸¥à¹‰à¸§à¹€à¸à¹‡à¸šà¸”à¸§à¸‡à¸§à¸´à¸à¸à¸²à¸“à¸—à¸±à¹‰à¸‡à¸«à¸¡à¸”", VN1 = "Tá»± Ä‘á»™ng hoÃ n thÃ nh", VN2 = "NÃ³i chuyá»‡n vÃ  thu tháº­p táº¥t cáº£ linh há»“n an toÃ n.", Callback = function()
                        Functions:JigokuFunc("Talk");
                        twait(11);
                        Functions:JigokuFunc("Complete");
                    end};
                    {type = "Space"};
                    {type = "Toggle", EN = "ESP Souls", EN2 = "Show soul's box.", TH1 = "ESP à¸”à¸§à¸‡à¸§à¸´à¸à¸à¸²à¸“", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™à¸”à¸§à¸‡à¸§à¸´à¸à¸à¸²à¸“", VN1 = "ESP Linh há»“n", VN2 = "Hiá»ƒn thá»‹ khung Ä‘Ã¡nh dáº¥u linh há»“n.", Path = "ESP/Souls", Indicator = "ESP Souls", Callback = function(state)
                        Functions.JigokuESP("Souls", state);
                    end};
                    {type = "Toggle", EN = "ESP Shinigami", EN2 = "Show Shinigami's hitbox.", TH1 = "ESP Shinigami", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™ Shinigami", VN1 = "ESP Shinigami", VN2 = "Hiá»ƒn thá»‹ khung Ä‘Ã¡nh dáº¥u Shinigami.", Path = "ESP/Shinigami", Indicator = "ESP Shinigami", Callback = function(state)
                        Functions.JigokuESP("Shinigami", state);
                    end};
                    {type = "Space"};
                    {type = "Button", EN = "Talk", EN2 = "Teleport & talk to Shinigami.", TH1 = "à¸„à¸¸à¸¢", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸„à¸¸à¸¢à¸à¸±à¸š Shinigami", VN1 = "NÃ³i chuyá»‡n", VN2 = "Dá»‹ch chuyá»ƒn vÃ  nÃ³i chuyá»‡n vá»›i Shinigami.", Callback = function() Functions:JigokuFunc("Talk"); end};
                    {type = "Button", EN = "Complete", EN2 = "Teleport & collect all souls.", TH1 = "à¸ˆà¸šà¹€à¸à¸¡", TH2 = "à¸§à¸²à¸›à¹€à¸à¹‡à¸šà¸”à¸§à¸‡à¸§à¸´à¸à¸à¸²à¸“à¸—à¸±à¹‰à¸‡à¸«à¸¡à¸”", VN1 = "HoÃ n thÃ nh", VN2 = "Dá»‹ch chuyá»ƒn vÃ  thu tháº­p táº¥t cáº£ linh há»“n.", Callback = function() Functions:JigokuFunc("Complete"); end};
                });
            elseif Chapter == "NMCS" then
                add("Special", "skull", "Clown", "skull", "NMCS", {
                    {type = "Button", EN = "Auto Darts", EN2 = "Auto complete darts puzzle.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¹€à¸à¸¡à¸›à¸²à¸¥à¸¹à¸à¸”à¸­à¸", TH2 = "à¸—à¸³à¹€à¸„à¸§à¸ªà¸›à¸²à¸¥à¸¹à¸à¸”à¸­à¸à¹ƒà¸«à¹‰à¹€à¸ªà¸£à¹‡à¸ˆ", VN1 = "Tá»± Ä‘á»™ng nÃ©m phi tiÃªu", VN2 = "Tá»± Ä‘á»™ng hoÃ n thÃ nh trÃ² chÆ¡i nÃ©m phi tiÃªu.", Callback = function() Functions:NMCSFunc("1/Darts"); end};
                    {type = "Button", EN = "Auto Ring", EN2 = "You must enter the minigame first.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¹€à¸à¸¡à¹‚à¸¢à¸™à¸«à¹ˆà¸§à¸‡", TH2 = "à¸„à¸¸à¸“à¸•à¹‰à¸­à¸‡à¹€à¸‚à¹‰à¸²à¹„à¸›à¹ƒà¸™à¸¡à¸´à¸™à¸´à¹€à¸à¸¡à¸à¹ˆà¸­à¸™", VN1 = "Tá»± Ä‘á»™ng nÃ©m vÃ²ng", VN2 = "Báº¡n pháº£i vÃ o minigame trÆ°á»›c.", Callback = function() Functions:NMCSFunc("1/Ring"); end};
                    {type = "Button", EN = "Auto Dunk", EN2 = "You must enter the minigame first.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¹€à¸à¸¡à¹‚à¸¢à¸™à¸«à¹ˆà¸§à¸‡", TH2 = "à¸„à¸¸à¸“à¸•à¹‰à¸­à¸‡à¹€à¸‚à¹‰à¸²à¹„à¸›à¹ƒà¸™à¸¡à¸´à¸™à¸´à¹€à¸à¸¡à¸à¹ˆà¸­à¸™", VN1 = "Tá»± Ä‘á»™ng nÃ©m rá»•", VN2 = "Báº¡n pháº£i vÃ o minigame trÆ°á»›c.", Callback = function() Functions:NMCSFunc("1/Dunk"); end};
                    {type = "Button", EN = "Auto Basketball", EN2 = "You must enter the minigame first.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¹€à¸à¸¡à¸šà¸²à¸ªà¹€à¸à¸•à¸šà¸­à¸¥", TH2 = "à¸„à¸¸à¸“à¸•à¹‰à¸­à¸‡à¹€à¸‚à¹‰à¸²à¹„à¸›à¹ƒà¸™à¸¡à¸´à¸™à¸´à¹€à¸à¸¡à¸à¹ˆà¸­à¸™", VN1 = "Tá»± Ä‘á»™ng bÃ³ng rá»•", VN2 = "Báº¡n pháº£i vÃ o minigame trÆ°á»›c.", Callback = function() Functions:NMCSFunc("1/Basketball"); end};
                    {type = "Button", EN = "Auto Golf", EN2 = "You must enter the minigame first.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¹€à¸à¸¡à¸à¸­à¸¥à¹Œà¸Ÿ", TH2 = "à¸„à¸¸à¸“à¸•à¹‰à¸­à¸‡à¹€à¸‚à¹‰à¸²à¹„à¸›à¹ƒà¸™à¸¡à¸´à¸™à¸´à¹€à¸à¸¡à¸à¹ˆà¸­à¸™", VN1 = "Tá»± Ä‘á»™ng Ä‘Ã¡nh gÃ´n", VN2 = "Báº¡n pháº£i vÃ o minigame trÆ°á»›c.", Callback = function() Functions:NMCSFunc("1/Golf"); end};
                    {type = "Toggle", EN = "Auto Clowns", EN2 = "Auto complete clown puzzle while in minigame.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸—à¸¸à¸šà¸«à¸±à¸§à¸•à¸±à¸§à¸•à¸¥à¸", TH2 = "à¸—à¸³à¹€à¸„à¸§à¸ªà¸—à¸¸à¸šà¸«à¸±à¸§à¸•à¸±à¸§à¸•à¸¥à¸à¹ƒà¸«à¹‰à¹€à¸ªà¸£à¹‡à¸ˆ", VN1 = "Tá»± Ä‘á»™ng Ä‘áº­p chÃº há»", VN2 = "Tá»± Ä‘á»™ng Ä‘áº­p chÃº há» khi Ä‘ang trong minigame.", Bindable = "+", Path = "AutoClowns", Indicator = "Auto Clowns", Callback = function(state)
                        if state then CoruTask.Handle("NMCS@Main"); end;
                    end};
                    {type = "Toggle", EN = "Auto Hammer", EN2 = "Auto complete hammer puzzle while in minigame.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸„à¹‰à¸­à¸™", TH2 = "à¸—à¸³à¹€à¸„à¸§à¸ªà¸„à¹‰à¸­à¸™à¹ƒà¸«à¹‰à¹€à¸ªà¸£à¹‡à¸ˆ", VN1 = "Tá»± Ä‘á»™ng bÃºa", VN2 = "Tá»± Ä‘á»™ng nháº¥n bÃºa khi Ä‘ang trong minigame.", Bindable = "+", Path = "AutoHammer", Indicator = "Auto Hammer", Callback = function(state)
                        if state then CoruTask.Handle("NMCS@Main"); end;
                    end};
                });
                add("Special", "skull", "Dimitra", "skull", "NMCS", {
                    {type = "Button", EN = "Auto Moon Puzzle", EN2 = "Teleport & complete moon puzzle.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸žà¸£à¸°à¸ˆà¸±à¸™à¸—à¸£à¹Œ", TH2 = "à¸§à¸²à¸›à¹à¸¥à¹‰à¸§à¸—à¸³à¹€à¸„à¸§à¸ªà¹ƒà¸«à¹‰à¹€à¸ªà¸£à¹‡à¸ˆ", VN1 = "Tá»± Ä‘á»™ng giáº£i Ä‘á»‘ Máº·t TrÄƒng", VN2 = "Dá»‹ch chuyá»ƒn vÃ  hoÃ n thÃ nh cÃ¢u Ä‘á»‘ Máº·t TrÄƒng.", Callback = function() Functions:NMCSFunc("2/Moon"); end};
                    {type = "Button", EN = "Auto Star Puzzle", EN2 = "Teleport & complete star puzzle.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸”à¸§à¸‡à¸”à¸²à¸§", TH2 = "à¸§à¸²à¸›à¹à¸¥à¹‰à¸§à¸—à¸³à¹€à¸„à¸§à¸ªà¹ƒà¸«à¹‰à¹€à¸ªà¸£à¹‡à¸ˆ", VN1 = "Tá»± Ä‘á»™ng giáº£i Ä‘á»‘ NgÃ´i Sao", VN2 = "Dá»‹ch chuyá»ƒn vÃ  hoÃ n thÃ nh cÃ¢u Ä‘á»‘ NgÃ´i Sao.", Callback = function() Functions:NMCSFunc("2/Star"); end};
                    {type = "Button", EN = "Auto Tarrot Puzzle", EN2 = "Teleport & complete tarrot puzzle.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¹„à¸žà¹ˆ", TH2 = "à¸§à¸²à¸›à¹à¸¥à¹‰à¸§à¸—à¸³à¹€à¸„à¸§à¸ªà¹ƒà¸«à¹‰à¹€à¸ªà¸£à¹‡à¸ˆ", VN1 = "Tá»± Ä‘á»™ng giáº£i Ä‘á»‘ bÃ i Tarot", VN2 = "Dá»‹ch chuyá»ƒn vÃ  hoÃ n thÃ nh cÃ¢u Ä‘á»‘ bÃ i Tarot.", Callback = function() Functions:NMCSFunc("2/Tarrot"); end};
                    {type = "Toggle", EN = "Auto Statues", EN2 = "Teleport & complete statue puzzle.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸£à¸¹à¸›à¸›à¸±à¹‰à¸™", TH2 = "à¸§à¸²à¸›à¹à¸¥à¹‰à¸§à¸—à¸³à¹€à¸„à¸§à¸ªà¹ƒà¸«à¹‰à¹€à¸ªà¸£à¹‡à¸ˆ", VN1 = "Tá»± Ä‘á»™ng giáº£i Ä‘á»‘ TÆ°á»£ng", VN2 = "Dá»‹ch chuyá»ƒn vÃ  hoÃ n thÃ nh cÃ¢u Ä‘á»‘ tÆ°á»£ng.", Bindable = "+", Path = "AutoStatue", Indicator = "Auto Statues", Callback = function(state)
                        if state and not Functions.EYEConduct then
                            local Statues = Workspace.Section2.MainObjective.Puzzle2.EyeStatues;
                            local Mirrors = Workspace.Section2.MainObjective.Puzzle2.Mirrors;
                            local Eyes = (GetAttribute(Workspace, "MimicEvent") == "TheHollow") and {
                                [1] = {S = Statues.Eye1, M = Mirrors.Mirror4.Eye.Part},
                                [2] = {S = Statues.Eye2, M = Mirrors.Mirror3.Eye.Part},
                                [3] = {S = Statues.Eye3, M = Mirrors.Mirror2.Eye.Part},
                                [4] = {S = Statues.Eye4, M = Mirrors.Mirror1.Eye.Part},
                            } or {
                                [1] = {S = Statues.Eye4, M = Mirrors.Mirror4.Eye.Part},
                                [2] = {S = Statues.Eye3, M = Mirrors.Mirror3.Eye.Part},
                                [3] = {S = Statues.Eye2, M = Mirrors.Mirror2.Eye.Part},
                                [4] = {S = Statues.Eye1, M = Mirrors.Mirror1.Eye.Part},
                            };
                            local Orders = {};
                            for i = 1, 4 do
                                local v = Eyes[i];
                                if v then
                                    PropChangeSignal(v.M, "Transparency"):Connect(function()
                                        if v.M.Transparency ~= 1 and not tfind(Orders, i) then tinsert(Orders, i); end;
                                    end);
                                end;
                            end;
                            Functions.Orders = Orders;
                            Functions.Eyes = Eyes;
                            Functions.EYEConduct = Statues.Eye1.Prompt.ProximityPrompt;
                        end;
                        if state then CoruTask.Handle("NMCS@Main"); end;
                    end};
                    {type = "Space"};
                    {type = "Toggle", EN = "Auto Kill Dimitra", EN2 = "Teleport & kill Dimitra.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸†à¹ˆà¸²", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸†à¹ˆà¸² Dimitra", VN1 = "Tá»± Ä‘á»™ng tiÃªu diá»‡t Dimitra", VN2 = "Dá»‹ch chuyá»ƒn vÃ  tiÃªu diá»‡t Dimitra.", Bindable = "+", Path = "AutoBoss", Indicator = "Auto Kill Dimitra", Callback = function(state)
                        if state then CoruTask.Handle("NMCS@Main"); end;
                    end};
                });
            elseif Chapter == "Ken" then
                add("Chapter", "skull", "Main", "skull", "Ken", {
                    {type = "Button", EN = "Pull Lever", EN2 = "Teleport & pull lever.", TH1 = "à¸”à¸¶à¸‡à¸„à¸±à¸™à¹‚à¸¢à¸", TH2 = "à¸§à¸²à¸›à¹à¸¥à¸°à¸”à¸¶à¸‡à¸„à¸±à¸™à¹‚à¸¢à¸", VN1 = "KÃ©o cáº§n gáº¡t", VN2 = "Dá»‹ch chuyá»ƒn vÃ  kÃ©o cáº§n gáº¡t.", Callback = function() Functions:KenFunc("Lever"); end};
                    {type = "Button", EN = "Read Note", EN2 = "Teleport & read note.", TH1 = "à¸­à¹ˆà¸²à¸™à¹‚à¸™à¹Šà¸•", TH2 = "à¸§à¸²à¸›à¹à¸¥à¸°à¸­à¹ˆà¸²à¸™à¹‚à¸™à¹Šà¸•", VN1 = "Äá»c ghi chÃº", VN2 = "Dá»‹ch chuyá»ƒn vÃ  Ä‘á»c ghi chÃº.", Callback = function() Functions:KenFunc("Note"); end};
                    {type = "Button", EN = "Teleport To Lab", EN2 = "Teleport to the lab room.", TH1 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¹à¸¥à¹‡à¸š", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¸«à¹‰à¸­à¸‡à¹à¸¥à¹‡à¸š", VN1 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n phÃ²ng Lab", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n phÃ²ng thÃ­ nghiá»‡m.", Callback = function() Functions:KenFunc("TpLab"); end};
                    {type = "Button", EN = "Teleport To Wire", EN2 = "Teleport to the objective wire room.", TH1 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¸«à¹‰à¸­à¸‡", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¸«à¹‰à¸­à¸‡à¸•à¹ˆà¸­à¸ªà¸²à¸¢à¹„à¸Ÿ", VN1 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n phÃ²ng dÃ¢y Ä‘iá»‡n", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n phÃ²ng ná»‘i dÃ¢y.", Callback = function() Functions:KenFunc("TpWire"); end};
                    {type = "Button", EN = "Teleport To Exit Door", EN2 = "Teleport to the exit door room.", TH1 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¸›à¸£à¸°à¸•à¸¹", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¸›à¸£à¸°à¸•à¸¹à¸—à¸²à¸‡à¸­à¸­à¸", VN1 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n cá»­a thoÃ¡t", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n phÃ²ng cá»­a thoÃ¡t.", Callback = function() Functions:KenFunc("TpExit"); end};
                    {type = "Space"};
                    {type = "Button", EN = "Teleport To White Door", EN2 = "Teleport to the real exit door.", TH1 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¸›à¸£à¸°à¸•à¸¹à¸ªà¸µà¸‚à¸²à¸§", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¸›à¸£à¸°à¸•à¸¹à¸—à¸²à¸‡à¸­à¸­à¸à¸ªà¸µà¸‚à¸²à¸§", VN1 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n cá»­a tráº¯ng", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n cá»­a thoÃ¡t tháº­t.", Callback = function() Functions:KenFunc("RealExit"); end};
                });
            elseif Chapter == "B1C1" or Chapter == "B1C2" or Chapter == "B1C3" then
                add("Chapter", "book-open", "Main", "book-open", Chapter, {
                    {type = "Button", EN = "Auto Complete Game", EN2 = "Teleport to the end of the game.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸ˆà¸šà¹€à¸à¸¡", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¸”à¹ˆà¸²à¸™à¸ªà¸¸à¸”à¸—à¹‰à¸²à¸¢à¸‚à¸­à¸‡à¹€à¸à¸¡", VN1 = "Tá»± Ä‘á»™ng hoÃ n thÃ nh", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n cuá»‘i mÃ n chÆ¡i.", Callback = Functions.AutoCompleteBook1};
                    {type = "Space"};
                    {type = "Toggle", EN = "ESP Items", EN2 = "Show item's box & name.", TH1 = "ESP à¹„à¸­à¹€à¸—à¸¡", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™à¹„à¸­à¹€à¸—à¸¡", VN1 = "ESP Váº­t pháº©m", VN2 = "Hiá»ƒn thá»‹ khung vÃ  tÃªn váº­t pháº©m.", Path = "ESP/Items", Indicator = "ESP Items", Callback = Functions.ESPItemsBook1};
                    {type = "Toggle", EN = "ESP Monsters", EN2 = "Show monster's hitbox & name.", TH1 = "ESP à¸œà¸µ", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™à¸œà¸µ", VN1 = "ESP QuÃ¡i váº­t", VN2 = "Hiá»ƒn thá»‹ khung vÃ  tÃªn quÃ¡i váº­t.", Path = "ESP/Monsters", Indicator = "ESP Monsters", Callback = Functions.ESPMonsterBook1};
                });
            elseif Chapter == "B1C4" then
                if PlaceId == 7251865082 or PlaceId == 7265396387 then
                    add("Chapter", "book-open", "Map 1", "book-open", "B1C4", {
                        {type = "Button", EN = "Auto Complete Game", EN2 = "Teleport to the end of the game.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸ˆà¸šà¹€à¸à¸¡", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¸”à¹ˆà¸²à¸™à¸ªà¸¸à¸”à¸—à¹‰à¸²à¸¢à¸‚à¸­à¸‡à¹€à¸à¸¡", VN1 = "Tá»± Ä‘á»™ng hoÃ n thÃ nh", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n cuá»‘i mÃ n chÆ¡i.", Callback = Functions.AutoCompleteBook1};
                        {type = "Toggle", EN = "ESP Monsters", EN2 = "Show monster's hitbox & name.", TH1 = "ESP à¸œà¸µ", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™à¸œà¸µ", VN1 = "ESP QuÃ¡i váº­t", VN2 = "Hiá»ƒn thá»‹ khung vÃ  tÃªn quÃ¡i váº­t.", Path = "Map1/ESP/Monsters", Indicator = "ESP Monsters", Callback = Functions.ESPMonsterBook1};
                        {type = "Toggle", EN = "ESP Items", EN2 = "Show item's box & name.", TH1 = "ESP à¹„à¸­à¹€à¸—à¸¡", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™à¹„à¸­à¹€à¸—à¸¡", VN1 = "ESP Váº­t pháº©m", VN2 = "Hiá»ƒn thá»‹ khung vÃ  tÃªn váº­t pháº©m.", Path = "Map1/ESP/Items", Indicator = "ESP Items", Callback = Functions.ESPItemsBook1};
                    });
                elseif PlaceId == 7251866503 or PlaceId == 7265396805 then
                    add("Chapter", "book-open", "Map 2", "book-open", "B1C4", {
                        {type = "Button", EN = "Auto Complete Game", EN2 = "Teleport to the end of the game.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸ˆà¸šà¹€à¸à¸¡", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¸”à¹ˆà¸²à¸™à¸ªà¸¸à¸”à¸—à¹‰à¸²à¸¢à¸‚à¸­à¸‡à¹€à¸à¸¡", VN1 = "Tá»± Ä‘á»™ng hoÃ n thÃ nh", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n cuá»‘i mÃ n chÆ¡i.", Callback = Functions.AutoCompleteBook1};
                        {type = "Toggle", EN = "ESP Monsters", EN2 = "Show monster's hitbox & name.", TH1 = "ESP à¸œà¸µ", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™à¸œà¸µ", VN1 = "ESP QuÃ¡i váº­t", VN2 = "Hiá»ƒn thá»‹ khung vÃ  tÃªn quÃ¡i váº­t.", Path = "Map2/ESP/Monsters", Indicator = "ESP Monsters", Callback = Functions.ESPMonsterBook1};
                        {type = "Toggle", EN = "ESP Butterflies", EN2 = "Show item's box & name.", TH1 = "ESP à¹„à¸­à¹€à¸—à¸¡", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™à¹„à¸­à¹€à¸—à¸¡", VN1 = "ESP BÆ°á»›m", VN2 = "Hiá»ƒn thá»‹ khung vÃ  tÃªn bÆ°á»›m.", Path = "Map2/ESP/Items", Indicator = "ESP Butterflies", Callback = Functions.ESPItemsBook1};
                    });
                elseif PlaceId == 7251867155 or PlaceId == 7265397072 then
                    add("Chapter", "book-open", "Map 3", "book-open", "B1C4", {
                        {type = "Button", EN = "Auto Complete Game", EN2 = "Teleport to the end of the game.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸ˆà¸šà¹€à¸à¸¡", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¸”à¹ˆà¸²à¸™à¸ªà¸¸à¸”à¸—à¹‰à¸²à¸¢à¸‚à¸­à¸‡à¹€à¸à¸¡", VN1 = "Tá»± Ä‘á»™ng hoÃ n thÃ nh", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n cuá»‘i mÃ n chÆ¡i.", Callback = Functions.AutoCompleteBook1};
                        {type = "Toggle", EN = "ESP Monsters", EN2 = "Show monster's hitbox & name.", TH1 = "ESP à¸œà¸µ", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™à¸œà¸µ", VN1 = "ESP QuÃ¡i váº­t", VN2 = "Hiá»ƒn thá»‹ khung vÃ  tÃªn quÃ¡i váº­t.", Path = "Map3/ESP/Monsters", Indicator = "ESP Monsters", Callback = Functions.ESPMonsterBook1};
                        {type = "Toggle", EN = "ESP Items", EN2 = "Show item's box & name.", TH1 = "ESP à¹„à¸­à¹€à¸—à¸¡", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™à¹„à¸­à¹€à¸—à¸¡", VN1 = "ESP Váº­t pháº©m", VN2 = "Hiá»ƒn thá»‹ khung vÃ  tÃªn váº­t pháº©m.", Path = "Map3/ESP/Items", Indicator = "ESP Items", Callback = Functions.ESPItemsBook1};
                    });
                elseif PlaceId == 7251867574 or PlaceId == 7265397848 then
                    add("Chapter", "book-open", "Map 4", "book-open", "B1C4", {
                        {type = "Toggle", EN = "Auto Kill Sama", EN2 = "Automatically destroy hearts.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸—à¸³à¸¥à¸²à¸¢à¸«à¸±à¸§à¹ƒà¸ˆ", TH2 = "à¸—à¸³à¸¥à¸²à¸¢à¸«à¸±à¸§à¹ƒà¸ˆà¸œà¸µ", VN1 = "Tá»± Ä‘á»™ng diá»‡t Sama", VN2 = "Tá»± Ä‘á»™ng phÃ¡ há»§y cÃ¡c trÃ¡i tim.", Global = "SAMA_TOGGLE", Path = "Map4/AutoKillSama", Indicator = "Auto Kill Sama", Callback = function(state)
                            if state then CoruTask.Handle("B1C4@Sama"); end;
                        end};
                        {type = "Toggle", EN = "Auto Kill Saigomo", EN2 = "Automatically kill saigomo.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸†à¹ˆà¸² Saigomo", TH2 = "à¸­à¸­à¹‚à¸•à¹‰à¸†à¹ˆà¸²à¸œà¸µ", VN1 = "Tá»± Ä‘á»™ng diá»‡t Saigomo", VN2 = "Tá»± Ä‘á»™ng tiÃªu diá»‡t Saigomo.", Global = "SAIGOMO_TOGGLE", Path = "Map4/AutoKillSaigomo", Indicator = "Auto Kill Saigomo", Callback = function(state)
                            if state then CoruTask.Handle("B1C4@Saigomo"); end;
                        end};
                        {type = "Toggle", EN = "ESP Monsters", EN2 = "Show monster's hitbox & name.", TH1 = "ESP à¸œà¸µ", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™à¸œà¸µ", VN1 = "ESP QuÃ¡i váº­t", VN2 = "Hiá»ƒn thá»‹ khung vÃ  tÃªn quÃ¡i váº­t.", Path = "Map4/ESP/Monsters", Indicator = "ESP Monsters", Callback = Functions.ESPMonsterBook1};
                        {type = "Toggle", EN = "ESP Hearts", EN2 = "Show item's box & name.", TH1 = "ESP à¹„à¸­à¹€à¸—à¸¡", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™à¹„à¸­à¹€à¸—à¸¡", VN1 = "ESP TrÃ¡i tim", VN2 = "Hiá»ƒn thá»‹ khung vÃ  tÃªn trÃ¡i tim.", Path = "Map4/ESP/Items", Indicator = "ESP Hearts", Callback = Functions.ESPItemsBook1};
                    });
                end;
            elseif Chapter == "B2C1" then
                add("Chapter", "book-open", "City", "book-open", "B2C1", {
                    {type = "Button", EN = "Auto Complete", EN2 = "Teleport to Senzai.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸œà¹ˆà¸²à¸™à¸”à¹ˆà¸²à¸™", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸«à¸² Senzai", VN1 = "Tá»± Ä‘á»™ng hoÃ n thÃ nh", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n Senzai.", Callback = function() Functions:B2C1Func("City/Complete"); end};
                    {type = "Space"};
                    {type = "Toggle", EN = "ESP Key", EN2 = "Show key's box & name.", TH1 = "ESP à¸à¸¸à¸à¹à¸ˆ", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™à¸à¸¸à¸à¹à¸ˆ", VN1 = "ESP ChÃ¬a khÃ³a", VN2 = "Hiá»ƒn thá»‹ khung vÃ  tÃªn chÃ¬a khÃ³a.", Path = "City/ESP/Key", Indicator = "ESP Key", Callback = function(state) Functions:B2C1ESP("City/Key", state); end};
                });
                add("Chapter", "book-open", "Rat", "book-open", "B2C1", {
                    {type = "Button", EN = "Read Book", EN2 = "Teleport & read the book.", TH1 = "à¸­à¹ˆà¸²à¸™à¸«à¸™à¸±à¸‡à¸ªà¸·à¸­", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸­à¹ˆà¸²à¸™à¸«à¸™à¸±à¸‡à¸ªà¸·à¸­", VN1 = "Äá»c sÃ¡ch", VN2 = "Dá»‹ch chuyá»ƒn vÃ  Ä‘á»c sÃ¡ch.", Callback = function() Functions:B2C1Func("Rat/Book"); end};
                    {type = "Button", EN = "Auto Rat", EN2 = "Teleport to collect rats & ring the bell.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸«à¸™à¸¹", TH2 = "à¸§à¸²à¸›à¹„à¸›à¹€à¸à¹‡à¸šà¸«à¸™à¸¹à¹à¸¥à¹‰à¸§à¸ªà¸±à¹ˆà¸™à¸£à¸°à¸†à¸±à¸‡", VN1 = "Tá»± Ä‘á»™ng báº¯t chuá»™t", VN2 = "Dá»‹ch chuyá»ƒn nháº·t chuá»™t vÃ  rung chuÃ´ng.", Callback = function() Functions:B2C1Func("Rat/Rat"); end};
                    {type = "Button", EN = "Exit", EN2 = "Teleport & exit.", TH1 = "à¸­à¸­à¸", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸à¸”à¸­à¸­à¸", VN1 = "ThoÃ¡t", VN2 = "Dá»‹ch chuyá»ƒn vÃ  thoÃ¡t.", Callback = function() Functions:B2C1Func("Rat/Exit"); end};
                    {type = "Button", EN = "Run", EN2 = "Tween to the exit in chase sequence.", TH1 = "à¸§à¸´à¹ˆà¸‡", TH2 = "à¸„à¹ˆà¸­à¸¢à¹†à¸šà¸´à¸™à¹„à¸›à¸—à¸µà¹ˆà¸—à¸²à¸‡à¸­à¸­à¸à¹ƒà¸™à¸”à¹ˆà¸²à¸™à¸§à¸´à¹ˆà¸‡à¸«à¸™à¸¹", VN1 = "Cháº¡y trá»‘n", VN2 = "Bay Ä‘áº¿n lá»‘i thoÃ¡t trong mÃ n rÆ°á»£t Ä‘uá»•i.", Callback = function() Functions:B2C1Func("Rat/Run"); end};
                    {type = "Space"};
                    {type = "Toggle", EN = "ESP Book", EN2 = "Show book's box & name.", TH1 = "ESP à¸«à¸™à¸±à¸‡à¸ªà¸·à¸­", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™à¸«à¸™à¸±à¸‡à¸ªà¸·à¸­", VN1 = "ESP SÃ¡ch", VN2 = "Hiá»ƒn thá»‹ khung vÃ  tÃªn sÃ¡ch.", Path = "Rat/ESP/Book", Indicator = "ESP Book", Callback = function(state) Functions:B2C1ESP("Rat/Book", state); end};
                    {type = "Toggle", EN = "ESP Futakuchi", EN2 = "Show Futakuchi's box & name.", TH1 = "ESP Futakuchi", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™ Futakuchi", VN1 = "ESP Futakuchi", VN2 = "Hiá»ƒn thá»‹ khung vÃ  tÃªn Futakuchi.", Path = "Rat/ESP/Futakuchi", Indicator = "ESP Futakuchi", Callback = function(state) Functions:B2C1ESP("Rat/Futakuchi", state); end};
                    {type = "Toggle", EN = "ESP Rat", EN2 = "Show rats' box & name.", TH1 = "ESP à¸«à¸™à¸¹", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™à¸«à¸™à¸¹", VN1 = "ESP Chuá»™t", VN2 = "Hiá»ƒn thá»‹ khung vÃ  tÃªn chuá»™t.", Path = "Rat/ESP/Rat", Indicator = "ESP Rat", Callback = function(state) Functions:B2C1ESP("Rat/Rat", state); end};
                });
                add("Chapter", "book-open", "Nagisa", "book-open", "B2C1", {
                    {type = "Button", EN = "Auto Complete", EN2 = "Teleport to the cave entrance.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸œà¹ˆà¸²à¸™à¸”à¹ˆà¸²à¸™", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸²à¸‡à¹€à¸‚à¹‰à¸²à¸–à¹‰à¸³", VN1 = "Tá»± Ä‘á»™ng hoÃ n thÃ nh", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n cá»­a hang.", Callback = function() Functions:B2C1Func("Nagisa/Auto"); end};
                    {type = "Button", EN = "Auto Run", EN2 = "Tween to the cave exit in chase sequence.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸§à¸´à¹ˆà¸‡", TH2 = "à¸„à¹ˆà¸­à¸¢à¹†à¸šà¸´à¸™à¹„à¸›à¸—à¸µà¹ˆà¸—à¸²à¸‡à¸­à¸­à¸à¹ƒà¸™à¸”à¹ˆà¸²à¸™à¸§à¸´à¹ˆà¸‡", VN1 = "Tá»± Ä‘á»™ng cháº¡y", VN2 = "Bay Ä‘áº¿n cá»­a hang trong mÃ n rÆ°á»£t Ä‘uá»•i.", Callback = function() Functions:B2C1Func("Nagisa/Run"); end};
                });
                add("Chapter", "book-open", "Village", "book-open", "B2C1", {
                    {type = "Button", EN = "Teleport To Main Village", EN2 = "Tween to the main village. [1]", TH1 = "à¸§à¸²à¸›à¹€à¸‚à¹‰à¸²à¸«à¸¡à¸¹à¹ˆà¸šà¹‰à¸²à¸™", TH2 = "à¸„à¹ˆà¸­à¸¢à¹†à¸šà¸´à¸™à¹„à¸›à¸—à¸µà¹ˆà¸«à¸¡à¸¹à¹ˆà¸šà¹‰à¸²à¸™à¸«à¸¥à¸±à¸ [1]", VN1 = "Äáº¿n lÃ ng chÃ­nh [1]", VN2 = "Bay Ä‘áº¿n khu vá»±c lÃ ng chÃ­nh [1].", Callback = function() Functions:B2C1Func("Vil/Zone"); end};
                    {type = "Button", EN = "Talk", EN2 = "Talk to the npc. [2]", TH1 = "à¸„à¸¸à¸¢", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸«à¸² NPC [2]", VN1 = "NÃ³i chuyá»‡n [2]", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n NPC [2].", Callback = function() Functions:B2C1Func("Vil/Talk"); end};
                    {type = "Button", EN = "Get Key", EN2 = "Teleport & grab the key. [3]", TH1 = "à¹€à¸à¹‡à¸šà¸à¸¸à¸à¹à¸ˆ", TH2 = "à¸§à¸²à¸›à¹„à¸›à¹€à¸à¹‡à¸šà¸à¸¸à¸à¹à¸ˆ [3]", VN1 = "Láº¥y chÃ¬a khÃ³a [3]", VN2 = "Dá»‹ch chuyá»ƒn vÃ  láº¥y chÃ¬a khÃ³a [3].", Callback = function() Functions:B2C1Func("Vil/Key"); end};
                    {type = "Space"};
                    {type = "Button", EN = "Paint", EN2 = "Teleport to the house. [4]", TH1 = "à¸§à¸²à¸”", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¸ˆà¸¸à¸”à¸§à¸²à¸” [4]", VN1 = "Äáº¿n Ä‘iá»ƒm váº½ [4]", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n nhÃ  váº½ [4].", Callback = function() Functions:B2C1Func("Vil/PaintTp"); end};
                    {type = "Button", EN = "Auto Paint", EN2 = "Paint for you. [5]", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸§à¸²à¸”", TH2 = "à¸§à¸²à¸”à¹ƒà¸«à¹‰ [5]", VN1 = "Tá»± Ä‘á»™ng váº½ [5]", VN2 = "Tá»± Ä‘á»™ng váº½ tranh [5].", Locked = true, Callback = function() Functions:B2C1Func("Vil/Paint"); end};
                    {type = "Space"};
                    {type = "Button", EN = "Get Pictures", EN2 = "Initialize model [6]", TH1 = "à¹€à¸à¹‡à¸šà¸‚à¹‰à¸­à¸¡à¸¹à¸¥à¸£à¸¹à¸›à¸ à¸²à¸ž", TH2 = "à¸•à¸±à¹‰à¸‡à¸„à¹ˆà¸²à¹‚à¸¡à¹€à¸”à¸¥à¹€à¸à¸¡ [6]", VN1 = "Láº¥y dá»¯ liá»‡u áº£nh [6]", VN2 = "Khá»Ÿi táº¡o mÃ´ hÃ¬nh áº£nh [6].", Callback = function() Functions:B2C1Func("Vil/Pics"); end};
                    {type = "Button", EN = "Enter House", EN2 = "Teleport to the main house. [7]", TH1 = "à¹€à¸‚à¹‰à¸²à¸šà¹‰à¸²à¸™", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸šà¹‰à¸²à¸™à¸«à¸¥à¸±à¸ [7]", VN1 = "VÃ o nhÃ  chÃ­nh [7]", VN2 = "Dá»‹ch chuyá»ƒn vÃ o nhÃ  chÃ­nh [7].", Callback = function() Functions:B2C1Func("Vil/House"); end};
                    {type = "Button", EN = "Auto Candles", EN2 = "Teleport & light the candle. [8]", TH1 = "à¹€à¸—à¸µà¸¢à¸™", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸ˆà¸¸à¸”à¹€à¸—à¸µà¸¢à¸™ [8]", VN1 = "Tá»± Ä‘á»™ng tháº¯p náº¿n [8]", VN2 = "Dá»‹ch chuyá»ƒn vÃ  tháº¯p náº¿n [8].", Callback = function() Functions:B2C1Func("Vil/Candle"); end};
                    {type = "Space"};
                    {type = "Toggle", EN = "ESP Kurobozu", EN2 = "Show box & name.", TH1 = "ESP Kurobozu", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™ Kurobozu", VN1 = "ESP Kurobozu", VN2 = "Hiá»ƒn thá»‹ khung vÃ  tÃªn Kurobozu.", Path = "Vil/ESP/Kurobozu", Indicator = "ESP Kurobozu", Callback = function(state) Functions:B2C1ESP("Vil/Kurobozu", state); end};
                    {type = "Toggle", EN = "ESP Ohaguro", EN2 = "Show box & name.", TH1 = "ESP Ohaguro", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™ Ohaguro", VN1 = "ESP Ohaguro", VN2 = "Hiá»ƒn thá»‹ khung vÃ  tÃªn Ohaguro.", Path = "Vil/ESP/Ohaguro", Indicator = "ESP Ohaguro", Callback = function(state) Functions:B2C1ESP("Vil/Ohaguro", state); end};
                });
                add("Chapter", "book-open", "Ship", "book-open", "B2C1", {
                    {type = "Button", EN = "Enter Ship", EN2 = "Teleport to the trigger.", TH1 = "à¹€à¸‚à¹‰à¸²à¹€à¸£à¸·à¸­", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¸—à¸²à¸‡à¹€à¸‚à¹‰à¸²à¹€à¸£à¸·à¸­", VN1 = "LÃªn tÃ u", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n Ä‘iá»ƒm kÃ­ch hoáº¡t.", Callback = function() Functions:B2C1Func("Ship/Enter"); end};
                    {type = "Button", EN = "Auto Candle", EN2 = "Teleport & light the candle.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¹€à¸—à¸µà¸¢à¸™", TH2 = "à¸§à¸²à¸›à¹à¸¥à¸°à¸ˆà¸¸à¸”à¹€à¸—à¸µà¸¢à¸™", VN1 = "Tá»± Ä‘á»™ng tháº¯p náº¿n", VN2 = "Dá»‹ch chuyá»ƒn vÃ  tháº¯p náº¿n.", Callback = function() Functions:B2C1Func("Ship/Candle"); end};
                    {type = "Button", EN = "Auto Run", EN2 = "Tween to the exit in chase sequence.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸§à¸´à¹ˆà¸‡", TH2 = "à¸„à¹ˆà¸­à¸¢à¹†à¸šà¸´à¸™à¹„à¸›à¸—à¸µà¹ˆà¸—à¸²à¸‡à¸­à¸­à¸à¹ƒà¸™à¸”à¹ˆà¸²à¸™à¸§à¸´à¹ˆà¸‡", VN1 = "Tá»± Ä‘á»™ng cháº¡y", VN2 = "Bay Ä‘áº¿n lá»‘i thoÃ¡t trong mÃ n rÆ°á»£t Ä‘uá»•i.", Callback = function() Functions:B2C1Func("Ship/Run"); end};
                    {type = "Space"};
                    {type = "Toggle", EN = "ESP Monsters", EN2 = "Show box & name.", TH1 = "ESP à¸œà¸µ", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™à¸œà¸µ", VN1 = "ESP QuÃ¡i váº­t", VN2 = "Hiá»ƒn thá»‹ khung vÃ  tÃªn quÃ¡i váº­t.", Path = "Ship/ESP/Monsters", Indicator = "ESP Monsters", Callback = function(state) Functions:B2C1ESP("Ship/Monsters", state); end};
                });
            elseif Chapter == "B2C2" then
                add("Chapter", "book-open", "Statue", "book-open", "B2C2", {
                    {type = "Button", EN = "Auto Complete", EN2 = "Tween to the gate and wait 30 seconds.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸œà¹ˆà¸²à¸™à¸”à¹ˆà¸²à¸™", TH2 = "à¸šà¸´à¸™à¹„à¸›à¸—à¸µà¹ˆà¸›à¸£à¸°à¸•à¸¹à¹à¸¥à¹‰à¸§à¸£à¸­à¸›à¸£à¸°à¸¡à¸²à¸“ 30 à¸§à¸´à¸™à¸²à¸—à¸µ", VN1 = "Tá»± Ä‘á»™ng hoÃ n thÃ nh", VN2 = "Bay Ä‘áº¿n cá»•ng vÃ  Ä‘á»£i 30 giÃ¢y.", Callback = function() Functions:B2C2Func("Statue"); end};
                });
                add("Chapter", "book-open", "Crounch", "book-open", "B2C2", {
                    {type = "Button", EN = "Auto Complete", EN2 = "Tween to the door and wait around 70 seconds.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸œà¹ˆà¸²à¸™à¸”à¹ˆà¸²à¸™", TH2 = "à¸šà¸´à¸™à¹„à¸›à¸—à¸µà¹ˆà¸›à¸£à¸°à¸•à¸¹à¹à¸¥à¹‰à¸§à¸£à¸­à¸›à¸£à¸°à¸¡à¸²à¸“ 70 à¸§à¸´à¸™à¸²à¸—à¸µ", VN1 = "Tá»± Ä‘á»™ng hoÃ n thÃ nh", VN2 = "Bay Ä‘áº¿n cá»­a vÃ  Ä‘á»£i khoáº£ng 70 giÃ¢y.", Callback = function() Functions:B2C2Func("Crounch"); end};
                });
                add("Chapter", "book-open", "Meat", "book-open", "B2C2", {
                    {type = "Button", EN = "Talk", EN2 = "Teleport to the NPC.", TH1 = "à¸„à¸¸à¸¢", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸«à¸² NPC", VN1 = "NÃ³i chuyá»‡n", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n NPC.", Callback = function() Functions:B2C2Func("Meat/Talk"); end};
                    {type = "Button", EN = "Teleport To Meat", EN2 = "Teleport to the meat.", TH1 = "à¸§à¸²à¸›à¹„à¸›à¸«à¸²à¹€à¸™à¸·à¹‰à¸­", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸«à¸²à¹€à¸™à¸·à¹‰à¸­", VN1 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n thá»‹t", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n vá»‹ trÃ­ thá»‹t.", Callback = function() Functions:B2C2Func("Meat/TpMeat"); end};
                    {type = "Button", EN = "Exit", EN2 = "Teleport to the exit door & interact.", TH1 = "à¸­à¸­à¸", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¸›à¸£à¸°à¸•à¸¹à¸—à¸²à¸‡à¸­à¸­à¸à¹à¸¥à¹‰à¸§à¸à¸”à¸­à¸­à¸à¹ƒà¸«à¹‰", VN1 = "ThoÃ¡t", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n cá»­a thoÃ¡t vÃ  tÆ°Æ¡ng tÃ¡c.", Callback = function() Functions:B2C2Func("Meat/Exit"); end};
                    {type = "Button", EN = "Auto Run", EN2 = "Tween to the exit door.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸§à¸´à¹ˆà¸‡", TH2 = "à¸„à¹ˆà¸­à¸¢à¹†à¸šà¸´à¸™à¹„à¸›à¸—à¸µà¹ˆà¸›à¸£à¸°à¸•à¸¹à¸—à¸²à¸‡à¸­à¸­à¸", VN1 = "Tá»± Ä‘á»™ng cháº¡y", VN2 = "Bay Ä‘áº¿n cá»­a thoÃ¡t.", Callback = function() Functions:B2C2Func("Meat/Run"); end};
                    {type = "Space"};
                    {type = "Toggle", EN = "ESP Ashina", EN2 = "Show Ashina's hitbox.", TH1 = "ESP Ashina", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™ Ashina", VN1 = "ESP Ashina", VN2 = "Hiá»ƒn thá»‹ khung Ä‘Ã¡nh dáº¥u Ashina.", Path = "Meat/ESP/Ashina", Indicator = "ESP Ashina", Callback = function(state) Functions:B2C2ESP("Meat/Ashina", state); end};
                    {type = "Toggle", EN = "ESP Meats", EN2 = "Show meat's box.", TH1 = "ESP à¹€à¸™à¸·à¹‰à¸­", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™à¹€à¸™à¸·à¹‰à¸­", VN1 = "ESP Thá»‹t", VN2 = "Hiá»ƒn thá»‹ khung Ä‘Ã¡nh dáº¥u thá»‹t.", Path = "Meat/ESP/Meats", Indicator = "ESP Meats", Callback = function(state) Functions:B2C2ESP("Meat/Meats", state); end};
                });
                add("Chapter", "book-open", "Lever", "book-open", "B2C2", {
                    {type = "Button", EN = "Enter Zone", EN2 = "Teleport & interact with white door.", TH1 = "à¸§à¸²à¸›à¹€à¸‚à¹‰à¸²à¸”à¹ˆà¸²à¸™", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¸›à¸£à¸°à¸•à¸¹à¸ªà¸µà¸‚à¸²à¸§", VN1 = "VÃ o khu vá»±c", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n cá»­a tráº¯ng.", Callback = function() Functions:B2C2Func("Lever/Enter"); end};
                    {type = "Button", EN = "Auto Levers", EN2 = "Teleport & interact with levers.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸ªà¸±à¸šà¸„à¸±à¸™à¹‚à¸¢à¸", TH2 = "à¸­à¸­à¹‚à¸•à¹‰à¸ªà¸±à¸šà¸„à¸±à¸™à¹‚à¸¢à¸à¸”à¹‰à¸§à¸¢à¸à¸²à¸£à¸§à¸²à¸›", VN1 = "Tá»± Ä‘á»™ng gáº¡t cáº§n", VN2 = "Dá»‹ch chuyá»ƒn vÃ  kÃ­ch hoáº¡t cÃ¡c cáº§n gáº¡t.", Callback = function() Functions:B2C2Func("Lever/Auto"); end};
                    {type = "Space"};
                    {type = "Toggle", EN = "ESP Levers", EN2 = "Show lever's box & name.", TH1 = "ESP à¸„à¸±à¸™à¹‚à¸¢à¸", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™à¸„à¸±à¸™à¹‚à¸¢à¸", VN1 = "ESP Cáº§n gáº¡t", VN2 = "Hiá»ƒn thá»‹ khung vÃ  tÃªn cáº§n gáº¡t.", Path = "Lever/ESP/Levers", Indicator = "ESP Levers", Callback = function(state) Functions:B2C2ESP("Lever/Levers", state); end};
                });
                add("Chapter", "book-open", "Math", "book-open", "B2C2", {
                    {type = "Button", EN = "Auto Complete", EN2 = "Teleport to cooking area.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸œà¹ˆà¸²à¸™à¸”à¹ˆà¸²à¸™", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¸”à¹ˆà¸²à¸™à¸–à¸±à¸”à¹„à¸›", VN1 = "Tá»± Ä‘á»™ng hoÃ n thÃ nh", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n khu náº¥u Äƒn.", Callback = function() Functions:B2C2Func("Math"); end};
                    {type = "Button", EN = "Reveal Number", EN2 = "Create the correct symbol at the exit door.", TH1 = "à¹à¸ªà¸”à¸‡à¸•à¸±à¸§à¹€à¸¥à¸‚à¸—à¸µà¹ˆà¸–à¸¹à¸à¸•à¹‰à¸­à¸‡", TH2 = "à¸ªà¸£à¹‰à¸²à¸‡à¸ªà¸±à¸à¸¥à¸±à¸à¸©à¸“à¹Œà¸—à¸µà¹ˆà¸–à¸¹à¸à¸•à¹‰à¸­à¸‡à¸—à¸µà¹ˆà¸›à¸£à¸°à¸•à¸¹à¸—à¸²à¸‡à¸­à¸­à¸", VN1 = "Hiá»‡n sá»‘ Ä‘Ãºng", VN2 = "Táº¡o kÃ½ hiá»‡u Ä‘Ãºng táº¡i cá»­a thoÃ¡t.", Callback = function() Functions:B2C2ESP("Math", true); end};
                });
                add("Chapter", "book-open", "Gordon Ramsey", "book-open", "B2C2", {
                    {type = "Toggle", EN = "Auto Complete", EN2 = "Cook food automatically (Singleplayer).", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸œà¹ˆà¸²à¸™à¸”à¹ˆà¸²à¸™", TH2 = "à¸—à¸³à¸­à¸²à¸«à¸²à¸£à¹ƒà¸«à¹‰à¸­à¸±à¸•à¹‚à¸™à¸¡à¸±à¸•à¸´ (à¹€à¸¥à¹ˆà¸™à¸„à¸™à¹€à¸”à¸µà¸¢à¸§)", VN1 = "Tá»± Ä‘á»™ng náº¥u Äƒn", VN2 = "Tá»± Ä‘á»™ng náº¥u mÃ³n Äƒn (ChÆ¡i Ä‘Æ¡n).", Path = "Cook/AutoCook", Indicator = "Auto Cook", Callback = function(state)
                        if state then CoruTask.Handle("B2C2@Cook"); end;
                    end};
                    {type = "Button", EN = "Auto Run", EN2 = "Tween to the exit of this cave.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸§à¸´à¹ˆà¸‡", TH2 = "à¸„à¹ˆà¸­à¸¢à¹†à¸šà¸´à¸™à¹„à¸›à¸—à¸µà¹ˆà¸—à¸²à¸‡à¸­à¸­à¸à¸–à¹‰à¸³", VN1 = "Tá»± Ä‘á»™ng cháº¡y", VN2 = "Bay Ä‘áº¿n lá»‘i ra cá»§a hang.", Callback = function() Functions:B2C2Func("Cook/Run"); end};
                });
                add("Chapter", "book-open", "Cursed", "book-open", "B2C2", {
                    {type = "Button", EN = "Auto Complete", EN2 = "Tween to Cursed Zone 2 entrance.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸œà¹ˆà¸²à¸™à¸”à¹ˆà¸²à¸™", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¸›à¸£à¸°à¸•à¸¹à¸—à¸²à¸‡à¹€à¸‚à¹‰à¸²à¸”à¹ˆà¸²à¸™ 2", VN1 = "Tá»± Ä‘á»™ng hoÃ n thÃ nh", VN2 = "Bay Ä‘áº¿n cá»­a vÃ o Khu Nguyá»n Rá»§a 2.", Callback = function() Functions:B2C2Func("Cursed/1"); end};
                    {type = "Space"};
                    {type = "Button", EN = "Enter Zone", EN2 = "Tween to Cursed Zone 2.", TH1 = "à¹€à¸‚à¹‰à¸²à¸”à¹ˆà¸²à¸™2", TH2 = "à¸šà¸´à¸™à¹„à¸›à¸—à¸µà¹ˆà¸”à¹ˆà¸²à¸™ 2", VN1 = "VÃ o khu 2", VN2 = "Bay vÃ o Khu Nguyá»n Rá»§a 2.", Callback = function() Functions:B2C2Func("Cursed/2"); end};
                    {type = "Button", EN = "Remove Monster", EN2 = "Click before entering 2nd floor.", TH1 = "à¸¥à¸šà¸œà¸µà¸—à¸´à¹‰à¸‡", TH2 = "à¸à¸”à¸à¹ˆà¸­à¸™à¹€à¸”à¸´à¸™à¸‚à¸¶à¹‰à¸™à¹„à¸›à¸Šà¸±à¹‰à¸™ 2", VN1 = "XÃ³a quÃ¡i váº­t", VN2 = "Nháº¥n trÆ°á»›c khi lÃªn táº§ng 2.", Callback = function() Functions:B2C2Func("Cursed/Remove"); end};
                });
                add("Chapter", "book-open", "Kid", "book-open", "B2C2", {
                    {type = "Button", EN = "Find Kid", EN2 = "Teleport to the kid.", TH1 = "à¸«à¸²à¹€à¸”à¹‡à¸", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸«à¸²à¹€à¸”à¹‡à¸", VN1 = "TÃ¬m Ä‘á»©a tráº»", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n vá»‹ trÃ­ Ä‘á»©a tráº».", Callback = function() Functions:B2C2Func("Kid/Find"); end};
                    {type = "Button", EN = "Teleport To Gate", EN2 = "Teleport & interact with white door.", TH1 = "à¸§à¸²à¸›à¹€à¸‚à¹‰à¸²à¸›à¸£à¸°à¸•à¸¹", TH2 = "à¸§à¸²à¸›à¹€à¸‚à¹‰à¸²à¸›à¸£à¸°à¸•à¸¹à¸ªà¸µà¸‚à¸²à¸§", VN1 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n cá»•ng", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n cá»­a tráº¯ng.", Callback = function() Functions:B2C2Func("Kid/Gate"); end};
                    {type = "Toggle", EN = "Anti Mother", EN2 = "Teleport to safe spot when mother is near.", TH1 = "à¸«à¸¥à¸šà¹à¸¡à¹ˆ", TH2 = "à¸§à¸²à¸›à¸à¸¥à¸±à¸šà¸ˆà¸¸à¸”à¹€à¸à¸´à¸”à¹€à¸§à¸¥à¸²à¹€à¸ˆà¸­à¹à¸¡à¹ˆ", VN1 = "NÃ© Mother", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n nÆ¡i an toÃ n khi Mother Ä‘áº¿n gáº§n.", Path = "Kid/Anti Mother", Indicator = "Anti Mother", Callback = function(state)
                        if state then CoruTask.Handle("B2C2@Mother"); end;
                    end};
                    {type = "Toggle", EN = "ESP Mother", EN2 = "Show mother's hitbox.", TH1 = "ESP à¹à¸¡à¹ˆ", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™à¹à¸¡à¹ˆ", VN1 = "ESP Mother", VN2 = "Hiá»ƒn thá»‹ khung Ä‘Ã¡nh dáº¥u Mother.", Path = "Kid/ESP/Mother", Indicator = "ESP Mother", Callback = function(state) Functions:B2C2ESP("Kid/Mother", state); end};
                    {type = "Space"};
                    {type = "Button", EN = "Auto Collect Notes", EN2 = "Teleport & collect notes.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¹€à¸à¹‡à¸šà¹‚à¸™à¹Šà¸•", TH2 = "à¸§à¸²à¸›à¹à¸¥à¸°à¹€à¸à¹‡à¸šà¹‚à¸™à¹Šà¸•", VN1 = "Tá»± Ä‘á»™ng nháº·t ghi chÃº", VN2 = "Dá»‹ch chuyá»ƒn vÃ  thu tháº­p ghi chÃº.", Callback = function() Functions:B2C2Func("Kid/Notes"); end};
                });
                add("Chapter", "book-open", "Nagisa", "book-open", "B2C2", {
                    {type = "Toggle", EN = "Auto Get Cannon Balls", EN2 = "Grab cannon balls when out of ammo.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸«à¸¢à¸´à¸šà¸¥à¸¹à¸à¸›à¸·à¸™à¹ƒà¸«à¸à¹ˆ", TH2 = "à¸§à¸²à¸›à¹à¸¥à¸°à¸«à¸¢à¸´à¸šà¸¥à¸¹à¸à¸›à¸·à¸™à¹ƒà¸«à¸à¹ˆà¹€à¸¡à¸·à¹ˆà¸­à¹€à¸«à¸¥à¸·à¸­ 0", VN1 = "Tá»± Ä‘á»™ng láº¥y Ä‘áº¡n phÃ¡o", VN2 = "Dá»‹ch chuyá»ƒn láº¥y Ä‘áº¡n phÃ¡o khi háº¿t Ä‘áº¡n.", Path = "Nagisa/Auto Get Cannon Balls", Indicator = "Auto Cannon Balls", Callback = function(state)
                        if state then CoruTask.Handle("B2C2@Cannon&Lazer"); end;
                    end};
                    {type = "Toggle", EN = "Anti Nagisa Beam", EN2 = "Teleport to safe spot when nagisa uses beam.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸«à¸¥à¸šà¸à¸¥à¸´à¹ˆà¸™à¸›à¸²à¸", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¸›à¸¥à¸­à¸”à¸ à¸±à¸¢à¹€à¸§à¸¥à¸²à¸žà¹ˆà¸™à¸šà¸µà¸¡", VN1 = "NÃ© tia Nagisa", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n nÆ¡i an toÃ n khi Nagisa báº¯n tia.", Path = "Nagisa/Anti Nagisa Beam", Indicator = "Anti Nagisa Beam", Callback = function(state)
                        if state then CoruTask.Handle("B2C2@Cannon&Lazer"); end;
                    end};
                    {type = "Space"};
                    {type = "Toggle", EN = "Auto Kill Nagisa Serpent", EN2 = "Teleport & spam cutlass.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸†à¹ˆà¸² Nagisa Serpent", TH2 = "à¸§à¸²à¸›à¹à¸¥à¸°à¸ªà¹à¸›à¸¡à¸”à¸²à¸š", VN1 = "Tá»± Ä‘á»™ng diá»‡t Nagisa Serpent", VN2 = "Dá»‹ch chuyá»ƒn vÃ  chÃ©m liÃªn tá»¥c.", Path = "Nagisa/Auto Kill Nagisa Serpent", Indicator = "Auto Kill Serpent", Callback = function(state)
                        if state then CoruTask.Handle("B2C2@Serpent"); end;
                    end};
                });
            elseif Chapter == "B2C3" then
                add("Chapter", "book-open", "Gozu & Mezu", "book-open", "B2C3", {
                    {type = "Button", EN = "Auto Complete", EN2 = "Teleport to the entrance.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸œà¹ˆà¸²à¸™à¸”à¹ˆà¸²à¸™", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¸—à¸²à¸‡à¹€à¸‚à¹‰à¸²", VN1 = "Tá»± Ä‘á»™ng hoÃ n thÃ nh", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n lá»‘i vÃ o.", Callback = function() Functions:B2C3Func("Gozu"); end};
                });
                add("Chapter", "book-open", "Heart", "book-open", "B2C3", {
                    {type = "Button", EN = "Talk", EN2 = "Teleport to the NPC.", TH1 = "à¸„à¸¸à¸¢", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸«à¸² NPC", VN1 = "NÃ³i chuyá»‡n", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n NPC.", Callback = function() Functions:B2C3Func("Heart/Talk"); end};
                    {type = "Button", EN = "Auto Hearts", EN2 = "Teleport & collect hearts.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¹€à¸à¹‡à¸šà¸«à¸±à¸§à¹ƒà¸ˆ", TH2 = "à¸§à¸²à¸›à¹€à¸à¹‡à¸šà¸«à¸±à¸§à¹ƒà¸ˆ", VN1 = "Tá»± Ä‘á»™ng nháº·t tim", VN2 = "Dá»‹ch chuyá»ƒn vÃ  thu tháº­p trÃ¡i tim.", Callback = function() Functions:B2C3Func("Heart/Auto"); end};
                    {type = "Button", EN = "Force Spin", EN2 = "Spin the heart puzzle.", TH1 = "à¸«à¸¡à¸¸à¸™à¸«à¸±à¸§à¹ƒà¸ˆ", TH2 = "à¸«à¸¡à¸¸à¸™à¸à¸¥à¹„à¸à¸«à¸±à¸§à¹ƒà¸ˆ", VN1 = "Xoay cÃ¢u Ä‘á»‘ tim", VN2 = "Tá»± Ä‘á»™ng xoay cÆ¡ cháº¿ trÃ¡i tim.", Callback = function() Functions:B2C3Func("Heart/ForceSpin"); end};
                    {type = "Space"};
                    {type = "Button", EN = "Auto Run", EN2 = "Teleport to the exit in chase sequence.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸§à¸´à¹ˆà¸‡", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¸—à¸²à¸‡à¸­à¸­à¸à¹ƒà¸™à¸”à¹ˆà¸²à¸™à¸§à¸´à¹ˆà¸‡", VN1 = "Tá»± Ä‘á»™ng cháº¡y", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n lá»‘i thoÃ¡t trong mÃ n rÆ°á»£t Ä‘uá»•i.", Callback = function() Functions:B2C3Func("Heart/Run"); end};
                });
                add("Chapter", "book-open", "Maze", "book-open", "B2C3", {
                    {type = "Button", EN = "Auto Craft", EN2 = "Collect items and craft a torch.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸„à¸£à¸²à¸Ÿ", TH2 = "à¸§à¸²à¸›à¹€à¸à¹‡à¸šà¹„à¸­à¹€à¸—à¸¡à¸¡à¸²à¸„à¸£à¸²à¸Ÿà¹à¸—à¹ˆà¸‡à¹„à¸Ÿ", VN1 = "Tá»± Ä‘á»™ng cháº¿ táº¡o Ä‘uá»‘c", VN2 = "Thu tháº­p nguyÃªn liá»‡u vÃ  cháº¿ táº¡o Ä‘uá»‘c.", Callback = function() Functions:B2C3Func("Maze/Craft"); end};
                    {type = "Button", EN = "Get Fire", EN2 = "Light up your torch (equip torch first).", TH1 = "à¸ˆà¸¸à¸”à¹„à¸Ÿ", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸ˆà¸¸à¸”à¹„à¸Ÿ (à¸–à¸·à¸­à¹à¸—à¹ˆà¸‡à¹„à¸Ÿà¸à¹ˆà¸­à¸™)", VN1 = "ChÃ¢m lá»­a", VN2 = "Tháº¯p sÃ¡ng Ä‘uá»‘c (cáº§m Ä‘uá»‘c trÆ°á»›c).", Callback = function() Functions:B2C3Func("Maze/Fire"); end};
                    {type = "Button", EN = "Escape", EN2 = "Teleport to the exit.", TH1 = "à¸­à¸­à¸", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¸—à¸²à¸‡à¸­à¸­à¸", VN1 = "ThoÃ¡t", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n lá»‘i ra.", Callback = function() Functions:B2C3Func("Maze/Escape"); end};
                    {type = "Space"};
                    {type = "Toggle", EN = "ESP Monster", EN2 = "Show monster's hitbox.", TH1 = "ESP à¸œà¸µ", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™à¸œà¸µ", VN1 = "ESP QuÃ¡i váº­t", VN2 = "Hiá»ƒn thá»‹ khung Ä‘Ã¡nh dáº¥u quÃ¡i váº­t.", Path = "Maze/ESP/GrinDemon", Indicator = "ESP GrinDemon", Callback = function(state) Functions:B2C3ESP("Maze/GrinDemon", state); end};
                });
                add("Chapter", "book-open", "Bell", "book-open", "B2C3", {
                    {type = "Button", EN = "Enter Zone", EN2 = "Teleport to the cutscene.", TH1 = "à¸§à¸²à¸›à¹€à¸‚à¹‰à¸²à¸”à¹ˆà¸²à¸™", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¸„à¸±à¸•à¸‹à¸µà¸™", VN1 = "VÃ o khu vá»±c", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n cáº£nh cáº¯t.", Callback = function() Functions:B2C3Func("Bell/Zone"); end};
                    {type = "Button", EN = "Kill All Flys", EN2 = "Teleport & kill all flys.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸†à¹ˆà¸²à¹à¸¡à¸¥à¸‡", TH2 = "à¸§à¸²à¸›à¸†à¹ˆà¸²à¹à¸¡à¸¥à¸‡", VN1 = "Diá»‡t táº¥t cáº£ ruá»“i", VN2 = "Dá»‹ch chuyá»ƒn vÃ  tiÃªu diá»‡t táº¥t cáº£ ruá»“i.", Callback = function() Functions:B2C3Func("Bell/Flys"); end};
                    {type = "Button", EN = "Auto Bell", EN2 = "Auto ring the bell and attack the monster.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸£à¸°à¸†à¸±à¸‡", TH2 = "à¸­à¸­à¹‚à¸•à¹‰à¸•à¸µà¸£à¸°à¸†à¸±à¸‡à¹à¸¥à¸°à¸ªà¸¹à¹‰à¸à¸±à¸šà¸œà¸µ", VN1 = "Tá»± Ä‘á»™ng Ä‘Ã¡nh chuÃ´ng", VN2 = "Tá»± Ä‘á»™ng rung chuÃ´ng vÃ  táº¥n cÃ´ng quÃ¡i váº­t.", Callback = function()
                        notify("<font color='rgb(255,0,0)'>WARNING</font>", "Hold on, Script is Initializing, Do not press again.", "circle-alert", 10);
                        Functions:B2C3Func("Bell/Auto");
                    end};
                    {type = "Space"};
                    {type = "Button", EN = "Teleport To Door", EN2 = "Teleport to the puzzle door.", TH1 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¸›à¸£à¸°à¸•à¸¹", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¸›à¸£à¸°à¸•à¸¹à¹€à¸žà¸·à¹ˆà¸­à¹à¸à¹‰à¸›à¸£à¸´à¸¨à¸™à¸²", VN1 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n cá»­a", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n cá»­a giáº£i Ä‘á»‘.", Callback = function() Functions:B2C3Func("Bell/TpDoor"); end};
                    {type = "Button", EN = "Auto Complete Puzzle", EN2 = "Auto complete the puzzle near the door.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¹à¸à¹‰à¸›à¸£à¸´à¸¨à¸™à¸²", TH2 = "à¸­à¸­à¹‚à¸•à¹‰à¹à¸à¹‰à¸›à¸£à¸´à¸¨à¸™à¸²à¹€à¸¡à¸·à¹ˆà¸­à¸­à¸¢à¸¹à¹ˆà¹ƒà¸à¸¥à¹‰à¸›à¸£à¸°à¸•à¸¹", VN1 = "Tá»± Ä‘á»™ng giáº£i Ä‘á»‘ cá»­a", VN2 = "Tá»± Ä‘á»™ng giáº£i Ä‘á»‘ khi Ä‘á»©ng gáº§n cá»­a.", Callback = function() Functions:B2C3Func("Bell/Puzzle"); end};
                    {type = "Button", EN = "Auto Run", EN2 = "Teleport to the exit.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸§à¸´à¹ˆà¸‡", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¸—à¸²à¸‡à¸­à¸­à¸", VN1 = "Tá»± Ä‘á»™ng cháº¡y", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n lá»‘i thoÃ¡t.", Callback = function() Functions:B2C3Func("Bell/Run"); end};
                });
                add("Chapter", "book-open", "Enzukai", "book-open", "B2C3", {
                    {type = "Button", EN = "Enter Zone", EN2 = "Teleport to enzukai.", TH1 = "à¸§à¸²à¸›à¹€à¸‚à¹‰à¸²à¸”à¹ˆà¸²à¸™", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¸œà¸µ", VN1 = "VÃ o khu vá»±c", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n Enzukai.", Callback = function() Functions:B2C3Func("Enzukai/Enter"); end};
                    {type = "Button", EN = "Auto Complete", EN2 = "Auto interact with Enzukai.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸œà¹ˆà¸²à¸™à¸”à¹ˆà¸²à¸™", TH2 = "à¸­à¸­à¹‚à¸•à¹‰à¸„à¸¸à¸¢à¸à¸±à¸šà¸œà¸µà¸•à¸­à¸™à¸­à¸¢à¸¹à¹ˆà¸šà¸™à¹à¸ž", VN1 = "Tá»± Ä‘á»™ng hoÃ n thÃ nh", VN2 = "Tá»± Ä‘á»™ng tÆ°Æ¡ng tÃ¡c vá»›i Enzukai.", Callback = function() Functions:B2C3Func("Enzukai/Auto"); end};
                });
                add("Chapter", "book-open", "Father", "book-open", "B2C3", {
                    {type = "Button", EN = "Fix Black Screen", EN2 = "Hide the black screen UI bug.", TH1 = "à¹à¸à¹‰à¸šà¸±à¸„à¸«à¸™à¹‰à¸²à¸ˆà¸­à¸”à¸³", TH2 = "à¸‹à¹ˆà¸­à¸™à¸«à¸™à¹‰à¸²à¸ˆà¸­à¸”à¸³à¸—à¸µà¹ˆà¸„à¹‰à¸²à¸‡", VN1 = "Sá»­a lá»—i mÃ n hÃ¬nh Ä‘en", VN2 = "áº¨n mÃ n hÃ¬nh Ä‘en bá»‹ káº¹t.", Callback = function() Functions:B2C3Func("Father/Fix"); end};
                    {type = "Button", EN = "Disable Isamu", EN2 = "Disable Isamu hitbox.", TH1 = "à¹€à¸žà¸´à¸à¹€à¸‰à¸¢à¸•à¹ˆà¸­à¸à¸²à¸£à¹‚à¸ˆà¸¡à¸•à¸µà¸‚à¸­à¸‡ Isamu", TH2 = "à¸›à¸´à¸” hitbox à¸‚à¸­à¸‡ Isamu", VN1 = "VÃ´ hiá»‡u hÃ³a Isamu", VN2 = "Táº¯t hitbox cá»§a Isamu.", Callback = function() Functions:B2C3Func("Father/Isamu"); end};
                    {type = "Button", EN = "Teleport To Safe Spot", EN2 = "Teleport to safe spot.", TH1 = "à¸§à¸²à¸›à¹„à¸›à¸ˆà¸¸à¸”à¸—à¸µà¹ˆà¸›à¸¥à¸­à¸”à¸ à¸±à¸¢", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸ˆà¸¸à¸”à¸›à¸¥à¸­à¸”à¸ à¸±à¸¢", VN1 = "Äáº¿n nÆ¡i an toÃ n", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n vá»‹ trÃ­ an toÃ n.", Callback = function() Functions:B2C3Func("Father/Auto"); end};
                });
                add("Chapter", "book-open", "Train", "book-open", "B2C3", {
                    {type = "Button", EN = "Enter Zone", EN2 = "Teleport to the arrival area.", TH1 = "à¸§à¸²à¸›à¹€à¸‚à¹‰à¸²à¸”à¹ˆà¸²à¸™", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¸£à¸–à¹„à¸Ÿ", VN1 = "VÃ o khu vá»±c", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n khu vá»±c tÃ u há»a.", Callback = function() Functions:B2C3Func("Train"); end};
                });
                add("Chapter", "book-open", "Larves", "book-open", "B2C3", {
                    {type = "Button", EN = "Auto Complete", EN2 = "Teleport to the exit.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸œà¹ˆà¸²à¸™à¸”à¹ˆà¸²à¸™", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸²à¸‡à¸­à¸­à¸", VN1 = "Tá»± Ä‘á»™ng hoÃ n thÃ nh", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n lá»‘i ra.", Callback = function() Functions:B2C3Func("Larves"); end};
                    {type = "Space"};
                    {type = "Toggle", EN = "ESP Larves", EN2 = "Show larve's hitbox.", TH1 = "ESP à¸«à¸™à¸­à¸™", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™à¸«à¸™à¸­à¸™", VN1 = "ESP áº¤u trÃ¹ng", VN2 = "Hiá»ƒn thá»‹ khung Ä‘Ã¡nh dáº¥u áº¥u trÃ¹ng.", Path = "Larves/ESP/Larves", Indicator = "ESP Larves", Callback = function(state) Functions:B2C3ESP("Larves/Larves", state); end};
                    {type = "Toggle", EN = "ESP Soldier", EN2 = "Show soldier's hitbox.", TH1 = "ESP à¸—à¸«à¸²à¸£", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™à¸—à¸«à¸²à¸£", VN1 = "ESP Binh lÃ­nh", VN2 = "Hiá»ƒn thá»‹ khung Ä‘Ã¡nh dáº¥u lÃ­nh tÆ°á»£ng.", Path = "Larves/ESP/Soldier", Indicator = "ESP Soldier", Callback = function(state) Functions:B2C3ESP("Larves/Soldier", state); end};
                    {type = "Toggle", EN = "ESP Boogey", EN2 = "Show Boogeyman's hitbox.", TH1 = "ESP à¸šà¸¹à¸à¸µà¹‰à¹à¸¡à¸™", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™à¸šà¸¹à¸à¸µà¹‰à¹à¸¡à¸™", VN1 = "ESP Boogeyman", VN2 = "Hiá»ƒn thá»‹ khung Ä‘Ã¡nh dáº¥u Boogeyman.", Path = "Larves/ESP/Boogey", Indicator = "ESP Boogey", Callback = function(state) Functions:B2C3ESP("Larves/Boogey", state); end};
                });
                add("Chapter", "book-open", "Mud", "book-open", "B2C3", {
                    {type = "Button", EN = "Auto Complete", EN2 = "Teleport to the exit.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸œà¹ˆà¸²à¸™à¸”à¹ˆà¸²à¸™", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸²à¸‡à¸­à¸­à¸", VN1 = "Tá»± Ä‘á»™ng hoÃ n thÃ nh", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n lá»‘i ra.", Callback = function() Functions:B2C3Func("Mud"); end};
                });
                add("Chapter", "book-open", "Yurei", "book-open", "B2C3", {
                    {type = "Button", EN = "Teleport To House", EN2 = "Teleport to the house.", TH1 = "à¸§à¸²à¸›à¹€à¸‚à¹‰à¸²à¸šà¹‰à¸²à¸™", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¸šà¹‰à¸²à¸™", VN1 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n nhÃ ", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n ngÃ´i nhÃ .", Callback = function() Functions:B2C3Func("Yurei/House"); end};
                    {type = "Button", EN = "Auto Click Items", EN2 = "Click all cursed items.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸à¸”à¹„à¸­à¹€à¸—à¸¡", TH2 = "à¸­à¸­à¹‚à¸•à¹‰à¸à¸”à¸„à¸¥à¸´à¸à¹„à¸­à¹€à¸—à¸¡à¸—à¸µà¹ˆà¸–à¸¹à¸à¸•à¹‰à¸­à¸‡", VN1 = "Tá»± Ä‘á»™ng chá»n váº­t pháº©m", VN2 = "Tá»± Ä‘á»™ng nháº¥n vÃ o cÃ¡c váº­t pháº©m bá»‹ nguyá»n.", Callback = function() Functions:B2C3Func("Yurei/Click"); end};
                });
                add("Chapter", "book-open", "Boss", "book-open", "B2C3", {
                    {type = "Toggle", EN = "Auto Complete", EN2 = "Auto kill Yurei (enable after fight starts).", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸œà¹ˆà¸²à¸™à¸”à¹ˆà¸²à¸™", TH2 = "à¸­à¸­à¹‚à¸•à¹‰à¸†à¹ˆà¸²à¸œà¸µ (à¹€à¸›à¸´à¸”à¸«à¸¥à¸±à¸‡à¹€à¸£à¸´à¹ˆà¸¡à¸ªà¸¹à¹‰)", VN1 = "Tá»± Ä‘á»™ng diá»‡t Yurei", VN2 = "Tá»± Ä‘á»™ng tiÃªu diá»‡t Yurei (báº­t sau khi tráº­n Ä‘áº¥u báº¯t Ä‘áº§u).", Path = "Boss/AutoKillYurei", Indicator = "Auto Kill Yurei", Callback = function(state)
                        if state then CoruTask.Handle("B2C3@Yurei"); end;
                    end};
                    {type = "Space"};
                    {type = "Button", EN = "Clear Map", EN2 = "Remove map's border.", TH1 = "à¹€à¸„à¸¥à¸µà¸¢à¸žà¸·à¹‰à¸™à¸—à¸µà¹ˆ", TH2 = "à¸¥à¸šà¸à¸³à¹à¸žà¸‡à¹à¸¡à¸žà¸­à¸­à¸", VN1 = "XÃ³a rÃ o cháº¯n", VN2 = "XÃ³a bá» rÃ o cháº¯n báº£n Ä‘á»“.", Callback = function() Functions:B2C3Func("Boss/Clear"); end};
                    {type = "Button", EN = "Teleport To Safe Spot", EN2 = "Teleport outside the border.", TH1 = "à¸§à¸²à¸›à¹„à¸›à¸ˆà¸¸à¸”à¸—à¸µà¹ˆà¸›à¸¥à¸­à¸”à¸ à¸±à¸¢", TH2 = "à¸§à¸²à¸›à¸­à¸­à¸à¹„à¸›à¸™à¸­à¸à¸à¸³à¹à¸žà¸‡à¹à¸¡à¸ž", VN1 = "Äáº¿n nÆ¡i an toÃ n", VN2 = "Dá»‹ch chuyá»ƒn ra ngoÃ i rÃ o cháº¯n.", Callback = function() Functions:B2C3Func("Boss/TpSafe"); end};
                    {type = "Button", EN = "Get Katanas", EN2 = "Teleport & grab katanas.", TH1 = "à¹€à¸à¹‡à¸šà¸”à¸²à¸š", TH2 = "à¸§à¸²à¸›à¹€à¸à¹‡à¸šà¸”à¸²à¸š", VN1 = "Láº¥y Katana", VN2 = "Dá»‹ch chuyá»ƒn vÃ  nháº·t kiáº¿m Katana.", Callback = function() Functions:B2C3Func("Boss/Katanas"); end};
                });
                add("Chapter", "book-open", "Hell", "book-open", "B2C3", {
                    {type = "Button", EN = "Auto Run", EN2 = "Teleport to the exit.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸œà¹ˆà¸²à¸™à¸”à¹ˆà¸²à¸™", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸²à¸‡à¸­à¸­à¸", VN1 = "Tá»± Ä‘á»™ng cháº¡y", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n lá»‘i ra.", Callback = function() Functions:B2C3Func("Hell/Run"); end};
                });
            elseif Chapter == "B2C4" then
                add("Chapter", "book-open", "Bypass", "book-open", "B2C4", {
                    {type = "Button", EN = "Patched Inventory", EN2 = "Fix stuck inventory screen.", TH1 = "à¹à¸à¹‰à¸šà¸±à¸„à¸à¸£à¸°à¹€à¸›à¹‹à¸²", TH2 = "à¹à¸à¹‰à¸à¸£à¸°à¹€à¸›à¹‹à¸²à¸„à¹‰à¸²à¸‡à¸à¸¥à¸²à¸‡à¸ˆà¸­", VN1 = "Sá»­a lá»—i tÃºi Ä‘á»“", VN2 = "Sá»­a lá»—i mÃ n hÃ¬nh tÃºi Ä‘á»“ bá»‹ káº¹t.", Callback = Functions.INVBP};
                    {type = "Button", EN = "Patched Reporter Cutscene", EN2 = "Fix stuck reporter cutscene in 6 floor building.", TH1 = "à¹à¸à¹‰à¸šà¸±à¸„à¸„à¸±à¸•à¸‹à¸µà¸™à¸™à¸±à¸à¸‚à¹ˆà¸²à¸§", TH2 = "à¹à¸à¹‰à¸šà¸±à¸„à¸„à¸±à¸•à¸‹à¸µà¸™à¸•à¸¶à¸ 6 à¸Šà¸±à¹‰à¸™", VN1 = "Sá»­a lá»—i cáº£nh phÃ³ng viÃªn", VN2 = "Sá»­a lá»—i káº¹t cáº£nh cáº¯t á»Ÿ tÃ²a nhÃ  6 táº§ng.", Callback = Functions.B2C4BP1};
                    {type = "Button", EN = "Patched Mother's Game", EN2 = "Fix missing answers in mother's trivia.", TH1 = "à¹à¸à¹‰à¸šà¸±à¸„à¸„à¸³à¸–à¸²à¸¡à¸‚à¸­à¸‡à¹à¸¡à¹ˆ", TH2 = "à¹à¸à¹‰à¸šà¸±à¸„à¸„à¸³à¸•à¸­à¸šà¹„à¸¡à¹ˆà¸‚à¸¶à¹‰à¸™à¹ƒà¸™à¸¡à¸´à¸™à¸´à¹€à¸à¸¡à¹à¸¡à¹ˆ", VN1 = "Sá»­a lá»—i cÃ¢u há»i Mother", VN2 = "Sá»­a lá»—i khÃ´ng hiá»‡n Ä‘Ã¡p Ã¡n trong minigame cá»§a Mother.", Callback = Functions.B2C4BP2};
                });
                add("Chapter", "book-open", "Cave", "book-open", "B2C4", {
                    {type = "Button", EN = "Auto Complete", EN2 = "Teleport to the exit of this cave.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸œà¹ˆà¸²à¸™à¸”à¹ˆà¸²à¸™", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¸—à¸²à¸‡à¸­à¸­à¸à¸–à¹‰à¸³", VN1 = "Tá»± Ä‘á»™ng hoÃ n thÃ nh", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n lá»‘i ra cá»§a hang.", Callback = function() Functions:B2C4Func("Cave"); end};
                });
                add("Chapter", "book-open", "City", "book-open", "B2C4", {
                    {type = "Button", EN = "Auto Complete", EN2 = "Teleport to the white door.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸œà¹ˆà¸²à¸™à¸”à¹ˆà¸²à¸™", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¸›à¸£à¸°à¸•à¸¹à¸ªà¸µà¸‚à¸²à¸§", VN1 = "Tá»± Ä‘á»™ng hoÃ n thÃ nh", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n cá»­a tráº¯ng.", Callback = function() Functions:B2C4Func("City/Auto"); end};
                    {type = "Space"};
                    {type = "Button", EN = "Destroy Glass", EN2 = "Remove glasses from the floor.", TH1 = "à¸¥à¸šà¸à¸£à¸°à¸ˆà¸à¸­à¸­à¸", TH2 = "à¸¥à¸šà¸à¸£à¸°à¸ˆà¸à¸—à¸µà¹ˆà¸­à¸¢à¸¹à¹ˆà¸šà¸™à¸žà¸·à¹‰à¸™à¸­à¸­à¸", VN1 = "XÃ³a kÃ­nh vá»¡", VN2 = "XÃ³a bá» cÃ¡c máº£nh kÃ­nh trÃªn sÃ n.", Callback = function() Functions:B2C4Func("City/Glass"); end};
                    {type = "Toggle", EN = "ESP Glass", EN2 = "Show glass's hitbox.", TH1 = "ESP à¸à¸£à¸°à¸ˆà¸", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™à¸à¸£à¸°à¸ˆà¸", VN1 = "ESP KÃ­nh", VN2 = "Hiá»ƒn thá»‹ khung Ä‘Ã¡nh dáº¥u kÃ­nh.", Path = "City/ESP/Glass", Indicator = "ESP Glass", Callback = function(state) Functions:B2C4ESP("City/Glass", state); end};
                    {type = "Toggle", EN = "ESP Enzukai", EN2 = "Show Enzukai's hitbox.", TH1 = "ESP à¸œà¸µ", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™à¸œà¸µ", VN1 = "ESP Enzukai", VN2 = "Hiá»ƒn thá»‹ khung Ä‘Ã¡nh dáº¥u Enzukai.", Path = "City/ESP/Enzukai", Indicator = "ESP Enzukai", Callback = function(state) Functions:B2C4ESP("City/Enzukai", state); end};
                });
                add("Chapter", "book-open", "Office", "book-open", "B2C4", {
                    {type = "Button", EN = "Talk", EN2 = "Teleport to NPC.", TH1 = "à¸„à¸¸à¸¢", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸«à¸² NPC", VN1 = "NÃ³i chuyá»‡n", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n NPC.", Callback = function() Functions:B2C4Func("Office/Talk"); end};
                    {type = "Button", EN = "Auto Codes", EN2 = "Interact with keypad first.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¹ƒà¸ªà¹ˆà¹‚à¸„à¹‰à¸”", TH2 = "à¸à¸”à¸›à¸¸à¹ˆà¸¡à¸—à¸µà¹ˆà¸›à¸£à¸°à¸•à¸¹à¸à¹ˆà¸­à¸™", VN1 = "Tá»± Ä‘á»™ng nháº­p mÃ£", VN2 = "TÆ°Æ¡ng tÃ¡c vá»›i bÃ n phÃ­m trÆ°á»›c.", Callback = function() Functions:B2C4Func("Office/Auto"); end};
                    {type = "Space"};
                    {type = "Button", EN = "Collect Item", EN2 = "Teleport, collect item, and escape (Rooftop).", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸œà¹ˆà¸²à¸™à¸”à¹ˆà¸²à¸™", TH2 = "à¸§à¸²à¸›à¹€à¸à¹‡à¸šà¹„à¸­à¹€à¸—à¸¡à¹à¸¥à¸°à¸­à¸­à¸ (à¸Šà¸±à¹‰à¸™à¸”à¸²à¸”à¸Ÿà¹‰à¸²)", VN1 = "Nháº·t váº­t pháº©m", VN2 = "Dá»‹ch chuyá»ƒn, nháº·t váº­t pháº©m vÃ  thoÃ¡t (SÃ¢n thÆ°á»£ng).", Callback = function() Functions:B2C4Func("Office/Top"); end};
                });
                add("Chapter", "book-open", "Mall", "book-open", "B2C4", {
                    {type = "Button", EN = "Auto Walkie Talkies", EN2 = "Teleport & interact with walkie talkie.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸à¸”à¸§à¸­à¸ªà¸·à¹ˆà¸­à¸ªà¸²à¸£", TH2 = "à¸§à¸²à¸›à¹à¸¥à¸°à¸à¸”à¹ƒà¸Šà¹‰à¸‡à¸²à¸™", VN1 = "Tá»± Ä‘á»™ng báº­t bá»™ Ä‘Ã m", VN2 = "Dá»‹ch chuyá»ƒn vÃ  tÆ°Æ¡ng tÃ¡c vá»›i bá»™ Ä‘Ã m.", Callback = function() Functions:B2C4Func("Mall/Talk"); end};
                    {type = "Button", EN = "Auto Trigger Escape", EN2 = "Teleport to entrance to trigger event.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸«à¸¥à¸šà¸«à¸™à¸µ", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¸—à¸²à¸‡à¹€à¸‚à¹‰à¸²à¹€à¸žà¸·à¹ˆà¸­à¹€à¸£à¸´à¹ˆà¸¡à¸„à¸±à¸•à¸‹à¸µà¸™", VN1 = "Tá»± Ä‘á»™ng kÃ­ch hoáº¡t thoÃ¡t", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n lá»‘i vÃ o Ä‘á»ƒ kÃ­ch hoáº¡t sá»± kiá»‡n.", Callback = function() Functions:B2C4Func("Mall/Trigger"); end};
                    {type = "Button", EN = "Auto Punch Eyes", EN2 = "Teleport & punch eyes.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸•à¹ˆà¸­à¸¢à¸”à¸§à¸‡à¸•à¸²", TH2 = "à¸§à¸²à¸›à¹à¸¥à¸°à¸•à¹ˆà¸­à¸¢à¸”à¸§à¸‡à¸•à¸²", VN1 = "Tá»± Ä‘á»™ng Ä‘áº¥m máº¯t", VN2 = "Dá»‹ch chuyá»ƒn vÃ  Ä‘áº¥m cÃ¡c con máº¯t.", Callback = function() Functions:B2C4Func("Mall/Eyes"); end};
                    {type = "Button", EN = "Grab Speaker", EN2 = "Teleport & grab the speaker.", TH1 = "à¹€à¸à¹‡à¸šà¸¥à¸³à¹‚à¸žà¸‡", TH2 = "à¸§à¸²à¸›à¹à¸¥à¸°à¹€à¸à¹‡à¸šà¸¥à¸³à¹‚à¸žà¸‡", VN1 = "Láº¥y loa", VN2 = "Dá»‹ch chuyá»ƒn vÃ  nháº·t loa.", Callback = function() Functions:B2C4Func("Mall/Grab"); end};
                    {type = "Button", EN = "Place Speaker", EN2 = "Teleport & place the speaker.", TH1 = "à¸§à¸²à¸‡à¸¥à¸³à¹‚à¸žà¸‡", TH2 = "à¸§à¸²à¸›à¹à¸¥à¸°à¸§à¸²à¸‡à¸¥à¸³à¹‚à¸žà¸‡", VN1 = "Äáº·t loa", VN2 = "Dá»‹ch chuyá»ƒn vÃ  Ä‘áº·t loa.", Callback = function() Functions:B2C4Func("Mall/Place"); end};
                    {type = "Space"};
                    {type = "Toggle", EN = "ESP Coins", EN2 = "Show coin's box.", TH1 = "ESP à¹€à¸«à¸£à¸µà¸¢à¸", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™à¹€à¸«à¸£à¸µà¸¢à¸", VN1 = "ESP Xu", VN2 = "Hiá»ƒn thá»‹ khung Ä‘Ã¡nh dáº¥u xu.", Path = "Mall/ESP/Coins", Indicator = "ESP Coins", Callback = function(state) Functions:B2C4ESP("Mall/Coins", state); end};
                    {type = "Toggle", EN = "ESP Walkie Talkies", EN2 = "Show walkie talkie's box.", TH1 = "ESP à¸§à¸­à¸ªà¸·à¹ˆà¸­à¸ªà¸²à¸£", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™à¸§à¸­à¸ªà¸·à¹ˆà¸­à¸ªà¸²à¸£", VN1 = "ESP Bá»™ Ä‘Ã m", VN2 = "Hiá»ƒn thá»‹ khung Ä‘Ã¡nh dáº¥u bá»™ Ä‘Ã m.", Path = "Mall/ESP/Walkie", Indicator = "ESP Walkie", Callback = function(state) Functions:B2C4ESP("Mall/Talk", state); end};
                    {type = "Toggle", EN = "ESP Monsters", EN2 = "Show monster's hitbox.", TH1 = "ESP à¸œà¸µ", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™à¸œà¸µ", VN1 = "ESP QuÃ¡i váº­t", VN2 = "Hiá»ƒn thá»‹ khung Ä‘Ã¡nh dáº¥u quÃ¡i váº­t.", Path = "Mall/ESP/Monsters", Indicator = "ESP Monsters", Callback = function(state) Functions:B2C4ESP("Mall/Monsters", state); end};
                    {type = "Space"};
                    {type = "Button", EN = "Auto Chase 1", EN2 = "Ensure map is loaded before pressing.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸§à¸´à¹ˆà¸‡ 1", TH2 = "à¸¡à¸±à¹ˆà¸™à¹ƒà¸ˆà¸§à¹ˆà¸²à¹à¸¡à¸žà¹‚à¸«à¸¥à¸”à¹€à¸ªà¸£à¹‡à¸ˆà¸à¹ˆà¸­à¸™à¸à¸”", VN1 = "Tá»± Ä‘á»™ng cháº¡y 1", VN2 = "Äáº£m báº£o báº£n Ä‘á»“ Ä‘Ã£ táº£i xong trÆ°á»›c khi nháº¥n.", Callback = function() Functions:B2C4Func("Mall/Chase1"); end};
                    {type = "Button", EN = "Auto Chase 2", EN2 = "Teleport to the elevator.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸§à¸´à¹ˆà¸‡ 2", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¸¥à¸´à¸Ÿà¸•à¹Œ", VN1 = "Tá»± Ä‘á»™ng cháº¡y 2", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n thang mÃ¡y.", Callback = function() Functions:B2C4Func("Mall/Chase2"); end};
                });
                add("Chapter", "book-open", "Car", "book-open", "B2C4", {
                    {type = "Button", EN = "Auto Collect Car Parts", EN2 = "Teleport & collect all car parts.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¹€à¸à¹‡à¸šà¸Šà¸´à¹‰à¸™à¸ªà¹ˆà¸§à¸™à¸£à¸–", TH2 = "à¸§à¸²à¸›à¹à¸¥à¹‰à¸§à¹€à¸à¹‡à¸šà¸Šà¸´à¹‰à¸™à¸ªà¹ˆà¸§à¸™à¸£à¸–à¸—à¸±à¹‰à¸‡à¸«à¸¡à¸”", VN1 = "Tá»± Ä‘á»™ng nháº·t phá»¥ tÃ¹ng xe", VN2 = "Dá»‹ch chuyá»ƒn vÃ  thu tháº­p táº¥t cáº£ phá»¥ tÃ¹ng xe.", Callback = function() Functions:B2C4Func("Car/Collect"); end};
                    {type = "Button", EN = "Answer", EN2 = "Give mother the correct answer.", TH1 = "à¸•à¸­à¸šà¸„à¸³à¸–à¸²à¸¡", TH2 = "à¸•à¸­à¸šà¸„à¸³à¸–à¸²à¸¡à¹ƒà¸«à¹‰à¸­à¸±à¸•à¹‚à¸™à¸¡à¸±à¸•à¸´", VN1 = "Tráº£ lá»i cÃ¢u há»i", VN2 = "Tá»± Ä‘á»™ng chá»n Ä‘Ã¡p Ã¡n Ä‘Ãºng cho Mother.", Callback = function() Functions:B2C4Func("Car/Answer"); end};
                });
                add("Chapter", "book-open", "Drawing", "book-open", "B2C4", {
                    {type = "Button", EN = "Teleport Outside", EN2 = "Teleport to the gate.", TH1 = "à¸§à¸²à¸›à¹„à¸›à¸‚à¹‰à¸²à¸‡à¸™à¸­à¸", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¸—à¸²à¸‡à¹€à¸‚à¹‰à¸²à¸«à¸¡à¸¹à¹ˆà¸šà¹‰à¸²à¸™", VN1 = "Dá»‹ch chuyá»ƒn ra ngoÃ i", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n cá»•ng lÃ ng.", Callback = function() Functions:B2C4Func("Draw/Outside"); end};
                    {type = "Button", EN = "Teleport Inside", EN2 = "Enter village without triggering Senzai.", TH1 = "à¸§à¸²à¸›à¹„à¸›à¸‚à¹‰à¸²à¸‡à¹ƒà¸™", TH2 = "à¸§à¸²à¸›à¹€à¸‚à¹‰à¸²à¸«à¸¡à¸¹à¹ˆà¸šà¹‰à¸²à¸™à¹‚à¸”à¸¢à¹„à¸¡à¹ˆà¹€à¸£à¸µà¸¢à¸à¸œà¸µ", VN1 = "Dá»‹ch chuyá»ƒn vÃ o trong", VN2 = "VÃ o lÃ ng mÃ  khÃ´ng kÃ­ch hoáº¡t Senzai.", Callback = function() Functions:B2C4Func("Draw/Inside"); end};
                    {type = "Button", EN = "Teleport To Pad", EN2 = "Teleport to the drawing pad.", TH1 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¹à¸—à¹ˆà¸™", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¹à¸—à¹ˆà¸™à¸§à¸²à¸”à¸£à¸¹à¸›", VN1 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n báº£ng váº½", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n báº£ng váº½ tranh.", Callback = function() Functions:B2C4Func("Draw/Tp"); end};
                    {type = "Button", EN = "Draw", EN2 = "Draw automatically at pad.", TH1 = "à¸§à¸²à¸”à¸£à¸¹à¸›", TH2 = "à¸§à¸²à¸”à¸£à¸¹à¸›à¸­à¸±à¸•à¹‚à¸™à¸¡à¸±à¸•à¸´", VN1 = "Váº½ tranh", VN2 = "Tá»± Ä‘á»™ng váº½ tranh táº¡i báº£ng.", Callback = function() Functions:B2C4Func("Draw/Draw"); end};
                    {type = "Button", EN = "Teleport To Pillar", EN2 = "Teleport to the pillar.", TH1 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¹€à¸ªà¸²", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¹€à¸ªà¸²à¸œà¸µ", VN1 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n cá»™t", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n cá»™t.", Callback = function() Functions:B2C4Func("Draw/Pillar"); end};
                    {type = "Button", EN = "Collect Quest Items", EN2 = "Teleport & collect dropped items.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¹€à¸à¹‡à¸šà¹„à¸­à¹€à¸—à¸¡à¸ˆà¸²à¸à¸œà¸µ", TH2 = "à¸§à¸²à¸›à¹à¸¥à¸°à¹€à¸à¹‡à¸šà¹„à¸­à¹€à¸—à¸¡à¸—à¸µà¹ˆà¸”à¸£à¸­à¸›", VN1 = "Nháº·t váº­t pháº©m nhiá»‡m vá»¥", VN2 = "Dá»‹ch chuyá»ƒn vÃ  nháº·t váº­t pháº©m rÆ¡i ra.", Callback = function() Functions:B2C4Func("Draw/Item"); end};
                    {type = "Space"};
                    {type = "Toggle", EN = "ESP Senzai", EN2 = "Show Senzai's hitbox.", TH1 = "ESP à¸œà¸µ", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™à¸œà¸µ", VN1 = "ESP Senzai", VN2 = "Hiá»ƒn thá»‹ khung Ä‘Ã¡nh dáº¥u Senzai.", Path = "Draw/ESP/Senzai", Indicator = "ESP Senzai", Callback = function(state) Functions:B2C4ESP("Draw/Senzai", state); end};
                    {type = "Toggle", EN = "ESP Ingredients", EN2 = "Show ingredient's box.", TH1 = "ESP à¸§à¸±à¸•à¸–à¸¸à¸”à¸´à¸š", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™à¸§à¸±à¸•à¸–à¸¸à¸”à¸´à¸š", VN1 = "ESP NguyÃªn liá»‡u", VN2 = "Hiá»ƒn thá»‹ khung Ä‘Ã¡nh dáº¥u nguyÃªn liá»‡u.", Path = "Draw/ESP/Ingredients", Indicator = "ESP Ingredients", Callback = function(state) Functions:B2C4ESP("Draw/Ingredients", state); end};
                    {type = "Toggle", EN = "ESP Drawings", EN2 = "Show pad's box.", TH1 = "ESP à¹à¸—à¹ˆà¸™à¸§à¸²à¸”à¸£à¸¹à¸›", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™à¹à¸—à¹ˆà¸™à¸§à¸²à¸”à¸£à¸¹à¸›", VN1 = "ESP Báº£ng váº½", VN2 = "Hiá»ƒn thá»‹ khung Ä‘Ã¡nh dáº¥u báº£ng váº½.", Path = "Draw/ESP/Pad", Indicator = "ESP Drawings", Callback = function(state) Functions:B2C4ESP("Draw/Drawings", state); end};
                });
                add("Chapter", "book-open", "Enzukai", "book-open", "B2C4", {
                    {type = "Button", EN = "Godmode", EN2 = "Disable monsters from touching you.", TH1 = "à¸­à¸¡à¸•à¸°", TH2 = "à¸à¸±à¸™à¹„à¸¡à¹ˆà¹ƒà¸«à¹‰à¸œà¸µà¹à¸•à¸°à¸•à¸±à¸§à¹„à¸”à¹‰", VN1 = "Báº¥t tá»­", VN2 = "VÃ´ hiá»‡u hÃ³a va cháº¡m tá»« quÃ¡i váº­t.", Callback = function() Functions:B2C4Func("Godmode"); end};
                    {type = "Space"};
                    {type = "Button", EN = "Auto Help Survivors", EN2 = "Teleport & interact with survivors.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸Šà¹ˆà¸§à¸¢à¸„à¸™", TH2 = "à¸§à¸²à¸›à¹à¸¥à¸°à¸Šà¹ˆà¸§à¸¢à¹€à¸«à¸¥à¸·à¸­", VN1 = "Tá»± Ä‘á»™ng cá»©u ngÆ°á»i", VN2 = "Dá»‹ch chuyá»ƒn vÃ  cá»©u ngÆ°á»i sá»‘ng sÃ³t.", Callback = function() Functions:B2C4Func("Survivors"); end};
                    {type = "Toggle", EN = "ESP Survivors", EN2 = "Show survivor's box.", TH1 = "ESP à¸œà¸¹à¹‰à¸£à¸­à¸”à¸Šà¸µà¸§à¸´à¸•", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™à¸œà¸¹à¹‰à¸£à¸­à¸”à¸Šà¸µà¸§à¸´à¸•", VN1 = "ESP NgÆ°á»i sá»‘ng sÃ³t", VN2 = "Hiá»ƒn thá»‹ khung Ä‘Ã¡nh dáº¥u ngÆ°á»i sá»‘ng sÃ³t.", Path = "Enzukai/ESP/Survivors", Indicator = "ESP Survivors", Callback = function(state) Functions:B2C4ESP("Survivors", state); end};
                    {type = "Space"};
                    {type = "Toggle", EN = "Auto Kill Enzukai-Ryu", EN2 = "Auto charge and kill Enzukai.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸†à¹ˆà¸² Enzukai", TH2 = "à¸­à¸­à¹‚à¸•à¹‰à¸Šà¸²à¸£à¹Œà¸ˆà¹à¸¥à¸°à¸†à¹ˆà¸² Enzukai", VN1 = "Tá»± Ä‘á»™ng diá»‡t Enzukai-Ryu", VN2 = "Tá»± Ä‘á»™ng náº¡p nÄƒng lÆ°á»£ng vÃ  tiÃªu diá»‡t Enzukai.", Path = "Enzukai/Auto Kill Enzukai-Ryu", Indicator = "Auto Kill Enzukai", Callback = function(state)
                        if state then CoruTask.Handle("B2C4@EnzukaiRyu"); end;
                    end};
                    {type = "Toggle", EN = "Auto Kill Monsters", EN2 = "Auto kill Enzukai's followers.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸†à¹ˆà¸²à¸œà¸µ", TH2 = "à¸­à¸­à¹‚à¸•à¹‰à¸†à¹ˆà¸²à¸¥à¸¹à¸à¸™à¹‰à¸­à¸‡ Enzukai", VN1 = "Tá»± Ä‘á»™ng diá»‡t tay sai", VN2 = "Tá»± Ä‘á»™ng tiÃªu diá»‡t thuá»™c háº¡ cá»§a Enzukai.", Path = "Enzukai/Auto Kill Enzukai Followers", Indicator = "Auto Kill Followers", Callback = function(state)
                        if state then CoruTask.Handle("B2C4@Followers"); end;
                    end};
                    {type = "Toggle", EN = "ESP Followers", EN2 = "Show follower's box.", TH1 = "ESP à¸œà¸µ3à¸•à¸±à¸§", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™à¸œà¸µà¸¥à¸¹à¸à¸™à¹‰à¸­à¸‡ Enzukai", VN1 = "ESP Tay sai", VN2 = "Hiá»ƒn thá»‹ khung Ä‘Ã¡nh dáº¥u thuá»™c háº¡.", Path = "Enzukai/ESP/Followers", Indicator = "ESP Followers", Callback = function(state) Functions:B2C4ESP("Followers", state); end};
                });
                add("Chapter", "book-open", "Boss", "book-open", "B2C4", {
                    {type = "Toggle", EN = "Auto Kill Final Boss", EN2 = "Auto kill EnzukaiRyu-Jin.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸†à¹ˆà¸²à¸šà¸­à¸ª", TH2 = "à¸­à¸­à¹‚à¸•à¹‰à¸†à¹ˆà¸² EnzukaiRyu-Jin", VN1 = "Tá»± Ä‘á»™ng diá»‡t TrÃ¹m cuá»‘i", VN2 = "Tá»± Ä‘á»™ng tiÃªu diá»‡t EnzukaiRyu-Jin.", Path = "Final/Auto Kill Final Boss", Indicator = "Auto Kill Final Boss", Callback = function(state)
                        if state then CoruTask.Handle("B2C4@EnzukaiJin"); end;
                    end};
                });
            elseif Chapter == "B3C1" then
                add("Special", "smile", "Egao", "smile", "Egao", {
                    {type = "Toggle", EN = "Auto Look", EN2 = "Look at the Egao for you.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸¡à¸­à¸‡", TH2 = "à¸­à¸­à¹‚à¸•à¹‰à¸¡à¸­à¸‡ Egao", VN1 = "Tá»± Ä‘á»™ng nhÃ¬n Egao", VN2 = "Tá»± Ä‘á»™ng hÆ°á»›ng gÃ³c nhÃ¬n vá» Egao.", Path = "AutoLook", Indicator = "Auto Look Egao"};
                });
                add("Chapter", "book-open", "City", "book-open", "B3C1", {
                    {type = "Button", EN = "Kill All Gatas", EN2 = "Teleport & fire a shot.", TH1 = "à¸¢à¸´à¸‡ Gatas", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸¢à¸´à¸‡ Gatas", VN1 = "TiÃªu diá»‡t táº¥t cáº£ Gatas", VN2 = "Dá»‹ch chuyá»ƒn vÃ  báº¯n háº¡ Gatas.", Callback = function() Functions:B3C1Func("City/Kill"); end};
                    {type = "Button", EN = "Interact All Dead Bodies", EN2 = "Teleport to dead bodies and interact.", TH1 = "à¸£à¸²à¸¢à¸‡à¸²à¸™à¸¨à¸ž", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸£à¸²à¸¢à¸‡à¸²à¸™à¸¨à¸ž", VN1 = "Kiá»ƒm tra thi thá»ƒ", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n cÃ¡c thi thá»ƒ vÃ  tÆ°Æ¡ng tÃ¡c.", Callback = function() Functions:B3C1Func("City/Body"); end};
                    {type = "Button", EN = "Teleport To Mika", EN2 = "Teleport to Mika trigger.", TH1 = "à¸§à¸²à¸›à¹„à¸›à¸«à¸² Mika", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸«à¸² Mika", VN1 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n Mika", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n Ä‘iá»ƒm kÃ­ch hoáº¡t Mika.", Callback = function() Functions:B3C1Func("City/Mika"); end};
                    {type = "Button", EN = "Teleport To Hideo/Door", EN2 = "Teleport to Hideo.", TH1 = "à¸§à¸²à¸›à¹„à¸›à¸«à¸² Hideo", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸«à¸² Hideo", VN1 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n Hideo", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n Hideo.", Callback = function() Functions:B3C1Func("City/Hideo"); end};
                    {type = "Button", EN = "Cut The Chains", EN2 = "Teleport & cut the chain.", TH1 = "à¸•à¸±à¸”à¹‚à¸‹à¹ˆ", TH2 = "à¸§à¸²à¸›à¹à¸¥à¸°à¸•à¸±à¸”à¹‚à¸‹à¹ˆ", VN1 = "Cáº¯t dÃ¢y xÃ­ch", VN2 = "Dá»‹ch chuyá»ƒn vÃ  cáº¯t dÃ¢y xÃ­ch.", Callback = function() Functions:B3C1Func("City/Cut"); end};
                    {type = "Space"};
                    {type = "Toggle", EN = "ESP Gatas", EN2 = "Show Gatas' hitbox.", TH1 = "ESP Gatas", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™ Gatas", VN1 = "ESP Gatas", VN2 = "Hiá»ƒn thá»‹ khung Ä‘Ã¡nh dáº¥u Gatas.", Path = "City/ESP/Gatas", Indicator = "ESP Gatas", Callback = function(state) Functions:B3C1ESP("City/Gatas", state); end};
                    {type = "Toggle", EN = "ESP Dead Bodies", EN2 = "Show dead bodies.", TH1 = "ESP à¸¨à¸ž", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™à¸¨à¸ž", VN1 = "ESP Thi thá»ƒ", VN2 = "Hiá»ƒn thá»‹ khung Ä‘Ã¡nh dáº¥u thi thá»ƒ.", Path = "City/ESP/Bodies", Indicator = "ESP Bodies", Callback = function(state) Functions:B3C1ESP("City/Bodies", state); end};
                });
                add("Chapter", "book-open", "School", "book-open", "B3C1", {
                    {type = "Button", EN = "Grab Medical Kit", EN2 = "Grab medical kit.", TH1 = "à¸«à¸¢à¸´à¸šà¸à¸¥à¹ˆà¸­à¸‡à¸›à¸à¸¡à¸žà¸¢à¸²à¸šà¸²à¸¥", TH2 = "à¸«à¸¢à¸´à¸šà¸à¸¥à¹ˆà¸­à¸‡à¸›à¸à¸¡à¸žà¸¢à¸²à¸šà¸²à¸¥", VN1 = "Láº¥y bá»™ sÆ¡ cá»©u", VN2 = "Nháº·t há»™p y táº¿.", Callback = function() Functions:B3C1Func("School/Med"); end};
                    {type = "Button", EN = "Heal Hideo", EN2 = "Heal Hideo.", TH1 = "à¸£à¸±à¸à¸©à¸² Hideo", TH2 = "à¸£à¸±à¸à¸©à¸² Hideo", VN1 = "Chá»¯a trá»‹ Hideo", VN2 = "Há»“i phá»¥c cho Hideo.", Callback = function() Functions:B3C1Func("School/Heal"); end};
                    {type = "Button", EN = "Read Note", EN2 = "Teleport & read note.", TH1 = "à¸­à¹ˆà¸²à¸™à¹‚à¸™à¹Šà¸•", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸­à¹ˆà¸²à¸™à¹‚à¸™à¹Šà¸•", VN1 = "Äá»c ghi chÃº", VN2 = "Dá»‹ch chuyá»ƒn vÃ  Ä‘á»c ghi chÃº.", Callback = function() Functions:B3C1Func("School/Note"); end};
                    {type = "Button", EN = "Freeze Spiders", EN2 = "Stop spiders from moving.", TH1 = "à¸«à¸¢à¸¸à¸”à¹à¸¡à¸‡à¸¡à¸¸à¸¡", TH2 = "à¸—à¸³à¹ƒà¸«à¹‰à¹à¸¡à¸‡à¸¡à¸¸à¸¡à¸‚à¸¢à¸±à¸šà¹„à¸¡à¹ˆà¹„à¸”à¹‰", VN1 = "ÄÃ³ng bÄƒng nhá»‡n", VN2 = "NgÄƒn nhá»‡n di chuyá»ƒn.", Callback = function() Functions:B3C1Func("School/Freeze"); end};
                    {type = "Button", EN = "Kill Spiders", EN2 = "Teleport & kill all spiders.", TH1 = "à¸†à¹ˆà¸²à¹à¸¡à¸‡à¸¡à¸¸à¸¡", TH2 = "à¸§à¸²à¸›à¸†à¹ˆà¸²à¹à¸¡à¸‡à¸¡à¸¸à¸¡à¸—à¸±à¹‰à¸‡à¸«à¸¡à¸”", VN1 = "Diá»‡t táº¥t cáº£ nhá»‡n", VN2 = "Dá»‹ch chuyá»ƒn vÃ  tiÃªu diá»‡t toÃ n bá»™ nhá»‡n.", Callback = function() Functions:B3C1Func("School/Spider"); end};
                    {type = "Button", EN = "Exit", EN2 = "Teleport to exit door.", TH1 = "à¸­à¸­à¸", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¸›à¸£à¸°à¸•à¸¹à¸—à¸²à¸‡à¸­à¸­à¸", VN1 = "ThoÃ¡t", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n cá»­a thoÃ¡t.", Callback = function() Functions:B3C1Func("School/Exit"); end};
                    {type = "Button", EN = "Enter Forest", EN2 = "Teleport to the forest.", TH1 = "à¹€à¸‚à¹‰à¸²à¸›à¹ˆà¸²", TH2 = "à¸§à¸²à¸›à¹€à¸‚à¹‰à¸²à¸›à¹ˆà¸²", VN1 = "VÃ o rá»«ng", VN2 = "Dá»‹ch chuyá»ƒn vÃ o khu rá»«ng.", Callback = function() Functions:B3C1Func("School/Forest"); end};
                    {type = "Toggle", EN = "ESP Akari", EN2 = "Show Akari's hitbox.", TH1 = "ESP Akari", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™ Akari", VN1 = "ESP Akari", VN2 = "Hiá»ƒn thá»‹ khung Ä‘Ã¡nh dáº¥u Akari.", Path = "School/ESP/Akari", Indicator = "ESP Akari", Callback = function(state) Functions:B3C1ESP("Akari", state); end};
                });
                add("Chapter", "book-open", "Forest", "book-open", "B3C1", {
                    {type = "Button", EN = "Teleport To IJO Entrance", EN2 = "Teleport to cave entrance.", TH1 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¸—à¸²à¸‡à¹€à¸‚à¹‰à¸²à¸–à¹‰à¸³", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¸—à¸²à¸‡à¹€à¸‚à¹‰à¸²à¸–à¹‰à¸³", VN1 = "Äáº¿n cá»­a vÃ o IJO", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n cá»­a hang.", Callback = function() Functions:B3C1Func("Forest/Cave"); end};
                    {type = "Button", EN = "Auto Fix Generators", EN2 = "Teleport & fix generators.", TH1 = "à¸‹à¹ˆà¸­à¸¡ Generator", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸‹à¹ˆà¸­à¸¡ Generator", VN1 = "Tá»± Ä‘á»™ng sá»­a mÃ¡y phÃ¡t", VN2 = "Dá»‹ch chuyá»ƒn vÃ  sá»­a mÃ¡y phÃ¡t Ä‘iá»‡n.", Callback = function() Functions:B3C1Func("Forest/Generator"); end};
                    {type = "Space"};
                    {type = "Toggle", EN = "ESP Mizuno", EN2 = "Show Mizuno's hitbox.", TH1 = "ESP Mizuno", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™ Mizuno", VN1 = "ESP Mizuno", VN2 = "Hiá»ƒn thá»‹ khung Ä‘Ã¡nh dáº¥u Mizuno.", Path = "Forest/ESP/Mizuno", Indicator = "ESP Mizuno", Callback = function(state) Functions:B3C1ESP("Mizuno", state); end};
                });
                add("Chapter", "book-open", "IJO", "book-open", "B3C1", {
                    {type = "Button", EN = "Grab Keycard", EN2 = "Teleport & collect keycard.", TH1 = "à¹€à¸à¹‡à¸šà¸„à¸µà¸¢à¹Œà¸à¸²à¸£à¹Œà¸”", TH2 = "à¸§à¸²à¸›à¹„à¸›à¹€à¸à¹‡à¸šà¸„à¸µà¸¢à¹Œà¸à¸²à¸£à¹Œà¸”", VN1 = "Láº¥y tháº» tá»«", VN2 = "Dá»‹ch chuyá»ƒn vÃ  nháº·t tháº» tá»«.", Callback = function() Functions:B3C1Func("IJO/Keycard"); end};
                    {type = "Button", EN = "Enter Codes", EN2 = "Enter the laptop code.", TH1 = "à¹ƒà¸ªà¹ˆà¸£à¸«à¸±à¸ª", TH2 = "à¹ƒà¸ªà¹ˆà¸£à¸«à¸±à¸ªà¸­à¸±à¸•à¹‚à¸™à¸¡à¸±à¸•à¸´", VN1 = "Nháº­p máº­t kháº©u", VN2 = "Tá»± Ä‘á»™ng nháº­p mÃ£ mÃ¡y tÃ­nh.", Callback = function() Functions:B3C1Func("IJO/PASS"); end};
                    {type = "Button", EN = "Place C4 (1)", EN2 = "Teleport & place C4.", TH1 = "à¸§à¸²à¸‡à¸£à¸°à¹€à¸šà¸´à¸” C4", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸§à¸²à¸‡à¸£à¸°à¹€à¸šà¸´à¸” C4", VN1 = "Äáº·t C4 (1)", VN2 = "Dá»‹ch chuyá»ƒn vÃ  Ä‘áº·t bom C4.", Callback = function() Functions:B3C1Func("IJO/C4"); end};
                    {type = "Button", EN = "Place C4 (2)", EN2 = "Teleport & place C4 at Netamo.", TH1 = "à¸§à¸²à¸‡à¸£à¸°à¹€à¸šà¸´à¸” C4 à¸—à¸µà¹ˆà¸œà¸µ", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸§à¸²à¸‡à¸£à¸°à¹€à¸šà¸´à¸” C4 à¸—à¸µà¹ˆà¸œà¸µ", VN1 = "Äáº·t C4 (2)", VN2 = "Dá»‹ch chuyá»ƒn vÃ  Ä‘áº·t bom C4 táº¡i Netamo.", Callback = function() Functions:B3C1Func("IJO/C4_2"); end};
                    {type = "Space"};
                    {type = "Button", EN = "Trigger Leave Event", EN2 = "Attempt to exit IJO.", TH1 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¸—à¸²à¸‡à¸­à¸­à¸ IJO", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¸—à¸²à¸‡à¸­à¸­à¸ IJO", VN1 = "KÃ­ch hoáº¡t rá»i IJO", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n lá»‘i ra IJO.", Callback = function() Functions:B3C1Func("IJO/Exit"); end};
                    {type = "Button", EN = "Activate Terminals", EN2 = "Teleport & activate terminals.", TH1 = "à¹€à¸›à¸´à¸” terminals", TH2 = "à¸§à¸²à¸›à¹„à¸›à¹€à¸›à¸´à¸” terminals", VN1 = "KÃ­ch hoáº¡t mÃ¡y tráº¡m", VN2 = "Dá»‹ch chuyá»ƒn vÃ  kÃ­ch hoáº¡t cÃ¡c mÃ¡y tráº¡m.", Callback = function() Functions:B3C1Func("IJO/Terminal"); end};
                    {type = "Button", EN = "Turn Valves", EN2 = "Teleport & turn valves.", TH1 = "à¹€à¸›à¸´à¸”à¸§à¸²à¸¥à¹Œà¸§", TH2 = "à¸§à¸²à¸›à¹„à¸›à¹€à¸›à¸´à¸”à¸§à¸²à¸¥à¹Œà¸§", VN1 = "Xoay van", VN2 = "Dá»‹ch chuyá»ƒn vÃ  xoay cÃ¡c van.", Callback = function() Functions:B3C1Func("IJO/Valve"); end};
                    {type = "Button", EN = "Hit Skill Check", EN2 = "Hit Lock Threat skill check.", TH1 = "à¸à¸”à¸ªà¸à¸´à¸¥", TH2 = "à¸à¸”à¸ªà¸à¸´à¸¥à¹€à¸Šà¹‡à¸„", VN1 = "Nháº¥n Skill Check", VN2 = "HoÃ n thÃ nh kiá»ƒm tra ká»¹ nÄƒng Lock Threat.", Callback = function() Functions:B3C1Func("IJO/Threat"); end};
                    {type = "Space"};
                    {type = "Toggle", EN = "ESP HogoGuntai", EN2 = "Show HogoGuntai's hitbox.", TH1 = "ESP HogoGuntai", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™ HogoGuntai", VN1 = "ESP HogoGuntai", VN2 = "Hiá»ƒn thá»‹ khung Ä‘Ã¡nh dáº¥u HogoGuntai.", Path = "IJO/ESP/HogoGuntai", Indicator = "ESP HogoGuntai", Callback = function(state) Functions:B3C1ESP("HogoGuntai", state); end};
                });
                add("Chapter", "book-open", "Water", "book-open", "B3C1", {
                    {type = "Button", EN = "Complete Stair", EN2 = "Teleport to the end of stair.", TH1 = "à¸ˆà¸šà¸”à¹ˆà¸²à¸™à¸šà¸±à¸™à¹„à¸”", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸‚à¹‰à¸²à¸‡à¸¥à¹ˆà¸²à¸‡à¸šà¸±à¸™à¹„à¸”", VN1 = "HoÃ n thÃ nh cáº§u thang", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n cuá»‘i cáº§u thang.", Callback = function() Functions:B3C1Func("Water/Stair"); end};
                    {type = "Space"};
                    {type = "Button", EN = "Main Switch", EN2 = "Teleport & interact with main switch.", TH1 = "à¹€à¸›à¸´à¸”à¸ªà¸§à¸´à¸•à¸Šà¹Œà¸«à¸¥à¸±à¸", TH2 = "à¸§à¸²à¸›à¹„à¸›à¹€à¸›à¸´à¸”à¸ªà¸§à¸´à¸•à¸Šà¹Œà¸«à¸¥à¸±à¸", VN1 = "CÃ´ng táº¯c chÃ­nh", VN2 = "Dá»‹ch chuyá»ƒn vÃ  báº­t cÃ´ng táº¯c chÃ­nh.", Callback = function() Functions:B3C1Func("Water/Main"); end};
                    {type = "Button", EN = "Auto Wire", EN2 = "Interact with all wire boxes.", TH1 = "à¹€à¸ªà¸µà¸¢à¸šà¸ªà¸²à¸¢à¹„à¸Ÿà¸­à¸±à¸•à¹‚à¸™à¸¡à¸±à¸•à¸´", TH2 = "à¹€à¸ªà¸µà¸¢à¸šà¸ªà¸²à¸¢à¹„à¸Ÿà¸­à¸±à¸•à¹‚à¸™à¸¡à¸±à¸•à¸´", VN1 = "Tá»± Ä‘á»™ng ná»‘i dÃ¢y", VN2 = "Tá»± Ä‘á»™ng hoÃ n thÃ nh táº¥t cáº£ há»™p dÃ¢y Ä‘iá»‡n.", Callback = function() Functions:B3C1Func("Water/Wire"); end};
                    {type = "Space"};
                    {type = "Toggle", EN = "ESP Baigai", EN2 = "Show Baigai's hitbox.", TH1 = "ESP Baigai", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™ Baigai", VN1 = "ESP Baigai", VN2 = "Hiá»ƒn thá»‹ khung Ä‘Ã¡nh dáº¥u Baigai.", Path = "Water/ESP/Baigai", Indicator = "ESP Baigai", Callback = function(state) Functions:B3C1ESP("Baigai", state); end};
                });
            elseif Chapter == "WitchTrial" then
                add("Special", "ghost", "Witch Trial", "ghost", "WitchTrial", {
                    {type = "Button", EN = "Auto Complete", EN2 = "Teleport to the end of the map.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸ˆà¸šà¹€à¸à¸¡", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¸ˆà¸¸à¸”à¸ˆà¸šà¹à¸¡à¸ž", VN1 = "Tá»± Ä‘á»™ng hoÃ n thÃ nh", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n cuá»‘i báº£n Ä‘á»“.", Callback = function() Functions.WitchTrialFunc("Complete"); end};
                    {type = "Toggle", EN = "ESP Monsters", EN2 = "Show monster's hitbox.", TH1 = "ESP à¸œà¸µ", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™à¸¡à¸­à¸™à¸ªà¹€à¸•à¸­à¸£à¹Œ", VN1 = "ESP QuÃ¡i váº­t", VN2 = "Hiá»ƒn thá»‹ khung Ä‘Ã¡nh dáº¥u quÃ¡i váº­t.", Path = "ESP/Monsters", Indicator = "ESP Monsters", Callback = function(state) Functions.WitchTrialESP("Monsters", state); end};
                    {type = "Space"};
                    {type = "Button", EN = "Teleport To Fireplace 1", EN2 = "Burn butterfly A.", TH1 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¹€à¸•à¸²à¹€à¸œà¸² 1", TH2 = "à¹€à¸œà¸²à¸œà¸µà¹€à¸ªà¸·à¹‰à¸­à¸­à¸±à¸™à¹à¸£à¸", VN1 = "Äáº¿n lÃ² sÆ°á»Ÿi 1", VN2 = "Äá»‘t bÆ°á»›m A.", Callback = function() Functions.WitchTrialFunc("Fire1"); end};
                    {type = "Button", EN = "Teleport To Fireplace 2", EN2 = "Burn butterfly B.", TH1 = "à¸§à¸²à¸›à¹„à¸›à¸—à¸µà¹ˆà¹€à¸•à¸²à¹€à¸œà¸² 2", TH2 = "à¹€à¸œà¸²à¸œà¸µà¹€à¸ªà¸·à¹‰à¸­à¸­à¸±à¸™à¸—à¸µà¹ˆà¸ªà¸­à¸‡", VN1 = "Äáº¿n lÃ² sÆ°á»Ÿi 2", VN2 = "Äá»‘t bÆ°á»›m B.", Callback = function() Functions.WitchTrialFunc("Fire2"); end};
                    {type = "Space"};
                    {type = "Button", EN = "Get Butterfly", EN2 = "Teleport to witches and grab butterflies.", TH1 = "à¹€à¸à¹‡à¸šà¸œà¸µà¹€à¸ªà¸·à¹‰à¸­", TH2 = "à¸§à¸²à¸›à¹„à¸›à¹€à¸à¹‡à¸šà¸œà¸µà¹€à¸ªà¸·à¹‰à¸­à¸ˆà¸²à¸à¹à¸¡à¹ˆà¸¡à¸”", VN1 = "Láº¥y bÆ°á»›m", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n phÃ¹ thá»§y vÃ  láº¥y bÆ°á»›m.", Callback = function() Functions.WitchTrialFunc("Butterfly"); end};
                });
            elseif Chapter == "HalloweenTrial" then
                if PlaceId == 7633631103 or PlaceId == 7633631351 then
                    add("Special", "ghost", "Halloween Trial", "ghost", "HalloweenTrial", {
                        {type = "Button", EN = "Collect All Candies", EN2 = "Teleport & collect all candies.", TH1 = "à¹€à¸à¹‡à¸šà¸¥à¸¹à¸à¸­à¸¡à¸—à¸±à¹‰à¸‡à¸«à¸¡à¸”", TH2 = "à¸§à¸²à¸›à¹€à¸à¹‡à¸šà¸¥à¸¹à¸à¸­à¸¡à¸—à¸±à¹‰à¸‡à¸«à¸¡à¸”", VN1 = "Nháº·t táº¥t cáº£ káº¹o", VN2 = "Dá»‹ch chuyá»ƒn vÃ  nháº·t táº¥t cáº£ káº¹o.", Callback = function() Functions:HalloweenTrialFunc("Candy"); end};
                        {type = "Button", EN = "Auto Complete", EN2 = "Teleport & collect all cursed and burn.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸œà¹ˆà¸²à¸™à¸”à¹ˆà¸²à¸™", TH2 = "à¸§à¸²à¸›à¹€à¸à¹‡à¸šà¸‚à¸­à¸‡à¹à¸¥à¹‰à¸§à¹€à¸œà¸²", VN1 = "Tá»± Ä‘á»™ng hoÃ n thÃ nh", VN2 = "Dá»‹ch chuyá»ƒn nháº·t Ä‘á»“ bá»‹ nguyá»n vÃ  Ä‘á»‘t.", Callback = function() Functions.HalloweenTrialFunc(); end};
                        {type = "Space"};
                        {type = "Toggle", EN = "ESP Monsters", EN2 = "Show monster's hitbox & name.", TH1 = "ESP à¸œà¸µ", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™à¸œà¸µ", VN1 = "ESP QuÃ¡i váº­t", VN2 = "Hiá»ƒn thá»‹ khung vÃ  tÃªn quÃ¡i váº­t.", Path = "ESP/Monsters", Indicator = "ESP Monsters", Callback = function(state) Functions.HalloweenTrialESP("Monster", state); end};
                        {type = "Toggle", EN = "ESP Candies", EN2 = "Show candy's hitbox & name.", TH1 = "ESP à¸¥à¸¹à¸à¸­à¸¡", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™à¸¥à¸¹à¸à¸­à¸¡", VN1 = "ESP Káº¹o", VN2 = "Hiá»ƒn thá»‹ khung vÃ  tÃªn káº¹o.", Path = "ESP/Candy", Indicator = "ESP Candies", Callback = function(state) Functions.HalloweenTrialESP("Candy", state); end};
                    });
                elseif PlaceId == 7633631511 then
                    add("Special", "ghost", "Halloween Trial", "ghost", "HalloweenTrial", {
                        {type = "Button", EN = "Collect All Candies", EN2 = "Teleport & collect all candies.", TH1 = "à¹€à¸à¹‡à¸šà¸¥à¸¹à¸à¸­à¸¡à¸—à¸±à¹‰à¸‡à¸«à¸¡à¸”", TH2 = "à¸§à¸²à¸›à¹€à¸à¹‡à¸šà¸¥à¸¹à¸à¸­à¸¡à¸—à¸±à¹‰à¸‡à¸«à¸¡à¸”", VN1 = "Nháº·t táº¥t cáº£ káº¹o", VN2 = "Dá»‹ch chuyá»ƒn vÃ  nháº·t táº¥t cáº£ káº¹o.", Callback = function() Functions:HalloweenTrialFunc("Candy"); end};
                        {type = "Button", EN = "Auto Potion", EN2 = "Teleport & make a potion.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸›à¸£à¸¸à¸‡à¸¢à¸²", TH2 = "à¸§à¸²à¸›à¸›à¸£à¸¸à¸‡à¸¢à¸²", VN1 = "Tá»± Ä‘á»™ng pha thuá»‘c", VN2 = "Dá»‹ch chuyá»ƒn vÃ  pha cháº¿ thuá»‘c.", Callback = function() Functions:HalloweenTrialFunc("Potion"); end};
                        {type = "Space"};
                        {type = "Toggle", EN = "ESP Monsters", EN2 = "Show monster's hitbox & name.", TH1 = "ESP à¸œà¸µ", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™à¸œà¸µ", VN1 = "ESP QuÃ¡i váº­t", VN2 = "Hiá»ƒn thá»‹ khung vÃ  tÃªn quÃ¡i váº­t.", Path = "ESP/Monsters", Indicator = "ESP Monsters", Callback = function(state) Functions.HalloweenTrialESP("AI", state); end};
                        {type = "Toggle", EN = "ESP Candies", EN2 = "Show candy's hitbox & name.", TH1 = "ESP à¸¥à¸¹à¸à¸­à¸¡", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™à¸¥à¸¹à¸à¸­à¸¡", VN1 = "ESP Káº¹o", VN2 = "Hiá»ƒn thá»‹ khung vÃ  tÃªn káº¹o.", Path = "ESP/Candy", Indicator = "ESP Candies", Callback = function(state) Functions.HalloweenTrialESP("Candy", state); end};
                    });
                end;
            elseif Chapter == "ChristmasTrial" then
                add("Special", "snowflake", "Christmas Trial", "snowflake", "ChristmasTrial", {
                    {type = "Toggle", EN = "ESP Krampus", EN2 = "Show Krampus's hitbox.", TH1 = "ESP Krampus", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™ Krampus", VN1 = "ESP Krampus", VN2 = "Hiá»ƒn thá»‹ khung Ä‘Ã¡nh dáº¥u Krampus.", Path = "ESP/Krampus", Indicator = "ESP Krampus", Callback = function(state) Functions.CTESP(state, "Krampus"); end};
                    {type = "Toggle", EN = "ESP Toys", EN2 = "Show all Toys.", TH1 = "ESP à¸‚à¸­à¸‡à¹€à¸¥à¹ˆà¸™", TH2 = "à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™à¸‚à¸­à¸‡à¹€à¸¥à¹ˆà¸™", VN1 = "ESP Äá»“ chÆ¡i", VN2 = "Hiá»ƒn thá»‹ táº¥t cáº£ Ä‘á»“ chÆ¡i.", Path = "ESP/Toys", Indicator = "ESP Toys", Callback = function(state) Functions.CTESP(state, "Toys"); end};
                    {type = "Space"};
                    {type = "Button", EN = "Auto Repair", EN2 = "Teleport & repair Santa's sleigh.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸‹à¹ˆà¸­à¸¡", TH2 = "à¸§à¸²à¸›à¹à¸¥à¸°à¸‹à¹ˆà¸­à¸¡à¹€à¸¥à¸·à¹ˆà¸­à¸™à¹à¸‹à¸™à¸•à¹‰à¸²", VN1 = "Tá»± Ä‘á»™ng sá»­a xe trÆ°á»£t", VN2 = "Dá»‹ch chuyá»ƒn vÃ  sá»­a xe trÆ°á»£t tuyáº¿t cá»§a Santa.", Callback = function() Functions:CTFunc("Repair"); end};
                    {type = "Button", EN = "Collect Toys", EN2 = "Teleport & collect all toys.", TH1 = "à¹€à¸à¹‡à¸šà¸‚à¸­à¸‡à¹€à¸¥à¹ˆà¸™", TH2 = "à¸§à¸²à¸›à¹à¸¥à¸°à¹€à¸à¹‡à¸šà¸‚à¸­à¸‡à¹€à¸¥à¹ˆà¸™à¸—à¸±à¹‰à¸‡à¸«à¸¡à¸”", VN1 = "Nháº·t Ä‘á»“ chÆ¡i", VN2 = "Dá»‹ch chuyá»ƒn vÃ  nháº·t táº¥t cáº£ Ä‘á»“ chÆ¡i.", Callback = function() Functions:CTFunc("Collect"); end};
                    {type = "Space"};
                    {type = "Button", EN = "Talk", EN2 = "Teleport & talk with Elf.", TH1 = "à¸„à¸¸à¸¢", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸„à¸¸à¸¢à¸à¸±à¸š Elf", VN1 = "NÃ³i chuyá»‡n", VN2 = "Dá»‹ch chuyá»ƒn vÃ  nÃ³i chuyá»‡n vá»›i Elf.", Callback = function() Functions:CTFunc("Talk"); end};
                    {type = "Button", EN = "Get Key", EN2 = "Teleport & grab the key.", TH1 = "à¹€à¸à¹‡à¸šà¸à¸¸à¸à¹à¸ˆ", TH2 = "à¸§à¸²à¸›à¹„à¸›à¹€à¸à¹‡à¸šà¸à¸¸à¸à¹à¸ˆ", VN1 = "Láº¥y chÃ¬a khÃ³a", VN2 = "Dá»‹ch chuyá»ƒn vÃ  láº¥y chÃ¬a khÃ³a.", Callback = function() Functions:CTFunc("Key"); end};
                });
            end;

            return result;
        end;

        CoruTask.New("ATF@Global", function()
            while true do
                local root = getRoot();
                if CoruTask.CoreDestroyed or not (Config.AFKPlays and Config.AFKPlays.FullAutoPlay) then
                    CoruTask.Close("ATF@Global");
                    continue;
                end;
                if not root then
                    twait(1);
                    continue;
                end;
                if Chapter == "Lobby" then
                    if Config.AFKPlays.AutoJoinChapter then
                        Functions.JoinChapter(Config.AFKPlays.SelectChapter, true);
                    end;
                elseif Chapter == "B2C3" and (QUEUE_INFO.ATFPlay or QUEUE_INFO.J3 or Config.AFKPlays.FullAutoPlay) then
                    Functions:RunATFB2C3();
                elseif QUEUE_INFO.ATFPlay then
                    if Chapter == "B1C1" or Chapter == "B1C2" or Chapter == "B1C3" then
                        local Session = Functions:GetGameProcess();
                        if Session then
                            QueueInfo({[Chapter] = true, ATFPlay = true});
                            Functions.AutoCompleteBook1();
                            twait(3);
                            continue;
                        end;
                    elseif Chapter == "B1C4" then
                        local Session = Functions:GetGameProcess();
                        local SAMA_TOGGLE = Windy and Windy.ScriptCache and Windy.ScriptCache.SAMA_TOGGLE;
                        local SAIGOMO_TOGGLE = Windy and Windy.ScriptCache and Windy.ScriptCache.SAIGOMO_TOGGLE;
                        if Session == "InstantWin" then
                            Functions.AutoCompleteBook1();
                            twait(3);
                            QueueInfo({[Chapter] = true, ATFPlay = true});
                            continue;
                        elseif Session == "Sama" and not Config.B1C4.Map4.AutoKillSama and SAMA_TOGGLE then
                            SAMA_TOGGLE:Set(true);
                        elseif Session == "Saigomo" and not Config.B1C4.Map4.AutoKillSaigomo and SAIGOMO_TOGGLE then
                            SAIGOMO_TOGGLE:Set(true);
                        end;
                    end;
                end;
                twait(0.1);
            end;
        end);

        CoruTask.New("B1C4@Sama", function()
            if PlaceId ~= 7251867574 and PlaceId ~= 7265397848 then return; end;
            local SAFESAMA = CF(2823, 155, 2490);
            while true do
                local CHs = GetChildren(Workspace.GameHearts);
                for i = 1, #CHs do
                    if not (Config.B1C4 and Config.B1C4.Map4 and Config.B1C4.Map4.AutoKillSama) or CoruTask.CoreDestroyed then
                        CoruTask.Close("B1C4@Sama");
                        break;
                    end;
                    local v = CHs[i];
                    local Root = v.Parent and FindFirstChild(v, "Root");
                    if Root then
                        local CFH = Root.CFrame;
                        while not FindFirstChild(v, "Destroyed") and Config.B1C4.Map4.AutoKillSama and not CoruTask.CoreDestroyed do
                            local cam = Workspace.CurrentCamera;
                            while cam and cam.FieldOfView > 71 do
                                Tp(getRoot(), SAFESAMA);
                                twait(0.03);
                                cam = Workspace.CurrentCamera;
                            end;
                            while getChar() and Functions:ToolNow("Katana") and cam and cam.FieldOfView < 72 and not FindFirstChild(v, "Destroyed") do
                                Tp(getRoot(), CFH);
                                Functions:ToolActive("Katana");
                                twait(0.1);
                                cam = Workspace.CurrentCamera;
                            end;
                            twait(0.1);
                        end;
                    end;
                end;
                twait(0.1);
            end;
        end);

        CoruTask.New("B1C4@Saigomo", function()
            if PlaceId ~= 7251867574 and PlaceId ~= 7265397848 then return; end;
            local SaiConnection = nil;
            local SAFESAIGOMO = CF(2718.18, 266.32, 2537.03);
            local BossBattle = WaitForChild(Workspace, "BossBattle", HUGE99);
            local Saigomo = WaitForChild(BossBattle, "Saigomo", HUGE99);
            local HumRSai = WaitForChild(Saigomo, "HumanoidRootPart", HUGE99);
            local Sound = WaitForChild(HumRSai, "roar", HUGE99);
            if Sound and Sound.Parent then
                local CHs = {
                    WaitForChild(Saigomo, "SpiderHitbox", HUGE99),
                    WaitForChild(Saigomo, "hitbox1", HUGE99),
                    WaitForChild(Saigomo, "hitbox2", HUGE99),
                };
                for i = 1, #CHs do
                    local Touch = CHs[i].Parent and WaitForChild(CHs[i], "TouchInterest", HUGE99);
                    if Touch then Touch:Destroy(); end;
                end;
                Saigomo.SpiderHitbox.Size = V3(50, 50, 50);
            end;
            while true do
                if not (Config.B1C4 and Config.B1C4.Map4 and Config.B1C4.Map4.AutoKillSaigomo) or CoruTask.CoreDestroyed then
                    if SaiConnection then SaiConnection:Disconnect(); SaiConnection = nil; end;
                    CoruTask.Close("B1C4@Saigomo");
                    continue;
                end;
                if not SaiConnection then
                    SaiConnection = RunService.Heartbeat:Connect(function()
                        local root = getRoot();
                        if not root or not Sound.Parent or not HumRSai.Parent then return; end;
                        if Sound.IsPlaying then
                            Tp(root, SAFESAIGOMO);
                        elseif Functions:ToolNow("Katana") then
                            Tp(root, HumRSai.CFrame + HumRSai.CFrame.RightVector * -20);
                            Functions:ToolActive("Katana");
                        end;
                    end);
                end;
                twait(0.1);
            end;
        end);

        CoruTask.New("B2C2@Cook", function()
            if Chapter ~= "B2C2" then return; end;
            local matches, barrierCooked = {}, false;
            local GetFromCook, PlaceCoun, ToStove, TurnInFood = Functions.GetFromCook, Functions.PlaceCoun, Functions.ToStove, Functions.TurnInFood;
            while true do
                if not (Config.B2C2 and Config.B2C2.Cook and Config.B2C2.Cook.AutoCook) or CoruTask.CoreDestroyed then
                    CoruTask.Close("B2C2@Cook");
                    continue;
                end;
                if not PSG.CookingUI.Timer.Visible then twait(0.1); continue; end;
                if not barrierCooked then
                    local Folder = Functions:B2C1Get("Workspace.Section3.Build2");
                    if not Folder then twait(0.1); continue; end;
                    local CHs = GetChildren(Folder);
                    for i = 1, #CHs do
                        if CHs[i].Name == "Barrier" and dist(CHs[i].Position) <= 100 then CHs[i]:Destroy(); end;
                    end;
                    barrierCooked = true;
                end;
                local Orders = Functions:B2C1Get("Workspace.Section3.Cooking.Orders");
                if not Orders then twait(0.1); continue; end;
                local Givers = Functions:B2C1Get("Workspace.Section3.Cooking.Givers");
                local Stoves = Functions:B2C1Get("Workspace.Section3.Cooking.Stoves.stove.Detector.ProximityPrompt");
                local Counter = Functions:B2C1Get("Workspace.Section3.Cooking.WoodenCounters.WoodenCounter");
                local ChefPrompt = Functions:B2C1Get("Workspace.Section3.Cooking.TurnInFood.Detector.ProximityPrompt");
                local CHs = GetChildren(Orders);
                for i = 1, #CHs do
                    if CHs[i].Parent then tinsert(matches, CHs[i].Name); end;
                end;
                if #matches > 0 then
                    local selectedObj = matches[mrandom(1, #matches)];
                    tclear(matches);
                    if selectedObj == "Ham Stew" then
                        GetFromCook(Givers, "Pot"); PlaceCoun(Counter);
                        GetFromCook(Givers, "Ham"); PlaceCoun(Counter);
                        GetFromCook(Givers, "Sausage"); PlaceCoun(Counter); PlaceCoun(Counter);
                        ToStove(Stoves); twait(10);
                        if not Config.B2C2.Cook.AutoCook or CoruTask.CoreDestroyed then continue; end;
                        GetFromCook(Givers, "Bowl"); PlaceCoun(Counter);
                        ToStove(Stoves); PlaceCoun(Counter); PlaceCoun(Counter);
                        TurnInFood(ChefPrompt);
                    elseif selectedObj == "Chicken Soup" then
                        GetFromCook(Givers, "Pot"); PlaceCoun(Counter);
                        GetFromCook(Givers, "Chicken"); PlaceCoun(Counter);
                        GetFromCook(Givers, "Wrapped Meat"); PlaceCoun(Counter);
                        GetFromCook(Givers, "Cheese"); PlaceCoun(Counter); PlaceCoun(Counter);
                        ToStove(Stoves); twait(10);
                        if not Config.B2C2.Cook.AutoCook or CoruTask.CoreDestroyed then continue; end;
                        GetFromCook(Givers, "Bowl"); PlaceCoun(Counter);
                        ToStove(Stoves); PlaceCoun(Counter); PlaceCoun(Counter);
                        TurnInFood(ChefPrompt);
                    elseif selectedObj == "Spaghetti N Eyeballs" then
                        GetFromCook(Givers, "Bowl"); PlaceCoun(Counter);
                        GetFromCook(Givers, "Eyeball"); PlaceCoun(Counter);
                        GetFromCook(Givers, "Spaghetti"); PlaceCoun(Counter); PlaceCoun(Counter);
                        TurnInFood(ChefPrompt);
                    end;
                end;
                twait(0.1);
            end;
        end);

        CoruTask.New("B2C2@Mother", function()
            if Chapter ~= "B2C2" then return; end;
            while true do
                if not (Config.B2C2 and Config.B2C2.Kid and Config.B2C2.Kid["Anti Mother"]) or CoruTask.CoreDestroyed then
                    CoruTask.Close("B2C2@Mother");
                    continue;
                end;
                local Object = Functions:B2C1Get("Workspace.Section4.Monsters.Mother.HumanoidRootPart");
                if Object then
                    if Object.Parent and Object.Parent.Parent then
                        if dist(Object.Position) <= 150 then Tp(getRoot(), CF(-4334.81299, 690.94397, -2363.2771)); end;
                    else
                        return;
                    end;
                end;
                twait(0.1);
            end;
        end);

        CoruTask.New("B2C2@Cannon&Lazer", function()
            if Chapter ~= "B2C2" then return; end;
            local SAFEPOS = CF(1982.58, 100, -4780.12);
            while true do
                local nag = Config.B2C2 and Config.B2C2.Nagisa;
                if not (nag and (nag["Auto Get Cannon Balls"] or nag["Anti Nagisa Beam"])) or CoruTask.CoreDestroyed then
                    CoruTask.Close("B2C2@Cannon&Lazer");
                    continue;
                end;
                local BallGiver = Functions:B2C1Get("Workspace.Section5.BATTLESHIP.BallGivers.BallGiver.Interact.ProximityPrompt");
                local Laser = Functions:B2C1Get("Workspace.Section5.BOSS.NureMain.POISON");
                if BallGiver and Laser then
                    if nag["Auto Get Cannon Balls"] and PSG.BossFight.Ammo.Text == "0" and Laser.Transparency ~= 0.5 then
                        Tp(getRoot(), BallGiver.Parent.CFrame, 0.3);
                        for _ = 1, 5 do fireproximityprompt(BallGiver, 1); end;
                    end;
                    if nag["Anti Nagisa Beam"] and Laser.Transparency ~= 1 then
                        Tp(getRoot(), SAFEPOS);
                    end;
                end;
                twait(0.1);
            end;
        end);

        CoruTask.New("B2C2@Serpent", function()
            if Chapter ~= "B2C2" then return; end;
            local ShouldPause, Connection, SAFEPOS = false, nil, CF(1972, 100, -4772);
            while true do
                local nag = Config.B2C2 and Config.B2C2.Nagisa;
                if not (nag and nag["Auto Kill Nagisa Serpent"]) or CoruTask.CoreDestroyed then
                    if Connection then
                        ShouldPause = false;
                        Connection:Disconnect();
                        Connection = nil;
                    end;
                    CoruTask.Close("B2C2@Serpent");
                    continue;
                end;
                if Connection then twait(0.1); continue; end;
                local Object = Functions:B2C1Get("Workspace.Section5.Stage2BOSS.NureStage2.TailHitbox1");
                if not Object then twait(0.1); continue; end;
                Connection = RunService.RenderStepped:Connect(function()
                    local root = getRoot();
                    if not root or ShouldPause or not Object then return; end;
                    if not Functions:ToolNow("Cutlass") then
                        local Cutlass = Functions:B2C1Get("Workspace.Section5.BATTLESHIP.CutlassGiverModel.cutlass.ProximityPrompt");
                        if Cutlass and Cutlass.Enabled then
                            ShouldPause = true;
                            Tp(root, Cutlass.Parent.CFrame, 0.3);
                            fireproximityprompt(Cutlass);
                        end;
                        if not Functions.Cutlass then Functions.Cutlass = WaitForChild(getBP(), "Cutlass", 3); end;
                        ShouldPause = false;
                    elseif not FindFirstChild(Object, "TouchInterest") then
                        Tp(root, Object.CFrame);
                        Functions:ToolActive("Cutlass");
                    else
                        Tp(root, SAFEPOS);
                    end;
                end);
                twait(0.1);
            end;
        end);

        CoruTask.New("B2C3@Yurei", function()
            if Chapter ~= "B2C3" then return; end;
            local BZONE = V3(3009, 17, -416);
            repeat twait(0.1); until Functions.GameMode ~= nil;
            local Yurei = WaitForChild(Workspace.Section5.Boss.MonsterFolder, (Functions.GameMode == "Normal") and "Yurei" or "YureiNM", HUGE99);
            while true do
                if not (Config.B2C3 and Config.B2C3.Boss and Config.B2C3.Boss.AutoKillYurei) or CoruTask.CoreDestroyed then
                    Functions:FreeCam(false);
                    if dist(BZONE) < 600 then Tp(getRoot(), CF(BZONE), 0.3); end;
                    ForceFloat = "None";
                    CoruTask.Close("B2C3@Yurei");
                    continue;
                end;
                if PSG.BossFight.Enabled then
                    if dist(BZONE) < 600 then
                        local char = getChar();
                        local Katana = FindFirstChild(getBP(), "Katana") or (char and FindFirstChild(char, "Katana"));
                        if not Katana then
                            Functions:B2C3Func("Boss/Katanas");
                            continue;
                        else
                            Functions.Katana = Katana;
                            if Functions:ToolNow("Katana") then
                                Functions:FreeCam(true);
                                ForceFloat = true;
                                Tp(getRoot(), Yurei.Body.CFrame * CF(0, -40, 0), 0.3);
                                local cam = Workspace.CurrentCamera;
                                if cam and char and FindFirstChild(char, "Head") then
                                    cam.CFrame = CF(char.Head.Position, Yurei.Body.Position);
                                end;
                                Functions:ToolActive("Katana");
                            end;
                            Functions:FreeCam(false);
                        end;
                    end;
                else
                    Tp(getRoot(), CF(BZONE), 0.3);
                    ForceFloat = "None";
                end;
                twait(0.1);
            end;
        end);

        CoruTask.New("UNIFIED-Yen", function()
            local SpawnFolder = nil;
            if Chapter == "B2C2" or Chapter == "B2C3" or Chapter == "B2C4" then
                SpawnFolder = WaitForChild(WaitForChild(Workspace, "MimicCurrencySpawns", HUGE99), "Yen", HUGE99);
            elseif Chapter == "B3C1" then
                SpawnFolder = WaitForChild(Workspace, "Yen", HUGE99);
            else
                return;
            end;
            while true do
                local yen = Config.Yen;
                if not (yen and (yen.ESP or yen.Aura or yen.Auto)) or CoruTask.CoreDestroyed then
                    ESP.Visible("Yen", false);
                    CoruTask.Close("UNIFIED-Yen");
                    continue;
                end;
                local root = getRoot();
                local SAVEDPOS, WAS = root and root.CFrame, yen.Auto;
                local CHs = GetChildren(SpawnFolder);
                for i = 1, #CHs do
                    local v = CHs[i];
                    local Prox = v.Parent and FindFirstChildOfClass(v, "ProximityPrompt");
                    if Prox then
                        if yen.Auto and Prox.Enabled then
                            Tp(root, v.CFrame, 0.3);
                            fireproximityprompt(Prox);
                        elseif yen.Aura and dist(v.Position) <= 20 then
                            fireproximityprompt(Prox);
                        end;
                        if yen.ESP then ESP.ESP("Yen", v, {Color = BLUE, Text = "Yen"}); end;
                    end;
                end;
                if WAS and SAVEDPOS then Tp(root, SAVEDPOS); end;
                if yen.ESP then ESP.Visible("Yen", true, true); end;
                twait(0.1);
            end;
        end);

        CoruTask.New("B2C4@EnzukaiRyu", function()
            if Chapter ~= "B2C4" then return; end;
            local EnzukaiRyu = WaitForChild(WaitForChild(Workspace.Section4, "BossMonster", HUGE99), "EnzukaiRyu", HUGE99);
            local SAFEPOS = CF(46, 140, -2854);
            while true do
                if not (Config.B2C4 and Config.B2C4.Enzukai and Config.B2C4.Enzukai["Auto Kill Enzukai-Ryu"]) or CoruTask.CoreDestroyed then
                    ForceFloat = "None";
                    CoruTask.Close("B2C4@EnzukaiRyu");
                    continue;
                end;
                if not EnzukaiRyu or not EnzukaiRyu.Parent or PSG.S4.Health.Front.Size == DIM0010 then twait(0.1); continue; end;
                if GetAttribute(EnzukaiRyu, "State") == 0 or GetAttribute(EnzukaiRyu, "Mover_StartPivot") == nil then
                    Tp(getRoot(), SAFEPOS);
                else
                    ForceFloat = true;
                    if PSG.S4.Frame.Visible then
                        local EnzukaiRyuPos = EnzukaiRyu.Hitbox.Position;
                        local ENZLookVector = EnzukaiRyu.Hitbox.CFrame.LookVector;
                        Tp(getRoot(), CF(V3(EnzukaiRyuPos.X, EnzukaiRyuPos.Y + 10, EnzukaiRyuPos.Z) - ENZLookVector * 100));
                        tspawn(function() Functions:MagicArrowHit(Functions:ToolNow("Bow"), EnzukaiRyuPos, 0.7); end);
                    else
                        local CHs = GetChildren(Workspace.Section4.WeakPoints.Points);
                        for i = 1, #CHs do
                            local v = CHs[i];
                            local Root = v.Parent and FindFirstChild(v, "RootPart");
                            local Icon = Root and FindFirstChild(Root, "Icon");
                            if Icon and Icon.Enabled then
                                repeat
                                    if v.Parent then
                                        local Target, Focus = nil, nil;
                                        if v.EyeA.Transparency == 0 then Target, Focus = v.HitBoxA, v.EyeA; end;
                                        if v.EyeB.Transparency == 0 then Target, Focus = v.HitBoxB, v.EyeB; end;
                                        if v.EyeC.Transparency == 0 then Target, Focus = v.HitBoxC, v.EyeC; end;
                                        if v.EyeD.Transparency == 0 then Target, Focus = v.HitBoxD, v.EyeD; end;
                                        if v.EyeE.Transparency == 0 then Target, Focus = v.HitBoxE, v.EyeE; end;
                                        if not Target then break; end;
                                        while Focus.Transparency == 0 and Target.Parent and Config.B2C4.Enzukai["Auto Kill Enzukai-Ryu"] and not CoruTask.CoreDestroyed do
                                            local TargetPos = Target.Position;
                                            Tp(getRoot(), CF(V3(TargetPos.X, 50, TargetPos.Z) + Target.CFrame.UpVector * 20));
                                            Functions:MagicArrowHit(Functions:ToolNow("Bow"), TargetPos, 0.7);
                                            twait(0.01);
                                        end;
                                    end;
                                    twait(0.1);
                                until PSG.S4.Frame.Visible or not Root.Parent or not Icon.Parent or not Icon.Enabled or CoruTask.CoreDestroyed or not Config.B2C4.Enzukai["Auto Kill Enzukai-Ryu"];
                            end;
                        end;
                    end;
                end;
                twait(0.1);
            end;
        end);

        CoruTask.New("B2C4@Followers", function()
            if Chapter ~= "B2C4" then return; end;
            while true do
                if not (Config.B2C4 and Config.B2C4.Enzukai and Config.B2C4.Enzukai["Auto Kill Enzukai Followers"]) or CoruTask.CoreDestroyed then
                    ForceFloat = "None";
                    CoruTask.Close("B2C4@Followers");
                    continue;
                end;
                if not PSG.S4.Frame.Visible then
                    ForceFloat = true;
                    local CHs = GetChildren(Workspace.Section4.WeakPoints.Points);
                    for i = 1, #CHs do
                        local v = CHs[i];
                        local Root = v.Parent and FindFirstChild(v, "RootPart");
                        local Icon = Root and FindFirstChild(Root, "Icon");
                        if Icon and Icon.Enabled then
                            repeat
                                if v.Parent then
                                    local Target, Focus = nil, nil;
                                    if v.EyeA.Transparency == 0 then Target, Focus = v.HitBoxA, v.EyeA; end;
                                    if v.EyeB.Transparency == 0 then Target, Focus = v.HitBoxB, v.EyeB; end;
                                    if v.EyeC.Transparency == 0 then Target, Focus = v.HitBoxC, v.EyeC; end;
                                    if v.EyeD.Transparency == 0 then Target, Focus = v.HitBoxD, v.EyeD; end;
                                    if v.EyeE.Transparency == 0 then Target, Focus = v.HitBoxE, v.EyeE; end;
                                    if not Target then break; end;
                                    while Focus.Transparency == 0 and Target.Parent and Config.B2C4.Enzukai["Auto Kill Enzukai Followers"] and not CoruTask.CoreDestroyed do
                                        local TargetPos = Target.Position;
                                        Tp(getRoot(), CF(V3(TargetPos.X, 50, TargetPos.Z) + Target.CFrame.UpVector * 20));
                                        Functions:MagicArrowHit(Functions:ToolNow("Bow"), TargetPos, 0.7);
                                        twait(0.01);
                                    end;
                                end;
                                twait(0.1);
                            until PSG.S4.Frame.Visible or not Root.Parent or not Icon.Parent or not Icon.Enabled or CoruTask.CoreDestroyed or not Config.B2C4.Enzukai["Auto Kill Enzukai Followers"];
                        end;
                    end;
                    ForceFloat = "None";
                else
                    local CHs = {Functions.Rin2, Functions.Tenome2, Functions.Tsukiya2};
                    for i = 1, #CHs do
                        local v = CHs[i];
                        local Root = v and v.Parent and FindFirstChild(v, "HumanoidRootPart");
                        if Root then
                            repeat
                                if GetAttribute(v, "State") == 0 then
                                    Tp(getRoot(), Root.CFrame, 0.3);
                                    fireproximityprompt(Root.ProximityPrompt, 1);
                                else
                                    local Pos = Root.Position;
                                    Tp(getRoot(), CF(Pos) + Root.CFrame.LookVector * 20);
                                    tspawn(function() Functions:MagicArrowHit(Functions:ToolNow("Bow"), Pos, 0.7); end);
                                end;
                                twait(0.01);
                            until not v.Parent or not Root.Parent or not Config.B2C4.Enzukai["Auto Kill Enzukai Followers"] or CoruTask.CoreDestroyed;
                        end;
                    end;
                end;
                twait(0.1);
            end;
        end);

        CoruTask.New("B2C4@EnzukaiJin", function()
            if Chapter ~= "B2C4" then return; end;
            local EnzukaiRyujin = WaitForChild(Workspace.Section5.FinalForm, "EnzukaiRyujin", HUGE99);
            local Moves = Workspace.Section5.FinalForm.Moves;
            local SAFEPOS = CF(53.280338287353516, 5.957849025726318, -0.8933286666870117);
            while true do
                if not (Config.B2C4 and Config.B2C4.Final and Config.B2C4.Final["Auto Kill Final Boss"]) or CoruTask.CoreDestroyed then
                    ForceFloat = "None";
                    CoruTask.Close("B2C4@EnzukaiJin");
                    continue;
                end;
                if not EnzukaiRyujin.Parent then twait(0.1); continue; end;
                if GetAttribute(EnzukaiRyujin.VAnimator.Slam, "IsPlaying") == true then
                    Tp(getRoot(), SAFEPOS);
                elseif PSG.S5.Frame.Visible then
                    ForceFloat = true;
                    local HeadCF = EnzukaiRyujin.HeadHitBox.CFrame;
                    Tp(getRoot(), HeadCF * CF(-20, 0, 0));
                    tspawn(function() Functions:MagicArrowHit(Functions:ToolNow("Bow"), HeadCF.Position, 0.5); end);
                else
                    ForceFloat = true;
                    local CHs = GetChildren(Workspace.Section5.WeakPoints.Points);
                    for i = 1, #CHs do
                        local v = CHs[i];
                        local animated = v.Parent and FindFirstChild(v, "animated");
                        if animated and animated.Value == 0 then
                            repeat
                                if GetAttribute(EnzukaiRyujin.VAnimator.Slam, "IsPlaying") == true then
                                    Tp(getRoot(), SAFEPOS);
                                elseif v.Parent then
                                    local Target, Focus = nil, nil;
                                    if v.EyeA.Transparency == 0 then Target, Focus = v.HitBoxA, v.EyeA; end;
                                    if v.EyeB.Transparency == 0 then Target, Focus = v.HitBoxB, v.EyeB; end;
                                    if v.EyeC.Transparency == 0 then Target, Focus = v.HitBoxC, v.EyeC; end;
                                    if v.EyeD.Transparency == 0 then Target, Focus = v.HitBoxD, v.EyeD; end;
                                    if v.EyeE.Transparency == 0 then Target, Focus = v.HitBoxE, v.EyeE; end;
                                    if not Target then break; end;
                                    while Focus.Transparency == 0 and animated.Parent and animated.Value == 0 and Target.Parent and Config.B2C4.Final["Auto Kill Final Boss"] and not CoruTask.CoreDestroyed and GetAttribute(EnzukaiRyujin.VAnimator.Slam, "IsPlaying") ~= true do
                                        local TargetPos = Target.Position;
                                        local h = GetAttribute(Moves.EyeballLaser.Eyeball, "Active") and 80 or 50;
                                        Tp(getRoot(), CF(V3(TargetPos.X, TargetPos.Y + h, TargetPos.Z) + Target.CFrame.UpVector * 20));
                                        Functions:MagicArrowHit(Functions:ToolNow("Bow"), TargetPos, 0.7);
                                        twait(0.01);
                                    end;
                                end;
                                twait(0.1);
                            until PSG.S5.Frame.Visible or not animated.Parent or animated.Value ~= 0 or CoruTask.CoreDestroyed or not Config.B2C4.Final["Auto Kill Final Boss"];
                        end;
                    end;
                    ForceFloat = "None";
                    Tp(getRoot(), SAFEPOS);
                end;
                twait(0.1);
            end;
        end);

        CoruTask.New("NMCS@Main", function()
            if Chapter ~= "NMCS" then return; end;
            while true do
                local nm = Config.NMCS;
                if not (nm and (nm.AutoClowns or nm.AutoHammer or nm.AutoStatue or nm.AutoBoss)) or CoruTask.CoreDestroyed then
                    CoruTask.Close("NMCS@Main");
                    continue;
                end;
                local Section1 = FindFirstChild(Workspace, "Section1");
                local Section2 = FindFirstChild(Workspace, "Section2");
                local Section3 = FindFirstChild(Workspace, "Section3");
                if Section1 then
                    if nm.AutoClowns then
                        local Clowns = Section1.Games.WhackAClown.Clowns:QueryDescendants(">#Clown");
                        Functions:NMCSFunc("1/Clowns", Clowns);
                    end;
                    if nm.AutoHammer then Functions:NMCSFunc("1/Hammer"); end;
                end;
                if Section2 and nm.AutoStatue then Functions:NMCSFunc("2/Statue"); end;
                if Section3 and nm.AutoBoss then Functions:NMCSFunc("3/Boss"); end;
                twait(0.1);
            end;
        end);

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

            Config.Yen = Config.Yen or {};
            Config.AFKPlays = Config.AFKPlays or {};
            if Config.AFKPlays.SelectChapter == nil then Config.AFKPlays.SelectChapter = "C1"; end;
            if Config.AFKPlays.LoadingTime == nil then Config.AFKPlays.LoadingTime = 0; end;
            if Config.AFKPlays.NightmareMode == nil then Config.AFKPlays.NightmareMode = false; end;
            if Config.AFKPlays.AutoJoinChapter == nil then Config.AFKPlays.AutoJoinChapter = false; end;
            if Config.AFKPlays.FullAutoPlay == nil then Config.AFKPlays.FullAutoPlay = false; end;

            Config.B1C1 = Config.B1C1 or {}; Config.B1C1.ESP = Config.B1C1.ESP or {};
            Config.B1C2 = Config.B1C2 or {}; Config.B1C2.ESP = Config.B1C2.ESP or {};
            Config.B1C3 = Config.B1C3 or {}; Config.B1C3.ESP = Config.B1C3.ESP or {};
            Config.B1C4 = Config.B1C4 or {}; Config.B1C4.Map4 = Config.B1C4.Map4 or {};
            Config.B2C1 = Config.B2C1 or {};
            Config.B2C1.City = Config.B2C1.City or {}; Config.B2C1.City.ESP = Config.B2C1.City.ESP or {};
            Config.B2C1.Rat = Config.B2C1.Rat or {}; Config.B2C1.Rat.ESP = Config.B2C1.Rat.ESP or {};
            Config.B2C1.Village = Config.B2C1.Village or {}; Config.B2C1.Village.ESP = Config.B2C1.Village.ESP or {};
            Config.B2C1.Ship = Config.B2C1.Ship or {}; Config.B2C1.Ship.ESP = Config.B2C1.Ship.ESP or {};
            Config.B2C2 = Config.B2C2 or {};
            Config.B2C2.Meat = Config.B2C2.Meat or {}; Config.B2C2.Meat.ESP = Config.B2C2.Meat.ESP or {};
            Config.B2C2.Lever = Config.B2C2.Lever or {}; Config.B2C2.Lever.ESP = Config.B2C2.Lever.ESP or {};
            Config.B2C2.Cook = Config.B2C2.Cook or {};
            Config.B2C2.Kid = Config.B2C2.Kid or {}; Config.B2C2.Kid.ESP = Config.B2C2.Kid.ESP or {};
            Config.B2C2.Nagisa = Config.B2C2.Nagisa or {};
            Config.B2C3 = Config.B2C3 or {};
            Config.B2C3.Maze = Config.B2C3.Maze or {}; Config.B2C3.Maze.ESP = Config.B2C3.Maze.ESP or {};
            Config.B2C3.Larves = Config.B2C3.Larves or {}; Config.B2C3.Larves.ESP = Config.B2C3.Larves.ESP or {};
            Config.B2C3.Boss = Config.B2C3.Boss or {};
            Config.B2C4 = Config.B2C4 or {};
            Config.B2C4.City = Config.B2C4.City or {}; Config.B2C4.City.ESP = Config.B2C4.City.ESP or {};
            Config.B2C4.Mall = Config.B2C4.Mall or {}; Config.B2C4.Mall.ESP = Config.B2C4.Mall.ESP or {};
            Config.B2C4.Draw = Config.B2C4.Draw or {}; Config.B2C4.Draw.ESP = Config.B2C4.Draw.ESP or {};
            Config.B2C4.Enzukai = Config.B2C4.Enzukai or {}; Config.B2C4.Enzukai.ESP = Config.B2C4.Enzukai.ESP or {};
            Config.B2C4.Final = Config.B2C4.Final or {};
            Config.B3C1 = Config.B3C1 or {};
            Config.B3C1.City = Config.B3C1.City or {}; Config.B3C1.City.ESP = Config.B3C1.City.ESP or {};
            Config.B3C1.School = Config.B3C1.School or {}; Config.B3C1.School.ESP = Config.B3C1.School.ESP or {};
            Config.B3C1.Forest = Config.B3C1.Forest or {}; Config.B3C1.Forest.ESP = Config.B3C1.Forest.ESP or {};
            Config.B3C1.IJO = Config.B3C1.IJO or {}; Config.B3C1.IJO.ESP = Config.B3C1.IJO.ESP or {};
            Config.B3C1.Water = Config.B3C1.Water or {}; Config.B3C1.Water.ESP = Config.B3C1.Water.ESP or {};
            Config.NMCS = Config.NMCS or {};
            Config.Jigoku = Config.Jigoku or {}; Config.Jigoku.ESP = Config.Jigoku.ESP or {};
            Config.Egao = Config.Egao or {};
            Config.WitchTrial = Config.WitchTrial or {}; Config.WitchTrial.ESP = Config.WitchTrial.ESP or {};
            Config.HalloweenTrial = Config.HalloweenTrial or {}; Config.HalloweenTrial.ESP = Config.HalloweenTrial.ESP or {};
            Config.ChristmasTrial = Config.ChristmasTrial or {}; Config.ChristmasTrial.ESP = Config.ChristmasTrial.ESP or {};

            Config.ESP = Config.ESP or {};
            if Config.ESP.Mode == nil then Config.ESP.Mode = (Config.Loader and Config.Loader.ESPMode) or "Box"; end;
            ESP:InitConfig(AutoData.ESPCustom);
            ESP.Method(Config.ESP.Mode);

            Client:InitConfig();
            if Config.Client.AutoFreeYourself == nil then Config.Client.AutoFreeYourself = false; end;
            if Config.Client.NoRender == nil then Config.Client.NoRender = false; end;
        end;

        local LSecureUI = function()
            Windy = WindyLib(); GG.Windy = Windy;
            Windy:SetAttachRoot(Config);

            Window = Windy:CreateWindow({
                Title = "The Mimic";
                Author = "-# TTJYStudioERA@2294168059#1.3 #-";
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
                VAutomation = Window:Section({Title = "Automations", Icon = "layers", Opened = false});
            };

            local VClients = {
                Client = Tabs.VClients:Tab({Title = "Client", Icon = "user"});
            };

            local sectionsMap = {Automations = Tabs.VAutomation};
            local chapterTabs = BuildChapterTabs();
            local createdChapterTabs = {};
            for i = 1, #chapterTabs do
                local info = chapterTabs[i];
                local sec = sectionsMap[info.Section];
                if not sec then
                    sec = Window:Section({Title = info.Section, Icon = info.SectionIcon or "layers", Opened = true});
                    sectionsMap[info.Section] = sec;
                end;
                local t = sec:Tab({Title = info.Title, Icon = info.Icon or "book-open"});
                tinsert(createdChapterTabs, {tab = t, items = info.Items, path = info.Path});
            end;

            Tabs.LastDiv = Window:Divider();
            Tabs.VSettings = Window:Section({Title = "Settings", Icon = "layers", Opened = false});

            local VSettings = {
                CoreBHVR = Tabs.VSettings:Tab({Title = "Core Settings", Icon = "settings", IconColor = Color3.fromHex("#ff003c")});
                ESPBHVR = Tabs.VSettings:Tab({Title = "ESP Settings", Icon = "settings", IconColor = Color3.fromHex("#001aff")});
                UIBHVR = Tabs.VSettings:Tab({Title = "UI Settings", Icon = "settings", IconColor = Color3.fromHex("#00ff00")});
                WebhookBHVR = Tabs.VSettings:Tab({Title = "Webhook Settings", Icon = "settings", IconColor = Color3.fromHex("#8400ff")});
            };

            Windy:CreateComponent(Tabs.Welcome, AutoData.Welcome);
            Windy:CreateComponent(VClients.Client, AutoData.Clients, "Client");
            for i = 1, #createdChapterTabs do
                local entry = createdChapterTabs[i];
                if entry.path then
                    Windy:CreateComponent(entry.tab, entry.items, entry.path);
                else
                    Windy:CreateComponent(entry.tab, entry.items);
                end;
            end;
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
                ESP.Cleanup();
                if not oldWin.Destroyed and oldWin.Destroy then oldWin:Destroy(); end;
            end;
            LSecureConfig(); LSecureUI();
            if SetStreamerMode then SetStreamerMode(Config.Core.StreamerMode); end;

            GameAI = FindFirstChild(Workspace, "GameAI");
            GameAI2 = FindFirstChild(Workspace, "GameAI2");

            Client:AddOnCharacter(function()
                Functions:GameValidate();
                if Chapter ~= "B3C1" then Client.Actions.ApplyWalkSpeed(); end;
            end);
            Client:AddOnStepped(function()
                local root = getRoot();
                if ForceFloat == true and root then
                    if Client.FloatPart.Parent ~= Workspace then Client.FloatPart.Parent = Workspace; end;
                    Client.FloatPart.CFrame = root.CFrame * FLOAT_OFFSET;
                elseif not Config.Client.Float and Client.FloatPart.Parent == Workspace then
                    Client.FloatPart.Parent = nil;
                end;
                if Config.Client.AutoFreeYourself then Functions:FreeYourself(); end;
                if Config.Egao and Config.Egao.AutoLook then Functions.EgaoFunc("AutoLook"); end;
                if CAMERAOBJECT.Parent then
                    local cam = Workspace.CurrentCamera;
                    if cam then cam.CFrame = CF(cam.CFrame.Position, CAMERAOBJECT.Position); end;
                end;
            end);
            Client:AddOnCleanup(function()
                ForceFloat = "None";
                CAMERAOBJECT = EMPTY_OBJECT;
                if Functions.ATFB2C3Stop then Functions.ATFB2C3Stop(); end;
                RunService:Set3dRenderingEnabled(true);
                ESP.Cleanup();
            end);

            Client:Start(Windy);

            if Config.AFKPlays.FullAutoPlay then CoruTask.Handle("ATF@Global"); end;
            if Chapter == "B1C4" then
                if Config.B1C4.Map4.AutoKillSama then CoruTask.Handle("B1C4@Sama"); end;
                if Config.B1C4.Map4.AutoKillSaigomo then CoruTask.Handle("B1C4@Saigomo"); end;
            elseif Chapter == "B2C2" then
                if Config.B2C2.Cook.AutoCook then CoruTask.Handle("B2C2@Cook"); end;
                if Config.B2C2.Kid["Anti Mother"] then CoruTask.Handle("B2C2@Mother"); end;
                if Config.B2C2.Nagisa["Auto Get Cannon Balls"] or Config.B2C2.Nagisa["Anti Nagisa Beam"] then CoruTask.Handle("B2C2@Cannon&Lazer"); end;
                if Config.B2C2.Nagisa["Auto Kill Nagisa Serpent"] then CoruTask.Handle("B2C2@Serpent"); end;
            elseif Chapter == "B2C3" then
                if Config.B2C3.Boss.AutoKillYurei then CoruTask.Handle("B2C3@Yurei"); end;
            elseif Chapter == "B2C4" then
                if Config.B2C4.Enzukai["Auto Kill Enzukai-Ryu"] then CoruTask.Handle("B2C4@EnzukaiRyu"); end;
                if Config.B2C4.Enzukai["Auto Kill Enzukai Followers"] then CoruTask.Handle("B2C4@Followers"); end;
                if Config.B2C4.Final["Auto Kill Final Boss"] then CoruTask.Handle("B2C4@EnzukaiJin"); end;
            elseif Chapter == "NMCS" then
                if Config.NMCS.AutoClowns or Config.NMCS.AutoHammer or Config.NMCS.AutoStatue or Config.NMCS.AutoBoss then CoruTask.Handle("NMCS@Main"); end;
            end;
            if Config.Yen.ESP or Config.Yen.Aura or Config.Yen.Auto then CoruTask.Handle("UNIFIED-Yen"); end;

            tdelay(3, function()
                if QUEUE_INFO.Jigoku then
                    Functions:JigokuFunc("AutoFind");
                elseif QUEUE_INFO.Egao then
                    Functions.EgaoFunc("AutoFind");
                elseif QUEUE_INFO.C4 then
                    Functions.SAMASPAWN = V3(1089, 142, 1499);
                elseif QUEUE_INFO.J3 and Chapter == "B2C3" then
                    Functions:RunATFB2C3();
                end;
            end);

            GG.LoadingSignal:Fire(100);
        end;

        GG.LSecureLoad = LSecureLoad;
        return LSecureLoad;
    end;
};
