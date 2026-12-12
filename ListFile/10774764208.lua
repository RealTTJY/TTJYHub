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
local mfloor = math.floor;
local osclock = os.clock;

local CoreGui = game:GetService("CoreGui");
local HttpService = game:GetService("HttpService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TeleportService = game:GetService("TeleportService");
local VirtualUser = game:GetService("VirtualUser");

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
    Version = "TTJYStudioERA@10774764208#1.0";
    Function = function(...)
        local CoruLib = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "APIs/Coru.lua", "Coru.lua", "TTJYStudioERA@Coru#1.0");
        local ClientLib = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "APIs/Client.lua", "Client.lua", "TTJYStudioERA@Client#1.1");
        local WindyLib = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "UILibrary/Windy.lua", "Windy.lua", "Windy1.7.0");

        local CoruTask = CoruLib();
        local Client = ClientLib({Config = Config, CoruTask = CoruTask});
        local Windy, Window, CurrentConfig = nil, nil, "DefaultUniversal";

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

        local selff = Client.Player or Players.LocalPlayer;
        local RemotesFolder = ReplicatedStorage:FindFirstChild("Remotes") or ReplicatedStorage:WaitForChild("Remotes", 15);
        local SharedFolder = ReplicatedStorage:FindFirstChild("Shared") or ReplicatedStorage:WaitForChild("Shared", 15);
        local RemoteCache, Conns = {}, {};
        local rejoining = false;

        local safeRequire = function(mod)
            if not mod then return nil; end;
            local ok, res = pcall(require, mod);
            return ok and res or nil;
        end;

        local DefsMod = SharedFolder and safeRequire(SharedFolder:FindFirstChild("Defs")) or nil;
        local StoryMod = SharedFolder and safeRequire(SharedFolder:FindFirstChild("Story")) or nil;
        local SkillTreeMod = SharedFolder and safeRequire(SharedFolder:FindFirstChild("SkillTree")) or nil;

        local GetRemote = function(name)
            local cached = RemoteCache[name];
            if cached and cached.Parent then return cached; end;
            if not RemotesFolder then
                RemotesFolder = ReplicatedStorage:FindFirstChild("Remotes");
                if not RemotesFolder then return nil; end;
            end;
            local rem = RemotesFolder:FindFirstChild(name);
            if rem then RemoteCache[name] = rem; end;
            return rem;
        end;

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

        local formatRes = function(ok, res, fallbackOk)
            if not ok then return "Error: " .. tostring(res); end;
            if type(res) == "table" then
                if res.msg then return tostring(res.msg); end;
                if res.ok then return fallbackOk or "Success!"; end;
                return "Failed";
            end;
            return fallbackOk or tostring(res or "Done");
        end;

        local safeInvoke = function(remoteName, title, icon, silent, ...)
            local remote = GetRemote(remoteName);
            if not remote then
                if not silent then notify(title, "Missing remote: " .. remoteName, "triangle-alert", 3); end;
                return false, "Missing remote";
            end;
            local ok, res = pcall(remote.InvokeServer, remote, ...);
            local succeeded = ok and (type(res) ~= "table" or res.ok ~= false);
            if not silent or succeeded then
                notify(title, formatRes(ok, res, title .. " OK!"), succeeded and (icon or "check-circle") or "triangle-alert", 3);
            end;
            return ok, res;
        end;

        local safeFire = function(remoteName, ...)
            local remote = GetRemote(remoteName);
            if not remote then return false; end;
            return pcall(remote.FireServer, remote, ...);
        end;

        local getSkillTrees = function()
            local list = {};
            if type(SkillTreeMod) == "table" and type(SkillTreeMod.Trees) == "table" then
                for k in pairs(SkillTreeMod.Trees) do
                    tinsert(list, tostring(k));
                end;
                tsort(list);
            end;
            if #list == 0 then
                list = {"fighter", "tank", "ranged", "support", "healer"};
            end;
            return list;
        end;

        local getSpeedOptions = function()
            local list = {"1", "1.5", "2", "3"};
            if type(DefsMod) == "table" and type(DefsMod.Speeds) == "table" then
                local tmp = {};
                for _, v in ipairs(DefsMod.Speeds) do
                    tinsert(tmp, tostring(v));
                end;
                if #tmp > 0 then list = tmp; end;
            end;
            return list;
        end;

        local startStoryAction = function(silent)
            local apl = Config.APL;
            local stage = mfloor(tonumber(apl and apl.StoryStage) or 1);
            local diff = mfloor(tonumber(apl and apl.StoryDiff) or 1);
            return safeInvoke("Story", "Story (" .. stage .. " / D" .. diff .. ")", "map", silent, "start", stage, diff);
        end;

        local startDungeonSoloAction = function(silent)
            local dungeon = GetRemote("Dungeon");
            if not dungeon then return false, "Missing remote"; end;
            local ok, res = pcall(dungeon.InvokeServer, dungeon, "solo", nil);
            if ok then
                twait(0.25);
                return safeInvoke("Dungeon", "Dungeon Solo", "swords", silent, "begin");
            end;
            return ok, res;
        end;

        local startRaidAction = function(silent)
            local raid = GetRemote("Raid");
            if not raid then return false, "Missing remote"; end;
            local ok, res = pcall(raid.InvokeServer, raid, "create");
            if ok then
                twait(0.25);
                return safeInvoke("Raid", "Raid", "flame", silent, "start");
            end;
            return ok, res;
        end;

        local rollSummonAction = function(count, silent)
            local c = tonumber(count) or tonumber(Config.APL and Config.APL.RollCount) or 1;
            return safeInvoke("Roll", "Roll x" .. tostring(c), "dices", silent, c);
        end;

        local claimAllAction = function(silent)
            local claim = GetRemote("Claim");
            if not claim then return; end;
            local kinds = {"all", "daily", "bonus", "offline", "group"};
            for i = 1, #kinds do
                pcall(claim.InvokeServer, claim, kinds[i]);
            end;
            if not silent then
                notify("Rewards", "Claimed all available rewards!", "gift", 3);
            end;
        end;

        local redeemCodeAction = function(code, silent)
            local c = str.gsub(tostring(code or ""), "^%s*(.-)%s*$", "%1");
            if c == "" then return; end;
            return safeInvoke("Code", "Redeem (" .. c .. ")", "ticket", silent, c);
        end;

        local spendSkillAction = function(silent)
            local tree = tostring(Config.APL and Config.APL.SelectedSkillTree or "fighter");
            return safeInvoke("Skill", "Skill (" .. tree .. ")", "git-branch", silent, "spend", tree);
        end;

        local isAnyAutomation = function()
            local apl = Config.APL;
            if not apl then return false; end;
            return apl.AutoReady or apl.AutoSkills or apl.AutoRevive or apl.AutoStory
                or apl.AutoRoll or apl.AutoFusePets or apl.AutoSkillTree or apl.AutoClaim;
        end;

        local triggerRejoin = function()
            if rejoining or CoruTask.CoreDestroyed or not (Config.APL and Config.APL.AutoRejoin) then return; end;
            rejoining = true;
            local QueueOnTp = queue_on_teleport or queueonteleport or queue_on_tp or queueontp or (syn and syn.queue_on_teleport);
            if QueueOnTp then
                local okEnc, encoded = pcall(HttpService.JSONEncode, HttpService, Config);
                local cfgChunk = (okEnc and type(encoded) == "string")
                    and ("local _G2 = (getgenv and getgenv()) or _G; _G2.Configs = game:GetService(\"HttpService\"):JSONDecode(" .. str.format("%q", encoded) .. ");\n")
                    or "";
                local payload = "if not game:IsLoaded() then game.Loaded:Wait(); end;\n"
                    .. cfgChunk
                    .. "loadstring(game:HttpGet(\"https://raw.githubusercontent.com/RealTTJY/TTJYHub/refs/heads/main/APIs/Internal.lua\"))();";
                pcall(QueueOnTp, payload);
            end;
            pcall(function()
                TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, selff);
            end);
        end;

        local bindProtections = function()
            for i = 1, #Conns do Conns[i]:Disconnect(); end;
            tclear(Conns);
            tinsert(Conns, selff.Idled:Connect(function()
                if not CoruTask.CoreDestroyed and Config.APL and Config.APL.AntiAFK then
                    pcall(function()
                        VirtualUser:CaptureController();
                        VirtualUser:ClickButton2(Vector2.new());
                    end);
                end;
            end));
            tspawn(function()
                local promptGui = CoreGui:FindFirstChild("RobloxPromptGui");
                local promptOverlay = promptGui and promptGui:FindFirstChild("promptOverlay");
                if promptOverlay and not CoruTask.CoreDestroyed then
                    tinsert(Conns, promptOverlay.ChildAdded:Connect(function(child)
                        if child.Name == "ErrorPrompt" then triggerRejoin(); end;
                    end));
                end;
            end);
        end;

        CoruTask.New("APL-Automation", function()
            local lastStory, lastRoll, lastFuse, lastSkill, lastClaim, lastRevive = 0, 0, 0, 0, 0, 0;
            while true do
                if CoruTask.CoreDestroyed or not isAnyAutomation() then
                    CoruTask.Close("APL-Automation");
                    continue;
                end;
                local apl = Config.APL;
                local now = osclock();
                if apl.AutoReady then
                    safeFire("Ready");
                end;
                if apl.AutoSkills then
                    safeFire("Special");
                    safeFire("GearAbility");
                end;
                if apl.AutoRevive and (now - lastRevive) >= 2 then
                    lastRevive = now;
                    local rev = GetRemote("Revive");
                    if rev then pcall(rev.InvokeServer, rev); end;
                end;
                if apl.AutoStory and (now - lastStory) >= 2.5 then
                    lastStory = now;
                    local story = GetRemote("Story");
                    if story then
                        local ok, res = pcall(story.InvokeServer, story, "next");
                        if not ok or (type(res) == "table" and not res.ok) then
                            pcall(story.InvokeServer, story, "retry");
                        end;
                    end;
                end;
                if apl.AutoRoll and (now - lastRoll) >= 0.4 then
                    lastRoll = now;
                    rollSummonAction(nil, true);
                end;
                if apl.AutoFusePets and (now - lastFuse) >= 3 then
                    lastFuse = now;
                    safeInvoke("Pet", "Pet (fuse)", "paw-print", true, "fuse");
                end;
                if apl.AutoSkillTree and (now - lastSkill) >= 1.5 then
                    lastSkill = now;
                    spendSkillAction(true);
                end;
                if apl.AutoClaim and (now - lastClaim) >= 15 then
                    lastClaim = now;
                    claimAllAction(true);
                end;
                twait(0.35);
            end;
        end);

        Client:AddOnCleanup(function()
            for i = 1, #Conns do Conns[i]:Disconnect(); end;
            tclear(Conns);
        end);

        local onAutoToggle = function(state)
            if state then CoruTask.Handle("APL-Automation"); end;
        end;

        local AutoData = {
            Welcome = GG.WelcomeExport and GG.WelcomeExport() or {
                {type = "Paragraph", EN = "TTJY Studio - Anime Pixel Legends", EN2 = "GameId: 10774764208 | Automated modes, combat helpers, summon, upgrades & rewards.", TH1 = "TTJY Studio - Anime Pixel Legends", TH2 = "GameId: 10774764208 | ระบบฟาร์มโหมดต่างๆ ช่วยสู้ สุ่ม อัปเกรด และรับรางวัลอัตโนมัติ", VN1 = "TTJY Studio - Anime Pixel Legends", VN2 = "GameId: 10774764208 | Tự động farm các chế độ, hỗ trợ chiến đấu, triệu hồi, nâng cấp & nhận thưởng."};
            };
            Clients = Client.AutoData;
            Combat = {
                {Title = "Battle Controls", EN = "Battle Controls", TH1 = "ควบคุมการต่อสู้", VN1 = "Điều khiển chiến đấu", Open = true, dat = {
                    {type = "Toggle", EN = "Game Auto Battle", EN2 = "Toggle built-in game Auto Battle", TH1 = "เปิด Auto ตีของเกม", TH2 = "ส่งคำสั่ง Setting auto ของเกม", VN1 = "Tự động đánh của game", VN2 = "Bật/tắt chế độ Auto Battle có sẵn của game", Path = "GameAuto", Indicator = "Game Auto", Callback = function(state)
                        safeFire("Setting", "auto", state == true);
                    end};
                    {type = "Dropdown", EN = "Game Speed", EN2 = "Set battle speed multiplier", TH1 = "ความเร็วเกม", TH2 = "ปรับความเร็วในการต่อสู้", VN1 = "Tốc độ game", VN2 = "Chỉnh hệ số tốc độ chiến đấu", Values = getSpeedOptions(), Path = "GameSpeed", Callback = function(val)
                        local spd = tonumber(val) or tonumber(Config.APL and Config.APL.GameSpeed) or 1;
                        safeFire("Setting", "speed", spd);
                    end};
                    {type = "Toggle", EN = "Auto Ready", EN2 = "Automatically fire Ready remote in matches", TH1 = "กด Ready อัตโนมัติ", TH2 = "ยิงรีโมท Ready อัตโนมัติ", VN1 = "Tự động sẵn sàng", VN2 = "Tự động gửi lệnh Ready trong trận đấu", Path = "AutoReady", Indicator = "Auto Ready", Callback = onAutoToggle};
                    {type = "Toggle", EN = "Auto Special & Gear Skill", EN2 = "Spam Special & GearAbility remotes during combat", TH1 = "กดสกิล Special & Gear อัตโนมัติ", TH2 = "รัวสกิล Special และ GearAbility", VN1 = "Tự động dùng kỹ năng", VN2 = "Tự động spam kỹ năng Special & GearAbility khi chiến đấu", Path = "AutoSkills", Indicator = "Auto Skills", Callback = onAutoToggle};
                    {type = "Toggle", EN = "Auto Revive", EN2 = "Automatically invoke Revive when needed", TH1 = "ชุบชีวิตอัตโนมัติ", TH2 = "ยิงรีโมท Revive อัตโนมัติ", VN1 = "Tự động hồi sinh", VN2 = "Tự động gọi lệnh Revive khi cần", Path = "AutoRevive", Indicator = "Auto Revive", Callback = onAutoToggle};
                }};
                {Title = "Story Mode", EN = "Story Mode", TH1 = "โหมด Story", VN1 = "Chế độ Cốt truyện", Open = true, dat = {
                    {type = "Slider", EN = "Story Stage", EN2 = "Stage number (1 - " .. tostring((StoryMod and StoryMod.Count) or 65) .. ")", TH1 = "ด่าน Story", TH2 = "เลือกหมายเลขด่าน", VN1 = "Ải cốt truyện", VN2 = "Số thứ tự ải (1 - " .. tostring((StoryMod and StoryMod.Count) or 65) .. ")", Value = {Min = 1, Max = (StoryMod and StoryMod.Count) or 65, Step = 1}, Path = "StoryStage"};
                    {type = "Slider", EN = "Story Difficulty", EN2 = "Difficulty tier (1 - 4)", TH1 = "ระดับความยาก", TH2 = "เลือกระดับความยาก (1 - 4)", VN1 = "Độ khó", VN2 = "Cấp độ khó (1 - 4)", Value = {Min = 1, Max = 4, Step = 1}, Path = "StoryDiff"};
                    {type = "Toggle", EN = "Auto Story Retry / Next", EN2 = "Automatically retry or advance Story stages", TH1 = "ฟาร์ม Story อัตโนมัติ", TH2 = "กด Retry/Next อัตโนมัติ", VN1 = "Tự động đánh lại / qua ải", VN2 = "Tự động đánh lại hoặc chuyển ải cốt truyện tiếp theo", Path = "AutoStory", Indicator = "Auto Story", Callback = onAutoToggle};
                    {type = "Button", EN = "Start Selected Story", TH1 = "เข้าด่าน Story ที่เลือก", VN1 = "Bắt đầu ải đã chọn", Icon = "play", Justify = "Center", Color = "Blue", Flag = nil, Callback = function()
                        tspawn(startStoryAction, false);
                    end};
                    {type = "Button", EN = "Next Stage", TH1 = "ไปด่านถัดไป", VN1 = "Ải tiếp theo", Icon = "arrow-right", Justify = "Center", Color = "Green", Flag = nil, Callback = function()
                        tspawn(safeInvoke, "Story", "Story Next", "arrow-right", false, "next");
                    end};
                    {type = "Button", EN = "Retry Stage", TH1 = "เล่นด่านเดิมซ้ำ", VN1 = "Đánh lại ải", Icon = "rotate-ccw", Justify = "Center", Color = "Red", Flag = nil, Callback = function()
                        tspawn(safeInvoke, "Story", "Story Retry", "rotate-ccw", false, "retry");
                    end};
                }};
                {Title = "Dungeon, Raid & Bosses", EN = "Dungeon, Raid & Bosses", TH1 = "ดันเจี้ยน, เรด & บอส", VN1 = "Hầm ngục, Raid & Boss", Open = true, dat = {
                    {type = "Button", EN = "Start Solo Dungeon", TH1 = "ลงดันเจี้ยนเดี่ยว", VN1 = "Vào hầm ngục đơn", Icon = "swords", Justify = "Center", Color = "Blue", Flag = nil, Callback = function()
                        tspawn(startDungeonSoloAction, false);
                    end};
                    {type = "Button", EN = "Create & Start Raid", TH1 = "สร้างและเริ่ม Raid", VN1 = "Tạo & bắt đầu Raid", Icon = "flame", Justify = "Center", Color = "Red", Flag = nil, Callback = function()
                        tspawn(startRaidAction, false);
                    end};
                    {type = "Button", EN = "Start Boss Rush", TH1 = "เริ่ม Boss Rush", VN1 = "Bắt đầu Boss Rush", Icon = "skull", Justify = "Center", Color = "Blue", Flag = nil, Callback = function()
                        tspawn(safeInvoke, "Rush", "Boss Rush", "skull", false, "start");
                    end};
                    {type = "Button", EN = "Start Elemental Rush", TH1 = "เริ่ม Elemental Rush", VN1 = "Bắt đầu Elemental Rush", Icon = "sparkles", Justify = "Center", Color = "Blue", Flag = nil, Callback = function()
                        tspawn(safeInvoke, "Elem", "Elem Rush", "sparkles", false, "start");
                    end};
                    {type = "Button", EN = "Fight World Boss", TH1 = "ตี World Boss", VN1 = "Đánh World Boss", Icon = "crown", Justify = "Center", Color = "Red", Flag = nil, Callback = function()
                        tspawn(safeInvoke, "WorldBoss", "World Boss", "crown", false, "fight");
                    end};
                    {type = "Button", EN = "Fight Arena", TH1 = "ลง Arena", VN1 = "Đấu trường Arena", Icon = "trophy", Justify = "Center", Color = "Green", Flag = nil, Callback = function()
                        tspawn(safeInvoke, "Arena", "Arena", "trophy", false, "fight");
                    end};
                }};
            };
            Summon = {
                {Title = "Banner Summon", EN = "Banner Summon", TH1 = "สุ่มตู้ตัวละคร", VN1 = "Triệu hồi Banner", Open = true, dat = {
                    {type = "Dropdown", EN = "Roll Count", EN2 = "Summon 1x or 10x", TH1 = "จำนวนสุ่ม", TH2 = "เลือกว่าจะสุ่ม 1 หรือ 10 ครั้ง", VN1 = "Số lần quay", VN2 = "Chọn triệu hồi 1x hoặc 10x", Values = {"1", "10"}, Path = "RollCount"};
                    {type = "Toggle", EN = "Auto Summon", EN2 = "Continuously summon units", TH1 = "สุ่มตัวละครอัตโนมัติ", TH2 = "สุ่มตู้ตัวละครต่อเนื่อง", VN1 = "Tự động triệu hồi", VN2 = "Liên tục triệu hồi nhân vật", Path = "AutoRoll", Indicator = "Auto Roll", Callback = onAutoToggle};
                    {type = "Button", EN = "Roll Once", TH1 = "กดสุ่ม 1 รอบ", VN1 = "Quay 1 lần", Icon = "dices", Justify = "Center", Color = "Blue", Flag = nil, Callback = function()
                        tspawn(rollSummonAction, nil, false);
                    end};
                }};
                {Title = "Pets, Crests & Gear", EN = "Pets, Crests & Gear", TH1 = "สัตว์เลี้ยง, Crests & อุปกรณ์", VN1 = "Thú cưng, Huy hiệu & Trang bị", Open = true, dat = {
                    {type = "Toggle", EN = "Auto Fuse Pets", EN2 = "Automatically fuse duplicate pets", TH1 = "รวมสัตว์เลี้ยงอัตโนมัติ", TH2 = "ยิง Pet fuse อัตโนมัติ", VN1 = "Tự động ghép thú cưng", VN2 = "Tự động hợp nhất thú cưng trùng lặp", Path = "AutoFusePets", Indicator = "Auto Fuse", Callback = onAutoToggle};
                    {type = "Button", EN = "Fuse Pets Now", TH1 = "รวมสัตว์เลี้ยงทันที", VN1 = "Ghép thú cưng ngay", Icon = "paw-print", Justify = "Center", Color = "Green", Flag = nil, Callback = function()
                        tspawn(safeInvoke, "Pet", "Pet (fuse)", "paw-print", false, "fuse");
                    end};
                    {type = "Button", EN = "Roll Crest", TH1 = "สุ่ม Crest", VN1 = "Quay Huy hiệu", Icon = "shield", Justify = "Center", Color = "Blue", Flag = nil, Callback = function()
                        tspawn(safeInvoke, "Crest", "Crest (roll)", "shield", false, "roll");
                    end};
                    {type = "Button", EN = "Craft Gear", TH1 = "คราฟต์อุปกรณ์", VN1 = "Chế tạo trang bị", Icon = "hammer", Justify = "Center", Color = "Green", Flag = nil, Callback = function()
                        tspawn(safeInvoke, "Gear", "Gear (craft)", "hammer", false, "craft");
                    end};
                }};
                {Title = "Skill Tree", EN = "Skill Tree", TH1 = "สายสกิล (Skill Tree)", VN1 = "Bảng kỹ năng (Skill Tree)", Open = true, dat = {
                    {type = "Dropdown", EN = "Select Skill Tree", EN2 = "Choose which class skill tree to upgrade", TH1 = "เลือกสายสกิล", TH2 = "เลือกสายที่จะอัปแต้ม", VN1 = "Chọn nhánh kỹ năng", VN2 = "Chọn nhánh kỹ năng class để nâng cấp", Values = getSkillTrees(), Path = "SelectedSkillTree"};
                    {type = "Toggle", EN = "Auto Spend Skill Points", EN2 = "Automatically spend skill points in selected tree", TH1 = "อัปสกิลอัตโนมัติ", TH2 = "อัปแต้ม Skill Tree ที่เลือกอัตโนมัติ", VN1 = "Tự động cộng điểm kỹ năng", VN2 = "Tự động dùng điểm kỹ năng cho nhánh đã chọn", Path = "AutoSkillTree", Indicator = "Auto Skill", Callback = onAutoToggle};
                    {type = "Button", EN = "Spend Skill Point Once", TH1 = "อัปสกิล 1 แต้ม", VN1 = "Cộng 1 điểm kỹ năng", Icon = "git-branch", Justify = "Center", Color = "Green", Flag = nil, Callback = function()
                        tspawn(spendSkillAction, false);
                    end};
                }};
            };
            Rewards = {
                {Title = "Rewards & Codes", EN = "Rewards & Codes", TH1 = "รับรางวัล & โค้ด", VN1 = "Phần thưởng & Mã code", Open = true, dat = {
                    {type = "Toggle", EN = "Auto Claim Rewards", EN2 = "Periodically claim daily, bonus, offline & mission rewards", TH1 = "รับรางวัลอัตโนมัติ", TH2 = "เช็กและรับรางวัลต่างๆ อัตโนมัติ", VN1 = "Tự động nhận thưởng", VN2 = "Định kỳ nhận thưởng ngày, bonus, offline & nhiệm vụ", Path = "AutoClaim", Indicator = "Auto Claim", Callback = onAutoToggle};
                    {type = "Button", EN = "Claim All Now", TH1 = "รับรางวัลทั้งหมดทันที", VN1 = "Nhận tất cả ngay", Icon = "gift", Justify = "Center", Color = "Green", Flag = nil, Callback = function()
                        tspawn(claimAllAction, false);
                    end};
                    {type = "Button", EN = "Check Player Stats", TH1 = "เช็กสถานะตัวละคร", VN1 = "Xem chỉ số nhân vật", Icon = "info", Justify = "Center", Color = "Blue", Flag = nil, Callback = function()
                        local lv = tostring(selff:GetAttribute("Level") or 1);
                        local pw = tostring(selff:GetAttribute("Power") or 0);
                        notify("Player Stats", "Level: " .. lv .. " | Power: " .. pw, "user", 4);
                    end};
                    {type = "Input", EN = "Redeem Code", EN2 = "Enter code to redeem", TH1 = "ใส่โค้ดแลกของ", TH2 = "กรอกโค้ดแล้วกด Enter", VN1 = "Nhập mã code", VN2 = "Nhập mã code để đổi thưởng", Placeholder = "Enter code...", Path = "CodeInput", Callback = function(text)
                        if text and text ~= "" then
                            tspawn(redeemCodeAction, text, false);
                        end;
                    end};
                }};
                {Title = "Protection", EN = "Protection", TH1 = "ระบบป้องกัน", VN1 = "Bảo vệ", Open = true, dat = {
                    {type = "Toggle", EN = "Anti-AFK", EN2 = "Prevent idle kick after 20 minutes", TH1 = "กันหลุด AFK", TH2 = "ป้องกันโดนเตะเมื่อยืนนิ่งนานเกิน 20 นาที", VN1 = "Chống AFK", VN2 = "Ngăn bị kick do treo máy quá 20 phút", Path = "AntiAFK", Indicator = "Anti-AFK"};
                    {type = "Toggle", EN = "Auto Rejoin on Kick", EN2 = "Automatically rejoin & re-execute script if kicked", TH1 = "รีจอยอัตโนมัติเมื่อโดนเตะ", TH2 = "เข้าเกมใหม่และรันสคริปต์ให้อัตโนมัติ", VN1 = "Tự động vào lại khi bị kick", VN2 = "Tự động kết nối lại & chạy lại script nếu bị kick", Path = "AutoRejoin", Indicator = "Auto Rejoin"};
                }};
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

            Config.APL = Config.APL or {};
            if Config.APL.GameAuto == nil then Config.APL.GameAuto = false; end;
            if Config.APL.GameSpeed == nil then Config.APL.GameSpeed = getSpeedOptions()[1]; end;
            if Config.APL.AutoReady == nil then Config.APL.AutoReady = false; end;
            if Config.APL.AutoSkills == nil then Config.APL.AutoSkills = false; end;
            if Config.APL.AutoRevive == nil then Config.APL.AutoRevive = false; end;
            if Config.APL.StoryStage == nil then Config.APL.StoryStage = 1; end;
            if Config.APL.StoryDiff == nil then Config.APL.StoryDiff = 1; end;
            if Config.APL.AutoStory == nil then Config.APL.AutoStory = false; end;
            if Config.APL.RollCount == nil then Config.APL.RollCount = "1"; end;
            if Config.APL.AutoRoll == nil then Config.APL.AutoRoll = false; end;
            if Config.APL.AutoFusePets == nil then Config.APL.AutoFusePets = false; end;
            if Config.APL.SelectedSkillTree == nil then Config.APL.SelectedSkillTree = getSkillTrees()[1]; end;
            if Config.APL.AutoSkillTree == nil then Config.APL.AutoSkillTree = false; end;
            if Config.APL.AutoClaim == nil then Config.APL.AutoClaim = false; end;
            if Config.APL.CodeInput == nil then Config.APL.CodeInput = ""; end;
            if Config.APL.AntiAFK == nil then Config.APL.AntiAFK = true; end;
            if Config.APL.AutoRejoin == nil then Config.APL.AutoRejoin = true; end;

            Client:InitConfig();
        end;

        local LSecureUI = function()
            Windy = WindyLib(); GG.Windy = Windy;
            Windy:SetAttachRoot(Config);

            Window = Windy:CreateWindow({
                Title = "Anime Pixel Legends";
                Author = "-# TTJYStudioERA@10774764208#1.0 #-";
                Folder = "TTJYStudio";
                Size = UDim2.new(0, 620, 0, 480);
                MinSize = Vector2.new(560, 350);
                MaxSize = Vector2.new(880, 620);
                SideBarWidth = 200;
                Topbar = {Height = 52, ButtonsType = "Mac"};
                User = {Enabled = true, Anonymous = Config.UI.WatermarkRecordMode, Callback = emptyfunction};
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
                VMain = Window:Section({Title = "Main", Icon = "sparkles", Opened = true});
                LastDiv = Window:Divider();
                VSettings = Window:Section({Title = "Settings", Icon = "layers", Opened = false});
            };

            local VClients = {
                Client = Tabs.VClients:Tab({Title = "Client", Icon = "user"});
            };

            local VMain = {
                Combat = Tabs.VMain:Tab({Title = "Combat & Modes", Icon = "swords"});
                Summon = Tabs.VMain:Tab({Title = "Summon & Units", Icon = "dices"});
                Rewards = Tabs.VMain:Tab({Title = "Rewards & Misc", Icon = "gift"});
            };

            local VSettings = {
                CoreBHVR = Tabs.VSettings:Tab({Title = "Core Settings", Icon = "settings", IconColor = Color3.fromHex("#ff003c")});
                UIBHVR = Tabs.VSettings:Tab({Title = "UI Settings", Icon = "settings", IconColor = Color3.fromHex("#00ff00")});
                WebhookBHVR = Tabs.VSettings:Tab({Title = "Webhook Settings", Icon = "settings", IconColor = Color3.fromHex("#8400ff")});
            };

            Windy:CreateComponent(Tabs.Welcome, AutoData.Welcome);
            Windy:CreateComponent(VClients.Client, AutoData.Clients, "Client");
            for i = 1, #AutoData.Combat do Windy:CreateGroupComponent(VMain.Combat, {AutoData.Combat[i]}, "APL"); end;
            for i = 1, #AutoData.Summon do Windy:CreateGroupComponent(VMain.Summon, {AutoData.Summon[i]}, "APL"); end;
            for i = 1, #AutoData.Rewards do Windy:CreateGroupComponent(VMain.Rewards, {AutoData.Rewards[i]}, "APL"); end;
            Windy:CreateGroupComponent(VSettings.CoreBHVR, {AutoData.Core[1]}, "Core");
            Windy:CreateGroupComponent(VSettings.CoreBHVR, {AutoData.Core[2]});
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
            bindProtections();
            if isAnyAutomation() then
                CoruTask.Handle("APL-Automation");
            end;
            if GG.LoadingSignal then
                GG.LoadingSignal:Fire(100);
            end;
        end;

        GG.LSecureLoad = LSecureLoad;
        return LSecureLoad;
    end;
};
