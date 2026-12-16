--[[    
    ████████╗████████╗░░░░░██╗██╗░░░██╗  ░██████╗████████╗██╗░░░██╗██████╗░██╗░█████╗░
    ╚══██╔══╝╚══██╔══╝░░░░░██║╚██╗░██╔╝  ██╔════╝╚══██╔══╝██║░░░██║██╔══██╗██║██╔══██╗
    ░░░██║░░░░░░██║░░░░░░░░██║░╚████╔╝░  ╚█████╗░░░░██║░░░██║░░░██║██║░░██║██║██║░░██║
    ░░░██║░░░░░░██║░░░██╗░░██║░░╚██╔╝░░  ░╚═══██╗░░░██║░░░██║░░░██║██║░░██║██║██║░░██║
    ░░░██║░░░░░░██║░░░╚█████╔╝░░░██║░░░  ██████╔╝░░░██║░░░╚██████╔╝██████╔╝██║╚█████╔╝
    ░░░╚═╝░░░░░░╚═╝░░░░╚════╝░░░░╚═╝░░░  ╚═════╝░░░░╚═╝░░░░╚═════╝░╚═════╝░╚═╝░╚════╝░

    v3.0.2  |  2026-07-16  |  Roblox Script
    
    Author: TTJY Studio
    License: ND ( No Derivatives )
]]

if not game:IsLoaded() then game.Loaded:Wait(); end;

local GG = (getgenv and getgenv()) or _G or shared;
local Players = game:GetService("Players");
local CoreGui = game:GetService("CoreGui");
local Workspace = game:GetService("Workspace");
local HttpService = game:GetService("HttpService");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");

local selff = Players.LocalPlayer;
local Request = http_request or request or (syn and syn.request) or (http and http.request);
local SetClip = setclipboard or toclipboard or (syn and syn.write_clipboard);
local GetHui = gethui or function() return CoreGui; end;
local GetInfo = getinfo or (debug and debug.getinfo);
local ExecName = getexecutorname and getexecutorname() or "Unknown";
local HasFS = isfile and makefolder and readfile and writefile and isfolder and delfile;

local Kicks = {
    {Code = "TTJY_IDGG", Msg = "[TJYS]: Global variable not found.\n\n<font size=\"14\">Please report this to the executor official support form or change the executor.</font><font size=\"12\"> ( Missing: getgenv or _G)</font>"};
    {Code = "TTJY_IDFL", Msg = "[TJYS]: Missing required filesystem APIs (isfile/makefolder/readfile/writefile)."};
    {Code = "TTJY_SolD", Msg = "[TJYS]: Solara is currently unsupported."};
    {Code = "TTJY_INFO", Msg = "[TJYS]: Missing debug.getinfo / getinfo support."};
    {Code = "TTJY_REQ",  Msg = "[TJYS]: Missing HTTP request support."};
    {Code = "TTJY_VCache1", Msg = "[TJYS]: Version mismatch while loading module."};
    {Code = "TTJY_VCache2", Msg = "[TJYS]: Failed to compile remote module."};
    {Code = "TTJY_VCache3", Msg = "[TJYS]: Failed to execute remote module."};
    {Code = "TTJYD_AC", Msg = "[TJYS]: Anti-Cheat bypass failed to initialize."};
};

local findKickMessage = function(text)
    for i = 1, #Kicks do
        local entry = Kicks[i];
        if string.find(text, entry.Code, 1, true) then
            return entry.Msg;
        end;
    end;
    return nil;
end;

local HTTPSBASE = "https://";
local promptGui = CoreGui:FindFirstChild("RobloxPromptGui");
local promptOverlay = promptGui and promptGui:FindFirstChild("promptOverlay");
if promptOverlay then
    promptOverlay.ChildAdded:Connect(function(v)
        if v.Name ~= "ErrorPrompt" then return; end;
        Instance.new("UICorner", v);
        local MessageArea = v:WaitForChild("MessageArea");
        local ErrorFrame = MessageArea:WaitForChild("ErrorFrame");
        local ButtonArea = ErrorFrame:WaitForChild("ButtonArea");
        local LeaveButton = ButtonArea:FindFirstChildWhichIsA("ImageButton");
        while not LeaveButton do
            task.wait(0.1);
            LeaveButton = ButtonArea:FindFirstChildWhichIsA("ImageButton");
        end;
        local ButtonLayout = ButtonArea:WaitForChild("ButtonLayout");
        local ErrorMessage = ErrorFrame:WaitForChild("ErrorMessage");
        local Cloned = LeaveButton:Clone();
        v.BackgroundTransparency = 0.2;
        v.BackgroundColor3 = Color3.fromRGB(0, 0, 0);
        Cloned.Name = "DiscordInvite";
        Cloned.ButtonText.Text = "Discord Invite";
        ButtonLayout.CellSize = UDim2.new(0, 150, 0, 36);
        Cloned.Parent = ButtonArea;
        Cloned.MouseButton1Click:Connect(function()
            return SetClip and SetClip(HTTPSBASE .. "discord.gg/G7CX2rD9p2");
        end);
        local patchErrorText = function()
            local mapped = findKickMessage(ErrorMessage.Text);
            if mapped then
                ErrorMessage.RichText = true;
                ErrorMessage.Text = mapped;
            end;
        end;
        task.delay(0.2, patchErrorText);
        ErrorMessage:GetPropertyChangedSignal("Text"):Connect(patchErrorText);
    end);
