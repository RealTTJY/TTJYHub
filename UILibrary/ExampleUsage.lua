local GG = (getgenv and getgenv()) or _G or shared;
if GG then
    GG.GG = GG;
    GG.LoaderSettings = GG.LoaderSettings or { BadNetwork = false, AllowCache = true };
    GG.Configs = GG.Configs or {};
end;

local Configs = GG and GG.Configs or {};
Configs.AutoFarm = Configs.AutoFarm or {
    Enabled = true,
    KillAura = false,
    HoldAction = false,
    WalkSpeed = 50,
    TargetMode = "Nearest",
    CustomTag = "TTJY",
    Accent = Color3.fromHex("#ff003c"),
};
Configs.DynamicTest = Configs.DynamicTest or {
    ESP = true,
    Range = 85,
    Target = "Players",
};

local FOLBASE = "TTJYStudio/";
local LoaderSettings = GG and GG.LoaderSettings or { BadNetwork = false, AllowCache = true };
local selff = game:GetService("Players").LocalPlayer;
local check = false;
if isfolder and makefolder and not isfolder(FOLBASE) then
    makefolder(FOLBASE);
end;

GG.LoadWithVersion = (GG and GG.LoadWithVersion) or LoadWithVersion or function(srcName, fileName, selectversion)
    local cacheFile = FOLBASE..fileName;
    if LoaderSettings.AllowCache then
        if isfile(cacheFile) then
            local success, func = pcall(function()
                return loadstring(readfile(cacheFile))();
            end); if success then
                if func and typeof(func) == 'table' then
                    if func.Version == selectversion then
                        if check then return true; end;
                        return func.Function;
                    end;
                end;
            end;
        end;
    end;

    if check then return false; end;
    local source = game:HttpGet(srcName);
    local success, func = pcall(function()
        return loadstring(source);
    end); if success then
        if typeof(func) == 'function' then
            local executed, loadc = pcall(function()
                return func();
            end); if executed then
                if loadc.Version == selectversion then
                    if LoaderSettings.AllowCache then
                        writefile(cacheFile, source);
                    end; return loadc.Function;
                end; return selff:Kick("TTJY_VCache1"), wait(9e9);
            end; return selff:Kick("TTJY_VCache3"), wait(9e9);
        elseif type(func) == 'string' then
            return selff:Kick("TTJY_VCache2"), wait(9e9);
        end;
    end;
end;

local WindFactory = (type(Windy) == "function" and Windy)
    or (GG and type(GG.Windy) == "function" and GG.Windy)
    or (loadfile and isfile and isfile("Wind.lua") and loadfile("Wind.lua"))
    or loadstring(game:HttpGet("https://github.com/RealTTJY/TTJYHub/raw/refs/heads/main/UILibrary/Windy.lua"))();

local WindyLib = WindFactory and WindFactory() or Windy;
local function T(en, th)
    return (WindyLib:GetLanguage() == "th") and th or en;
end;

WindyLib:AddTheme({
    Name = "TTJYNeon",
    Accent = WindyLib:Gradient({
        ["0"] = { Color = Color3.fromHex("#00c6ff"), Transparency = 0 },
        ["100"] = { Color = Color3.fromHex("#0072ff"), Transparency = 0 },
    }, { Rotation = 90 }),
    Background = WindyLib:Gradient({
        ["0"] = { Color = Color3.fromHex("#0b0f19"), Transparency = 0.08 },
        ["100"] = { Color = Color3.fromHex("#111a2e"), Transparency = 0.05 },
    }, { Rotation = 45 }),
    Outline = Color3.fromHex("#00c6ff"),
    Text = Color3.fromHex("#ffffff"),
    Placeholder = Color3.fromHex("#8899b8"),
    Button = Color3.fromHex("#0072ff"),
    Icon = Color3.fromHex("#00c6ff"),
});

