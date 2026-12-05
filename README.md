<div align="center">

# Windy UI Library

**High-performance, native-config, multi-language Roblox UI Library for TTJY Studio.**  

[![Version](https://img.shields.io/badge/Version-1.6.62-ff003c?style=for-the-badge)]()
[![Luau](https://img.shields.io/badge/Language-Luau-007AFF?style=for-the-badge&logo=roblox)]()
[![Themes](https://img.shields.io/badge/Themes-15_Built--in-7C3AED?style=for-the-badge)]()
[![Localization](https://img.shields.io/badge/Localization-Live_EN%20%2F%20TH-10B981?style=for-the-badge)]()

[Quick Start](#-quick-start) • [Why Windy Is Better](#-why-windy-is-better) • [Native AttachC](#-native-attachc--ggconfigs-binding) • [Components Reference](#-components-reference) • [Live Localization](#-live-localization-no-re-execution) • [HUDs & Overlays](#-developer--combat-huds) • [Full API](#-api-reference)

</div>

---

## Overview

**Windy** (`Wind.lua`) is a self-contained, single-file Luau UI library designed for production Roblox scripts. It unifies UI rendering, nested `GG.Configs` state binding (`AttachC`), root-folder `.json` config serialization, live English/Thai switching, cheat-style HUD overlays, developer recording privacy tools, and interactive 3D part/model viewports—without needing an external compatibility wrapper.

> [!NOTE]
> `Wind.lua` exports a factory closure (`return function() ... return Library; end;`) so it works identically with `loadstring(...)()()` and cached loaders such as `GG.LoadWithVersion`. See [Usage.lua](./Usage.lua) for a complete 3-tab runnable example.

---

## Why Windy Is Better

Compared to legacy WindUI + external wrapper layers (`AssetStorage.Windy` in `Internal.lua`), **Windy** eliminates runtime bottlenecks and boilerplate while expanding component capabilities:

| Area | Legacy Setup | Windy (`Wind.lua`) |
| :--- | :--- | :--- |
| **Font Creation** | `O(N²)` loop calling `Font.new` on every existing object per label created | `O(1)` cached font lookup via `getCachedFont` |
| **Loop Iteration** | Iterator-based `ipairs` / redundant `pairs` loops | Numeric `for i = 1, #t do` across dense arrays (`0` `ipairs(` calls in `Wind.lua`) |
| **Sequence Allocations** | New `ColorSequence` / `NumberSequence` allocated per card, border & pill | Shared immutable constants (`COLOR_SEQ_WHITE_3`, `TRANS_SEQ_*`) |
| **Dropdown Rendering** | Recomputed list height & canvas per item inside `Refresh` loop | Single-pass layout calculation after all items are built |
| **State Binding (`GG.Configs`)** | Required an external `AssetStorage.Windy` adapter + `CreateComponent` wrapper | Native `{ AttachC = "AutoFarm/Enabled" }` directly on any component |
| **Language Switching** | Required toggling `LoaderSettings.ThaiLanguage` and **re-executing** script | Instant live `Windy:SetLanguage("th")` across rendered UI (`loc:`, `EN`/`TH1`, tables) |
| **Config Files** | Required manual button callbacks + hardcoded nested subdirectories | Native `IsConfigName`, `IsConfigSave`, `IsConfigLoad`, `IsSaveBindableToggle` in root `.json` |
| **Duplicate Flags** | Silent overwrite when two elements shared a `Flag` | Automatic runtime warning + notification (`Duplicate Flag`) |
| **Light Theme** | Untinted white icons, black toggle tracks, transparent muddy cards | Crisp macOS-style Light palette, `#007AFF` accents, proper icon tinting |
| **Floating Topbar** | Drag handle + single restore button | Left **Drag**, middle **Restore Recent Tab**, right **Arrow Tab Picker Dropdown** |
| **3D Preview & HUDs** | No viewport, no arraylist HUD, no developer watermark | Native `:Viewport`, `{ Indicator = "..." }` ArrayList HUD & Watermark HUD |

---

## Architecture Flow

```mermaid
flowchart LR
    U["Script / Usage.lua"] -->|"Windy()"| L["Library Instance"]
    L -->|"CreateWindow()"| W["Window & Sidebar"]
    W -->|"Tab / Section / Group"| E["ElementsLoader.Load"]
    E -->|"AttachC = 'Cat/Key'"| C["GG.Configs + AttachedConfig"]
    E -->|"Flag = 'UniqueFlag'"| CM["ConfigManager (Root .json)"]
    E -->|"EN / TH1 / loc:"| LOC["Creator Live Localization"]
    E -->|"Indicator = 'Name'"| IND["Indicator HUD (ArrayList)"]
    L -->|"Watermark"| WM["Developer & Record HUD"]
```

---

## Quick Start

### 1. Required Global Environment (`GG`)

`Wind.lua` reads shared settings and state from `GG` (`getgenv()` / `_G` / `shared`):

```lua
local GG = (getgenv and getgenv()) or _G or shared;
GG.GG = GG;
GG.LoaderSettings = GG.LoaderSettings or {
    BadNetwork = false,
    AllowCache = true,
};
GG.Configs = GG.Configs or {};
```

### 2. Initializing Window & Tabs

```lua
local Windy = loadstring(readfile("Wind.lua"))()(); -- or via GG.LoadWithVersion(...)()()

local Window = Windy:CreateWindow({
    Title = "TTJY Studio",
    Author = { en = "Prototype v" .. Windy.Version, th = "ต้นแบบ v" .. Windy.Version },
    Icon = "sparkles",
    Folder = "TTJY_Showcase",
    Size = UDim2.new(0, 620, 0, 480),
    Theme = "Dark",
    NewElements = true,
    Topbar = {
        Height = 52,
        ButtonsType = "Mac", -- "Default" or "Mac"
    },
    User = {
        Enabled = true,
        Anonymous = false,
    },
    ToggleKey = Enum.KeyCode.RightControl,
});

local MainTab = Window:Tab({
    EN = "Main",
    TH1 = "หน้าหลัก",
    Icon = "home",
    ShowTabTitle = true,
});

Window:SelectTab(1);
Windy.FinishLoad();
```

---

## Native `AttachC` & `GG.Configs` Binding

Any stateful component (`Toggle`, `Slider`, `Dropdown`, `Keybind`, `Input`, `Colorpicker`) accepts **`AttachC = "Path/Key"`** (or arbitrary depth `"Book1/Ch1/AutoHammer"`):

1. **Initial Value Seed:** Reads `GG.Configs.Path.Key` (or `AttachedConfig["Path/Key"]`) automatically when omitted.
2. **Live Two-Way Sync:** Any UI change, `:Set(...)`, or `LoadConfig()` updates both `GG.Configs` and `AttachedConfig`, while still executing your custom `Callback` if provided.
3. **Auto Bindable Persistence:** Bindable toggles with `AttachC` automatically bind `PathName` and sync keys with `GG.BindConfigs`.

```lua
GG.Configs.AutoFarm = {
    Enabled = true,
    WalkSpeed = 50,
    TargetMode = "Nearest",
};

MainTab:Toggle({
    EN = "Auto Farm",
    TH1 = "ฟาร์มอัตโนมัติ",
    AttachC = "AutoFarm/Enabled",
    Indicator = "AutoFarm",
    Bindable = "F",
    Flag = "AutoFarm_Enabled",
});

-- Picks up Default = 50 automatically from GG.Configs.AutoFarm.WalkSpeed
MainTab:Slider({
    EN = "WalkSpeed",
    Value = { Min = 16, Max = 200 },
    AttachC = "AutoFarm/WalkSpeed",
    Flag = "AutoFarm_WalkSpeed",
});
```

### Legacy Dynamic Builders

All `Internal.lua` builders live natively on `Windy` (`Library`) and preserve live `EN`/`TH1` switching:

- `Windy:SetAttachRoot(customTable)` — override default `GG.Configs` root table
- `Windy:AttachConfig(key, rootPath)` — resolve/cache nested config value
- `Windy:CreateComponent(tab, dataArray, basePath)` — batch-build elements from table descriptors (`Path`, `Global`, `RECall` dropdown refresh buttons)
- `Windy:CreateGroupComponent(tab, sectionsArray, basePath)` — batch-build boxed sections + nested items
- `Windy:CreateDynamic(window, tabsTable, packData)` — create tabs + populate components dynamically from `packData.Tabs`

---

## Native Root `.json` Config System

Windy eliminates boilerplate `writefile`/`readfile` button scripts by handling serialization directly inside native controls.

> [!IMPORTANT]
> **Unique `Flag` Enforcement:** Pass `Flag = "UniqueName"` to persist a component, or `Flag = nil` to exclude it. If two active components share the same `Flag`, Windy triggers a `Duplicate Flag` warning notification.

### Declarative Config Controls (Zero Callback Code)

```lua
-- Typing updates Window.ConfigFileName automatically ("default" -> "default.json" in workspace root)
-- Subpaths such as "TTJYStudio/Preset" auto-create the folder when "/" is present
SettingsTab:Input({
    EN = "Config Name",
    TH1 = "ชื่อไฟล์คอนฟิก",
    Value = "default",
    IsConfigName = true,
    Flag = nil,
});

SettingsTab:Toggle({
    EN = "Save & Load Bindable Keys",
    TH1 = "บันทึกและโหลดปุ่มลัด",
    Value = true,
    IsSaveBindableToggle = true,
    Flag = nil,
});

local ConfigGroup = SettingsTab:Group();
ConfigGroup:Button({
    EN = "Save Config",
    TH1 = "บันทึกคอนฟิก",
    Icon = "save",
    Color = "Green",
    IsConfigSave = true, -- Optional override: Path = "TTJYStudio/CustomName", Silent = true
    Flag = nil,
});
ConfigGroup:Button({
    EN = "Load Config",
    TH1 = "โหลดคอนฟิก",
    Icon = "upload",
    Color = "Blue",
    IsConfigLoad = true,
    Flag = nil,
});
```

Supported Config Parsers: `Toggle` (including `Bindable` key when `SaveBindableKeys` is enabled), `Slider`, `Dropdown`, `Input`, `Keybind`, `Colorpicker`, and `Viewport` (`Zoom` & `AutoRotate`).

---

## Live Localization (No Re-Execution)

Switch languages at runtime using `Windy:SetLanguage("th")` or `Windy:ToggleLanguage("en", "th")`. Every existing `Window` author, `Tab`, `Section`, `SidebarSection`, and element updates immediately.

Windy supports **3 localization formats** simultaneously:

1. **Inline `Internal.lua` Fields (`EN` / `EN2` / `TH1` / `TH2`):**
   ```lua
   Tab:Toggle({
       EN = "Auto Parry",
       EN2 = "Automatic parry timing",
       TH1 = "ป้องกันอัตโนมัติ",
       TH2 = "กดป้องกันตามจังหวะอัตโนมัติ",
   });
   ```
2. **Locale Maps (`Title = { en = ..., th = ... }`, `Desc = { en = ..., th = ... }`):**
   ```lua
   Windy:CreateWindow({
       Title = "TTJY Studio",
       Author = { en = "Prototype", th = "ต้นแบบ" },
   });
   ```
3. **Keyed Dictionary (`"loc:<key>"`):**
   ```lua
   Windy:Localization({
       Enabled = true,
       Prefix = "loc:",
       DefaultLanguage = "en",
       Translations = {
           en = { welcome = "Welcome" },
           th = { welcome = "ยินดีต้อนรับ" },
       },
   });
   Tab:Paragraph({ Title = "loc:welcome" });
   ```

> [!TIP]
> Calling `Windy:SetLanguage(lang)` also automatically updates `LoaderSettings.ThaiLanguage = (lang == "th")` and triggers listeners registered via `Windy:OnLanguageChange(cb)`.

---

## Components Reference

<details>
<summary><b>Click to expand all 15 element types & configuration snippets</b></summary>

### Controls & Input Elements

```lua
-- Button (Standard, Colored, Config Save/Load, Lockable)
Tab:Button({
    Title = "Run Action",
    Desc = "Optional description",
    Icon = "play",
    IconAlign = "Left", -- "Left" | "Right"
    Justify = "Center", -- "Between" | "Center"
    Color = "Green",    -- "Red" | "Orange" | "Green" | "Blue" | "White" | "Grey" | Color3 | Gradient
    Locked = false,
    Flag = nil,
    Callback = function() end,
});

-- Toggle / Checkbox (2-step Bindable UX, ++ Global Bind, Indicator HUD, AttachC)
Tab:Toggle({
    Title = "Kill Aura",
    Type = "Toggle",       -- "Toggle" | "Checkbox"
    Icon = "swords",
    Value = false,
    Bindable = "R",        -- key name, "+" (bindable unset), or "++" (GlobalBinds)
    BindToGlobal = nil,    -- key name in Windy.GlobalBinds
    Indicator = "KillAura",
    AttachC = "Combat/KillAura",
    Flag = "KillAura",
    Callback = function(state) end,
});

-- Slider
Tab:Slider({
    Title = "WalkSpeed",
    Value = { Min = 16, Max = 200, Default = 32 },
    Step = 1,
    IsTextbox = true,
    IsTooltip = true,
    Flag = "WalkSpeed",
    Callback = function(val) end,
});

-- Keybind
Tab:Keybind({
    Title = "Trigger Key",
    Value = "G",
    CanChange = true,
    Flag = "TriggerKey",
    Callback = function(keyName) end,
});

-- Input / Textarea
Tab:Input({
    Title = "Notes",
    Type = "Textarea", -- "Input" | "Textarea"
    InputIcon = "pencil",
    Placeholder = "Write here...",
    Value = "",
    ClearTextOnFocus = false,
    Flag = "Notes",
    Callback = function(text) end,
});
```

### Pickers & Rich Display

```lua
-- Dropdown (Single, Multi, Searchable, Dividers, Locked Items, Menu Mode)
Tab:Dropdown({
    Title = "Target Mode",
    SearchBarEnabled = true,
    Multi = false,
    AllowNone = false,
    Values = {
        { Title = "Nearest", Desc = "Closest entity", Icon = "crosshair" },
        { Type = "Divider" },
        { Title = "Boss Only", Icon = "crown", Locked = false },
    },
    Value = "Nearest",
    Flag = "TargetMode",
    Callback = function(selected) end,
});

-- Colorpicker (RGB + Hex + HSV + Optional Alpha)
Tab:Colorpicker({
    Title = "Overlay Color",
    Default = Color3.fromHex("#0091ff"),
    Transparency = 0.25, -- omit for solid-only picker
    Flag = "OverlayColor",
    Callback = function(color, alpha) end,
});

-- Paragraph (with optional Icon, Thumbnail & embedded Buttons)
Tab:Paragraph({
    Title = "Info Card",
    Desc = "Formatted rich text description.",
    Image = "TTJYStudio",
    ImageSize = 36,
    Buttons = {
        { Title = "Action", Icon = "sparkles", Callback = function() end },
    },
});

-- Syntax-Highlighted Luau Code Block
local codeBlock = Tab:Code({
    Title = "Example.lua",
    Code = "print('Hello Windy!')",
    OnCopy = function() end,
});
codeBlock:SetCode("return true");

-- Image & 3D Viewport
Tab:Image({ Image = "rbxassetid://8992230677", AspectRatio = "16:9", Radius = 12 });

local part = Instance.new("Part");
local vp = Tab:Viewport({
    Title = "3D Preview",
    Object = part,
    Height = 190,
    AutoRotate = true,
    MinZoom = 0.5,
    MaxZoom = 2.5,
    Flag = "PreviewViewport",
});
```

### Layout & Grouping

```lua
local sec = Tab:Section({ Title = "Group", Icon = "box", Box = true, Opened = true });
local row = sec:Group(); -- Horizontal split layout with automatic Space/Divider sizing
row:Button({ Title = "A", Justify = "Center" });
row:Divider();
row:Space({ Columns = 1 });
row:Button({ Title = "B", Justify = "Center" });

Tab:Space();
Tab:Divider();
```

</details>

---

## Developer & Combat HUDs

### 1. Cheat-Style Module ArrayList (`Indicator`)
Pass `Indicator = "Display Name"` on any `Toggle`. Active modules render sorted **longest-to-shortest**, with live keybind pills updated automatically when rebound or loaded via config:
- `Windy:SetIndicatorEnabled(bool)`
- `Windy:SetIndicatorPosition("TopRight" | "TopLeft" | "BottomRight" | "BottomLeft")`

### 2. Draggable Developer Watermark & Record Mode
Displays studio label, live **FPS**, **Ping**, **Roblox Username** (masked automatically when Record Mode is enabled), and **Clock**, with a top/bottom-flipping accent bar depending on screen position:
- `Windy:SetWatermarkEnabled(bool)`
- `Windy:SetWatermarkRecordMode(bool)` (pairs cleanly with `Window.User:SetAnonymous(bool)`)
- `Windy:SetWatermarkPosition("TopLeft" | "TopRight" | "BottomLeft" | "BottomRight")`
- `Windy:SetWatermarkTitle(text)`

### 3. Floating Topbar (`OpenButton`)
When minimized on mobile or desktop:
- **Left (`Drag`):** Drag the pill anywhere on screen.
- **Middle (`OpenButton`):** Restores the window directly to the most recent tab.
- **Right (`Chevron`):** Opens a localized dropdown listing every tab (with active checkmark & lock badges) to jump directly into any tab.

---

## Built-In Themes (15)

| Dark Themes | Vibrant & Specialty | Light Theme |
| :--- | :--- | :--- |
| `Dark`, `Midnight`, `Monokai Pro` | `Crimson`, `Rose`, `Red`, `Plant`, `Emerald`, `Indigo`, `Sky`, `Violet`, `Amber`, `Cotton Candy`, `Rainbow` | `Light` *(macOS Slate/White palette + `#007AFF` accents)* |

Custom themes can be registered anytime via `Windy:AddTheme({ Name = "...", ... })` and gradients built with `Windy:Gradient({ ["0"] = { Color = ..., Transparency = 0 }, ["100"] = { ... } }, { Rotation = 90 })`.

---

## API Reference

<details>
<summary><b>Library (`Windy`) Methods</b></summary>

| Method | Description |
| :--- | :--- |
| `Windy:CreateWindow(cfg)` | Creates main window (`Window` singleton) |
| `Windy.FinishLoad()` | Marks initial load complete to enable animations |
| `Windy:AddTheme(themeData)` / `Windy:SetTheme(name)` | Register or apply theme live |
| `Windy:GetThemes()` / `Windy:GetCurrentTheme()` / `Windy:OnThemeChange(cb)` | Theme inspection & change callback |
| `Windy:Localization(cfg)` / `Windy:AddLanguage(code, map)` | Configure or merge `loc:` dictionaries |
| `Windy:SetLanguage(code)` / `Windy:ToggleLanguage(a, b)` | Switch active language live (`"en"` ↔ `"th"`) |
| `Windy:GetLanguage()` / `Windy:GetLanguages()` / `Windy:OnLanguageChange(cb)` | Language inspection & listener registration |
| `Windy:SaveConfig(name)` / `Windy:LoadConfig(name)` / `Windy:DeleteConfig(name)` | Direct root `.json` or subpath file persistence |
| `Windy:SetSaveBindableKeys(bool)` | Include/exclude Toggle & Keybind bindings on Save/Load |
| `Windy:SetAttachRoot(tbl)` / `Windy:AttachConfig(key, root)` | Configure `AttachC` backing table (defaults to `GG.Configs`) |
| `Windy:CreateDynamic(win, tabs, data)` / `Windy:CreateComponent(...)` / `Windy:CreateGroupComponent(...)` | Data-driven dynamic tab & section construction |
| `Windy:Notify(cfg)` / `Windy:SetNotificationLower(bool)` | Toast notifications with optional progress bar |
| `Windy:Popup(cfg)` | Standalone modal popup card |
| `Windy:ToggleAcrylic(bool)` | Toggle world DepthOfField blur behind window |
| `Windy:SetFont(fontAsset)` | Change global font face across all objects |
| `Windy:SetIndicatorEnabled(bool)` / `Windy:SetIndicatorPosition(pos)` | Control active module ArrayList HUD |
| `Windy:CreateWatermark(cfg)` / `Windy:SetWatermarkEnabled(bool)` / `SetWatermarkPosition` / `SetWatermarkTitle` / `SetWatermarkRecordMode` | Control draggable developer watermark HUD |

</details>

<details>
<summary><b>Window Methods</b></summary>

| Method | Description |
| :--- | :--- |
| `Window:Tab(cfg)` / `Window:Section(cfg)` / `Window:Divider()` | Create sidebar tabs, collapsible indented tree sections, and dividers |
| `Window:SelectTab(index)` | Switch active tab programmatically |
| `Window:Tag(cfg)` | Add solid or gradient pill tags to topbar |
| `Window:Dialog(cfg)` | Show blocking modal dialog with action buttons |
| `Window:Open()` / `Window:Close()` / `Window:Toggle()` / `Window:Destroy()` | Window visibility & lifecycle control |
| `Window:OnOpen(cb)` / `Window:OnClose(cb)` / `Window:OnDestroy(cb)` | Window lifecycle hooks |
| `Window:SetTitle(str)` / `Window:SetAuthor(str)` / `Window:SetToggleKey(key)` | Update header metadata and toggle keybind |
| `Window:SetUIScale(scale)` / `Window:GetUIScale()` / `Window:ToggleFullscreen()` / `Window:SetToTheCenter()` | Scaling & window geometry controls |
| `Window:ToggleTransparency(bool)` / `Window:SetBackgroundTransparency(n)` / `Window:SetBackgroundImage(img)` | Surface transparency & background media controls |
| `Window:LockAll()` / `Window:UnlockAll()` / `Window:GetLocked()` / `Window:GetUnlocked()` | Batch-control element lock state across window (or per `Tab`) |
| `Window:SetConfigName(str)` / `Window:SaveConfig(name)` / `Window:LoadConfig(name)` / `Window:DeleteConfig(name)` / `Window:SetSaveBindableKeys(bool)` | Window-scoped config controls |
| `Window:SetLanguage(code)` | Convenience alias for `Windy:SetLanguage(code)` |
| `Window:EditOpenButton(cfg)` / `Window:CreateTopbarButton(...)` / `Window:DisableTopbarButtons(names)` | Customize floating pill and topbar chrome |

</details>