end;

local KickReason = nil;
if not GG then
    KickReason = "TTJY_IDGG";
elseif not HasFS then
    KickReason = "TTJY_IDFL";
elseif ExecName == "Solara" then
    KickReason = "TTJY_SolD";
elseif not GetInfo then
    KickReason = "TTJY_INFO";
end;
if KickReason then
    return selff and selff:Kick(KickReason);
end;

local GameId, PlaceId = game.GameId, game.PlaceId;
local DINVITE = "qeDJUKBX4K";
local FOLBASE = "TTJYStudio/";
local GITBASE2 = "raw.githubusercontent.com/RealTTJY/TTJYHub/refs/heads/main/";
local ASSETBASE = GITBASE2 .. "Assets/";

local preLoader = (type(GG.LoaderSettings) == "table" and GG.LoaderSettings ~= GG.Configs) and GG.LoaderSettings or nil;
local Config = GG.Configs or GG.Config or {};
Config.Core = Config.Core or {};
Config.Loader = Config.Loader or {};

if preLoader then
    for k, v in next, preLoader do
        if Config.Loader[k] == nil then
            Config.Loader[k] = v;
        end;
    end;
end;

local LoaderDefaults = {
    {"UIKeybind", "RightControl"};
    {"ESPMode", "Box"};
    {"FPSCap", 60};
    {"BadNetwork", false};
    {"AllowCache", true};
    {"ScaryAC", false};
    {"SkipBypass", false};
    {"StreamerMode", false};
    {"LogErrors", true};
    {"KickOnError", true};
    {"AllowClientTab", true};
    {"AllowAddOn", false};
    {"AllowThemesTab", false};
    {"AllowESPCustomization", true};
    {"GAME_DEBUG_POSITION", "BottomLeft"};
};
for i = 1, #LoaderDefaults do
    local key, defVal = LoaderDefaults[i][1], LoaderDefaults[i][2];
    if Config.Loader[key] == nil then
        if Config[key] ~= nil then
            Config.Loader[key] = Config[key];
        elseif Config.Core[key] ~= nil then
            Config.Loader[key] = Config.Core[key];
        else
            Config.Loader[key] = defVal;
        end;
    end;
    if Config[key] ~= nil then
        Config[key] = nil;
    end;
end;

Config.Loader.SensitivePackage = Config.Loader.SensitivePackage or Config.SensitivePackage or {
    AllowQueue = true;
    AllowEConsole = false;
    AllowHighlightESP = false;
};
Config.SensitivePackage = nil;

if GameId == 2294168059 then
    Config.Loader.TheMimicLoader = Config.Loader.TheMimicLoader or Config.TheMimicLoader or {
        Load_Sections = true;
        Load_WithPlaceID_Check = false;
    };
    Config.TheMimicLoader = nil;
elseif GameId == 1235188606 then
    Config.Loader.DragonAdventure = Config.Loader.DragonAdventure or Config.DragonAdventure or {
        RoamInitOnStartUp = false;
    };
    Config.DragonAdventure = nil;
elseif GameId == 10200395747 then
    Config.Loader.GAG2Loader = Config.Loader.GAG2Loader or Config.GAG2Loader or {
        Allow_TPBypass = true;
    };
    Config.GAG2Loader = nil;
elseif GameId == 1701518532 then
    Config.Loader.BadNetwork = true;
    Config.Loader.ScaryAC = true;
    Config.Loader.SkipBypass = false;
    Config.Core.BadNetwork = true;
    Config.Core.ScaryAC = true;
    Config.Core.SkipBypass = false;
elseif GameId == 5995470825 then
    Config.Loader.BadNetwork = true;
    Config.Loader.ScaryAC = true;
    Config.Loader.ScaryAC2 = false;
    Config.Core.BadNetwork = true;
    Config.Core.ScaryAC = true;