WindyLib:Localization({
    Enabled = true,
    Prefix = "loc:",
    DefaultLanguage = "en",
    Translations = {
        en = {
            welcome_title = "TTJY Studio - 3-Tab Test Suite",
            welcome_desc = "Tests AttachC -> GG.Configs sync, CreateDynamic/CreateGroupComponent, live EN/TH switching, Watermark, Indicator HUD, and root .json Save/Load.",
        },
        th = {
            welcome_title = "TTJY Studio - ชุดทดสอบ 3 แท็บ",
            welcome_desc = "ทดสอบ AttachC -> GG.Configs, CreateDynamic/CreateGroupComponent, สลับภาษาไทย/อังกฤษทันที, ลายน้ำ, Indicator HUD และการบันทึก/โหลดไฟล์ .json",
        },
    },
});

local Window = WindyLib:CreateWindow({
    Title = "TTJY Studio",
    Author = { en = "Windy Test v" .. WindyLib.Version, th = "ทดสอบ Windy v" .. WindyLib.Version },
    Icon = "sparkles",
    Folder = "TTJY_Showcase",
    Size = UDim2.new(0, 620, 0, 480),
    MinSize = Vector2.new(560, 350),
    MaxSize = Vector2.new(880, 620),
    SideBarWidth = 200,
    Topbar = {
        Height = 52,
        ButtonsType = "Mac",
    },
    User = {
        Enabled = true,
        Anonymous = false,
        Callback = function()
            WindyLib:Notify({
                Title = T("User Profile", "โปรไฟล์ผู้ใช้"),
                Content = T("Clicked sidebar user card.", "คลิกการ์ดโปรไฟล์ผู้ใช้แล้ว"),
                Icon = "user",
                Duration = 3,
            });
        end,
    },
    Theme = "Dark",
    Transparent = false,
    NewElements = true,
    HideSearchBar = false,
    ScrollBarEnabled = true,
    HidePanelBackground = false,
    AutoScale = true,
    Resizable = true,
    ToggleKey = Enum.KeyCode.RightControl,
    OpenButton = {
        Title = "TTJY Studio",
        Icon = "sparkles",
        Enabled = true,
        Draggable = true,
        OnlyMobile = false,
        CornerRadius = UDim.new(1, 0),
        StrokeThickness = 2,
        Color = ColorSequence.new(Color3.fromHex("#ff003c"), Color3.fromHex("#800000")),
    },
});

if not Window then
    return;
end;

local VersionTag = Window:Tag({
    Title = "v" .. WindyLib.Version,
    Icon = "tag",
    Color = Color3.fromHex("#ff003c"),
    Radius = 999,
});

local StatusTag = Window:Tag({
    Title = T("Active", "ทำงานอยู่"),
    Icon = "zap",
    Color = WindyLib:Gradient({
        ["0"] = { Color = Color3.fromHex("#00ff87"), Transparency = 0 },
        ["100"] = { Color = Color3.fromHex("#60efff"), Transparency = 0 },
    }, { Rotation = 45 }),
});

Window:SetConfigName("default");

local AttachTab = Window:Tab({
    EN = "AttachC & Farm",
    EN2 = "Direct { AttachC = 'AutoFarm/...' } components + Indicator HUD + Bindables",
    TH1 = "ทดสอบ AttachC",
    TH2 = "ทดสอบ { AttachC = 'AutoFarm/...' } ซิงค์ GG.Configs, HUD และปุ่มลัด",
    Icon = "cpu",
    IconColor = Color3.fromHex("#ff003c"),
    IconShape = "Square",
    ShowTabTitle = true,
});

local DynamicSection = Window:Section({
    EN = "Dynamic & Visuals",
    TH1 = "ไดนามิกและ 3 มิติ",
    Icon = "layers",
    Opened = true,
});

local DynamicTab = DynamicSection:Tab({
    EN = "Dynamic & 3D",
    EN2 = "CreateDynamic, CreateGroupComponent, RECall Dropdowns, and 3D Viewport",
    TH1 = "ไดนามิกและ 3D",
    TH2 = "ทดสอบ CreateDynamic, CreateGroupComponent, RECall และมุมมอง 3 มิติ",
    Icon = "box",
    ShowTabTitle = true,
});

