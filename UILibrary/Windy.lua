local GG=GG; if not GG then return game:GetService("Players").LocalPlayer:Kick("TTJY_IDGG"); end;

local HTTPSBASE = "https://";
local FOLBASE = "TTJYStudio/";
local GITBASE2 = "raw.githubusercontent.com/RealTTJY/TTJYHub/refs/heads/main/";
local ASSETBASE = "raw.githubusercontent.com/RealTTJY/TTJYHub/refs/heads/main/Assets/";

local LoaderSettings = GG.LoaderSettings or {};
local LoadWithVersion = GG.LoadWithVersion;
local Configs = GG.Configs or {};

local Request = http_request or request;
local twait = task.wait;

local TTJYLogo = ""; if not LoaderSettings.BadNetwork then
    local LOGOPATH = FOLBASE .. "TTJYStudio.png";

    if isfolder and makefolder and not isfolder(FOLBASE) then
        makefolder(FOLBASE); twait(3);
    end;

    if isfile and writefile and Request and not isfile(LOGOPATH) then
        local okReq, pngRes = pcall(Request, {
            Url = HTTPSBASE..ASSETBASE.."TTJYStudio.png";
            Method = "GET";
        }); if okReq and type(pngRes) == 'table' then
            if pngRes.Success or pngRes.StatusCode == 200 then
                if type(pngRes.Body) == 'string' and #pngRes.Body > 0 then
                    pcall(writefile, LOGOPATH, pngRes.Body); twait(3);
                end;
            end;
        end;
    end; if getcustomasset and isfile and isfile(LOGOPATH) then
        local okAsset, assetUri = pcall(getcustomasset, LOGOPATH);
        if okAsset and assetUri then
            TTJYLogo = assetUri;
        end;
    end;
end;

local Windy = function()
    local Players = game:GetService("Players");
    local TweenService = game:GetService("TweenService");
    local UserInputService = game:GetService("UserInputService");
    local RunService = game:GetService("RunService");
    local HttpService = game:GetService("HttpService");
    local LocalizationService = game:GetService("LocalizationService");
    local Lighting = game:GetService("Lighting");
    local CoreGui = game:GetService("CoreGui");
    local ContentProvider = game:GetService("ContentProvider");
    local GuiService = game:GetService("GuiService");

    local LocalPlayer = Players.LocalPlayer;
    local Mouse = LocalPlayer and LocalPlayer:GetMouse();

    local COLOR_WHITE = Color3.new(1, 1, 1);
    local COLOR_BLACK = Color3.new(0, 0, 0);

    local UDIM2_CENTER = UDim2.new(0.5, 0, 0.5, 0);
    local UDIM2_BOTTOM_FULL_H = UDim2.new(0, 0, 1, 0);
    local UDIM2_FULL = UDim2.new(1, 0, 1, 0);
    local UDIM2_ZERO = UDim2.new(0, 0, 0, 0);
    local VEC2_CENTER = Vector2.new(0.5, 0.5);
    local VEC2_ZERO = Vector2.new(0, 0);

    local tspawn = task.spawn;
    local tdefer = task.defer;
    local tdelay = task.delay;
    local tinsert = table.insert;
    local mclamp, mfloor, mmax, mmin = math.clamp, math.floor, math.max, math.min;
    local udim2, udim, vec2 = UDim2.new, UDim.new, Vector2.new;
    local fromHex = Color3.fromHex;
    local tweenNew = TweenInfo.new;

    local function playTween(obj, info, props)
        local t = TweenService:Create(obj, info, props);
        t:Play();
        return t;
    end

    local COLOR_SEQ_WHITE_3 = ColorSequence.new({
        ColorSequenceKeypoint.new(0, COLOR_WHITE),
        ColorSequenceKeypoint.new(0.5, COLOR_WHITE),
        ColorSequenceKeypoint.new(1, COLOR_WHITE),
    });
    local TRANS_SEQ_EDGE_01 = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.1),
        NumberSequenceKeypoint.new(0.5, 1),
        NumberSequenceKeypoint.new(1, 0.1),
    });
    local TRANS_SEQ_EDGE_075 = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.75),
        NumberSequenceKeypoint.new(0.5, 1),
        NumberSequenceKeypoint.new(1, 0.75),
    });
    local TRANS_SEQ_HOVER = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.25, 0.9),
        NumberSequenceKeypoint.new(0.5, 0.3),
        NumberSequenceKeypoint.new(0.75, 0.9),
        NumberSequenceKeypoint.new(1, 1),
    });
    local TRANS_SEQ_SWITCH = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(1, 1),
    });

    local TWEEN_005 = tweenNew(0.05);
    local TWEEN_006 = tweenNew(0.06);
    local TWEEN_008 = tweenNew(0.08);
    local TWEEN_010 = tweenNew(0.1);
    local TWEEN_012 = tweenNew(0.12);
    local TWEEN_015 = tweenNew(0.15);
    local TWEEN_QUINT_01 = tweenNew(0.1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
    local TWEEN_QUINT_02 = tweenNew(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
    local TWEEN_QUINT_025 = tweenNew(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
    local TWEEN_QUINT_045 = tweenNew(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);

    local isFirstLoad = true;
    local GlobalBinds = {};

    local BindConfig = GG.BindConfigs or {};
    GG.BindConfigs = BindConfig;
    local AttachedConfig = {};
    local ScriptCache = GG.ScriptCache or {};
    GG.ScriptCache = ScriptCache;
    local NoConfigComponent = {
        Divider = true,
        Section = true,
        Group = true,
        Code = true,
        Module = true,
        Button = true,
        Space = true,
        Image = true,
        Viewport = true,
        Paragraph = true,
    };

    local function getAttachRoot(winRef, windUIRef)
        if winRef and type(winRef.AttachRoot) == "table" then
            return winRef.AttachRoot;
        end
        if windUIRef and type(windUIRef.AttachRoot) == "table" then
            return windUIRef.AttachRoot;
        end
        if type(GG.Configs) ~= "table" then
            GG.Configs = Configs;
        end
        return GG.Configs;
    end

    local function resolveAttachParts(rawPath, rootTbl, createMissing)
        if type(rawPath) ~= "string" or rawPath == "" then
            return nil, nil, nil, nil, 0;
        end
        local cleanPath = rawPath:gsub("^/+", ""):gsub("/+$", "");
        if cleanPath == "" then
            return nil, nil, nil, nil, 0;
        end
        local parts = string.split(cleanPath, "/");
        local len = #parts;
        if len == 0 then
            return nil, nil, nil, parts, 0;
        end
        local cur = rootTbl;
        if type(cur) ~= "table" then
            return nil, parts[len], nil, parts, len;
        end
        for i = 1, len - 1 do
            local key = parts[i];
            local nxt = cur[key];
            if type(nxt) ~= "table" then
                if not createMissing then
                    return nil, parts[len], nil, parts, len;
                end
                nxt = {};
                cur[key] = nxt;
            end
            cur = nxt;
        end
        local lastKey = parts[len];
        return cur, lastKey, cur[lastKey], parts, len;
    end

    local function getScaryAC()
        return LoaderSettings and LoaderSettings.ScaryAC;
    end

    local function getScaryAC2()
        return LoaderSettings and LoaderSettings.ScaryAC2;
    end

    local function getCamera()
        return workspace.CurrentCamera;
    end

    local ThemeFallbacks = {
        Primary = fromHex("#0091FF"),
        White = COLOR_WHITE,
        Black = COLOR_BLACK,
        Dialog = "Accent",
        Background = "Accent",
        BackgroundTransparency = 0,
        Hover = "Text",
        WindowBackground = "Background",
        WindowShadow = "Black",
        WindowTopbarTitle = "Text",
        WindowTopbarAuthor = "Text",
        WindowTopbarIcon = "Icon",
        WindowTopbarButtonIcon = "Icon",
        TabBackground = "Hover",
        TabTitle = "Text",
        TabIcon = "Icon",
        ElementBackground = "Text",
        ElementBackgroundTransparency = 0.93,
        PillBackground = "White",
        PillBackgroundTransparency = 0.95,
        GroupBackgroundTransparency = "Group",
        GroupBackground = "Group",
        ElementTitle = "Text",
        ElementDesc = "Text",
        ElementIcon = "Icon",
        PopupBackground = "Background",
        PopupBackgroundTransparency = "BackgroundTransparency",
        PopupTitle = "Text",
        PopupContent = "Text",
        PopupIcon = "Icon",
        DialogBackground = "Background",
        DialogBackgroundTransparency = "BackgroundTransparency",
        DialogTitle = "Text",
        DialogContent = "Text",
        DialogIcon = "Icon",
        Toggle = "Button",
        ToggleBar = "White",
        Checkbox = "Primary",
        CheckboxIcon = "White",
        Slider = "Primary",
        SliderThumb = "White",
        SliderIconFrom = fromHex("#908F95"),
        SliderIconTo = fromHex("#908F95"),
        Tooltip = fromHex("4C4C4C"),
        TooltipText = "White",
        TooltipSecondary = "Primary",
        TooltipSecondaryText = "White",
    };

    local IconModule = (function()
        local Icons = {};
        if not (LoaderSettings and LoaderSettings.BadNetwork) and LoadWithVersion then
            local okLucide, lucidePack = pcall(function()
                return LoadWithVersion(
                    HTTPSBASE .. ASSETBASE .. "lucide.lua",
                    "lucide.lua",
                    "2"
                )();
            end);
            if okLucide and type(lucidePack) == "table" then
                Icons["lucide"] = lucidePack;
            end

            local okSF, sfPack = pcall(function()
                return LoadWithVersion(
                    HTTPSBASE .. ASSETBASE .. "sfsymbols.lua",
                    "sfsymbols.lua",
                    "2"
                )();
            end);
            if okSF and type(sfPack) == "table" then
                Icons["sfsymbols"] = sfPack;
            end
        end

        local Module = {
            IconsType = "lucide",
            New = nil,
            IconThemeTag = nil,
            Icons = Icons,
        };

        local function parseIconString(iconString)
            if type(iconString) == "string" then
                local splitIndex = iconString:find(":", 1, true);
                if splitIndex then
                    return iconString:sub(1, splitIndex - 1), iconString:sub(splitIndex + 1);
                end
            end
            return nil, iconString;
        end

        function Module.AddIcons(packName, iconsData)
            if type(packName) ~= "string" or type(iconsData) ~= "table" then
                error("AddIcons: packName must be string, iconsData must be table");
            end
            if not Module.Icons[packName] then
                Module.Icons[packName] = {
                    Icons = {},
                    Spritesheets = {},
                };
            end
            for iconName, iconValue in pairs(iconsData) do
                if type(iconValue) == "number" or (type(iconValue) == "string" and iconValue:match("^rbxassetid://")) then
                    local imageId = type(iconValue) == "number" and ("rbxassetid://" .. tostring(iconValue)) or iconValue;
                    Module.Icons[packName].Icons[iconName] = {
                        Image = imageId,
                        ImageRectSize = VEC2_ZERO,
                        ImageRectPosition = VEC2_ZERO,
                        Parts = nil,
                    };
                    Module.Icons[packName].Spritesheets[imageId] = imageId;
                elseif type(iconValue) == "table" then
                    if iconValue.Image and iconValue.ImageRectSize and iconValue.ImageRectPosition then
                        local imageId = iconValue.Image;
                        if type(imageId) == "number" then
                            imageId = "rbxassetid://" .. tostring(imageId);
                        end
                        Module.Icons[packName].Icons[iconName] = {
                            Image = imageId,
                            ImageRectSize = iconValue.ImageRectSize,
                            ImageRectPosition = iconValue.ImageRectPosition,
                            Parts = iconValue.Parts,
                        };
                        if not Module.Icons[packName].Spritesheets[imageId] then
                            Module.Icons[packName].Spritesheets[imageId] = imageId;
                        end
                    else
                        warn("[TTJY Studio] : Invalid spritesheet data format for icon '" .. tostring(iconName) .. "'");
                    end
                else
                    warn("[TTJY Studio] : Unsupported data type for icon '" .. tostring(iconName) .. "': " .. type(iconValue));
                end
            end
        end

        function Module.SetIconsType(iconType)
            Module.IconsType = iconType;
        end

        function Module.Init(newFn, iconThemeTag)
            Module.New = newFn;
            Module.IconThemeTag = iconThemeTag;
            return Module;
        end

        function Module.Icon(icon, packType, defaultFormat)
            local iconType, iconName = parseIconString(icon);
            local targetType = iconType or packType or Module.IconsType;
            local iconSet = Module.Icons[targetType];
            if iconSet and iconSet.Icons and iconSet.Icons[iconName] then
                local entry = iconSet.Icons[iconName];
                return {
                    iconSet.Spritesheets[tostring(entry.Image)],
                    entry,
                };
            elseif iconSet and type(iconSet[iconName]) == "string" and string.find(iconSet[iconName], "rbxassetid://", 1, true) then
                return defaultFormat and {
                    iconSet[iconName],
                    { ImageRectSize = VEC2_ZERO, ImageRectPosition = VEC2_ZERO },
                } or iconSet[iconName];
            end
            return defaultFormat and {
                nil,
                { ImageRectSize = VEC2_ZERO, ImageRectPosition = VEC2_ZERO },
            } or nil;
        end

        function Module.Icon2(icon, packType, defaultFormat)
            return Module.Icon(icon, packType, defaultFormat ~= false);
        end

        function Module.Image(iconConfig)
            local iconObj = {
                Icon = iconConfig.Icon or nil,
                Type = iconConfig.Type,
                Colors = iconConfig.Colors or { (Module.IconThemeTag or COLOR_WHITE), COLOR_WHITE },
                Size = iconConfig.Size or udim2(0, 24, 0, 24),
                IconFrame = nil,
            };

            local colors = {};
            local rawColors = iconObj.Colors;
            for idx = 1, #rawColors do
                local color = rawColors[idx];
                colors[idx] = {
                    ThemeTag = typeof(color) == "string" and color or nil,
                    Color = typeof(color) == "Color3" and color or nil,
                };
            end

            local primaryColor = colors[1] or { ThemeTag = nil, Color = nil };
            local iconLabel = Module.Icon2(iconObj.Icon, iconObj.Type, true);
            local isAssetId = typeof(iconLabel) == "string" and string.find(iconLabel, "rbxassetid://", 1, true) ~= nil;
            local imageData = not isAssetId and iconLabel[2] or nil;

            if Module.New then
                local iconFrame = Module.New("ImageLabel", {
                    Size = iconObj.Size,
                    BackgroundTransparency = 1,
                    ImageColor3 = primaryColor.Color,
                    ThemeTag = primaryColor.ThemeTag and { ImageColor3 = primaryColor.ThemeTag } or nil,
                    Image = isAssetId and iconLabel or (iconLabel[1] or ""),
                    ImageRectSize = isAssetId and VEC2_ZERO or imageData.ImageRectSize,
                    ImageRectOffset = isAssetId and VEC2_ZERO or imageData.ImageRectPosition,
                });

                if not isAssetId and imageData and imageData.Parts then
                    local parts = imageData.Parts;
                    for idx = 1, #parts do
                        local partLabel = Module.Icon(parts[idx], iconObj.Type, true);
                        local partColor = colors[1 + idx] or primaryColor;
                        if partLabel and partLabel[1] then
                            Module.New("ImageLabel", {
                                Size = UDIM2_FULL,
                                BackgroundTransparency = 1,
                                ImageColor3 = partColor.Color,
                                ThemeTag = partColor.ThemeTag and { ImageColor3 = partColor.ThemeTag } or nil,
                                Image = partLabel[1],
                                ImageRectSize = partLabel[2].ImageRectSize,
                                ImageRectOffset = partLabel[2].ImageRectPosition,
                                Parent = iconFrame,
                            });
                        end
                    end
                end

                iconObj.IconFrame = iconFrame;
            else
                local iconFrame = Instance.new("ImageLabel");
                iconFrame.Size = iconObj.Size;
                iconFrame.BackgroundTransparency = 1;
                if primaryColor.Color then
                    iconFrame.ImageColor3 = primaryColor.Color;
                end
                iconFrame.Image = isAssetId and iconLabel or (iconLabel[1] or "");
                if not isAssetId and imageData then
                    iconFrame.ImageRectSize = imageData.ImageRectSize;
                    iconFrame.ImageRectOffset = imageData.ImageRectPosition;
                    if imageData.Parts then
                        local parts = imageData.Parts;
                        for idx = 1, #parts do
                            local partLabel = Module.Icon(parts[idx], iconObj.Type, true);
                            local partColor = colors[1 + idx] or primaryColor;
                            if partLabel and partLabel[1] then
                                local iconPart = Instance.new("ImageLabel");
                                iconPart.Size = UDIM2_FULL;
                                iconPart.BackgroundTransparency = 1;
                                if partColor.Color then
                                    iconPart.ImageColor3 = partColor.Color;
                                end
                                iconPart.Image = partLabel[1];
                                iconPart.ImageRectSize = partLabel[2].ImageRectSize;
                                iconPart.ImageRectOffset = partLabel[2].ImageRectPosition;
                                iconPart.Parent = iconFrame;
                            end
                        end
                    end
                end
                iconObj.IconFrame = iconFrame;
            end

            return iconObj;
        end

        return Module;
    end)();
    IconModule.SetIconsType("lucide");

    local WindUIInstance = nil;
    local Creator = {
        Font = "rbxassetid://12187365364",
        Localization = nil,
        CanDraggable = true,
        Theme = nil,
        Themes = nil,
        Icons = IconModule,
        Signals = {},
        Objects = setmetatable({}, { __mode = "k" }),
        LocalizationObjects = {},
        LanguageBindings = {},
        LanguageChangeCallbacks = {},
        FontObjects = setmetatable({}, { __mode = "k" }),
        Language = (typeof(LoaderSettings) == "table" and type(LoaderSettings.Language) == "string" and LoaderSettings.Language ~= "" and LoaderSettings.Language)
            or ((typeof(LoaderSettings) == "table" and LoaderSettings.ThaiLanguage ~= nil)
                and (LoaderSettings.ThaiLanguage and "th" or "en")
                or string.lower(string.match(LocalizationService.SystemLocaleId or "en", "^[A-Za-z]+") or "en")),
        DefaultProperties = {
            ScreenGui = {
                ResetOnSpawn = false,
                ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
            },
            CanvasGroup = {
                BorderSizePixel = 0,
                BackgroundColor3 = COLOR_WHITE,
            },
            Frame = {
                BorderSizePixel = 0,
                BackgroundColor3 = COLOR_WHITE,
            },
            TextLabel = {
                BackgroundColor3 = COLOR_WHITE,
                BorderSizePixel = 0,
                Text = "",
                RichText = true,
                TextColor3 = COLOR_WHITE,
                TextSize = 14,
            },
            TextButton = {
                BackgroundColor3 = COLOR_WHITE,
                BorderSizePixel = 0,
                Text = "",
                AutoButtonColor = false,
                TextColor3 = COLOR_WHITE,
                TextSize = 14,
            },
            TextBox = {
                BackgroundColor3 = COLOR_WHITE,
                BorderColor3 = COLOR_BLACK,
                ClearTextOnFocus = false,
                Text = "",
                TextColor3 = COLOR_BLACK,
                TextSize = 14,
            },
            ImageLabel = {
                BackgroundTransparency = 1,
                BackgroundColor3 = COLOR_WHITE,
                BorderSizePixel = 0,
            },
            ImageButton = {
                BackgroundColor3 = COLOR_WHITE,
                BorderSizePixel = 0,
                AutoButtonColor = false,
            },
            UIListLayout = {
                SortOrder = Enum.SortOrder.LayoutOrder,
            },
            ScrollingFrame = {
                ScrollBarImageTransparency = 1,
                BorderSizePixel = 0,
            },
            VideoFrame = {
                BorderSizePixel = 0,
            },
        },
        Colors = {
            Red = "#e53935",
            Orange = "#f57c00",
            Green = "#43a047",
            Blue = "#039be5",
            White = "#ffffff",
            Grey = "#484848",
            Yellow = "#FFFF00",
        },
        ThemeFallbacks = ThemeFallbacks,
        Shapes = {
            Square = (getScaryAC2() and "") or "rbxassetid://82909646051652",
            ["Square-Outline"] = (getScaryAC2() and "") or "rbxassetid://72946211851948",
            Squircle = (getScaryAC2() and "") or "rbxassetid://80999662900595",
            SquircleOutline = (getScaryAC2() and "") or "rbxassetid://117788349049947",
            ["Squircle-Outline"] = (getScaryAC2() and "") or "rbxassetid://117817408534198",
            SquircleOutline2 = (getScaryAC2() and "") or "rbxassetid://117817408534198",
            ["Shadow-sm"] = (getScaryAC2() and "") or "rbxassetid://84825982946844",
            ["Squircle-TL-TR"] = (getScaryAC2() and "") or "rbxassetid://73569156276236",
            ["Squircle-BL-BR"] = (getScaryAC2() and "") or "rbxassetid://93853842912264",
            ["Squircle-TL-TR-Outline"] = (getScaryAC2() and "") or "rbxassetid://136702870075563",
            ["Squircle-BL-BR-Outline"] = (getScaryAC2() and "") or "rbxassetid://75035847706564",
        },
    };

    tspawn(function()
        local assets = {};
        for _, id in pairs(Creator.Shapes) do
            if type(id) == "string" and id ~= "" then
                tinsert(assets, id);
            end
        end
        if #assets > 0 then
            pcall(function()
                ContentProvider:PreloadAsync(assets);
            end);
        end
    end);

    function Creator.Init(windUI)
        WindUIInstance = windUI;
    end

    local function getLiveUIScale(fallback)
        if WindUIInstance and WindUIInstance.UIScaleObj then
            return mmax(WindUIInstance.UIScaleObj.Scale, 0.01);
        end
        return mmax((WindUIInstance and WindUIInstance.UIScale) or fallback or 1, 0.01);
    end

    function Creator.AddSignal(signal, callback)
        local conn = signal:Connect(callback);
        tinsert(Creator.Signals, conn);
        return conn;
    end

    function Creator.DisconnectAll()
        local sigs = Creator.Signals;
        for i = 1, #sigs do
            local conn = sigs[i];
            if typeof(conn) == "RBXScriptConnection" and conn.Connected then
                conn:Disconnect();
            end
        end
        table.clear(sigs);
    end

    function Creator.Tween(object, durationOrInfo, properties, easingStyle, easingDirection)
        local tweenInfo = typeof(durationOrInfo) == "TweenInfo"
            and durationOrInfo
            or tweenNew(
                durationOrInfo or 0.1,
                easingStyle or Enum.EasingStyle.Quad,
                easingDirection or Enum.EasingDirection.Out
            );
        return TweenService:Create(object, tweenInfo, properties);
    end

    function Creator.SafeCallback(fn, ...)
        if not fn then
            return;
        end
        local ok, err = pcall(fn, ...);
        if not ok then
            if WindUIInstance and WindUIInstance.Window and WindUIInstance.Window.Debug then
                local _, endIdx = tostring(err):find(":%d+: ");
                return WindUIInstance:Notify({
                    Title = "DEBUG Mode: Error",
                    Content = not endIdx and tostring(err) or tostring(err):sub(endIdx + 1),
                    Duration = 8,
                });
            end
        end
    end

    function Creator.Gradient(keypoints, extraProps)
        local colorKeypoints, alphaKeypoints = {}, {};
        for percentStr, data in pairs(keypoints) do
            local timeVal = tonumber(percentStr);
            if timeVal then
                timeVal = mclamp(timeVal / 100, 0, 1);
                tinsert(colorKeypoints, ColorSequenceKeypoint.new(timeVal, data.Color));
                tinsert(alphaKeypoints, NumberSequenceKeypoint.new(timeVal, data.Transparency or 0));
            end
        end
        table.sort(colorKeypoints, function(a, b)
            return a.Time < b.Time;
        end);
        table.sort(alphaKeypoints, function(a, b)
            return a.Time < b.Time;
        end);
        if #colorKeypoints < 2 then
            error("ColorSequence requires at least 2 keypoints");
        end
        local gradientData = {
            Color = ColorSequence.new(colorKeypoints),
            Transparency = NumberSequence.new(alphaKeypoints),
        };
        if extraProps then
            for k, v in pairs(extraProps) do
                gradientData[k] = v;
            end
        end
        return gradientData;
    end

    function Creator.SetTheme(theme)
        Creator.Theme = theme;
        Creator.UpdateTheme(nil, false);
    end

    local fontCache = {};
    local function getCachedFont(fontAsset, weight, style)
        local wKey = weight or Enum.FontWeight.Regular;
        local sKey = style or Enum.FontStyle.Normal;
        local byWeight = fontCache[wKey];
        if not byWeight then
            byWeight = {};
            fontCache[wKey] = byWeight;
        end
        local cached = byWeight[sKey];
        if not cached then
            cached = Font.new(fontAsset, wKey, sKey);
            byWeight[sKey] = cached;
        end
        return cached;
    end

    function Creator.AddFontObject(obj)
        Creator.FontObjects[obj] = true;
        if obj and obj.Parent ~= nil then
            local face = obj.FontFace;
            obj.FontFace = getCachedFont(Creator.Font, face.Weight, face.Style);
        end
    end

    function Creator.UpdateFont(fontAsset)
        if Creator.Font ~= fontAsset then
            table.clear(fontCache);
        end
        Creator.Font = fontAsset;
        for obj in pairs(Creator.FontObjects) do
            if obj and obj.Parent then
                local face = obj.FontFace;
                obj.FontFace = getCachedFont(fontAsset, face.Weight, face.Style);
            end
        end
    end

    function Creator.GetThemeProperty(key, themeTable)
        local function resolveRaw(propKey, source)
            if not source then
                return nil;
            end
            local val = source[propKey];
            if val == nil then
                return nil;
            elseif typeof(val) == "string" and string.sub(val, 1, 1) == "#" then
                return fromHex(val);
            elseif typeof(val) == "Color3" or typeof(val) == "number" then
                return val;
            elseif typeof(val) == "table" and val.Color and val.Transparency then
                return val;
            elseif typeof(val) == "function" then
                return val();
            end
            return val;
        end

        local visited = {};
        local function resolveChain(propKey, source)
            if visited[propKey] then
                return nil;
            end
            visited[propKey] = true;

            local direct = resolveRaw(propKey, source);
            if direct ~= nil then
                if typeof(direct) == "string" and string.sub(direct, 1, 1) ~= "#" then
                    local chained = resolveChain(direct, source);
                    if chained ~= nil then
                        return chained;
                    end
                else
                    return direct;
                end
            end

            local fallback = Creator.ThemeFallbacks[propKey];
            if fallback ~= nil then
                if typeof(fallback) == "string" and string.sub(fallback, 1, 1) ~= "#" then
                    return resolveChain(fallback, source);
                else
                    return resolveRaw(propKey, { [propKey] = fallback });
                end
            end

            if Creator.Themes and Creator.Themes.Dark and source ~= Creator.Themes.Dark then
                local darkVal = resolveRaw(propKey, Creator.Themes.Dark);
                if darkVal ~= nil then
                    if typeof(darkVal) == "string" and string.sub(darkVal, 1, 1) ~= "#" then
                        visited[propKey] = nil;
                        return Creator.GetThemeProperty(darkVal, Creator.Themes.Dark);
                    end
                    return darkVal;
                end
            end

            return nil;
        end

        return resolveChain(key, themeTable);
    end

    function Creator.AddThemeObject(object, properties)
        Creator.Objects[object] = { Object = object, Properties = properties };
        Creator.UpdateTheme(object, false);
        return object;
    end

    function Creator.UpdateTheme(targetObject, animate)
        local function applyTheme(entry)
            local obj = entry.Object;
            if not obj then
                return;
            end
            for propName, themeKey in pairs(entry.Properties or {}) do
                local resolved = Creator.GetThemeProperty(themeKey, Creator.Theme);
                if resolved ~= nil then
                    if typeof(resolved) == "Color3" then
                        local existingGrad = obj:FindFirstChild("WindUIGradient");
                        if existingGrad then
                            existingGrad:Destroy();
                        end
                        if not animate then
                            obj[propName] = resolved;
                        else
                            TweenService:Create(obj, TWEEN_008, { [propName] = resolved }):Play();
                        end
                    elseif typeof(resolved) == "table" and resolved.Color and resolved.Transparency then
                        obj[propName] = COLOR_WHITE;
                        local grad = obj:FindFirstChild("WindUIGradient");
                        if not grad then
                            grad = Instance.new("UIGradient");
                            grad.Name = "WindUIGradient";
                            grad.Parent = obj;
                        end
                        grad.Color = resolved.Color;
                        grad.Transparency = resolved.Transparency;
                        for extraKey, extraVal in pairs(resolved) do
                            if extraKey ~= "Color" and extraKey ~= "Transparency" and grad[extraKey] ~= nil then
                                grad[extraKey] = extraVal;
                            end
                        end
                    elseif typeof(resolved) == "number" then
                        if not animate then
                            obj[propName] = resolved;
                        else
                            TweenService:Create(obj, TWEEN_008, { [propName] = resolved }):Play();
                        end
                    end
                else
                    local existingGrad = obj:FindFirstChild("WindUIGradient");
                    if existingGrad then
                        existingGrad:Destroy();
                    end
                end
            end
        end

        if targetObject then
            local entry = Creator.Objects[targetObject];
            if entry then
                applyTheme(entry);
            end
        else
            for _, entry in pairs(Creator.Objects) do
                applyTheme(entry);
            end
        end
    end

    function Creator.NormalizeLangCode(lang)
        if type(lang) ~= "string" or lang == "" then
            return nil;
        end
        local lower = string.lower(lang):gsub("^%s+", ""):gsub("%s+$", "");
        if lower == "thai" or lower == "th" or lower:match("^th[-_]") then
            return "th";
        elseif lower == "vietnamese" or lower == "vietnam" or lower == "vn" or lower == "vi" or lower:match("^vi[-_]") or lower:match("^vn[-_]") then
            return "vn";
        elseif lower == "english" or lower == "en" or lower:match("^en[-_]") or lower:match("^english%s*%(") then
            return "en";
        end
        return lower:match("^[a-z]+") or lower;
    end

    local function ensureLocalizationTable()
        if not Creator.Localization then
            Creator.Localization = {
                Enabled = true,
                Translations = {},
                Prefix = "loc:",
                DefaultLanguage = "en",
            };
        else
            Creator.Localization.Translations = Creator.Localization.Translations or {};
            Creator.Localization.Prefix = Creator.Localization.Prefix or "loc:";
            Creator.Localization.DefaultLanguage = Creator.Localization.DefaultLanguage or "en";
        end
        return Creator.Localization;
    end

    local function pickFromLangMap(langMap, fallbackVal, lang)
        local targetLang = Creator.NormalizeLangCode(lang) or Creator.Language or "en";
        local defaultLang = (Creator.Localization and Creator.NormalizeLangCode(Creator.Localization.DefaultLanguage)) or "en";
        if langMap[targetLang] ~= nil then
            return langMap[targetLang];
        elseif langMap[defaultLang] ~= nil then
            return langMap[defaultLang];
        elseif langMap.en ~= nil then
            return langMap.en;
        elseif fallbackVal ~= nil then
            return fallbackVal;
        end
        for _, v in pairs(langMap) do
            if type(v) == "string" then
                return v;
            end
        end
        return nil;
    end

    local function buildTextMap(rawVal, extraEn, extraTh, extraVn)
        local langMap = {};
        local fallbackVal = nil;
        local hasMap = false;

        if type(rawVal) == "table" then
            for k, v in pairs(rawVal) do
                local normK = Creator.NormalizeLangCode(tostring(k));
                if normK and v ~= nil then
                    langMap[normK] = tostring(v);
                    hasMap = true;
                end
            end
        elseif type(rawVal) == "string" then
            fallbackVal = rawVal;
        end

        if type(extraEn) == "string" and extraEn ~= "" then
            langMap.en = extraEn;
            hasMap = true;
        end
        if type(extraTh) == "string" and extraTh ~= "" then
            langMap.th = extraTh;
            hasMap = true;
        end
        if type(extraVn) == "string" and extraVn ~= "" then
            langMap.vn = extraVn;
            hasMap = true;
        end

        if not hasMap then
            return nil, fallbackVal;
        end
        return langMap, fallbackVal;
    end

    function Creator.PrepareLocalizedConfig(cfg)
        if type(cfg) ~= "table" then
            return nil;
        end

        local titleMap, titleFallback = buildTextMap(cfg.Title, cfg.EN, cfg.TH1, cfg.VN1);
        local descMap, descFallback = buildTextMap(cfg.Desc, cfg.EN2, cfg.TH2, cfg.VN2);
        local currentLang = Creator.NormalizeLangCode(Creator.Language) or "en";

        if titleMap then
            cfg.Title = pickFromLangMap(titleMap, titleFallback, currentLang);
        end
        if descMap then
            cfg.Desc = pickFromLangMap(descMap, descFallback, currentLang);
        end

        if not titleMap and not descMap then
            return nil;
        end

        return function(targetObj, guardInstance, setTitleFn, setDescFn)
            local applyTitle = setTitleFn or (targetObj and targetObj.SetTitle and function(val)
                targetObj:SetTitle(val);
            end);
            local applyDesc = setDescFn or (targetObj and targetObj.SetDesc and function(val)
                targetObj:SetDesc(val);
            end);

            Creator.RegisterLangBinding(guardInstance or targetObj, function(lang)
                if titleMap and applyTitle then
                    applyTitle(pickFromLangMap(titleMap, titleFallback, lang));
                end
                if descMap and applyDesc then
                    applyDesc(pickFromLangMap(descMap, descFallback, lang));
                end
            end);
        end
    end

    function Creator.RegisterLangBinding(guard, applyFn)
        if type(applyFn) ~= "function" then
            return;
        end
        tinsert(Creator.LanguageBindings, {
            Guard = guard,
            Apply = applyFn,
        });
    end

    function Creator.SetLangForObject(index)
        if Creator.Localization and Creator.Localization.Enabled then
            local entry = Creator.LocalizationObjects[index];
            if not entry then
                return;
            end
            local translations = Creator.Localization.Translations or {};
            local defaultLang = Creator.NormalizeLangCode(Creator.Localization.DefaultLanguage) or "en";
            local langMap = translations[Creator.Language];
            local defaultMap = translations[defaultLang];
            local enMap = translations.en;
            local key = entry.TranslationId;
            if langMap and langMap[key] then
                entry.Object.Text = langMap[key];
            elseif defaultMap and defaultMap[key] then
                entry.Object.Text = defaultMap[key];
            elseif enMap and enMap[key] then
                entry.Object.Text = enMap[key];
            else
                entry.Object.Text = "[" .. tostring(key) .. "]";
            end
        end
    end

    function Creator.AddLangObject(index)
        local entry = Creator.LocalizationObjects[index];
        if not entry then
            return nil;
        end
        Creator.SetLangForObject(index);
        return entry.Object;
    end

    function Creator.ChangeTranslationKey(_, object, textValue)
        if Creator.Localization and Creator.Localization.Enabled then
            local key = string.match(textValue, "^" .. Creator.Localization.Prefix .. "(.+)");
            if key then
                local locObjs = Creator.LocalizationObjects;
                for idx = 1, #locObjs do
                    local entry = locObjs[idx];
                    if entry.Object == object then
                        entry.TranslationId = key;
                        Creator.SetLangForObject(idx);
                        return;
                    end
                end
                locObjs[#locObjs + 1] = { TranslationId = key, Object = object };
                Creator.SetLangForObject(#locObjs);
            end
        end
    end

    function Creator.UpdateLang(newLang)
        if newLang then
            Creator.Language = Creator.NormalizeLangCode(newLang) or Creator.Language;
        end
        for idx, entry in pairs(Creator.LocalizationObjects) do
            if entry.Object and entry.Object.Parent ~= nil then
                Creator.SetLangForObject(idx);
            else
                Creator.LocalizationObjects[idx] = nil;
            end
        end
        for idx, binding in pairs(Creator.LanguageBindings) do
            local alive = true;
            if typeof(binding.Guard) == "Instance" and binding.Guard.Parent == nil then
                alive = false;
            elseif binding.Guard == nil then
                alive = false;
            end
            if alive and type(binding.Apply) == "function" then
                pcall(binding.Apply, Creator.Language);
            else
                Creator.LanguageBindings[idx] = nil;
            end
        end
    end

    function Creator.SetLanguage(lang)
        local normalized = Creator.NormalizeLangCode(lang);
        if not normalized then
            return nil;
        end
        Creator.Language = normalized;
        if typeof(LoaderSettings) == "table" then
            LoaderSettings.ThaiLanguage = (normalized == "th");
            LoaderSettings.Language = normalized;
        end
        Creator.UpdateLang(normalized);
        local cbs = Creator.LanguageChangeCallbacks;
        for i = 1, #cbs do
            tspawn(Creator.SafeCallback, cbs[i], normalized);
        end
        if WindUIInstance and WindUIInstance.OnLanguageChangeFunction then
            tspawn(Creator.SafeCallback, WindUIInstance.OnLanguageChangeFunction, normalized);
        end
        return normalized;
    end

    function Creator.GetLanguage()
        return Creator.Language;
    end

    function Creator.GetLanguages()
        local loc = ensureLocalizationTable();
        local list, seen = {}, {};
        for langCode in pairs(loc.Translations) do
            local norm = Creator.NormalizeLangCode(tostring(langCode));
            if norm and not seen[norm] then
                seen[norm] = true;
                tinsert(list, norm);
            end
        end
        if not seen["en"] then
            seen["en"] = true;
            tinsert(list, "en");
        end
        if not seen["th"] then
            seen["th"] = true;
            tinsert(list, "th");
        end
        if not seen["vn"] then
            seen["vn"] = true;
            tinsert(list, "vn");
        end
        table.sort(list);
        return list;
    end

    function Creator.AddLanguage(lang, translationsMap)
        local normalized = Creator.NormalizeLangCode(lang);
        if not normalized or type(translationsMap) ~= "table" then
            return nil;
        end
        local loc = ensureLocalizationTable();
        loc.Enabled = true;
        local targetMap = loc.Translations[normalized] or {};
        for key, textVal in pairs(translationsMap) do
            targetMap[key] = textVal;
        end
        loc.Translations[normalized] = targetMap;
        if Creator.Language == normalized then
            Creator.UpdateLang(normalized);
        end
        return targetMap;
    end

    function Creator.ResolveLocalizedTable(val, lang)
        if type(val) ~= "table" then
            return val;
        end
        local langMap, fallbackVal = buildTextMap(val);
        if langMap then
            return pickFromLangMap(langMap, fallbackVal, lang or Creator.Language);
        end
        return fallbackVal;
    end

    function Creator.Icon(iconName, useDefaultFormat)
        return IconModule.Icon2(iconName, nil, useDefaultFormat ~= false);
    end

    function Creator.AddIcons(packName, iconsData)
        return IconModule.AddIcons(packName, iconsData);
    end

    function Creator.New(className, props, children)
        local inst = Instance.new(className);
        for prop, val in pairs(Creator.DefaultProperties[className] or {}) do
            inst[prop] = val;
        end

        local parentObj = nil;
        for prop, val in pairs(props or {}) do
            if prop == "Parent" then
                parentObj = val;
            elseif prop ~= "ThemeTag" then
                inst[prop] = val;
                if Creator.Localization and Creator.Localization.Enabled and prop == "Text" and type(val) == "string" then
                    local transId = string.match(val, "^" .. Creator.Localization.Prefix .. "(.+)");
                    if transId then
                        local idx = #Creator.LocalizationObjects + 1;
                        Creator.LocalizationObjects[idx] = { TranslationId = transId, Object = inst };
                        Creator.SetLangForObject(idx);
                    end
                end
            end
        end

        for _, child in pairs(children or {}) do
            if typeof(child) == "Instance" then
                child.Parent = inst;
            end
        end

        if props and props.ThemeTag then
            Creator.AddThemeObject(inst, props.ThemeTag);
        end
        if props and props.FontFace then
            Creator.AddFontObject(inst);
        end
        if parentObj then
            inst.Parent = parentObj;
        end
        return inst;
    end

    function Creator.NewRoundFrame(radius, shapeType, props, children, isButton, returnController)
        local function getShapeImage(sType)
            return Creator.Shapes[sType] or "";
        end
        local function getSliceCenter(sType)
            return sType ~= "Shadow-sm" and Rect.new(256, 256, 256, 256) or Rect.new(512, 512, 512, 512);
        end

        props = props or {};
        local frame = Creator.New(isButton and "ImageButton" or "ImageLabel", {
            Image = getShapeImage(shapeType),
            ScaleType = Enum.ScaleType.Slice,
            SliceCenter = getSliceCenter(shapeType),
            SliceScale = 1,
            BackgroundTransparency = 1,
            ThemeTag = props.ThemeTag,
        }, children);

        local parentObj = nil;
        for prop, val in pairs(props) do
            if prop == "Parent" then
                parentObj = val;
            elseif prop ~= "ThemeTag" then
                frame[prop] = val;
            end
        end
        if parentObj then
            frame.Parent = parentObj;
        end

        local function updateSliceScale(r)
            local scale = shapeType ~= "Shadow-sm" and (r / 256) or (r / 512);
            frame.SliceScale = mmax(scale, 0.0001);
        end

        local controller = {};
        function controller:SetRadius(newRadius)
            radius = newRadius;
            updateSliceScale(newRadius);
        end
        function controller:SetType(newType)
            shapeType = newType;
            frame.Image = getShapeImage(newType);
            frame.SliceCenter = getSliceCenter(newType);
            updateSliceScale(radius);
        end
        function controller:UpdateShape(newRadius, newType)
            if newType then
                shapeType = newType;
                frame.Image = getShapeImage(newType);
                frame.SliceCenter = getSliceCenter(newType);
            end
            if newRadius then
                radius = newRadius;
            end
            updateSliceScale(radius);
        end
        function controller:GetRadius()
            return radius;
        end
        function controller:GetType()
            return shapeType;
        end

        updateSliceScale(radius);
        return frame, returnController and controller or nil;
    end

    function Creator.SetDraggable(state)
        Creator.CanDraggable = state;
    end

    function Creator.Drag(target, handles, onDragChanged)
        local activeHandle = nil;
        local isDragging = false;
        local dragStart = nil;
        local startPos = nil;
        local dragObj = { CanDraggable = true };

        if not handles or typeof(handles) ~= "table" then
            handles = { target };
        end

        local function updatePosition(input)
            if not isDragging or not dragObj.CanDraggable then
                return;
            end
            local delta = input.Position - dragStart;
            local nextPos = udim2(
                startPos.X.Scale,
                startPos.X.Offset + delta.X,
                startPos.Y.Scale,
                startPos.Y.Offset + delta.Y
            );
            if not isFirstLoad then
                TweenService:Create(target, tweenNew(0.02), { Position = nextPos }):Play();
            else
                target.Position = nextPos;
            end
        end

        for i = 1, #handles do
            local handle = handles[i];
            Creator.AddSignal(handle.InputBegan, function(input)
                if
                    (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch)
                    and dragObj.CanDraggable
                then
                    if activeHandle == nil then
                        activeHandle = handle;
                        isDragging = true;
                        dragStart = input.Position;
                        startPos = target.Position;
                        if onDragChanged and typeof(onDragChanged) == "function" then
                            onDragChanged(true, activeHandle);
                        end
                        local endConn;
                        endConn = input.Changed:Connect(function()
                            if input.UserInputState == Enum.UserInputState.End then
                                isDragging = false;
                                activeHandle = nil;
                                if endConn then
                                    endConn:Disconnect();
                                    endConn = nil;
                                end
                                if onDragChanged and typeof(onDragChanged) == "function" then
                                    onDragChanged(false, nil);
                                end
                            end
                        end);
                    end
                end
            end);

            Creator.AddSignal(handle.InputChanged, function(input)
                if isDragging and activeHandle == handle then
                    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
                        updatePosition(input);
                    end
                end
            end);
        end

        Creator.AddSignal(UserInputService.InputChanged, function(input)
            if isDragging and activeHandle ~= nil then
                if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
                    updatePosition(input);
                end
            end
        end);

        function dragObj:Set(enabled)
            dragObj.CanDraggable = enabled;
        end

        return dragObj;
    end

    IconModule.Init(Creator.New, "Icon");

    function Creator.SanitizeFilename(path)
        local name = tostring(path):match("([^/]+)$") or tostring(path);
        name = name:gsub("%.[^%.]+$", "");
        name = name:gsub("[^%w%-_]", "_");
        if #name > 50 then
            name = name:sub(1, 50);
        end
        return name;
    end

    function Creator.Image(imageValue, labelName, cornerRadius, folder, category, iconThemed, tintIcon, themeTag)
        folder = folder or "Temp";
        local sanitized = Creator.SanitizeFilename(labelName or imageValue or "image");
        local isKnownIcon = IconModule.Icon(imageValue, nil, false) ~= nil;
        local shouldTint = (tintIcon ~= false) and (tintIcon == true or iconThemed == true);

        local container = Creator.New("Frame", {
            Size = UDIM2_ZERO,
            BackgroundTransparency = 1,
        }, {
            Creator.New("ImageLabel", {
                Size = UDIM2_FULL,
                BackgroundTransparency = 1,
                ScaleType = Enum.ScaleType.Crop,
                ThemeTag = (isKnownIcon or iconThemed) and { ImageColor3 = shouldTint and (themeTag or "Icon") or nil } or nil,
            }, {
                Creator.New("UICorner", { CornerRadius = udim(0, cornerRadius or 0) }),
            }),
        });

        if isKnownIcon then
            container.ImageLabel:Destroy();
            local iconFrame = IconModule.Image({
                Icon = imageValue,
                Size = UDIM2_FULL,
                Colors = { (shouldTint and (themeTag or "Icon") or false), "Button" },
            }).IconFrame;
            iconFrame.Parent = container;
        elseif type(imageValue) == "string" and string.find(imageValue, "http", 1, true) then
            local assetPath = "WindUI/" .. tostring(folder) .. "/assets/." .. tostring(category) .. "-" .. sanitized .. ".png";
            tspawn(function()
                local ok = pcall(function()
                    if Request and writefile and getcustomasset then
                        local body = Request({ Url = imageValue, Method = "GET" }).Body;
                        writefile(assetPath, body);
                        local loadedAsset = getcustomasset(assetPath);
                        if container and container.Parent and container:FindFirstChild("ImageLabel") then
                            container.ImageLabel.Image = loadedAsset;
                        end
                    elseif container and container.Parent then
                        container:Destroy();
                    end
                end);
                if not ok and container and container.Parent then
                    container:Destroy();
                end
            end);
        elseif imageValue == "" or imageValue == nil then
            container.Visible = false;
        else
            container.ImageLabel.Image = imageValue;
        end

        return container;
    end

    function Creator.Color3ToHSB(color)
        local r, g, b = color.R, color.G, color.B;
        local maxVal, minVal = mmax(r, g, b), mmin(r, g, b);
        local delta, hue = maxVal - minVal, 0;
        if delta ~= 0 then
            if maxVal == r then
                hue = ((g - b) / delta) % 6;
            elseif maxVal == g then
                hue = ((b - r) / delta) + 2;
            else
                hue = ((r - g) / delta) + 4;
            end
            hue = hue * 60;
        end
        local sat = (maxVal == 0) and 0 or (delta / maxVal);
        return { h = mfloor(hue + 0.5), s = sat, b = maxVal };
    end

    function Creator.GetPerceivedBrightness(color)
        return 0.299 * color.R + 0.587 * color.G + 0.114 * color.B;
    end

    function Creator.GetTextColorForHSB(color)
        local hsb = Creator.Color3ToHSB(color);
        if Creator.GetPerceivedBrightness(color) > 0.68 then
            return Color3.fromHSV(hsb.h / 360, 0, 0.05);
        end
        return Color3.fromHSV(hsb.h / 360, 0, 0.98);
    end

    function Creator.GetAverageColor(gradient)
        local r, g, b = 0, 0, 0;
        local keypoints = gradient.Color.Keypoints;
        local count = #keypoints;
        for i = 1, count do
            local v = keypoints[i].Value;
            r = r + v.R;
            g = g + v.G;
            b = b + v.B;
        end
        return Color3.fromRGB((r / count) * 255, (g / count) * 255, (b / count) * 255);
    end

    local New = Creator.New;

    local LocalizationModule = {};
    function LocalizationModule:New(config, creatorRef)
        local translations = {};
        for k, v in pairs(config.Translations or {}) do
            local normK = creatorRef.NormalizeLangCode and creatorRef.NormalizeLangCode(tostring(k)) or tostring(k);
            translations[normK] = v;
        end
        local loc = {
            Enabled = config.Enabled ~= false,
            Translations = translations,
            Prefix = config.Prefix or "loc:",
            DefaultLanguage = (creatorRef.NormalizeLangCode and creatorRef.NormalizeLangCode(config.DefaultLanguage))
                or config.DefaultLanguage
                or "en",
        };
        creatorRef.Localization = loc;
        if creatorRef.UpdateLang then
            creatorRef.UpdateLang();
        end
        return loc;
    end

    local NotificationModule = {
        Size = udim2(0, 300, 1, -156),
        SizeLower = udim2(0, 300, 1, -56),
        UICorner = 13,
        UIPadding = 14,
        Holder = nil,
        NotificationIndex = 0,
        Notifications = {},
    };

    function NotificationModule.Init(parent)
        local holder = { Lower = false };
        holder.Frame = New("Frame", {
            Position = udim2(1, -29, 0, 56),
            AnchorPoint = vec2(1, 0),
            Size = NotificationModule.Size,
            Parent = parent,
            BackgroundTransparency = 1,
        }, {
            New("UIListLayout", {
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Bottom,
                Padding = udim(0, 8),
            }),
            New("UIPadding", {
                PaddingBottom = udim(0, 29),
            }),
        });

        function holder.SetLower(isLower)
            holder.Lower = isLower;
            holder.Frame.Size = isLower and NotificationModule.SizeLower or NotificationModule.Size;
        end

        return holder;
    end

    function NotificationModule.New(config)
        local notif = {
            Title = config.Title or "Notification",
            Content = config.Content or nil,
            Icon = config.Icon or nil,
            IconThemed = config.IconThemed,
            Background = config.Background,
            BackgroundImageTransparency = config.BackgroundImageTransparency,
            Duration = config.Duration or 5,
            Buttons = config.Buttons or {},
            CanClose = config.CanClose ~= false,
            UIElements = {},
            Closed = false,
        };

        NotificationModule.NotificationIndex = NotificationModule.NotificationIndex + 1;
        NotificationModule.Notifications[NotificationModule.NotificationIndex] = notif;

        local iconFrame, closeBtn = nil, nil;
        if notif.Icon then
            iconFrame = Creator.Image(
                notif.Icon,
                notif.Title .. ":" .. notif.Icon,
                0,
                config.Window,
                "Notification",
                notif.IconThemed
            );
            iconFrame.Size = udim2(0, 26, 0, 26);
            iconFrame.Position = udim2(0, NotificationModule.UIPadding, 0, NotificationModule.UIPadding);
        end

        if notif.CanClose then
            local xIcon = Creator.Icon("x");
            closeBtn = New("ImageButton", {
                Image = xIcon[1] or "",
                ImageRectSize = xIcon[2].ImageRectSize,
                ImageRectOffset = xIcon[2].ImageRectPosition,
                BackgroundTransparency = 1,
                Size = udim2(0, 16, 0, 16),
                Position = udim2(1, -NotificationModule.UIPadding, 0, NotificationModule.UIPadding),
                AnchorPoint = vec2(1, 0),
                ThemeTag = { ImageColor3 = "Text" },
                ImageTransparency = 0.4,
            }, {
                New("TextButton", {
                    Size = udim2(1, 8, 1, 8),
                    BackgroundTransparency = 1,
                    AnchorPoint = VEC2_CENTER,
                    Position = UDIM2_CENTER,
                    Text = "",
                }),
            });
        end

        local progressBar = New("Frame", {
            Size = UDIM2_BOTTOM_FULL_H,
            BackgroundTransparency = 0.95,
            ThemeTag = { BackgroundColor3 = "Text" },
        });

        local textContainer = New("Frame", {
            Size = udim2(1, notif.Icon and (-28 - NotificationModule.UIPadding) or 0, 1, 0),
            Position = udim2(1, 0, 0, 0),
            AnchorPoint = vec2(1, 0),
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.Y,
        }, {
            New("UIPadding", {
                PaddingTop = udim(0, NotificationModule.UIPadding),
                PaddingLeft = udim(0, NotificationModule.UIPadding),
                PaddingRight = udim(0, NotificationModule.UIPadding),
                PaddingBottom = udim(0, NotificationModule.UIPadding),
            }),
            New("TextLabel", {
                AutomaticSize = Enum.AutomaticSize.Y,
                Size = udim2(1, -30 - NotificationModule.UIPadding, 0, 0),
                TextWrapped = true,
                TextXAlignment = Enum.TextXAlignment.Left,
                RichText = true,
                BackgroundTransparency = 1,
                TextSize = 16,
                ThemeTag = { TextColor3 = "Text" },
                Text = notif.Title,
                FontFace = getCachedFont(Creator.Font, Enum.FontWeight.Medium),
            }),
            New("UIListLayout", {
                Padding = udim(0, NotificationModule.UIPadding / 3),
            }),
        });

        if notif.Content then
            New("TextLabel", {
                AutomaticSize = Enum.AutomaticSize.Y,
                Size = udim2(1, 0, 0, 0),
                TextWrapped = true,
                TextXAlignment = Enum.TextXAlignment.Left,
                RichText = true,
                BackgroundTransparency = 1,
                TextTransparency = 0.4,
                TextSize = 15,
                ThemeTag = { TextColor3 = "Text" },
                Text = notif.Content,
                FontFace = getCachedFont(Creator.Font, Enum.FontWeight.Medium),
                Parent = textContainer,
            });
        end

        local card = Creator.NewRoundFrame(NotificationModule.UICorner, "Squircle", {
            Size = udim2(1, 0, 0, 0),
            Position = udim2(2, 0, 1, 0),
            AnchorPoint = vec2(0, 1),
            AutomaticSize = Enum.AutomaticSize.Y,
            ImageTransparency = 0.05,
            ThemeTag = { ImageColor3 = "Background" },
        }, {
            New("CanvasGroup", {
                Size = UDIM2_FULL,
                BackgroundTransparency = 1,
            }, {
                progressBar,
                New("UICorner", { CornerRadius = udim(0, NotificationModule.UICorner) }),
            }),
            New("ImageLabel", {
                Name = "Background",
                Image = notif.Background or "",
                BackgroundTransparency = 1,
                Size = UDIM2_FULL,
                ScaleType = Enum.ScaleType.Crop,
                ImageTransparency = notif.BackgroundImageTransparency or 0,
            }, {
                New("UICorner", { CornerRadius = udim(0, NotificationModule.UICorner) }),
            }),
            textContainer,
            iconFrame,
            closeBtn,
        });

        local wrapper = New("Frame", {
            BackgroundTransparency = 1,
            Size = udim2(1, 0, 0, 0),
            Parent = config.Holder,
        }, { card });

        function notif:Close()
            if not notif.Closed then
                notif.Closed = true;
                TweenService:Create(wrapper, TWEEN_QUINT_045, { Size = udim2(1, 0, 0, -8) }):Play();
                TweenService:Create(
                    card,
                    tweenNew(0.55, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
                    { Position = udim2(2, 0, 1, 0) }
                ):Play();
                twait(0.45);
                wrapper:Destroy();
            end
        end

        tspawn(function()
            twait();
            TweenService:Create(wrapper, TWEEN_QUINT_045, { Size = udim2(1, 0, 0, card.AbsoluteSize.Y) }):Play();
            TweenService:Create(card, TWEEN_QUINT_045, { Position = UDIM2_BOTTOM_FULL_H }):Play();
            if notif.Duration then
                TweenService:Create(
                    progressBar,
                    tweenNew(notif.Duration, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut),
                    { Size = UDIM2_FULL }
                ):Play();
                twait(notif.Duration);
                notif:Close();
            end
        end);

        if closeBtn then
            Creator.AddSignal(closeBtn.TextButton.MouseButton1Click, function()
                notif:Close();
            end);
        end

        return notif;
    end

    local IndicatorModule = {
        Holder = nil,
        Enabled = true,
        Position = "TopRight",
        Entries = {},
    };

    local function getValidBindLabel(bindVal)
        if type(bindVal) == "string" and bindVal ~= "" and bindVal ~= "+" and bindVal ~= "++" then
            return bindVal;
        end
        return nil;
    end

    local function applyIndicatorLayout()
        local holder = IndicatorModule.Holder;
        if not holder then
            return;
        end
        local pos = IndicatorModule.Position;
        local isRight = pos == "TopRight" or pos == "BottomRight";
        local isBottom = pos == "BottomRight" or pos == "BottomLeft";

        holder.Frame.Position = udim2(isRight and 1 or 0, isRight and -14 or 14, isBottom and 1 or 0, isBottom and -14 or 14);
        holder.Frame.AnchorPoint = vec2(isRight and 1 or 0, isBottom and 1 or 0);
        holder.Layout.HorizontalAlignment = isRight and Enum.HorizontalAlignment.Right or Enum.HorizontalAlignment.Left;
        holder.Layout.VerticalAlignment = isBottom and Enum.VerticalAlignment.Bottom or Enum.VerticalAlignment.Top;

        for _, entry in pairs(IndicatorModule.Entries) do
            if entry.Card and entry.Card.Parent then
                entry.Card.AnchorPoint = vec2(isRight and 1 or 0, 0);
                entry.Card.Position = udim2(isRight and 1 or 0, 0, 0, 0);
                if entry.AccentBar then
                    entry.AccentBar.AnchorPoint = vec2(isRight and 1 or 0, 0);
                    entry.AccentBar.Position = udim2(isRight and 1 or 0, 0, 0, 0);
                end
            end
        end
    end

    function IndicatorModule.Init(parentGui)
        local layout = New("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = udim(0, 4),
        });
        local frame = New("Frame", {
            Name = "IndicatorContainer",
            Size = udim2(0, 260, 1, -28),
            Position = udim2(1, -14, 0, 14),
            AnchorPoint = vec2(1, 0),
            BackgroundTransparency = 1,
            Visible = IndicatorModule.Enabled,
            Parent = parentGui,
        }, { layout });

        IndicatorModule.Holder = {
            Frame = frame,
            Layout = layout,
        };
        applyIndicatorLayout();
        return IndicatorModule.Holder;
    end

    function IndicatorModule.SetEnabled(enabled)
        IndicatorModule.Enabled = enabled == true;
        if IndicatorModule.Holder and IndicatorModule.Holder.Frame then
            IndicatorModule.Holder.Frame.Visible = IndicatorModule.Enabled;
        end
    end

    function IndicatorModule.SetPosition(positionName)
        if positionName == "TopRight" or positionName == "TopLeft" or positionName == "BottomRight" or positionName == "BottomLeft" then
            IndicatorModule.Position = positionName;
            applyIndicatorLayout();
        end
    end

    function IndicatorModule.Remove(key)
        local entry = IndicatorModule.Entries[key];
        if not entry then
            return;
        end
        entry.Token = entry.Token + 1;
        local token = entry.Token;
        entry.Active = false;

        local wrapper = entry.Wrapper;
        local card = entry.Card;
        local isRight = IndicatorModule.Position == "TopRight" or IndicatorModule.Position == "BottomRight";

        if isFirstLoad or not wrapper or not wrapper.Parent then
            IndicatorModule.Entries[key] = nil;
            if wrapper then
                wrapper:Destroy();
            end
            return;
        end

        TweenService:Create(
            wrapper,
            tweenNew(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            { Size = udim2(1, 0, 0, 0) }
        ):Play();
        if card then
            TweenService:Create(
                card,
                tweenNew(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
                { Position = udim2(isRight and 1 or 0, isRight and 24 or -24, 0, 0) }
            ):Play();
        end
        tspawn(function()
            twait(0.19);
            local current = IndicatorModule.Entries[key];
            if current and current.Token == token and not current.Active then
                IndicatorModule.Entries[key] = nil;
                if wrapper and wrapper.Parent then
                    wrapper:Destroy();
                end
            end
        end);
    end

    function IndicatorModule.Set(key, enabled, labelText, bindKey)
        if not IndicatorModule.Holder then
            return;
        end
        if not enabled or type(labelText) ~= "string" or labelText == "" then
            IndicatorModule.Remove(key);
            return;
        end

        local bindStr = getValidBindLabel(bindKey);
        local isRight = IndicatorModule.Position == "TopRight" or IndicatorModule.Position == "BottomRight";
        local entry = IndicatorModule.Entries[key];

        if not entry or not entry.Wrapper or not entry.Wrapper.Parent then
            local wrapper = New("Frame", {
                Name = "Indicator_" .. tostring(labelText),
                Size = udim2(1, 0, 0, 0),
                BackgroundTransparency = 1,
                ClipsDescendants = true,
                Parent = IndicatorModule.Holder.Frame,
            });

            local titleLabel = New("TextLabel", {
                BackgroundTransparency = 1,
                Text = labelText,
                TextSize = 13,
                FontFace = getCachedFont(Creator.Font, Enum.FontWeight.SemiBold),
                ThemeTag = { TextColor3 = "Text" },
                AutomaticSize = Enum.AutomaticSize.XY,
                LayoutOrder = 1,
            });

            local bindLabel = New("TextLabel", {
                BackgroundTransparency = 1,
                Text = bindStr and ("[" .. bindStr .. "]") or "",
                Visible = bindStr ~= nil,
                TextSize = 11,
                FontFace = getCachedFont(Creator.Font, Enum.FontWeight.Medium),
                ThemeTag = { TextColor3 = "Placeholder" },
                AutomaticSize = Enum.AutomaticSize.XY,
                LayoutOrder = 2,
            });

            local accentBar = New("Frame", {
                Size = udim2(0, 3, 1, 0),
                Position = udim2(isRight and 1 or 0, 0, 0, 0),
                AnchorPoint = vec2(isRight and 1 or 0, 0),
                ThemeTag = { BackgroundColor3 = "Toggle" },
            }, {
                New("UICorner", { CornerRadius = udim(1, 0) }),
            });

            local card = New("Frame", {
                Size = udim2(0, 0, 0, 26),
                AutomaticSize = Enum.AutomaticSize.X,
                AnchorPoint = vec2(isRight and 1 or 0, 0),
                Position = udim2(isRight and 1 or 0, isFirstLoad and 0 or (isRight and 24 or -24), 0, 0),
                BackgroundTransparency = 0.18,
                ThemeTag = { BackgroundColor3 = "WindowBackground" },
                Parent = wrapper,
            }, {
                New("UICorner", { CornerRadius = udim(0, 6) }),
                New("UIStroke", {
                    Thickness = 1,
                    Transparency = 0.85,
                    ThemeTag = { Color = "Outline" },
                }),
                accentBar,
                New("Frame", {
                    Size = udim2(0, 0, 1, 0),
                    AutomaticSize = Enum.AutomaticSize.X,
                    BackgroundTransparency = 1,
                }, {
                    New("UIPadding", {
                        PaddingLeft = udim(0, isRight and 9 or 11),
                        PaddingRight = udim(0, isRight and 11 or 9),
                    }),
                    New("UIListLayout", {
                        FillDirection = Enum.FillDirection.Horizontal,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = udim(0, 5),
                    }),
                    titleLabel,
                    bindLabel,
                }),
            });

            local function updateOrder()
                local w = titleLabel.TextBounds.X + (bindLabel.Visible and (bindLabel.TextBounds.X + 5) or 0);
                wrapper.LayoutOrder = -mfloor(w * 10);
            end
            Creator.AddSignal(titleLabel:GetPropertyChangedSignal("TextBounds"), updateOrder);
            Creator.AddSignal(bindLabel:GetPropertyChangedSignal("TextBounds"), updateOrder);
            tdefer(updateOrder);

            entry = {
                Wrapper = wrapper,
                Card = card,
                TitleLabel = titleLabel,
                BindLabel = bindLabel,
                AccentBar = accentBar,
                Token = 1,
                Active = true,
            };
            IndicatorModule.Entries[key] = entry;
        else
            entry.Token = entry.Token + 1;
            entry.Active = true;
            entry.TitleLabel.Text = labelText;
            entry.BindLabel.Text = bindStr and ("[" .. bindStr .. "]") or "";
            entry.BindLabel.Visible = bindStr ~= nil;
            local w = entry.TitleLabel.TextBounds.X + (entry.BindLabel.Visible and (entry.BindLabel.TextBounds.X + 5) or 0);
            entry.Wrapper.LayoutOrder = -mfloor(w * 10);
        end

        if isFirstLoad then
            entry.Wrapper.Size = udim2(1, 0, 0, 26);
            entry.Card.Position = udim2(isRight and 1 or 0, 0, 0, 0);
        else
            TweenService:Create(entry.Wrapper, TWEEN_QUINT_02, { Size = udim2(1, 0, 0, 26) }):Play();
            TweenService:Create(entry.Card, TWEEN_QUINT_02, { Position = udim2(isRight and 1 or 0, 0, 0, 0) }):Play();
        end
    end

    local WatermarkModule = {
        Enabled = false,
        RecordMode = false,
        Position = "TopLeft",
        Title = "TTJY Studio",
        Version = "1.6.62",
        ShowFPS = true,
        ShowPing = true,
        ShowUser = true,
        ShowTime = true,
        Draggable = true,
        UI = nil,
        DragCtrl = nil,
        Conn = nil,
    };

    local function makeWatermarkDivider(parent)
        return New("Frame", {
            Size = udim2(0, 1, 0, 12),
            ThemeTag = { BackgroundColor3 = "Text" },
            BackgroundTransparency = 0.85,
            Parent = parent,
        });
    end

    local function applyWatermarkCorner(posName)
        if not WatermarkModule.UI or not WatermarkModule.UI.Card then
            return;
        end
        local card = WatermarkModule.UI.Card;
        local isRight = posName == "TopRight" or posName == "BottomRight";
        local isBottom = posName == "BottomRight" or posName == "BottomLeft";
        card.AnchorPoint = vec2(isRight and 1 or 0, isBottom and 1 or 0);
        card.Position = udim2(isRight and 1 or 0, isRight and -14 or 14, isBottom and 1 or 0, isBottom and -14 or 14);
        if WatermarkModule.UI.AccentBar then
            WatermarkModule.UI.AccentBar.AnchorPoint = vec2(0, isBottom and 1 or 0);
            WatermarkModule.UI.AccentBar.Position = udim2(0, 0, isBottom and 1 or 0, 0);
        end
        if WatermarkModule.UI.ContentPadding then
            WatermarkModule.UI.ContentPadding.PaddingTop = udim(0, isBottom and 0 or 2);
            WatermarkModule.UI.ContentPadding.PaddingBottom = udim(0, isBottom and 2 or 0);
        end
    end

    local function refreshWatermarkLabels()
        local ui = WatermarkModule.UI;
        if not ui then
            return;
        end
        ui.TitleLabel.Text = WatermarkModule.Title or "TTJY Studio";
        ui.VersionLabel.Text = "v" .. tostring(WatermarkModule.Version or "1.6.62");
        ui.VersionLabel.Visible = (WatermarkModule.Version ~= nil and WatermarkModule.Version ~= "");
        if WatermarkModule.RecordMode then
            ui.UserLabel.Text = "Dev Build";
        else
            ui.UserLabel.Text = (LocalPlayer and LocalPlayer.Name) or "Developer";
        end
        ui.UserLabel.Visible = WatermarkModule.ShowUser;
        ui.UserSep.Visible = WatermarkModule.ShowUser;
        ui.FPSLabel.Visible = WatermarkModule.ShowFPS;
        ui.FPSSep.Visible = WatermarkModule.ShowFPS;
        ui.TimeLabel.Visible = WatermarkModule.ShowTime;
        ui.TimeSep.Visible = WatermarkModule.ShowTime;
    end

    function WatermarkModule.Init(parentGui, cfg)
        cfg = cfg or {};
        if cfg.Title ~= nil then WatermarkModule.Title = cfg.Title; end
        if cfg.Version ~= nil then WatermarkModule.Version = cfg.Version; end
        if cfg.Position ~= nil then WatermarkModule.Position = cfg.Position; end
        if cfg.Enabled ~= nil then WatermarkModule.Enabled = cfg.Enabled; end
        if cfg.RecordMode ~= nil then WatermarkModule.RecordMode = cfg.RecordMode; end
        if cfg.ShowFPS ~= nil then WatermarkModule.ShowFPS = cfg.ShowFPS; end
        if cfg.ShowPing ~= nil then WatermarkModule.ShowPing = cfg.ShowPing; end
        if cfg.ShowUser ~= nil then WatermarkModule.ShowUser = cfg.ShowUser; end
        if cfg.ShowTime ~= nil then WatermarkModule.ShowTime = cfg.ShowTime; end
        if cfg.Draggable ~= nil then WatermarkModule.Draggable = cfg.Draggable; end

        if WatermarkModule.UI and WatermarkModule.UI.Card then
            WatermarkModule.UI.Card:Destroy();
        end
        if WatermarkModule.Conn then
            WatermarkModule.Conn:Disconnect();
            WatermarkModule.Conn = nil;
        end

        local logoIcon = New("ImageLabel", {
            Size = udim2(0, 18, 0, 18),
            BackgroundTransparency = 1,
            Image = TTJYLogo or "",
            ScaleType = Enum.ScaleType.Fit,
            Visible = type(TTJYLogo) == "string" and TTJYLogo ~= "",
            LayoutOrder = 1,
        }, {
            New("UICorner", { CornerRadius = udim(1, 0) }),
        });

        local titleLabel = New("TextLabel", {
            BackgroundTransparency = 1,
            Text = WatermarkModule.Title,
            TextSize = 13,
            FontFace = getCachedFont(Creator.Font, Enum.FontWeight.SemiBold),
            ThemeTag = { TextColor3 = "Text" },
            AutomaticSize = Enum.AutomaticSize.XY,
            LayoutOrder = 2,
        });

        local versionLabel = New("TextLabel", {
            BackgroundTransparency = 1,
            Text = "v" .. tostring(WatermarkModule.Version),
            TextSize = 12,
            FontFace = getCachedFont(Creator.Font, Enum.FontWeight.SemiBold),
            ThemeTag = { TextColor3 = "Toggle" },
            AutomaticSize = Enum.AutomaticSize.XY,
            LayoutOrder = 3,
        });

        local fpsSep = makeWatermarkDivider();
        fpsSep.LayoutOrder = 4;
        local fpsLabel = New("TextLabel", {
            BackgroundTransparency = 1,
            Text = "60 FPS",
            TextSize = 12,
            FontFace = getCachedFont(Creator.Font, Enum.FontWeight.SemiBold),
            ThemeTag = { TextColor3 = "Text" },
            AutomaticSize = Enum.AutomaticSize.XY,
            LayoutOrder = 5,
        });

        local pingSep = makeWatermarkDivider();
        pingSep.LayoutOrder = 6;
        local pingLabel = New("TextLabel", {
            BackgroundTransparency = 1,
            Text = "0 ms",
            TextSize = 12,
            FontFace = getCachedFont(Creator.Font, Enum.FontWeight.Medium),
            ThemeTag = { TextColor3 = "Placeholder" },
            AutomaticSize = Enum.AutomaticSize.XY,
            LayoutOrder = 7,
        });

        local userSep = makeWatermarkDivider();
        userSep.LayoutOrder = 8;
        local userLabel = New("TextLabel", {
            BackgroundTransparency = 1,
            Text = "",
            TextSize = 12,
            FontFace = getCachedFont(Creator.Font, Enum.FontWeight.Medium),
            ThemeTag = { TextColor3 = "Text" },
            AutomaticSize = Enum.AutomaticSize.XY,
            LayoutOrder = 9,
        });

        local timeSep = makeWatermarkDivider();
        timeSep.LayoutOrder = 10;
        local timeLabel = New("TextLabel", {
            BackgroundTransparency = 1,
            Text = os.date("%H:%M:%S"),
            TextSize = 12,
            FontFace = getCachedFont(Creator.Font, Enum.FontWeight.Medium),
            ThemeTag = { TextColor3 = "Placeholder" },
            AutomaticSize = Enum.AutomaticSize.XY,
            LayoutOrder = 11,
        });

        local accentBar = New("Frame", {
            Size = udim2(1, 0, 0, 2),
            Position = udim2(0, 0, 0, 0),
            ThemeTag = { BackgroundColor3 = "Accent" },
        }, {
            New("UICorner", { CornerRadius = udim(1, 0) }),
        });

        local contentPadding = New("UIPadding", {
            PaddingTop = udim(0, 2),
            PaddingBottom = udim(0, 0),
            PaddingLeft = udim(0, 10),
            PaddingRight = udim(0, 10),
        });

        local card = New("Frame", {
            Name = "TTJYWatermark",
            Size = udim2(0, 0, 0, 32),
            AutomaticSize = Enum.AutomaticSize.X,
            BackgroundTransparency = 0.14,
            ThemeTag = { BackgroundColor3 = "WindowBackground" },
            ClipsDescendants = true,
            Active = true,
            Visible = WatermarkModule.Enabled,
            Parent = parentGui,
        }, {
            New("UICorner", { CornerRadius = udim(0, 8) }),
            New("UIStroke", {
                Thickness = 1,
                Transparency = 0.78,
                ThemeTag = { Color = "Outline" },
            }),
            accentBar,
            New("Frame", {
                Size = udim2(0, 0, 1, 0),
                AutomaticSize = Enum.AutomaticSize.X,
                BackgroundTransparency = 1,
            }, {
                contentPadding,
                New("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = udim(0, 8),
                }),
                logoIcon,
                titleLabel,
                versionLabel,
                fpsSep,
                fpsLabel,
                pingSep,
                pingLabel,
                userSep,
                userLabel,
                timeSep,
                timeLabel,
            }),
        });

        WatermarkModule.UI = {
            Card = card,
            AccentBar = accentBar,
            ContentPadding = contentPadding,
            TitleLabel = titleLabel,
            VersionLabel = versionLabel,
            FPSLabel = fpsLabel,
            FPSSep = fpsSep,
            PingLabel = pingLabel,
            PingSep = pingSep,
            UserLabel = userLabel,
            UserSep = userSep,
            TimeLabel = timeLabel,
            TimeSep = timeSep,
        };

        applyWatermarkCorner(WatermarkModule.Position);
        refreshWatermarkLabels();

        WatermarkModule.DragCtrl = Creator.Drag(card);
        if WatermarkModule.DragCtrl then
            WatermarkModule.DragCtrl:Set(WatermarkModule.Draggable);
        end

        local statsService = nil;
        pcall(function()
            statsService = game:GetService("Stats");
        end);

        local accumTime, frameCount = 0, 0;
        WatermarkModule.Conn = RunService.RenderStepped:Connect(function(dt)
            if not WatermarkModule.Enabled or not card or not card.Parent then
                return;
            end
            accumTime = accumTime + dt;
            frameCount = frameCount + 1;
            if accumTime < 0.25 then
                return;
            end
            local fps = mmax(1, mfloor((frameCount / accumTime) + 0.5));
            accumTime = 0;
            frameCount = 0;

            if WatermarkModule.ShowFPS then
                fpsLabel.Text = tostring(fps) .. " FPS";
            end
            if WatermarkModule.ShowPing then
                local pingMs = nil;
                if statsService then
                    local okPing, val = pcall(function()
                        return statsService.Network.ServerStatsItem["Data Ping"]:GetValue();
                    end);
                    if okPing and type(val) == "number" then
                        pingMs = mfloor(val + 0.5);
                    end
                end
                if pingMs ~= nil then
                    pingLabel.Text = tostring(pingMs) .. " ms";
                    pingLabel.Visible = true;
                    pingSep.Visible = true;
                else
                    pingLabel.Visible = false;
                    pingSep.Visible = false;
                end
            else
                pingLabel.Visible = false;
                pingSep.Visible = false;
            end
            if WatermarkModule.ShowTime then
                timeLabel.Text = os.date("%H:%M:%S");
            end
        end);

        return WatermarkModule.UI;
    end

    function WatermarkModule.SetEnabled(enabled)
        WatermarkModule.Enabled = enabled == true;
        if WatermarkModule.UI and WatermarkModule.UI.Card then
            WatermarkModule.UI.Card.Visible = WatermarkModule.Enabled;
        end
    end

    function WatermarkModule.SetPosition(posName)
        if posName == "TopLeft" or posName == "TopRight" or posName == "BottomLeft" or posName == "BottomRight" then
            WatermarkModule.Position = posName;
            applyWatermarkCorner(posName);
        end
    end

    function WatermarkModule.SetTitle(newTitle)
        if type(newTitle) == "string" and newTitle ~= "" then
            WatermarkModule.Title = newTitle;
            refreshWatermarkLabels();
        end
    end

    function WatermarkModule.SetRecordMode(enabled)
        WatermarkModule.RecordMode = enabled == true;
        refreshWatermarkLabels();
    end

    local UIButton = {};
    function UIButton.New(title, iconName, callback, variant, parent, dialogRef, fullRounded, customRadius)
        variant = variant or "Primary";
        local cornerRadius = customRadius or (not fullRounded and 10 or 99);
        local iconObj = nil;
        if iconName and iconName ~= "" then
            local iconData = Creator.Icon(iconName);
            iconObj = New("ImageLabel", {
                Image = iconData[1] or "",
                ImageRectSize = iconData[2].ImageRectSize,
                ImageRectOffset = iconData[2].ImageRectPosition,
                Size = udim2(0, 21, 0, 21),
                BackgroundTransparency = 1,
                ImageColor3 = variant == "White" and COLOR_BLACK or nil,
                ImageTransparency = variant == "White" and 0.4 or 0,
                ThemeTag = { ImageColor3 = variant ~= "White" and "Icon" or nil },
            });
        end

        local button = New("TextButton", {
            Size = UDIM2_BOTTOM_FULL_H,
            AutomaticSize = Enum.AutomaticSize.X,
            Parent = parent,
            BackgroundTransparency = 1,
        }, {
            Creator.NewRoundFrame(cornerRadius, "Squircle", {
                ThemeTag = { ImageColor3 = variant ~= "White" and "Button" or nil },
                ImageColor3 = variant == "White" and COLOR_WHITE or nil,
                Size = UDIM2_FULL,
                Name = "Squircle",
                ImageTransparency = (variant == "Primary" or variant == "White") and 0 or 1,
            }),
            Creator.NewRoundFrame(cornerRadius, "Squircle", {
                ImageColor3 = COLOR_WHITE,
                Size = UDIM2_FULL,
                Name = "Special",
                ImageTransparency = variant == "Secondary" and 0.95 or 1,
            }),
            Creator.NewRoundFrame(cornerRadius, "Shadow-sm", {
                ImageColor3 = COLOR_BLACK,
                Size = udim2(1, 3, 1, 3),
                AnchorPoint = VEC2_CENTER,
                Position = UDIM2_CENTER,
                Name = "Shadow",
                ImageTransparency = 1,
                Visible = not fullRounded,
            }),
            Creator.NewRoundFrame(cornerRadius, not fullRounded and "SquircleOutline" or "SquircleOutline2", {
                ThemeTag = { ImageColor3 = variant ~= "White" and "Outline" or nil },
                Size = UDIM2_FULL,
                ImageColor3 = variant == "White" and COLOR_BLACK or nil,
                ImageTransparency = variant == "Primary" and 0.95 or 0.85,
                Name = "SquircleOutline",
            }, {
                New("UIGradient", {
                    Rotation = 70,
                    Color = COLOR_SEQ_WHITE_3,
                    Transparency = TRANS_SEQ_EDGE_01,
                }),
            }),
            Creator.NewRoundFrame(cornerRadius, "Squircle", {
                Size = UDIM2_FULL,
                Name = "Frame",
                ThemeTag = { ImageColor3 = variant ~= "White" and "Text" or nil },
                ImageColor3 = variant == "White" and COLOR_BLACK or nil,
                ImageTransparency = 1,
            }, {
                New("UIPadding", {
                    PaddingLeft = udim(0, 16),
                    PaddingRight = udim(0, 16),
                }),
                New("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    Padding = udim(0, 8),
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                }),
                iconObj,
                New("TextLabel", {
                    BackgroundTransparency = 1,
                    FontFace = getCachedFont(Creator.Font, Enum.FontWeight.SemiBold),
                    Text = title or "Button",
                    ThemeTag = { TextColor3 = (variant ~= "Primary" and variant ~= "White") and "Text" or nil },
                    TextColor3 = variant == "Primary" and COLOR_WHITE or (variant == "White" and COLOR_BLACK or nil),
                    AutomaticSize = Enum.AutomaticSize.XY,
                    TextSize = 18,
                }),
            }),
        });

        Creator.AddSignal(button.MouseEnter, function()
            TweenService:Create(button.Frame, tweenNew(0.047), { ImageTransparency = 0.95 }):Play();
        end);
        Creator.AddSignal(button.MouseLeave, function()
            TweenService:Create(button.Frame, tweenNew(0.047), { ImageTransparency = 1 }):Play();
        end);
        Creator.AddSignal(button.MouseButton1Up, function()
            if dialogRef then
                dialogRef:Close();
            end
            if callback then
                Creator.SafeCallback(callback);
            end
        end);

        return button;
    end

    local UIInput = {};
    function UIInput.New(placeholder, iconName, parent, inputType, callback, onTextChanged, cornerRadius, clearOnFocus)
        inputType = inputType or "Input";
        local radius = cornerRadius or 10;
        local iconObj = nil;
        if iconName and iconName ~= "" then
            local iconData = Creator.Icon(iconName);
            iconObj = New("ImageLabel", {
                Image = iconData[1] or "",
                ImageRectSize = iconData[2].ImageRectSize,
                ImageRectOffset = iconData[2].ImageRectPosition,
                Size = udim2(0, 21, 0, 21),
                BackgroundTransparency = 1,
                ThemeTag = { ImageColor3 = "Icon" },
            });
        end

        local isMultiLine = inputType ~= "Input";
        local textBox = New("TextBox", {
            BackgroundTransparency = 1,
            TextSize = 17,
            FontFace = getCachedFont(Creator.Font, Enum.FontWeight.Regular),
            Size = udim2(1, iconObj and -29 or 0, 1, 0),
            PlaceholderText = placeholder,
            ClearTextOnFocus = clearOnFocus or false,
            ClipsDescendants = true,
            TextWrapped = isMultiLine,
            MultiLine = isMultiLine,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = inputType == "Input" and Enum.TextYAlignment.Center or Enum.TextYAlignment.Top,
            ThemeTag = { PlaceholderColor3 = "Placeholder", TextColor3 = "Text" },
        });

        local container = New("Frame", {
            Size = udim2(1, 0, 0, 42),
            Parent = parent,
            BackgroundTransparency = 1,
        }, {
            New("Frame", {
                Size = UDIM2_FULL,
                BackgroundTransparency = 1,
            }, {
                Creator.NewRoundFrame(radius, "Squircle", {
                    ThemeTag = { ImageColor3 = "Accent" },
                    Size = UDIM2_FULL,
                    ImageTransparency = 0.97,
                }),
                Creator.NewRoundFrame(radius, "SquircleOutline", {
                    ThemeTag = { ImageColor3 = "Outline" },
                    Size = UDIM2_FULL,
                    ImageTransparency = 0.95,
                }),
                Creator.NewRoundFrame(radius, "Squircle", {
                    Size = UDIM2_FULL,
                    Name = "Frame",
                    ImageColor3 = COLOR_WHITE,
                    ImageTransparency = 0.95,
                }, {
                    New("UIPadding", {
                        PaddingTop = udim(0, inputType == "Input" and 0 or 12),
                        PaddingLeft = udim(0, 12),
                        PaddingRight = udim(0, 12),
                        PaddingBottom = udim(0, inputType == "Input" and 0 or 12),
                    }),
                    New("UIListLayout", {
                        FillDirection = Enum.FillDirection.Horizontal,
                        Padding = udim(0, 8),
                        VerticalAlignment = inputType == "Input" and Enum.VerticalAlignment.Center or Enum.VerticalAlignment.Top,
                        HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    }),
                    iconObj,
                    textBox,
                }),
            }),
        });

        if onTextChanged then
            Creator.AddSignal(textBox:GetPropertyChangedSignal("Text"), function()
                if callback then
                    Creator.SafeCallback(callback, textBox.Text);
                end
            end);
        else
            Creator.AddSignal(textBox.FocusLost, function()
                if callback then
                    Creator.SafeCallback(callback, textBox.Text);
                end
            end);
        end

        return container;
    end

    local DialogModule = {};
    function DialogModule.Init(windowRef, parentRef)
        local instance = {
            Window = windowRef,
            Parent = parentRef,
        };

        function instance.Create(isPopup, themePrefix)
            local dialog = {
                UICorner = isPopup and 26 or 24,
                UIPadding = isPopup and 0 or 15,
                UIElements = {},
            };
            themePrefix = themePrefix or "Dialog";

            if not isPopup then
                local win = instance.Window;
                dialog.UIElements.FullScreen = New("Frame", {
                    ZIndex = 999,
                    BackgroundTransparency = 1,
                    BackgroundColor3 = fromHex("#000000"),
                    Size = UDIM2_FULL,
                    Active = false,
                    Visible = false,
                    Parent = instance.Parent or (win and win.UIElements and win.UIElements.Main and win.UIElements.Main.Main),
                }, {
                    New("UICorner", {
                        CornerRadius = udim(0, (win and win.UICorner) or 16),
                    }),
                });
            end

            dialog.UIElements.Main = New("Frame", {
                Size = udim2(0, 280, 0, 0),
                ThemeTag = { BackgroundColor3 = themePrefix .. "Background" },
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                Visible = false,
                ZIndex = 99999,
            }, {
                New("UIPadding", {
                    PaddingTop = udim(0, dialog.UIPadding),
                    PaddingLeft = udim(0, dialog.UIPadding),
                    PaddingRight = udim(0, dialog.UIPadding),
                    PaddingBottom = udim(0, dialog.UIPadding),
                }),
            });

            dialog.UIElements.MainContainer = Creator.NewRoundFrame(dialog.UICorner, "Squircle", {
                Visible = false,
                ImageTransparency = isPopup and 0.15 or 0,
                Parent = isPopup and instance.Parent or dialog.UIElements.FullScreen,
                Position = UDIM2_CENTER,
                AnchorPoint = VEC2_CENTER,
                AutomaticSize = Enum.AutomaticSize.XY,
                ThemeTag = {
                    ImageColor3 = themePrefix .. "Background",
                    ImageTransparency = themePrefix .. "BackgroundTransparency",
                },
                ZIndex = 9999,
            }, { dialog.UIElements.Main });

            function dialog:Open()
                if not isPopup then
                    dialog.UIElements.FullScreen.Visible = true;
                    dialog.UIElements.FullScreen.Active = true;
                end
                tspawn(function()
                    dialog.UIElements.MainContainer.Visible = true;
                    if not isPopup then
                        TweenService:Create(dialog.UIElements.FullScreen, TWEEN_010, { BackgroundTransparency = 0.3 }):Play();
                    end
                    TweenService:Create(dialog.UIElements.MainContainer, TWEEN_010, { ImageTransparency = 0 }):Play();
                    twait(0.05);
                    if dialog.UIElements.Main then
                        dialog.UIElements.Main.Visible = true;
                    end
                end);
            end

            function dialog:Close()
                if not isPopup then
                    TweenService:Create(dialog.UIElements.FullScreen, TWEEN_010, { BackgroundTransparency = 1 }):Play();
                    dialog.UIElements.FullScreen.Active = false;
                    tspawn(function()
                        twait(0.1);
                        if dialog.UIElements.FullScreen then
                            dialog.UIElements.FullScreen.Visible = false;
                        end
                    end);
                end
                dialog.UIElements.Main.Visible = false;
                TweenService:Create(dialog.UIElements.MainContainer, TWEEN_010, { ImageTransparency = 1 }):Play();
                tspawn(function()
                    twait(0.1);
                    if not isPopup and dialog.UIElements.FullScreen then
                        dialog.UIElements.FullScreen:Destroy();
                    elseif dialog.UIElements.MainContainer then
                        dialog.UIElements.MainContainer:Destroy();
                    end
                end);
            end

            return dialog;
        end

        return instance;
    end

    local function createAcrylicBlur()
        local function hitPlane(planePos, planeNormal, rayOrigin, rayDirection)
            local v = rayOrigin - planePos;
            local num = (planeNormal.X * v.X) + (planeNormal.Y * v.Y) + (planeNormal.Z * v.Z);
            local den = (planeNormal.X * rayDirection.X) + (planeNormal.Y * rayDirection.Y) + (planeNormal.Z * rayDirection.Z);
            local t = -num / den;
            return rayOrigin + (t * rayDirection), t;
        end

        local blur = {};
        local frame = New("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
        });

        local part = Instance.new("Part");
        part.Name = "TTJY_AcrylicPart";
        part.Material = Enum.Material.Glass;
        part.Transparency = 0.99;
        part.Reflectance = 1;
        part.CastShadow = false;
        part.Anchored = true;
        part.CanCollide = false;
        part.CanQuery = false;
        part.Size = Vector3.new(1, 1, 1) * 0.01;
        part.Color = COLOR_BLACK;
        part.Parent = workspace;

        local dof = Instance.new("DepthOfFieldEffect");
        dof.Enabled = true;
        dof.FarIntensity = 1;
        dof.FocusDistance = 0;
        dof.InFocusRadius = 500;
        dof.NearIntensity = 1;
        dof.Parent = Lighting;

        local surfaceGui = Instance.new("SurfaceGui");
        surfaceGui.AlwaysOnTop = true;
        surfaceGui.Adornee = part;
        surfaceGui.Active = true;
        surfaceGui.Face = Enum.NormalId.Front;
        surfaceGui.ZIndexBehavior = Enum.ZIndexBehavior.Global;
        surfaceGui.Parent = part;

        local blockMesh = Instance.new("BlockMesh");
        blockMesh.Parent = part;

        local isEnabled = true;
        local conn = RunService.RenderStepped:Connect(function()
            if not isEnabled then
                return;
            end
            local cam = getCamera();
            if not cam then
                return;
            end
            dof.Enabled = true;
            local corner0 = frame.AbsolutePosition;
            local corner1 = corner0 + frame.AbsoluteSize;
            if corner1.X <= corner0.X or corner1.Y <= corner0.Y then
                return;
            end
            local ray0 = cam:ScreenPointToRay(corner0.X, corner0.Y, 1);
            local ray1 = cam:ScreenPointToRay(corner1.X, corner1.Y, 1);
            local planeOrigin = cam.CFrame.Position + cam.CFrame.LookVector * (0.05 - cam.NearPlaneZ);
            local planeNormal = cam.CFrame.LookVector;
            local pos0 = hitPlane(planeOrigin, planeNormal, ray0.Origin, ray0.Direction);
            local pos1 = hitPlane(planeOrigin, planeNormal, ray1.Origin, ray1.Direction);
            pos0 = cam.CFrame:PointToObjectSpace(pos0);
            pos1 = cam.CFrame:PointToObjectSpace(pos1);
            local size = pos1 - pos0;
            local center = (pos0 + pos1) / 2;
            blockMesh.Offset = center;
            blockMesh.Scale = size / 0.0101;
            part.CFrame = cam.CFrame;
        end);

        part.Destroying:Connect(function()
            isEnabled = false;
            if conn then
                conn:Disconnect();
                conn = nil;
            end
            pcall(function()
                dof:Destroy();
            end);
            pcall(function()
                surfaceGui:Destroy();
            end);
        end);

        function blur.AddParent(parentObj)
            Creator.AddSignal(parentObj:GetPropertyChangedSignal("Visible"), function()
                blur.SetVisibility(parentObj.Visible and (not WindUIInstance or not WindUIInstance.Window or WindUIInstance.Window.Acrylic));
            end);
        end

        function blur.SetVisibility(visible)
            isEnabled = visible == true;
            part.Transparency = isEnabled and 0.99 or 1;
            dof.Enabled = isEnabled;
        end

        blur.Frame = frame;
        blur.Model = part;
        return blur;
    end

    local function createAcrylicPaint(config)
        local paint = {};
        paint.Frame = New("Frame", {
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            BackgroundColor3 = COLOR_WHITE,
            BorderSizePixel = 0,
        }, {
            New("UICorner", { CornerRadius = udim(0, 8) }),
            New("Frame", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Name = "Background",
                ThemeTag = { BackgroundColor3 = "AcrylicMain" },
            }, {
                New("UICorner", { CornerRadius = udim(0, 8) }),
            }),
            New("Frame", {
                BackgroundColor3 = COLOR_WHITE,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
            }),
            New("ImageLabel", {
                Image = (getScaryAC2() and "") or "rbxassetid://9968344105",
                ImageTransparency = 0.98,
                ScaleType = Enum.ScaleType.Tile,
                TileSize = udim2(0, 128, 0, 128),
                Size = UDim2.fromScale(1, 1),
                BackgroundTransparency = 1,
            }, {
                New("UICorner", { CornerRadius = udim(0, 8) }),
            }),
            New("ImageLabel", {
                Image = (getScaryAC2() and "") or "rbxassetid://9968344227",
                ImageTransparency = 0.9,
                ScaleType = Enum.ScaleType.Tile,
                TileSize = udim2(0, 128, 0, 128),
                Size = UDim2.fromScale(1, 1),
                BackgroundTransparency = 1,
                ThemeTag = { ImageTransparency = "AcrylicNoise" },
            }, {
                New("UICorner", { CornerRadius = udim(0, 8) }),
            }),
            New("Frame", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                ZIndex = 2,
            }),
        });

        local blur = nil;
        twait();
        if config and config.UseAcrylic then
            blur = createAcrylicBlur();
            blur.Frame.Parent = paint.Frame;
            paint.Model = blur.Model;
            paint.AddParent = blur.AddParent;
            paint.SetVisibility = blur.SetVisibility;
        end
        return paint, blur;
    end

    local AcrylicModule = {
        AcrylicBlur = createAcrylicBlur,
        AcrylicPaint = createAcrylicPaint,
    };
    function AcrylicModule.init() end
    function AcrylicModule.Enable() end
    function AcrylicModule.Disable() end

    local PopupModule = {};
    function PopupModule.new(config)
        local popup = {
            Title = config.Title or "Dialog",
            Content = config.Content,
            Icon = config.Icon,
            IconThemed = config.IconThemed,
            Thumbnail = config.Thumbnail,
            Buttons = config.Buttons or {},
            IconSize = 22,
        };

        local dialogFactory = DialogModule.Init(nil, config.WindUI.ScreenGui.Popups);
        local dialog = dialogFactory.Create(true, "Popup");
        local thumbWidth = 200;
        local popupWidth = (popup.Thumbnail and popup.Thumbnail.Image) and (430 + (thumbWidth / 2)) or 430;

        dialog.UIElements.Main.AutomaticSize = Enum.AutomaticSize.Y;
        dialog.UIElements.Main.Size = udim2(0, popupWidth, 0, 0);

        local iconObj = nil;
        if popup.Icon then
            iconObj = Creator.Image(
                popup.Icon,
                popup.Title .. ":" .. popup.Icon,
                0,
                (config.WindUI.Window and config.WindUI.Window.Folder) or "Temp",
                "Popup",
                true,
                popup.IconThemed,
                "PopupIcon"
            );
            iconObj.Size = udim2(0, popup.IconSize, 0, popup.IconSize);
            iconObj.LayoutOrder = -1;
        end

        local titleLabel = New("TextLabel", {
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
            Text = popup.Title,
            TextXAlignment = Enum.TextXAlignment.Left,
            FontFace = getCachedFont(Creator.Font, Enum.FontWeight.SemiBold),
            ThemeTag = { TextColor3 = "PopupTitle" },
            TextSize = 20,
            TextWrapped = true,
            Size = udim2(1, iconObj and (-popup.IconSize - 14) or 0, 0, 0),
        });

        local headerRow = New("Frame", {
            AutomaticSize = Enum.AutomaticSize.Y,
            Size = udim2(1, 0, 0, 0),
            BackgroundTransparency = 1,
        }, {
            New("Frame", {
                BackgroundTransparency = 1,
                AutomaticSize = Enum.AutomaticSize.XY,
            }, {
                New("UIListLayout", {
                    Padding = udim(0, 14),
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                }),
                iconObj,
                titleLabel,
            }),
        });

        local contentLabel = nil;
        if popup.Content and popup.Content ~= "" then
            contentLabel = New("TextLabel", {
                Size = udim2(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                FontFace = getCachedFont(Creator.Font, Enum.FontWeight.Medium),
                TextXAlignment = Enum.TextXAlignment.Left,
                Text = popup.Content,
                TextSize = 18,
                TextTransparency = 0.2,
                ThemeTag = { TextColor3 = "PopupContent" },
                BackgroundTransparency = 1,
                RichText = true,
                TextWrapped = true,
            });
        end

        local buttonsRow = New("Frame", {
            Size = udim2(1, 0, 0, 42),
            BackgroundTransparency = 1,
        }, {
            New("UIListLayout", {
                Padding = udim(0, 9),
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Right,
            }),
        });

        local thumbFrame = nil;
        if popup.Thumbnail and popup.Thumbnail.Image then
            local thumbTitle = nil;
            if popup.Thumbnail.Title then
                thumbTitle = New("TextLabel", {
                    Text = popup.Thumbnail.Title,
                    ThemeTag = { TextColor3 = "Text" },
                    TextSize = 18,
                    FontFace = getCachedFont(Creator.Font, Enum.FontWeight.Medium),
                    BackgroundTransparency = 1,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    AnchorPoint = VEC2_CENTER,
                    Position = UDIM2_CENTER,
                });
            end
            thumbFrame = New("ImageLabel", {
                Image = popup.Thumbnail.Image,
                BackgroundTransparency = 1,
                Size = udim2(0, thumbWidth, 1, 0),
                Parent = dialog.UIElements.Main,
                ScaleType = Enum.ScaleType.Crop,
            }, {
                thumbTitle,
                New("UICorner", { CornerRadius = udim(0, 0) }),
            });
        end

        New("Frame", {
            Size = udim2(1, thumbFrame and -thumbWidth or 0, 1, 0),
            Position = udim2(0, thumbFrame and thumbWidth or 0, 0, 0),
            BackgroundTransparency = 1,
            Parent = dialog.UIElements.Main,
        }, {
            New("Frame", {
                Size = UDIM2_FULL,
                BackgroundTransparency = 1,
            }, {
                New("UIListLayout", {
                    Padding = udim(0, 18),
                    FillDirection = Enum.FillDirection.Vertical,
                }),
                headerRow,
                contentLabel,
                buttonsRow,
                New("UIPadding", {
                    PaddingTop = udim(0, 16),
                    PaddingLeft = udim(0, 16),
                    PaddingRight = udim(0, 16),
                    PaddingBottom = udim(0, 16),
                }),
            }),
        });

        local pBtns = popup.Buttons;
        for i = 1, #pBtns do
            local btnConfig = pBtns[i];
            UIButton.New(btnConfig.Title, btnConfig.Icon, btnConfig.Callback, btnConfig.Variant, buttonsRow, dialog);
        end

        dialog:Open();
        return popup;
    end

    local function getThemes(windUI)
        return {
            Dark = {
                Name = "Dark",
                Accent = windUI:Gradient({
                    ["0"] = { Color = fromHex("#800000"), Transparency = 0 },
                    ["50"] = { Color = fromHex("#ff003c"), Transparency = 0 },
                    ["100"] = { Color = fromHex("#800000"), Transparency = 0 },
                }, { Rotation = 90 }),
                Background = windUI:Gradient({
                    ["0"] = { Color = fromHex("#08080c"), Transparency = 0.1 },
                    ["100"] = { Color = fromHex("#121220"), Transparency = 0.08 },
                }, { Rotation = 45 }),
                BackgroundTransparency = 0.1,
                Outline = fromHex("#ff003c"),
                Text = fromHex("#ffffff"),
                Placeholder = fromHex("#73738c"),
                Button = fromHex("#ff003c"),
                Icon = fromHex("#ffffff"),
                Hover = fromHex("#ffffff"),
                WindowBackground = fromHex("#000000"),
                WindowShadow = fromHex("#000000"),
                WindowTopbarButtonIcon = fromHex("#ff4d4d"),
                WindowTopbarTitle = fromHex("#ffffff"),
                WindowTopbarAuthor = fromHex("#ff003c"),
                WindowTopbarIcon = fromHex("#ffffff"),
                DialogBackground = fromHex("#0f0f14"),
                DialogBackgroundTransparency = 0.05,
                DialogTitle = fromHex("#ffffff"),
                DialogContent = fromHex("#d0d0d0"),
                DialogIcon = fromHex("#ff003c"),
                PopupBackground = fromHex("#0f0f14"),
                PopupBackgroundTransparency = 0.05,
                PopupTitle = fromHex("#ffffff"),
                PopupContent = fromHex("#d0d0d0"),
                PopupIcon = fromHex("#ff003c"),
                TabBackground = fromHex("#ff003c"),
                TabTitle = fromHex("#ffffff"),
                TabIcon = fromHex("#ffffff"),
                ElementBackground = windUI:Gradient({
                    ["0"] = { Color = fromHex("#000000"), Transparency = 0 },
                    ["80"] = { Color = fromHex("#000000"), Transparency = 0 },
                    ["100"] = { Color = fromHex("#ffffff"), Transparency = 0.2 },
                }, { Rotation = 180 }),
                ElementTitle = fromHex("#ffffff"),
                ElementDesc = fromHex("#a0b0b0"),
                ElementIcon = fromHex("#ff003c"),
                PageBackgroundTransparency = 1,
                GroupBackgroundTransparency = 0.93,
                GroupBackground = Color3.fromRGB(117, 117, 117),
                Toggle = fromHex("#ff003c"),
                ToggleBar = fromHex("#ffffff"),
                Checkbox = fromHex("#ff003c"),
                CheckboxIcon = fromHex("#ffffff"),
                Slider = fromHex("#ff003c"),
                SliderThumb = fromHex("#ffffff"),
            },
            Light = {
                Name = "Light",
                Accent = windUI:Gradient({
                    ["0"] = { Color = fromHex("#F8FAFC"), Transparency = 0 },
                    ["100"] = { Color = fromHex("#EEF2F7"), Transparency = 0 },
                }, { Rotation = 135 }),
                Background = windUI:Gradient({
                    ["0"] = { Color = fromHex("#F8FAFC"), Transparency = 0 },
                    ["100"] = { Color = fromHex("#EDF1F7"), Transparency = 0 },
                }, { Rotation = 135 }),
                BackgroundTransparency = 0,
                Dialog = fromHex("#FFFFFF"),
                DialogBackground = fromHex("#FFFFFF"),
                DialogBackgroundTransparency = 0.02,
                DialogTitle = fromHex("#0F172A"),
                DialogContent = fromHex("#475569"),
                DialogIcon = fromHex("#007AFF"),
                PopupBackground = fromHex("#FFFFFF"),
                PopupBackgroundTransparency = 0.02,
                PopupTitle = fromHex("#0F172A"),
                PopupContent = fromHex("#475569"),
                PopupIcon = fromHex("#007AFF"),
                Outline = fromHex("#94A3B8"),
                Text = fromHex("#0F172A"),
                Placeholder = fromHex("#64748B"),
                Button = fromHex("#007AFF"),
                Icon = fromHex("#334155"),
                Hover = fromHex("#0F172A"),
                WindowBackground = fromHex("#F1F5F9"),
                WindowShadow = fromHex("#64748B"),
                WindowTopbarTitle = fromHex("#0F172A"),
                WindowTopbarAuthor = fromHex("#64748B"),
                WindowTopbarIcon = fromHex("#007AFF"),
                WindowTopbarButtonIcon = fromHex("#475569"),
                TabBackground = fromHex("#0F172A"),
                TabTitle = fromHex("#0F172A"),
                TabIcon = fromHex("#334155"),
                ElementBackground = fromHex("#FFFFFF"),
                ElementBackgroundTransparency = 0.06,
                PillBackground = fromHex("#FFFFFF"),
                PillBackgroundTransparency = 0.08,
                ElementTitle = fromHex("#0F172A"),
                ElementDesc = fromHex("#475569"),
                ElementIcon = fromHex("#334155"),
                GroupBackground = fromHex("#E2E8F0"),
                GroupBackgroundTransparency = 0.45,
                Toggle = fromHex("#007AFF"),
                ToggleBar = fromHex("#FFFFFF"),
                Checkbox = fromHex("#007AFF"),
                CheckboxIcon = fromHex("#FFFFFF"),
                Slider = fromHex("#007AFF"),
                SliderThumb = fromHex("#FFFFFF"),
                Primary = fromHex("#007AFF"),
                Tooltip = fromHex("#1E293B"),
                TooltipText = fromHex("#FFFFFF"),
            },
            Rose = {
                Name = "Rose",
                Accent = fromHex("#be185d"),
                Dialog = fromHex("#4c0519"),
                Outline = fromHex("#fecdd3"),
                Text = fromHex("#fdf2f8"),
                Placeholder = fromHex("#d67aa6"),
                Background = fromHex("#1f0308"),
                Button = fromHex("#e11d48"),
                Icon = fromHex("#fb7185"),
            },
            Plant = {
                Name = "Plant",
                Accent = fromHex("#166534"),
                Dialog = fromHex("#052e16"),
                Outline = fromHex("#bbf7d0"),
                Text = fromHex("#f0fdf4"),
                Placeholder = fromHex("#4fbf7a"),
                Background = fromHex("#0a1b0f"),
                Button = fromHex("#16a34a"),
                Icon = fromHex("#4ade80"),
            },
            Red = {
                Name = "Red",
                Accent = fromHex("#991b1b"),
                Dialog = fromHex("#450a0a"),
                Outline = fromHex("#fecaca"),
                Text = fromHex("#fef2f2"),
                Placeholder = fromHex("#d95353"),
                Background = fromHex("#1c0606"),
                Button = fromHex("#dc2626"),
                Icon = fromHex("#ef4444"),
            },
            Indigo = {
                Name = "Indigo",
                Accent = fromHex("#3730a3"),
                Dialog = fromHex("#1e1b4b"),
                Outline = fromHex("#c7d2fe"),
                Text = fromHex("#f1f5f9"),
                Placeholder = fromHex("#7078d9"),
                Background = fromHex("#0f0a2e"),
                Button = fromHex("#4f46e5"),
                Icon = fromHex("#6366f1"),
            },
            Sky = {
                Name = "Sky",
                Accent = fromHex("#0369a1"),
                Dialog = fromHex("#0c4a6e"),
                Outline = fromHex("#bae6fd"),
                Text = fromHex("#f0f9ff"),
                Placeholder = fromHex("#4fb6d9"),
                Background = fromHex("#041f2e"),
                Button = fromHex("#0284c7"),
                Icon = fromHex("#0ea5e9"),
            },
            Violet = {
                Name = "Violet",
                Accent = fromHex("#6d28d9"),
                Dialog = fromHex("#3c1361"),
                Outline = fromHex("#ddd6fe"),
                Text = fromHex("#faf5ff"),
                Placeholder = fromHex("#8f7ee0"),
                Background = fromHex("#1e0a3e"),
                Button = fromHex("#7c3aed"),
                Icon = fromHex("#8b5cf6"),
            },
            Amber = {
                Name = "Amber",
                Accent = fromHex("#b45309"),
                Dialog = fromHex("#451a03"),
                Outline = fromHex("#fde68a"),
                Text = fromHex("#fffbeb"),
                Placeholder = fromHex("#d1a326"),
                Background = fromHex("#1c1003"),
                Button = fromHex("#d97706"),
                Icon = fromHex("#f59e0b"),
            },
            Emerald = {
                Name = "Emerald",
                Accent = fromHex("#047857"),
                Dialog = fromHex("#022c22"),
                Outline = fromHex("#a7f3d0"),
                Text = fromHex("#ecfdf5"),
                Placeholder = fromHex("#3fbf8f"),
                Background = fromHex("#011411"),
                Button = fromHex("#059669"),
                Icon = fromHex("#10b981"),
            },
            Midnight = {
                Name = "Midnight",
                Accent = fromHex("#1e3a8a"),
                Dialog = fromHex("#0c1e42"),
                Outline = fromHex("#bfdbfe"),
                Text = fromHex("#dbeafe"),
                Placeholder = fromHex("#2f74d1"),
                Background = fromHex("#0a0f1e"),
                Button = fromHex("#2563eb"),
                Icon = fromHex("#3b82f6"),
            },
            Crimson = {
                Name = "Crimson",
                Accent = fromHex("#b91c1c"),
                Dialog = fromHex("#450a0a"),
                Outline = fromHex("#fca5a5"),
                Text = fromHex("#fef2f2"),
                Placeholder = fromHex("#6f757b"),
                Background = fromHex("#0c0404"),
                Button = fromHex("#991b1b"),
                Icon = fromHex("#dc2626"),
            },
            MonokaiPro = {
                Name = "Monokai Pro",
                Accent = fromHex("#fc9867"),
                Dialog = fromHex("#1e1e1e"),
                Outline = fromHex("#78dce8"),
                Text = fromHex("#fcfcfa"),
                Placeholder = fromHex("#6f6f6f"),
                Background = fromHex("#191622"),
                Button = fromHex("#ab9df2"),
                Icon = fromHex("#a9dc76"),
            },
            CottonCandy = {
                Name = "Cotton Candy",
                Accent = fromHex("#ec4899"),
                Dialog = fromHex("#2d1b3d"),
                Outline = fromHex("#f9a8d4"),
                Text = fromHex("#fdf2f8"),
                Placeholder = fromHex("#8a5fd3"),
                Background = fromHex("#1a0b2e"),
                Button = fromHex("#d946ef"),
                Icon = fromHex("#06b6d4"),
            },
            Rainbow = {
                Name = "Rainbow",
                Accent = windUI:Gradient({
                    ["0"] = { Color = fromHex("#00ff41"), Transparency = 0 },
                    ["33"] = { Color = fromHex("#00ffff"), Transparency = 0 },
                    ["66"] = { Color = fromHex("#0080ff"), Transparency = 0 },
                    ["100"] = { Color = fromHex("#8000ff"), Transparency = 0 },
                }, { Rotation = 45 }),
                Dialog = windUI:Gradient({
                    ["0"] = { Color = fromHex("#ff0080"), Transparency = 0 },
                    ["25"] = { Color = fromHex("#8000ff"), Transparency = 0 },
                    ["50"] = { Color = fromHex("#0080ff"), Transparency = 0 },
                    ["75"] = { Color = fromHex("#00ff80"), Transparency = 0 },
                    ["100"] = { Color = fromHex("#ff8000"), Transparency = 0 },
                }, { Rotation = 135 }),
                Outline = fromHex("#ffffff"),
                Text = fromHex("#ffffff"),
                Placeholder = fromHex("#00ff80"),
                Background = windUI:Gradient({
                    ["0"] = { Color = fromHex("#ff0040"), Transparency = 0 },
                    ["20"] = { Color = fromHex("#ff4000"), Transparency = 0 },
                    ["40"] = { Color = fromHex("#ffff00"), Transparency = 0 },
                    ["60"] = { Color = fromHex("#00ff40"), Transparency = 0 },
                    ["80"] = { Color = fromHex("#0040ff"), Transparency = 0 },
                    ["100"] = { Color = fromHex("#4000ff"), Transparency = 0 },
                }, { Rotation = 90 }),
                Button = windUI:Gradient({
                    ["0"] = { Color = fromHex("#ff0080"), Transparency = 0 },
                    ["25"] = { Color = fromHex("#ff8000"), Transparency = 0 },
                    ["50"] = { Color = fromHex("#ffff00"), Transparency = 0 },
                    ["75"] = { Color = fromHex("#80ff00"), Transparency = 0 },
                    ["100"] = { Color = fromHex("#00ffff"), Transparency = 0 },
                }, { Rotation = 60 }),
                Icon = fromHex("#ffffff"),
            },
        };
    end

    local LabelPill = {};
    function LabelPill.New(text, iconName, parent, isPlaceholder, cornerRadius)
        local radius = cornerRadius or 10;
        local iconObj = nil;
        if iconName and iconName ~= "" then
            local iconData = Creator.Icon(iconName);
            iconObj = New("ImageLabel", {
                Image = iconData[1] or "",
                ImageRectSize = iconData[2].ImageRectSize,
                ImageRectOffset = iconData[2].ImageRectPosition,
                Size = udim2(0, 21, 0, 21),
                BackgroundTransparency = 1,
                ThemeTag = { ImageColor3 = "Icon" },
            });
        end

        local textLabel = New("TextLabel", {
            BackgroundTransparency = 1,
            TextSize = 17,
            FontFace = getCachedFont(Creator.Font, Enum.FontWeight.Regular),
            Size = udim2(1, iconObj and -29 or 0, 1, 0),
            TextXAlignment = Enum.TextXAlignment.Left,
            ThemeTag = { TextColor3 = isPlaceholder and "Placeholder" or "Text" },
            Text = text or "",
        });

        return New("TextButton", {
            Size = udim2(1, 0, 0, 42),
            Parent = parent,
            BackgroundTransparency = 1,
            Text = "",
        }, {
            New("Frame", {
                Size = UDIM2_FULL,
                BackgroundTransparency = 1,
            }, {
                Creator.NewRoundFrame(radius, "Squircle", {
                    ThemeTag = { ImageColor3 = "Accent" },
                    Size = UDIM2_FULL,
                    ImageTransparency = 0.97,
                }),
                Creator.NewRoundFrame(radius, "SquircleOutline", {
                    ThemeTag = { ImageColor3 = "Outline" },
                    Size = UDIM2_FULL,
                    ImageTransparency = 0.85,
                }, {
                    New("UIGradient", {
                        Rotation = 70,
                        Color = COLOR_SEQ_WHITE_3,
                        Transparency = TRANS_SEQ_EDGE_01,
                    }),
                }),
                Creator.NewRoundFrame(radius, "Squircle", {
                    Size = UDIM2_FULL,
                    Name = "Frame",
                    ThemeTag = {
                        ImageColor3 = "PillBackground",
                        ImageTransparency = "PillBackgroundTransparency",
                    },
                }, {
                    New("UIPadding", {
                        PaddingLeft = udim(0, 12),
                        PaddingRight = udim(0, 12),
                    }),
                    New("UIListLayout", {
                        FillDirection = Enum.FillDirection.Horizontal,
                        Padding = udim(0, 8),
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    }),
                    iconObj,
                    textLabel,
                }),
            }),
        });
    end

    local ScrollbarModule = {};
    function ScrollbarModule.New(scrollingFrame, parent, _, width)
        local track = New("Frame", {
            Size = udim2(0, width, 1, 0),
            BackgroundTransparency = 1,
            Position = udim2(1, 0, 0, 0),
            AnchorPoint = vec2(1, 0),
            Parent = parent,
            ZIndex = 999,
            Active = true,
        });

        local thumb = Creator.NewRoundFrame(width / 2, "Squircle", {
            Size = udim2(1, 0, 0, 0),
            ImageTransparency = 0.85,
            Parent = track,
        });

        local dragHitbox = New("Frame", {
            Size = udim2(1, 12, 1, 12),
            Position = UDIM2_CENTER,
            AnchorPoint = VEC2_CENTER,
            BackgroundTransparency = 1,
            Active = true,
            ZIndex = 999,
            Parent = thumb,
        });

        local isDragging = false;
        local dragOffset = 0;

        local function updateThumbSize()
            local canvasH = scrollingFrame.AbsoluteCanvasSize.Y;
            local windowH = scrollingFrame.AbsoluteWindowSize.Y;
            if canvasH <= windowH or canvasH <= 0 then
                thumb.Visible = false;
                return;
            end
            local ratio = mclamp(windowH / canvasH, 0.1, 1);
            thumb.Size = udim2(1, 0, ratio, 0);
            thumb.Visible = true;
        end

        local function updateCanvasFromThumb()
            local thumbScale = thumb.Position.Y.Scale;
            local maxScroll = mmax(scrollingFrame.AbsoluteCanvasSize.Y - scrollingFrame.AbsoluteWindowSize.Y, 0);
            if maxScroll <= 0 then
                return;
            end
            local maxScale = mmax(1 - thumb.Size.Y.Scale, 0);
            if maxScale <= 0 then
                return;
            end
            scrollingFrame.CanvasPosition = vec2(scrollingFrame.CanvasPosition.X, (thumbScale / maxScale) * maxScroll);
        end

        local function updateThumbFromCanvas()
            if isDragging then
                return;
            end
            local maxScroll = mmax(scrollingFrame.AbsoluteCanvasSize.Y - scrollingFrame.AbsoluteWindowSize.Y, 0);
            if maxScroll <= 0 then
                thumb.Position = UDIM2_ZERO;
                return;
            end
            local scrollRatio = scrollingFrame.CanvasPosition.Y / maxScroll;
            local maxScale = mmax(1 - thumb.Size.Y.Scale, 0);
            local thumbScale = mclamp(scrollRatio * maxScale, 0, maxScale);
            thumb.Position = udim2(0, 0, thumbScale, 0);
        end

        Creator.AddSignal(track.InputBegan, function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                local thumbTop = thumb.AbsolutePosition.Y;
                local thumbBottom = thumbTop + thumb.AbsoluteSize.Y;
                if not (input.Position.Y >= thumbTop and input.Position.Y <= thumbBottom) then
                    local trackH = track.AbsoluteSize.Y;
                    local thumbH = thumb.AbsoluteSize.Y;
                    local usableH = trackH - thumbH;
                    if usableH > 0 then
                        local relY = input.Position.Y - track.AbsolutePosition.Y - (thumbH / 2);
                        local newScale = mclamp(relY / usableH, 0, 1 - thumb.Size.Y.Scale);
                        thumb.Position = udim2(0, 0, newScale, 0);
                        updateCanvasFromThumb();
                    end
                end
            end
        end);

        Creator.AddSignal(dragHitbox.InputBegan, function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                isDragging = true;
                dragOffset = input.Position.Y - thumb.AbsolutePosition.Y;
                local moveConn, endConn;
                moveConn = UserInputService.InputChanged:Connect(function(moveInput)
                    if
                        moveInput.UserInputType == Enum.UserInputType.MouseMovement
                        or moveInput.UserInputType == Enum.UserInputType.Touch
                    then
                        local trackH = track.AbsoluteSize.Y;
                        local thumbH = thumb.AbsoluteSize.Y;
                        local usableH = trackH - thumbH;
                        if usableH > 0 then
                            local relY = moveInput.Position.Y - track.AbsolutePosition.Y - dragOffset;
                            local newScale = mclamp(relY / usableH, 0, 1 - thumb.Size.Y.Scale);
                            thumb.Position = udim2(0, 0, newScale, 0);
                            updateCanvasFromThumb();
                        end
                    end
                end);
                endConn = UserInputService.InputEnded:Connect(function(endInput)
                    if
                        endInput.UserInputType == Enum.UserInputType.MouseButton1
                        or endInput.UserInputType == Enum.UserInputType.Touch
                    then
                        isDragging = false;
                        if moveConn then
                            moveConn:Disconnect();
                            moveConn = nil;
                        end
                        if endConn then
                            endConn:Disconnect();
                            endConn = nil;
                        end
                    end
                end);
            end
        end);

        Creator.AddSignal(scrollingFrame:GetPropertyChangedSignal("AbsoluteWindowSize"), function()
            updateThumbSize();
            updateThumbFromCanvas();
        end);
        Creator.AddSignal(scrollingFrame:GetPropertyChangedSignal("AbsoluteCanvasSize"), function()
            updateThumbSize();
            updateThumbFromCanvas();
        end);
        Creator.AddSignal(scrollingFrame:GetPropertyChangedSignal("CanvasPosition"), function()
            if not isDragging then
                updateThumbFromCanvas();
            end
        end);

        updateThumbSize();
        updateThumbFromCanvas();
        return track;
    end

    local TagModule = {};
    function TagModule:New(config, parent)
        local tag = {
            Title = config.Title or "Tag",
            Icon = config.Icon,
            Color = config.Color or fromHex("#315dff"),
            Radius = config.Radius or 999,
            TagFrame = nil,
            Height = 26,
            Padding = 10,
            TextSize = 14,
            IconSize = 16,
        };

        local iconObj, gradientObj = nil, nil;
        if tag.Icon then
            iconObj = Creator.Image(tag.Icon, tag.Icon, 0, config.Window, "Tag", false);
            iconObj.Size = udim2(0, tag.IconSize, 0, tag.IconSize);
            if typeof(tag.Color) == "Color3" then
                iconObj.ImageLabel.ImageColor3 = Creator.GetTextColorForHSB(tag.Color);
            end
        end

        local titleLabel = New("TextLabel", {
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.XY,
            TextSize = tag.TextSize,
            FontFace = getCachedFont(Creator.Font, Enum.FontWeight.SemiBold),
            Text = tag.Title,
            TextColor3 = typeof(tag.Color) == "Color3" and Creator.GetTextColorForHSB(tag.Color) or nil,
        });

        if typeof(tag.Color) == "table" then
            gradientObj = New("UIGradient");
            for k, v in pairs(tag.Color) do
                gradientObj[k] = v;
            end
            local avg = Creator.GetAverageColor(gradientObj);
            titleLabel.TextColor3 = Creator.GetTextColorForHSB(avg);
            if iconObj then
                iconObj.ImageLabel.ImageColor3 = Creator.GetTextColorForHSB(avg);
            end
        end

        local frame = Creator.NewRoundFrame(tag.Radius, "Squircle", {
            AutomaticSize = Enum.AutomaticSize.X,
            Size = udim2(0, 0, 0, tag.Height),
            Parent = parent,
            ImageColor3 = typeof(tag.Color) == "Color3" and tag.Color or COLOR_WHITE,
        }, {
            gradientObj,
            New("UIPadding", {
                PaddingLeft = udim(0, tag.Padding),
                PaddingRight = udim(0, tag.Padding),
            }),
            iconObj,
            titleLabel,
            New("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = udim(0, tag.Padding / 1.5),
            }),
        });

        function tag:SetTitle(newTitle)
            tag.Title = newTitle;
            titleLabel.Text = newTitle;
        end

        function tag:SetColor(newColor)
            tag.Color = newColor;
            if typeof(newColor) == "table" then
                local avg = Creator.GetAverageColor(newColor);
                TweenService:Create(titleLabel, TWEEN_006, { TextColor3 = Creator.GetTextColorForHSB(avg) }):Play();
                local grad = frame:FindFirstChildOfClass("UIGradient") or New("UIGradient", { Parent = frame });
                gradientObj = grad;
                for k, v in pairs(newColor) do
                    grad[k] = v;
                end
                TweenService:Create(frame, TWEEN_006, { ImageColor3 = COLOR_WHITE }):Play();
            else
                if gradientObj then
                    gradientObj:Destroy();
                    gradientObj = nil;
                end
                TweenService:Create(titleLabel, TWEEN_006, { TextColor3 = Creator.GetTextColorForHSB(newColor) }):Play();
                if iconObj then
                    TweenService:Create(iconObj.ImageLabel, TWEEN_006, { ImageColor3 = Creator.GetTextColorForHSB(newColor) }):Play();
                end
                TweenService:Create(frame, TWEEN_006, { ImageColor3 = newColor }):Play();
            end
        end

        return tag;
    end

    local ConfigManager = {
        Folder = nil,
        Path = nil,
        Configs = {},
        Parser = {
            Colorpicker = {
                Save = function(elem)
                    return {
                        __type = elem.__type,
                        value = elem.Default:ToHex(),
                        transparency = elem.Transparency or nil,
                    };
                end,
                Load = function(elem, data)
                    if elem and elem.Update then
                        elem:Update(fromHex(data.value), data.transparency or nil);
                    end
                end,
            },
            Dropdown = {
                Save = function(elem)
                    return { __type = elem.__type, value = elem.Value };
                end,
                Load = function(elem, data)
                    if elem and elem.Select then
                        elem:Select(data.value);
                    end
                end,
            },
            Input = {
                Save = function(elem)
                    return { __type = elem.__type, value = elem.Value };
                end,
                Load = function(elem, data)
                    if elem and elem.Set then
                        elem:Set(data.value);
                    end
                end,
            },
            Keybind = {
                Save = function(elem)
                    return { __type = elem.__type, value = elem.Value };
                end,
                Load = function(elem, data)
                    if elem and elem.Set then
                        elem:Set(data.value);
                    end
                end,
            },
            Slider = {
                Save = function(elem)
                    return { __type = elem.__type, value = elem.Value.Default };
                end,
                Load = function(elem, data)
                    if elem and elem.Set then
                        elem:Set(tonumber(data.value));
                    end
                end,
            },
            Toggle = {
                Save = function(elem, options)
                    local data = { __type = elem.__type, value = elem.Value };
                    if (not options or options.saveBinds ~= false) and elem.HasBindable then
                        data.bindable = (elem.Bindable ~= nil and elem.Bindable) or (elem.BindToGlobal and "++" or "+");
                    end
                    return data;
                end,
                Load = function(elem, data, options)
                    if elem and elem.Set then
                        elem:Set(data.value);
                    end
                    if (not options or options.loadBinds ~= false) and data.bindable ~= nil and elem.SetBind then
                        elem:SetBind(data.bindable);
                    end
                end,
            },
            Viewport = {
                Save = function(elem)
                    return { __type = elem.__type, zoom = elem.Zoom, autoRotate = elem.AutoRotate };
                end,
                Load = function(elem, data)
                    if elem and elem.SetZoom and data.zoom ~= nil then
                        elem:SetZoom(tonumber(data.zoom));
                    end
                    if elem and elem.SetAutoRotate and data.autoRotate ~= nil then
                        elem:SetAutoRotate(data.autoRotate == true);
                    end
                end,
            },
        },
    };

    local function resolveConfigFilePath(rawPath, windowRef)
        local candidate = type(rawPath) == "function" and rawPath() or rawPath;
        if type(candidate) ~= "string" or candidate:gsub("%s+", "") == "" then
            local win = windowRef or ConfigManager.Window;
            candidate = (win and win.ConfigFileName) or "default";
        end
        candidate = candidate:gsub("\\", "/"):gsub("^%./+", ""):gsub("^/+", "");
        if not candidate:lower():match("%.json$") then
            candidate = candidate .. ".json";
        end
        return candidate;
    end

    local function ensureConfigParentDirs(filePath)
        if not (isfolder and makefolder) then
            return;
        end
        local dirPart = filePath:match("^(.+)/[^/]+$");
        if not dirPart or dirPart == "" then
            return;
        end
        local accum = "";
        for seg in dirPart:gmatch("[^/]+") do
            accum = (accum == "") and seg or (accum .. "/" .. seg);
            if not isfolder(accum) then
                makefolder(accum);
            end
        end
    end

    local function gatherAllFlaggedElements(targetMap, windowRef)
        local win = windowRef or ConfigManager.Window;
        local out = targetMap or {};
        if win and win.RegisteredFlags then
            for flag, elem in pairs(win.RegisteredFlags) do
                out[flag] = elem;
            end
        end
        if win and win.PendingFlags then
            for flag, elem in pairs(win.PendingFlags) do
                out[flag] = elem;
            end
        end
        return out;
    end

    local function writePayloadToPath(filePath, elementsMap, customData, autoLoad, versionVal, options)
        if not writefile then
            warn("[ WindUI.ConfigManager ] writefile is not available in this environment.");
            return false, "writefile unavailable";
        end
        local saveBinds = (not options) or (options.saveBinds ~= false);
        local payload = {
            __version = versionVal or 1.2,
            __elements = {},
            __autoload = autoLoad or false,
            __custom = customData or {},
        };
        for flag, elem in pairs(elementsMap) do
            if ConfigManager.Parser[elem.__type] and (saveBinds or elem.__type ~= "Keybind") then
                payload.__elements[tostring(flag)] = ConfigManager.Parser[elem.__type].Save(elem, options);
            end
        end
        local okEncode, encodedOrErr = pcall(function()
            return HttpService:JSONEncode(payload);
        end);
        if not okEncode then
            return false, tostring(encodedOrErr);
        end
        ensureConfigParentDirs(filePath);
        local okWrite, writeErr = pcall(writefile, filePath, encodedOrErr);
        if not okWrite then
            return false, tostring(writeErr);
        end
        return true, payload;
    end

    local function loadPayloadFromPath(filePath, elementsMap, fallbackVersion, options)
        if isfile and not isfile(filePath) then
            return false, "Config file does not exist: " .. tostring(filePath);
        end
        if not readfile then
            warn("[ WindUI.ConfigManager ] readfile is not available in this environment.");
            return false, "readfile unavailable";
        end
        local loadBinds = (not options) or (options.loadBinds ~= false);
        local okRead, rawContent = pcall(readfile, filePath);
        if not okRead or type(rawContent) ~= "string" then
            return false, "Failed to read config file: " .. tostring(rawContent);
        end
        local okDecode, decoded = pcall(function()
            return HttpService:JSONDecode(rawContent);
        end);
        if not okDecode or type(decoded) ~= "table" then
            return false, "Failed to parse config JSON";
        end
        if not decoded.__version then
            decoded = { __version = fallbackVersion or 1.2, __elements = decoded, __custom = {} };
        end
        for flag, data in pairs(decoded.__elements or {}) do
            local targetElem = elementsMap[flag];
            if targetElem and type(data) == "table" and ConfigManager.Parser[data.__type] then
                if loadBinds or data.__type ~= "Keybind" then
                    tspawn(function()
                        local okLoad, loadErr = pcall(ConfigManager.Parser[data.__type].Load, targetElem, data, options);
                        if not okLoad then
                            warn("[ WindUI.ConfigManager ] Failed loading flag '" .. tostring(flag) .. "': " .. tostring(loadErr));
                        end
                    end);
                end
            end
        end
        return true, decoded;
    end

    function ConfigManager:Init(window)
        ConfigManager.Window = window;
        ConfigManager.Folder = window and window.Folder or nil;
        ConfigManager.Path = "";

        local allCfgs = ConfigManager:AllConfigs();
        for i = 1, #allCfgs do
            local configName = allCfgs[i];
            local fullPath = resolveConfigFilePath(configName, window);
            if isfile and isfile(fullPath) then
                ConfigManager.Configs[configName] = ConfigManager.Configs[configName] or nil;
            end
        end
        return ConfigManager;
    end

    function ConfigManager:SaveFile(rawPath, windowRef)
        local win = windowRef or ConfigManager.Window;
        local filePath = resolveConfigFilePath(rawPath, win);
        local elementsMap = gatherAllFlaggedElements(nil, win);
        if win and win.CurrentConfig and win.CurrentConfig.Elements then
            for flag, elem in pairs(win.CurrentConfig.Elements) do
                elementsMap[flag] = elem;
            end
        end
        local customData = win and win.CurrentConfig and win.CurrentConfig.CustomData or {};
        local autoLoad = win and win.CurrentConfig and win.CurrentConfig.AutoLoad or false;
        local bindEnabled = (win == nil) or (win.SaveBindableKeys ~= false);
        local ok, payloadOrErr = writePayloadToPath(filePath, elementsMap, customData, autoLoad, 1.2, {
            saveBinds = bindEnabled,
            loadBinds = bindEnabled,
        });
        if not ok then
            return false, payloadOrErr, filePath;
        end
        return true, filePath, payloadOrErr;
    end

    function ConfigManager:LoadFile(rawPath, windowRef)
        local win = windowRef or ConfigManager.Window;
        local filePath = resolveConfigFilePath(rawPath, win);
        local elementsMap = gatherAllFlaggedElements(nil, win);
        if win and win.CurrentConfig and win.CurrentConfig.Elements then
            for flag, elem in pairs(win.CurrentConfig.Elements) do
                elementsMap[flag] = elem;
            end
        end
        local bindEnabled = (win == nil) or (win.SaveBindableKeys ~= false);
        local ok, decodedOrErr = loadPayloadFromPath(filePath, elementsMap, 1.2, {
            saveBinds = bindEnabled,
            loadBinds = bindEnabled,
        });
        if not ok then
            return false, decodedOrErr, filePath;
        end
        if win and win.CurrentConfig then
            win.CurrentConfig.CustomData = decodedOrErr.__custom or {};
        end
        return true, filePath, decodedOrErr;
    end

    function ConfigManager:DeleteFile(rawPath, windowRef)
        if not delfile then
            return false, "delfile function is not available";
        end
        local win = windowRef or ConfigManager.Window;
        local filePath = resolveConfigFilePath(rawPath, win);
        if isfile and not isfile(filePath) then
            return false, "Config file does not exist: " .. tostring(filePath);
        end
        local ok, err = pcall(delfile, filePath);
        if not ok then
            return false, tostring(err);
        end
        return true, filePath;
    end

    function ConfigManager:CreateConfig(name, autoLoad, customPath)
        if not name then
            return false, "No config file is selected";
        end

        local window = ConfigManager.Window;
        local resolvedPath = resolveConfigFilePath(customPath or name, window);
        local configObj = {
            Path = resolvedPath,
            Elements = {},
            CustomData = {},
            AutoLoad = autoLoad or false,
            Version = 1.2,
        };

        function configObj:SetAsCurrent()
            window:SetCurrentConfig(configObj);
        end

        function configObj:Register(flag, element)
            configObj.Elements[flag] = element;
        end

        function configObj:Set(key, value)
            configObj.CustomData[key] = value;
        end

        function configObj:Get(key)
            return configObj.CustomData[key];
        end

        function configObj:SetAutoLoad(state)
            configObj.AutoLoad = state;
        end

        function configObj:Save()
            gatherAllFlaggedElements(configObj.Elements, window);
            local bindEnabled = (window == nil) or (window.SaveBindableKeys ~= false);
            local ok, payloadOrErr = writePayloadToPath(
                configObj.Path,
                configObj.Elements,
                configObj.CustomData,
                configObj.AutoLoad,
                configObj.Version,
                { saveBinds = bindEnabled, loadBinds = bindEnabled }
            );
            if not ok then
                return false, payloadOrErr;
            end
            return payloadOrErr;
        end

        function configObj:Load()
            gatherAllFlaggedElements(configObj.Elements, window);
            local bindEnabled = (window == nil) or (window.SaveBindableKeys ~= false);
            local ok, decodedOrErr = loadPayloadFromPath(configObj.Path, configObj.Elements, configObj.Version, {
                saveBinds = bindEnabled,
                loadBinds = bindEnabled,
            });
            if not ok then
                return false, decodedOrErr;
            end
            configObj.CustomData = decodedOrErr.__custom or {};
            return configObj.CustomData;
        end

        function configObj:Delete()
            local ok, res = ConfigManager:DeleteFile(configObj.Path, window);
            if not ok then
                return false, res;
            end
            ConfigManager.Configs[name] = nil;
            if window.CurrentConfig == configObj then
                window.CurrentConfig = nil;
            end
            return true, "Config deleted successfully";
        end

        function configObj:GetData()
            return { elements = configObj.Elements, custom = configObj.CustomData, autoload = configObj.AutoLoad };
        end

        if isfile and readfile and isfile(configObj.Path) then
            local ok, decoded = pcall(function()
                return HttpService:JSONDecode(readfile(configObj.Path));
            end);
            if ok and decoded and decoded.__autoload then
                configObj.AutoLoad = true;
                tspawn(function()
                    twait(0.5);
                    local loadOk, loadErr = pcall(function()
                        return configObj:Load();
                    end);
                    if loadOk then
                        if window.Debug then
                            print("[ WindUI.ConfigManager ] AutoLoaded config: " .. name);
                        end
                    else
                        warn("[ WindUI.ConfigManager ] Failed to AutoLoad config: " .. name .. " - " .. tostring(loadErr));
                    end
                end);
            end
        end

        configObj:SetAsCurrent();
        ConfigManager.Configs[name] = configObj;
        return configObj;
    end

    function ConfigManager:Config(name, autoLoad)
        return ConfigManager:CreateConfig(name, autoLoad);
    end

    function ConfigManager:GetAutoLoadConfigs()
        local result = {};
        for name, cfg in pairs(ConfigManager.Configs) do
            if type(cfg) == "table" and cfg.AutoLoad then
                tinsert(result, name);
            end
        end
        return result;
    end

    function ConfigManager:DeleteConfig(name)
        local path = resolveConfigFilePath(name, ConfigManager.Window);
        local ok, errOrPath = ConfigManager:DeleteFile(path, ConfigManager.Window);
        if not ok then
            return false, errOrPath;
        end
        ConfigManager.Configs[name] = nil;
        if ConfigManager.Window and ConfigManager.Window.CurrentConfig and ConfigManager.Window.CurrentConfig.Path == errOrPath then
            ConfigManager.Window.CurrentConfig = nil;
        end
        return true, "Config deleted successfully";
    end

    function ConfigManager:AllConfigs()
        if not listfiles then
            return {};
        end
        local configs = {};
        local scanDir = (ConfigManager.Path ~= nil and ConfigManager.Path ~= "") and ConfigManager.Path or ".";
        local ok, files = pcall(listfiles, scanDir);
        if not ok or type(files) ~= "table" then
            return configs;
        end
        for i = 1, #files do
            local matchName = tostring(files[i]):match("([^\\/]+)%.json$");
            if matchName then
                tinsert(configs, matchName);
            end
        end
        return configs;
    end

    function ConfigManager:GetConfig(name)
        local cfg = ConfigManager.Configs[name];
        return type(cfg) == "table" and cfg or nil;
    end

    local OpenButtonModule = {};
    function OpenButtonModule.New(window)
        local openBtn = { Button = nil };
        local iconObj = nil;

        local titleLabel = New("TextLabel", {
            Text = window.Title,
            TextSize = 17,
            TextColor3 = COLOR_WHITE,
            FontFace = getCachedFont(Creator.Font, Enum.FontWeight.Medium),
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.XY,
        });

        local moveIconData = Creator.Icon("move");
        local dragHandle = New("Frame", {
            Size = udim2(0, 34, 0, 36),
            BackgroundTransparency = 1,
            Name = "Drag",
            LayoutOrder = 1,
        }, {
            New("ImageLabel", {
                Image = moveIconData[1] or "",
                ImageRectOffset = moveIconData[2].ImageRectPosition,
                ImageRectSize = moveIconData[2].ImageRectSize,
                Size = udim2(0, 17, 0, 17),
                BackgroundTransparency = 1,
                Position = UDIM2_CENTER,
                AnchorPoint = VEC2_CENTER,
                ImageColor3 = COLOR_WHITE,
                ImageTransparency = 0.25,
            }),
        });

        local separator = New("Frame", {
            Size = udim2(0, 1, 0, 22),
            BackgroundColor3 = COLOR_WHITE,
            BackgroundTransparency = 0.85,
            LayoutOrder = 2,
        });

        local rightSeparator = New("Frame", {
            Size = udim2(0, 1, 0, 22),
            BackgroundColor3 = COLOR_WHITE,
            BackgroundTransparency = 0.85,
            LayoutOrder = 4,
            Name = "RightSeparator",
        });

        local chevronDownData = Creator.Icon("chevron-down");
        local arrowIcon = New("ImageLabel", {
            Image = chevronDownData[1] or "",
            ImageRectOffset = chevronDownData[2].ImageRectPosition,
            ImageRectSize = chevronDownData[2].ImageRectSize,
            Size = udim2(0, 17, 0, 17),
            BackgroundTransparency = 1,
            Position = UDIM2_CENTER,
            AnchorPoint = VEC2_CENTER,
            ImageColor3 = COLOR_WHITE,
            ImageTransparency = 0.15,
        });

        local arrowBtn = New("TextButton", {
            Size = udim2(0, 34, 0, 36),
            BackgroundColor3 = COLOR_WHITE,
            BackgroundTransparency = 1,
            Active = true,
            Text = "",
            Name = "TabMenuButton",
            LayoutOrder = 5,
        }, {
            New("UICorner", { CornerRadius = udim(1, 0) }),
            arrowIcon,
        });

        local holder = New("Frame", {
            Size = UDIM2_ZERO,
            Position = udim2(0.5, 0, 0, 28),
            AnchorPoint = VEC2_CENTER,
            Parent = window.Parent,
            BackgroundTransparency = 1,
            Active = true,
            Visible = false,
            ZIndex = 99,
        });

        local pill = New("TextButton", {
            Size = udim2(0, 0, 0, 44),
            AutomaticSize = Enum.AutomaticSize.X,
            Parent = holder,
            Active = false,
            BackgroundTransparency = 0.25,
            ZIndex = 99,
            BackgroundColor3 = COLOR_BLACK,
        }, {
            New("UIScale", { Scale = 1 }),
            New("UICorner", { CornerRadius = udim(1, 0) }),
            New("UIStroke", {
                Thickness = 1,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                Color = COLOR_WHITE,
                Transparency = 0,
            }, {
                New("UIGradient", {
                    Color = ColorSequence.new(fromHex("40c9ff"), fromHex("e81cff")),
                }),
            }),
            dragHandle,
            separator,
            New("UIListLayout", {
                Padding = udim(0, 4),
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
            }),
            New("TextButton", {
                AutomaticSize = Enum.AutomaticSize.XY,
                Active = true,
                BackgroundTransparency = 1,
                Size = udim2(0, 0, 0, 36),
                BackgroundColor3 = COLOR_WHITE,
                LayoutOrder = 3,
            }, {
                New("UICorner", { CornerRadius = udim(1, -4) }),
                New("UIListLayout", {
                    Padding = udim(0, window.UIPadding),
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                }),
                titleLabel,
                New("UIPadding", {
                    PaddingLeft = udim(0, 11),
                    PaddingRight = udim(0, 11),
                }),
            }),
            rightSeparator,
            arrowBtn,
            New("UIPadding", {
                PaddingLeft = udim(0, 4),
                PaddingRight = udim(0, 4),
            }),
        });

        openBtn.Button = pill;

        local menuScale = New("UIScale", { Scale = 0.94 });
        local menuListFrame = New("ScrollingFrame", {
            Size = udim2(1, 0, 0, 0),
            BackgroundTransparency = 1,
            ScrollBarThickness = 0,
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            CanvasSize = UDIM2_ZERO,
            ScrollingDirection = Enum.ScrollingDirection.Y,
            ElasticBehavior = Enum.ElasticBehavior.Never,
            ZIndex = 101,
        }, {
            New("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                Padding = udim(0, 4),
                SortOrder = Enum.SortOrder.LayoutOrder,
            }),
        });

        local tabMenuFrame = New("Frame", {
            Size = udim2(0, 210, 0, 0),
            Position = udim2(0.5, 0, 1, 8),
            AnchorPoint = vec2(0.5, 0),
            Parent = holder,
            BackgroundColor3 = Color3.fromRGB(16, 16, 22),
            BackgroundTransparency = 0.08,
            Visible = false,
            ZIndex = 100,
            ClipsDescendants = true,
        }, {
            menuScale,
            New("UICorner", { CornerRadius = udim(0, 14) }),
            New("UIStroke", {
                Thickness = 1,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                Color = COLOR_WHITE,
                Transparency = 0.85,
            }),
            New("UIPadding", {
                PaddingTop = udim(0, 6),
                PaddingLeft = udim(0, 6),
                PaddingRight = udim(0, 6),
                PaddingBottom = udim(0, 6),
            }),
            menuListFrame,
        });

        local menuOpened = false;
        local closeTabMenu;
        local outsideConn;

        local function isPointInsideGui(guiObj, x, y)
            if not guiObj or not guiObj.Visible then
                return false;
            end
            local pos = guiObj.AbsolutePosition;
            local size = guiObj.AbsoluteSize;
            return x >= pos.X and x <= (pos.X + size.X) and y >= pos.Y and y <= (pos.Y + size.Y);
        end

        closeTabMenu = function()
            if not menuOpened then
                return;
            end
            menuOpened = false;
            if outsideConn then
                outsideConn:Disconnect();
                outsideConn = nil;
            end
            TweenService:Create(arrowIcon, TWEEN_QUINT_02, { Rotation = 0 }):Play();
            TweenService:Create(menuScale, TWEEN_QUINT_02, { Scale = 0.94 }):Play();
            TweenService:Create(tabMenuFrame, TWEEN_QUINT_02, { Size = udim2(0, tabMenuFrame.AbsoluteSize.X, 0, 0) }):Play();
            tdelay(0.2, function()
                if not menuOpened and tabMenuFrame then
                    tabMenuFrame.Visible = false;
                end
            end);
        end;

        local function rebuildAndOpenTabMenu()
            local existing = menuListFrame:GetChildren();
            for i = 1, #existing do
                local child = existing[i];
                if not child:IsA("UIListLayout") then
                    child:Destroy();
                end
            end

            local tabs = (window.TabModule and window.TabModule.Tabs) or {};
            local rowCount = 0;
            local currentTabIdx = window.CurrentTab;

            for idx = 1, #tabs do
                local tab = tabs[idx];
                rowCount = rowCount + 1;
                local isActive = (tab.Index == currentTabIdx);
                local rowBtn = New("TextButton", {
                    Size = udim2(1, 0, 0, 32),
                    BackgroundColor3 = COLOR_WHITE,
                    BackgroundTransparency = isActive and 0.88 or 1,
                    Text = "",
                    Active = not tab.Locked,
                    LayoutOrder = idx,
                    ZIndex = 102,
                    Parent = menuListFrame,
                }, {
                    New("UICorner", { CornerRadius = udim(0, 9) }),
                    New("UIPadding", {
                        PaddingLeft = udim(0, 9),
                        PaddingRight = udim(0, 9),
                    }),
                });

                local rowLayout = New("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = udim(0, 8),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Parent = rowBtn,
                });

                if tab.Icon then
                    local rowIcon = Creator.Image(tab.Icon, tab.Icon .. ":float", 0, window.Folder, "OpenButtonTab", false, false);
                    rowIcon.Size = udim2(0, 15, 0, 15);
                    rowIcon.LayoutOrder = 1;
                    rowIcon.ZIndex = 103;
                    local imgLbl = rowIcon:FindFirstChildOfClass("ImageLabel");
                    if imgLbl then
                        imgLbl.ImageColor3 = COLOR_WHITE;
                        imgLbl.ImageTransparency = tab.Locked and 0.65 or (isActive and 0 or 0.2);
                        imgLbl.ZIndex = 103;
                    end
                    rowIcon.Parent = rowBtn;
                end

                local rowTitle = New("TextLabel", {
                    Text = tostring(tab.Title or ("Tab " .. tostring(idx))),
                    TextSize = 14,
                    FontFace = Font.new(Creator.Font, isActive and Enum.FontWeight.SemiBold or Enum.FontWeight.Medium),
                    TextColor3 = COLOR_WHITE,
                    TextTransparency = tab.Locked and 0.65 or (isActive and 0 or 0.15),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    BackgroundTransparency = 1,
                    Size = udim2(1, tab.Icon and -44 or -22, 1, 0),
                    LayoutOrder = 2,
                    ZIndex = 103,
                    Parent = rowBtn,
                });

                if tab.Locked or isActive then
                    local badgeIcon = Creator.Icon(tab.Locked and "lock" or "check");
                    New("ImageLabel", {
                        Image = badgeIcon[1] or "",
                        ImageRectOffset = badgeIcon[2].ImageRectPosition,
                        ImageRectSize = badgeIcon[2].ImageRectSize,
                        Size = udim2(0, 13, 0, 13),
                        BackgroundTransparency = 1,
                        ImageColor3 = COLOR_WHITE,
                        ImageTransparency = tab.Locked and 0.6 or 0.1,
                        LayoutOrder = 3,
                        ZIndex = 103,
                        Parent = rowBtn,
                    });
                end

                if not tab.Locked then
                    Creator.AddSignal(rowBtn.MouseEnter, function()
                        TweenService:Create(rowBtn, TWEEN_008, { BackgroundTransparency = isActive and 0.84 or 0.92 }):Play();
                    end);
                    Creator.AddSignal(rowBtn.MouseLeave, function()
                        TweenService:Create(rowBtn, TWEEN_008, { BackgroundTransparency = isActive and 0.88 or 1 }):Play();
                    end);
                    Creator.AddSignal(rowBtn.MouseButton1Click, function()
                        closeTabMenu();
                        if window.TabModule then
                            window.TabModule:SelectTab(tab.Index);
                        end
                        window:Open();
                    end);
                end
            end

            local menuWidth = mmax(210, pill.AbsoluteSize.X);
            local listHeight = mmin(mmax(rowCount, 1) * 32 + mmax(rowCount - 1, 0) * 4, 224);
            local totalHeight = listHeight + 12;
            menuListFrame.Size = udim2(1, 0, 0, listHeight);

            local cam = getCamera();
            local openUpwards = false;
            if cam and (holder.AbsolutePosition.Y + holder.AbsoluteSize.Y + totalHeight + 16) > cam.ViewportSize.Y then
                openUpwards = true;
            end
            if openUpwards then
                tabMenuFrame.AnchorPoint = vec2(0.5, 1);
                tabMenuFrame.Position = udim2(0.5, 0, 0, -8);
            else
                tabMenuFrame.AnchorPoint = vec2(0.5, 0);
                tabMenuFrame.Position = udim2(0.5, 0, 1, 8);
            end

            menuOpened = true;
            tabMenuFrame.Size = udim2(0, menuWidth, 0, 0);
            tabMenuFrame.Visible = true;
            TweenService:Create(arrowIcon, TWEEN_QUINT_02, { Rotation = openUpwards and 0 or 180 }):Play();
            TweenService:Create(menuScale, TWEEN_QUINT_02, { Scale = 1 }):Play();
            TweenService:Create(tabMenuFrame, TWEEN_QUINT_02, { Size = udim2(0, menuWidth, 0, totalHeight) }):Play();

            if outsideConn then
                outsideConn:Disconnect();
            end
            outsideConn = UserInputService.InputBegan:Connect(function(input)
                if not menuOpened then
                    return;
                end
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    local loc = input.Position;
                    local inset = GuiService:GetGuiInset();
                    local px, py = loc.X + inset.X, loc.Y + inset.Y;
                    if not isPointInsideGui(pill, px, py) and not isPointInsideGui(tabMenuFrame, px, py) then
                        closeTabMenu();
                    end
                end
            end);
        end

        Creator.AddSignal(arrowBtn.MouseEnter, function()
            TweenService:Create(arrowBtn, TWEEN_010, { BackgroundTransparency = 0.9 }):Play();
        end);
        Creator.AddSignal(arrowBtn.MouseLeave, function()
            TweenService:Create(arrowBtn, TWEEN_010, { BackgroundTransparency = 1 }):Play();
        end);
        Creator.AddSignal(arrowBtn.MouseButton1Click, function()
            if menuOpened then
                closeTabMenu();
            else
                rebuildAndOpenTabMenu();
            end
        end);

        function openBtn:SetIcon(iconName)
            if iconObj then
                iconObj:Destroy();
                iconObj = nil;
            end
            if iconName then
                iconObj = Creator.Image(iconName, window.Title, 0, window.Folder, "OpenButton", true, window.IconThemed);
                iconObj.Size = udim2(0, 22, 0, 22);
                iconObj.LayoutOrder = -1;
                iconObj.Parent = pill.TextButton;
            end
        end

        if window.Icon then
            openBtn:SetIcon(window.Icon);
        end

        Creator.AddSignal(pill:GetPropertyChangedSignal("AbsoluteSize"), function()
            holder.Size = udim2(0, pill.AbsoluteSize.X, 0, pill.AbsoluteSize.Y);
        end);
        Creator.AddSignal(pill.TextButton.MouseEnter, function()
            TweenService:Create(pill.TextButton, TWEEN_010, { BackgroundTransparency = 0.93 }):Play();
        end);
        Creator.AddSignal(pill.TextButton.MouseLeave, function()
            TweenService:Create(pill.TextButton, TWEEN_010, { BackgroundTransparency = 1 }):Play();
        end);

        local dragCtrl = Creator.Drag(holder);

        function openBtn:Visible(state)
            if not state then
                closeTabMenu();
            end
            holder.Visible = state;
        end

        function openBtn:Edit(options)
            local cfg = {
                Title = options.Title,
                Icon = options.Icon,
                Enabled = options.Enabled,
                Position = options.Position,
                OnlyIcon = options.OnlyIcon or false,
                Draggable = options.Draggable,
                OnlyMobile = options.OnlyMobile,
                CornerRadius = options.CornerRadius or udim(1, 0),
                StrokeThickness = options.StrokeThickness or 2,
                Color = options.Color or ColorSequence.new(fromHex("40c9ff"), fromHex("e81cff")),
            };

            if cfg.Enabled == false then
                window.IsOpenButtonEnabled = false;
            end
            if cfg.OnlyMobile == false then
                window.IsPC = false;
            end
            if cfg.Draggable == false and dragHandle and separator then
                dragHandle.Visible = false;
                separator.Visible = false;
                if dragCtrl then
                    dragCtrl:Set(false);
                end
            end
            if cfg.Position and holder then
                holder.Position = cfg.Position;
            end
            if cfg.OnlyIcon == true and titleLabel then
                titleLabel.Visible = false;
                pill.TextButton.UIPadding.PaddingLeft = udim(0, 7);
                pill.TextButton.UIPadding.PaddingRight = udim(0, 7);
            elseif cfg.OnlyIcon == false and titleLabel then
                titleLabel.Visible = true;
                pill.TextButton.UIPadding.PaddingLeft = udim(0, 11);
                pill.TextButton.UIPadding.PaddingRight = udim(0, 11);
            end
            if titleLabel and cfg.Title then
                titleLabel.Text = cfg.Title;
                Creator:ChangeTranslationKey(titleLabel, cfg.Title);
            end
            if cfg.Icon then
                openBtn:SetIcon(cfg.Icon);
            end
            pill.UIStroke.UIGradient.Color = cfg.Color;
            pill.UICorner.CornerRadius = cfg.CornerRadius;
            pill.TextButton.UICorner.CornerRadius = udim(cfg.CornerRadius.Scale, cfg.CornerRadius.Offset - 4);
            pill.UIStroke.Thickness = cfg.StrokeThickness;
        end

        return openBtn;
    end

    local TooltipModule = {};
    function TooltipModule.New(text, parent, showArrow, themeSuffix, sizeVariant, textWrapped)
        local tooltip = {
            Container = nil,
            TooltipSize = 16,
            TooltipArrowSizeX = sizeVariant == "Small" and 16 or 24,
            TooltipArrowSizeY = sizeVariant == "Small" and 6 or 9,
            PaddingX = sizeVariant == "Small" and 12 or 14,
            PaddingY = sizeVariant == "Small" and 7 or 9,
            Radius = 999,
            TitleFrame = nil,
        };
        themeSuffix = themeSuffix or "";
        textWrapped = textWrapped ~= false;

        local titleLabel = New("TextLabel", {
            AutomaticSize = Enum.AutomaticSize.XY,
            TextWrapped = textWrapped,
            BackgroundTransparency = 1,
            FontFace = getCachedFont(Creator.Font, Enum.FontWeight.Medium),
            Text = tostring(text or ""),
            TextSize = sizeVariant == "Small" and 15 or 17,
            TextTransparency = 1,
            ThemeTag = { TextColor3 = "Tooltip" .. themeSuffix .. "Text" },
        });
        tooltip.TitleFrame = titleLabel;

        local uiScale = New("UIScale", { Scale = 0.9 });
        local container = New("Frame", {
            AnchorPoint = vec2(0.5, 0),
            AutomaticSize = Enum.AutomaticSize.XY,
            BackgroundTransparency = 1,
            Parent = parent,
            Visible = false,
        }, {
            New("UISizeConstraint", { MaxSize = vec2(400, math.huge) }),
            New("Frame", {
                AutomaticSize = Enum.AutomaticSize.XY,
                BackgroundTransparency = 1,
                LayoutOrder = 99,
                Visible = showArrow,
                Name = "Arrow",
            }, {
                New("ImageLabel", {
                    Size = udim2(0, tooltip.TooltipArrowSizeX, 0, tooltip.TooltipArrowSizeY),
                    BackgroundTransparency = 1,
                    Image = (getScaryAC2() and "") or "rbxassetid://105854070513330",
                    ThemeTag = { ImageColor3 = "Tooltip" .. themeSuffix },
                }),
            }),
            Creator.NewRoundFrame(tooltip.Radius, "Squircle", {
                AutomaticSize = Enum.AutomaticSize.XY,
                ThemeTag = { ImageColor3 = "Tooltip" .. themeSuffix },
                ImageTransparency = 1,
                Name = "Background",
            }, {
                New("Frame", {
                    AutomaticSize = Enum.AutomaticSize.XY,
                    BackgroundTransparency = 1,
                }, {
                    New("UICorner", { CornerRadius = udim(0, 16) }),
                    New("UIListLayout", {
                        Padding = udim(0, 12),
                        FillDirection = Enum.FillDirection.Horizontal,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                    }),
                    titleLabel,
                    New("UIPadding", {
                        PaddingTop = udim(0, tooltip.PaddingY),
                        PaddingLeft = udim(0, tooltip.PaddingX),
                        PaddingRight = udim(0, tooltip.PaddingX),
                        PaddingBottom = udim(0, tooltip.PaddingY),
                    }),
                }),
            }),
            uiScale,
            New("UIListLayout", {
                Padding = udim(0, 0),
                FillDirection = Enum.FillDirection.Vertical,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
            }),
        });

        tooltip.Container = container;

        function tooltip:Open()
            container.Visible = true;
            TweenService:Create(container.Background, TWEEN_QUINT_02, { ImageTransparency = 0 }):Play();
            TweenService:Create(container.Arrow.ImageLabel, TWEEN_QUINT_02, { ImageTransparency = 0 }):Play();
            TweenService:Create(titleLabel, TWEEN_QUINT_02, { TextTransparency = 0 }):Play();
            TweenService:Create(
                uiScale,
                tweenNew(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
                { Scale = 1 }
            ):Play();
        end

        function tooltip:Close(destroyAfter)
            TweenService:Create(
                container.Background,
                tweenNew(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
                { ImageTransparency = 1 }
            ):Play();
            TweenService:Create(container.Arrow.ImageLabel, TWEEN_QUINT_02, { ImageTransparency = 1 }):Play();
            TweenService:Create(
                titleLabel,
                tweenNew(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
                { TextTransparency = 1 }
            ):Play();
            TweenService:Create(
                uiScale,
                tweenNew(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.In),
                { Scale = 0.9 }
            ):Play();
            if destroyAfter ~= false then
                twait(0.35);
                if container and container.Parent then
                    container.Visible = false;
                    container:Destroy();
                end
            end
        end

        return tooltip;
    end

    local function getContrastTextColor(color)
        local hsb = Creator.Color3ToHSB(color);
        if Creator.GetPerceivedBrightness(color) > 0.5 then
            return Color3.fromHSV(hsb.h / 360, 0, 0.05);
        end
        return Color3.fromHSV(hsb.h / 360, 0, 0.98);
    end

    local function getElementPositionShape(elements, index)
        if type(index) ~= "number" or index ~= mfloor(index) then
            return nil;
        end
        local count = #elements;
        if count == 0 or index < 1 or index > count then
            return nil;
        end

        local function isDelimiter(elem)
            if elem == nil then
                return true;
            end
            local t = elem.__type;
            return t == "Divider" or t == "Space" or t == "Section" or t == "Code" or t == "Group" or t == "Image";
        end

        if isDelimiter(elements[index]) then
            return nil;
        end

        local function shapeForSegment(pos, segLen)
            if segLen == 1 then
                return "Squircle";
            elseif pos == 1 then
                return "Squircle-TL-TR";
            elseif pos == segLen then
                return "Squircle-BL-BR";
            end
            return "Square";
        end

        local segStart, segCount = 1, 0;
        for i = 1, count do
            if isDelimiter(elements[i]) then
                if index >= segStart and index <= i - 1 then
                    return shapeForSegment(index - segStart + 1, segCount);
                end
                segStart = i + 1;
                segCount = 0;
            else
                segCount = segCount + 1;
            end
        end
        if index >= segStart and index <= count then
            return shapeForSegment(index - segStart + 1, segCount);
        end
        return nil;
    end

    local function createElementFrame(config)
        local elem = {
            Title = config.Title,
            Desc = config.Desc or nil,
            Hover = config.Hover,
            Thumbnail = config.Thumbnail,
            ThumbnailSize = config.ThumbnailSize or 80,
            Image = config.Image,
            IconThemed = config.IconThemed or false,
            ImageSize = config.ImageSize or 30,
            Color = config.Color,
            Scalable = config.Scalable,
            Parent = config.Parent,
            Justify = config.Justify or "Between",
            UIPadding = config.Window.ElementConfig.UIPadding,
            UICorner = config.Window.ElementConfig.UICorner,
            UIElements = {},
            Index = config.Index,
        };

        local imageSize = elem.ImageSize;
        local thumbSize = elem.ThumbnailSize;
        local unlocked = true;
        local imageOffset = 0;
        local thumbObj, iconObj = nil, nil;

        local function resolveColorValue(c)
            if typeof(c) == "string" then
                return fromHex(Creator.Colors[c]);
            elseif typeof(c) == "Color3" then
                return c;
            end
            return nil;
        end

        if elem.Thumbnail then
            thumbObj = Creator.Image(
                elem.Thumbnail,
                elem.Title,
                config.Window.NewElements and (elem.UICorner - 11) or (elem.UICorner - 4),
                config.Window.Folder,
                "Thumbnail",
                false,
                elem.IconThemed
            );
            thumbObj.Size = udim2(1, 0, 0, thumbSize);
        end

        if elem.Image then
            iconObj = Creator.Image(
                elem.Image,
                elem.Title,
                config.Window.NewElements and (elem.UICorner - 11) or (elem.UICorner - 4),
                config.Window.Folder,
                "Image",
                elem.IconThemed,
                not elem.Color,
                "ElementIcon"
            );
            if elem.Image == "TTJYStudio" and iconObj:FindFirstChild("ImageLabel") then
                iconObj.ImageLabel.Image = TTJYLogo or "";
            end
            local resolvedCol = resolveColorValue(elem.Color);
            if resolvedCol and iconObj:FindFirstChild("ImageLabel") then
                iconObj.ImageLabel.ImageColor3 = getContrastTextColor(resolvedCol);
            end
            iconObj.Size = udim2(0, imageSize, 0, imageSize);
            imageOffset = imageSize;
        end

        local function createText(text, kind)
            local resolvedCol = resolveColorValue(elem.Color);
            local textColor = resolvedCol and getContrastTextColor(resolvedCol) or nil;
            return New("TextLabel", {
                BackgroundTransparency = 1,
                Text = text or "",
                TextSize = kind == "Desc" and 15 or 17,
                TextXAlignment = Enum.TextXAlignment.Left,
                ThemeTag = { TextColor3 = not elem.Color and ("Element" .. kind) or nil },
                TextColor3 = elem.Color and textColor or nil,
                TextTransparency = kind == "Desc" and 0.3 or 0,
                TextWrapped = true,
                Size = udim2(elem.Justify == "Between" and 1 or 0, 0, 0, 0),
                AutomaticSize = elem.Justify == "Between" and Enum.AutomaticSize.Y or Enum.AutomaticSize.XY,
                FontFace = Font.new(Creator.Font, kind == "Desc" and Enum.FontWeight.Medium or Enum.FontWeight.SemiBold),
            });
        end

        local titleLabel = createText(elem.Title, "Title");
        local descLabel = createText(elem.Desc, "Desc");
        if not elem.Title or elem.Title == "" then
            titleLabel.Visible = false;
        end
        if not elem.Desc or elem.Desc == "" then
            descLabel.Visible = false;
        end

        elem.UIElements.Title = titleLabel;
        elem.UIElements.Desc = descLabel;

        local titleHolder = New("Frame", {
            BackgroundTransparency = 1,
            AutomaticSize = elem.Justify == "Between" and Enum.AutomaticSize.Y or Enum.AutomaticSize.XY,
            Size = udim2(
                elem.Justify == "Between" and 1 or 0,
                elem.Justify == "Between" and (iconObj and (-imageOffset - elem.UIPadding) or -imageOffset) or 0,
                0,
                0
            ),
            Name = "TitleFrame",
        }, {
            New("UIPadding", {
                PaddingTop = udim(0, config.Window.NewElements and elem.UIPadding / 2 or 0),
                PaddingLeft = udim(0, config.Window.NewElements and elem.UIPadding / 2 or 0),
                PaddingRight = udim(0, config.Window.NewElements and elem.UIPadding / 2 or 0),
                PaddingBottom = udim(0, config.Window.NewElements and elem.UIPadding / 2 or 0),
            }),
            New("UIListLayout", {
                Padding = udim(0, 6),
                FillDirection = Enum.FillDirection.Vertical,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
            }),
            titleLabel,
            descLabel,
        });

        local titleRow = New("Frame", {
            Size = udim2(
                elem.Justify == "Between" and 1 or 0,
                elem.Justify == "Between" and -(config.TextOffset or 0) or 0,
                0,
                0
            ),
            AutomaticSize = elem.Justify == "Between" and Enum.AutomaticSize.Y or Enum.AutomaticSize.XY,
            BackgroundTransparency = 1,
            Name = "TitleFrame",
        }, {
            New("UIListLayout", {
                Padding = udim(0, elem.UIPadding),
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = config.Window.NewElements
                    and (elem.Justify == "Between" and Enum.VerticalAlignment.Top or Enum.VerticalAlignment.Center)
                    or Enum.VerticalAlignment.Center,
                HorizontalAlignment = elem.Justify ~= "Between" and elem.Justify or Enum.HorizontalAlignment.Center,
            }),
            iconObj,
            titleHolder,
        });

        elem.UIElements.Container = New("Frame", {
            Size = udim2(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
        }, {
            New("UIListLayout", {
                Padding = udim(0, elem.UIPadding),
                FillDirection = Enum.FillDirection.Vertical,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalAlignment = elem.Justify == "Between" and Enum.HorizontalAlignment.Left or Enum.HorizontalAlignment.Center,
            }),
            thumbObj,
            titleRow,
        });

        local lockIcon = Creator.Image("lock", "lock", 0, config.Window.Folder, "Lock", false);
        lockIcon.Size = udim2(0, 20, 0, 20);
        lockIcon.ImageLabel.ImageColor3 = COLOR_WHITE;
        lockIcon.ImageLabel.ImageTransparency = 0.4;

        local lockText = New("TextLabel", {
            Text = "Locked",
            TextSize = 18,
            FontFace = getCachedFont(Creator.Font, Enum.FontWeight.Medium),
            AutomaticSize = Enum.AutomaticSize.XY,
            BackgroundTransparency = 1,
            TextColor3 = COLOR_WHITE,
            TextTransparency = 0.05,
        });

        local overlayContainer = New("Frame", {
            Size = udim2(1, elem.UIPadding * 2, 1, elem.UIPadding * 2),
            BackgroundTransparency = 1,
            AnchorPoint = VEC2_CENTER,
            Position = UDIM2_CENTER,
            ZIndex = 9999999,
        });

        local lockedFrame, lockedCtrl = Creator.NewRoundFrame(elem.UICorner, "Squircle", {
            Size = UDIM2_FULL,
            ImageTransparency = 0.25,
            ImageColor3 = COLOR_BLACK,
            Visible = false,
            Active = false,
            Parent = overlayContainer,
        }, {
            New("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                Padding = udim(0, 8),
            }),
            lockIcon,
            lockText,
        }, nil, true);

        local highlightOutlineFrame, highlightOutlineCtrl = Creator.NewRoundFrame(elem.UICorner, "Squircle-Outline", {
            Size = UDIM2_FULL,
            ImageTransparency = 1,
            Active = false,
            ThemeTag = { ImageColor3 = "Text" },
            Parent = overlayContainer,
        }, {
            New("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                Padding = udim(0, 8),
            }),
        }, nil, true);

        local highlightFillFrame, highlightFillCtrl = Creator.NewRoundFrame(elem.UICorner, "Squircle", {
            Size = UDIM2_FULL,
            ImageTransparency = 1,
            Active = false,
            ThemeTag = { ImageColor3 = "Text" },
            Parent = overlayContainer,
        }, {
            New("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                Padding = udim(0, 8),
            }),
        }, nil, true);

        local hoverOutlineFrame, hoverOutlineCtrl = Creator.NewRoundFrame(elem.UICorner, "Squircle-Outline", {
            Size = UDIM2_FULL,
            ImageTransparency = 1,
            Active = false,
            ThemeTag = { ImageColor3 = "Text" },
            Parent = overlayContainer,
        }, {
            New("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                Padding = udim(0, 8),
            }),
            New("UIGradient", {
                Name = "HoverGradient",
                Color = COLOR_SEQ_WHITE_3,
                Transparency = TRANS_SEQ_HOVER,
            }),
        }, nil, true);

        local hoverFillFrame, hoverFillCtrl = Creator.NewRoundFrame(elem.UICorner, "Squircle", {
            Size = UDIM2_FULL,
            ImageTransparency = 1,
            Active = false,
            ThemeTag = { ImageColor3 = "Text" },
            Parent = overlayContainer,
        }, {
            New("UIGradient", {
                Name = "HoverGradient",
                Color = COLOR_SEQ_WHITE_3,
                Transparency = TRANS_SEQ_HOVER,
            }),
            New("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                Padding = udim(0, 8),
            }),
        }, nil, true);

        local mainFrame, mainCtrl = Creator.NewRoundFrame(elem.UICorner, "Squircle", {
            Size = udim2(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            ImageTransparency = elem.Color and 0.05 or (Creator.GetThemeProperty("ElementBackgroundTransparency", Creator.Theme) or 0.93),
            Parent = config.Parent,
            ThemeTag = {
                ImageColor3 = not elem.Color and "ElementBackground" or nil,
                ImageTransparency = not elem.Color and "ElementBackgroundTransparency" or nil,
            },
            ImageColor3 = elem.Color and resolveColorValue(elem.Color) or nil,
        }, {
            elem.UIElements.Container,
            overlayContainer,
            New("UIPadding", {
                PaddingTop = udim(0, elem.UIPadding),
                PaddingLeft = udim(0, elem.UIPadding),
                PaddingRight = udim(0, elem.UIPadding),
                PaddingBottom = udim(0, elem.UIPadding),
            }),
        }, true, true);

        elem.UIElements.Main = mainFrame;
        elem.UIElements.Locked = lockedFrame;

        if elem.Hover then
            local moveConn = nil;
            local function stopHover()
                if moveConn then
                    moveConn:Disconnect();
                    moveConn = nil;
                end
                if unlocked then
                    local baseTrans = Creator.GetThemeProperty("ElementBackgroundTransparency", Creator.Theme) or 0.93;
                    TweenService:Create(mainFrame, TWEEN_012, { ImageTransparency = elem.Color and 0.05 or baseTrans }):Play();
                    TweenService:Create(hoverFillFrame, TWEEN_012, { ImageTransparency = 1 }):Play();
                    TweenService:Create(hoverOutlineFrame, TWEEN_012, { ImageTransparency = 1 }):Play();
                end
            end
            Creator.AddSignal(mainFrame.MouseEnter, function()
                if unlocked then
                    local baseTrans = Creator.GetThemeProperty("ElementBackgroundTransparency", Creator.Theme) or 0.93;
                    local hoverTrans = baseTrans > 0.5 and (baseTrans - 0.03) or (baseTrans + 0.05);
                    TweenService:Create(mainFrame, TWEEN_012, { ImageTransparency = elem.Color and 0.15 or hoverTrans }):Play();
                    TweenService:Create(hoverFillFrame, TWEEN_012, { ImageTransparency = 0.9 }):Play();
                    TweenService:Create(hoverOutlineFrame, TWEEN_012, { ImageTransparency = 0.8 }):Play();
                    if moveConn then
                        moveConn:Disconnect();
                    end
                    moveConn = mainFrame.MouseMoved:Connect(function(x)
                        local relX = ((x - mainFrame.AbsolutePosition.X) / mmax(mainFrame.AbsoluteSize.X, 1)) - 0.5;
                        hoverFillFrame.HoverGradient.Offset = vec2(relX, 0);
                        hoverOutlineFrame.HoverGradient.Offset = vec2(relX, 0);
                    end);
                end
            end);
            Creator.AddSignal(mainFrame.MouseLeave, stopHover);
            Creator.AddSignal(mainFrame.InputEnded, function(input)
                if input.UserInputType == Enum.UserInputType.Touch then
                    stopHover();
                end
            end);
        end

        function elem:SetTitle(newTitle)
            elem.Title = newTitle;
            titleLabel.Text = newTitle or "";
            titleLabel.Visible = newTitle ~= nil and newTitle ~= "";
        end

        function elem:SetDesc(newDesc)
            elem.Desc = newDesc;
            descLabel.Text = newDesc or "";
            descLabel.Visible = newDesc ~= nil and newDesc ~= "";
        end

        function elem:Colorize(obj, propName)
            local resolvedCol = resolveColorValue(elem.Color);
            if resolvedCol then
                obj[propName] = getContrastTextColor(resolvedCol);
            end
        end

        if config.ElementTable then
            Creator.AddSignal(titleLabel:GetPropertyChangedSignal("Text"), function()
                if elem.Title ~= titleLabel.Text then
                    elem:SetTitle(titleLabel.Text);
                    config.ElementTable.Title = titleLabel.Text;
                end
            end);
            Creator.AddSignal(descLabel:GetPropertyChangedSignal("Text"), function()
                if elem.Desc ~= descLabel.Text then
                    elem:SetDesc(descLabel.Text);
                    config.ElementTable.Desc = descLabel.Text;
                end
            end);
        end

        function elem:SetThumbnail(newThumb, newSize)
            elem.Thumbnail = newThumb;
            if newSize then
                elem.ThumbnailSize = newSize;
                thumbSize = newSize;
            end
            if thumbObj then
                thumbObj:Destroy();
                thumbObj = nil;
            end
            if newThumb then
                thumbObj = Creator.Image(
                    newThumb,
                    elem.Title,
                    elem.UICorner - 3,
                    config.Window.Folder,
                    "Thumbnail",
                    false,
                    elem.IconThemed
                );
                thumbObj.Size = udim2(1, 0, 0, thumbSize);
                thumbObj.LayoutOrder = -1;
                thumbObj.Parent = elem.UIElements.Container;
            end
        end

        function elem:SetImage(newImg, newSize)
            elem.Image = newImg;
            if newSize then
                elem.ImageSize = newSize;
                imageSize = newSize;
            end
            if iconObj then
                iconObj:Destroy();
                iconObj = nil;
            end
            if newImg then
                iconObj = Creator.Image(
                    newImg,
                    elem.Title,
                    elem.UICorner - 3,
                    config.Window.Folder,
                    "Image",
                    elem.IconThemed,
                    not elem.Color,
                    "ElementIcon"
                );
                local resolvedCol = resolveColorValue(elem.Color);
                if resolvedCol and iconObj:FindFirstChild("ImageLabel") then
                    iconObj.ImageLabel.ImageColor3 = getContrastTextColor(resolvedCol);
                end
                iconObj.Size = udim2(0, imageSize, 0, imageSize);
                iconObj.LayoutOrder = -1;
                iconObj.Parent = titleRow;
                imageOffset = imageSize;
            else
                imageOffset = 0;
            end
            titleHolder.Size = udim2(
                elem.Justify == "Between" and 1 or 0,
                elem.Justify == "Between" and (iconObj and (-imageOffset - elem.UIPadding) or -imageOffset) or 0,
                1,
                0
            );
        end

        function elem:Destroy()
            mainFrame:Destroy();
        end

        function elem:Lock()
            unlocked = false;
            lockedFrame.Active = true;
            lockedFrame.Visible = true;
        end

        function elem:Unlock()
            unlocked = true;
            lockedFrame.Active = false;
            lockedFrame.Visible = false;
        end

        local highlightToken = 0;
        function elem:Highlight()
            if isFirstLoad then
                return;
            end
            highlightToken = highlightToken + 1;
            local token = highlightToken;

            local hiFrames = { highlightOutlineFrame, highlightFillFrame };
            for i = 1, #hiFrames do
                local oldGrad = hiFrames[i]:FindFirstChild("HighlightGradient");
                if oldGrad then
                    oldGrad:Destroy();
                end
            end

            local grad1 = New("UIGradient", {
                Name = "HighlightGradient",
                Color = COLOR_SEQ_WHITE_3,
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1),
                    NumberSequenceKeypoint.new(0.1, 0.9),
                    NumberSequenceKeypoint.new(0.5, 0.3),
                    NumberSequenceKeypoint.new(0.9, 0.9),
                    NumberSequenceKeypoint.new(1, 1),
                }),
                Rotation = 0,
                Offset = vec2(-1, 0),
                Parent = highlightOutlineFrame,
            });
            local grad2 = New("UIGradient", {
                Name = "HighlightGradient",
                Color = COLOR_SEQ_WHITE_3,
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1),
                    NumberSequenceKeypoint.new(0.15, 0.8),
                    NumberSequenceKeypoint.new(0.5, 0.1),
                    NumberSequenceKeypoint.new(0.85, 0.8),
                    NumberSequenceKeypoint.new(1, 1),
                }),
                Rotation = 0,
                Offset = vec2(-1, 0),
                Parent = highlightFillFrame,
            });
            highlightOutlineFrame.ImageTransparency = 0.65;
            highlightFillFrame.ImageTransparency = 0.88;
            TweenService:Create(grad1, tweenNew(0.75), { Offset = vec2(1, 0) }):Play();
            TweenService:Create(grad2, tweenNew(0.75), { Offset = vec2(1, 0) }):Play();
            tspawn(function()
                twait(0.75);
                if token ~= highlightToken then
                    return;
                end
                if highlightOutlineFrame and highlightOutlineFrame.Parent then
                    highlightOutlineFrame.ImageTransparency = 1;
                    highlightFillFrame.ImageTransparency = 1;
                end
                if grad1.Parent then
                    grad1:Destroy();
                end
                if grad2.Parent then
                    grad2:Destroy();
                end
            end);
        end

        function elem.UpdateShape(parentContainer)
            if config.Window.NewElements then
                local shape = config.ParentConfig.ParentType == "Group"
                    and "Squircle"
                    or getElementPositionShape(parentContainer.Elements, elem.Index);
                if shape and mainFrame then
                    mainCtrl:SetType(shape);
                    lockedCtrl:SetType(shape);
                    highlightFillCtrl:SetType(shape);
                    highlightOutlineCtrl:SetType(shape .. "-Outline");
                    hoverFillCtrl:SetType(shape);
                    hoverOutlineCtrl:SetType(shape .. "-Outline");
                end
            end
        end

        return elem;
    end

    local ParagraphElement = {};
    function ParagraphElement:New(config)
        config.Hover = false;
        config.TextOffset = 0;
        config.ParentConfig = config;
        config.IsButtons = config.Buttons and #config.Buttons > 0;

        local paragraph = {
            __type = "Paragraph",
            Title = config.Title or "Paragraph",
            Desc = config.Desc or nil,
            Locked = config.Locked or false,
        };
        local frame = createElementFrame(config);
        paragraph.ParagraphFrame = frame;

        if config.Buttons and #config.Buttons > 0 then
            local holder = New("Frame", {
                Size = udim2(1, 0, 0, 38),
                BackgroundTransparency = 1,
                AutomaticSize = Enum.AutomaticSize.Y,
                Parent = frame.UIElements.Container,
            }, {
                New("UIListLayout", {
                    Padding = udim(0, 10),
                    FillDirection = Enum.FillDirection.Vertical,
                }),
            });
            local pBtns = config.Buttons;
            for i = 1, #pBtns do
                local btnCfg = pBtns[i];
                local btn = UIButton.New(
                    btnCfg.Title,
                    btnCfg.Icon,
                    btnCfg.Callback,
                    "White",
                    holder,
                    nil,
                    nil,
                    config.Window.NewElements and 12 or 10
                );
                btn.Size = udim2(1, 0, 0, 38);
            end
        end

        return paragraph.__type, paragraph;
    end

    local ButtonElement = {};
    function ButtonElement:New(config)
        local unlocked = true;
        local button = {
            __type = "Button",
            Title = config.Title or "Button",
            Desc = config.Desc or nil,
            Icon = config.Icon or "mouse-pointer-click",
            IconThemed = config.IconThemed,
            Color = config.Color,
            Justify = config.Justify or "Between",
            IconAlign = config.IconAlign or "Right",
            Locked = config.Locked or false,
            Flag = config.Flag or nil,
            IsConfigSave = config.IsConfigSave or false,
            IsConfigLoad = config.IsConfigLoad or false,
            IsConfigDelete = config.IsConfigDelete or false,
            ConfigPath = config.Path or config.ConfigPath or config.FilePath or config.FileName or config.ConfigName or nil,
            Silent = config.Silent or false,
            Callback = config.Callback or function() end,
            UIElements = {},
        };

        button.ButtonFrame = createElementFrame({
            Title = button.Title,
            Desc = button.Desc,
            Parent = config.Parent,
            Window = config.Window,
            Color = button.Color,
            Justify = button.Justify,
            TextOffset = 20,
            Hover = true,
            Scalable = true,
            Tab = config.Tab,
            Index = config.Index,
            ElementTable = button,
            ParentConfig = config,
        });

        local icon = Creator.Image(
            button.Icon,
            button.Icon,
            0,
            config.Window.Folder,
            "Button",
            not button.Color and true or nil,
            button.IconThemed
        );
        icon.Size = udim2(0, 20, 0, 20);
        icon.Parent = button.Justify == "Between"
            and button.ButtonFrame.UIElements.Main
            or button.ButtonFrame.UIElements.Container.TitleFrame;
        icon.LayoutOrder = button.IconAlign == "Left" and -99999 or 99999;
        icon.AnchorPoint = vec2(1, 0.5);
        icon.Position = udim2(1, 0, 0.5, 0);
        button.UIElements.ButtonIcon = icon;
        button.ButtonFrame:Colorize(icon.ImageLabel, "ImageColor3");

        function button:Lock()
            button.Locked = true;
            unlocked = false;
            return button.ButtonFrame:Lock();
        end
        function button:Unlock()
            button.Locked = false;
            unlocked = true;
            return button.ButtonFrame:Unlock();
        end
        if button.Locked then
            button:Lock();
        end

        Creator.AddSignal(button.ButtonFrame.UIElements.Main.MouseButton1Click, function()
            if unlocked then
                local isThai = (Creator.Language == "th");
                if button.IsConfigSave and config.Window and config.Window.SaveConfig then
                    local ok, pathOrErr = config.Window:SaveConfig(button.ConfigPath);
                    if not button.Silent and config.WindUI and config.WindUI.Notify then
                        config.WindUI:Notify({
                            Title = ok and (isThai and "บันทึกคอนฟิกแล้ว" or "Config Saved") or (isThai and "บันทึกไม่สำเร็จ" or "Save Failed"),
                            Content = ok and ((isThai and "บันทึกไปยัง '" or "Saved '") .. tostring(pathOrErr) .. "'") or tostring(pathOrErr),
                            Icon = ok and "save" or "triangle-alert",
                            Duration = 3,
                        });
                    end
                elseif button.IsConfigLoad and config.Window and config.Window.LoadConfig then
                    local ok, pathOrErr = config.Window:LoadConfig(button.ConfigPath);
                    if not button.Silent and config.WindUI and config.WindUI.Notify then
                        config.WindUI:Notify({
                            Title = ok and (isThai and "โหลดคอนฟิกแล้ว" or "Config Loaded") or (isThai and "โหลดไม่สำเร็จ" or "Load Failed"),
                            Content = ok and ((isThai and "โหลดจาก '" or "Loaded '") .. tostring(pathOrErr) .. "'") or tostring(pathOrErr),
                            Icon = ok and "upload" or "triangle-alert",
                            Duration = 3,
                        });
                    end
                elseif button.IsConfigDelete and config.Window and config.Window.DeleteConfig then
                    local ok, pathOrErr = config.Window:DeleteConfig(button.ConfigPath);
                    if not button.Silent and config.WindUI and config.WindUI.Notify then
                        config.WindUI:Notify({
                            Title = ok and (isThai and "ลบคอนฟิกแล้ว" or "Config Deleted") or (isThai and "ลบไม่สำเร็จ" or "Delete Failed"),
                            Content = ok and ((isThai and "ลบไฟล์ '" or "Deleted '") .. tostring(pathOrErr) .. "'") or tostring(pathOrErr),
                            Icon = ok and "trash-2" or "triangle-alert",
                            Duration = 3,
                        });
                    end
                end
                button.Callback();
            end
        end);

        return button.__type, button;
    end

    local ToggleSwitch = {};
    function ToggleSwitch.New(_, iconName, _, parent, callback, newElements, elementConfig)
        local ctrl = {};
        local cornerRadius = 12;
        local iconObj = nil;
        if iconName and iconName ~= "" then
            local iconData = Creator.Icon(iconName);
            iconObj = New("ImageLabel", {
                Size = udim2(0, 13, 0, 13),
                BackgroundTransparency = 1,
                AnchorPoint = VEC2_CENTER,
                Position = UDIM2_CENTER,
                Image = iconData[1] or "",
                ImageRectOffset = iconData[2].ImageRectPosition,
                ImageRectSize = iconData[2].ImageRectSize,
                ImageTransparency = 1,
                ImageColor3 = COLOR_BLACK,
            });
        end

        local wrapper = New("Frame", {
            Size = udim2(0, 2, 0, 26),
            BackgroundTransparency = 1,
            Parent = parent,
        });

        local pillWidth = newElements and 52 or 40.8;
        local thumbWidth = newElements and 30 or 20;

        local track = Creator.NewRoundFrame(cornerRadius, "Squircle", {
            ImageTransparency = 0.85,
            ThemeTag = { ImageColor3 = "Text" },
            Parent = wrapper,
            Size = udim2(0, pillWidth, 0, 24),
            AnchorPoint = vec2(1, 0.5),
            Position = udim2(0, 0, 0.5, 0),
        }, {
            Creator.NewRoundFrame(cornerRadius, "Squircle", {
                Size = UDIM2_FULL,
                Name = "Layer",
                ThemeTag = { ImageColor3 = "Toggle" },
                ImageTransparency = 1,
            }),
            Creator.NewRoundFrame(cornerRadius, "SquircleOutline", {
                Size = UDIM2_FULL,
                Name = "Stroke",
                ImageColor3 = COLOR_WHITE,
                ImageTransparency = 1,
            }, {
                New("UIGradient", {
                    Rotation = 90,
                    Transparency = TRANS_SEQ_SWITCH,
                }),
            }),
            Creator.NewRoundFrame(cornerRadius, "Squircle", {
                Size = udim2(0, thumbWidth, 0, 20),
                Position = udim2(0, 2, 0.5, 0),
                AnchorPoint = vec2(0, 0.5),
                ImageTransparency = 1,
                Name = "Frame",
            }, {
                Creator.NewRoundFrame(cornerRadius, "Squircle", {
                    Size = UDIM2_FULL,
                    ImageTransparency = 0,
                    ThemeTag = { ImageColor3 = "ToggleBar" },
                    AnchorPoint = VEC2_CENTER,
                    Position = UDIM2_CENTER,
                    Name = "Bar",
                }, {
                    Creator.NewRoundFrame(cornerRadius, "SquircleOutline2", {
                        Size = UDIM2_FULL,
                        ImageColor3 = COLOR_WHITE,
                        Name = "Highlight",
                        ImageTransparency = 0.45,
                    }, {
                        New("UIGradient", {
                            Rotation = 60,
                            Color = COLOR_SEQ_WHITE_3,
                            Transparency = TRANS_SEQ_EDGE_01,
                        }),
                    }),
                    iconObj,
                    New("UIScale", { Scale = 1 }),
                }),
            }),
        });

        local moveConn, endConn = nil, nil;

        function ctrl:Set(value, triggerCallback, skipPositionTween)
            if not skipPositionTween then
                local targetPos = value
                    and udim2(0, pillWidth - thumbWidth - 2, 0.5, 0)
                    or udim2(0, 2, 0.5, 0);
                if not isFirstLoad then
                    TweenService:Create(track.Frame, TWEEN_015, { Position = targetPos }):Play();
                else
                    track.Frame.Position = targetPos;
                end
            end

            local targetTrans = value and 0 or 1;
            if not isFirstLoad then
                TweenService:Create(track.Layer, TWEEN_010, { ImageTransparency = targetTrans }):Play();
                if iconObj then
                    TweenService:Create(iconObj, TWEEN_010, { ImageTransparency = targetTrans }):Play();
                end
            else
                track.Layer.ImageTransparency = targetTrans;
                if iconObj then
                    iconObj.ImageTransparency = targetTrans;
                end
            end

            if triggerCallback ~= false then
                tspawn(function()
                    if callback then
                        Creator.SafeCallback(callback, value);
                    end
                end);
            end
        end

        function ctrl:Animate(startInput, toggleObj)
            if elementConfig.Window.IsToggleDragging then
                return;
            end
            elementConfig.Window.IsToggleDragging = true;
            local startX, startY = startInput.Position.X, startInput.Position.Y;
            local startOffset = track.Frame.Position.X.Offset;
            local aborted = false;

            if not isFirstLoad then
                TweenService:Create(
                    track.Frame.Bar.UIScale,
                    tweenNew(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
                    { Scale = 1.5 }
                ):Play();
                TweenService:Create(
                    track.Frame.Bar,
                    tweenNew(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
                    { ImageTransparency = 0.85 }
                ):Play();
            else
                track.Frame.Bar.UIScale.Scale = 1.5;
                track.Frame.Bar.ImageTransparency = 0.85;
            end

            if moveConn then
                moveConn:Disconnect();
            end
            moveConn = UserInputService.InputChanged:Connect(function(input)
                if
                    elementConfig.Window.IsToggleDragging
                    and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch)
                then
                    if aborted then
                        return;
                    end
                    local dx = math.abs(input.Position.X - startX);
                    local dy = math.abs(input.Position.Y - startY);
                    if dy > dx and dy > 10 then
                        aborted = true;
                        elementConfig.Window.IsToggleDragging = false;
                        if moveConn then
                            moveConn:Disconnect();
                            moveConn = nil;
                        end
                        if endConn then
                            endConn:Disconnect();
                            endConn = nil;
                        end
                        if not isFirstLoad then
                            TweenService:Create(track.Frame, TWEEN_015, { Position = udim2(0, startOffset, 0.5, 0) }):Play();
                            TweenService:Create(
                                track.Frame.Bar.UIScale,
                                tweenNew(0.23, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
                                { Scale = 1 }
                            ):Play();
                            TweenService:Create(
                                track.Frame.Bar,
                                tweenNew(0.23, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
                                { ImageTransparency = 0 }
                            ):Play();
                        else
                            track.Frame.Position = udim2(0, startOffset, 0.5, 0);
                            track.Frame.Bar.UIScale.Scale = 1;
                            track.Frame.Bar.ImageTransparency = 0;
                        end
                        return;
                    end

                    local clampedX = mclamp(startOffset + (input.Position.X - startX), 2, pillWidth - thumbWidth - 2);
                    if not isFirstLoad then
                        TweenService:Create(
                            track.Frame,
                            tweenNew(0.05, Enum.EasingStyle.Linear, Enum.EasingDirection.Out),
                            { Position = udim2(0, clampedX, 0.5, 0) }
                        ):Play();
                    else
                        track.Frame.Position = udim2(0, clampedX, 0.5, 0);
                    end
                end
            end);

            if endConn then
                endConn:Disconnect();
            end
            endConn = UserInputService.InputEnded:Connect(function(input)
                if
                    elementConfig.Window.IsToggleDragging
                    and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch)
                then
                    elementConfig.Window.IsToggleDragging = false;
                    if moveConn then
                        moveConn:Disconnect();
                        moveConn = nil;
                    end
                    if endConn then
                        endConn:Disconnect();
                        endConn = nil;
                    end
                    if aborted then
                        return;
                    end

                    local currentX = track.Frame.Position.X.Offset;
                    if math.abs(input.Position.X - startX) < 10 then
                        toggleObj:Set(not toggleObj.Value, true, false);
                    else
                        local midPoint = currentX + (thumbWidth / 2);
                        toggleObj:Set(midPoint > (pillWidth / 2), true, false);
                    end

                    if not isFirstLoad then
                        TweenService:Create(
                            track.Frame.Bar.UIScale,
                            tweenNew(0.23, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
                            { Scale = 1 }
                        ):Play();
                        TweenService:Create(
                            track.Frame.Bar,
                            tweenNew(0.23, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
                            { ImageTransparency = 0 }
                        ):Play();
                    else
                        track.Frame.Bar.UIScale.Scale = 1;
                        track.Frame.Bar.ImageTransparency = 0;
                    end
                end
            end);
        end

        return wrapper, ctrl;
    end

    local CheckboxSwitch = {};
    function CheckboxSwitch.New(_, iconName, iconSize, parent, callback, elementConfig)
        local ctrl = {};
        iconName = iconName or "sfsymbols:checkmark";
        local radius = 9;

        local iconObj = Creator.Image(
            iconName,
            iconName,
            0,
            elementConfig and elementConfig.Window.Folder or "Temp",
            "Checkbox",
            true,
            false,
            "CheckboxIcon"
        );
        iconObj.Size = udim2(1, -26 + iconSize, 1, -26 + iconSize);
        iconObj.AnchorPoint = VEC2_CENTER;
        iconObj.Position = UDIM2_CENTER;

        local wrapper = New("Frame", {
            Size = udim2(0, 26, 0, 26),
            BackgroundTransparency = 1,
            Parent = parent,
        });

        local box = Creator.NewRoundFrame(radius, "Squircle", {
            ImageTransparency = 0.85,
            ThemeTag = { ImageColor3 = "Text" },
            Parent = wrapper,
            Size = udim2(0, 26, 0, 26),
        }, {
            Creator.NewRoundFrame(radius, "Squircle", {
                Size = UDIM2_FULL,
                Name = "Layer",
                ThemeTag = { ImageColor3 = "Checkbox" },
                ImageTransparency = 1,
            }),
            Creator.NewRoundFrame(radius, "SquircleOutline", {
                Size = UDIM2_FULL,
                Name = "Stroke",
                ImageColor3 = COLOR_WHITE,
                ImageTransparency = 1,
            }, {
                New("UIGradient", {
                    Rotation = 90,
                    Transparency = TRANS_SEQ_SWITCH,
                }),
            }),
            iconObj,
        });

        function ctrl:Set(value, triggerCallback)
            local targetTrans = value and 0 or 1;
            if not isFirstLoad then
                TweenService:Create(box.Layer, value and TWEEN_006 or TWEEN_005, { ImageTransparency = targetTrans }):Play();
                TweenService:Create(iconObj.ImageLabel, TWEEN_006, { ImageTransparency = targetTrans }):Play();
            else
                box.Layer.ImageTransparency = targetTrans;
                iconObj.ImageLabel.ImageTransparency = targetTrans;
            end
            if triggerCallback ~= false then
                tspawn(function()
                    if callback then
                        Creator.SafeCallback(callback, value);
                    end
                end);
            end
        end

        return wrapper, ctrl;
    end

    local ToggleElement = {};
    function ToggleElement:New(config)
        local unlocked = true;
        local toggle = {
            __type = "Toggle",
            Title = config.Title or "Toggle",
            Desc = config.Desc or nil,
            Locked = config.Locked or false,
            Value = config.Value == true,
            Icon = config.Icon or nil,
            IconSize = config.IconSize or 23,
            Type = config.Type or "Toggle",
            Bindable = config.Bindable or nil,
            HasBindable = (config.Bindable ~= nil and config.Bindable ~= false),
            BindToGlobal = config.BindToGlobal or nil,
            PathName = config.PathName,
            IsSaveBindableToggle = config.IsSaveBindableToggle or config.SaveBindableToggle or false,
            Indicator = (type(config.Indicator) == "string" and config.Indicator ~= "") and config.Indicator or nil,
            Callback = config.Callback or function() end,
            UIElements = {},
        };

        local function syncIndicator()
            if toggle.Indicator then
                IndicatorModule.Set(toggle, toggle.Value == true, toggle.Indicator, toggle.Bindable);
            else
                IndicatorModule.Remove(toggle);
            end
        end

        function toggle:SetIndicator(newLabel)
            toggle.Indicator = (type(newLabel) == "string" and newLabel ~= "") and newLabel or nil;
            syncIndicator();
        end

        local initialValue = toggle.Value;

        toggle.ToggleFrame = createElementFrame({
            Title = toggle.Title,
            Desc = toggle.Desc,
            Window = config.Window,
            Parent = config.Parent,
            TextOffset = 52,
            Hover = false,
            Tab = config.Tab,
            Index = config.Index,
            ElementTable = toggle,
            ParentConfig = config,
        });

        function toggle:Lock()
            toggle.Locked = true;
            unlocked = false;
            return toggle.ToggleFrame:Lock();
        end
        function toggle:Unlock()
            toggle.Locked = false;
            unlocked = true;
            return toggle.ToggleFrame:Unlock();
        end
        if toggle.Locked then
            toggle:Lock();
        end

        local switchFrame, switchCtrl;
        if toggle.Type == "Toggle" then
            switchFrame, switchCtrl = ToggleSwitch.New(
                toggle.Value,
                toggle.Icon,
                toggle.IconSize,
                toggle.ToggleFrame.UIElements.Main,
                toggle.Callback,
                config.Window.NewElements,
                config
            );
        elseif toggle.Type == "Checkbox" then
            switchFrame, switchCtrl = CheckboxSwitch.New(
                toggle.Value,
                toggle.Icon,
                toggle.IconSize,
                toggle.ToggleFrame.UIElements.Main,
                toggle.Callback,
                config
            );
        else
            error("Unknown Toggle Type: " .. tostring(toggle.Type));
        end

        switchFrame.AnchorPoint = vec2(1, config.Window.NewElements and 0 or 0.5);
        switchFrame.Position = udim2(1, 0, config.Window.NewElements and 0 or 0.5, 0);

        if toggle.Bindable then
            if toggle.BindToGlobal and type(toggle.Bindable) == "string" and toggle.Bindable ~= "+" and toggle.Bindable ~= "++" then
                GlobalBinds[toggle.BindToGlobal] = toggle.Bindable;
            end
            local keybindPill = LabelPill.New(
                type(toggle.Bindable) == "string" and toggle.Bindable or "None",
                nil,
                toggle.ToggleFrame.UIElements.Main
            );
            toggle.UIElements.Keybind = keybindPill;
            keybindPill.Size = udim2(0, 24 + keybindPill.Frame.Frame.TextLabel.TextBounds.X, 0, 28);
            keybindPill.AnchorPoint = vec2(1, 0.5);
            local xOffset = toggle.Type == "Toggle" and (config.Window.NewElements and 55 or 65) or 45;
            keybindPill.Position = udim2(1, -xOffset, config.Window.NewElements and 0 or 0.5, config.Window.NewElements and -5 or 0);
            New("UIScale", { Parent = keybindPill, Scale = 0.85 });
            keybindPill.Parent = switchFrame;
            keybindPill.LayoutOrder = -1;

            local listLayout = Instance.new("UIListLayout");
            listLayout.Padding = udim(0, 5);
            listLayout.SortOrder = Enum.SortOrder.LayoutOrder;
            listLayout.FillDirection = Enum.FillDirection.Horizontal;
            listLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right;
            listLayout.VerticalAlignment = Enum.VerticalAlignment.Center;
            listLayout.Parent = switchFrame;

            keybindPill.Frame.Frame.TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
            Creator.AddSignal(keybindPill.Frame.Frame.TextLabel:GetPropertyChangedSignal("TextBounds"), function()
                keybindPill.Size = udim2(0, 24 + keybindPill.Frame.Frame.TextLabel.TextBounds.X, 0, 28);
            end);

            local picking = false;
            Creator.AddSignal(keybindPill.MouseButton1Click, function()
                if toggle.Bindable and toggle.Bindable ~= "+" and toggle.Bindable ~= "++" then
                    toggle.Bindable = nil;
                    keybindPill.Frame.Frame.TextLabel.Text = toggle.BindToGlobal and "++" or "+";
                    if toggle.BindToGlobal then
                        GlobalBinds[toggle.BindToGlobal] = nil;
                    elseif toggle.PathName then
                        BindConfig[toggle.PathName] = nil;
                    end
                    syncIndicator();
                    return;
                end
                if unlocked and not picking then
                    picking = true;
                    toggle.Bindable = nil;
                    keybindPill.Frame.Frame.TextLabel.Text = "...";
                    twait(0.2);
                    local beganConn;
                    beganConn = UserInputService.InputBegan:Connect(function(input)
                        local keyName = nil;
                        if input.UserInputType == Enum.UserInputType.Keyboard then
                            keyName = input.KeyCode.Name;
                        elseif input.UserInputType == Enum.UserInputType.MouseButton1 then
                            keyName = "MouseButton1";
                        elseif input.UserInputType == Enum.UserInputType.MouseButton2 then
                            keyName = "MouseButton2";
                        end
                        if not keyName then
                            return;
                        end
                        local endedConn;
                        endedConn = UserInputService.InputEnded:Connect(function(endInput)
                            if
                                endInput.KeyCode.Name == keyName
                                or (keyName == "MouseButton1" and endInput.UserInputType == Enum.UserInputType.MouseButton1)
                                or (keyName == "MouseButton2" and endInput.UserInputType == Enum.UserInputType.MouseButton2)
                            then
                                picking = false;
                                keybindPill.Frame.Frame.TextLabel.Text = keyName;
                                if toggle.BindToGlobal then
                                    GlobalBinds[toggle.BindToGlobal] = keyName;
                                elseif toggle.PathName then
                                    BindConfig[toggle.PathName] = keyName;
                                end
                                toggle.Bindable = keyName;
                                syncIndicator();
                                if beganConn then
                                    beganConn:Disconnect();
                                end
                                if endedConn then
                                    endedConn:Disconnect();
                                end
                            end
                        end);
                    end);
                end
            end);

            Creator.AddSignal(UserInputService.InputBegan, function(input)
                if
                    not toggle.Bindable
                    or toggle.Bindable == "+"
                    or toggle.Bindable == "++"
                    or toggle.BindToGlobal
                    or UserInputService:GetFocusedTextBox()
                then
                    return;
                end
                if not unlocked or picking then
                    return;
                end
                if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode.Name == toggle.Bindable then
                    toggle:Set(not toggle.Value);
                elseif input.UserInputType == Enum.UserInputType.MouseButton1 and toggle.Bindable == "MouseButton1" then
                    toggle:Set(not toggle.Value);
                elseif input.UserInputType == Enum.UserInputType.MouseButton2 and toggle.Bindable == "MouseButton2" then
                    toggle:Set(not toggle.Value);
                end
            end);
        end

        function toggle:SetBind(keyName)
            if not toggle.HasBindable then
                return;
            end
            local isEmpty = (keyName == nil or keyName == "" or keyName == "+" or keyName == "++");
            if isEmpty then
                toggle.Bindable = nil;
                if toggle.UIElements.Keybind then
                    toggle.UIElements.Keybind.Frame.Frame.TextLabel.Text = toggle.BindToGlobal and "++" or "+";
                end
                if toggle.BindToGlobal then
                    GlobalBinds[toggle.BindToGlobal] = nil;
                elseif toggle.PathName then
                    BindConfig[toggle.PathName] = nil;
                end
            else
                toggle.Bindable = keyName;
                if toggle.UIElements.Keybind then
                    toggle.UIElements.Keybind.Frame.Frame.TextLabel.Text = keyName;
                end
                if toggle.BindToGlobal then
                    GlobalBinds[toggle.BindToGlobal] = keyName;
                elseif toggle.PathName then
                    BindConfig[toggle.PathName] = keyName;
                end
            end
            syncIndicator();
        end

        function toggle:Set(newValue, triggerCallback, skipPositionTween)
            if unlocked then
                switchCtrl:Set(newValue, triggerCallback, skipPositionTween or false);
                toggle.Value = newValue;
                if toggle.IsSaveBindableToggle and config.Window then
                    config.Window.SaveBindableKeys = (newValue == true);
                end
                syncIndicator();
            end
        end

        Creator.AddSignal(toggle.ToggleFrame.UIElements.Main.Destroying, function()
            IndicatorModule.Remove(toggle);
        end);

        toggle:Set(toggle.Value, false, false);

        if config.Window.NewElements and switchCtrl.Animate then
            Creator.AddSignal(toggle.ToggleFrame.UIElements.Main.InputBegan, function(input)
                if
                    not config.Window.IsToggleDragging
                    and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch)
                then
                    switchCtrl:Animate(input, toggle);
                end
            end);
        else
            Creator.AddSignal(toggle.ToggleFrame.UIElements.Main.MouseButton1Click, function()
                toggle:Set(not toggle.Value, nil, config.Window.NewElements);
            end);
        end

        if GG and GG.LoadingSignal then
            local loadConn = nil;
            loadConn = GG.LoadingSignal:Connect(function(progress)
                if progress == 100 then
                    if initialValue then
                        pcall(function()
                            if toggle and toggle.ToggleFrame and toggle.ToggleFrame.UIElements and toggle.ToggleFrame.UIElements.Main and toggle.ToggleFrame.UIElements.Main.Parent then
                                toggle:Set(initialValue);
                            end
                        end);
                    end
                    if loadConn then
                        loadConn:Disconnect();
                        loadConn = nil;
                    end
                end
            end);
        end

        return toggle.__type, toggle;
    end

    local SliderElement = {};
    function SliderElement:New(config)
        local isDragging = false;
        local slider = {
            __type = "Slider",
            Title = config.Title or nil,
            Desc = config.Desc or nil,
            Locked = config.Locked or nil,
            Value = config.Value or {},
            Icons = config.Icons or nil,
            IsTooltip = config.IsTooltip or false,
            IsTextbox = config.IsTextbox,
            Step = config.Step or 1,
            Callback = config.Callback or function() end,
            UIElements = {},
            IsFocusing = false,
            Width = config.Width or 130,
            TextBoxWidth = config.Window.NewElements and 40 or 30,
            ThumbSize = 13,
            IconSize = 26,
            allign = config.allign or Enum.TextXAlignment.Right,
        };

        if type(slider.Icons) == "table" and next(slider.Icons) == nil then
            slider.Icons = {
                From = "sfsymbols:sunMinFill",
                To = "sfsymbols:sunMaxFill",
            };
        end

        if slider.IsTextbox == nil and slider.Title == nil then
            slider.IsTextbox = false;
        else
            slider.IsTextbox = slider.IsTextbox ~= false;
        end

        local minVal = slider.Value.Min or 0;
        local maxVal = slider.Value.Max or 100;
        local currentVal = slider.Value.Default or minVal;
        local lastVal = currentVal;
        local initialRatio = mclamp((currentVal - minVal) / mmax(maxVal - minVal, 0.0001), 0, 1);
        local unlocked = true;
        local isFloatStep = slider.Step % 1 ~= 0;

        local function formatValue(v)
            if isFloatStep then
                return tonumber(string.format("%.2f", v));
            end
            return tonumber(mfloor(v + 0.5));
        end

        local function snapValue(v)
            return mfloor(v / slider.Step + 0.5) * slider.Step;
        end

        local fromIcon, toIcon, iconPaddingOffset = nil, nil, 32;
        if slider.Icons then
            if slider.Icons.From then
                fromIcon = Creator.Image(
                    slider.Icons.From,
                    slider.Icons.From,
                    0,
                    config.Window.Folder,
                    "SliderIconFrom",
                    true,
                    true,
                    "SliderIconFrom"
                );
                fromIcon.Size = udim2(0, slider.IconSize, 0, slider.IconSize);
                iconPaddingOffset = iconPaddingOffset + slider.IconSize - 2;
            end
            if slider.Icons.To then
                toIcon = Creator.Image(
                    slider.Icons.To,
                    slider.Icons.To,
                    0,
                    config.Window.Folder,
                    "SliderIconTo",
                    true,
                    true,
                    "SliderIconTo"
                );
                toIcon.Size = udim2(0, slider.IconSize, 0, slider.IconSize);
                iconPaddingOffset = iconPaddingOffset + slider.IconSize - 2;
            end
        end

        slider.SliderFrame = createElementFrame({
            Title = slider.Title,
            Desc = slider.Desc,
            Parent = config.Parent,
            TextOffset = slider.Width,
            Hover = false,
            Tab = config.Tab,
            Index = config.Index,
            Window = config.Window,
            ElementTable = slider,
            ParentConfig = config,
        });

        slider.UIElements.SliderIcon = Creator.NewRoundFrame(99, "Squircle", {
            ImageTransparency = 0.95,
            Size = udim2(1, not slider.IsTextbox and -iconPaddingOffset or (-slider.TextBoxWidth - 8), 0, 4),
            AnchorPoint = VEC2_CENTER,
            Position = UDIM2_CENTER,
            Name = "Frame",
            ThemeTag = { ImageColor3 = "Text" },
        }, {
            Creator.NewRoundFrame(99, "Squircle", {
                Name = "Frame",
                Size = udim2(initialRatio, 0, 1, 0),
                ImageTransparency = 0.1,
                ThemeTag = { ImageColor3 = "Slider" },
            }, {
                Creator.NewRoundFrame(99, "Squircle", {
                    Size = udim2(
                        0,
                        config.Window.NewElements and (slider.ThumbSize * 2) or (slider.ThumbSize + 2),
                        0,
                        config.Window.NewElements and (slider.ThumbSize + 4) or (slider.ThumbSize + 2)
                    ),
                    Position = udim2(1, 0, 0.5, 0),
                    AnchorPoint = VEC2_CENTER,
                    ThemeTag = { ImageColor3 = "SliderThumb" },
                    Name = "Thumb",
                }, {
                    Creator.NewRoundFrame(99, "SquircleOutline2", {
                        Size = UDIM2_FULL,
                        ImageColor3 = COLOR_WHITE,
                        Name = "Highlight",
                        ImageTransparency = 0.45,
                    }, {
                        New("UIGradient", {
                            Rotation = 60,
                            Color = COLOR_SEQ_WHITE_3,
                            Transparency = TRANS_SEQ_EDGE_01,
                        }),
                    }),
                }),
            }),
        });

        local textBox = New("TextBox", {
            Size = udim2(0, slider.TextBoxWidth, 0, 0),
            TextXAlignment = slider.allign,
            Text = tostring(formatValue(currentVal)),
            ThemeTag = { TextColor3 = "Text" },
            TextTransparency = 0.4,
            AutomaticSize = Enum.AutomaticSize.Y,
            TextSize = 15,
            FontFace = getCachedFont(Creator.Font, Enum.FontWeight.Medium),
            BackgroundTransparency = 1,
            LayoutOrder = -1,
            Visible = slider.IsTextbox,
        });

        slider.UIElements.SliderContainer = New("Frame", {
            Size = udim2(slider.Title == nil and 1 or 0, slider.Title == nil and 0 or slider.Width, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Position = udim2(1, slider.IsTextbox and (config.Window.NewElements and -16 or 0) or 0, 0.5, 0),
            AnchorPoint = vec2(1, 0.5),
            BackgroundTransparency = 1,
            Parent = slider.SliderFrame.UIElements.Main,
        }, {
            New("UIListLayout", {
                Padding = udim(0, slider.Title ~= nil and 8 or 12),
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalAlignment = slider.Icons
                    and (slider.Icons.From and (slider.Icons.To and Enum.HorizontalAlignment.Center or Enum.HorizontalAlignment.Left)
                        or (slider.Icons.To and Enum.HorizontalAlignment.Right))
                    or Enum.HorizontalAlignment.Center,
            }),
            fromIcon,
            slider.UIElements.SliderIcon,
            toIcon,
            textBox,
        });

        local tooltip = nil;
        if slider.IsTooltip then
            tooltip = TooltipModule.New(tostring(currentVal), slider.UIElements.SliderIcon.Frame.Thumb, true, "Secondary", "Small", false);
            tooltip.Container.AnchorPoint = vec2(0.5, 1);
            tooltip.Container.Position = udim2(0.5, 0, 0, -8);
        end

        function slider:Lock()
            slider.Locked = true;
            unlocked = false;
            return slider.SliderFrame:Lock();
        end
        function slider:Unlock()
            slider.Locked = false;
            unlocked = true;
            return slider.SliderFrame:Unlock();
        end
        if slider.Locked then
            slider:Lock();
        end

        local scrollingFrame = config.Tab.UIElements.ContainerFrame;

        local function applyRatio(ratio)
            local sMin = slider.Value.Min or 0;
            local sMax = slider.Value.Max or 100;
            local nextVal = mclamp(snapValue(sMin + ratio * (sMax - sMin)), sMin, sMax);
            if nextVal ~= lastVal then
                if not isFirstLoad then
                    TweenService:Create(slider.UIElements.SliderIcon.Frame, TWEEN_005, { Size = udim2(ratio, 0, 1, 0) }):Play();
                else
                    slider.UIElements.SliderIcon.Frame.Size = udim2(ratio, 0, 1, 0);
                end
                local formatted = formatValue(nextVal);
                textBox.Text = tostring(formatted);
                if tooltip then
                    tooltip.TitleFrame.Text = tostring(formatted);
                end
                slider.Value.Default = formatted;
                lastVal = nextVal;
                Creator.SafeCallback(slider.Callback, formatted);
            end
        end

        function slider:Set(targetVal, inputObj)
            if not unlocked then
                return;
            end
            if
                not slider.IsFocusing
                and not isDragging
                and (not inputObj or inputObj.UserInputType == Enum.UserInputType.MouseButton1 or inputObj.UserInputType == Enum.UserInputType.Touch)
            then
                if inputObj then
                    local isTouch = inputObj.UserInputType == Enum.UserInputType.Touch;
                    scrollingFrame.ScrollingEnabled = false;
                    isDragging = true;

                    local trackX = slider.UIElements.SliderIcon.AbsolutePosition.X;
                    local trackW = mmax(slider.UIElements.SliderIcon.AbsoluteSize.X, 1);
                    local pointerX = isTouch and inputObj.Position.X or UserInputService:GetMouseLocation().X;
                    applyRatio(mclamp((pointerX - trackX) / trackW, 0, 1));

                    local stepConn, endConn;
                    stepConn = RunService.RenderStepped:Connect(function()
                        local xPos = isTouch and inputObj.Position.X or UserInputService:GetMouseLocation().X;
                        local tX = slider.UIElements.SliderIcon.AbsolutePosition.X;
                        local tW = mmax(slider.UIElements.SliderIcon.AbsoluteSize.X, 1);
                        applyRatio(mclamp((xPos - tX) / tW, 0, 1));
                    end);

                    endConn = UserInputService.InputEnded:Connect(function(endInput)
                        if
                            endInput.UserInputType == Enum.UserInputType.MouseButton1
                            or endInput.UserInputType == Enum.UserInputType.Touch
                        then
                            if isTouch and endInput ~= inputObj then
                                return;
                            end
                            if stepConn then
                                stepConn:Disconnect();
                            end
                            if endConn then
                                endConn:Disconnect();
                            end
                            isDragging = false;
                            scrollingFrame.ScrollingEnabled = true;
                            if config.Window.NewElements then
                                TweenService:Create(
                                    slider.UIElements.SliderIcon.Frame.Thumb,
                                    tweenNew(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                                    {
                                        ImageTransparency = 0,
                                        Size = udim2(0, slider.ThumbSize * 2, 0, slider.ThumbSize + 4),
                                    }
                                ):Play();
                            end
                            if tooltip then
                                tooltip:Close(false);
                            end
                        end
                    end);
                else
                    local sMin = slider.Value.Min or 0;
                    local sMax = slider.Value.Max or 100;
                    targetVal = mclamp(targetVal, sMin, sMax);
                    local ratio = mclamp((targetVal - sMin) / mmax(sMax - sMin, 0.0001), 0, 1);
                    local snapped = snapValue(sMin + ratio * (sMax - sMin));
                    if snapped ~= lastVal then
                        TweenService:Create(slider.UIElements.SliderIcon.Frame, TWEEN_005, { Size = udim2(ratio, 0, 1, 0) }):Play();
                        local formatted = formatValue(snapped);
                        textBox.Text = tostring(formatted);
                        if tooltip then
                            tooltip.TitleFrame.Text = tostring(formatted);
                        end
                        slider.Value.Default = formatted;
                        lastVal = snapped;
                        Creator.SafeCallback(slider.Callback, formatted);
                    end
                end
            end
        end

        function slider:SetMax(newMax)
            slider.Value.Max = newMax;
            local val = tonumber(slider.Value.Default) or lastVal;
            if val > newMax then
                slider:Set(newMax);
            else
                local sMin = slider.Value.Min or 0;
                local ratio = mclamp((val - sMin) / mmax(newMax - sMin, 0.0001), 0, 1);
                TweenService:Create(slider.UIElements.SliderIcon.Frame, TWEEN_010, { Size = udim2(ratio, 0, 1, 0) }):Play();
            end
        end

        function slider:SetMin(newMin)
            slider.Value.Min = newMin;
            local val = tonumber(slider.Value.Default) or lastVal;
            if val < newMin then
                slider:Set(newMin);
            else
                local sMax = slider.Value.Max or 100;
                local ratio = mclamp((val - newMin) / mmax(sMax - newMin, 0.0001), 0, 1);
                TweenService:Create(slider.UIElements.SliderIcon.Frame, TWEEN_010, { Size = udim2(ratio, 0, 1, 0) }):Play();
            end
        end

        Creator.AddSignal(textBox.FocusLost, function(enterPressed)
            if enterPressed then
                local parsed = tonumber(textBox.Text);
                if parsed then
                    slider:Set(parsed);
                else
                    textBox.Text = tostring(formatValue(lastVal));
                    if tooltip then
                        tooltip.TitleFrame.Text = tostring(formatValue(lastVal));
                    end
                end
            end
        end);

        Creator.AddSignal(slider.UIElements.SliderContainer.InputBegan, function(input)
            if slider.Locked or isDragging then
                return;
            end
            slider:Set(currentVal, input);
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                if config.Window.NewElements then
                    TweenService:Create(
                        slider.UIElements.SliderIcon.Frame.Thumb,
                        tweenNew(0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
                        {
                            ImageTransparency = 0.85,
                            Size = udim2(0, (slider.ThumbSize * 2) + 8, 0, slider.ThumbSize + 8),
                        }
                    ):Play();
                end
                if tooltip then
                    tooltip:Open();
                end
            end
        end);

        Creator.SafeCallback(slider.Callback, formatValue(tonumber(textBox.Text) or currentVal));
        return slider.__type, slider;
    end

    local KeybindElement = {};
    function KeybindElement:New(config)
        local unlocked = true;
        local keybind = {
            __type = "Keybind",
            Title = config.Title or "Keybind",
            Desc = config.Desc or nil,
            Locked = config.Locked or false,
            Value = config.Value or nil,
            Callback = config.Callback or function() end,
            CanChange = config.CanChange ~= false,
            Picking = false,
            UIElements = {},
        };

        keybind.KeybindFrame = createElementFrame({
            Title = keybind.Title,
            Desc = keybind.Desc,
            Parent = config.Parent,
            TextOffset = 85,
            Hover = keybind.CanChange,
            Tab = config.Tab,
            Index = config.Index,
            Window = config.Window,
            ElementTable = keybind,
            ParentConfig = config,
        });

        local pill = LabelPill.New(keybind.Value, nil, keybind.KeybindFrame.UIElements.Main);
        keybind.UIElements.Keybind = pill;
        pill.Size = udim2(0, 24 + pill.Frame.Frame.TextLabel.TextBounds.X, 0, 42);
        pill.AnchorPoint = vec2(1, 0.5);
        pill.Position = udim2(1, 0, 0.5, 0);
        pill.Frame.Frame.TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
        New("UIScale", { Parent = pill, Scale = 0.85 });

        Creator.AddSignal(pill.Frame.Frame.TextLabel:GetPropertyChangedSignal("TextBounds"), function()
            pill.Size = udim2(0, 24 + pill.Frame.Frame.TextLabel.TextBounds.X, 0, 42);
        end);

        function keybind:Lock()
            keybind.Locked = true;
            unlocked = false;
            return keybind.KeybindFrame:Lock();
        end
        function keybind:Unlock()
            keybind.Locked = false;
            unlocked = true;
            return keybind.KeybindFrame:Unlock();
        end
        function keybind:Set(newKey)
            keybind.Value = newKey;
            pill.Frame.Frame.TextLabel.Text = newKey or "";
        end

        if keybind.Locked then
            keybind:Lock();
        end

        Creator.AddSignal(keybind.KeybindFrame.UIElements.Main.MouseButton1Click, function()
            if unlocked and keybind.CanChange and not keybind.Picking then
                keybind.Picking = true;
                pill.Frame.Frame.TextLabel.Text = "...";
                twait(0.2);
                local beganConn;
                beganConn = UserInputService.InputBegan:Connect(function(input)
                    local keyName = nil;
                    if input.UserInputType == Enum.UserInputType.Keyboard then
                        keyName = input.KeyCode.Name;
                    elseif input.UserInputType == Enum.UserInputType.MouseButton1 then
                        keyName = "MouseButton1";
                    elseif input.UserInputType == Enum.UserInputType.MouseButton2 then
                        keyName = "MouseButton2";
                    end
                    if not keyName then
                        return;
                    end
                    local endConn;
                    endConn = UserInputService.InputEnded:Connect(function(endInput)
                        if
                            endInput.KeyCode.Name == keyName
                            or (keyName == "MouseButton1" and endInput.UserInputType == Enum.UserInputType.MouseButton1)
                            or (keyName == "MouseButton2" and endInput.UserInputType == Enum.UserInputType.MouseButton2)
                        then
                            keybind.Picking = false;
                            pill.Frame.Frame.TextLabel.Text = keyName;
                            keybind.Value = keyName;
                            if beganConn then
                                beganConn:Disconnect();
                            end
                            if endConn then
                                endConn:Disconnect();
                            end
                        end
                    end);
                end);
            end
        end);

        Creator.AddSignal(UserInputService.InputBegan, function(input)
            if UserInputService:GetFocusedTextBox() or not unlocked or keybind.Picking then
                return;
            end
            if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode.Name == keybind.Value then
                Creator.SafeCallback(keybind.Callback, input.KeyCode.Name);
            elseif input.UserInputType == Enum.UserInputType.MouseButton1 and keybind.Value == "MouseButton1" then
                Creator.SafeCallback(keybind.Callback, "MouseButton1");
            elseif input.UserInputType == Enum.UserInputType.MouseButton2 and keybind.Value == "MouseButton2" then
                Creator.SafeCallback(keybind.Callback, "MouseButton2");
            end
        end);

        if keybind.Value then
            keybind:Set(keybind.Value);
        end

        return keybind.__type, keybind;
    end

    local InputElement = {};
    function InputElement:New(config)
        local unlocked = true;
        local inputElem = {
            __type = "Input",
            Title = config.Title or "Input",
            Desc = config.Desc or nil,
            Type = config.Type or "Input",
            Locked = config.Locked or false,
            InputIcon = config.InputIcon or false,
            Placeholder = config.Placeholder or "Enter Text...",
            Value = config.Value or "",
            Callback = config.Callback or function() end,
            ClearTextOnFocus = config.ClearTextOnFocus or false,
            Flag = config.Flag or nil,
            IsConfigName = config.IsConfigName or config.IsConfigPath or false,
            UIElements = {},
            Width = 150,
        };

        inputElem.InputFrame = createElementFrame({
            Title = inputElem.Title,
            Desc = inputElem.Desc,
            Parent = config.Parent,
            TextOffset = inputElem.Width,
            Hover = false,
            Tab = config.Tab,
            Index = config.Index,
            Window = config.Window,
            ElementTable = inputElem,
            ParentConfig = config,
        });

        local boxContainer = UIInput.New(
            inputElem.Placeholder,
            inputElem.InputIcon,
            inputElem.Type == "Textarea" and inputElem.InputFrame.UIElements.Container or inputElem.InputFrame.UIElements.Main,
            inputElem.Type,
            function(text)
                inputElem:Set(text, true);
            end,
            nil,
            config.Window.NewElements and 12 or 10,
            inputElem.ClearTextOnFocus
        );

        if inputElem.Type == "Input" then
            boxContainer.Size = udim2(0, inputElem.Width, 0, 36);
            boxContainer.Position = udim2(1, 0, config.Window.NewElements and 0 or 0.5, 0);
            boxContainer.AnchorPoint = vec2(1, config.Window.NewElements and 0 or 0.5);
        else
            boxContainer.Size = udim2(1, 0, 0, 148);
        end
        New("UIScale", { Parent = boxContainer, Scale = 1 });

        function inputElem:Lock()
            inputElem.Locked = true;
            unlocked = false;
            return inputElem.InputFrame:Lock();
        end
        function inputElem:Unlock()
            inputElem.Locked = false;
            unlocked = true;
            return inputElem.InputFrame:Unlock();
        end
        function inputElem:Set(value, fromCallback)
            if unlocked then
                local strVal = value ~= nil and tostring(value) or "";
                inputElem.Value = strVal;
                if inputElem.IsConfigName and config.Window and strVal:gsub("%s+", "") ~= "" then
                    config.Window.ConfigFileName = strVal;
                end
                Creator.SafeCallback(inputElem.Callback, strVal);
                if not fromCallback then
                    boxContainer.Frame.Frame.TextBox.Text = strVal;
                end
            end
        end
        function inputElem:SetPlaceholder(text)
            boxContainer.Frame.Frame.TextBox.PlaceholderText = text;
            inputElem.Placeholder = text;
        end

        inputElem:Set(inputElem.Value);
        if inputElem.Locked then
            inputElem:Lock();
        end

        return inputElem.__type, inputElem;
    end

    local DividerElement = {};
    function DividerElement:New(config)
        local line = New("Frame", {
            Size = config.ParentType ~= "Group" and udim2(1, 0, 0, 1) or udim2(0, 1, 1, 0),
            Position = UDIM2_CENTER,
            AnchorPoint = VEC2_CENTER,
            BackgroundTransparency = 0.9,
            ThemeTag = { BackgroundColor3 = "Text" },
        });
        local frame = New("Frame", {
            Parent = config.Parent,
            Size = config.ParentType ~= "Group" and udim2(1, -7, 0, 7) or udim2(0, 7, 0, 28),
            BackgroundTransparency = 1,
        }, { line });
        return "Divider", { __type = "Divider", ElementFrame = frame };
    end

    local DropdownMenu = {};
    function DropdownMenu.New(config, dropdown, styleConfig, unlockedRef, mode)
        local menu = {};
        if not dropdown.Callback then
            mode = "Menu";
        end

        dropdown.UIElements.UIListLayout = New("UIListLayout", {
            Padding = udim(0, styleConfig.MenuPadding / 1.5),
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
        });

        dropdown.UIElements.Menu = Creator.NewRoundFrame(styleConfig.MenuCorner, "Squircle", {
            ThemeTag = { ImageColor3 = "Background" },
            ImageTransparency = 1,
            Size = UDIM2_FULL,
            AnchorPoint = vec2(1, 0),
            Position = udim2(1, 0, 0, 0),
        }, {
            New("UIPadding", {
                PaddingTop = udim(0, styleConfig.MenuPadding),
                PaddingLeft = udim(0, styleConfig.MenuPadding),
                PaddingRight = udim(0, styleConfig.MenuPadding),
                PaddingBottom = udim(0, styleConfig.MenuPadding),
            }),
            New("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                Padding = udim(0, styleConfig.MenuPadding),
            }),
            New("Frame", {
                BackgroundTransparency = 1,
                Size = udim2(
                    1,
                    0,
                    1,
                    dropdown.SearchBarEnabled and (-styleConfig.MenuPadding - styleConfig.SearchBarHeight) or 0
                ),
                ClipsDescendants = true,
                LayoutOrder = 999,
            }, {
                New("UICorner", { CornerRadius = udim(0, styleConfig.MenuCorner - styleConfig.MenuPadding) }),
                New("ScrollingFrame", {
                    Size = UDIM2_FULL,
                    ScrollBarThickness = 0,
                    ScrollingDirection = Enum.ScrollingDirection.Y,
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    CanvasSize = UDIM2_ZERO,
                    BackgroundTransparency = 1,
                    ScrollBarImageTransparency = 1,
                }, { dropdown.UIElements.UIListLayout }),
            }),
        });

        dropdown.UIElements.MenuCanvas = New("Frame", {
            Size = udim2(0, dropdown.MenuWidth or 170, 0, 300),
            BackgroundTransparency = 1,
            Position = udim2(-10, 0, -10, 0),
            Visible = false,
            Active = false,
            Parent = config.WindUI.DropdownGui,
            AnchorPoint = vec2(1, 0),
        }, {
            dropdown.UIElements.Menu,
            New("UISizeConstraint", {
                MinSize = vec2(170, 0),
                MaxSize = vec2(300, 400),
            }),
        });

        local function recalculateCanvasSize()
            dropdown.UIElements.Menu.Frame.ScrollingFrame.CanvasSize =
                UDim2.fromOffset(0, dropdown.UIElements.UIListLayout.AbsoluteContentSize.Y);
        end

        local function recalculateListSize()
            local cam = getCamera();
            local maxH = (cam and cam.ViewportSize.Y or 720) * 0.6;
            local contentH = dropdown.UIElements.UIListLayout.AbsoluteContentSize.Y;
            local extraH = dropdown.SearchBarEnabled
                and (styleConfig.SearchBarHeight + (styleConfig.MenuPadding * 3))
                or (styleConfig.MenuPadding * 2);
            local targetH = contentH + extraH;
            dropdown.UIElements.MenuCanvas.Size = UDim2.fromOffset(
                dropdown.UIElements.MenuCanvas.AbsoluteSize.X,
                mmin(targetH, maxH)
            );
        end

        local function updatePosition()
            local anchor = dropdown.UIElements.Dropdown or dropdown.DropdownFrame.UIElements.Main;
            local canvas = dropdown.UIElements.MenuCanvas;
            local cam = getCamera();
            local viewportY = cam and cam.ViewportSize.Y or 720;
            local spaceBelow = viewportY - (anchor.AbsolutePosition.Y + anchor.AbsoluteSize.Y) - styleConfig.MenuPadding - 54;
            local needed = canvas.AbsoluteSize.Y + styleConfig.MenuPadding;
            local offset = -54;
            if spaceBelow < needed then
                offset = needed - spaceBelow - 54;
            end
            canvas.Position = udim2(
                0,
                anchor.AbsolutePosition.X + anchor.AbsoluteSize.X,
                0,
                anchor.AbsolutePosition.Y + anchor.AbsoluteSize.Y - offset + (styleConfig.MenuPadding * 2)
            );
        end

        local searchBar = nil;

        function menu:Display()
            local values = dropdown.Values;
            local displayStr = "";
            if dropdown.Multi then
                local selectedLookup = {};
                local dVal = dropdown.Value;
                if typeof(dVal) == "table" then
                    for i = 1, #dVal do
                        local val = dVal[i];
                        local name = typeof(val) == "table" and val.Title or val;
                        selectedLookup[name] = true;
                    end
                end
                local parts = {};
                for i = 1, #values do
                    local item = values[i];
                    local name = typeof(item) == "table" and item.Title or item;
                    if selectedLookup[name] then
                        tinsert(parts, tostring(name));
                    end
                end
                displayStr = table.concat(parts, ", ");
            else
                displayStr = typeof(dropdown.Value) == "table" and dropdown.Value.Title or (dropdown.Value or "");
            end
            if dropdown.UIElements.Dropdown then
                dropdown.UIElements.Dropdown.Frame.Frame.TextLabel.Text = (displayStr == "" and "--" or displayStr);
            end
        end

        local function invokeCallback(menuItemCallback)
            menu:Display();
            if dropdown.Callback then
                tspawn(function()
                    Creator.SafeCallback(dropdown.Callback, dropdown.Value);
                end);
            elseif menuItemCallback then
                tspawn(function()
                    Creator.SafeCallback(menuItemCallback);
                end);
            end
        end

        local function applyTabItemVisual(item, bgTrans, hiTrans, txtTrans, iconTrans)
            local ui = item.UIElements.TabItem;
            playTween(ui, TWEEN_010, { ImageTransparency = bgTrans });
            playTween(ui.Highlight, TWEEN_010, { ImageTransparency = hiTrans });
            playTween(ui.Frame.Title.TextLabel, TWEEN_010, { TextTransparency = txtTrans });
            if item.UIElements.TabIcon then
                playTween(item.UIElements.TabIcon.ImageLabel, TWEEN_010, { ImageTransparency = iconTrans });
            end
        end

        function menu:LockValues(lockedNames)
            if not lockedNames then
                return;
            end
            local lockLookup = {};
            for i = 1, #lockedNames do
                lockLookup[lockedNames[i]] = true;
            end
            local tabsList = dropdown.Tabs;
            for i = 1, #tabsList do
                local tabItem = tabsList[i];
                if tabItem and tabItem.UIElements and tabItem.UIElements.TabItem then
                    if lockLookup[tabItem.Name] then
                        applyTabItemVisual(tabItem, 1, 1, 0.6, 0.6);
                        tabItem.UIElements.TabItem.Active = false;
                        tabItem.Locked = true;
                    else
                        if tabItem.Selected then
                            applyTabItemVisual(tabItem, 0.95, 0.75, 0, 0);
                        else
                            applyTabItemVisual(tabItem, 1, 1, mode == "Dropdown" and 0.4 or 0.05, mode == "Dropdown" and 0.2 or 0);
                        end
                        tabItem.UIElements.TabItem.Active = true;
                        tabItem.Locked = false;
                    end
                end
            end
        end

        function menu:Refresh(values)
            local scrollChildren = dropdown.UIElements.Menu.Frame.ScrollingFrame:GetChildren();
            for i = 1, #scrollChildren do
                local child = scrollChildren[i];
                if not child:IsA("UIListLayout") then
                    child:Destroy();
                end
            end
            dropdown.Tabs = {};

            if dropdown.SearchBarEnabled and not searchBar then
                searchBar = UIInput.New("Search...", "search", dropdown.UIElements.Menu, nil, function(query)
                    local lowerQuery = string.lower(query);
                    local tabsList = dropdown.Tabs;
                    for i = 1, #tabsList do
                        local tabItem = tabsList[i];
                        tabItem.UIElements.TabItem.Visible = string.find(string.lower(tabItem.Name), lowerQuery, 1, true) ~= nil;
                    end
                    recalculateListSize();
                    recalculateCanvasSize();
                end, true);
                searchBar.Size = udim2(1, 0, 0, styleConfig.SearchBarHeight);
                searchBar.Position = UDIM2_ZERO;
                searchBar.Name = "SearchBar";
            end

            if dropdown.Multi and typeof(dropdown.Value) == "string" then
                for i = 1, #values do
                    local val = values[i];
                    if typeof(val) == "table" and val.Title == dropdown.Value then
                        dropdown.Value = { val };
                        break;
                    elseif val == dropdown.Value then
                        dropdown.Value = { dropdown.Value };
                        break;
                    end
                end
            end

            for idx = 1, #values do
                local rawItem = values[idx];
                local isTable = typeof(rawItem) == "table";
                if not (isTable and rawItem.Type == "Divider") then
                    local tabItem = {
                        Name = isTable and rawItem.Title or rawItem,
                        Desc = isTable and rawItem.Desc or nil,
                        Icon = isTable and rawItem.Icon or nil,
                        Original = rawItem,
                        Selected = false,
                        Locked = isTable and rawItem.Locked or false,
                        UIElements = {},
                    };

                    local tabIcon = nil;
                    if tabItem.Icon then
                        tabIcon = Creator.Image(tabItem.Icon, tabItem.Icon, 0, config.Window.Folder, "Dropdown", true);
                        tabIcon.Size = udim2(0, styleConfig.TabIcon, 0, styleConfig.TabIcon);
                        tabIcon.ImageLabel.ImageTransparency = mode == "Dropdown" and 0.2 or 0;
                        tabItem.UIElements.TabIcon = tabIcon;
                    end

                    tabItem.UIElements.TabItem = Creator.NewRoundFrame(
                        styleConfig.MenuCorner - styleConfig.MenuPadding,
                        "Squircle",
                        {
                            Size = udim2(1, 0, 0, 36),
                            AutomaticSize = tabItem.Desc and Enum.AutomaticSize.Y or Enum.AutomaticSize.None,
                            ImageTransparency = 1,
                            Parent = dropdown.UIElements.Menu.Frame.ScrollingFrame,
                            ThemeTag = { ImageColor3 = "Hover" },
                            Active = not tabItem.Locked,
                        },
                        {
                            Creator.NewRoundFrame(styleConfig.MenuCorner - styleConfig.MenuPadding, "SquircleOutline", {
                                Size = UDIM2_FULL,
                                ThemeTag = { ImageColor3 = "Hover" },
                                ImageTransparency = 1,
                                Name = "Highlight",
                            }, {
                                New("UIGradient", {
                                    Rotation = 80,
                                    Color = COLOR_SEQ_WHITE_3,
                                    Transparency = TRANS_SEQ_EDGE_01,
                                }),
                            }),
                            New("Frame", { Size = UDIM2_FULL, BackgroundTransparency = 1 }, {
                                New("UIListLayout", {
                                    Padding = udim(0, styleConfig.TabPadding),
                                    FillDirection = Enum.FillDirection.Horizontal,
                                    VerticalAlignment = Enum.VerticalAlignment.Center,
                                }),
                                New("UIPadding", {
                                    PaddingTop = udim(0, styleConfig.TabPadding),
                                    PaddingLeft = udim(0, styleConfig.TabPadding),
                                    PaddingRight = udim(0, styleConfig.TabPadding),
                                    PaddingBottom = udim(0, styleConfig.TabPadding),
                                }),
                                New("UICorner", { CornerRadius = udim(0, styleConfig.MenuCorner - styleConfig.MenuPadding) }),
                                tabIcon,
                                New("Frame", {
                                    Size = udim2(1, tabIcon and (-styleConfig.TabPadding - styleConfig.TabIcon) or 0, 0, 0),
                                    BackgroundTransparency = 1,
                                    AutomaticSize = Enum.AutomaticSize.Y,
                                    Name = "Title",
                                }, {
                                    New("TextLabel", {
                                        Text = tabItem.Name,
                                        TextXAlignment = Enum.TextXAlignment.Left,
                                        FontFace = getCachedFont(Creator.Font, Enum.FontWeight.Medium),
                                        ThemeTag = { TextColor3 = "Text", BackgroundColor3 = "Text" },
                                        TextSize = 15,
                                        BackgroundTransparency = 1,
                                        TextTransparency = mode == "Dropdown" and 0.4 or 0.05,
                                        LayoutOrder = 999,
                                        AutomaticSize = Enum.AutomaticSize.Y,
                                        Size = udim2(1, 0, 0, 0),
                                    }),
                                    New("TextLabel", {
                                        Text = tabItem.Desc or "",
                                        TextXAlignment = Enum.TextXAlignment.Left,
                                        FontFace = getCachedFont(Creator.Font, Enum.FontWeight.Regular),
                                        ThemeTag = { TextColor3 = "Text", BackgroundColor3 = "Text" },
                                        TextSize = 15,
                                        BackgroundTransparency = 1,
                                        TextTransparency = mode == "Dropdown" and 0.6 or 0.35,
                                        LayoutOrder = 999,
                                        AutomaticSize = Enum.AutomaticSize.Y,
                                        TextWrapped = true,
                                        Size = udim2(1, 0, 0, 0),
                                        Visible = tabItem.Desc ~= nil,
                                        Name = "Desc",
                                    }),
                                    New("UIListLayout", {
                                        Padding = udim(0, styleConfig.TabPadding / 3),
                                        FillDirection = Enum.FillDirection.Vertical,
                                    }),
                                }),
                            }),
                        },
                        true
                    );

                    if tabItem.Locked then
                        tabItem.UIElements.TabItem.Frame.Title.TextLabel.TextTransparency = 0.9;
                        if tabItem.UIElements.TabIcon then
                            tabItem.UIElements.TabIcon.ImageLabel.ImageTransparency = 0.9;
                        end
                    end

                    if dropdown.Multi then
                        local isSelected = false;
                        local dVal = dropdown.Value;
                        if typeof(dVal) == "table" then
                            for vi = 1, #dVal do
                                local val = dVal[vi];
                                local valTitle = typeof(val) == "table" and val.Title or val;
                                if valTitle == tabItem.Name then
                                    isSelected = true;
                                    break;
                                end
                            end
                        end
                        tabItem.Selected = isSelected;
                    else
                        local valTitle = typeof(dropdown.Value) == "table" and dropdown.Value.Title or dropdown.Value;
                        tabItem.Selected = valTitle == tabItem.Name;
                    end

                    if tabItem.Selected and not tabItem.Locked then
                        tabItem.UIElements.TabItem.ImageTransparency = 0.95;
                        tabItem.UIElements.TabItem.Highlight.ImageTransparency = 0.75;
                        tabItem.UIElements.TabItem.Frame.Title.TextLabel.TextTransparency = 0;
                        if tabItem.UIElements.TabIcon then
                            tabItem.UIElements.TabIcon.ImageLabel.ImageTransparency = 0;
                        end
                    end

                    tinsert(dropdown.Tabs, tabItem);

                    if mode == "Dropdown" then
                        Creator.AddSignal(tabItem.UIElements.TabItem.MouseButton1Click, function()
                            if tabItem.Locked then
                                return;
                            end
                            if dropdown.Multi then
                                if not tabItem.Selected then
                                    tabItem.Selected = true;
                                    applyTabItemVisual(tabItem, 0.95, 0.75, 0, 0);
                                    tinsert(dropdown.Value, tabItem.Original);
                                else
                                    if not dropdown.AllowNone and #dropdown.Value == 1 then
                                        return;
                                    end
                                    tabItem.Selected = false;
                                    applyTabItemVisual(tabItem, 1, 1, 0.4, 0.2);
                                    local dVal = dropdown.Value;
                                    for vIdx = 1, #dVal do
                                        local vVal = dVal[vIdx];
                                        if (typeof(vVal) == "table" and vVal.Title == tabItem.Name) or vVal == tabItem.Name then
                                            table.remove(dVal, vIdx);
                                            break;
                                        end
                                    end
                                end
                            else
                                local tabsList = dropdown.Tabs;
                                for oi = 1, #tabsList do
                                    local otherItem = tabsList[oi];
                                    applyTabItemVisual(otherItem, 1, 1, 0.4, 0.2);
                                    otherItem.Selected = false;
                                end
                                tabItem.Selected = true;
                                applyTabItemVisual(tabItem, 0.95, 0.75, 0, 0);
                                dropdown.Value = tabItem.Original;
                            end
                            invokeCallback();
                        end);
                    elseif mode == "Menu" then
                        if not tabItem.Locked then
                            Creator.AddSignal(tabItem.UIElements.TabItem.MouseEnter, function()
                                playTween(tabItem.UIElements.TabItem, TWEEN_008, { ImageTransparency = 0.95 });
                            end);
                            Creator.AddSignal(tabItem.UIElements.TabItem.InputEnded, function()
                                playTween(tabItem.UIElements.TabItem, TWEEN_008, { ImageTransparency = 1 });
                            end);
                        end
                        Creator.AddSignal(tabItem.UIElements.TabItem.MouseButton1Click, function()
                            if not tabItem.Locked then
                                invokeCallback(isTable and rawItem.Callback or function() end);
                            end
                        end);
                    end
                else
                    DividerElement:New({ Parent = dropdown.UIElements.Menu.Frame.ScrollingFrame });
                end
            end

            menu:Display();
            recalculateCanvasSize();
            recalculateListSize();

            local calculatedWidth = dropdown.MenuWidth or 0;
            if calculatedWidth == 0 then
                local tabsList = dropdown.Tabs;
                for i = 1, #tabsList do
                    local tabItem = tabsList[i];
                    if tabItem.UIElements.TabItem.Frame:FindFirstChild("UIListLayout") then
                        calculatedWidth = mmax(
                            calculatedWidth,
                            tabItem.UIElements.TabItem.Frame.UIListLayout.AbsoluteContentSize.X
                        );
                    end
                end
            end
            dropdown.UIElements.MenuCanvas.Size = udim2(
                0,
                calculatedWidth + 6 + 6 + 5 + 5 + 18 + 6 + 6,
                dropdown.UIElements.MenuCanvas.Size.Y.Scale,
                dropdown.UIElements.MenuCanvas.Size.Y.Offset
            );
            invokeCallback();
            dropdown.Values = values;
        end

        menu:Refresh(dropdown.Values);

        function menu:Select(value)
            if value then
                dropdown.Value = value;
            else
                dropdown.Value = dropdown.Multi and {} or nil;
            end
            menu:Refresh(dropdown.Values);
        end

        recalculateListSize();
        recalculateCanvasSize();

        function menu:Open()
            if unlockedRef.Value then
                dropdown.UIElements.Menu.Visible = true;
                dropdown.UIElements.MenuCanvas.Visible = true;
                dropdown.UIElements.MenuCanvas.Active = true;
                dropdown.UIElements.Menu.Size = udim2(1, 0, 0, 0);
                TweenService:Create(
                    dropdown.UIElements.Menu,
                    tweenNew(0.1, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
                    { Size = UDIM2_FULL, ImageTransparency = 0.05 }
                ):Play();
                tspawn(function()
                    twait(0.1);
                    dropdown.Opened = true;
                end);
                updatePosition();
            end
        end

        function menu:Close()
            dropdown.Opened = false;
            TweenService:Create(
                dropdown.UIElements.Menu,
                tweenNew(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
                { Size = udim2(1, 0, 0, 0), ImageTransparency = 1 }
            ):Play();
            tspawn(function()
                twait(0.1);
                if dropdown.UIElements.Menu then
                    dropdown.UIElements.Menu.Visible = false;
                end
            end);
            tspawn(function()
                twait(0.25);
                if dropdown.UIElements.MenuCanvas then
                    dropdown.UIElements.MenuCanvas.Visible = false;
                    dropdown.UIElements.MenuCanvas.Active = false;
                end
            end);
        end

        local trigger = dropdown.UIElements.Dropdown or dropdown.DropdownFrame.UIElements.Main;
        Creator.AddSignal(trigger.MouseButton1Click, function()
            menu:Open();
        end);

        Creator.AddSignal(UserInputService.InputBegan, function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                if not (config.Window.CanDropdown and dropdown.Opened) then
                    return;
                end
                local canvas = dropdown.UIElements.MenuCanvas;
                local cPos, cSize = canvas.AbsolutePosition, canvas.AbsoluteSize;
                local tPos, tSize = trigger.AbsolutePosition, trigger.AbsoluteSize;
                local mX, mY = Mouse and Mouse.X or input.Position.X, Mouse and Mouse.Y or input.Position.Y;
                local inTrigger = mX >= tPos.X and mX <= tPos.X + tSize.X and mY >= tPos.Y and mY <= tPos.Y + tSize.Y;
                local inCanvas = mX >= cPos.X and mX <= cPos.X + cSize.X and mY >= cPos.Y and mY <= cPos.Y + cSize.Y;
                if not inTrigger and not inCanvas then
                    menu:Close();
                end
            end
        end);

        Creator.AddSignal(trigger:GetPropertyChangedSignal("AbsolutePosition"), updatePosition);
        return menu;
    end

    local DropdownElement = {
        UICorner = 10,
        UIPadding = 12,
        MenuCorner = 15,
        MenuPadding = 5,
        TabPadding = 10,
        SearchBarHeight = 39,
        TabIcon = 18,
    };

    function DropdownElement:New(config)
        local unlockedState = { Value = true };
        local dropdown = {
            __type = "Dropdown",
            Title = config.Title or "Dropdown",
            Desc = config.Desc or nil,
            Locked = config.Locked or false,
            Values = config.Values or {},
            MenuWidth = config.MenuWidth,
            Value = config.Value,
            AllowNone = config.AllowNone,
            SearchBarEnabled = config.SearchBarEnabled or false,
            Multi = config.Multi,
            Callback = config.Callback or nil,
            UIElements = {},
            Opened = false,
            Tabs = {},
            Width = 150,
        };
        if dropdown.Multi and not dropdown.Value then
            dropdown.Value = {};
        end

        dropdown.DropdownFrame = createElementFrame({
            Title = dropdown.Title,
            Desc = dropdown.Desc,
            Parent = config.Parent,
            TextOffset = dropdown.Callback and dropdown.Width or 20,
            Hover = not dropdown.Callback,
            Tab = config.Tab,
            Index = config.Index,
            Window = config.Window,
            ElementTable = dropdown,
            ParentConfig = config,
        });

        if dropdown.Callback then
            local pill = LabelPill.New("", nil, dropdown.DropdownFrame.UIElements.Main, nil, config.Window.NewElements and 12 or 10);
            dropdown.UIElements.Dropdown = pill;
            pill.Frame.Frame.TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
            pill.Frame.Frame.TextLabel.Size = udim2(1, pill.Frame.Frame.TextLabel.Size.X.Offset - 18 - 12 - 12, 1, 0);
            pill.Size = udim2(0, dropdown.Width, 0, 36);
            pill.Position = udim2(1, 0, config.Window.NewElements and 0 or 0.5, 0);
            pill.AnchorPoint = vec2(1, config.Window.NewElements and 0 or 0.5);
        end

        dropdown.DropdownMenu = DropdownMenu.New(config, dropdown, DropdownElement, unlockedState, "Dropdown");
        dropdown.Display = dropdown.DropdownMenu.Display;
        dropdown.Refresh = dropdown.DropdownMenu.Refresh;
        dropdown.Select = dropdown.DropdownMenu.Select;
        dropdown.Open = dropdown.DropdownMenu.Open;
        dropdown.Close = dropdown.DropdownMenu.Close;

        local chevronData = Creator.Icon("chevrons-up-down");
        New("ImageLabel", {
            Image = chevronData[1] or "",
            ImageRectOffset = chevronData[2].ImageRectPosition,
            ImageRectSize = chevronData[2].ImageRectSize,
            Size = udim2(0, 18, 0, 18),
            Position = udim2(1, dropdown.UIElements.Dropdown and -12 or 0, 0.5, 0),
            ThemeTag = { ImageColor3 = "Icon" },
            AnchorPoint = vec2(1, 0.5),
            Parent = dropdown.UIElements.Dropdown and dropdown.UIElements.Dropdown.Frame or dropdown.DropdownFrame.UIElements.Main,
        });

        function dropdown:Lock()
            dropdown.Locked = true;
            unlockedState.Value = false;
            return dropdown.DropdownFrame:Lock();
        end
        function dropdown:Unlock()
            dropdown.Locked = false;
            unlockedState.Value = true;
            return dropdown.DropdownFrame:Unlock();
        end
        if dropdown.Locked then
            dropdown:Lock();
        end

        return dropdown.__type, dropdown;
    end

    local Highlighter = (function()
        local function makeSet(list)
            local set = {};
            for i = 1, #list do
                set[list[i]] = true;
            end
            return set;
        end

        local luaSet = makeSet({
            "and", "break", "or", "else", "elseif", "if", "then", "until", "repeat",
            "while", "do", "for", "in", "end", "local", "return", "function", "export",
        });
        local rbxSet = makeSet({
            "game", "workspace", "script", "math", "string", "table", "task", "wait", "select",
            "next", "Enum", "tick", "assert", "shared", "loadstring", "tonumber", "tostring",
            "type", "typeof", "unpack", "Instance", "CFrame", "Vector3", "Vector2", "Color3",
            "UDim", "UDim2", "Ray", "BrickColor", "OverlapParams", "RaycastParams", "Axes",
            "Random", "Region3", "Rect", "TweenInfo", "collectgarbage", "not", "utf8", "pcall",
            "xpcall", "_G", "setmetatable", "getmetatable", "os", "pairs", "ipairs",
        });
        local opSet = makeSet({ "#", "+", "-", "*", "%", "/", "^", "=", "~", "<", ">" });

        local palette = {
            numbers = fromHex("#FAB387"),
            boolean = fromHex("#FAB387"),
            operator = fromHex("#94E2D5"),
            lua = fromHex("#CBA6F7"),
            rbx = fromHex("#F38BA8"),
            str = fromHex("#A6E3A1"),
            comment = fromHex("#9399B2"),
            null = fromHex("#F38BA8"),
            call = fromHex("#89B4FA"),
            self_call = fromHex("#89B4FA"),
            local_property = fromHex("#CBA6F7"),
        };

        local function getTokenColor(tokens, idx)
            local tok = tokens[idx];
            if tonumber(tok) then
                return palette.numbers;
            elseif tok == "nil" then
                return palette.null;
            elseif tok:sub(1, 2) == "--" then
                return palette.comment;
            elseif opSet[tok] then
                return palette.operator;
            elseif luaSet[tok] then
                return palette.lua;
            elseif rbxSet[tok] then
                return palette.rbx;
            elseif tok:sub(1, 1) == '"' or tok:sub(1, 1) == "'" then
                return palette.str;
            elseif tok == "true" or tok == "false" then
                return palette.boolean;
            end
            if tokens[idx + 1] == "(" then
                if tokens[idx - 1] == ":" then
                    return palette.self_call;
                end
                return palette.call;
            end
            if tokens[idx - 1] == "." then
                if tokens[idx - 2] == "Enum" then
                    return palette.rbx;
                end
                return palette.local_property;
            end
            return nil;
        end

        return {
            run = function(source)
                local tokens, current = {}, "";
                local inString, inComment, isBlockComment = false, false, false;

                for i = 1, #source do
                    local ch = source:sub(i, i);
                    if inComment then
                        if ch == "\n" and not isBlockComment then
                            tinsert(tokens, current);
                            tinsert(tokens, ch);
                            current = "";
                            inComment = false;
                        elseif source:sub(i - 1, i) == "]]" and isBlockComment then
                            current = current .. "]";
                            tinsert(tokens, current);
                            current = "";
                            inComment = false;
                            isBlockComment = false;
                        else
                            current = current .. ch;
                        end
                    elseif inString then
                        if (ch == inString and source:sub(i - 1, i - 1) ~= "\\") or ch == "\n" then
                            current = current .. ch;
                            inString = false;
                        else
                            current = current .. ch;
                        end
                    else
                        if source:sub(i, i + 1) == "--" then
                            tinsert(tokens, current);
                            current = "-";
                            inComment = true;
                            isBlockComment = source:sub(i + 2, i + 3) == "[[";
                        elseif ch == '"' or ch == "'" then
                            tinsert(tokens, current);
                            current = ch;
                            inString = ch;
                        elseif opSet[ch] then
                            tinsert(tokens, current);
                            tinsert(tokens, ch);
                            current = "";
                        elseif ch:match("[%w_]") then
                            current = current .. ch;
                        else
                            tinsert(tokens, current);
                            tinsert(tokens, ch);
                            current = "";
                        end
                    end
                end
                tinsert(tokens, current);

                local out = {};
                local tokCount = #tokens;
                for i = 1, tokCount do
                    local tok = tokens[i];
                    local col = getTokenColor(tokens, i);
                    if col then
                        out[i] = string.format('<font color = "#%s">%s</font>', col:ToHex(), tok:gsub("<", "&lt;"):gsub(">", "&gt;"));
                    else
                        out[i] = tok;
                    end
                end
                return table.concat(out);
            end,
        };
    end)();

    local CodeBlock = {};
    function CodeBlock.New(codeStr, title, parent, onCopy, uiScale)
        local style = { Radius = 12, Padding = 10 };
        local codeLabel = New("TextLabel", {
            Text = "",
            TextColor3 = fromHex("#CDD6F4"),
            TextTransparency = 0,
            TextSize = 14,
            TextWrapped = false,
            LineHeight = 1.15,
            RichText = true,
            TextXAlignment = Enum.TextXAlignment.Left,
            Size = UDIM2_ZERO,
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.XY,
        }, {
            New("UIPadding", {
                PaddingTop = udim(0, style.Padding + 3),
                PaddingLeft = udim(0, style.Padding + 3),
                PaddingRight = udim(0, style.Padding + 3),
                PaddingBottom = udim(0, style.Padding + 3),
            }),
        });
        codeLabel.Font = Enum.Font.Code;

        local scroll = New("ScrollingFrame", {
            Size = udim2(1, 0, 0, 0),
            BackgroundTransparency = 1,
            AutomaticCanvasSize = Enum.AutomaticSize.X,
            ScrollingDirection = Enum.ScrollingDirection.X,
            ElasticBehavior = Enum.ElasticBehavior.Never,
            CanvasSize = UDIM2_ZERO,
            ScrollBarThickness = 0,
        }, { codeLabel });

        local copyIconData = Creator.Icon("copy");
        local copyBtn = New("TextButton", {
            BackgroundTransparency = 1,
            Size = udim2(0, 30, 0, 30),
            Position = udim2(1, -style.Padding / 2, 0, style.Padding / 2),
            AnchorPoint = vec2(1, 0),
            Visible = onCopy ~= nil,
        }, {
            Creator.NewRoundFrame(style.Radius - 4, "Squircle", {
                ImageColor3 = fromHex("#ffffff"),
                ImageTransparency = 1,
                Size = UDIM2_FULL,
                AnchorPoint = VEC2_CENTER,
                Position = UDIM2_CENTER,
                Name = "Button",
            }, {
                New("UIScale", { Scale = 1 }),
                New("ImageLabel", {
                    Image = copyIconData[1] or "",
                    ImageRectSize = copyIconData[2].ImageRectSize,
                    ImageRectOffset = copyIconData[2].ImageRectPosition,
                    BackgroundTransparency = 1,
                    AnchorPoint = VEC2_CENTER,
                    Position = UDIM2_CENTER,
                    Size = udim2(0, 12, 0, 12),
                    ImageColor3 = fromHex("#ffffff"),
                    ImageTransparency = 0.1,
                }),
            }),
        });

        Creator.AddSignal(copyBtn.MouseEnter, function()
            TweenService:Create(copyBtn.Button, TWEEN_005, { ImageTransparency = 0.95 }):Play();
            TweenService:Create(copyBtn.Button.UIScale, TWEEN_005, { Scale = 0.9 }):Play();
        end);
        Creator.AddSignal(copyBtn.InputEnded, function()
            TweenService:Create(copyBtn.Button, TWEEN_008, { ImageTransparency = 1 }):Play();
            TweenService:Create(copyBtn.Button.UIScale, TWEEN_008, { Scale = 1 }):Play();
        end);

        local codeFrame = Creator.NewRoundFrame(style.Radius, "Squircle", {
            ImageColor3 = fromHex("#212121"),
            ImageTransparency = 0.035,
            Size = udim2(1, 0, 0, 20 + (style.Padding * 2)),
            AutomaticSize = Enum.AutomaticSize.Y,
            Parent = parent,
        }, {
            Creator.NewRoundFrame(style.Radius, "SquircleOutline", {
                Size = UDIM2_FULL,
                ImageColor3 = fromHex("#ffffff"),
                ImageTransparency = 0.955,
            }),
            New("Frame", {
                BackgroundTransparency = 1,
                Size = udim2(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
            }, {
                Creator.NewRoundFrame(style.Radius, "Squircle-TL-TR", {
                    ImageColor3 = fromHex("#ffffff"),
                    ImageTransparency = 0.96,
                    Size = udim2(1, 0, 0, 20 + (style.Padding * 2)),
                    Visible = title ~= nil,
                }, {
                    New("ImageLabel", {
                        Size = udim2(0, 18, 0, 18),
                        BackgroundTransparency = 1,
                        Image = (getScaryAC() and "") or "rbxassetid://132464694294269",
                        ImageColor3 = fromHex("#ffffff"),
                        ImageTransparency = 0.2,
                    }),
                    New("TextLabel", {
                        Text = title or "",
                        TextColor3 = fromHex("#ffffff"),
                        TextTransparency = 0.2,
                        TextSize = 16,
                        AutomaticSize = Enum.AutomaticSize.Y,
                        FontFace = getCachedFont(Creator.Font, Enum.FontWeight.Medium),
                        TextXAlignment = Enum.TextXAlignment.Left,
                        BackgroundTransparency = 1,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                        Size = udim2(1, -20 - (style.Padding * 2), 0, 0),
                    }),
                    New("UIPadding", {
                        PaddingLeft = udim(0, style.Padding + 3),
                        PaddingRight = udim(0, style.Padding + 3),
                    }),
                    New("UIListLayout", {
                        Padding = udim(0, style.Padding),
                        FillDirection = Enum.FillDirection.Horizontal,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                    }),
                }),
                scroll,
                New("UIListLayout", {
                    Padding = udim(0, 0),
                    FillDirection = Enum.FillDirection.Vertical,
                }),
            }),
            copyBtn,
        });

        local api = { CodeFrame = codeFrame };
        Creator.AddSignal(codeLabel:GetPropertyChangedSignal("TextBounds"), function()
            scroll.Size = udim2(1, 0, 0, (codeLabel.TextBounds.Y / getLiveUIScale(uiScale)) + ((style.Padding + 3) * 2));
        end);

        function api.Set(newCode)
            codeLabel.Text = Highlighter.run(newCode or "");
        end
        function api.Destroy()
            codeFrame:Destroy();
        end

        api.Set(codeStr);

        Creator.AddSignal(copyBtn.MouseButton1Click, function()
            if onCopy then
                onCopy();
                local checkData = Creator.Icon("check");
                copyBtn.Button.ImageLabel.Image = checkData[1] or "";
                copyBtn.Button.ImageLabel.ImageRectSize = checkData[2].ImageRectSize;
                copyBtn.Button.ImageLabel.ImageRectOffset = checkData[2].ImageRectPosition;
                twait(1);
                if copyBtn and copyBtn.Parent then
                    local copyData = Creator.Icon("copy");
                    copyBtn.Button.ImageLabel.Image = copyData[1] or "";
                    copyBtn.Button.ImageLabel.ImageRectSize = copyData[2].ImageRectSize;
                    copyBtn.Button.ImageLabel.ImageRectOffset = copyData[2].ImageRectPosition;
                end
            end
        end);

        return api;
    end

    local CodeElement = {};
    function CodeElement:New(config)
        local codeObj = {
            __type = "Code",
            Title = config.Title,
            Code = config.Code or "",
            OnCopy = config.OnCopy,
            Locked = config.Locked or false,
        };

        local block = CodeBlock.New(codeObj.Code, codeObj.Title, config.Parent, function()
            if codeObj.Locked then
                return;
            end
            local name = codeObj.Title or "code";
            local ok, err = pcall(function()
                if setclipboard then
                    setclipboard(codeObj.Code);
                else
                    error("setclipboard unavailable");
                end
                if codeObj.OnCopy then
                    codeObj.OnCopy();
                end
            end);
            if not ok then
                config.WindUI:Notify({
                    Title = "Error",
                    Content = "The " .. name .. " is not copied. Error: " .. tostring(err),
                    Icon = "x",
                    Duration = 5,
                });
            end
        end, config.WindUI.UIScale);

        function codeObj:SetCode(newCode)
            block.Set(newCode);
            codeObj.Code = newCode;
        end
        function codeObj:Destroy()
            block.Destroy();
        end

        codeObj.ElementFrame = block.CodeFrame;
        return codeObj.__type, codeObj;
    end

    local ColorpickerElement = { UICorner = 9 };

    function ColorpickerElement:Colorpicker(cpConfig, window, onApply)
        local picker = {
            __type = "Colorpicker",
            Title = cpConfig.Title,
            Desc = cpConfig.Desc,
            Default = cpConfig.Default,
            Callback = cpConfig.Callback,
            Transparency = cpConfig.Transparency,
            UIElements = cpConfig.UIElements,
            TextPadding = 10,
        };

        function picker:SetHSVFromRGB(color)
            local h, s, v = color:ToHSV();
            picker.Hue, picker.Sat, picker.Vib = h, s, v;
        end
        picker:SetHSVFromRGB(picker.Default);

        local dialogFactory = DialogModule.Init(window);
        local dialog = dialogFactory.Create();
        picker.ColorpickerFrame = dialog;
        dialog.UIElements.Main.Size = udim2(1, 0, 0, 0);

        local h, s, v = picker.Hue, picker.Sat, picker.Vib;

        picker.UIElements.Title = New("TextLabel", {
            Text = picker.Title,
            TextSize = 20,
            FontFace = getCachedFont(Creator.Font, Enum.FontWeight.SemiBold),
            TextXAlignment = Enum.TextXAlignment.Left,
            Size = udim2(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            ThemeTag = { TextColor3 = "Text" },
            BackgroundTransparency = 1,
            Parent = dialog.UIElements.Main,
        }, {
            New("UIPadding", {
                PaddingTop = udim(0, picker.TextPadding / 2),
                PaddingLeft = udim(0, picker.TextPadding / 2),
                PaddingRight = udim(0, picker.TextPadding / 2),
                PaddingBottom = udim(0, picker.TextPadding / 2),
            }),
        });

        local satVibCursor = New("Frame", {
            Size = udim2(0, 14, 0, 14),
            AnchorPoint = VEC2_CENTER,
            Position = udim2(0.5, 0, 0, 0),
            BackgroundColor3 = picker.Default,
        }, {
            New("UIStroke", {
                Thickness = 2,
                Transparency = 0.1,
                ThemeTag = { Color = "Text" },
            }),
            New("UICorner", { CornerRadius = udim(1, 0) }),
        });

        picker.UIElements.SatVibMap = New("ImageLabel", {
            Size = UDim2.fromOffset(160, 158),
            Position = UDim2.fromOffset(0, 40 + picker.TextPadding),
            Image = (getScaryAC2() and "") or "rbxassetid://4155801252",
            BackgroundColor3 = Color3.fromHSV(h, 1, 1),
            BackgroundTransparency = 0,
            Parent = dialog.UIElements.Main,
        }, {
            New("UICorner", { CornerRadius = udim(0, 8) }),
            Creator.NewRoundFrame(8, "SquircleOutline", {
                ThemeTag = { ImageColor3 = "Outline" },
                Size = UDIM2_FULL,
                ImageTransparency = 0.85,
                ZIndex = 99999,
            }, {
                New("UIGradient", {
                    Rotation = 45,
                    Color = COLOR_SEQ_WHITE_3,
                    Transparency = TRANS_SEQ_EDGE_01,
                }),
            }),
            satVibCursor,
        });

        picker.UIElements.Inputs = New("Frame", {
            AutomaticSize = Enum.AutomaticSize.XY,
            Size = UDIM2_ZERO,
            Position = UDim2.fromOffset(picker.Transparency and 240 or 210, 40 + picker.TextPadding),
            BackgroundTransparency = 1,
            Parent = dialog.UIElements.Main,
        }, {
            New("UIListLayout", {
                Padding = udim(0, 4),
                FillDirection = Enum.FillDirection.Vertical,
            }),
        });

        local function makeCheckerPreview(xOffset, initialTrans)
            local fill = New("Frame", {
                BackgroundColor3 = picker.Default,
                Size = UDim2.fromScale(1, 1),
                BackgroundTransparency = initialTrans,
                ZIndex = 9,
            }, {
                New("UICorner", { CornerRadius = udim(0, 8) }),
            });
            New("ImageLabel", {
                Image = (getScaryAC() and "") or "http://www.roblox.com/asset/?id=14204231522",
                ImageTransparency = 0.45,
                ScaleType = Enum.ScaleType.Tile,
                TileSize = UDim2.fromOffset(40, 40),
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(xOffset, 208 + picker.TextPadding),
                Size = UDim2.fromOffset(75, 24),
                Parent = dialog.UIElements.Main,
            }, {
                New("UICorner", { CornerRadius = udim(0, 8) }),
                Creator.NewRoundFrame(8, "SquircleOutline", {
                    ThemeTag = { ImageColor3 = "Outline" },
                    Size = UDIM2_FULL,
                    ImageTransparency = 0.85,
                    ZIndex = 99999,
                }, {
                    New("UIGradient", {
                        Rotation = 60,
                        Color = COLOR_SEQ_WHITE_3,
                        Transparency = TRANS_SEQ_EDGE_01,
                    }),
                }),
                fill,
            });
            return fill;
        end

        makeCheckerPreview(85, picker.Transparency or 0);
        local newColorPreview = makeCheckerPreview(0, 0);

        local hueKeypoints = {};
        for step = 0, 1, 0.1 do
            tinsert(hueKeypoints, ColorSequenceKeypoint.new(step, Color3.fromHSV(step, 1, 1)));
        end

        local hueCursor = New("Frame", {
            Size = udim2(0, 14, 0, 14),
            AnchorPoint = VEC2_CENTER,
            Position = udim2(0.5, 0, 0, 0),
            BackgroundColor3 = picker.Default,
        }, {
            New("UIStroke", {
                Thickness = 2,
                Transparency = 0.1,
                ThemeTag = { Color = "Text" },
            }),
            New("UICorner", { CornerRadius = udim(1, 0) }),
        });

        local hueBar = New("Frame", {
            Size = UDim2.fromOffset(6, 192),
            Position = UDim2.fromOffset(180, 40 + picker.TextPadding),
            Parent = dialog.UIElements.Main,
        }, {
            New("UICorner", { CornerRadius = udim(1, 0) }),
            New("UIGradient", { Color = ColorSequence.new(hueKeypoints), Rotation = 90 }),
            New("Frame", {
                Size = UDIM2_FULL,
                Position = UDIM2_ZERO,
                BackgroundTransparency = 1,
            }, { hueCursor }),
        });

        local function createChannelInput(labelName, initialText)
            local inputBox = UIInput.New(labelName, nil, picker.UIElements.Inputs);
            New("TextLabel", {
                BackgroundTransparency = 1,
                TextTransparency = 0.4,
                TextSize = 17,
                FontFace = getCachedFont(Creator.Font, Enum.FontWeight.Regular),
                AutomaticSize = Enum.AutomaticSize.XY,
                ThemeTag = { TextColor3 = "Placeholder" },
                AnchorPoint = vec2(1, 0.5),
                Position = udim2(1, -12, 0.5, 0),
                Parent = inputBox.Frame,
                Text = labelName,
            });
            New("UIScale", { Parent = inputBox, Scale = 0.85 });
            inputBox.Frame.Frame.TextBox.Text = tostring(initialText);
            inputBox.Size = udim2(0, 150, 0, 42);
            return inputBox;
        end

        local function toRGBTable(c)
            return {
                R = mfloor(c.R * 255),
                G = mfloor(c.G * 255),
                B = mfloor(c.B * 255),
            };
        end

        local rgbInit = toRGBTable(picker.Default);
        local hexInput = createChannelInput("Hex", "#" .. picker.Default:ToHex());
        local rInput = createChannelInput("Red", rgbInit.R);
        local gInput = createChannelInput("Green", rgbInit.G);
        local bInput = createChannelInput("Blue", rgbInit.B);
        local alphaInput = picker.Transparency
            and createChannelInput("Alpha", tostring((1 - picker.Transparency) * 100) .. "%")
            or nil;

        local buttonsContainer = New("Frame", {
            Size = udim2(1, 0, 0, 40),
            AutomaticSize = Enum.AutomaticSize.Y,
            Position = udim2(0, 0, 0, 254 + picker.TextPadding),
            BackgroundTransparency = 1,
            Parent = dialog.UIElements.Main,
            LayoutOrder = 4,
        }, {
            New("UIListLayout", {
                Padding = udim(0, 6),
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Right,
            }),
        });

        local function addCpButton(title, icon, variant, cb)
            local btn = UIButton.New(title, icon, cb, variant, buttonsContainer, dialog, false);
            btn.Size = udim2(0.5, -3, 0, 40);
            btn.AutomaticSize = Enum.AutomaticSize.None;
        end
        addCpButton("Cancel", nil, "Secondary", function() end);
        addCpButton("Apply", "chevron-right", "Primary", function()
            onApply(Color3.fromHSV(picker.Hue, picker.Sat, picker.Vib), picker.Transparency);
        end);

        local alphaBar, alphaCursor, alphaGradientFrame;
        if picker.Transparency then
            local alphaHolder = New("Frame", {
                Size = UDIM2_FULL,
                Position = UDim2.fromOffset(0, 0),
                BackgroundTransparency = 1,
            });
            alphaCursor = New("ImageLabel", {
                Size = udim2(0, 14, 0, 14),
                AnchorPoint = VEC2_CENTER,
                Position = udim2(0.5, 0, 0, 0),
                ThemeTag = { BackgroundColor3 = "Text" },
                Parent = alphaHolder,
            }, {
                New("UIStroke", {
                    Thickness = 2,
                    Transparency = 0.1,
                    ThemeTag = { Color = "Text" },
                }),
                New("UICorner", { CornerRadius = udim(1, 0) }),
            });
            alphaGradientFrame = New("Frame", { Size = UDim2.fromScale(1, 1) }, {
                New("UIGradient", {
                    Transparency = TRANS_SEQ_SWITCH,
                    Rotation = 270,
                }),
                New("UICorner", { CornerRadius = udim(0, 6) }),
            });
            alphaBar = New("Frame", {
                Size = UDim2.fromOffset(6, 192),
                Position = UDim2.fromOffset(210, 40 + picker.TextPadding),
                Parent = dialog.UIElements.Main,
                BackgroundTransparency = 1,
            }, {
                New("UICorner", { CornerRadius = udim(1, 0) }),
                New("ImageLabel", {
                    Image = (getScaryAC() and "") or "rbxassetid://14204231522",
                    ImageTransparency = 0.45,
                    ScaleType = Enum.ScaleType.Tile,
                    TileSize = UDim2.fromOffset(40, 40),
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(1, 1),
                }, {
                    New("UICorner", { CornerRadius = udim(1, 0) }),
                }),
                alphaGradientFrame,
                alphaHolder,
            });
        end

        function picker:Round(val, decimals)
            if decimals == 0 then
                return mfloor(val);
            end
            local strVal = tostring(val);
            local dot = strVal:find("%.");
            return dot and tonumber(strVal:sub(1, dot + decimals)) or val;
        end

        function picker:Update(colorOverride, alphaOverride)
            if colorOverride then
                h, s, v = colorOverride:ToHSV();
                picker.Hue, picker.Sat, picker.Vib = h, s, v;
            else
                h, s, v = picker.Hue, picker.Sat, picker.Vib;
            end

            local activeColor = Color3.fromHSV(h, s, v);
            picker.UIElements.SatVibMap.BackgroundColor3 = Color3.fromHSV(h, 1, 1);
            satVibCursor.Position = udim2(s, 0, 1 - v, 0);
            satVibCursor.BackgroundColor3 = activeColor;
            newColorPreview.BackgroundColor3 = activeColor;
            hueCursor.BackgroundColor3 = Color3.fromHSV(h, 1, 1);
            hueCursor.Position = udim2(0.5, 0, h, 0);

            local rgb = toRGBTable(activeColor);
            hexInput.Frame.Frame.TextBox.Text = "#" .. activeColor:ToHex();
            rInput.Frame.Frame.TextBox.Text = tostring(rgb.R);
            gInput.Frame.Frame.TextBox.Text = tostring(rgb.G);
            bInput.Frame.Frame.TextBox.Text = tostring(rgb.B);

            local trans = alphaOverride or picker.Transparency;
            if trans ~= nil and alphaGradientFrame then
                newColorPreview.BackgroundTransparency = trans;
                alphaGradientFrame.BackgroundColor3 = activeColor;
                alphaCursor.BackgroundColor3 = activeColor;
                alphaCursor.BackgroundTransparency = trans;
                alphaCursor.Position = udim2(0.5, 0, 1 - trans, 0);
                alphaInput.Frame.Frame.TextBox.Text = tostring(picker:Round((1 - trans) * 100, 0)) .. "%";
            end
        end

        picker:Update(picker.Default, picker.Transparency);

        Creator.AddSignal(hexInput.Frame.Frame.TextBox.FocusLost, function(enterPressed)
            if enterPressed then
                local cleaned = hexInput.Frame.Frame.TextBox.Text:gsub("#", "");
                local ok, parsedColor = pcall(Color3.fromHex, cleaned);
                if ok and typeof(parsedColor) == "Color3" then
                    picker.Hue, picker.Sat, picker.Vib = parsedColor:ToHSV();
                    picker:Update();
                    picker.Default = parsedColor;
                end
            end
        end);

        local function bindRGBInput(inputBox, channel)
            Creator.AddSignal(inputBox.Frame.Frame.TextBox.FocusLost, function(enterPressed)
                if enterPressed then
                    local tb = inputBox.Frame.Frame.TextBox;
                    local rgb = toRGBTable(Color3.fromHSV(picker.Hue, picker.Sat, picker.Vib));
                    local clamped = mclamp(tonumber(tb.Text) or 0, 0, 255);
                    tb.Text = tostring(clamped);
                    rgb[channel] = clamped;
                    picker.Hue, picker.Sat, picker.Vib = Color3.fromRGB(rgb.R, rgb.G, rgb.B):ToHSV();
                    picker:Update();
                end
            end);
        end

        bindRGBInput(rInput, "R");
        bindRGBInput(gInput, "G");
        bindRGBInput(bInput, "B");

        if picker.Transparency and alphaInput then
            Creator.AddSignal(alphaInput.Frame.Frame.TextBox.FocusLost, function(enterPressed)
                if enterPressed then
                    local tb = alphaInput.Frame.Frame.TextBox;
                    local clamped = mclamp(tonumber(tb.Text:gsub("%%", "")) or 0, 0, 100);
                    tb.Text = tostring(clamped);
                    picker.Transparency = 1 - clamped * 0.01;
                    picker:Update(nil, picker.Transparency);
                end
            end);
        end

        local function getPointerXY(isTouch, touchInput)
            if isTouch then
                return touchInput.Position.X, touchInput.Position.Y;
            end
            if Mouse then
                return Mouse.X, Mouse.Y;
            end
            local loc = UserInputService:GetMouseLocation();
            local inset = GuiService:GetGuiInset();
            return loc.X - inset.X, loc.Y - inset.Y;
        end

        local function bindDragRegion(region, onStep)
            Creator.AddSignal(region.InputBegan, function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    local isTouch = input.UserInputType == Enum.UserInputType.Touch;
                    local dragging = true;
                    onStep(getPointerXY(isTouch, input));
                    local stepConn, endConn;
                    stepConn = RunService.RenderStepped:Connect(function()
                        if not dragging then
                            return;
                        end
                        onStep(getPointerXY(isTouch, input));
                    end);
                    endConn = UserInputService.InputEnded:Connect(function(endInput)
                        if
                            endInput.UserInputType == Enum.UserInputType.MouseButton1
                            or endInput.UserInputType == Enum.UserInputType.Touch
                        then
                            dragging = false;
                            if stepConn then
                                stepConn:Disconnect();
                            end
                            if endConn then
                                endConn:Disconnect();
                            end
                        end
                    end);
                end
            end);
        end

        bindDragRegion(picker.UIElements.SatVibMap, function(mx, my)
            local map = picker.UIElements.SatVibMap;
            local x0, w = map.AbsolutePosition.X, mmax(map.AbsoluteSize.X, 1);
            local y0, hSize = map.AbsolutePosition.Y, mmax(map.AbsoluteSize.Y, 1);
            picker.Sat = mclamp((mx - x0) / w, 0, 1);
            picker.Vib = 1 - mclamp((my - y0) / hSize, 0, 1);
            picker:Update();
        end);

        bindDragRegion(hueBar, function(_, my)
            local y0, hSize = hueBar.AbsolutePosition.Y, mmax(hueBar.AbsoluteSize.Y, 1);
            picker.Hue = mclamp((my - y0) / hSize, 0, 1);
            picker:Update();
        end);

        if picker.Transparency and alphaBar then
            bindDragRegion(alphaBar, function(_, my)
                local y0, hSize = alphaBar.AbsolutePosition.Y, mmax(alphaBar.AbsoluteSize.Y, 1);
                picker.Transparency = 1 - mclamp((my - y0) / hSize, 0, 1);
                picker:Update();
            end);
        end

        return picker;
    end

    function ColorpickerElement:New(config)
        local unlocked = true;
        local cp = {
            __type = "Colorpicker",
            Title = config.Title or "Colorpicker",
            Desc = config.Desc or nil,
            Locked = config.Locked or false,
            Default = config.Default or COLOR_WHITE,
            Callback = config.Callback or function() end,
            UIScale = config.UIScale,
            Transparency = config.Transparency,
            UIElements = {},
        };

        cp.ColorpickerFrame = createElementFrame({
            Title = cp.Title,
            Desc = cp.Desc,
            Parent = config.Parent,
            TextOffset = 40,
            Hover = false,
            Tab = config.Tab,
            Index = config.Index,
            Window = config.Window,
            ElementTable = cp,
            ParentConfig = config,
        });

        cp.UIElements.Colorpicker = Creator.NewRoundFrame(ColorpickerElement.UICorner, "Squircle", {
            ImageTransparency = 0,
            Active = true,
            ImageColor3 = cp.Default,
            Parent = cp.ColorpickerFrame.UIElements.Main,
            Size = udim2(0, 26, 0, 26),
            AnchorPoint = vec2(1, 0),
            Position = udim2(1, 0, 0, 0),
            ZIndex = 2,
        }, nil, true);

        function cp:Lock()
            cp.Locked = true;
            unlocked = false;
            return cp.ColorpickerFrame:Lock();
        end
        function cp:Unlock()
            cp.Locked = false;
            unlocked = true;
            return cp.ColorpickerFrame:Unlock();
        end
        if cp.Locked then
            cp:Lock();
        end

        function cp:Update(color, transparency)
            cp.UIElements.Colorpicker.ImageTransparency = transparency or 0;
            cp.UIElements.Colorpicker.ImageColor3 = color;
            cp.Default = color;
            if transparency ~= nil then
                cp.Transparency = transparency;
            end
        end

        function cp:Set(color, transparency)
            return cp:Update(color, transparency);
        end

        Creator.AddSignal(cp.UIElements.Colorpicker.MouseButton1Click, function()
            if unlocked then
                ColorpickerElement:Colorpicker(cp, config.Window, function(color, transparency)
                    cp:Update(color, transparency);
                    cp.Default = color;
                    cp.Transparency = transparency;
                    Creator.SafeCallback(cp.Callback, color, transparency);
                end).ColorpickerFrame:Open();
            end
        end);

        return cp.__type, cp;
    end

    local SectionElement = {};
    local SpaceElement = {};
    local ImageElement = {};
    local ViewportElement = {};
    local GroupElement = {};
    local ElementsLoader = {};

    function SectionElement:New(config)
        local section = {
            __type = "Section",
            Title = config.Title or "Section",
            Icon = config.Icon,
            TextXAlignment = config.TextXAlignment or "Left",
            TextSize = config.TextSize or 19,
            Box = config.Box or false,
            FontWeight = config.FontWeight or Enum.FontWeight.SemiBold,
            TextTransparency = config.TextTransparency or 0.05,
            Opened = config.Opened or false,
            UIElements = {},
            HeaderSize = 42,
            IconSize = 20,
            Padding = 10,
            Elements = {},
            Expandable = false,
        };

        local iconObj = nil;
        function section:SetIcon(iconName)
            section.Icon = iconName or nil;
            if iconObj then
                iconObj:Destroy();
                iconObj = nil;
            end
            if iconName then
                iconObj = Creator.Image(iconName, iconName .. ":" .. section.Title, 0, config.Window.Folder, section.__type, true);
                iconObj.Size = udim2(0, section.IconSize, 0, section.IconSize);
            end
        end

        local chevronData = Creator.Icon("chevron-down");
        local chevronHolder = New("Frame", {
            Size = udim2(0, section.IconSize, 0, section.IconSize),
            BackgroundTransparency = 1,
            Visible = false,
        }, {
            New("ImageLabel", {
                Size = UDIM2_FULL,
                BackgroundTransparency = 1,
                Image = chevronData[1] or "",
                ImageRectSize = chevronData[2].ImageRectSize,
                ImageRectOffset = chevronData[2].ImageRectPosition,
                ThemeTag = { ImageColor3 = "Icon" },
                ImageTransparency = 0.45,
            }),
        });

        if section.Icon then
            section:SetIcon(section.Icon);
        end

        local titleLabel = New("TextLabel", {
            BackgroundTransparency = 1,
            TextXAlignment = section.TextXAlignment,
            AutomaticSize = Enum.AutomaticSize.Y,
            TextSize = section.TextSize,
            TextTransparency = section.TextTransparency,
            ThemeTag = { TextColor3 = "Text" },
            FontFace = Font.new(Creator.Font, section.FontWeight),
            Text = section.Title,
            Size = udim2(1, 0, 0, 0),
            TextWrapped = true,
        });

        local function updateTitleSize()
            local offset = 0;
            if iconObj then
                offset = offset - (section.IconSize + 8);
            end
            if chevronHolder.Visible then
                offset = offset - (section.IconSize + 8);
            end
            titleLabel.Size = udim2(1, offset, 0, 0);
        end

        local sectionFrame = Creator.NewRoundFrame(config.Window.ElementConfig.UICorner, "Squircle", {
            Size = udim2(1, 0, 0, 0),
            BackgroundTransparency = 1,
            Parent = config.Parent,
            ClipsDescendants = true,
            AutomaticSize = Enum.AutomaticSize.Y,
            ImageTransparency = section.Box and 0.93 or 1,
            ThemeTag = section.Box and {
                ImageTransparency = "GroupBackgroundTransparency",
                ImageColor3 = "GroupBackground",
            } or nil,
        }, {
            New("TextButton", {
                Size = udim2(1, 0, 0, section.HeaderSize),
                BackgroundTransparency = 1,
                AutomaticSize = Enum.AutomaticSize.Y,
                Text = "",
                Name = "Top",
            }, {
                section.Box and New("UIPadding", {
                    PaddingLeft = udim(
                        0,
                        config.Window.ElementConfig.UIPadding + (config.Window.NewElements and 4 or 0)
                    ),
                    PaddingRight = udim(
                        0,
                        config.Window.ElementConfig.UIPadding + (config.Window.NewElements and 4 or 0)
                    ),
                }) or nil,
                iconObj,
                titleLabel,
                New("UIListLayout", {
                    Padding = udim(0, 8),
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                }),
                chevronHolder,
            }),
            New("Frame", {
                BackgroundTransparency = 1,
                Size = udim2(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                Name = "Content",
                Visible = false,
                Position = udim2(0, 0, 0, section.HeaderSize),
            }, {
                section.Box and New("UIPadding", {
                    PaddingLeft = udim(0, config.Window.ElementConfig.UIPadding),
                    PaddingRight = udim(0, config.Window.ElementConfig.UIPadding),
                    PaddingBottom = udim(0, config.Window.ElementConfig.UIPadding),
                }) or nil,
                New("UIListLayout", {
                    FillDirection = Enum.FillDirection.Vertical,
                    Padding = udim(0, config.Tab.Gap),
                    VerticalAlignment = Enum.VerticalAlignment.Top,
                }),
            }),
        });

        section.ElementFrame = sectionFrame;

        local elemModule = config.ElementsModule;
        elemModule.Load(
            section,
            sectionFrame.Content,
            elemModule.Elements,
            config.Window,
            config.WindUI,
            function()
                if not section.Expandable then
                    section.Expandable = true;
                    chevronHolder.Visible = true;
                    updateTitleSize();
                end
            end,
            elemModule,
            config.UIScale,
            config.Tab
        );
        updateTitleSize();

        function section:SetTitle(newTitle)
            titleLabel.Text = newTitle;
        end

        function section:Destroy()
            local secElems = section.Elements;
            for i = #secElems, 1, -1 do
                local elem = secElems[i];
                if elem.Destroy then
                    elem:Destroy();
                end
            end
            sectionFrame:Destroy();
        end

        function section:Open()
            if section.Expandable then
                section.Opened = true;
                sectionFrame.Content.Visible = true;
                local scale = getLiveUIScale(config.UIScale);
                local contentH = (sectionFrame.Content.UIListLayout.AbsoluteContentSize.Y / scale)
                    + (section.Box and config.Window.ElementConfig.UIPadding or 0);
                local targetH = section.HeaderSize + contentH;
                if not isFirstLoad then
                    TweenService:Create(
                        sectionFrame,
                        tweenNew(0.33, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
                        { Size = udim2(sectionFrame.Size.X.Scale, sectionFrame.Size.X.Offset, 0, targetH) }
                    ):Play();
                    TweenService:Create(chevronHolder.ImageLabel, TWEEN_QUINT_01, { Rotation = 180 }):Play();
                else
                    sectionFrame.Size = udim2(sectionFrame.Size.X.Scale, sectionFrame.Size.X.Offset, 0, targetH);
                    chevronHolder.ImageLabel.Rotation = 180;
                end
            end
        end

        function section:Close()
            if section.Expandable then
                section.Opened = false;
                if not isFirstLoad then
                    TweenService:Create(
                        sectionFrame,
                        tweenNew(0.26, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
                        { Size = udim2(sectionFrame.Size.X.Scale, sectionFrame.Size.X.Offset, 0, section.HeaderSize) }
                    ):Play();
                    TweenService:Create(chevronHolder.ImageLabel, TWEEN_QUINT_01, { Rotation = 0 }):Play();
                else
                    sectionFrame.Size = udim2(sectionFrame.Size.X.Scale, sectionFrame.Size.X.Offset, 0, section.HeaderSize);
                    chevronHolder.ImageLabel.Rotation = 0;
                end
                sectionFrame.Content.Visible = false;
            end
        end

        Creator.AddSignal(sectionFrame.Top.MouseButton1Click, function()
            if section.Expandable then
                if section.Opened then
                    section:Close();
                else
                    section:Open();
                end
            end
        end);

        Creator.AddSignal(sectionFrame.Content.UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"), function()
            if section.Opened then
                section:Open();
            end
        end);

        if config.WindUI and config.WindUI.UIScaleObj then
            Creator.AddSignal(config.WindUI.UIScaleObj:GetPropertyChangedSignal("Scale"), function()
                if section.Opened then
                    section:Open();
                end
            end);
        end

        tspawn(function()
            twait(0.02);
            if section.Expandable then
                sectionFrame.Size = udim2(sectionFrame.Size.X.Scale, sectionFrame.Size.X.Offset, 0, section.HeaderSize);
                sectionFrame.AutomaticSize = Enum.AutomaticSize.None;
                sectionFrame.Top.Size = udim2(1, 0, 0, section.HeaderSize);
                sectionFrame.Top.AutomaticSize = Enum.AutomaticSize.None;
                sectionFrame.Content.Visible = false;
            end
            if section.Opened then
                section:Open();
            end
        end);

        return section.__type, section;
    end

    function SpaceElement:New(config)
        local cols = config.Columns or 1;
        local frame = New("Frame", {
            Parent = config.Parent,
            Size = config.ParentType ~= "Group" and udim2(1, -7, 0, 7 * cols) or udim2(0, 7 * cols, 0, 0),
            BackgroundTransparency = 1,
        });
        return "Space", { __type = "Space", ElementFrame = frame };
    end

    local function parseAspectRatio(val)
        if type(val) == "string" then
            local w, h = val:match("(%d+):(%d+)");
            if w and h then
                return tonumber(w) / tonumber(h);
            end
        elseif type(val) == "number" then
            return val;
        end
        return nil;
    end

    function ImageElement:New(config)
        local imgElem = {
            __type = "Image",
            Image = config.Image or "",
            AspectRatio = config.AspectRatio or "16:9",
            Radius = config.Radius or config.Window.ElementConfig.UICorner,
        };

        local imgFrame = Creator.Image(imgElem.Image, imgElem.Image, imgElem.Radius, config.Window.Folder, "Image", false);
        imgFrame.Parent = config.Parent;
        imgFrame.Size = udim2(1, 0, 0, 0);
        imgFrame.BackgroundTransparency = 1;

        local ratio = parseAspectRatio(imgElem.AspectRatio);
        if ratio then
            New("UIAspectRatioConstraint", {
                Parent = imgFrame,
                AspectRatio = ratio,
                AspectType = Enum.AspectType.ScaleWithParentSize,
                DominantAxis = Enum.DominantAxis.Width,
            });
        end

        function imgElem:Destroy()
            imgFrame:Destroy();
        end

        return imgElem.__type, imgElem;
    end

    function ViewportElement:New(config)
        local vp = {
            __type = "Viewport",
            Title = config.Title,
            Desc = config.Desc,
            Height = config.Height or 180,
            AspectRatio = config.AspectRatio,
            Clone = config.Clone ~= false,
            AutoRotate = config.AutoRotate ~= false and config.Rotate ~= false,
            Interactive = config.Interactive ~= false,
            FieldOfView = config.FieldOfView or 50,
            DistanceMultiplier = config.CameraDistance or 1.65,
            Ambient = config.Ambient or Color3.fromRGB(210, 210, 220),
            LightColor = config.LightColor or COLOR_WHITE,
            LightDirection = config.LightDirection or Vector3.new(-1, -1, -1),
            BackgroundColor = config.BackgroundColor,
            ZoomSlider = config.ZoomSlider ~= false,
            MinZoom = config.MinZoom or 0.4,
            MaxZoom = config.MaxZoom or 3.0,
            Zoom = config.Zoom or 1.0,
            Object = config.Object,
            UIElements = {},
        };

        local frame = createElementFrame({
            Title = vp.Title,
            Desc = vp.Desc,
            Hover = false,
            TextOffset = 0,
            Parent = config.Parent,
            Window = config.Window,
            Tab = config.Tab,
            Index = config.Index,
            ElementTable = vp,
            ParentConfig = config,
        });
        vp.ViewportFrame = frame;

        if (not vp.Title or vp.Title == "") and (not vp.Desc or vp.Desc == "") then
            if frame.UIElements.Container:FindFirstChild("TitleFrame") then
                frame.UIElements.Container.TitleFrame.Visible = false;
            end
        end

        local holderProps = {
            Size = udim2(1, 0, 0, vp.AspectRatio and 0 or vp.Height),
            BackgroundColor3 = vp.BackgroundColor or Color3.fromRGB(10, 10, 14),
            BackgroundTransparency = vp.BackgroundColor and 0.1 or 0.25,
            ClipsDescendants = true,
            LayoutOrder = 10,
            Parent = frame.UIElements.Container,
        };
        if not vp.BackgroundColor then
            holderProps.ThemeTag = { BackgroundColor3 = "WindowBackground" };
        end

        local vpHolder = New("Frame", holderProps, {
            New("UICorner", { CornerRadius = udim(0, 10) }),
            New("UIStroke", {
                Thickness = 1,
                Transparency = 0.85,
                ThemeTag = { Color = "Outline" },
            }),
            vp.AspectRatio and New("UIAspectRatioConstraint", {
                AspectRatio = parseAspectRatio(vp.AspectRatio) or (16 / 9),
                AspectType = Enum.AspectType.ScaleWithParentSize,
                DominantAxis = Enum.DominantAxis.Width,
            }) or nil,
        });

        local vpFrame = New("ViewportFrame", {
            Size = UDIM2_FULL,
            BackgroundTransparency = 1,
            Ambient = vp.Ambient,
            LightColor = vp.LightColor,
            LightDirection = vp.LightDirection,
            Active = vp.Interactive,
            Parent = vpHolder,
        }, {
            New("UICorner", { CornerRadius = udim(0, 10) }),
        });

        local worldModel = Instance.new("WorldModel");
        worldModel.Parent = vpFrame;

        local cam = Instance.new("Camera");
        cam.FieldOfView = vp.FieldOfView;
        cam.Parent = vpFrame;
        vpFrame.CurrentCamera = cam;

        vp.UIElements.Holder = vpHolder;
        vp.UIElements.Viewport = vpFrame;
        vp.UIElements.WorldModel = worldModel;
        vp.UIElements.Camera = cam;

        local yaw = math.rad(35);
        local pitch = math.rad(20);
        local baseDistance = 6;
        local zoom = mclamp(vp.Zoom, vp.MinZoom, vp.MaxZoom);
        local distance = baseDistance / zoom;
        local dragging = false;
        local lastPos = nil;
        local activeObj = nil;
        local updateZoomSliderUI = nil;
        local updateAutoRotateUI = nil;

        local function updateCamera()
            distance = baseDistance / mmax(zoom, 0.01);
            local rot = CFrame.Angles(0, yaw, 0) * CFrame.Angles(-pitch, 0, 0);
            local camPos = rot:VectorToWorldSpace(Vector3.new(0, 0, distance));
            cam.CFrame = CFrame.lookAt(camPos, Vector3.zero);
        end

        local function centerInstance(inst)
            local center, size;
            if inst:IsA("BasePart") then
                center, size = inst.Position, inst.Size;
                inst.CFrame = CFrame.new(Vector3.zero) * inst.CFrame.Rotation;
            else
                local descs = inst:GetDescendants();
                if inst:IsA("Model") then
                    local cf, s = inst:GetBoundingBox();
                    center, size = cf.Position, s;
                else
                    local minV = Vector3.new(math.huge, math.huge, math.huge);
                    local maxV = Vector3.new(-math.huge, -math.huge, -math.huge);
                    local found = false;
                    for i = 1, #descs do
                        local desc = descs[i];
                        if desc:IsA("BasePart") then
                            found = true;
                            local p, s = desc.Position, desc.Size * 0.5;
                            minV = Vector3.new(mmin(minV.X, p.X - s.X), mmin(minV.Y, p.Y - s.Y), mmin(minV.Z, p.Z - s.Z));
                            maxV = Vector3.new(mmax(maxV.X, p.X + s.X), mmax(maxV.Y, p.Y + s.Y), mmax(maxV.Z, p.Z + s.Z));
                        end
                    end
                    if found then
                        center, size = (minV + maxV) * 0.5, (maxV - minV);
                    else
                        center, size = Vector3.zero, Vector3.new(4, 4, 4);
                    end
                end
                local offset = -center;
                for i = 1, #descs do
                    local desc = descs[i];
                    if desc:IsA("BasePart") then
                        desc.CFrame = desc.CFrame + offset;
                    end
                end
            end
            local radius = mmax(size.Magnitude * 0.5, 0.5);
            local halfFov = math.rad(mmax(vp.FieldOfView, 10) * 0.5);
            baseDistance = (radius / math.tan(halfFov)) * vp.DistanceMultiplier;
            distance = baseDistance / mmax(zoom, 0.01);
        end

        function vp:SetZoom(newZoom)
            zoom = mclamp(tonumber(newZoom) or 1, vp.MinZoom, vp.MaxZoom);
            vp.Zoom = zoom;
            updateCamera();
            if updateZoomSliderUI then
                updateZoomSliderUI();
            end
        end

        function vp:ResetCamera()
            yaw = math.rad(35);
            pitch = math.rad(20);
            zoom = 1.0;
            vp.Zoom = zoom;
            updateCamera();
            if updateZoomSliderUI then
                updateZoomSliderUI();
            end
        end

        function vp:SetAutoRotate(enabled)
            vp.AutoRotate = enabled == true;
            if updateAutoRotateUI then
                updateAutoRotateUI();
            end
        end

        function vp:SetObject(newObj, shouldClone)
            if activeObj then
                activeObj:Destroy();
                activeObj = nil;
            end
            vp.Object = newObj;
            if not newObj then
                return;
            end
            local useClone = shouldClone ~= nil and shouldClone or vp.Clone;
            local targetObj = useClone and newObj:Clone() or newObj;
            if not targetObj then
                return;
            end
            targetObj.Parent = worldModel;
            activeObj = targetObj;
            centerInstance(targetObj);
            updateCamera();
        end

        if vp.Object then
            vp:SetObject(vp.Object, vp.Clone);
        else
            updateCamera();
        end

        if vp.ZoomSlider then
            local zoomValueLabel = New("TextLabel", {
                Size = udim2(0, 38, 1, 0),
                BackgroundTransparency = 1,
                Text = string.format("%.2gx", zoom),
                TextSize = 12,
                TextTransparency = 0.2,
                ThemeTag = { TextColor3 = "Text" },
                FontFace = getCachedFont(Creator.Font, Enum.FontWeight.SemiBold),
                TextXAlignment = Enum.TextXAlignment.Right,
                LayoutOrder = 3,
            });

            local zoomTitle = New("TextLabel", {
                Size = udim2(0, 34, 1, 0),
                BackgroundTransparency = 1,
                Text = (Creator.Language == "th") and "ซูม" or "Zoom",
                TextSize = 12,
                TextTransparency = 0.35,
                ThemeTag = { TextColor3 = "Text" },
                FontFace = getCachedFont(Creator.Font, Enum.FontWeight.Medium),
                TextXAlignment = Enum.TextXAlignment.Left,
                LayoutOrder = 1,
            });
            Creator.RegisterLangBinding(zoomTitle, function(lang)
                zoomTitle.Text = (lang == "th") and "ซูม" or "Zoom";
            end);

            local initRatio = mclamp((zoom - vp.MinZoom) / mmax(vp.MaxZoom - vp.MinZoom, 0.01), 0, 1);
            local zoomFill = Creator.NewRoundFrame(99, "Squircle", {
                Size = udim2(initRatio, 0, 1, 0),
                ThemeTag = { ImageColor3 = "Slider" },
                ImageTransparency = 0,
            });
            local zoomThumb = Creator.NewRoundFrame(99, "Squircle", {
                Size = udim2(0, 10, 0, 10),
                AnchorPoint = VEC2_CENTER,
                Position = udim2(initRatio, 0, 0.5, 0),
                ThemeTag = { ImageColor3 = "SliderThumb" },
                ImageTransparency = 0,
                ZIndex = 2,
            });

            local zoomTrack = Creator.NewRoundFrame(99, "Squircle", {
                Size = udim2(1, -118, 0, 4),
                ThemeTag = { ImageColor3 = "Text" },
                ImageTransparency = 0.86,
                LayoutOrder = 2,
            }, { zoomFill, zoomThumb });

            local zoomHitArea = New("TextButton", {
                Size = udim2(1, 0, 1, 14),
                Position = UDIM2_CENTER,
                AnchorPoint = VEC2_CENTER,
                BackgroundTransparency = 1,
                Text = "",
                ZIndex = 3,
                Parent = zoomTrack,
            });

            local rotateIconData = Creator.Icon("rotate-cw");
            local rotateIcon = New("ImageLabel", {
                Size = udim2(0, 13, 0, 13),
                AnchorPoint = VEC2_CENTER,
                Position = UDIM2_CENTER,
                BackgroundTransparency = 1,
                Image = rotateIconData[1] or "",
                ImageRectSize = rotateIconData[2].ImageRectSize,
                ImageRectOffset = rotateIconData[2].ImageRectPosition,
                ThemeTag = { ImageColor3 = "Icon" },
                ImageTransparency = vp.AutoRotate and 0.05 or 0.55,
                ZIndex = 2,
            });
            local rotateActiveBg = Creator.NewRoundFrame(6, "Squircle", {
                Size = UDIM2_FULL,
                ThemeTag = { ImageColor3 = "Slider" },
                ImageTransparency = vp.AutoRotate and 0.78 or 1,
            });
            local rotateBtn = Creator.NewRoundFrame(6, "Squircle", {
                Size = udim2(0, 22, 0, 22),
                ThemeTag = { ImageColor3 = "Text" },
                ImageTransparency = 0.92,
                LayoutOrder = 4,
            }, { rotateActiveBg, rotateIcon }, true);

            updateAutoRotateUI = function()
                local active = vp.AutoRotate == true;
                TweenService:Create(rotateActiveBg, TWEEN_012, { ImageTransparency = active and 0.78 or 1 }):Play();
                TweenService:Create(rotateIcon, TWEEN_012, { ImageTransparency = active and 0.05 or 0.55 }):Play();
            end;

            Creator.AddSignal(rotateBtn.MouseButton1Click, function()
                vp:SetAutoRotate(not vp.AutoRotate);
            end);

            New("Frame", {
                Size = udim2(1, 0, 0, 22),
                BackgroundTransparency = 1,
                LayoutOrder = 11,
                Parent = frame.UIElements.Container,
            }, {
                New("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = udim(0, 6),
                }),
                zoomTitle,
                zoomTrack,
                zoomValueLabel,
                rotateBtn,
            });

            updateZoomSliderUI = function()
                local r = mclamp((zoom - vp.MinZoom) / mmax(vp.MaxZoom - vp.MinZoom, 0.01), 0, 1);
                zoomFill.Size = udim2(r, 0, 1, 0);
                zoomThumb.Position = udim2(r, 0, 0.5, 0);
                zoomValueLabel.Text = string.format("%.2gx", zoom);
            end;

            Creator.AddSignal(zoomHitArea.InputBegan, function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    local isTouch = input.UserInputType == Enum.UserInputType.Touch;
                    local sliding = true;
                    local stepConn, endConn;

                    local function applyFromX(px)
                        local x0 = zoomTrack.AbsolutePosition.X;
                        local w = mmax(zoomTrack.AbsoluteSize.X, 1);
                        local ratio = mclamp((px - x0) / w, 0, 1);
                        vp:SetZoom(vp.MinZoom + ratio * (vp.MaxZoom - vp.MinZoom));
                    end

                    applyFromX(isTouch and input.Position.X or UserInputService:GetMouseLocation().X);
                    stepConn = RunService.RenderStepped:Connect(function()
                        if not sliding then
                            return;
                        end
                        applyFromX(isTouch and input.Position.X or UserInputService:GetMouseLocation().X);
                    end);
                    endConn = UserInputService.InputEnded:Connect(function(endInput)
                        if endInput.UserInputType == Enum.UserInputType.MouseButton1 or endInput.UserInputType == Enum.UserInputType.Touch then
                            sliding = false;
                            if stepConn then stepConn:Disconnect(); end
                            if endConn then endConn:Disconnect(); end
                        end
                    end);
                end
            end);
        end

        if vp.Interactive then
            Creator.AddSignal(vpFrame.InputBegan, function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    dragging = true;
                    lastPos = input.Position;
                end
            end);

            Creator.AddSignal(UserInputService.InputChanged, function(input)
                if not dragging or not lastPos then
                    return;
                end
                if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
                    local delta = input.Position - lastPos;
                    lastPos = input.Position;
                    yaw = yaw - delta.X * 0.012;
                    pitch = mclamp(pitch + delta.Y * 0.012, math.rad(-80), math.rad(80));
                    updateCamera();
                end
            end);

            Creator.AddSignal(UserInputService.InputEnded, function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    dragging = false;
                    lastPos = nil;
                end
            end);
        end

        local renderConn = RunService.RenderStepped:Connect(function(dt)
            if not vpFrame or not vpFrame.Parent then
                return;
            end
            if vp.AutoRotate and not dragging and vpFrame.AbsoluteSize.X > 0 and vpFrame.Visible then
                yaw = yaw + dt * 0.75;
                updateCamera();
            end
        end);

        Creator.AddSignal(vpFrame.Destroying, function()
            if renderConn then
                renderConn:Disconnect();
                renderConn = nil;
            end
        end);

        function vp:Destroy()
            if renderConn then
                renderConn:Disconnect();
                renderConn = nil;
            end
            frame:Destroy();
        end

        return vp.__type, vp;
    end

    function GroupElement:New(config)
        local group = {
            __type = "Group",
            Elements = {},
        };
        local gap = config.Tab and config.Tab.Gap or (config.Window.NewElements and 1 or 6);
        local container = New("Frame", {
            Size = udim2(1, 0, 0, 0),
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.Y,
            Parent = config.Parent,
        }, {
            New("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = udim(0, gap),
            }),
        });

        local elemModule = config.ElementsModule;
        elemModule.Load(
            group,
            container,
            elemModule.Elements,
            config.Window,
            config.WindUI,
            function(createdElem, allElems)
                local g = config.Tab and config.Tab.Gap or (config.Window.NewElements and 1 or 6);
                local items, dividers = {}, {};
                local fixedOffset = 0;
                for i = 1, #allElems do
                    local elem = allElems[i];
                    if elem.__type == "Space" then
                        fixedOffset = fixedOffset + (elem.ElementFrame.Size.X.Offset or 6);
                    elseif elem.__type == "Divider" then
                        fixedOffset = fixedOffset + (elem.ElementFrame.Size.X.Offset or 7);
                        tinsert(dividers, elem);
                    else
                        tinsert(items, elem);
                    end
                end

                local count = #items;
                if count > 0 then
                    local scalePerItem = 1 / count;
                    local totalOffset = -((g * mmax(#allElems - 1, 0)) + fixedOffset);
                    local baseOffset = mfloor(totalOffset / count);
                    local remainder = totalOffset - (baseOffset * count);

                    for idx = 1, count do
                        local elem = items[idx];
                        local offset = baseOffset;
                        if idx <= math.abs(remainder) then
                            offset = offset - 1;
                        end
                        if elem.ElementFrame then
                            if elem.__type == "Section" then
                                elem.ElementFrame.Size = udim2(scalePerItem, offset, elem.ElementFrame.Size.Y.Scale, elem.ElementFrame.Size.Y.Offset);
                            else
                                elem.ElementFrame.Size = udim2(scalePerItem, offset, 0, 0);
                            end
                        end
                    end
                end

                local function syncDividers()
                    if #dividers == 0 or #items == 0 then
                        return;
                    end
                    local scale = getLiveUIScale(config.UIScale);
                    local maxH = 0;
                    for i = 1, #items do
                        local elem = items[i];
                        if elem.ElementFrame and elem.ElementFrame.Parent then
                            maxH = mmax(maxH, elem.ElementFrame.AbsoluteSize.Y / scale);
                        end
                    end
                    if maxH > 0 then
                        local targetH = mmax(maxH - 7, 16);
                        for i = 1, #dividers do
                            local div = dividers[i];
                            if div.ElementFrame and div.ElementFrame.Parent then
                                div.ElementFrame.Size = udim2(0, div.ElementFrame.Size.X.Offset, 0, targetH);
                            end
                        end
                    end
                end

                if createdElem and createdElem.ElementFrame and createdElem.__type ~= "Space" and createdElem.__type ~= "Divider" then
                    Creator.AddSignal(createdElem.ElementFrame:GetPropertyChangedSignal("AbsoluteSize"), syncDividers);
                end
                tdefer(syncDividers);
            end,
            elemModule,
            config.UIScale,
            config.Tab
        );

        return group.__type, group;
    end

    ElementsLoader = {
        Elements = {
            Paragraph = ParagraphElement,
            Button = ButtonElement,
            Toggle = ToggleElement,
            Slider = SliderElement,
            Keybind = KeybindElement,
            Input = InputElement,
            Dropdown = DropdownElement,
            Code = CodeElement,
            Colorpicker = ColorpickerElement,
            Section = SectionElement,
            Divider = DividerElement,
            Space = SpaceElement,
            Image = ImageElement,
            Viewport = ViewportElement,
            Group = GroupElement,
        },
    };

    function ElementsLoader.Load(target, container, elementDefs, window, windUI, onAdd, selfModule, uiScale, tabRef)
        for methodName, moduleDef in pairs(elementDefs) do
            target[methodName] = function(_, elemConfig)
                elemConfig = elemConfig or {};
                elemConfig.Tab = tabRef or target;
                elemConfig.ParentType = target.__type;
                elemConfig.ParentTable = target;
                elemConfig.Index = #target.Elements + 1;
                elemConfig.GlobalIndex = #window.AllElements + 1;
                elemConfig.Parent = container;
                elemConfig.Window = window;
                elemConfig.WindUI = windUI;
                elemConfig.UIScale = uiScale;
                elemConfig.ElementsModule = selfModule;

                local attachPath = elemConfig.AttachC or elemConfig.AttachConfig;
                if type(attachPath) == "string" and attachPath ~= "" and not NoConfigComponent[methodName] then
                    attachPath = attachPath:gsub("^/+", ""):gsub("/+$", "");
                    local rootTbl = getAttachRoot(window, windUI);
                    local _, lastKey, resolvedVal, parts, len = resolveAttachParts(attachPath, rootTbl, false);
                    local cachedVal = (resolvedVal ~= nil) and resolvedVal or AttachedConfig[attachPath];
                    if cachedVal ~= nil then
                        AttachedConfig[attachPath] = cachedVal;
                    end

                    if methodName == "Toggle" then
                        if elemConfig.Value == nil then
                            elemConfig.Value = (cachedVal == true);
                        end
                        if elemConfig.Bindable ~= nil then
                            elemConfig.PathName = elemConfig.PathName or attachPath;
                            if BindConfig[elemConfig.PathName] ~= nil then
                                elemConfig.Bindable = BindConfig[elemConfig.PathName];
                            end
                        end
                    elseif methodName == "Slider" then
                        if type(elemConfig.Value) == "table" and elemConfig.Value.Default == nil then
                            elemConfig.Value.Default = (type(cachedVal) == "number" and cachedVal) or elemConfig.Value.Min or 1;
                        end
                    elseif methodName == "Colorpicker" then
                        if elemConfig.Default == nil and cachedVal ~= nil then
                            elemConfig.Default = cachedVal;
                        end
                    elseif elemConfig.Value == nil and cachedVal ~= nil then
                        elemConfig.Value = cachedVal;
                    end

                    local userCallback = elemConfig.Callback;
                    elemConfig.Callback = function(state, ...)
                        AttachedConfig[attachPath] = state;
                        local targetRoot = getAttachRoot(window, windUI);
                        if targetRoot and len > 0 then
                            local cur = targetRoot;
                            for i = 1, len - 1 do
                                local key = parts[i];
                                local nxt = cur[key];
                                if type(nxt) ~= "table" then
                                    nxt = {};
                                    cur[key] = nxt;
                                end
                                cur = nxt;
                            end
                            cur[lastKey] = state;
                        end
                        if userCallback then
                            return userCallback(state, ...);
                        end
                    end;
                end

                local localizedBinder = Creator.PrepareLocalizedConfig(elemConfig);
                local _, created = moduleDef:New(elemConfig);
                if type(elemConfig.Global) == "string" and elemConfig.Global ~= "" then
                    ScriptCache[elemConfig.Global] = created;
                end

                local flagName = elemConfig.Flag;
                if flagName == nil and elemConfig.NoFlag ~= true then
                    local attachPath = elemConfig.AttachC or elemConfig.AttachConfig;
                    if type(attachPath) == "string" and attachPath ~= "" then
                        flagName = attachPath;
                    end;
                end;
                if flagName ~= nil and typeof(flagName) == "string" and flagName ~= "" then
                    created.Flag = flagName;
                    window.RegisteredFlags = window.RegisteredFlags or {};
                    local existingElem = window.RegisteredFlags[flagName];
                    if existingElem and existingElem ~= created then
                        local isThai = (Creator.Language == "th");
                        local dupMsg = isThai
                            and ("พบชื่อ Flag ซ้ำ: '" .. flagName .. "' กรุณาตั้งชื่อ Flag ไม่ให้ซ้ำกัน")
                            or ("Duplicate Flag '" .. flagName .. "' detected. Please use a unique Flag name.");
                        warn("[ WindUI ] " .. dupMsg);
                        if windUI and windUI.Notify then
                            tdefer(function()
                                windUI:Notify({
                                    Title = isThai and "พบ Flag ซ้ำ" or "Duplicate Flag",
                                    Content = dupMsg,
                                    Icon = "triangle-alert",
                                    Duration = 5,
                                });
                            end);
                        end
                    else
                        window.RegisteredFlags[flagName] = created;
                    end

                    if window.CurrentConfig then
                        window.CurrentConfig:Register(flagName, created);
                        if window.PendingConfigData and window.PendingConfigData[flagName] then
                            local pending = window.PendingConfigData[flagName];
                            local parser = window.ConfigManager and window.ConfigManager.Parser[pending.__type];
                            if parser then
                                tdefer(function()
                                    local ok, err = pcall(function()
                                        parser.Load(created, pending);
                                    end);
                                    if ok then
                                        window.PendingConfigData[flagName] = nil;
                                    else
                                        warn("[ WindUI ] Failed to apply pending config for '" .. flagName .. "': " .. tostring(err));
                                    end
                                end);
                            end
                        end
                    else
                        window.PendingFlags = window.PendingFlags or {};
                        window.PendingFlags[flagName] = created;
                    end
                else
                    created.Flag = nil;
                end

                local frameWrapper = nil;
                for key, val in pairs(created) do
                    if typeof(val) == "table" and key ~= "ElementFrame" and key:match("Frame$") then
                        frameWrapper = val;
                        break;
                    end
                end

                if frameWrapper then
                    created.__frameWrapper = frameWrapper;
                    created.ElementFrame = frameWrapper.UIElements.Main;
                    function created:SetTitle(newTitle)
                        frameWrapper:SetTitle(newTitle);
                    end
                    function created:SetDesc(newDesc)
                        frameWrapper:SetDesc(newDesc);
                    end
                    function created:Highlight()
                        frameWrapper:Highlight();
                    end
                    function created:Destroy()
                        if created.Flag then
                            if window.RegisteredFlags and window.RegisteredFlags[created.Flag] == created then
                                window.RegisteredFlags[created.Flag] = nil;
                            end
                            if window.PendingFlags and window.PendingFlags[created.Flag] == created then
                                window.PendingFlags[created.Flag] = nil;
                            end
                            if window.CurrentConfig and window.CurrentConfig.Elements and window.CurrentConfig.Elements[created.Flag] == created then
                                window.CurrentConfig.Elements[created.Flag] = nil;
                            end
                        end
                        frameWrapper:Destroy();
                        local gIdx = table.find(window.AllElements, created);
                        if gIdx then
                            table.remove(window.AllElements, gIdx);
                        end
                        local lIdx = table.find(target.Elements, created);
                        if lIdx then
                            table.remove(target.Elements, lIdx);
                        end
                        target:UpdateAllElementShapes(target);
                    end
                end

                if localizedBinder then
                    localizedBinder(created, created.ElementFrame);
                end

                window.AllElements[elemConfig.GlobalIndex] = created;
                target.Elements[elemConfig.Index] = created;

                if window.NewElements then
                    target:UpdateAllElementShapes(target);
                end
                if onAdd then
                    onAdd(created, target.Elements);
                end

                return created;
            end;
        end

        function target:UpdateAllElementShapes(containerTable)
            local elems = containerTable.Elements;
            for idx = 1, #elems do
                local elem = elems[idx];
                local frameWrapper = elem.__frameWrapper;
                if not frameWrapper then
                    for key, val in pairs(elem) do
                        if typeof(val) == "table" and key ~= "ElementFrame" and key:match("Frame$") then
                            frameWrapper = val;
                            break;
                        end
                    end
                end
                if frameWrapper then
                    frameWrapper.Index = idx;
                    if frameWrapper.UpdateShape then
                        frameWrapper.UpdateShape(containerTable);
                    end
                end
            end
        end
    end

    local function processWindowElements(win, tabIndex, actionOrLockState)
        local allElems = win.AllElements;
        local collect = type(actionOrLockState) == "boolean";
        local res = collect and {} or nil;
        for i = 1, #allElems do
            local elem = allElems[i];
            if not tabIndex or (elem.Tab and elem.Tab.Index == tabIndex) then
                if collect then
                    if elem.Locked == actionOrLockState then
                        tinsert(res, elem);
                    end
                elseif elem[actionOrLockState] then
                    elem[actionOrLockState](elem);
                end
            end
        end
        return res;
    end

    local function createTabModule()
        local TabModule = {
            Tabs = {},
            Containers = {},
            SelectedTab = nil,
            TabCount = 0,
            ToolTipParent = nil,
            TabHighlight = nil,
            Window = nil,
            WindUI = nil,
            OnChangeFunc = function() end,
        };

        function TabModule.Init(window, windUI, tooltipParent, tabHighlight)
            TabModule.Window = window;
            TabModule.WindUI = windUI;
            TabModule.ToolTipParent = tooltipParent;
            TabModule.TabHighlight = tabHighlight;
            return TabModule;
        end

        function TabModule.New(config, uiScale)
            config = config or {};
            local localizedBinder = Creator.PrepareLocalizedConfig(config);
            local win = TabModule.Window;
            local tab = {
                __type = "Tab",
                Title = config.Title or "Tab",
                Desc = config.Desc,
                Icon = config.Icon,
                IconColor = config.IconColor,
                IconShape = config.IconShape,
                IconThemed = config.IconThemed,
                Locked = config.Locked,
                ShowTabTitle = config.ShowTabTitle,
                Selected = false,
                Index = nil,
                Parent = config.Parent,
                UIElements = {},
                Elements = {},
                ContainerFrame = nil,
                UICorner = win.UICorner - (win.UIPadding / 2),
                Gap = win.NewElements and 1 or 6,
                TabPaddingX = 4 + (win.UIPadding / 2),
                TabPaddingY = 3 + (win.UIPadding / 2),
                TitlePaddingY = 0,
            };

            if tab.IconShape then
                tab.TabPaddingX = 2 + (win.UIPadding / 4);
                tab.TabPaddingY = 2 + (win.UIPadding / 4);
                tab.TitlePaddingY = 2 + (win.UIPadding / 4);
            end

            TabModule.TabCount = TabModule.TabCount + 1;
            local tabIndex = TabModule.TabCount;
            tab.Index = tabIndex;

            tab.UIElements.Main = Creator.NewRoundFrame(tab.UICorner, "Squircle", {
                BackgroundTransparency = 1,
                Size = udim2(1, -7, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                Parent = config.Parent,
                ThemeTag = { ImageColor3 = "TabBackground" },
                ImageTransparency = 1,
            }, {
                Creator.NewRoundFrame(tab.UICorner, "SquircleOutline", {
                    Size = UDIM2_FULL,
                    ThemeTag = { ImageColor3 = "Text" },
                    ImageTransparency = 1,
                    Name = "Outline",
                }, {
                    New("UIGradient", {
                        Rotation = 80,
                        Color = COLOR_SEQ_WHITE_3,
                        Transparency = TRANS_SEQ_EDGE_01,
                    }),
                }),
                Creator.NewRoundFrame(tab.UICorner, "Squircle", {
                    Size = udim2(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    ThemeTag = { ImageColor3 = "Text" },
                    ImageTransparency = 1,
                    Name = "Frame",
                }, {
                    New("UIListLayout", {
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = udim(0, 2 + (win.UIPadding / 2)),
                        FillDirection = Enum.FillDirection.Horizontal,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                    }),
                    New("TextLabel", {
                        Text = tab.Title,
                        ThemeTag = { TextColor3 = "TabTitle" },
                        TextTransparency = not tab.Locked and 0.4 or 0.7,
                        TextSize = 15,
                        Size = udim2(1, 0, 0, 0),
                        FontFace = getCachedFont(Creator.Font, Enum.FontWeight.Medium),
                        TextWrapped = true,
                        RichText = true,
                        AutomaticSize = Enum.AutomaticSize.Y,
                        LayoutOrder = 2,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        BackgroundTransparency = 1,
                    }, {
                        New("UIPadding", {
                            PaddingTop = udim(0, tab.TitlePaddingY),
                            PaddingBottom = udim(0, tab.TitlePaddingY),
                        }),
                    }),
                    New("UIPadding", {
                        PaddingTop = udim(0, tab.TabPaddingY),
                        PaddingLeft = udim(0, tab.TabPaddingX),
                        PaddingRight = udim(0, tab.TabPaddingX),
                        PaddingBottom = udim(0, tab.TabPaddingY),
                    }),
                }),
            }, true);

            local titleOffset = 0;
            local headerIcon = nil;
            if tab.Icon then
                local sideIcon = Creator.Image(
                    tab.Icon,
                    tab.Icon .. ":" .. tab.Title,
                    0,
                    win.Folder,
                    tab.__type,
                    not tab.IconColor,
                    tab.IconThemed,
                    "TabIcon"
                );
                sideIcon.Size = udim2(0, 16, 0, 16);
                if tab.IconColor then
                    sideIcon.ImageLabel.ImageColor3 = tab.IconColor;
                end
                if not tab.IconShape then
                    sideIcon.Parent = tab.UIElements.Main.Frame;
                    tab.UIElements.Icon = sideIcon;
                    sideIcon.ImageLabel.ImageTransparency = not tab.Locked and 0 or 0.7;
                    titleOffset = -18 - (win.UIPadding / 2);
                    tab.UIElements.Main.Frame.TextLabel.Size = udim2(1, titleOffset, 0, 0);
                elseif tab.IconColor then
                    local shapeRadius = tab.IconShape ~= "Circle" and (tab.UICorner + 5 - (2 + (win.UIPadding / 4))) or 9999;
                    Creator.NewRoundFrame(shapeRadius, "Squircle", {
                        Size = udim2(0, 26, 0, 26),
                        ImageColor3 = tab.IconColor,
                        Parent = tab.UIElements.Main.Frame,
                    }, {
                        sideIcon,
                        Creator.NewRoundFrame(shapeRadius, "SquircleOutline", {
                            Size = UDIM2_FULL,
                            ThemeTag = { ImageColor3 = "White" },
                            ImageTransparency = 0.35,
                            Name = "Outline",
                        }, {
                            New("UIGradient", {
                                Rotation = 45,
                                Color = COLOR_SEQ_WHITE_3,
                                Transparency = TRANS_SEQ_EDGE_01,
                            }),
                        }),
                    });
                    sideIcon.AnchorPoint = VEC2_CENTER;
                    sideIcon.Position = UDIM2_CENTER;
                    sideIcon.ImageLabel.ImageTransparency = 0;
                    sideIcon.ImageLabel.ImageColor3 = Creator.GetTextColorForHSB(tab.IconColor);
                    titleOffset = -28 - (win.UIPadding / 2);
                    tab.UIElements.Main.Frame.TextLabel.Size = udim2(1, titleOffset, 0, 0);
                end

                headerIcon = Creator.Image(tab.Icon, tab.Icon .. ":" .. tab.Title, 0, win.Folder, tab.__type, true, tab.IconThemed);
                headerIcon.Size = udim2(0, 16, 0, 16);
                headerIcon.ImageLabel.ImageTransparency = not tab.Locked and 0 or 0.7;
                titleOffset = 30;
            end

            tab.UIElements.ContainerFrame = New("ScrollingFrame", {
                Size = udim2(1, 0, 1, tab.ShowTabTitle and -((win.UIPadding * 2.4) + 12) or 0),
                BackgroundTransparency = 1,
                ScrollBarThickness = 0,
                ElasticBehavior = Enum.ElasticBehavior.Never,
                CanvasSize = UDIM2_ZERO,
                AnchorPoint = vec2(0, 1),
                Position = UDIM2_BOTTOM_FULL_H,
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                ScrollingDirection = Enum.ScrollingDirection.Y,
            }, {
                New("UIPadding", {
                    PaddingTop = udim(0, not win.HidePanelBackground and 20 or 10),
                    PaddingLeft = udim(0, not win.HidePanelBackground and 20 or 10),
                    PaddingRight = udim(0, not win.HidePanelBackground and 20 or 10),
                    PaddingBottom = udim(0, not win.HidePanelBackground and 20 or 10),
                }),
                New("UIListLayout", {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = udim(0, tab.Gap),
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                }),
            });

            tab.UIElements.ContainerFrameCanvas = New("Frame", {
                Size = UDIM2_FULL,
                BackgroundTransparency = 1,
                Visible = false,
                Parent = win.UIElements.MainBar,
                ZIndex = 5,
            }, {
                tab.UIElements.ContainerFrame,
                New("Frame", {
                    Size = udim2(1, 0, 0, (win.UIPadding * 2.4) + 12),
                    BackgroundTransparency = 1,
                    Visible = tab.ShowTabTitle or false,
                    Name = "TabTitle",
                }, {
                    headerIcon,
                    New("TextLabel", {
                        Text = tab.Title,
                        ThemeTag = { TextColor3 = "Text" },
                        TextSize = 20,
                        TextTransparency = 0.1,
                        Size = udim2(1, -titleOffset, 1, 0),
                        FontFace = getCachedFont(Creator.Font, Enum.FontWeight.SemiBold),
                        TextTruncate = Enum.TextTruncate.AtEnd,
                        RichText = true,
                        LayoutOrder = 2,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        BackgroundTransparency = 1,
                    }),
                    New("UIPadding", {
                        PaddingTop = udim(0, 20),
                        PaddingLeft = udim(0, 20),
                        PaddingRight = udim(0, 20),
                        PaddingBottom = udim(0, 20),
                    }),
                    New("UIListLayout", {
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = udim(0, 10),
                        FillDirection = Enum.FillDirection.Horizontal,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                    }),
                }),
                New("Frame", {
                    Size = udim2(1, 0, 0, 1),
                    BackgroundTransparency = 0.9,
                    ThemeTag = { BackgroundColor3 = "Text" },
                    Position = udim2(0, 0, 0, (win.UIPadding * 2.4) + 12),
                    Visible = tab.ShowTabTitle or false,
                }),
            });

            TabModule.Containers[tabIndex] = tab.UIElements.ContainerFrameCanvas;
            TabModule.Tabs[tabIndex] = tab;
            tab.ContainerFrame = tab.UIElements.ContainerFrameCanvas;

            local sideTitleLabel = tab.UIElements.Main.Frame:FindFirstChild("TextLabel");
            local headerTitleFrame = tab.UIElements.ContainerFrameCanvas:FindFirstChild("TabTitle");
            local headerTitleLabel = headerTitleFrame and headerTitleFrame:FindFirstChild("TextLabel");

            if sideTitleLabel then
                Creator.AddSignal(sideTitleLabel:GetPropertyChangedSignal("Text"), function()
                    if sideTitleLabel.Text ~= "" and tab.Title ~= sideTitleLabel.Text then
                        tab.Title = sideTitleLabel.Text;
                    end
                end);
            end

            function tab:SetTitle(newTitle)
                tab.Title = newTitle or "";
                if sideTitleLabel then
                    sideTitleLabel.Text = tab.Title;
                end
                if headerTitleLabel then
                    headerTitleLabel.Text = tab.Title;
                end
            end

            function tab:SetDesc(newDesc)
                tab.Desc = newDesc;
            end

            if localizedBinder then
                localizedBinder(tab, tab.UIElements.Main);
            end

            Creator.AddSignal(tab.UIElements.Main.MouseButton1Click, function()
                if not tab.Locked then
                    TabModule:SelectTab(tabIndex);
                end
            end);

            if win.ScrollBarEnabled then
                ScrollbarModule.New(tab.UIElements.ContainerFrame, tab.UIElements.ContainerFrameCanvas, win, 3);
            end

            local activeTooltip, hoverTask, mouseMoveConn = nil, nil, nil;
            local hovering = false;

            if tab.Desc then
                Creator.AddSignal(tab.UIElements.Main.InputBegan, function()
                    hovering = true;
                    hoverTask = tspawn(function()
                        twait(0.35);
                        if hovering and not activeTooltip then
                            activeTooltip = TooltipModule.New(tab.Desc, TabModule.ToolTipParent, true);
                            activeTooltip.Container.AnchorPoint = VEC2_CENTER;
                            local function updateTooltipPos()
                                if activeTooltip and Mouse then
                                    activeTooltip.Container.Position = udim2(0, Mouse.X, 0, Mouse.Y - 4);
                                end
                            end
                            updateTooltipPos();
                            if Mouse then
                                mouseMoveConn = Mouse.Move:Connect(updateTooltipPos);
                            end
                            activeTooltip:Open();
                        end
                    end);
                end);
            end

            Creator.AddSignal(tab.UIElements.Main.MouseEnter, function()
                if not tab.Locked then
                    TweenService:Create(tab.UIElements.Main.Frame, TWEEN_008, { ImageTransparency = 0.97 }):Play();
                end
            end);

            Creator.AddSignal(tab.UIElements.Main.InputEnded, function()
                if tab.Desc then
                    hovering = false;
                    if hoverTask then
                        task.cancel(hoverTask);
                        hoverTask = nil;
                    end
                    if mouseMoveConn then
                        mouseMoveConn:Disconnect();
                        mouseMoveConn = nil;
                    end
                    if activeTooltip then
                        activeTooltip:Close();
                        activeTooltip = nil;
                    end
                end
                if not tab.Locked then
                    TweenService:Create(tab.UIElements.Main.Frame, TWEEN_008, { ImageTransparency = 1 }):Play();
                end
            end);

            function tab:ScrollToTheElement(elemIndex)
                local targetElem = tab.Elements[elemIndex];
                if not targetElem or not targetElem.ElementFrame then
                    return tab;
                end
                tab.UIElements.ContainerFrame.ScrollingEnabled = false;
                local targetY = targetElem.ElementFrame.AbsolutePosition.Y
                    - tab.UIElements.ContainerFrame.AbsolutePosition.Y
                    - tab.UIElements.ContainerFrame.UIPadding.PaddingTop.Offset;
                TweenService:Create(
                    tab.UIElements.ContainerFrame,
                    TWEEN_QUINT_045,
                    { CanvasPosition = vec2(0, targetY) }
                ):Play();
                tspawn(function()
                    twait(0.48);
                    if targetElem.Highlight then
                        targetElem:Highlight();
                    end
                    tab.UIElements.ContainerFrame.ScrollingEnabled = true;
                end);
                return tab;
            end

            ElementsLoader.Load(tab, tab.UIElements.ContainerFrame, ElementsLoader.Elements, win, TabModule.WindUI, nil, ElementsLoader, uiScale);

            function tab:LockAll()
                processWindowElements(win, tab.Index, "Lock");
            end
            function tab:UnlockAll()
                processWindowElements(win, tab.Index, "Unlock");
            end
            function tab:GetLocked()
                return processWindowElements(win, tab.Index, true);
            end
            function tab:GetUnlocked()
                return processWindowElements(win, tab.Index, false);
            end
            function tab:Select()
                return TabModule:SelectTab(tab.Index);
            end

            tspawn(function()
                local frownData = Creator.Icon("frown");
                local emptyHolder = New("Frame", {
                    BackgroundTransparency = 1,
                    Size = udim2(1, 0, 1, -win.UIElements.Main.Main.Topbar.AbsoluteSize.Y),
                    Parent = tab.UIElements.ContainerFrame,
                }, {
                    New("UIListLayout", {
                        Padding = udim(0, 8),
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        FillDirection = Enum.FillDirection.Vertical,
                    }),
                    New("ImageLabel", {
                        Size = udim2(0, 48, 0, 48),
                        Image = frownData[1] or "",
                        ImageRectOffset = frownData[2].ImageRectPosition,
                        ImageRectSize = frownData[2].ImageRectSize,
                        ThemeTag = { ImageColor3 = "Icon" },
                        BackgroundTransparency = 1,
                        ImageTransparency = 0.6,
                    }),
                    New("TextLabel", {
                        AutomaticSize = Enum.AutomaticSize.XY,
                        Text = "This tab is empty",
                        ThemeTag = { TextColor3 = "Text" },
                        TextSize = 18,
                        TextTransparency = 0.5,
                        BackgroundTransparency = 1,
                        FontFace = getCachedFont(Creator.Font, Enum.FontWeight.Medium),
                    }),
                });
                local childConn;
                childConn = Creator.AddSignal(tab.UIElements.ContainerFrame.ChildAdded, function()
                    emptyHolder.Visible = false;
                    if childConn then
                        childConn:Disconnect();
                    end
                end);
            end);

            return tab;
        end

        function TabModule:OnChange(callback)
            TabModule.OnChangeFunc = callback;
        end

        function TabModule:SelectTab(tabIndex)
            local targetTab = TabModule.Tabs[tabIndex];
            if not targetTab or targetTab.Locked then
                return;
            end
            TabModule.SelectedTab = tabIndex;

            local tabsList = TabModule.Tabs;
            for i = 1, #tabsList do
                local tab = tabsList[i];
                if not tab.Locked then
                    playTween(tab.UIElements.Main, TWEEN_015, { ImageTransparency = 1 });
                    playTween(tab.UIElements.Main.Frame.TextLabel, TWEEN_015, { TextTransparency = 0.3 });
                    if tab.UIElements.Icon and not tab.IconColor then
                        playTween(tab.UIElements.Icon.ImageLabel, TWEEN_015, { ImageTransparency = 0.4 });
                    end
                    tab.Selected = false;
                end
            end

            if not isFirstLoad then
                TweenService:Create(targetTab.UIElements.Main, TWEEN_015, { ImageTransparency = 0.93 }):Play();
                TweenService:Create(targetTab.UIElements.Main.Frame.TextLabel, TWEEN_015, { TextTransparency = 0 }):Play();
            else
                targetTab.UIElements.Main.ImageTransparency = 0.93;
                targetTab.UIElements.Main.Frame.TextLabel.TextTransparency = 0;
            end

            if targetTab.UIElements.Icon and not targetTab.IconColor then
                if not isFirstLoad then
                    TweenService:Create(targetTab.UIElements.Icon.ImageLabel, TWEEN_015, { ImageTransparency = 0.1 }):Play();
                else
                    targetTab.UIElements.Icon.ImageLabel.ImageTransparency = 0.1;
                end
            end

            targetTab.Selected = true;
            tspawn(function()
                local containers = TabModule.Containers;
                for i = 1, #containers do
                    local container = containers[i];
                    container.AnchorPoint = vec2(0, 0.05);
                    container.Visible = false;
                end
                TabModule.Containers[tabIndex].Visible = true;
                if not isFirstLoad then
                    TweenService:Create(
                        TabModule.Containers[tabIndex],
                        tweenNew(0.15, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
                        { AnchorPoint = VEC2_ZERO }
                    ):Play();
                else
                    TabModule.Containers[tabIndex].AnchorPoint = VEC2_ZERO;
                end
            end);

            TabModule.OnChangeFunc(tabIndex);
        end

        return TabModule;
    end

    local SidebarSection = {};
    function SidebarSection.New(config, parent, folder, uiScale, window, tabModule)
        config = config or {};
        local localizedBinder = Creator.PrepareLocalizedConfig(config);
        local section = {
            Title = config.Title or "Section",
            Icon = config.Icon,
            IconThemed = config.IconThemed,
            Opened = config.Opened or false,
            HeaderSize = 42,
            IconSize = 18,
            Expandable = false,
        };

        local iconObj = nil;
        if section.Icon then
            iconObj = Creator.Image(section.Icon, section.Icon, 0, folder, "Section", true, section.IconThemed);
            iconObj.Size = udim2(0, section.IconSize, 0, section.IconSize);
            iconObj.ImageLabel.ImageTransparency = 0.25;
        end

        local chevronData = Creator.Icon("chevron-down");
        local chevronHolder = New("Frame", {
            Size = udim2(0, section.IconSize, 0, section.IconSize),
            BackgroundTransparency = 1,
            Visible = false,
        }, {
            New("ImageLabel", {
                Size = UDIM2_FULL,
                BackgroundTransparency = 1,
                Image = chevronData[1] or "",
                ImageRectSize = chevronData[2].ImageRectSize,
                ImageRectOffset = chevronData[2].ImageRectPosition,
                ThemeTag = { ImageColor3 = "Icon" },
                ImageTransparency = 0.45,
            }),
        });

        local titleLabel = New("TextLabel", {
            Text = section.Title,
            TextXAlignment = Enum.TextXAlignment.Left,
            Size = udim2(1, iconObj and (-section.IconSize - 10) * 2 or (-section.IconSize - 10), 1, 0),
            ThemeTag = { TextColor3 = "Text" },
            FontFace = getCachedFont(Creator.Font, Enum.FontWeight.SemiBold),
            TextSize = 14,
            BackgroundTransparency = 1,
            TextTransparency = 0.7,
            TextWrapped = true,
        });

        local frame = New("Frame", {
            Size = udim2(1, 0, 0, section.HeaderSize),
            BackgroundTransparency = 1,
            Parent = parent,
            ClipsDescendants = true,
        }, {
            New("TextButton", {
                Size = udim2(1, 0, 0, section.HeaderSize),
                BackgroundTransparency = 1,
                Text = "",
            }, {
                iconObj,
                titleLabel,
                New("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = udim(0, 10),
                }),
                chevronHolder,
                New("UIPadding", {
                    PaddingLeft = udim(0, 11),
                    PaddingRight = udim(0, 11),
                }),
            }),
            New("Frame", {
                Size = udim2(0, 1, 1, -(section.HeaderSize + 8)),
                Position = udim2(0, 19, 0, section.HeaderSize + 2),
                ThemeTag = { BackgroundColor3 = "Text" },
                BackgroundTransparency = 0.88,
                Name = "GuideLine",
            }),
            New("Frame", {
                BackgroundTransparency = 1,
                Size = udim2(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                Name = "Content",
                Visible = true,
                Position = udim2(0, 0, 0, section.HeaderSize),
            }, {
                New("UIPadding", {
                    PaddingLeft = udim(0, 14),
                }),
                New("UIListLayout", {
                    FillDirection = Enum.FillDirection.Vertical,
                    Padding = udim(0, window.Gap),
                    VerticalAlignment = Enum.VerticalAlignment.Bottom,
                }),
            }),
        });

        function section:Tab(tabConfig)
            if not section.Expandable then
                section.Expandable = true;
                chevronHolder.Visible = true;
            end
            tabConfig.Parent = frame.Content;
            return tabModule.New(tabConfig, uiScale);
        end

        function section:Open()
            if section.Expandable then
                section.Opened = true;
                TweenService:Create(
                    frame,
                    tweenNew(0.33, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
                    { Size = udim2(1, 0, 0, section.HeaderSize + (frame.Content.AbsoluteSize.Y / getLiveUIScale(uiScale))) }
                ):Play();
                TweenService:Create(chevronHolder.ImageLabel, TWEEN_QUINT_01, { Rotation = 180 }):Play();
            end
        end

        function section:Close()
            if section.Expandable then
                section.Opened = false;
                TweenService:Create(
                    frame,
                    tweenNew(0.26, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
                    { Size = udim2(1, 0, 0, section.HeaderSize) }
                ):Play();
                TweenService:Create(chevronHolder.ImageLabel, TWEEN_QUINT_01, { Rotation = 0 }):Play();
            end
        end

        Creator.AddSignal(frame.TextButton.MouseButton1Click, function()
            if section.Expandable then
                if section.Opened then
                    section:Close();
                else
                    section:Open();
                end
            end
        end);

        Creator.AddSignal(frame.Content.UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"), function()
            if section.Opened then
                section:Open();
            end
        end);

        if section.Opened then
            tspawn(function()
                twait();
                section:Open();
            end);
        end

        function section:SetTitle(newTitle)
            section.Title = newTitle or "";
            titleLabel.Text = section.Title;
        end

        if localizedBinder then
            localizedBinder(section, frame);
        end

        return section;
    end

    local SearchBarIcons = {
        Tab = "table-of-contents",
        Paragraph = "type",
        Button = "square-mouse-pointer",
        Toggle = "toggle-right",
        Slider = "sliders-horizontal",
        Keybind = "command",
        Input = "text-cursor-input",
        Dropdown = "chevrons-up-down",
        Code = "terminal",
        Colorpicker = "palette",
    };

    local SearchBarModule = {};
    function SearchBarModule.new(tabModule, parent, onClose)
        local search = {
            IconSize = 18,
            Padding = 14,
            Radius = 22,
            Width = 400,
            MaxHeight = 380,
            Icons = SearchBarIcons,
        };

        local searchBox = New("TextBox", {
            Text = "",
            PlaceholderText = (Creator.Language == "th") and "ค้นหา..." or "Search...",
            ThemeTag = { PlaceholderColor3 = "Placeholder", TextColor3 = "Text" },
            Size = udim2(1, -((search.IconSize * 2) + (search.Padding * 2)), 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            ClipsDescendants = true,
            ClearTextOnFocus = false,
            BackgroundTransparency = 1,
            TextXAlignment = Enum.TextXAlignment.Left,
            FontFace = getCachedFont(Creator.Font, Enum.FontWeight.Regular),
            TextSize = 18,
        });

        local xIcon = Creator.Icon("x");
        local closeIcon = New("ImageLabel", {
            Image = xIcon[1] or "",
            ImageRectSize = xIcon[2].ImageRectSize,
            ImageRectOffset = xIcon[2].ImageRectPosition,
            BackgroundTransparency = 1,
            ThemeTag = { ImageColor3 = "Icon" },
            ImageTransparency = 0.1,
            Size = udim2(0, search.IconSize, 0, search.IconSize),
        }, {
            New("TextButton", {
                Size = udim2(1, 8, 1, 8),
                BackgroundTransparency = 1,
                Active = true,
                ZIndex = 999999999,
                AnchorPoint = VEC2_CENTER,
                Position = UDIM2_CENTER,
                Text = "",
            }),
        });

        local resultsScroll = New("ScrollingFrame", {
            Size = udim2(1, 0, 0, 0),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollingDirection = Enum.ScrollingDirection.Y,
            ElasticBehavior = Enum.ElasticBehavior.Never,
            ScrollBarThickness = 0,
            CanvasSize = UDIM2_ZERO,
            BackgroundTransparency = 1,
            Visible = false,
        }, {
            New("UIListLayout", {
                Padding = udim(0, 0),
                FillDirection = Enum.FillDirection.Vertical,
            }),
            New("UIPadding", {
                PaddingTop = udim(0, search.Padding),
                PaddingLeft = udim(0, search.Padding),
                PaddingRight = udim(0, search.Padding),
                PaddingBottom = udim(0, search.Padding),
            }),
        });

        local searchIconData = Creator.Icon("search");
        local card = Creator.NewRoundFrame(search.Radius, "Squircle", {
            Size = UDIM2_FULL,
            ThemeTag = { ImageColor3 = "Background" },
            ImageTransparency = 0,
        }, {
            Creator.NewRoundFrame(search.Radius, "Squircle", {
                Size = UDIM2_FULL,
                BackgroundTransparency = 1,
                Visible = false,
                ImageColor3 = COLOR_WHITE,
                ImageTransparency = 0.98,
                Name = "Frame",
            }, {
                New("Frame", {
                    Size = udim2(1, 0, 0, 46),
                    BackgroundTransparency = 1,
                }, {
                    New("Frame", {
                        Size = UDIM2_FULL,
                        BackgroundTransparency = 1,
                    }, {
                        New("ImageLabel", {
                            Image = searchIconData[1] or "",
                            ImageRectSize = searchIconData[2].ImageRectSize,
                            ImageRectOffset = searchIconData[2].ImageRectPosition,
                            BackgroundTransparency = 1,
                            ThemeTag = { ImageColor3 = "Icon" },
                            ImageTransparency = 0.1,
                            Size = udim2(0, search.IconSize, 0, search.IconSize),
                        }),
                        searchBox,
                        closeIcon,
                        New("UIListLayout", {
                            Padding = udim(0, search.Padding),
                            FillDirection = Enum.FillDirection.Horizontal,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                        }),
                        New("UIPadding", {
                            PaddingLeft = udim(0, search.Padding),
                            PaddingRight = udim(0, search.Padding),
                        }),
                    }),
                }),
                New("Frame", {
                    BackgroundTransparency = 1,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Size = udim2(1, 0, 0, 0),
                    Name = "Results",
                }, {
                    New("Frame", {
                        Size = udim2(1, 0, 0, 1),
                        ThemeTag = { BackgroundColor3 = "Outline" },
                        BackgroundTransparency = 0.9,
                        Visible = false,
                    }),
                    resultsScroll,
                    New("UISizeConstraint", { MaxSize = vec2(search.Width, search.MaxHeight) }),
                }),
                New("UIListLayout", {
                    Padding = udim(0, 0),
                    FillDirection = Enum.FillDirection.Vertical,
                }),
            }),
        });

        local overlay = New("Frame", {
            Size = udim2(0, search.Width, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Parent = parent,
            BackgroundTransparency = 1,
            Position = UDIM2_CENTER,
            AnchorPoint = VEC2_CENTER,
            Visible = false,
            ZIndex = 99999999,
        }, {
            New("UIScale", { Scale = 0.9 }),
            card,
            Creator.NewRoundFrame(search.Radius, "SquircleOutline2", {
                Size = UDIM2_FULL,
                ThemeTag = { ImageColor3 = "Outline" },
                ImageTransparency = 1,
            }, {
                New("UIGradient", {
                    Rotation = 45,
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0.55),
                        NumberSequenceKeypoint.new(0.5, 0.8),
                        NumberSequenceKeypoint.new(1, 0.6),
                    }),
                }),
            }),
        });

        local function createSearchRow(title, desc, iconName, rowParent, hasChildren, onClick)
            local iconData = Creator.Icon(iconName);
            local row = New("TextButton", {
                Size = udim2(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                Parent = rowParent,
            }, {
                Creator.NewRoundFrame(search.Radius - 11, "Squircle", {
                    Size = udim2(1, 0, 0, 0),
                    Position = UDIM2_CENTER,
                    AnchorPoint = VEC2_CENTER,
                    ThemeTag = { ImageColor3 = "Text" },
                    ImageTransparency = 1,
                    Name = "Main",
                }, {
                    Creator.NewRoundFrame(search.Radius - 11, "SquircleOutline2", {
                        Size = UDIM2_FULL,
                        Position = UDIM2_CENTER,
                        AnchorPoint = VEC2_CENTER,
                        ThemeTag = { ImageColor3 = "Outline" },
                        ImageTransparency = 1,
                        Name = "Outline",
                    }, {
                        New("UIGradient", {
                            Rotation = 65,
                            Transparency = NumberSequence.new({
                                NumberSequenceKeypoint.new(0, 0.55),
                                NumberSequenceKeypoint.new(0.5, 0.8),
                                NumberSequenceKeypoint.new(1, 0.6),
                            }),
                        }),
                        New("UIPadding", {
                            PaddingTop = udim(0, search.Padding - 2),
                            PaddingLeft = udim(0, search.Padding),
                            PaddingRight = udim(0, search.Padding),
                            PaddingBottom = udim(0, search.Padding - 2),
                        }),
                        New("ImageLabel", {
                            Image = iconData[1] or "",
                            ImageRectSize = iconData[2].ImageRectSize,
                            ImageRectOffset = iconData[2].ImageRectPosition,
                            BackgroundTransparency = 1,
                            ThemeTag = { ImageColor3 = "Icon" },
                            ImageTransparency = 0.1,
                            Size = udim2(0, search.IconSize, 0, search.IconSize),
                        }),
                        New("Frame", {
                            Size = udim2(1, -search.IconSize - search.Padding, 0, 0),
                            BackgroundTransparency = 1,
                        }, {
                            New("TextLabel", {
                                Text = title,
                                ThemeTag = { TextColor3 = "Text" },
                                TextSize = 17,
                                BackgroundTransparency = 1,
                                TextXAlignment = Enum.TextXAlignment.Left,
                                FontFace = getCachedFont(Creator.Font, Enum.FontWeight.Medium),
                                Size = udim2(1, 0, 0, 0),
                                TextTruncate = Enum.TextTruncate.AtEnd,
                                AutomaticSize = Enum.AutomaticSize.Y,
                                Name = "Title",
                            }),
                            New("TextLabel", {
                                Text = desc or "",
                                Visible = desc ~= nil,
                                ThemeTag = { TextColor3 = "Text" },
                                TextSize = 15,
                                TextTransparency = 0.3,
                                BackgroundTransparency = 1,
                                TextXAlignment = Enum.TextXAlignment.Left,
                                FontFace = getCachedFont(Creator.Font, Enum.FontWeight.Medium),
                                Size = udim2(1, 0, 0, 0),
                                TextTruncate = Enum.TextTruncate.AtEnd,
                                AutomaticSize = Enum.AutomaticSize.Y,
                                Name = "Desc",
                            }),
                            New("UIListLayout", {
                                Padding = udim(0, 6),
                                FillDirection = Enum.FillDirection.Vertical,
                            }),
                        }),
                        New("UIListLayout", {
                            Padding = udim(0, search.Padding),
                            FillDirection = Enum.FillDirection.Horizontal,
                        }),
                    }),
                }, true),
                New("Frame", {
                    Name = "ParentContainer",
                    Size = udim2(1, -search.Padding, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundTransparency = 1,
                    Visible = hasChildren,
                }, {
                    Creator.NewRoundFrame(99, "Squircle", {
                        Size = udim2(0, 2, 1, 0),
                        BackgroundTransparency = 1,
                        ThemeTag = { ImageColor3 = "Text" },
                        ImageTransparency = 0.9,
                    }),
                    New("Frame", {
                        Size = udim2(1, -search.Padding - 2, 0, 0),
                        Position = udim2(0, search.Padding + 2, 0, 0),
                        BackgroundTransparency = 1,
                    }, {
                        New("UIListLayout", {
                            Padding = udim(0, 0),
                            FillDirection = Enum.FillDirection.Vertical,
                        }),
                    }),
                }),
                New("UIListLayout", {
                    Padding = udim(0, 0),
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Right,
                }),
            });

            local textGroup = row.Main.Outline.Frame;
            local rowHeight = textGroup.Desc.Visible
                and (((search.Padding - 2) * 2) + textGroup.Title.TextBounds.Y + 6 + textGroup.Desc.TextBounds.Y)
                or (((search.Padding - 2) * 2) + textGroup.Title.TextBounds.Y);
            row.Main.Size = udim2(1, 0, 0, rowHeight);

            Creator.AddSignal(row.Main.MouseEnter, function()
                TweenService:Create(row.Main, tweenNew(0.04), { ImageTransparency = 0.95 }):Play();
                TweenService:Create(row.Main.Outline, tweenNew(0.04), { ImageTransparency = 0.7 }):Play();
            end);
            Creator.AddSignal(row.Main.InputEnded, function()
                TweenService:Create(row.Main, tweenNew(0.08), { ImageTransparency = 1 }):Play();
                TweenService:Create(row.Main.Outline, tweenNew(0.08), { ImageTransparency = 1 }):Play();
            end);
            Creator.AddSignal(row.Main.MouseButton1Click, function()
                if onClick then
                    onClick();
                end
            end);

            return row;
        end

        local function containsText(haystack, needle)
            if not needle or needle == "" or not haystack or haystack == "" then
                return false;
            end
            return string.find(string.lower(haystack), string.lower(needle), 1, true) ~= nil;
        end

        local function queryResults(query)
            if not query or query == "" then
                return {};
            end
            local matches = {};
            local tabsList = tabModule.Tabs;
            for tabIdx = 1, #tabsList do
                local tab = tabsList[tabIdx];
                local tabMatched = containsText(tab.Title or "", query);
                local elemMatches = {};
                local function collectMatches(elements, topIdx)
                    for elemIdx = 1, #elements do
                        local elem = elements[elemIdx];
                        local scrollIdx = topIdx or elemIdx;
                        if elem.__type == "Section" or elem.__type == "Group" then
                            if elem.Elements then
                                collectMatches(elem.Elements, scrollIdx);
                            end
                        elseif containsText(elem.Title or "", query) or containsText(elem.Desc or "", query) then
                            tinsert(elemMatches, {
                                Title = elem.Title,
                                Desc = elem.Desc,
                                Original = elem,
                                __type = elem.__type,
                                Index = scrollIdx,
                            });
                        end
                    end
                end
                collectMatches(tab.Elements);
                if tabMatched or #elemMatches > 0 then
                    matches[tabIdx] = {
                        Tab = tab,
                        Title = tab.Title,
                        Icon = tab.Icon,
                        Elements = elemMatches,
                    };
                end
            end
            return matches;
        end

        function search:Search(query)
            query = query or "";
            local matches = queryResults(query);
            resultsScroll.Visible = true;
            card.Frame.Results.Frame.Visible = true;

            local resultChildren = resultsScroll:GetChildren();
            for i = 1, #resultChildren do
                local child = resultChildren[i];
                if child.ClassName ~= "UIListLayout" and child.ClassName ~= "UIPadding" then
                    child:Destroy();
                end
            end

            if next(matches) ~= nil then
                for tabIdx, tabMatch in pairs(matches) do
                    local tabRow = createSearchRow(tabMatch.Title, nil, search.Icons.Tab, resultsScroll, true, function()
                        search:Close();
                        tabModule:SelectTab(tabIdx);
                    end);
                    local matchedElems = tabMatch.Elements;
                    for i = 1, #matchedElems do
                        local elemMatch = matchedElems[i];
                        local elemParent = tabRow:FindFirstChild("ParentContainer") and tabRow.ParentContainer.Frame or nil;
                        createSearchRow(
                            elemMatch.Title,
                            elemMatch.Desc,
                            search.Icons[elemMatch.__type] or "circle",
                            elemParent,
                            false,
                            function()
                                search:Close();
                                tabModule:SelectTab(tabIdx);
                                if tabMatch.Tab.ScrollToTheElement then
                                    tabMatch.Tab:ScrollToTheElement(elemMatch.Index);
                                end
                            end
                        );
                    end
                end
            elseif query ~= "" then
                New("TextLabel", {
                    Size = udim2(1, 0, 0, 70),
                    BackgroundTransparency = 1,
                    Text = "No results found",
                    TextSize = 16,
                    ThemeTag = { TextColor3 = "Text" },
                    TextTransparency = 0.2,
                    FontFace = getCachedFont(Creator.Font, Enum.FontWeight.Medium),
                    Parent = resultsScroll,
                    Name = "NotFound",
                });
            else
                resultsScroll.Visible = false;
                card.Frame.Results.Frame.Visible = false;
            end
        end

        Creator.AddSignal(searchBox:GetPropertyChangedSignal("Text"), function()
            search:Search(searchBox.Text);
        end);
        Creator.AddSignal(resultsScroll.UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"), function()
            TweenService:Create(
                resultsScroll,
                tweenNew(0.06, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                {
                    Size = udim2(
                        1,
                        0,
                        0,
                        mclamp(resultsScroll.UIListLayout.AbsoluteContentSize.Y + (search.Padding * 2), 0, search.MaxHeight)
                    ),
                }
            ):Play();
        end);

        function search:Open()
            tspawn(function()
                card.Frame.Visible = true;
                overlay.Visible = true;
                TweenService:Create(
                    overlay.UIScale,
                    tweenNew(0.12, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
                    { Scale = 1 }
                ):Play();
            end);
        end

        function search:Close()
            tspawn(function()
                if onClose then
                    onClose();
                end
                card.Frame.Visible = false;
                TweenService:Create(
                    overlay.UIScale,
                    tweenNew(0.12, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
                    { Scale = 0.9 }
                ):Play();
                twait(0.12);
                overlay.Visible = false;
                overlay:Destroy();
            end);
        end

        Creator.AddSignal(closeIcon.TextButton.MouseButton1Click, function()
            search:Close();
        end);

        search:Open();
        return search;
    end

    local function createWindow(config)
        local window = {
            Title = config.Title or "TTJY Hub",
            Author = config.Author,
            Icon = config.Icon,
            IconSize = config.IconSize or 22,
            IconThemed = config.IconThemed,
            Folder = config.Folder,
            Resizable = config.Resizable ~= false,
            Background = config.Background,
            BackgroundImageTransparency = config.BackgroundImageTransparency or 0,
            ShadowTransparency = config.ShadowTransparency or 0.7,
            User = config.User or {},
            Footer = config.Footer or {},
            Topbar = config.Topbar or { Height = 52, ButtonsType = "Default" },
            Size = config.Size,
            MinSize = config.MinSize or vec2(560, 350),
            MaxSize = config.MaxSize or vec2(850, 560),
            TopBarButtonIconSize = config.TopBarButtonIconSize or 16,
            ToggleKey = config.ToggleKey,
            ElementsRadius = config.ElementsRadius,
            Radius = config.Radius or 16,
            Transparent = config.Transparent or false,
            HideSearchBar = config.HideSearchBar ~= false,
            ScrollBarEnabled = config.ScrollBarEnabled or false,
            SideBarWidth = config.SideBarWidth or 200,
            Acrylic = config.Acrylic or false,
            NewElements = config.NewElements or false,
            IgnoreAlerts = config.IgnoreAlerts or false,
            HidePanelBackground = config.HidePanelBackground or false,
            AutoScale = config.AutoScale ~= false,
            OpenButton = config.OpenButton,
            Position = UDIM2_CENTER,
            UICorner = nil,
            UIPadding = 14,
            UIElements = {},
            CanDropdown = true,
            Closed = false,
            Parent = config.Parent,
            Destroyed = false,
            IsFullscreen = false,
            CanResize = config.Resizable ~= false,
            IsOpenButtonEnabled = true,
            CurrentConfig = nil,
            ConfigManager = nil,
            AcrylicPaint = nil,
            CurrentTab = nil,
            TabModule = nil,
            OnOpenCallback = nil,
            OnCloseCallback = nil,
            OnDestroyCallback = nil,
            IsPC = false,
            Gap = 5,
            TopBarButtons = {},
            AllElements = {},
            ElementConfig = {},
            PendingFlags = {},
            RegisteredFlags = {},
            ConfigFileName = config.ConfigName or config.ConfigPath or "default",
            SaveBindableKeys = (config.SaveBindableKeys ~= false),
            IsToggleDragging = false,
        };

        window.UICorner = window.Radius;
        window.ElementConfig = {
            UIPadding = window.NewElements and 10 or 13,
            UICorner = window.ElementsRadius or (window.NewElements and 23 or 12),
        };

        local rawSize = window.Size or udim2(0, 580, 0, 460);
        window.Size = udim2(
            rawSize.X.Scale,
            mclamp(rawSize.X.Offset, window.MinSize.X, window.MaxSize.X),
            rawSize.Y.Scale,
            mclamp(rawSize.Y.Offset, window.MinSize.Y, window.MaxSize.Y)
        );

        if type(window.Topbar) ~= "table" or next(window.Topbar) == nil then
            window.Topbar = { Height = 52, ButtonsType = "Default" };
        end

        if window.Folder and isfolder and makefolder then
            local dirs = {
                "WindUI/" .. window.Folder,
                "WindUI/" .. window.Folder .. "/assets",
                window.Folder,
                window.Folder .. "/assets",
            };
            for i = 1, #dirs do
                local dir = dirs[i];
                if not isfolder(dir) then
                    makefolder(dir);
                end
            end
        end
        window.ConfigManager = ConfigManager:Init(window);

        if window.Acrylic then
            local paint = AcrylicModule.AcrylicPaint({ UseAcrylic = window.Acrylic });
            window.AcrylicPaint = paint;
        end

        local resizeHandle = New("Frame", {
            Size = udim2(0, 32, 0, 32),
            Position = UDIM2_FULL,
            AnchorPoint = VEC2_CENTER,
            BackgroundTransparency = 1,
            ZIndex = 99,
            Active = true,
        }, {
            New("ImageLabel", {
                Size = udim2(0, 96, 0, 96),
                BackgroundTransparency = 1,
                Image = (getScaryAC() and "") or "rbxassetid://120997033468887",
                Position = udim2(0.5, -16, 0.5, -16),
                AnchorPoint = VEC2_CENTER,
                ImageTransparency = 1,
            }),
        });

        local expandIcon = Creator.Icon("expand");
        local resizeDimOverlay = Creator.NewRoundFrame(window.UICorner, "Squircle", {
            Size = UDIM2_FULL,
            ImageTransparency = 1,
            ImageColor3 = COLOR_BLACK,
            ZIndex = 98,
            Active = false,
        }, {
            New("ImageLabel", {
                Size = udim2(0, 70, 0, 70),
                Image = expandIcon[1] or "",
                ImageRectOffset = expandIcon[2].ImageRectPosition,
                ImageRectSize = expandIcon[2].ImageRectSize,
                BackgroundTransparency = 1,
                Position = UDIM2_CENTER,
                AnchorPoint = VEC2_CENTER,
                ImageTransparency = 1,
            }),
        });

        local searchDimOverlay = Creator.NewRoundFrame(window.UICorner, "Squircle", {
            Size = UDIM2_FULL,
            ImageTransparency = 1,
            ImageColor3 = COLOR_BLACK,
            ZIndex = 999,
            Active = false,
        });

        window.UIElements.SideBar = New("ScrollingFrame", {
            Size = udim2(
                1,
                window.ScrollBarEnabled and (-3 - (window.UIPadding / 2)) or 0,
                1,
                not window.HideSearchBar and -45 or 0
            ),
            Position = UDIM2_BOTTOM_FULL_H,
            AnchorPoint = vec2(0, 1),
            BackgroundTransparency = 1,
            ScrollBarThickness = 0,
            ElasticBehavior = Enum.ElasticBehavior.Never,
            CanvasSize = UDIM2_ZERO,
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollingDirection = Enum.ScrollingDirection.Y,
            ClipsDescendants = true,
            VerticalScrollBarPosition = Enum.VerticalScrollBarPosition.Left,
        }, {
            New("Frame", {
                BackgroundTransparency = 1,
                AutomaticSize = Enum.AutomaticSize.Y,
                Size = udim2(1, 0, 0, 0),
                Name = "Frame",
            }, {
                New("UIPadding", { PaddingBottom = udim(0, window.UIPadding / 2) }),
                New("UIListLayout", {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = udim(0, window.Gap),
                }),
            }),
            New("UIPadding", {
                PaddingLeft = udim(0, window.UIPadding / 2),
                PaddingRight = udim(0, window.UIPadding / 2),
            }),
        });

        window.UIElements.SideBarContainer = New("Frame", {
            Size = udim2(
                0,
                window.SideBarWidth,
                1,
                window.User.Enabled and (-window.Topbar.Height - 42 - (window.UIPadding * 2)) or -window.Topbar.Height
            ),
            Position = udim2(0, 0, 0, window.Topbar.Height),
            BackgroundTransparency = 1,
            Visible = true,
        }, {
            New("Frame", {
                Name = "Content",
                BackgroundTransparency = 1,
                Size = udim2(1, 0, 1, not window.HideSearchBar and (-45 - window.UIPadding / 2) or 0),
                Position = UDIM2_BOTTOM_FULL_H,
                AnchorPoint = vec2(0, 1),
            }),
            window.UIElements.SideBar,
        });

        if window.ScrollBarEnabled then
            ScrollbarModule.New(window.UIElements.SideBar, window.UIElements.SideBarContainer.Content, window, 3);
        end

        window.UIElements.MainBar = New("Frame", {
            Size = udim2(1, -window.SideBarWidth, 1, -window.Topbar.Height),
            Position = UDIM2_FULL,
            AnchorPoint = vec2(1, 1),
            BackgroundTransparency = 1,
        }, {
            Creator.NewRoundFrame(window.UICorner - (window.UIPadding / 2), "Squircle", {
                Size = UDIM2_FULL,
                ImageColor3 = COLOR_WHITE,
                ZIndex = 3,
                ImageTransparency = 1,
                Name = "Background",
                Visible = not window.HidePanelBackground,
            }),
            New("UIPadding", {
                PaddingLeft = udim(0, window.UIPadding / 2),
                PaddingRight = udim(0, window.UIPadding / 2),
                PaddingBottom = udim(0, window.UIPadding / 2),
            }),
        });

        local shadowImage = New("ImageLabel", {
            Image = (getScaryAC() and "") or "rbxassetid://8992230677",
            ThemeTag = { ImageColor3 = "WindowShadow" },
            ImageTransparency = 1,
            Size = udim2(1, 120, 1, 116),
            Position = udim2(0, -60, 0, -58),
            ScaleType = Enum.ScaleType.Slice,
            SliceCenter = Rect.new(99, 99, 99, 99),
            BackgroundTransparency = 1,
            ZIndex = -999999999999999,
            Name = "Blur",
        });

        if UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled then
            window.IsPC = false;
        elseif UserInputService.KeyboardEnabled then
            window.IsPC = true;
        else
            window.IsPC = nil;
        end

        local userCard = nil;
        if window.User then
            local function getUserThumb()
                if not LocalPlayer then
                    return "";
                end
                local ok, thumb = pcall(function()
                    return Players:GetUserThumbnailAsync(
                        window.User.Anonymous and 1 or LocalPlayer.UserId,
                        Enum.ThumbnailType.HeadShot,
                        Enum.ThumbnailSize.Size420x420
                    );
                end);
                return ok and thumb or "";
            end

            userCard = New("TextButton", {
                Size = udim2(0, window.SideBarWidth - (window.UIPadding / 2), 0, 42 + window.UIPadding),
                Position = udim2(0, window.UIPadding / 2, 1, -(window.UIPadding / 2)),
                AnchorPoint = vec2(0, 1),
                BackgroundTransparency = 1,
                Visible = window.User.Enabled or false,
            }, {
                Creator.NewRoundFrame(window.UICorner - (window.UIPadding / 2), "SquircleOutline", {
                    Size = UDIM2_FULL,
                    ThemeTag = { ImageColor3 = "Text" },
                    ImageTransparency = 1,
                    Name = "Outline",
                }, {
                    New("UIGradient", {
                        Rotation = 78,
                        Color = COLOR_SEQ_WHITE_3,
                        Transparency = TRANS_SEQ_EDGE_01,
                    }),
                }),
                Creator.NewRoundFrame(window.UICorner - (window.UIPadding / 2), "Squircle", {
                    Size = UDIM2_FULL,
                    ThemeTag = { ImageColor3 = "Text" },
                    ImageTransparency = 1,
                    Name = "UserIcon",
                }, {
                    New("ImageLabel", {
                        Image = getUserThumb(),
                        Size = udim2(0, 42, 0, 42),
                        ThemeTag = { BackgroundColor3 = "Text" },
                        BackgroundTransparency = 0.93,
                    }, {
                        New("UICorner", { CornerRadius = udim(1, 0) }),
                    }),
                    New("Frame", {
                        AutomaticSize = Enum.AutomaticSize.XY,
                        BackgroundTransparency = 1,
                    }, {
                        New("TextLabel", {
                            Text = window.User.Anonymous and "Anonymous" or (LocalPlayer and LocalPlayer.DisplayName or "Player"),
                            TextSize = 17,
                            ThemeTag = { TextColor3 = "Text" },
                            FontFace = getCachedFont(Creator.Font, Enum.FontWeight.SemiBold),
                            AutomaticSize = Enum.AutomaticSize.Y,
                            BackgroundTransparency = 1,
                            Size = udim2(1, -27, 0, 0),
                            TextTruncate = Enum.TextTruncate.AtEnd,
                            TextXAlignment = Enum.TextXAlignment.Left,
                            Name = "DisplayName",
                        }),
                        New("TextLabel", {
                            Text = window.User.Anonymous and "anonymous" or (LocalPlayer and LocalPlayer.Name or "player"),
                            TextSize = 15,
                            TextTransparency = 0.6,
                            ThemeTag = { TextColor3 = "Text" },
                            FontFace = getCachedFont(Creator.Font, Enum.FontWeight.Medium),
                            AutomaticSize = Enum.AutomaticSize.Y,
                            BackgroundTransparency = 1,
                            Size = udim2(1, -27, 0, 0),
                            TextTruncate = Enum.TextTruncate.AtEnd,
                            TextXAlignment = Enum.TextXAlignment.Left,
                            Name = "UserName",
                        }),
                        New("UIListLayout", {
                            Padding = udim(0, 4),
                            HorizontalAlignment = Enum.HorizontalAlignment.Left,
                        }),
                    }),
                    New("UIListLayout", {
                        Padding = udim(0, window.UIPadding),
                        FillDirection = Enum.FillDirection.Horizontal,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                    }),
                    New("UIPadding", {
                        PaddingLeft = udim(0, window.UIPadding / 2),
                        PaddingRight = udim(0, window.UIPadding / 2),
                    }),
                }),
            });

            function window.User:Enable()
                window.User.Enabled = true;
                TweenService:Create(
                    window.UIElements.SideBarContainer,
                    TWEEN_QUINT_025,
                    { Size = udim2(0, window.SideBarWidth, 1, -window.Topbar.Height - 42 - (window.UIPadding * 2)) }
                ):Play();
                userCard.Visible = window.UIElements.SideBarContainer.Visible;
            end

            function window.User:Disable()
                window.User.Enabled = false;
                TweenService:Create(
                    window.UIElements.SideBarContainer,
                    TWEEN_QUINT_025,
                    { Size = udim2(0, window.SideBarWidth, 1, -window.Topbar.Height) }
                ):Play();
                userCard.Visible = false;
            end

            function window.User:SetAnonymous(state)
                state = state ~= false;
                window.User.Anonymous = state;
                userCard.UserIcon.ImageLabel.Image = getUserThumb();
                userCard.UserIcon.Frame.DisplayName.Text = state and "Anonymous" or (LocalPlayer and LocalPlayer.DisplayName or "Player");
                userCard.UserIcon.Frame.UserName.Text = state and "anonymous" or (LocalPlayer and LocalPlayer.Name or "player");
            end

            if window.User.Enabled then
                window.User:Enable();
            else
                window.User:Disable();
            end

            if window.User.Callback then
                Creator.AddSignal(userCard.MouseButton1Click, function()
                    window.User.Callback();
                end);
                Creator.AddSignal(userCard.MouseEnter, function()
                    TweenService:Create(userCard.UserIcon, tweenNew(0.04), { ImageTransparency = 0.95 }):Play();
                    TweenService:Create(userCard.Outline, tweenNew(0.04), { ImageTransparency = 0.85 }):Play();
                end);
                Creator.AddSignal(userCard.InputEnded, function()
                    TweenService:Create(userCard.UserIcon, tweenNew(0.04), { ImageTransparency = 1 }):Play();
                    TweenService:Create(userCard.Outline, tweenNew(0.04), { ImageTransparency = 1 }):Play();
                end);
            end
        end

        local isVideoBg = false;
        local bgMediaObj = nil;
        local videoBgPath = typeof(window.Background) == "string" and string.match(window.Background, "^video:(.+)") or nil;
        local urlBg = typeof(window.Background) == "string" and not videoBgPath and string.match(window.Background, "^https?://.+") or nil;

        local function getImageExtension(url)
            local ext = url:match("%.([%w]+)$") or url:match("%.([%w]+)%?");
            if ext then
                ext = ext:lower();
                if ext == "jpg" or ext == "jpeg" or ext == "png" or ext == "webp" then
                    return "." .. ext;
                end
            end
            return ".png";
        end

        if videoBgPath then
            isVideoBg = true;
            if string.find(videoBgPath, "http", 1, true) and window.Folder and isfile and writefile and getcustomasset and Request then
                local filePath = window.Folder .. "/assets/." .. Creator.SanitizeFilename(videoBgPath) .. ".webm";
                if not isfile(filePath) then
                    local ok, err = pcall(function()
                        local res = Request({ Url = videoBgPath, Method = "GET", Headers = { ["User-Agent"] = "Roblox/Exploit" } });
                        writefile(filePath, res.Body);
                    end);
                    if not ok then
                        warn("[ WindUI.Window.Background ] Failed to download video: " .. tostring(err));
                        videoBgPath = nil;
                    end
                end
                if videoBgPath then
                    local ok, asset = pcall(getcustomasset, filePath);
                    if ok then
                        warn("[ WindUI.Window.Background ] VideoFrame may not work with custom video");
                        videoBgPath = asset;
                    else
                        warn("[ WindUI.Window.Background ] Failed to load custom asset: " .. tostring(asset));
                        videoBgPath = nil;
                    end
                end
            end
            if videoBgPath then
                bgMediaObj = New("VideoFrame", {
                    BackgroundTransparency = 1,
                    Size = UDIM2_FULL,
                    Video = videoBgPath,
                    Looped = true,
                    Volume = 0,
                }, {
                    New("UICorner", { CornerRadius = udim(0, window.UICorner) }),
                });
                bgMediaObj:Play();
            end
        elseif urlBg and window.Folder and isfile and writefile and getcustomasset and Request then
            local filePath = window.Folder .. "/assets/." .. Creator.SanitizeFilename(urlBg) .. getImageExtension(urlBg);
            local loadOk = true;
            if not isfile(filePath) then
                local ok, err = pcall(function()
                    local res = Request({ Url = urlBg, Method = "GET", Headers = { ["User-Agent"] = "Roblox/Exploit" } });
                    writefile(filePath, res.Body);
                end);
                if not ok then
                    warn("[ Window.Background ] Failed to download image: " .. tostring(err));
                    loadOk = false;
                end
            end
            if loadOk then
                local ok, asset = pcall(getcustomasset, filePath);
                if ok then
                    bgMediaObj = New("ImageLabel", {
                        BackgroundTransparency = 1,
                        Size = UDIM2_FULL,
                        Image = asset,
                        ImageTransparency = 0,
                        ScaleType = Enum.ScaleType.Crop,
                    }, {
                        New("UICorner", { CornerRadius = udim(0, window.UICorner) }),
                    });
                else
                    warn("[ Window.Background ] Failed to load custom asset: " .. tostring(asset));
                end
            end
        elseif window.Background then
            bgMediaObj = New("ImageLabel", {
                BackgroundTransparency = 1,
                Size = UDIM2_FULL,
                Image = typeof(window.Background) == "string" and window.Background or "",
                ImageTransparency = 1,
                ScaleType = Enum.ScaleType.Crop,
            }, {
                New("UICorner", { CornerRadius = udim(0, window.UICorner) }),
            });
        end

        local dragPill = Creator.NewRoundFrame(99, "Squircle", {
            ImageTransparency = 0.8,
            ImageColor3 = COLOR_WHITE,
            Size = udim2(0, 0, 0, 4),
            Position = udim2(0.5, 0, 1, 4),
            AnchorPoint = vec2(0.5, 0),
        }, {
            New("TextButton", {
                Size = udim2(1, 12, 1, 12),
                BackgroundTransparency = 1,
                Position = UDIM2_CENTER,
                AnchorPoint = VEC2_CENTER,
                Active = true,
                ZIndex = 99,
                Name = "Frame",
            }),
        });

        local function createAuthorLabel(authorText)
            return New("TextLabel", {
                Text = authorText,
                FontFace = getCachedFont(Creator.Font, Enum.FontWeight.Medium),
                BackgroundTransparency = 1,
                TextTransparency = 0.35,
                AutomaticSize = Enum.AutomaticSize.XY,
                Parent = window.UIElements.Main and window.UIElements.Main.Main.Topbar.Left.Title or nil,
                TextXAlignment = Enum.TextXAlignment.Center,
                TextSize = 13,
                LayoutOrder = 2,
                ThemeTag = { TextColor3 = "WindowTopbarAuthor" },
                Name = "Author",
            });
        end

        local authorLabel = window.Author and createAuthorLabel(window.Author) or nil;
        local topbarIcon = nil;

        local titleLabel = New("TextLabel", {
            Text = window.Title,
            FontFace = getCachedFont(Creator.Font, Enum.FontWeight.SemiBold),
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.XY,
            Name = "Title",
            TextXAlignment = Enum.TextXAlignment.Center,
            Size = UDIM2_ZERO,
            TextSize = 20,
            ThemeTag = { TextColor3 = "WindowTopbarTitle" },
        });

        window.UIElements.Main = New("Frame", {
            Size = window.Size,
            Position = window.Position,
            BackgroundTransparency = 1,
            Parent = config.Parent,
            AnchorPoint = VEC2_CENTER,
            Active = true,
        }, {
            config.WindUI.UIScaleObj,
            window.AcrylicPaint and window.AcrylicPaint.Frame or nil,
            shadowImage,
            Creator.NewRoundFrame(window.UICorner, "Squircle", {
                ImageTransparency = 1,
                Size = udim2(1, 0, 1, -240),
                AnchorPoint = VEC2_CENTER,
                Position = UDIM2_CENTER,
                Name = "Background",
                ThemeTag = { ImageColor3 = "WindowBackground" },
            }, {
                bgMediaObj,
                dragPill,
                resizeHandle,
            }),
            New("UICorner", { CornerRadius = udim(0, window.UICorner) }),
            resizeDimOverlay,
            searchDimOverlay,
            New("Frame", {
                Size = UDIM2_FULL,
                BackgroundTransparency = 1,
                Name = "Main",
                Visible = false,
                ZIndex = 97,
            }, {
                New("UICorner", { CornerRadius = udim(0, window.UICorner) }),
                window.UIElements.SideBarContainer,
                window.UIElements.MainBar,
                userCard,
                New("Frame", {
                    Size = udim2(1, 0, 0, window.Topbar.Height),
                    BackgroundTransparency = 1,
                    BackgroundColor3 = Color3.fromRGB(50, 50, 50),
                    Name = "Topbar",
                }, {
                    New("Frame", {
                        Size = UDIM2_FULL,
                        AnchorPoint = VEC2_CENTER,
                        Position = UDIM2_CENTER,
                        BackgroundTransparency = 1,
                        Name = "Left",
                    }, {
                        New("Frame", {
                            AutomaticSize = Enum.AutomaticSize.XY,
                            BackgroundTransparency = 1,
                            Name = "Title",
                            Size = UDIM2_BOTTOM_FULL_H,
                            Position = udim2(0.5, 0, 0, 0),
                            AnchorPoint = vec2(0.5, 0),
                            LayoutOrder = 2,
                        }, {
                            New("UIListLayout", {
                                Padding = udim(0, 0),
                                SortOrder = Enum.SortOrder.LayoutOrder,
                                FillDirection = Enum.FillDirection.Vertical,
                                VerticalAlignment = Enum.VerticalAlignment.Center,
                                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            }),
                            titleLabel,
                            authorLabel,
                        }),
                    }),
                    New("ScrollingFrame", {
                        Name = "Center",
                        BackgroundTransparency = 1,
                        AutomaticSize = Enum.AutomaticSize.Y,
                        ScrollBarThickness = 0,
                        ScrollingDirection = Enum.ScrollingDirection.X,
                        AutomaticCanvasSize = Enum.AutomaticSize.X,
                        CanvasSize = UDIM2_ZERO,
                        Size = UDIM2_BOTTOM_FULL_H,
                        AnchorPoint = vec2(0, 0.5),
                        Position = udim2(0, 48, 0.5, 0),
                        Visible = false,
                    }, {
                        New("UIListLayout", {
                            FillDirection = Enum.FillDirection.Horizontal,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            HorizontalAlignment = Enum.HorizontalAlignment.Left,
                            Padding = udim(0, window.UIPadding / 2),
                        }),
                    }),
                    New("Frame", {
                        AutomaticSize = Enum.AutomaticSize.XY,
                        BackgroundTransparency = 1,
                        Position = window.Topbar.ButtonsType == "Default" and udim2(1, -12, 0.5, 0) or udim2(1, -90, 0.5, 0),
                        AnchorPoint = vec2(window.Topbar.ButtonsType == "Default" and 1 or 0, 0.5),
                        Name = "Right",
                    }, {
                        New("UIListLayout", {
                            Padding = udim(0, window.Topbar.ButtonsType == "Default" and 9 or 0),
                            FillDirection = Enum.FillDirection.Horizontal,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                        }),
                    }),
                }),
            }),
        });

        local function updateTopbarCenterLayout()
            local topbar = window.UIElements.Main.Main.Topbar;
            local scale = getLiveUIScale(config.WindUI.UIScale);
            local topbarW = topbar.AbsoluteSize.X / scale;
            local titleW = topbar.Left.Title.AbsoluteSize.X / scale;
            local startX = 48;
            local titleLeft = (topbarW - titleW) / 2;
            local availW = mmax(titleLeft - startX - 8, 0);
            topbar.Center.Position = udim2(0, startX, 0.5, 0);
            topbar.Center.Size = udim2(0, availW, 1, 0);
        end

        Creator.AddSignal(window.UIElements.Main.Main.Topbar:GetPropertyChangedSignal("AbsoluteSize"), updateTopbarCenterLayout);
        Creator.AddSignal(window.UIElements.Main.Main.Topbar.Left.Title:GetPropertyChangedSignal("AbsoluteSize"), updateTopbarCenterLayout);

        function window:CreateTopbarButton(name, iconName, onClick, layoutOrder, iconThemed, dotColor)
            local isDefault = window.Topbar.ButtonsType == "Default";
            local iconObj = Creator.Image(
                iconName,
                iconName,
                0,
                window.Folder,
                "WindowTopbarIcon",
                isDefault,
                iconThemed,
                "WindowTopbarButtonIcon"
            );
            iconObj.Size = isDefault
                and udim2(0, window.TopBarButtonIconSize, 0, window.TopBarButtonIconSize)
                or UDIM2_ZERO;
            iconObj.AnchorPoint = VEC2_CENTER;
            iconObj.Position = UDIM2_CENTER;
            iconObj.ImageLabel.ImageTransparency = isDefault and 0 or 1;
            if not isDefault and dotColor then
                iconObj.ImageLabel.ImageColor3 = Creator.GetTextColorForHSB(dotColor);
            end

            local radius = isDefault and (window.UICorner - (window.UIPadding / 2)) or 999;
            local btn = Creator.NewRoundFrame(radius, "Squircle", {
                Size = isDefault
                    and udim2(0, window.Topbar.Height - 16, 0, window.Topbar.Height - 16)
                    or udim2(0, 14, 0, 14),
                LayoutOrder = layoutOrder or 999,
                Parent = isDefault and window.UIElements.Main.Main.Topbar.Right or nil,
                ZIndex = 9999,
                AnchorPoint = VEC2_CENTER,
                Position = UDIM2_CENTER,
                ImageColor3 = not isDefault and (dotColor or fromHex("#ff3030")) or nil,
                ThemeTag = isDefault and { ImageColor3 = "Text" } or nil,
                ImageTransparency = isDefault and 1 or 0,
            }, {
                Creator.NewRoundFrame(radius, "SquircleOutline", {
                    Size = UDIM2_FULL,
                    ThemeTag = { ImageColor3 = "Black" },
                    ImageTransparency = isDefault and 1 or 0.8,
                    Name = "Outline",
                }, {
                    isDefault and New("UIGradient", {
                        Rotation = 45,
                        Color = COLOR_SEQ_WHITE_3,
                        Transparency = TRANS_SEQ_EDGE_01,
                    }) or nil,
                }),
                iconObj,
            }, true);

            if not isDefault then
                New("Frame", {
                    Size = udim2(0, 24, 0, 24),
                    BackgroundTransparency = 1,
                    Parent = window.UIElements.Main.Main.Topbar.Right,
                    LayoutOrder = layoutOrder or 999,
                }, { btn });
            end

            window.TopBarButtons[100 - (layoutOrder or 999)] = {
                Name = name,
                Object = btn,
            };

            Creator.AddSignal(btn.MouseButton1Click, function()
                if onClick then
                    onClick();
                end
            end);
            Creator.AddSignal(btn.MouseEnter, function()
                if isDefault then
                    TweenService:Create(btn, TWEEN_015, { ImageTransparency = 0.93 }):Play();
                    TweenService:Create(btn.Outline, TWEEN_015, { ImageTransparency = 0.75 }):Play();
                else
                    TweenService:Create(iconObj.ImageLabel, TWEEN_QUINT_01, { ImageTransparency = 0 }):Play();
                    TweenService:Create(iconObj, TWEEN_QUINT_01, { Size = udim2(0, 11, 0, 11) }):Play();
                end
            end);
            Creator.AddSignal(btn.MouseLeave, function()
                if isDefault then
                    TweenService:Create(btn, TWEEN_010, { ImageTransparency = 1 }):Play();
                    TweenService:Create(btn.Outline, TWEEN_010, { ImageTransparency = 1 }):Play();
                else
                    TweenService:Create(iconObj.ImageLabel, TWEEN_QUINT_01, { ImageTransparency = 1 }):Play();
                    TweenService:Create(iconObj, TWEEN_QUINT_01, { Size = UDIM2_ZERO }):Play();
                end
            end);

            return btn;
        end

        local dragCtrl = Creator.Drag(
            window.UIElements.Main,
            { window.UIElements.Main.Main.Topbar, dragPill.Frame },
            function(dragging, handle)
                if not window.Closed then
                    if dragging and handle == dragPill.Frame then
                        TweenService:Create(dragPill, TWEEN_010, { ImageTransparency = 0.35 }):Play();
                    else
                        TweenService:Create(dragPill, tweenNew(0.2), { ImageTransparency = 0.8 }):Play();
                    end
                    window.Position = window.UIElements.Main.Position;
                    window.Dragging = dragging;
                end
            end
        );

        if not isVideoBg and window.Background and typeof(window.Background) == "table" then
            local grad = New("UIGradient");
            for k, v in pairs(window.Background) do
                grad[k] = v;
            end
            window.UIElements.BackgroundGradient = Creator.NewRoundFrame(window.UICorner, "Squircle", {
                Size = UDIM2_FULL,
                Parent = window.UIElements.Main.Background,
                ImageTransparency = window.Transparent and config.WindUI.TransparencyValue or 0,
            }, { grad });
        end

        window.OpenButtonMain = OpenButtonModule.New(window);
        tspawn(function()
            window.OpenButtonMain:SetIcon(window.Icon);
        end);

        function window:SetToggleKey(key)
            window.ToggleKey = key;
        end
        function window:SetTitle(newTitle)
            window.Title = newTitle;
            titleLabel.Text = newTitle;
        end
        function window:SetAuthor(newAuthor)
            window.Author = newAuthor;
            if not authorLabel then
                authorLabel = createAuthorLabel(newAuthor);
            end
            authorLabel.Text = newAuthor;
        end
        function window:SetBackgroundImage(image)
            if bgMediaObj and bgMediaObj:IsA("ImageLabel") then
                bgMediaObj.Image = image;
            end
        end
        function window:SetBackgroundImageTransparency(trans)
            local rounded = mfloor(trans * 10 + 0.5) / 10;
            if bgMediaObj and bgMediaObj:IsA("ImageLabel") then
                bgMediaObj.ImageTransparency = rounded;
            end
            window.BackgroundImageTransparency = rounded;
        end
        function window:SetBackgroundTransparency(trans)
            local rounded = mfloor(tonumber(trans) * 10 + 0.5) / 10;
            config.WindUI.TransparencyValue = rounded;
            window:ToggleTransparency(rounded > 0);
        end

        local savedPos, savedSize = nil, nil;
        window:CreateTopbarButton("Fullscreen", "maximize", function()
            window:ToggleFullscreen();
        end, window.Topbar.ButtonsType == "Default" and 998 or 999, nil, fromHex("#60C762"));

        function window:ToggleFullscreen()
            local wasFullscreen = window.IsFullscreen;
            dragCtrl:Set(wasFullscreen);
            if not wasFullscreen then
                savedPos = window.UIElements.Main.Position;
                savedSize = window.UIElements.Main.Size;
                window.CanResize = false;
            elseif window.Resizable then
                window.CanResize = true;
            end
            TweenService:Create(
                window.UIElements.Main,
                TWEEN_QUINT_045,
                { Size = wasFullscreen and savedSize or udim2(1, -20, 1, -72) }
            ):Play();
            TweenService:Create(
                window.UIElements.Main,
                TWEEN_QUINT_045,
                { Position = wasFullscreen and savedPos or udim2(0.5, 0, 0.5, 26) }
            ):Play();
            window.IsFullscreen = not wasFullscreen;
        end

        window:CreateTopbarButton("Minimize", "minus", function()
            window:Close();
        end, window.Topbar.ButtonsType == "Default" and 997 or 998, nil, fromHex("#F4C948"));

        window.UIElements.SideBarContainer.Name = "Sidebar";

        local logoOutline = Creator.NewRoundFrame(999, "SquircleOutline", {
            Size = UDIM2_FULL,
            ImageColor3 = Color3.fromRGB(255, 255, 255),
            ImageTransparency = 0.8,
            Name = "Outline",
        });

        local logoBtn = New("ImageButton", {
            Size = udim2(1.5, 0, 1.5, 0),
            AnchorPoint = VEC2_CENTER,
            Position = UDIM2_CENTER,
            ZIndex = 9999,
            BackgroundTransparency = 1,
            Image = TTJYLogo or "",
            ImageColor3 = Color3.fromRGB(255, 255, 255),
            ImageTransparency = 0,
            ScaleType = Enum.ScaleType.Fit,
        }, {
            New("UICorner", { CornerRadius = udim(1, 0) }),
            logoOutline,
        });

        New("Frame", {
            Size = udim2(0, 24, 0, 24),
            Position = udim2(0, 10, 0.5, 0),
            AnchorPoint = vec2(0, 0.5),
            BackgroundTransparency = 1,
            Parent = window.UIElements.Main.Main.Topbar,
        }, { logoBtn });

        local pulseInfo = tweenNew(0.6, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
        local pulseOut = TweenService:Create(logoOutline, pulseInfo, { ImageTransparency = 1 });
        local pulseIn = TweenService:Create(logoOutline, pulseInfo, { ImageTransparency = 0 });
        tspawn(function()
            while not window.Destroyed and logoBtn.Parent do
                pulseOut:Play();
                pulseOut.Completed:Wait();
                if window.Destroyed or not logoBtn.Parent then
                    break;
                end
                pulseIn:Play();
                pulseIn.Completed:Wait();
            end
        end);

        Creator.AddSignal(logoBtn.MouseButton1Click, function()
            local sidebarVisible = not window.UIElements.SideBarContainer.Visible;
            window.UIElements.SideBarContainer.Visible = sidebarVisible;
            if userCard then
                userCard.Visible = sidebarVisible and (window.User and window.User.Enabled or false);
            end
            window.UIElements.MainBar.Size = sidebarVisible
                and udim2(1, -window.SideBarWidth, 1, -window.Topbar.Height)
                or udim2(1, 0, 1, -window.Topbar.Height);
        end);

        function window:OnOpen(cb)
            window.OnOpenCallback = cb;
        end
        function window:OnClose(cb)
            window.OnCloseCallback = cb;
        end
        function window:OnDestroy(cb)
            window.OnDestroyCallback = cb;
        end

        if config.WindUI.UseAcrylic and window.AcrylicPaint and window.AcrylicPaint.AddParent then
            window.AcrylicPaint.AddParent(window.UIElements.Main);
        end

        function window:SetIconSize(newSize)
            local udimSize;
            if typeof(newSize) == "number" then
                udimSize = udim2(0, newSize, 0, newSize);
                window.IconSize = newSize;
            elseif typeof(newSize) == "UDim2" then
                udimSize = newSize;
                window.IconSize = newSize.X.Offset;
            end
            if topbarIcon and udimSize then
                topbarIcon.Size = udimSize;
            end
        end

        function window:Open()
            tspawn(function()
                if window.OnOpenCallback then
                    tspawn(function()
                        Creator.SafeCallback(window.OnOpenCallback);
                    end);
                end

                twait(0.06);
                window.Closed = false;

                local bg = window.UIElements.Main:FindFirstChild("Background");
                if not bg then
                    Creator.DisconnectAll();
                    return;
                end

                TweenService:Create(
                    bg,
                    TWEEN_QUINT_02,
                    { ImageTransparency = window.Transparent and config.WindUI.TransparencyValue or 0 }
                ):Play();

                if window.UIElements.BackgroundGradient then
                    TweenService:Create(window.UIElements.BackgroundGradient, TWEEN_QUINT_02, { ImageTransparency = 0 }):Play();
                end

                TweenService:Create(
                    bg,
                    tweenNew(0.4, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out),
                    { Size = UDIM2_FULL }
                ):Play();

                if bgMediaObj then
                    if bgMediaObj:IsA("VideoFrame") then
                        bgMediaObj.Visible = true;
                    else
                        TweenService:Create(bgMediaObj, TWEEN_QUINT_02, { ImageTransparency = window.BackgroundImageTransparency }):Play();
                    end
                end

                if window.OpenButtonMain and window.IsOpenButtonEnabled then
                    window.OpenButtonMain:Visible(false);
                end

                TweenService:Create(shadowImage, TWEEN_QUINT_025, { ImageTransparency = window.ShadowTransparency }):Play();

                tspawn(function()
                    twait(0.3);
                    TweenService:Create(
                        dragPill,
                        tweenNew(0.45, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out),
                        { Size = udim2(0, 200, 0, 4), ImageTransparency = 0.8 }
                    ):Play();
                    dragCtrl:Set(true);
                    twait(0.45);
                    if window.Resizable then
                        TweenService:Create(
                            resizeHandle.ImageLabel,
                            tweenNew(0.45, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out),
                            { ImageTransparency = 0.8 }
                        ):Play();
                        window.CanResize = true;
                    end
                end);

                window.CanDropdown = true;
                window.UIElements.Main.Visible = true;

                tspawn(function()
                    twait(0.05);
                    local mainLayer = window.UIElements.Main:FindFirstChild("Main");
                    if mainLayer then
                        mainLayer.Visible = true;
                    end
                    if window.Acrylic and window.AcrylicPaint and window.AcrylicPaint.SetVisibility then
                        window.AcrylicPaint.SetVisibility(true);
                    end
                end);
            end);
        end

        function window:Close()
            local closeActions = {};

            if window.OnCloseCallback then
                tspawn(function()
                    Creator.SafeCallback(window.OnCloseCallback);
                end);
            end

            if window.AcrylicPaint and window.AcrylicPaint.SetVisibility then
                window.AcrylicPaint.SetVisibility(false);
            end

            local mainLayer = window.UIElements.Main:FindFirstChild("Main");
            if mainLayer then
                mainLayer.Visible = false;
            end

            window.CanDropdown = false;
            window.Closed = true;

            local bg = window.UIElements.Main:FindFirstChild("Background");
            if bg then
                TweenService:Create(
                    bg,
                    tweenNew(0.32, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                    { ImageTransparency = 1 }
                ):Play();
                TweenService:Create(
                    bg,
                    tweenNew(0.4, Enum.EasingStyle.Exponential, Enum.EasingDirection.InOut),
                    { Size = udim2(1, 0, 1, -240) }
                ):Play();
            end

            if window.UIElements.BackgroundGradient then
                TweenService:Create(
                    window.UIElements.BackgroundGradient,
                    tweenNew(0.32, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut),
                    { ImageTransparency = 1 }
                ):Play();
            end

            if bgMediaObj then
                if bgMediaObj:IsA("VideoFrame") then
                    bgMediaObj.Visible = false;
                else
                    TweenService:Create(bgMediaObj, tweenNew(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { ImageTransparency = 1 }):Play();
                end
            end

            TweenService:Create(shadowImage, TWEEN_QUINT_025, { ImageTransparency = 1 }):Play();
            TweenService:Create(
                dragPill,
                tweenNew(0.3, Enum.EasingStyle.Exponential, Enum.EasingDirection.InOut),
                { Size = udim2(0, 0, 0, 4), ImageTransparency = 1 }
            ):Play();
            TweenService:Create(
                resizeHandle.ImageLabel,
                tweenNew(0.3, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out),
                { ImageTransparency = 1 }
            ):Play();

            dragCtrl:Set(false);
            window.CanResize = false;

            tspawn(function()
                twait(0.4);
                if window.UIElements.Main then
                    window.UIElements.Main.Visible = false;
                end
                if window.OpenButtonMain and not window.Destroyed and not window.IsPC and window.IsOpenButtonEnabled then
                    window.OpenButtonMain:Visible(true);
                end
            end);

            function closeActions:Destroy()
                tspawn(function()
                    if window.OnDestroyCallback then
                        tspawn(function()
                            Creator.SafeCallback(window.OnDestroyCallback);
                        end);
                    end
                    if window.AcrylicPaint and window.AcrylicPaint.Model then
                        window.AcrylicPaint.Model:Destroy();
                    end
                    window.Destroyed = true;
                    if config.WindUI and config.WindUI.Window == window then
                        config.WindUI.Window = nil;
                    end;
                    twait(0.4);
                    if config.WindUI.ScreenGui then
                        config.WindUI.ScreenGui:Destroy();
                    end
                    if config.WindUI.NotificationGui then
                        config.WindUI.NotificationGui:Destroy();
                    end
                    if config.WindUI.DropdownGui then
                        config.WindUI.DropdownGui:Destroy();
                    end
                    if config.WindUI.IndicatorGui then
                        config.WindUI.IndicatorGui:Destroy();
                    end
                    if config.WindUI.WatermarkGui then
                        config.WindUI.WatermarkGui:Destroy();
                    end
                    if config.WindUI.TooltipGui then
                        config.WindUI.TooltipGui:Destroy();
                    end
                    Creator.DisconnectAll();
                end);
            end

            return closeActions;
        end

        function window:Destroy()
            return window:Close():Destroy();
        end

        function window:Toggle()
            if window.Closed then
                window:Open();
            else
                window:Close();
            end
        end

        function window:ToggleTransparency(enabled)
            window.Transparent = enabled;
            config.WindUI.Transparent = enabled;
            window.UIElements.Main.Background.ImageTransparency = enabled and config.WindUI.TransparencyValue or 0;
            window.UIElements.MainBar.Background.ImageTransparency = 1;
        end

        function window:LockAll()
            processWindowElements(window, nil, "Lock");
        end

        function window:UnlockAll()
            processWindowElements(window, nil, "Unlock");
        end

        function window:GetLocked()
            return processWindowElements(window, nil, true);
        end

        function window:GetUnlocked()
            return processWindowElements(window, nil, false);
        end

        function window:GetUIScale()
            return config.WindUI.UIScale;
        end

        function window:SetUIScale(newScale)
            config.WindUI.UIScale = newScale;
            TweenService:Create(config.WindUI.UIScaleObj, TWEEN_QUINT_02, { Scale = newScale }):Play();
            return window;
        end

        function window:SetToTheCenter()
            TweenService:Create(window.UIElements.Main, TWEEN_QUINT_045, { Position = UDIM2_CENTER }):Play();
            return window;
        end

        function window:SetCurrentConfig(cfg)
            window.CurrentConfig = cfg;
        end

        function window:SetConfigName(nameOrPath)
            if type(nameOrPath) == "string" and nameOrPath:gsub("%s+", "") ~= "" then
                window.ConfigFileName = nameOrPath;
            end
            return window.ConfigFileName;
        end

        function window:SetSaveBindableKeys(enabled)
            window.SaveBindableKeys = (enabled == true);
            return window.SaveBindableKeys;
        end

        function window:SaveConfig(nameOrPath)
            return ConfigManager:SaveFile(nameOrPath, window);
        end

        function window:LoadConfig(nameOrPath)
            return ConfigManager:LoadFile(nameOrPath, window);
        end

        function window:DeleteConfig(nameOrPath)
            return ConfigManager:DeleteFile(nameOrPath, window);
        end

        do
            local cam = getCamera();
            if cam and not window.IsFullscreen and window.AutoScale then
                local margin = 40;
                local viewport = cam.ViewportSize;
                local absSize = window.UIElements.Main.AbsoluteSize;
                if absSize.X > 0 and absSize.Y > 0 then
                    local scaleX = (viewport.X - margin * 2) / absSize.X;
                    local scaleY = (viewport.Y - margin * 2) / absSize.Y;
                    local clamped = mclamp(mmin(scaleX, scaleY), 0.3, 1.0);
                    local currentScale = window:GetUIScale() or 1;
                    if math.abs(clamped - currentScale) > 0.05 then
                        window:SetUIScale(clamped);
                    end
                end
            end
        end

        if window.OpenButtonMain and window.OpenButtonMain.Button then
            Creator.AddSignal(window.OpenButtonMain.Button.TextButton.MouseButton1Click, function()
                window:Open();
            end);
        end

        Creator.AddSignal(UserInputService.InputBegan, function(input, gameProcessed)
            if gameProcessed or window.Destroyed then
                return;
            end
            if window.ToggleKey and input.KeyCode == window.ToggleKey then
                window:Toggle();
            end
        end);

        tspawn(function()
            window:Open();
        end);

        function window:EditOpenButton(options)
            return window.OpenButtonMain:Edit(options);
        end
        if window.OpenButton and typeof(window.OpenButton) == "table" then
            window:EditOpenButton(window.OpenButton);
        end

        local tabModule = createTabModule().Init(window, config.WindUI, config.WindUI.TooltipGui);
        tabModule:OnChange(function(tabIndex)
            window.CurrentTab = tabIndex;
        end);
        window.TabModule = tabModule;

        function window:Tab(tabConfig)
            tabConfig.Parent = window.UIElements.SideBar.Frame;
            return tabModule.New(tabConfig, config.WindUI.UIScale);
        end
        function window:SelectTab(tabIndex)
            tabModule:SelectTab(tabIndex);
        end
        function window:Section(sectionConfig)
            return SidebarSection.New(sectionConfig, window.UIElements.SideBar.Frame, window.Folder, config.WindUI.UIScale, window, tabModule);
        end
        function window:IsResizable(state)
            window.Resizable = state;
            window.CanResize = state;
        end
        function window:Divider()
            local line = New("Frame", {
                Size = udim2(1, 0, 0, 1),
                Position = udim2(0.5, 0, 0, 0),
                AnchorPoint = vec2(0.5, 0),
                BackgroundTransparency = 0.9,
                ThemeTag = { BackgroundColor3 = "Text" },
            });
            return New("Frame", {
                Parent = window.UIElements.SideBar.Frame,
                Size = udim2(1, -7, 0, 5),
                BackgroundTransparency = 1,
            }, { line });
        end

        local dialogFactory = DialogModule.Init(window, nil);
        function window:Dialog(dialogConfig)
            local cfg = {
                Title = dialogConfig.Title or "Dialog",
                Width = dialogConfig.Width or 320,
                Content = dialogConfig.Content,
                Buttons = dialogConfig.Buttons or {},
                TextPadding = 10,
            };
            local dialog = dialogFactory.Create(false);
            dialog.UIElements.Main.Size = udim2(0, cfg.Width, 0, 0);

            local titleRow = New("Frame", {
                Size = udim2(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                Parent = dialog.UIElements.Main,
            }, {
                New("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    Padding = udim(0, dialog.UIPadding),
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                }),
                New("UIPadding", {
                    PaddingTop = udim(0, cfg.TextPadding / 2),
                    PaddingLeft = udim(0, cfg.TextPadding / 2),
                    PaddingRight = udim(0, cfg.TextPadding / 2),
                }),
            });

            local dialogIcon = nil;
            if dialogConfig.Icon then
                dialogIcon = Creator.Image(
                    dialogConfig.Icon,
                    cfg.Title .. ":" .. dialogConfig.Icon,
                    0,
                    window.Folder,
                    "Dialog",
                    true,
                    dialogConfig.IconThemed
                );
                dialogIcon.Size = udim2(0, 22, 0, 22);
                dialogIcon.Parent = titleRow;
            end

            dialog.UIElements.UIListLayout = New("UIListLayout", {
                Padding = udim(0, 12),
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                Parent = dialog.UIElements.Main,
            });
            New("UISizeConstraint", {
                MinSize = vec2(180, 20),
                MaxSize = vec2(400, math.huge),
                Parent = dialog.UIElements.Main,
            });
            dialog.UIElements.Title = New("TextLabel", {
                Text = cfg.Title,
                TextSize = 20,
                FontFace = getCachedFont(Creator.Font, Enum.FontWeight.SemiBold),
                TextXAlignment = Enum.TextXAlignment.Left,
                TextWrapped = true,
                RichText = true,
                Size = udim2(1, dialogIcon and (-26 - dialog.UIPadding) or 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                ThemeTag = { TextColor3 = "Text" },
                BackgroundTransparency = 1,
                Parent = titleRow,
            });

            if cfg.Content then
                New("TextLabel", {
                    Text = cfg.Content,
                    TextSize = 18,
                    TextTransparency = 0.4,
                    TextWrapped = true,
                    RichText = true,
                    FontFace = getCachedFont(Creator.Font, Enum.FontWeight.Medium),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Size = udim2(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    LayoutOrder = 2,
                    ThemeTag = { TextColor3 = "Text" },
                    BackgroundTransparency = 1,
                    Parent = dialog.UIElements.Main,
                }, {
                    New("UIPadding", {
                        PaddingLeft = udim(0, cfg.TextPadding / 2),
                        PaddingRight = udim(0, cfg.TextPadding / 2),
                        PaddingBottom = udim(0, cfg.TextPadding / 2),
                    }),
                });
            end

            local btnLayout = New("UIListLayout", {
                Padding = udim(0, 6),
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Right,
            });
            local btnHolder = New("Frame", {
                Size = udim2(1, 0, 0, 40),
                AutomaticSize = Enum.AutomaticSize.None,
                BackgroundTransparency = 1,
                Parent = dialog.UIElements.Main,
                LayoutOrder = 4,
            }, { btnLayout });

            local btnList = {};
            local cfgBtns = cfg.Buttons;
            for i = 1, #cfgBtns do
                local btnCfg = cfgBtns[i];
                local btn = UIButton.New(btnCfg.Title, btnCfg.Icon, btnCfg.Callback, btnCfg.Variant, btnHolder, dialog, false);
                tinsert(btnList, btn);
            end

            local function checkButtonsOverflow()
                if not dialog.UIElements.Main or not dialog.UIElements.Main.Parent then
                    return;
                end
                btnLayout.FillDirection = Enum.FillDirection.Horizontal;
                btnLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right;
                btnLayout.VerticalAlignment = Enum.VerticalAlignment.Center;
                btnHolder.AutomaticSize = Enum.AutomaticSize.None;
                for i = 1, #btnList do
                    local btn = btnList[i];
                    btn.Size = UDIM2_BOTTOM_FULL_H;
                    btn.AutomaticSize = Enum.AutomaticSize.X;
                end
                twait();
                local scale = getLiveUIScale(config.WindUI.UIScale);
                local contentW = btnLayout.AbsoluteContentSize.X / scale;
                local holderW = btnHolder.AbsoluteSize.X / scale;
                if contentW > holderW then
                    btnLayout.FillDirection = Enum.FillDirection.Vertical;
                    btnLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right;
                    btnLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom;
                    btnHolder.AutomaticSize = Enum.AutomaticSize.Y;
                    for i = 1, #btnList do
                        local btn = btnList[i];
                        btn.Size = udim2(1, 0, 0, 40);
                        btn.AutomaticSize = Enum.AutomaticSize.None;
                    end
                else
                    local remaining = holderW - contentW;
                    if remaining > 0 then
                        local smallestBtn, smallestW = nil, math.huge;
                        for i = 1, #btnList do
                            local btn = btnList[i];
                            local w = btn.AbsoluteSize.X / scale;
                            if w < smallestW then
                                smallestW = w;
                                smallestBtn = btn;
                            end
                        end
                        if smallestBtn then
                            smallestBtn.Size = udim2(0, smallestW + remaining, 1, 0);
                            smallestBtn.AutomaticSize = Enum.AutomaticSize.None;
                        end
                    end
                end
            end

            Creator.AddSignal(dialog.UIElements.Main:GetPropertyChangedSignal("AbsoluteSize"), checkButtonsOverflow);
            checkButtonsOverflow();
            twait();
            dialog:Open();
            return dialog;
        end

        window:CreateTopbarButton("Close", "x", function()
            if not window.IgnoreAlerts then
                window:SetToTheCenter();
                window:Dialog({
                    Title = "Close Window",
                    Content = "Do you want to close this window? You will not be able to open it again.",
                    Buttons = {
                        {
                            Title = "Cancel",
                            Callback = function() end,
                            Variant = "Secondary",
                        },
                        {
                            Title = "Close Window",
                            Callback = function()
                                window:Destroy();
                            end,
                            Variant = "Primary",
                        },
                    },
                });
            else
                window:Destroy();
            end
        end, window.Topbar.ButtonsType == "Default" and 999 or 997, nil, fromHex("#F4695F"));

        function window:Tag(tagConfig)
            if not window.UIElements.Main.Main.Topbar.Center.Visible then
                window.UIElements.Main.Main.Topbar.Center.Visible = true;
            end
            return TagModule:New(tagConfig, window.UIElements.Main.Main.Topbar.Center);
        end

        local isResizing, initialSize, initialInputPosition = false, nil, nil;
        Creator.AddSignal(resizeHandle.InputBegan, function(input)
            if
                (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch)
                and window.CanResize
            then
                isResizing = true;
                resizeDimOverlay.Active = true;
                initialSize = window.UIElements.Main.Size;
                initialInputPosition = input.Position;
                TweenService:Create(resizeHandle.ImageLabel, TWEEN_010, { ImageTransparency = 0.35 }):Play();
                local endConn;
                endConn = input.Changed:Connect(function()
                    if input.UserInputState == Enum.UserInputState.End then
                        isResizing = false;
                        resizeDimOverlay.Active = false;
                        TweenService:Create(resizeHandle.ImageLabel, tweenNew(0.17), { ImageTransparency = 0.8 }):Play();
                        if endConn then
                            endConn:Disconnect();
                        end
                    end
                end);
            end
        end);

        Creator.AddSignal(UserInputService.InputChanged, function(input)
            if
                (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch)
                and isResizing
                and window.CanResize
            then
                local delta = input.Position - initialInputPosition;
                local newW = mclamp(initialSize.X.Offset + delta.X * 2, window.MinSize.X, window.MaxSize.X);
                local newH = mclamp(initialSize.Y.Offset + delta.Y * 2, window.MinSize.Y, window.MaxSize.Y);
                local nextSize = udim2(initialSize.X.Scale, newW, initialSize.Y.Scale, newH);
                window.UIElements.Main.Size = nextSize;
                window.Size = nextSize;
            end
        end);

        local lastClickTime, doubleClickWindow, lastPos, clickCount = 0, 0.4, nil, 0;
        Creator.AddSignal(dragPill.Frame.MouseButton1Up, function()
            local now, curPos = tick(), window.Position;
            clickCount = clickCount + 1;
            if clickCount == 1 then
                lastClickTime = now;
                lastPos = curPos;
                tspawn(function()
                    twait(doubleClickWindow);
                    if clickCount == 1 then
                        clickCount = 0;
                        lastPos = nil;
                    end
                end);
            elseif clickCount == 2 then
                if (now - lastClickTime) <= doubleClickWindow and curPos == lastPos then
                    window:SetToTheCenter();
                end
                clickCount = 0;
                lastPos = nil;
                lastClickTime = 0;
            else
                clickCount = 1;
                lastClickTime = now;
                lastPos = curPos;
            end
        end);

        if not window.HideSearchBar then
            local searchOpen = false;
            local searchBtn = LabelPill.New((Creator.Language == "th") and "ค้นหา" or "Search", "search", window.UIElements.SideBarContainer, true);
            Creator.RegisterLangBinding(searchBtn, function(lang)
                local lbl = searchBtn:FindFirstChild("Frame") and searchBtn.Frame:FindFirstChild("Frame") and searchBtn.Frame.Frame:FindFirstChild("TextLabel");
                if lbl then
                    lbl.Text = (lang == "th") and "ค้นหา" or "Search";
                end
            end);
            searchBtn.Size = udim2(1, -window.UIPadding / 2, 0, 39);
            searchBtn.Position = udim2(0, window.UIPadding / 2, 0, 0);
            Creator.AddSignal(searchBtn.MouseButton1Click, function()
                if searchOpen then
                    return;
                end
                searchOpen = true;
                window.CanResize = false;
                TweenService:Create(searchDimOverlay, TWEEN_010, { ImageTransparency = 0.65 }):Play();
                searchDimOverlay.Active = true;
                SearchBarModule.new(tabModule, window.UIElements.Main, function()
                    searchOpen = false;
                    if window.Resizable then
                        window.CanResize = true;
                    end
                    TweenService:Create(searchDimOverlay, TWEEN_010, { ImageTransparency = 1 }):Play();
                    searchDimOverlay.Active = false;
                end);
            end);
        end

        function window:DisableTopbarButtons(buttonNames)
            local topBtns = window.TopBarButtons;
            for i = 1, #buttonNames do
                local name = buttonNames[i];
                for j = 1, #topBtns do
                    local entry = topBtns[j];
                    if entry.Name == name then
                        entry.Object.Visible = false;
                    end
                end
            end
        end

        return window;
    end

    local Library = {
        Window = nil,
        Theme = nil,
        Creator = Creator,
        LocalizationModule = LocalizationModule,
        NotificationModule = NotificationModule,
        Themes = nil,
        Transparent = false,
        TransparencyValue = 0.15,
        UIScale = 1,
        ConfigManager = ConfigManager,
        GlobalBinds = GlobalBinds,
        Version = "1.6.62",
        OnThemeChangeFunction = nil,
        OnLanguageChangeFunction = nil,
        UIScaleObj = nil,
        AttachedConfig = AttachedConfig,
        ScriptCache = ScriptCache,
        AttachRoot = nil,
    };

    local protectGui = protectgui or (syn and syn.protect_gui) or function() end
    local guiParent = (gethui and gethui()) or CoreGui or (LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui"));

    local uiScaleObj = New("UIScale", { Scale = Library.UIScale });
    Library.UIScaleObj = uiScaleObj;

    Library.ScreenGui = New("ScreenGui", {
        Name = "WindUI",
        Parent = nil,
        IgnoreGuiInset = true,
        ScreenInsets = Enum.ScreenInsets.None,
    }, {
        New("Folder", { Name = "Window" }),
        New("Folder", { Name = "KeySystem" }),
        New("Folder", { Name = "Popups" }),
        New("Folder", { Name = "ToolTips" }),
    });

    Library.NotificationGui = New("ScreenGui", {
        Name = "WindUI/Notifications",
        Parent = guiParent,
        DisplayOrder = 100,
        IgnoreGuiInset = true,
    });

    Library.DropdownGui = New("ScreenGui", {
        Name = "WindUI/Dropdowns",
        Parent = guiParent,
        DisplayOrder = 101,
        IgnoreGuiInset = true,
    });

    Library.TooltipGui = New("ScreenGui", {
        Name = "WindUI/Tooltips",
        Parent = guiParent,
        DisplayOrder = 102,
        IgnoreGuiInset = true,
    });

    Library.IndicatorGui = New("ScreenGui", {
        Name = "WindUI/Indicators",
        Parent = guiParent,
        DisplayOrder = 99,
        IgnoreGuiInset = true,
    });

    Library.WatermarkGui = New("ScreenGui", {
        Name = "WindUI/Watermark",
        Parent = guiParent,
        DisplayOrder = 100,
        IgnoreGuiInset = true,
    });

    protectGui(Library.ScreenGui);
    protectGui(Library.NotificationGui);
    protectGui(Library.DropdownGui);
    protectGui(Library.TooltipGui);
    protectGui(Library.IndicatorGui);
    protectGui(Library.WatermarkGui);

    Creator.Init(Library);

    function Library:SetParent(newParent)
        Library.ScreenGui.Parent = newParent;
        Library.NotificationGui.Parent = newParent;
        Library.DropdownGui.Parent = newParent;
        Library.TooltipGui.Parent = newParent;
        Library.IndicatorGui.Parent = newParent;
        Library.WatermarkGui.Parent = newParent;
    end

    local notifHolder = NotificationModule.Init(Library.NotificationGui);
    IndicatorModule.Init(Library.IndicatorGui);
    WatermarkModule.Init(Library.WatermarkGui, {
        Title = "TTJY Studio",
        Version = Library.Version,
        Position = "TopLeft",
        Enabled = false,
    });

    function Library:SetIndicatorEnabled(enabled)
        IndicatorModule.SetEnabled(enabled);
    end

    function Library:SetIndicatorPosition(positionName)
        IndicatorModule.SetPosition(positionName);
    end

    function Library:CreateWatermark(watermarkCfg)
        return WatermarkModule.Init(Library.WatermarkGui, watermarkCfg);
    end

    function Library:SetWatermarkEnabled(enabled)
        WatermarkModule.SetEnabled(enabled);
    end

    function Library:SetWatermarkPosition(positionName)
        WatermarkModule.SetPosition(positionName);
    end

    function Library:SetWatermarkTitle(newTitle)
        WatermarkModule.SetTitle(newTitle);
    end

    function Library:SetWatermarkRecordMode(enabled)
        WatermarkModule.SetRecordMode(enabled);
    end

    function Library:Notify(notifConfig)
        notifConfig.Holder = notifHolder.Frame;
        notifConfig.Window = Library.Window;
        return NotificationModule.New(notifConfig);
    end

    function Library:SetNotificationLower(state)
        notifHolder.SetLower(state);
    end

    function Library:SetFont(fontAsset)
        Creator.UpdateFont(fontAsset);
    end

    function Library:OnThemeChange(callback)
        Library.OnThemeChangeFunction = callback;
    end

    function Library:AddTheme(themeData)
        Library.Themes[themeData.Name] = themeData;
        return themeData;
    end

    function Library:SetTheme(themeName)
        if Library.Themes[themeName] then
            Library.Theme = Library.Themes[themeName];
            Creator.SetTheme(Library.Themes[themeName]);
            if Library.OnThemeChangeFunction then
                Library.OnThemeChangeFunction(themeName);
            end
            return Library.Themes[themeName];
        end
        return nil;
    end

    function Library:GetThemes()
        return Library.Themes;
    end

    function Library:GetCurrentTheme()
        return Library.Theme and Library.Theme.Name;
    end

    function Library:GetTransparency()
        return Library.Transparent or false;
    end

    function Library:GetWindowSize()
        return Library.Window and Library.Window.UIElements.Main.Size or UDIM2_ZERO;
    end

    function Library:Localization(locConfig)
        return LocalizationModule:New(locConfig, Creator);
    end

    function Library:AddLanguage(lang, translationsMap)
        return Creator.AddLanguage(lang, translationsMap);
    end

    function Library:SetLanguage(lang)
        return Creator.SetLanguage(lang);
    end

    function Library:GetLanguage()
        return Creator.GetLanguage();
    end

    function Library:GetLanguages()
        return Creator.GetLanguages();
    end

    function Library:OnLanguageChange(callback)
        if type(callback) == "function" then
            tinsert(Creator.LanguageChangeCallbacks, callback);
        end
        return callback;
    end

    function Library:ToggleLanguage(langA, langB)
        local primary = Creator.NormalizeLangCode(langA) or "en";
        local secondary = Creator.NormalizeLangCode(langB) or "th";
        local nextLang = (Creator.GetLanguage() == secondary) and primary or secondary;
        return Library:SetLanguage(nextLang);
    end

    function Library:SaveConfig(nameOrPath)
        if not Library.Window then
            return false, "No active window";
        end
        return Library.Window:SaveConfig(nameOrPath);
    end

    function Library:LoadConfig(nameOrPath)
        if not Library.Window then
            return false, "No active window";
        end
        return Library.Window:LoadConfig(nameOrPath);
    end

    function Library:DeleteConfig(nameOrPath)
        if not Library.Window then
            return false, "No active window";
        end
        return Library.Window:DeleteConfig(nameOrPath);
    end

    function Library:SetSaveBindableKeys(enabled)
        if not Library.Window then
            return false;
        end
        return Library.Window:SetSaveBindableKeys(enabled);
    end

    function Library:ToggleAcrylic(enabled)
        enabled = enabled == true;
        if not Library.Window then
            return;
        end
        Library.Window.Acrylic = enabled;
        if enabled and not Library.Window.AcrylicPaint then
            local paint = AcrylicModule.AcrylicPaint({ UseAcrylic = true });
            if paint and paint.Frame and Library.Window.UIElements and Library.Window.UIElements.Main then
                paint.Frame.Parent = Library.Window.UIElements.Main;
                if paint.AddParent then
                    paint.AddParent(Library.Window.UIElements.Main);
                end
            end
            Library.Window.AcrylicPaint = paint;
            AcrylicModule.init();
        end
        if Library.Window.AcrylicPaint then
            if Library.Window.AcrylicPaint.Frame then
                Library.Window.AcrylicPaint.Frame.Visible = enabled;
            end
            local shouldShow = enabled and not Library.Window.Closed;
            if Library.Window.AcrylicPaint.SetVisibility then
                Library.Window.AcrylicPaint.SetVisibility(shouldShow);
            elseif Library.Window.AcrylicPaint.Model then
                Library.Window.AcrylicPaint.Model.Transparency = shouldShow and 0.99 or 1;
            end
            if shouldShow then
                AcrylicModule.Enable();
            else
                AcrylicModule.Disable();
            end
        end
    end

    function Library:Gradient(keypoints, extraProps)
        return Creator.Gradient(keypoints, extraProps);
    end

    function Library:Popup(popupConfig)
        popupConfig.WindUI = Library;
        return PopupModule.new(popupConfig);
    end

    function Library:SetAttachRoot(rootTbl)
        if type(rootTbl) == "table" then
            Library.AttachRoot = rootTbl;
        end
        return Library.AttachRoot;
    end

    function Library:AttachConfig(pt, rp)
        if type(pt) ~= "string" or pt == "" then
            return nil;
        end
        local fullPath = (type(rp) == "string" and rp ~= "") and (rp .. "/" .. pt) or pt;
        fullPath = fullPath:gsub("^/+", ""):gsub("/+$", "");
        if AttachedConfig[fullPath] ~= nil then
            return AttachedConfig[fullPath];
        end
        local _, _, val = resolveAttachParts(fullPath, getAttachRoot(Library.Window, Library), false);
        if val ~= nil then
            AttachedConfig[fullPath] = val;
        end
        return val;
    end

    local function spawnComponentEntry(container, item, basePath)
        if not container or type(item) ~= "table" then
            return;
        end
        local compType = item.type;
        if not compType then
            return;
        end

        if compType == "Group" then
            Library:CreateGroupComponent(container, item.dats, basePath);
            return;
        end

        local savedBindable = item.Bindable;
        local savedPathName = item.PathName;
        local savedCallback = item.Callback;
        local fullPath = nil;
        if not NoConfigComponent[compType] and not item.AttachC and not item.AttachConfig and type(item.Path) == "string" and item.Path ~= "" then
            fullPath = (type(basePath) == "string" and basePath ~= "") and (basePath .. "/" .. item.Path) or item.Path;
            item.AttachC = fullPath;
        end

        local createdObj = nil;
        if compType == "Dropdown" and item.RECall then
            local drp = container:Dropdown(item);
            item.RECall.Callback = function()
                return drp:Refresh(item.RECall.RECall());
            end;
            container:Button(item.RECall);
            createdObj = drp;
        elseif container[compType] then
            createdObj = container[compType](container, item);
        end

        if createdObj and item.Global ~= nil then
            ScriptCache[item.Global] = createdObj;
        end

        item.Callback = savedCallback;
        if compType == "Toggle" then
            item.Bindable = savedBindable;
            item.PathName = savedPathName;
        end

        if fullPath then
            item.AttachC = nil;
            if type(item.Value) == "table" then
                item.Value.Default = nil;
            else
                item.Value = nil;
            end
        end
        return createdObj;
    end

    function Library:CreateGroupComponent(tab, data, path)
        if not tab or type(data) ~= "table" then
            return;
        end
        local group = tab.Group and tab:Group({}) or tab;
        for i = 1, #data do
            local secCfg = data[i];
            local modu = group:Section({
                Title = secCfg.Title,
                EN = secCfg.EN,
                TH1 = secCfg.TH1,
                VN1 = secCfg.VN1,
                Opened = secCfg.Open,
                Box = true,
            });
            if secCfg.Global ~= nil then
                ScriptCache[secCfg.Global] = modu;
            end
            local datList = secCfg.dat;
            if type(datList) == "table" then
                for j = 1, #datList do
                    spawnComponentEntry(modu, datList[j], path);
                end
            end
        end; if tab.Space then
            tab:Space();
        end;
    end;

    function Library:CreateComponent(tab, data, path)
        if not tab or type(data) ~= "table" then
            return;
        end
        for i = 1, #data do
            spawnComponentEntry(tab, data[i], path);
        end
    end

    function Library:CreateDynamic(wind, tabs, data)
        if not wind or not tabs or type(data) ~= "table" then
            return tabs;
        end
        local tabDefs = data.Tabs or {};
        for i = 1, #tabDefs do
            local tabInfo = tabDefs[i];
            if tabInfo and tabInfo.Tab then
                local tComp = tabInfo.Tab;
                local tab = wind:Tab(tComp);
                if tComp.at ~= nil then
                    tabs[tComp.at] = tab;
                end
                Library:CreateComponent(tab, tabInfo.Data, tComp.Path);
            end
        end
        return tabs;
    end

    Library.Themes = getThemes(Library);
    Creator.Themes = Library.Themes;
    Library:SetTheme("Dark");
    Library:SetLanguage(Creator.Language);

    function Library:CreateWindow(winConfig)
        if Library.Window then
            warn("You cannot create more than one window");
            return nil;
        end

        if makefolder and isfolder then
            if not isfolder("WindUI") then
                makefolder("WindUI");
            end
            local folderName = winConfig.Folder or winConfig.Title;
            if folderName and not isfolder(folderName) then
                makefolder(folderName);
            end
        end

        local winLocalizedBinder = Creator.PrepareLocalizedConfig(winConfig);
        local authorRaw = winConfig.Author;
        if type(authorRaw) == "table" then
            winConfig.Author = Creator.ResolveLocalizedTable(authorRaw, Creator.Language);
        end

        winConfig.WindUI = Library;
        winConfig.Parent = Library.ScreenGui.Window;

        local theme = Library.Themes[winConfig.Theme or "Dark"] or Library.Themes.Dark;
        Library.Theme = theme;
        Creator.SetTheme(theme);

        local window = createWindow(winConfig);
        if winLocalizedBinder and window then
            winLocalizedBinder(window, window.UIElements and window.UIElements.Main);
        end
        if type(authorRaw) == "table" and window then
            Creator.RegisterLangBinding(window.UIElements and window.UIElements.Main, function(lang)
                window:SetAuthor(Creator.ResolveLocalizedTable(authorRaw, lang));
            end);
        end
        if window then
            function window:SetLanguage(lang)
                return Library:SetLanguage(lang);
            end;
        end;
        Library.Transparent = winConfig.Transparent;
        Library.Window = window;

        if winConfig.Acrylic then
            AcrylicModule.init();
        end;

        Library.ScreenGui.Parent = guiParent;
        return window;
    end;

    function Library.FinishLoad()
        isFirstLoad = false;
    end;

    return Library;
end;

return {
    Version = "Windy1.7.0"; 
    Function = Windy;
};