elseif GameId == 1831550657 then
    Config.Loader.CreatureOfSonaria = Config.Loader.CreatureOfSonaria or Config.CreatureOfSonaria or {
        PlayersPersistent = false;
        FoodsPersistent = false;
        NPCsPersistent = false;
    };
    Config.CreatureOfSonaria = nil;
end;

local logError = function(code, detail)
    local msg = "[TJYS] " .. tostring(code) .. (detail and (": " .. tostring(detail)) or "");
    warn(msg);
    if Config.Core.LogErrors ~= false and HasFS then
        pcall(function()
            if not isfolder(FOLBASE) then makefolder(FOLBASE); end;
            local logPath = FOLBASE .. "error.log";
            local line = string.format("[%s] %s\n", os.date("%Y-%m-%d %H:%M:%S"), msg);
            if appendfile then
                appendfile(logPath, line);
            else
                local prev = isfile(logPath) and readfile(logPath) or "";
                writefile(logPath, prev .. line);
            end;
        end);
    end;
    return msg;
end;

local ErrorKick = function(code, detail, fatal)
    local msg = logError(code, detail);
    if fatal == false or Config.Core.KickOnError == false then
        if GG.Windy and GG.Windy.Notify then
            GG.Windy:Notify({
                Title = "TTJY Studio Error";
                Content = msg;
                Icon = "triangle-alert";
                Duration = 6;
            });
        end; return false;
    end; if selff then
        selff:Kick(tostring(code or "TTJY_ERR"));
    end; return true;
end;

local Kick = function(code, detail)
    return ErrorKick(code, detail, true);
end;

if GG.LSecureLoad then
    return GG.LSecureLoad();
elseif GG.InKey then
    return GG.InKey();
end;

local Signal = GG.Signal;
if not Signal then
    Signal = {};
    Signal.__index = Signal;

    function Signal.new()
        return setmetatable({listeners = {}}, Signal);
    end;
    function Signal:Connect(callback)
        local connection = {
            callback = callback;
            signal = self;
            connected = true;
        };
        function connection:Disconnect()
            if not self.connected then return; end;
            self.connected = false;
            local listeners = self.signal.listeners;
            local index = table.find(listeners, self);
            if index then
                table.remove(listeners, index);
            end;
        end;
        table.insert(self.listeners, connection);
        return connection;
    end;
    function Signal:Wait()
        local connection = nil;
        local runningThread = coroutine.running();
        connection = self:Connect(function(...)
            connection:Disconnect();
            task.spawn(runningThread, ...);
        end);
        return coroutine.yield();
    end;
    function Signal:Once(callback)
        local connection = nil;
        connection = self:Connect(function(...)
            connection:Disconnect();
            callback(...);
        end);
        return connection;
    end;
    function Signal:Fire(...)
        local currentListeners = {unpack(self.listeners)};
        for i = 1, #currentListeners do
            local listener = currentListeners[i];
            if listener.connected then
                task.spawn(listener.callback, ...);
            end;
        end;
    end;
end;

local httpGet = function(url)
    if Request then
        local okReq, res = pcall(Request, {Url = url, Method = "GET"});
        if okReq and res then
            if res.Success and type(res.Body) == "string" and res.Body ~= "" then
                return true, res.Body;
            end;
            return false, "HTTP " .. tostring(res.StatusCode or "ERR");
        end;
    end;
    local ok, body = pcall(function()
        return game:HttpGet(url);
    end);
    if ok and type(body) == "string" and body ~= "" and body ~= "404: Not Found" then
        return true, body;
    end;
    return false, tostring(body);
end;

local LoadWithVersion = function(srcName, fileName, selectversion, checkOnly, optional)
    local cacheFile = FOLBASE .. fileName;
    local allowCache = Config.Loader.AllowCache ~= false and Config.Core.AllowCache ~= false;
    if allowCache and isfile(cacheFile) then
        local success, func = pcall(function()
            return loadstring(readfile(cacheFile))();
        end);
        if success and type(func) == "table" and func.Version == selectversion then
            if checkOnly then return true; end;
            return func.Function;
        end;
    end;

    if checkOnly then return false; end;
    if string.sub(srcName, 1, 4) ~= "http" then
        srcName = HTTPSBASE .. srcName;
    end;

    local fail = function(code, detail)
        if optional then
            logError(code, tostring(fileName) .. " -> " .. tostring(detail));
            return nil;
        end;
        ErrorKick(code, tostring(fileName) .. " -> " .. tostring(detail));
        task.wait(9e9);
        return nil;
    end;

    local okGet, source = httpGet(srcName); if not okGet then
        return fail("TTJY_REQ", source);
    end;

    local success, func, compileErr = pcall(loadstring, source);
    if success and type(func) == "function" then
        local executed, loadc = pcall(func);
        if executed and type(loadc) == "table" then
            if loadc.Version == selectversion then
                if allowCache then
                    if not isfolder(FOLBASE) then makefolder(FOLBASE); end;
                    writefile(cacheFile, source);
                end;
                return loadc.Function;
            end;
            return fail("TTJY_VCache1", "expected " .. tostring(selectversion) .. ", got " .. tostring(loadc.Version));
        end;
        return fail("TTJY_VCache3", loadc);
    end;
    return fail("TTJY_VCache2", compileErr or func);