local SystemTab = DynamicSection:Tab({
    EN = "System & Config",
    EN2 = "Live Thai/English, Light/Dark themes, Watermark, Indicator HUD, and root Save/Load",
    TH1 = "ระบบและคอนฟิก",
    TH2 = "สลับภาษาไทยทันที ธีมสว่าง/มืด ลายน้ำ HUD และบันทึก/โหลดคอนฟิก",
    Icon = "settings",
    ShowTabTitle = true,
});

AttachTab:Paragraph({
    Title = "loc:welcome_title",
    Desc = "loc:welcome_desc",
    Image = "TTJYStudio",
    ImageSize = 36,
    Flag = nil,
});

AttachTab:Space();

AttachTab:Toggle({
    EN = "Auto Farm",
    EN2 = "Bound directly via AttachC = 'AutoFarm/Enabled'",
    TH1 = "ฟาร์มอัตโนมัติ (Auto Farm)",
    TH2 = "ซิงค์ตรงกับ GG.Configs.AutoFarm.Enabled ผ่าน AttachC",
    Icon = "play",
    Bindable = "F",
    Indicator = "AutoFarm",
    AttachC = "AutoFarm/Enabled",
    Flag = "AutoFarm_Enabled",
});

AttachTab:Toggle({
    EN = "Kill Aura",
    EN2 = "Bound via AttachC = 'AutoFarm/KillAura' + Indicator HUD",
    TH1 = "โจมตีอัตโนมัติ (Kill Aura)",
    TH2 = "ซิงค์กับ GG.Configs.AutoFarm.KillAura และแสดงบน HUD",
    Icon = "swords",
    Bindable = "R",
    Indicator = "KillAura",
    AttachC = "AutoFarm/KillAura",
    Flag = "AutoFarm_KillAura",
});

AttachTab:Toggle({
    EN = "Hold Action (++)",
    EN2 = "Global bindable key (UI.GlobalBinds) synced to GG.Configs.AutoFarm.HoldAction",
    TH1 = "ปุ่มกดค้างส่วนกลาง (++)",
    TH2 = "ผูกคีย์ลง GlobalBinds พร้อมซิงค์กับ GG.Configs.AutoFarm.HoldAction",
    Icon = "command",
    Bindable = "++",
    BindToGlobal = "Showcase_GlobalHold",
    AttachC = "AutoFarm/HoldAction",
    Flag = "AutoFarm_HoldAction",
});

AttachTab:Slider({
    EN = "WalkSpeed (From GG.Configs)",
    EN2 = "No Default passed — reads initial 50 from GG.Configs.AutoFarm.WalkSpeed",
    TH1 = "ความเร็วการเดิน (จาก GG.Configs)",
    TH2 = "ไม่ระบุ Default — โหลดค่า 50 จาก GG.Configs.AutoFarm.WalkSpeed อัตโนมัติ",
    Value = { Min = 16, Max = 200 },
    Step = 1,
    IsTextbox = true,
    IsTooltip = true,
    AttachC = "AutoFarm/WalkSpeed",
    Flag = "AutoFarm_WalkSpeed",
});

AttachTab:Dropdown({
    EN = "Target Mode",
    EN2 = "Initial 'Nearest' read from GG.Configs.AutoFarm.TargetMode",
    TH1 = "โหมดเป้าหมาย",
    TH2 = "อ่านค่าเริ่มต้นจาก GG.Configs.AutoFarm.TargetMode อัตโนมัติ",
    SearchBarEnabled = true,
    Values = { "Nearest", "Lowest HP", "Boss Only" },
    AttachC = "AutoFarm/TargetMode",
    Flag = "AutoFarm_TargetMode",
});

AttachTab:Input({
    EN = "Custom Tag",
    EN2 = "Synced via AttachC = 'AutoFarm/CustomTag'",
    TH1 = "ข้อความแท็กกำหนดเอง",
    TH2 = "ซิงค์ผ่าน AttachC = 'AutoFarm/CustomTag'",
    Placeholder = "Enter tag...",
    AttachC = "AutoFarm/CustomTag",
    Flag = "AutoFarm_CustomTag",
});

