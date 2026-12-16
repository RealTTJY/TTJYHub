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
local Instancen = Instance.new;
local V3 = Vector3.new;
local CF = CFrame.new;
local fromRGB = Color3.fromRGB;

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local Workspace = game:GetService("Workspace");

local GetChildren = game.GetChildren;
local WaitForChild = game.WaitForChild;
local FindFirstChild = game.FindFirstChild;
local PropChangeSignal = game.GetPropertyChangedSignal;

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

return {
    Version = "TTJYStudioERA@5527989791#1.0";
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

        local VoidPart = Instancen("Part");
        VoidPart.Anchored = true;
        VoidPart.CanCollide = false;
        VoidPart.Transparency = 1;
        VoidPart.Size = V3(1, 1, 1);

        local VEC2 = V3(2, 2, 2);
        local VEC10 = V3(10, 10, 10);
        local RED = fromRGB(255, 0, 0);
        local GREEN = fromRGB(0, 255, 0);
        local YELLOW = fromRGB(255, 255, 0);
        local WHITE = fromRGB(255, 255, 255);

        local NodeColors = {
            Items = WHITE;
            Monster = RED;
        };

        local Chapter = if PlaceId == 15996404472 or PlaceId == 15996407335 then "B1C1"
            elseif PlaceId == 15996410294 or PlaceId == 15996411979 or PlaceId == 15996413469 then "B1C2"
            elseif PlaceId == 15996414738 or PlaceId == 15996416081 or PlaceId == 15996417416 then "B1C3"
            elseif PlaceId == 15989427413 then "Lobby"
            else nil;

        local COMPLETE_TPS = {
            [15996404472] = {CF(3507, 37.65, -1539.45)};
            [15996407335] = {CF(1274.95, 199.54, -2537.93)};
            [15996410294] = {CF(79, 58, -1629)};
            [15996411979] = {CF(235.17, 101.94, -590)};
            [15996413469] = {CF(829.97, 72.49, -353.46)};
            [15996414738] = {CF(2411.93, -23.03, 2300)};
            [15996416081] = {CF(-300, 93, -540)};
            [15996417416] = {CF(255, 17, -315), 5, CF(430, 17, -844)};
        };

        local itemConns = {};
        local clearItemConns = function()
            for i = 1, #itemConns do
                local conn = itemConns[i];
                if conn and conn.Connected then conn:Disconnect(); end;
            end;
            tclear(itemConns);
        end;

        local Tp = function(cf, waitSec)
            local root = Client.Root;
            if not (root and root.Parent and cf) then return false; end;
            root.AssemblyLinearVelocity = Vector3.zero;
            root.CFrame = cf;
            if waitSec and waitSec > 0 then twait(waitSec); end;
            return true;
        end;

        local ApplyNoRender = function(state)
            RunService:Set3dRenderingEnabled(not state);
            local cam = Workspace.CurrentCamera;
            if cam then
                cam.CameraSubject = state and VoidPart or Client.Hum;
            end;
        end;

        local Functions = {};
        Functions.AutoCompleteBook1 = function()
            local route = COMPLETE_TPS[PlaceId];
            if not route then return; end;
            for i = 1, #route do
                local step = route[i];
                if typeof(step) == "CFrame" then
                    Tp(step);
                elseif type(step) == "number" then
                    twait(step);
                end;
            end;
        end;

        Functions.ESPMonsterBook1 = function(state)
            if not state then return ESP.Visible("Monster", false); end;
            local GameAI = FindFirstChild(Workspace, "GameAI");
            local GameAI2 = FindFirstChild(Workspace, "GameAI2");
            if GameAI then
                local chs = GetChildren(GameAI);
                for i = 1, #chs do
                    local v = chs[i];
                    if v.Parent then
                        ESP.ESP("Monster", v, {Color = RED, Size = VEC10, Text = v.Name});
                    end;
                end;
            end;
            if GameAI2 then
                local chs = GetChildren(GameAI2);
                for i = 1, #chs do
                    local v = chs[i];
                    if v.Parent and v.ClassName == "Model" then
                        ESP.ESP("Monster", v, {Color = RED, Size = VEC10, Text = v.Name});
                    end;
                end;
            end;
            if not GameAI and not GameAI2 then
                local chs = GetChildren(Workspace);
                for i = 1, #chs do
                    local v = chs[i];
                    if v.Parent and v.ClassName == "Model" and str.find(v.Name, "AI") and FindFirstChild(v, "AI") then
                        ESP.ESP("Monster", v, {Color = RED, Size = VEC10, Text = v.Name});
                    end;
                end;
            end;
            ESP.Visible("Monster", true);
        end;

        Functions.ESPItemsBook1 = function(state)
            clearItemConns();
            if not state then return ESP.Visible("Items", false); end;

            local Givers = FindFirstChild(Workspace, "Givers");
            if Givers then
                local chs = GetChildren(Givers);
                for i = 1, #chs do
                    local v = chs[i];
                    if v.Parent and v.ClassName == "Model" then
                        ESP.ESP("Items", v, {Color = WHITE, Size = VEC2, Text = v.Name});
                    end;
                end;
            end;

            if Chapter == "B1C2" or PlaceId == 6682164423 or PlaceId == 6688734395 then
                local chs = GetChildren(Workspace);
                for i = 1, #chs do
                    local v = chs[i];
                    if v.Parent and v.ClassName == "Model" and (v.Name == "Key1" or v.Name == "Butterfly" or FindFirstChild(v, "ProxPart")) then
                        ESP.ESP("Items", v, {Color = WHITE, Size = VEC2, Text = v.Name});
                    end;
                end;
            elseif PlaceId == 6472459099 or PlaceId == 6688734180 then
                local chs = GetChildren(Workspace);
                for i = 1, #chs do
                    local v = chs[i];
                    if v.Parent and (v.Name == "Butterfly" or v.Name == "Crowbar" or v.Name == "Blade") then
                        ESP.ESP("Items", v, {Color = WHITE, Size = VEC2, Text = v.Name});
                    end;
                end;
                local offerItem = FindFirstChild(Workspace, "OfferItem");
                local sword = offerItem and FindFirstChild(offerItem, "Sword");
                if sword then
                    ESP.ESP("Items", sword, {Color = GREEN, Size = VEC2, Text = "Place sword here"});
                end;
            elseif PlaceId == 6682163754 or PlaceId == 6688734313 then
                local bellFolder = FindFirstChild(Workspace, "BellFolder");
                if bellFolder then
                    local chs = GetChildren(bellFolder);
                    for i = 1, #chs do
                        local v = chs[i];
                        local prox = v.Parent and FindFirstChild(v, "ProximityPrompt");
                        if prox then
                            local espObj = ESP.ESP("Items", v, {
                                Color = prox.Enabled and YELLOW or GREEN;
                                Size = VEC2;
                                Text = v.Name;
                            });
                            if espObj and espObj.UpdateColor then
                                tinsert(itemConns, PropChangeSignal(prox, "Enabled"):Connect(function()
                                    if espObj.Alive and espObj.UpdateColor then
                                        espObj.UpdateColor(prox.Enabled and YELLOW or GREEN);
                                    end;
                                end));
                            end;
                        end;
                    end;
                end;
            elseif PlaceId == 7251865082 or PlaceId == 7265396387 then
                local chs = GetChildren(Workspace);
                for i = 1, #chs do
                    local v = chs[i];
                    if v.Parent then
                        local proxPart = FindFirstChild(v, "ProxPart");
                        if proxPart then
                            local pp = FindFirstChild(proxPart, "ProximityPrompt");
                            ESP.ESP("Items", proxPart, {Color = WHITE, Size = VEC2, Text = (pp and pp.ObjectText) or v.Name});
                        else
                            local m1 = FindFirstChild(v, "Model");
                            local m2 = m1 and FindFirstChild(m1, "Model");
                            local nestedProx = m2 and FindFirstChild(m2, "ProxPart", true);
                            if nestedProx then
                                local pp = FindFirstChild(nestedProx, "ProximityPrompt");
                                ESP.ESP("Items", nestedProx, {Color = WHITE, Size = VEC2, Text = (pp and pp.ObjectText) or v.Name});
                            end;
                        end;
                    end;
                end;
            elseif PlaceId == 7251866503 or PlaceId == 7265396805 then
                local butterflies = FindFirstChild(Workspace, "Butterflies");
                if butterflies then
                    local chs = GetChildren(butterflies);
                    for i = 1, #chs do
                        local v = chs[i];
                        if v.Parent then
                            ESP.ESP("Items", v, {Color = WHITE, Size = VEC2, Text = v.Name});
                        end;
                    end;
                end;
            elseif PlaceId == 7251867155 or PlaceId == 7265397072 then
                local chs = GetChildren(Workspace);
                for i = 1, #chs do
                    local v = chs[i];
                    if v.Parent and v.ClassName == "Model" then
                        local spirit = v.Name == "Model" and FindFirstChild(v, "Spirit");
                        local spiritProx = spirit and FindFirstChild(spirit, "ProxPart");
                        if spiritProx then
                            ESP.ESP("Items", spiritProx, {Color = WHITE, Size = VEC2, Text = "Butterfly"});
                        elseif v.Name == "Key" then
                            ESP.ESP("Items", v, {Color = WHITE, Size = VEC2, Text = v.Name});
                        end;
                    end;
                end;
                local gameInfo = FindFirstChild(Workspace, "GameInfo");
                local puzzleItems = gameInfo and FindFirstChild(gameInfo, "PuzzleItems");
                if puzzleItems then
                    local chs2 = GetChildren(puzzleItems);
                    for i = 1, #chs2 do
                        local v = chs2[i];
                        local prox = v.Parent and FindFirstChild(v, "ProximityPrompt");
                        if prox then
                            local espObj = ESP.ESP("Items", v, {
                                Color = prox.Enabled and YELLOW or GREEN;
                                Size = VEC2;
                                Text = "Cursed Item";
                            });
                            if espObj and espObj.UpdateColor then
                                tinsert(itemConns, PropChangeSignal(prox, "Enabled"):Connect(function()
                                    if espObj.Alive and espObj.UpdateColor then
                                        espObj.UpdateColor(prox.Enabled and YELLOW or GREEN);
                                    end;
                                end));
                            end;
                        end;
                    end;
                end;
            elseif PlaceId == 7251867574 or PlaceId == 7265397848 then
                local gameHearts = FindFirstChild(Workspace, "GameHearts");
                if gameHearts then
                    local chs = GetChildren(gameHearts);
                    for i = 1, #chs do
                        local v = chs[i];
                        local hps = v.Parent and FindFirstChild(v, "Health");
                        if hps then
                            local espObj = ESP.ESP("Items", v, {
                                Color = hps.Value > 0 and YELLOW or GREEN;
                                Size = VEC2;
                                Text = v.Name;
                            });
                            if espObj and espObj.UpdateColor then
                                tinsert(itemConns, PropChangeSignal(hps, "Value"):Connect(function()
                                    if espObj.Alive and espObj.UpdateColor then
                                        espObj.UpdateColor(hps.Value > 0 and YELLOW or GREEN);
                                    end;
                                end));
                            end;
                        end;
                    end;
                end;
            end;

            ESP.Visible("Items", true);
        end;

        Client:AddOnCharacter(function(_, char)
            if PlaceId == 15989427413 then
                tspawn(function()
                    local af = FindFirstChild(char, "AntiFly") or WaitForChild(char, "AntiFly", 10);
                    if af then af.Enabled = false; end;
                end);
            end;
            if Config.Client and Config.Client.NoRender then
                ApplyNoRender(true);
            end;
        end);

        Client:AddOnCleanup(function()
            clearItemConns();
            ApplyNoRender(false);
            ESP.Cleanup();
        end);

        local baseClient = Client.AutoData;
        local ClientTabData = {
            {type = "Toggle", EN = "No Render", EN2 = "Disable 3D rendering to boost FPS while AFK.", TH1 = "ปิดการ Render", TH2 = "ปิดการเรนเดอร์ 3D เพื่อเพิ่ม FPS ระหว่างฟาร์ม", VN1 = "Tắt kết xuất 3D", VN2 = "Tắt hiển thị 3D để tăng FPS khi treo máy.", Bindable = "+", Path = "NoRender", Indicator = "No Render", Callback = function(state)
                ApplyNoRender(state);
            end};
            {type = "Space"};
            {type = "Toggle", EN = baseClient[1].EN, EN2 = baseClient[1].EN2, TH1 = baseClient[1].TH1, TH2 = baseClient[1].TH2, VN1 = "Bản đồ sáng", VN2 = "Làm bản đồ sáng hơn để dễ quan sát.", Bindable = "+", Path = baseClient[1].Path, Indicator = "Full Bright", Callback = baseClient[1].Callback};
            {type = "Toggle", EN = baseClient[2].EN, EN2 = baseClient[2].EN2, TH1 = baseClient[2].TH1, TH2 = baseClient[2].TH2, VN1 = "Tương tác tức thì", VN2 = "Giảm thời gian giữ phím cho ProximityPrompt.", Bindable = "+", Path = baseClient[2].Path, Indicator = "Instant Prompt"};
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

        local ChapterData = {
            {type = "Button", EN = "Auto Complete Game", EN2 = "Teleport to the end of the game.", TH1 = "ออโต้จบเกม", TH2 = "วาปไปที่ด่านสุดท้ายของเกม", VN1 = "Tự động hoàn thành", VN2 = "Dịch chuyển thẳng đến cuối màn chơi.", Callback = Functions.AutoCompleteBook1};
            {type = "Space"};
            {type = "Toggle", EN = "ESP Items", EN2 = "Show item's box & name.", TH1 = "ESP ไอเทม", TH2 = "มองเห็นไอเทม", VN1 = "ESP Vật phẩm", VN2 = "Hiển thị khung và tên vật phẩm.", Bindable = "+", Path = "ESPItems", Indicator = "ESP Items", Callback = Functions.ESPItemsBook1};
            {type = "Toggle", EN = "ESP Monsters", EN2 = "Show monster's hitbox & name.", TH1 = "ESP ผี", TH2 = "มองเห็นผี", VN1 = "ESP Quái vật", VN2 = "Hiển thị hitbox và tên quái vật.", Bindable = "+", Path = "ESPMonsters", Indicator = "ESP Monsters", Callback = Functions.ESPMonsterBook1};
        };

        local AutoData = {
            Welcome = GG.WelcomeExport();
            Clients = ClientTabData;
            Information = {
                {type = "Paragraph", Title = "Information", EN = "Information", TH1 = "ข้อมูล", VN1 = "Thông tin", Desc = "The Mimic Classic is running on the OptPatch architecture for smoother and safer execution. Join a chapter (Book 1 Chapter 1 - 3) to unlock chapter features."};
            };
            Chapter = ChapterData;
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
                {Title = "Items",   EN = "Items",    TH1 = "ไอเทม", VN1 = "Vật phẩm", Class = "Items",   Pointer = "ESP", TextPath = "Items/ShowText",   SizePath = "Items/TextSize",   ScalePath = "Items/TextScale",   ColorPath = "Items/TextColor",   DefaultColor = NodeColors.Items,   Open = true};
                {Title = "Monster", EN = "Monsters", TH1 = "ผี",     VN1 = "Quái vật", Class = "Monster", Pointer = "ESP", TextPath = "Monster/ShowText", SizePath = "Monster/TextSize", ScalePath = "Monster/TextScale", ColorPath = "Monster/TextColor", DefaultColor = NodeColors.Monster, Open = false};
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
            if Config.Client.NoRender == nil then Config.Client.NoRender = false; end;

            if Chapter and Chapter ~= "Lobby" then
                Config[Chapter] = Config[Chapter] or {};
                if Config[Chapter].ESPItems == nil then Config[Chapter].ESPItems = false; end;
                if Config[Chapter].ESPMonsters == nil then Config[Chapter].ESPMonsters = false; end;
            end;

            Config.ESP = Config.ESP or {};
            if Config.ESP.Mode == nil then Config.ESP.Mode = (Config.Loader and Config.Loader.ESPMode) or "Box"; end;
            ESP:InitConfig(AutoData.ESPCustom);
            ESP.Method(Config.ESP.Mode);
        end;

        local LSecureUI = function()
            Windy = WindyLib(); GG.Windy = Windy;
            Windy:SetAttachRoot(Config);

            Window = Windy:CreateWindow({
                Title = "The Mimic Classic";
                Author = "-# TTJYStudioERA@5527989791#1.0 #-";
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

            local isChapter = Chapter and Chapter ~= "Lobby";
            local Tabs = {
                Welcome = Window:Tab({Title = "Welcome", Icon = "smile"});
                VClients = Window:Section({Title = "Players", Icon = "layers", Opened = false});
                VMain = Window:Section({Title = isChapter and Chapter or "The Mimic Classic", Icon = "layers", Opened = true});
                LastDiv = Window:Divider();
                VSettings = Window:Section({Title = "Settings", Icon = "layers", Opened = false});
            };

            local VClients = {
                Client = Tabs.VClients:Tab({Title = "Client", Icon = "user"});
            };

            local MainTab = isChapter
                and Tabs.VMain:Tab({Title = "Main", Icon = "book-open"})
                or Tabs.VMain:Tab({Title = "Information", Icon = "star"});

            local VSettings = {
                CoreBHVR = Tabs.VSettings:Tab({Title = "Core Settings", Icon = "settings", IconColor = Color3.fromHex("#ff003c")});
                ESPBHVR = Tabs.VSettings:Tab({Title = "ESP Settings", Icon = "settings", IconColor = Color3.fromHex("#001aff")});
                UIBHVR = Tabs.VSettings:Tab({Title = "UI Settings", Icon = "settings", IconColor = Color3.fromHex("#00ff00")});
            };

            Windy:CreateComponent(Tabs.Welcome, AutoData.Welcome);
            Windy:CreateComponent(VClients.Client, AutoData.Clients, "Client");
            if isChapter then
                Windy:CreateComponent(MainTab, AutoData.Chapter, Chapter);
            else
                Windy:CreateComponent(MainTab, AutoData.Information);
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
                if not oldWin.Destroyed and oldWin.Destroy then
                    oldWin:Destroy();
                end;
            end;
            LSecureConfig(); LSecureUI();
            if SetStreamerMode then SetStreamerMode(Config.Core.StreamerMode); end;
            Client:Start(Windy);
            if Config.Client.NoRender then
                ApplyNoRender(true);
            end;
            if Chapter and Chapter ~= "Lobby" and Config[Chapter] then
                if Config[Chapter].ESPItems then Functions.ESPItemsBook1(true); end;
                if Config[Chapter].ESPMonsters then Functions.ESPMonsterBook1(true); end;
            end;

            if GG.LoadingSignal then
                GG.LoadingSignal:Fire(100);
            end;
        end;

        GG.LSecureLoad = LSecureLoad;
        return LSecureLoad;
    end;
};