end;

local WelcomeExport = function()
    local Response = {};
    if Request then
        local DiscordAPI = HTTPSBASE .. "discord.com/api/v10/invites/" .. DINVITE .. "?with_counts=true&with_expiration=true";
        local ok, res = pcall(function()
            local raw = Request({
                Url = DiscordAPI;
                Method = "GET";
                Headers = {["Accept"] = "application/json"};
            });
            return raw and raw.Body and HttpService:JSONDecode(raw.Body);
        end);
        if ok and type(res) == "table" then
            Response = res;
        end;
    end;

    local headerEntry = nil;
    if Response and Response.guild then
        local desc = ' <font color="#52525b">•</font> Member Count : ' .. tostring(Response.approximate_member_count) .. '\n <font color="#16a34a">•</font> Online Count : ' .. tostring(Response.approximate_presence_count);
        headerEntry = {type = "Paragraph", EN = Response.guild.name, EN2 = desc, Image = "TTJYStudio", ImageSize = 84};
    else
        headerEntry = {type = "Paragraph", EN = "Error when receiving information about the Discord server", EN2 = HttpService:JSONEncode(Response), Icon = "triangle-alert", Size = 26, Color = "Red"};
    end;

    return {
        headerEntry;
        {type = "Space"}; {type = "Divider"}; {type = "Space"};
        {type = "Paragraph", EN = "TTJY", EN2 = "The owner of TTJY Studio & Main Developer."};
        {type = "Paragraph", EN = "IB1", EN2 = "This script uses IB1 which is a private obfuscator made by dr_breen."};
        {type = "Paragraph", EN = "Auth3", EN2 = "This script uses Authentication3 as a private whitelist service."};
        {type = "Paragraph", EN = "Pelican Development", EN2 = "This script also use a public whitelist service made by Pelican Development."};
        {type = "Paragraph", EN = "Inject.today", EN2 = "This script is supported by Inject.today"};
    };
end;

GG.GG = GG;
GG.Configs = Config;
GG.LoaderSettings = Config.Loader;
GG.LogError = logError;
GG.ErrorKick = ErrorKick;
GG.Kick = Kick;
GG.Signal = Signal;
GG.WelcomeExport = WelcomeExport;
GG.LoadWithVersion = LoadWithVersion;

if not Config.Loader.SkipBypass and not Config.Core.SkipBypass then
    local acInit = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "APIs/MultiAC.lua", "MultiAC.lua", "TTJYStudioERA@MultiAC#1.2");
    if not acInit or not acInit() then
        return ErrorKick("TTJYD_AC");
    end;
end;
if GG.API_Only then return; end;