AttachTab:Colorpicker({
    EN = "Farm Accent Color",
    EN2 = "Synced via AttachC = 'AutoFarm/Accent'",
    TH1 = "สีไฮไลต์ฟาร์ม",
    TH2 = "ซิงค์ผ่าน AttachC = 'AutoFarm/Accent'",
    AttachC = "AutoFarm/Accent",
    Flag = "AutoFarm_Accent",
});

AttachTab:Button({
    EN = "Inspect Live GG.Configs.AutoFarm",
    EN2 = "Verify changes synced back to GG.Configs and AttachedConfig",
    TH1 = "ตรวจสอบค่า GG.Configs.AutoFarm ปัจจุบัน",
    TH2 = "ดูค่าล่าสุดที่ซิงค์เข้า GG.Configs แบบเรียลไทม์",
    Icon = "search",
    Color = "Blue",
    Flag = nil,
    Callback = function()
        local af = Configs.AutoFarm or {};
        WindyLib:Notify({
            Title = "GG.Configs.AutoFarm",
            Content = string.format(
                "Enabled=%s | KillAura=%s | Speed=%s | Mode=%s | Tag=%s",
                tostring(af.Enabled),
                tostring(af.KillAura),
                tostring(af.WalkSpeed),
                tostring(af.TargetMode),
                tostring(af.CustomTag)
            ),
            Icon = "terminal",
            Duration = 5,
        });
    end,
});

local DynamicGroupData = {
    {
        EN = "Dynamic Section (CreateGroupComponent)",
        TH1 = "ส่วนสร้างอัตโนมัติ (CreateGroupComponent)",
        Open = true,
        dat = {
            {
                type = "Toggle",
                EN = "Dynamic ESP",
                EN2 = "Bound to GG.Configs.DynamicTest.ESP via Path",
                TH1 = "มองทะลุแบบไดนามิก (ESP)",
                TH2 = "ผูกกับ GG.Configs.DynamicTest.ESP ผ่าน Path",
                Path = "ESP",
                Indicator = "Dynamic ESP",
                Flag = "Dynamic_ESP",
            },
            {
                type = "Slider",
                EN = "Dynamic Range",
                EN2 = "Initial 85 pulled from GG.Configs.DynamicTest.Range",
                TH1 = "ระยะไดนามิก",
                TH2 = "โหลดค่าเริ่มต้น 85 จาก GG.Configs.DynamicTest.Range",
                Value = { Min = 10, Max = 250 },
                Step = 5,
                Path = "Range",
                Flag = "Dynamic_Range",
            },
            {
                type = "Dropdown",
                EN = "Dynamic Target",
                EN2 = "Includes RECall refresh button right below",
                TH1 = "เป้าหมายไดนามิก",
                TH2 = "มาพร้อมปุ่ม RECall รีเฟรชรายการด้านล่าง",
                Values = { "Players", "NPCs", "Bosses" },
                Path = "Target",
                Flag = "Dynamic_Target",
                RECall = {
                    EN = "Refresh Targets (RECall)",
                    TH1 = "รีเฟรชรายการเป้าหมาย (RECall)",
                    Icon = "refresh-cw",
                    RECall = function()
                        return { "Players", "NPCs", "Bosses", "Secrets (" .. os.date("%S") .. ")" };
                    end,
                },
            },
        },
    },
};

WindyLib:CreateGroupComponent(DynamicTab, DynamicGroupData, "DynamicTest");
WindyLib:CreateComponent(DynamicTab, {
    {
        type = "Toggle",
        EN = "CreateComponent Test",
        EN2 = "Added via Windy:CreateComponent(..., 'DynamicTest') -> GG.Configs.DynamicTest.ComponentItem",
        TH1 = "ทดสอบ CreateComponent",
        TH2 = "สร้างผ่าน Windy:CreateComponent(..., 'DynamicTest') ซิงค์ GG.Configs.DynamicTest.ComponentItem",
        Path = "ComponentItem",
        Flag = "Dynamic_ComponentItem",
    },
}, "DynamicTest");

DynamicTab:Space();

local demoPart = Instance.new("Part");
demoPart.Size = Vector3.new(3.2, 3.2, 3.2);
demoPart.Color = Color3.fromHex("#ff003c");
demoPart.Material = Enum.Material.SmoothPlastic;
demoPart.Anchored = true;

local DemoViewport = DynamicTab:Viewport({
    EN = "3D Part Viewport",
    EN2 = "Drag to orbit, use compact Zoom slider + Auto Rotate icon below",
    TH1 = "มุมมองโมเดล 3 มิติ",
    TH2 = "ลากเพื่อหมุนมุมมอง ใช้แถบซูมและปุ่มหมุนอัตโนมัติด้านล่าง",
    Object = demoPart,
    Height = 190,
    AutoRotate = true,
    Flag = "DemoViewport",
});

local ViewportGroup = DynamicTab:Group();
ViewportGroup:Button({
    EN = "Swap Shape",
    TH1 = "สลับรูปทรง",
    Icon = "box",
    Justify = "Center",
    Flag = nil,
    Callback = function()
        local shapes = { Enum.PartType.Block, Enum.PartType.Ball, Enum.PartType.Cylinder, Enum.PartType.Wedge };
        local nextIdx = (table.find(shapes, demoPart.Shape) or 1) % #shapes + 1;
        demoPart.Shape = shapes[nextIdx];
        DemoViewport:SetObject(demoPart);
    end,
});
ViewportGroup:Button({
    EN = "Reset Camera",
    TH1 = "รีเซ็ตมุมกล้อง",
    Icon = "refresh-cw",
    Justify = "Center",
    Flag = nil,
    Callback = function()
        DemoViewport:ResetCamera();
    end,
});

local themeNames = {};
for name in pairs(WindyLib:GetThemes()) do
    table.insert(themeNames, name);
end;
table.sort(themeNames);

local LanguageDropdown, ThaiLangToggle;
local syncingLanguage = false;

LanguageDropdown = SystemTab:Dropdown({
    EN = "Language",
    EN2 = "Switch UI language live without re-executing",
    TH1 = "ภาษา (Language)",
    TH2 = "เปลี่ยนภาษา UI ทันทีโดยไม่ต้องรันสคริปต์ใหม่",
    Values = WindyLib:GetLanguages(),
    Value = WindyLib:GetLanguage(),
    Flag = "Language",
    Callback = function(lang)
        if not syncingLanguage and WindyLib:GetLanguage() ~= lang then
            WindyLib:SetLanguage(lang);
        end;
    end,
});

ThaiLangToggle = SystemTab:Toggle({
    EN = "Thai Language",
    EN2 = "Switch to Thai live",
    TH1 = "ภาษาไทย",
    TH2 = "เปิดใช้งานภาษาไทยทันที",
    Value = WindyLib:GetLanguage() == "th",
    Flag = nil,
    Callback = function(state)
        local targetLang = state and "th" or "en";
        if not syncingLanguage and WindyLib:GetLanguage() ~= targetLang then
            WindyLib:SetLanguage(targetLang);
        end;
    end,
});

WindyLib:OnLanguageChange(function(newLang)
    syncingLanguage = true;
    if LanguageDropdown then
        LanguageDropdown:Select(newLang);
    end;
    if ThaiLangToggle then
        ThaiLangToggle:Set(newLang == "th");
    end;
    if StatusTag then
        StatusTag:SetTitle((newLang == "th") and "ทำงานอยู่" or "Active");
    end;
    syncingLanguage = false;
end);

SystemTab:Dropdown({
    EN = "Theme",
    EN2 = "Switch between Dark, macOS Light, TTJYNeon, etc.",
    TH1 = "ธีม",
    TH2 = "สลับธีม Dark, Light หรือ TTJYNeon",
    SearchBarEnabled = true,
    Values = themeNames,
    Value = WindyLib:GetCurrentTheme() or "Dark",
    Flag = "Theme",
    Callback = function(themeName)
        WindyLib:SetTheme(themeName);
    end,
});