do
    local Instancen = Instance.new;
    local Dim = UDim.new;
    local Dim2 = UDim2.new;
    local Vec2 = Vector2.new;
    local fromRGB = Color3.fromRGB;
    local TwInfo = TweenInfo.new;
    local twait = task.wait;
    local tspawn = task.spawn;
    local tdefer = task.defer;
    local tinsert = table.insert;
    local WHITE = fromRGB(255, 255, 255);
    local VEC05 = Vec2(0.5, 0.5);

    local DeviceType =
        if UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled then "Mobile"
        elseif UserInputService.KeyboardEnabled and UserInputService.MouseEnabled then "PC"
        elseif UserInputService.GamepadEnabled then "Console"
        else "Unknown";

    local badNet = Config.Loader.BadNetwork or Config.Core.BadNetwork;
    local scaryAC = Config.Loader.ScaryAC or Config.Core.ScaryAC;
    local logoPath = FOLBASE .. "TTJYStudio.png";
    local bannerPath = FOLBASE .. "TTJYBanner.png";

    if not badNet and not scaryAC then
        if not isfolder(FOLBASE) then makefolder(FOLBASE); end;
        local fetchAsset = function(url, path)
            if isfile(path) or not Request then return; end;
            local ok, res = pcall(Request, {Url = url, Method = "GET"});
            if ok and res and res.Success and res.Body then
                writefile(path, res.Body);
            end;
        end;
        fetchAsset(HTTPSBASE .. ASSETBASE .. "TTJYStudio.png", logoPath);
        fetchAsset(HTTPSBASE .. GITBASE2 .. "TJYS.png", bannerPath);
    end;

    local loadCustomAsset = function(path)
        if not (getcustomasset and not badNet and not scaryAC and isfile(path)) then
            return "";
        end;
        local ok, asset = pcall(getcustomasset, path);
        return ok and asset or "";
    end;

    local TTJYLogo = loadCustomAsset(logoPath);
    local TTJYBanner = loadCustomAsset(bannerPath);
    local Rmine = nil;
    local streamerRefreshers = {};

    local SetStreamerMode = function(state)
        if state ~= nil then
            local flag = (state == true);
            Config.Loader.StreamerMode = flag;
            Config.Core.StreamerMode = flag;
        end;
        for i = 1, #streamerRefreshers do
            streamerRefreshers[i]();
        end;
    end;

    if not scaryAC and not Workspace:GetAttribute("TJYS_RC") then
        tspawn(function()
            local menuFn = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "APIs/Menu.lua", "TTJYMenu.lua", "TTJYStudioERA@Menu#1.0", false, true);
            if type(menuFn) == "function" then
                menuFn({
                    GG = GG;
                    SetClip = SetClip;
                    Banner = TTJYBanner;
                    Device = DeviceType;
                    GameId = GameId;
                    PlaceId = PlaceId;
                    OnClipper = function(m) Rmine = m; end;
                });
            end;
        end);
    end;

    tspawn(function()
        local playerList = CoreGui:WaitForChild("PlayerList", 9e9);
        if not playerList then return; end;

        local targetPath = {
            "OffsetFrame",
            "PlayerScrollList",
            "SizeOffsetFrame",
            "Column",
            "Body",
            "ScrollingFrameClippingFrame",
            "ScrollingFrame",
            "OffsetUndoFrame",
            "TeamList_Neutral",
        };
        local targetName = GG.MYDEVYES or "Protected";
        local iconSize = Dim2(0, 30, 0, 30);
        local padLeft = Dim(0, 7);
        local layoutPad = Dim(0, 5);

        local setupEntry = function(ch)
            for i = 1, #targetPath do
                ch = ch and ch:WaitForChild(targetPath[i], 100);
                if not ch then return; end;
            end;
            if not selff then return; end;
            ch = ch:WaitForChild("PlayerEntry_" .. selff.UserId, 3);
            if not ch then return; end;

            local nameFrame = ch:WaitForChild("PlayerEntryContentFrame", 3);
            nameFrame = nameFrame and nameFrame:WaitForChild("OverlayFrame", 3);
            nameFrame = nameFrame and nameFrame:WaitForChild("NameFrame", 3);
            if not nameFrame then return; end;

            local playerName = nameFrame:WaitForChild("PlayerName", 3);
            playerName = playerName and playerName:WaitForChild("PlayerName", 3);
            local initalPadding = nameFrame:WaitForChild("InitalPadding", 3);
            local playerIcon = nameFrame:WaitForChild("PlayerIcon", 3);
            local layout = nameFrame:WaitForChild("Layout", 3);

            local isImageIcon = playerIcon and playerIcon.ClassName == "ImageLabel";
            local origText = playerName and playerName.Text;
            local origImg = isImageIcon and playerIcon.Image or nil;
            local origSize = isImageIcon and playerIcon.Size or nil;
            local origPad = initalPadding and initalPadding.PaddingLeft;
            local origLayoutPad = layout and layout.Padding;

            local applyEntry = function()
                local active = Config.Core.StreamerMode or Config.Loader.StreamerMode;
                if active then
                    if playerName and playerName.Text ~= targetName then
                        playerName.Text = targetName;
                    end;
                    if isImageIcon then
                        playerIcon.Image = TTJYLogo;
                        playerIcon.Size = iconSize;
                        if initalPadding then initalPadding.PaddingLeft = padLeft; end;
                        if layout then layout.Padding = layoutPad; end;
                    end;
                else
                    if playerName and origText and playerName.Text == targetName then
                        playerName.Text = origText;
                    end;
                    if isImageIcon then
                        if origImg then playerIcon.Image = origImg; end;
                        if origSize then playerIcon.Size = origSize; end;
                        if initalPadding and origPad then initalPadding.PaddingLeft = origPad; end;
                        if layout and origLayoutPad then layout.Padding = origLayoutPad; end;
                    end;
                end;
            end;

            if playerName then
                playerName:GetPropertyChangedSignal("Text"):Connect(function()
                    local active = Config.Core.StreamerMode or Config.Loader.StreamerMode;
                    if active and playerName.Text ~= targetName then
                        playerName.Text = targetName;
                    elseif not active and playerName.Text ~= targetName then
                        origText = playerName.Text;
                    end;
                end);
            end;

            tinsert(streamerRefreshers, applyEntry);
            applyEntry();
        end;

        local refreshPlayerList = function()
            local ch = playerList:FindFirstChild("Children");
            if ch then setupEntry(ch); end;
        end;

        playerList.ChildAdded:Connect(function(v)
            if v.Name == "Children" then
                tdefer(setupEntry, v);
            end;
        end);

        tinsert(streamerRefreshers, refreshPlayerList);
        refreshPlayerList();
    end);

    tspawn(function()
        local menuPath = {
            "RobloxGui",
            "SettingsClippingShield",
            "SettingsShield",
            "MenuContainer",
            "Page",
            "PageViewClipper",
            "PageView",
            "PageViewInnerFrame",
        };
        local node = CoreGui;
        local pageViewClipper = nil;
        for i = 1, #menuPath do
            node = node and node:WaitForChild(menuPath[i], 9e9);
            if not node then return; end;
            if menuPath[i] == "PageViewClipper" then
                pageViewClipper = node;
            end;
        end;

        local players = node:FindFirstChild("Players");
        local peoplepage = node:FindFirstChild("peoplepage");

        local refreshMenuPrivacy = function()
            local active = Config.Core.StreamerMode or Config.Loader.StreamerMode;
            if active then
                if (players and players.Visible) or (peoplepage and peoplepage.Visible) then
                    pageViewClipper.Visible = false;
                elseif not Rmine or not Rmine.Visible then
                    pageViewClipper.Visible = true;
                end;
            elseif not Rmine or not Rmine.Visible then
                pageViewClipper.Visible = true;
            end;
        end;

        local bindPage = function(child)
            if child.Name == "Players" then
                players = child;
                child:GetPropertyChangedSignal("Visible"):Connect(refreshMenuPrivacy);
                refreshMenuPrivacy();
            elseif child.Name == "peoplepage" then
                peoplepage = child;
                child:GetPropertyChangedSignal("Visible"):Connect(refreshMenuPrivacy);
                refreshMenuPrivacy();
            end;
        end;

        if players then bindPage(players); end;
        if peoplepage then bindPage(peoplepage); end;
        node.ChildAdded:Connect(bindPage);

        pageViewClipper:GetPropertyChangedSignal("Visible"):Connect(function()
            local active = Config.Core.StreamerMode or Config.Loader.StreamerMode;
            if active and pageViewClipper.Visible and ((players and players.Visible) or (peoplepage and peoplepage.Visible)) then
                pageViewClipper.Visible = false;
            end;
        end);

        tinsert(streamerRefreshers, refreshMenuPrivacy);
        refreshMenuPrivacy();
    end);

    local TWEEN_05 = TwInfo(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    local TWEEN_12_ELASTIC = TwInfo(1.2, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out);
    local TWEEN_08 = TwInfo(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    local TWEEN_PULSE = TwInfo(1.25, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true);
    local TWEEN_10_BACK = TwInfo(1, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
    local TWEEN_08_BACK = TwInfo(0.8, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
    local TWEEN_04_IN = TwInfo(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
    local TWEEN_06_BACK = TwInfo(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.In);
    local COL_DARK = fromRGB(15, 15, 15);
    local COL_GRAY = fromRGB(150, 150, 150);
    local COL_RED = fromRGB(230, 30, 30);

    local ScreenGui = Instancen("ScreenGui");
    local MainFrame = Instancen("Frame", ScreenGui);
    local ContentContainer = Instancen("Frame", MainFrame);
    local Logo = Instancen("ImageLabel", ContentContainer);
    local Cross = Instancen("TextLabel", ContentContainer);
    local LeftText = Instancen("TextLabel", ContentContainer);
    local RightText = Instancen("TextLabel", ContentContainer);
    local Subtitle = Instancen("TextLabel", ContentContainer);
    local BarContainer = Instancen("Frame", ContentContainer);
    local Bar = Instancen("Frame", BarContainer);
    local BarGlow = Instancen("UIStroke", Bar);

    ScreenGui.Name = "TTJY_Startup";
    ScreenGui.DisplayOrder = 9999;
    ScreenGui.IgnoreGuiInset = true;
    MainFrame.Name = "MainFrame";
    MainFrame.Size = Dim2(1, 0, 1, 0);
    MainFrame.BackgroundColor3 = COL_DARK;
    MainFrame.BackgroundTransparency = 1;
    MainFrame.BorderSizePixel = 0;
    ContentContainer.Name = "Content";
    ContentContainer.Size = Dim2(0, 400, 0, 300);
    ContentContainer.AnchorPoint = VEC05;
    ContentContainer.Position = Dim2(0.5, 0, 0.45, 0);
    ContentContainer.BackgroundTransparency = 1;
    Logo.Name = "Logo";
    Logo.Size = Dim2(0, 0, 0, 0);
    Logo.AnchorPoint = VEC05;
    Logo.Position = Dim2(0.5, 0, 0.7, 0);
    Logo.BackgroundTransparency = 1;
    Logo.Image = TTJYLogo;

    Cross.Name = "Cross";
    Cross.Size = Dim2(0, 50, 0, 50);
    Cross.AnchorPoint = VEC05;
    Cross.Position = Dim2(0.5, 0, 0.9, 0);
    Cross.BackgroundTransparency = 1;
    Cross.Font = Enum.Font.GothamBold;
    Cross.Text = "X";
    Cross.TextColor3 = WHITE;
    Cross.TextSize = 0;
    Cross.TextTransparency = 1;

    LeftText.Name = "LeftText";
    LeftText.Size = Dim2(0, 150, 0, 50);
    LeftText.AnchorPoint = VEC05;
    LeftText.Position = Dim2(0.5, 0, 0.7, 0);
    LeftText.BackgroundTransparency = 1;
    LeftText.Font = Enum.Font.GothamBold;
    LeftText.Text = "TTJY Studio";
    LeftText.TextColor3 = WHITE;
    LeftText.TextSize = 24;
    LeftText.TextTransparency = 1;

    RightText.Name = "RightText";
    RightText.Size = Dim2(0, 150, 0, 50);
    RightText.AnchorPoint = VEC05;
    RightText.Position = Dim2(0.5, 0, 0.7, 0);
    RightText.BackgroundTransparency = 1;
    RightText.Font = Enum.Font.GothamBold;
    RightText.Text = "JYRS T";
    RightText.TextColor3 = WHITE;
    RightText.TextSize = 24;
    RightText.TextTransparency = 1;

    Subtitle.Name = "Subtitle";
    Subtitle.Size = Dim2(1, 0, 0, 20);
    Subtitle.Position = Dim2(0, 0, 0.95, 0);
    Subtitle.BackgroundTransparency = 1;
    Subtitle.Font = Enum.Font.GothamMedium;
    Subtitle.Text = "Script Made By TTJY Studio";
    Subtitle.TextColor3 = COL_GRAY;
    Subtitle.TextSize = 14;
    Subtitle.TextTransparency = 1;

    BarContainer.Name = "BarContainer";
    BarContainer.Size = Dim2(0, 300, 0, 2);
    BarContainer.Position = Dim2(0.5, 0, 0.9, 0);
    BarContainer.AnchorPoint = VEC05;
    BarContainer.BackgroundColor3 = COL_GRAY;
    BarContainer.BackgroundTransparency = 0.8;
    BarContainer.BorderSizePixel = 0;

    Bar.Name = "Bar";
    Bar.Size = Dim2(0, 0, 1, 0);
    Bar.BackgroundColor3 = COL_RED;
    Bar.BorderSizePixel = 0;

    BarGlow.Color = COL_RED;
    BarGlow.Thickness = 2;
    BarGlow.Transparency = 0.5;
    ScreenGui.Parent = GetHui();

    local FadeObjects = {
        {Logo, "ImageTransparency"};
        {Subtitle, "TextTransparency"};
        {BarContainer, "BackgroundTransparency"};
        {Bar, "BackgroundTransparency"};
        {BarGlow, "Transparency"};
    };
    local cProgress, VisTween = 0, {};

    local tween = function(obj, info, props)
        local t = TweenService:Create(obj, info, props);
        t:Play();
        return t;
    end;

    local setVisibility = function(visible)
        for i = 1, #VisTween do VisTween[i]:Cancel(); end;
        local targetTransparency = visible and 0 or 1;
        VisTween = {};
        for i = 1, #FadeObjects do
            local obj, prop = FadeObjects[i][1], FadeObjects[i][2];
            local value = targetTransparency;
            if obj == BarContainer then
                value = visible and 0.8 or 1;
            elseif obj == Bar then
                value = visible and 0 or 1;
            end;
            VisTween[i] = tween(obj, TWEEN_05, {[prop] = value});
        end;
    end;

    local updateProgress = function(percent)
        cProgress = math.clamp(percent, 0, 100);
        tween(Bar, TWEEN_05, {Size = Dim2(cProgress / 100, 0, 1, 0)});
    end;

    local LoadingSignal = Signal.new();
    LoadingSignal:Connect(function(data)
        local kind = type(data);
        if kind == "number" then
            updateProgress(data);
        elseif kind == "boolean" then
            setVisibility(not data);
        elseif kind == "string" then
            Subtitle.Text = data;
        end;
    end);

    GG.SetStreamerMode = SetStreamerMode;
    GG.LoadingSignal = LoadingSignal;

    tspawn(function()
        twait(0.2);
        tween(BarContainer, TWEEN_05, {BackgroundTransparency = 0.8});
        tween(BarGlow, TWEEN_05, {Transparency = 0.5});

        tspawn(function()
            for i = 1, 30 do
                if cProgress >= i then continue; end;
                updateProgress(i);
                twait(0.05 + i * 0.002);
            end;
        end);

        twait(0.6);
        tween(Cross, TWEEN_10_BACK, {Position = Dim2(0.5, 0, 0.7, 0), TextSize = 60, TextTransparency = 0, Rotation = 360});
        twait(1.2);
        tween(LeftText, TWEEN_08_BACK, {Position = Dim2(0.25, 0, 0.7, 0), TextTransparency = 0});
        tween(RightText, TWEEN_08_BACK, {Position = Dim2(0.75, 0, 0.7, 0), TextTransparency = 0});
        twait(1.5);
        tween(LeftText, TWEEN_04_IN, {Position = Dim2(0.5, 0, 0.7, 0), TextTransparency = 1});
        tween(RightText, TWEEN_04_IN, {Position = Dim2(0.5, 0, 0.7, 0), TextTransparency = 1});
        twait(0.4);
        tween(Cross, TWEEN_06_BACK, {Rotation = 720, TextSize = 0, TextTransparency = 1});
        twait(0.4);
        Logo.Position = Dim2(0.5, 0, 0.7, 0);
        tween(Logo, TWEEN_12_ELASTIC, {Size = Dim2(0, 150, 0, 150)});
        twait(1.5);
        tween(Subtitle, TWEEN_08, {TextTransparency = 0});
        twait(0.2);

        local pulse = tween(Logo, TWEEN_PULSE, {Size = Dim2(0, 160, 0, 160)});
        repeat twait(0.1); until cProgress >= 90;
        twait(0.5);
        pulse:Cancel();
        setVisibility(false);
        twait(0.6);
        ScreenGui:Destroy();
    end);
end;

local FreeLoad, KeyLoad = {
    [7597195391] = {
        File = "Universal";
        Version = "OptzSnapshot2";
    };
    [5527989791] = {
        File = "5527989791";
        Version = "TTJYStudioERA@5527989791#1.0";
    };
}, {
    [2294168059] = {
        File = "2294168059";
        Version = "TTJYStudioERA@2294168059#1.3";
    };
    [1235188606] = {
        File = "1235188606";
        Version = "TTJYStudioERA@1235188606#1.7"
    };
    [1831550657] = {
        File = "1831550657";
        Version = "TTJYStudioERA@1831550657#1.5";
    };
    [10774764208] = {
        File = "1077476420p8";
        Version = "TTJYStudioERA@10774764208#1.3";
    };
    [3647333358] = {
        File = "3647333358";
        Version = "TTJYStudioERA@3647333358#1.0";
    };
    [9294074907] = {
        File = "9294074907";
        Version = "TTJYStudioERA@9294074907#1.0";
    };
    [5995470825] = {
        File = "5995470825";
        Version = "TTJYStudioERA@5995470825#1.1";
    };
    [6331902150] = {
        File = "6331902150";
        Version = "TTJYStudioERA@6331902150#1.0";
    };
    [10773487349] = {
        File = "10773487349";
        Version = "TTJYStudioERA@10773487349#1.0";
    };
};

local Resolve = FreeLoad[GameId] and (FreeLoad[GameId].File .. ".lua");
Resolve = Resolve or (KeyLoad[GameId] and (KeyLoad[GameId].File .. ".lua"));

if FreeLoad[GameId] then
    return LoadWithVersion(HTTPSBASE .. GITBASE2 .. "ListFile/" .. Resolve, Resolve, FreeLoad[GameId].Version)()();
elseif KeyLoad[GameId] then
    return LoadWithVersion(HTTPSBASE .. GITBASE2 .. "APIs/K.oluac", "K.lua", "TTJYStudioERA@K#1.2")(KeyLoad[GameId])();
else
    return LoadWithVersion(HTTPSBASE .. GITBASE2 .. "ListFile/Universal.lua", "Universal.lua", FreeLoad[7597195391].Version)()();
end;