local TransToggle;
TransToggle = SystemTab:Toggle({
    EN = "Window Transparency",
    EN2 = "Toggle frosted background transparency",
    TH1 = "ความโปร่งใสของหน้าต่าง",
    TH2 = "เปิด/ปิดพื้นหลังหน้าต่างแบบโปร่งแสง",
    Value = false,
    Flag = "WindowTransparency",
    Callback = function(state)
        Window:ToggleTransparency(state);
    end,
});

SystemTab:Toggle({
    EN = "Acrylic Blur",
    EN2 = "Toggle glass DepthOfField blur behind window",
    TH1 = "เบลอพื้นหลังแบบ Acrylic",
    TH2 = "เปิด/ปิดเอฟเฟกต์เบลอด้านหลังหน้าต่าง",
    Value = false,
    Flag = "AcrylicBlur",
    Callback = function(state)
        WindyLib:ToggleAcrylic(state);
        if state and not Window.Transparent then
            TransToggle:Set(true);
        end;
    end,
});

SystemTab:Slider({
    EN = "UI Scale",
    TH1 = "ขนาดสเกล UI",
    Value = { Min = 0.5, Max = 1.5, Default = 1.0 },
    Step = 0.05,
    IsTextbox = true,
    Flag = "UIScale",
    Callback = function(scaleVal)
        Window:SetUIScale(scaleVal);
    end,
});

local RecordSection = SystemTab:Section({
    EN = "Developer & HUD",
    TH1 = "ผู้พัฒนาและการแสดงผล HUD",
    Icon = "video",
    Box = true,
    Opened = true,
    Flag = nil,
});

RecordSection:Toggle({
    EN = "Developer Watermark",
    TH1 = "ลายน้ำสำหรับผู้พัฒนา",
    Value = true,
    Flag = "DeveloperWatermark",
    Callback = function(state)
        WindyLib:SetWatermarkEnabled(state);
    end,
});
WindyLib:SetWatermarkEnabled(true);

RecordSection:Toggle({
    EN = "Record Mode (Hide Name)",
    TH1 = "โหมดอัดวิดีโอ (ซ่อนชื่อ)",
    Value = false,
    Flag = "WatermarkRecordMode",
    Callback = function(state)
        WindyLib:SetWatermarkRecordMode(state);
        Window.User:SetAnonymous(state);
    end,
});

RecordSection:Toggle({
    EN = "Show Indicator HUD",
    TH1 = "แสดงแผงสถานะ HUD",
    Value = true,
    Flag = "IndicatorHUD",
    Callback = function(state)
        WindyLib:SetIndicatorEnabled(state);
    end,
});

SystemTab:Space();

SystemTab:Input({
    EN = "Config Name",
    EN2 = "Root filename (default -> default.json) or subpath (TTJYStudio/Preset)",
    TH1 = "ชื่อไฟล์คอนฟิก",
    TH2 = "ชื่อไฟล์ในโฟลเดอร์หลัก หรือระบุพาธเองได้",
    Placeholder = "default",
    Value = "default",
    IsConfigName = true,
    Flag = nil,
});

SystemTab:Toggle({
    EN = "Save & Load Bindable Keys",
    EN2 = "Include Toggle keybinds when saving/loading config",
    TH1 = "บันทึกและโหลดปุ่มลัด",
    TH2 = "รวมปุ่มลัดเมื่อบันทึกหรือโหลดคอนฟิก",
    Value = true,
    IsSaveBindableToggle = true,
    Flag = nil,
});

local ConfigGroup = SystemTab:Group();
ConfigGroup:Button({
    EN = "Save Config",
    TH1 = "บันทึกคอนฟิก",
    Icon = "save",
    Justify = "Center",
    Color = "Green",
    IsConfigSave = true,
    Flag = nil,
});
ConfigGroup:Button({
    EN = "Load Config",
    TH1 = "โหลดคอนฟิก",
    Icon = "upload",
    Justify = "Center",
    Color = "Blue",
    IsConfigLoad = true,
    Flag = nil,
});

Window:SelectTab(1);
WindyLib.FinishLoad();
