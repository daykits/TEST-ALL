-- JVC Hub Script List UI (Lua / Roblox Executor)
-- Nhấn thẻ = tải raw link + chạy luôn (loadstring)
-- Có nút Copy script trên từng thẻ
--by deepseek

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

-- ===== DANH SÁCH SCRIPT =====
local scripts = {
    { name = "topi hub",       desc = "Auto farm, ESP, teleport",      icon = "🌐", url = "https://raw.githubusercontent.com/daykits/roblox-scripts/refs/heads/main/daykitstopi.lua" },
    { name = "moon prime",     desc = "Combat, aimbot, visuals",       icon = "🌐", url = "https://raw.githubusercontent.com/daykits/baneno-hub-bf/refs/heads/main/moon-prime.lua" },
    { name = "banana",         desc = "Fruit farm, raid",              icon = "🌐", url = "https://raw.githubusercontent.com/daykits/roblox-scripts/refs/heads/main/daykits_banana.lua" },
    { name = "winnex hub",     desc = "Sea events, race v4",           icon = "🌐", url = "https://raw.githubusercontent.com/daykits/luoiqua/refs/heads/main/winnex_hub" },
    { name = "noen teddy",     desc = "50 bug",                        icon = "🌐", url = "https://raw.githubusercontent.com/daykits/baneno-hub-bf/refs/heads/main/teddy-noen.lua" },
    { name = "rjs hub",        desc = "auto levi",                     icon = "🌐", url = "https://raw.githubusercontent.com/daykits/daykits-website/refs/heads/main/rjs-levi.lua" },
    { name = "ngu hub",        desc = "nhu cc",                        icon = "🌐", url = "https://raw.githubusercontent.com/daykits/luoiqua/refs/heads/main/cachub.lua" },
    { name = "YIN hub",        desc = "menu tma",                      icon = "🌐", url = "https://raw.githubusercontent.com/daykits/deosua/refs/heads/main/yin-hub.lua" },
    { name = "kasumi hub",     desc = "realkid crack",                 icon = "🌐", url = "https://raw.githubusercontent.com/daykits/deosua/refs/heads/main/kasumihub.lua" },
    { name = "chilli hub",     desc = "support 5 game",                icon = "🌐", url = "https://raw.githubusercontent.com/daykits/deosua/refs/heads/main/chilli.lua" },
    { name = "t rex hub",      desc = "KAITUN",                        icon = "🌐", url = "https://raw.githubusercontent.com/daykits/deosua/refs/heads/main/trex-kaitun.lua" },
    { name = "VAPE HUB",       desc = "AUTO BOUNTY",                   icon = "🌐", url = "https://raw.githubusercontent.com/daykits/roblox-scripts/refs/heads/main/auto_bounty_BF.lua" },
    { name = "redz hub",       desc = "menu redz",                     icon = "🌐", url = "https://raw.githubusercontent.com/daykits/TEST-ALL/refs/heads/main/redz.lua" },
    { name = "lociuos hub",    desc = "menu find fruit",               icon = "🌐", url = "https://raw.githubusercontent.com/daykits/daykits-website/refs/heads/main/locious-findfruit.lua" },
    { name = "night find ",    desc = "find fruit cuc ba",             icon = "🌐", url = "https://raw.githubusercontent.com/daykits/deosua/refs/heads/main/night-findfruit.lua" },
    { name = "realkid hop",    desc = "menu hop",                      icon = "🌐", url = "https://raw.githubusercontent.com/daykits/daykits-website/refs/heads/main/realkid-hop.lua" },
    { name = "teddy hop",      desc = "hop crack",                     icon = "🌐", url = "https://raw.githubusercontent.com/daykits/deosua/refs/heads/main/teddy-hop.lua" },
    { name = "teddy hub",      desc = "crack teddy",                   icon = "🌐", url = "https://raw.githubusercontent.com/daykits/deosua/refs/heads/main/tedy-deobf.lua" },
    { name = "daykits hub",    desc = "auto bounty",                   icon = "🌐", url = "https://raw.githubusercontent.com/daykits/deosua/refs/heads/main/gravity-autobounty.lua" },
    { name = "DEOBT hub",      desc = "MENU REDZ BNN",                 icon = "🌐", url = "https://raw.githubusercontent.com/daykits/daykits-website/refs/heads/main/deobt-hub.lua" },
    { name = "shin hub",       desc = "menu doc la",                   icon = "🌐", url = "https://raw.githubusercontent.com/daykits/baneno-hub-bf/refs/heads/main/shin-hub.lua" },
    { name = "KAITUN V4",      desc = "AUTO UP V4",                    icon = "🌐", url = "https://raw.githubusercontent.com/daykits/TEST-ALL/refs/heads/main/test-kaitunV4.lua" },
    { name = "NIGHT hub Z",    desc = "menu night",                    icon = "🌐", url = "https://raw.githubusercontent.com/daykits/baneno-hub-bf/refs/heads/main/nighthub.lua" },
    { name = "moon hub V2",    desc = "menu moon v2",                  icon = "🌐", url = "https://raw.githubusercontent.com/daykits/baneno-hub-bf/refs/heads/main/moon-primeV2.lua" },
    { name = "quantum hub",    desc = "premium nokey",                 icon = "🌐", url = "https://raw.githubusercontent.com/daykits/luoiqua/refs/heads/main/quantum-premium.lua" },
    { name = "zen hub",        desc = "gen z",                         icon = "🌐", url = "https://raw.githubusercontent.com/daykits/daykits-website/refs/heads/main/zen-hub.lua" },
    { name = "daykits kaitun", desc = "KAITUN LEVER,AUTO CDK",         icon = "🌐", url = "https://raw.githubusercontent.com/daykits/baneno-hub-bf/refs/heads/main/daykits-kaitun.lua" },
    { name = "bacon hub",      desc = "Auto quest, daily rewards",     icon = "🌐", url = "https://raw.githubusercontent.com/daykits/baneno-hub-bf/refs/heads/main/bacon.hub" },
    { name = "daykits hop",    desc = "Boss hop, auto hop",            icon = "🌐", url = "https://raw.githubusercontent.com/daykits/TEST-ALL/refs/heads/main/sua-file-loi.lua" },
}

-- ===== XÓA UI CŨ =====
local old = CoreGui:FindFirstChild("JVCHubUI")
if old then old:Destroy() end

-- ===== GUI =====
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "JVCHubUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = CoreGui

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 620, 0, 460)
Main.Position = UDim2.new(0.5, -310, 0.5, -230)
Main.BackgroundColor3 = Color3.fromRGB(15, 17, 23)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = ScreenGui
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 14)

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(42, 47, 61)
MainStroke.Thickness = 1
MainStroke.Parent = Main

-- Header
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 56)
Header.BackgroundTransparency = 1
Header.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -100, 0, 56)
Title.Position = UDim2.new(0, 20, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "JVC Hub Scripts"
Title.TextColor3 = Color3.fromRGB(110, 231, 183)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 20
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 32, 0, 32)
CloseBtn.Position = UDim2.new(1, -42, 0, 12)
CloseBtn.BackgroundColor3 = Color3.fromRGB(35, 39, 51)
CloseBtn.Text = "×"
CloseBtn.TextColor3 = Color3.fromRGB(200, 205, 215)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 20
CloseBtn.Parent = Header
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 8)

local HeaderLine = Instance.new("Frame")
HeaderLine.Size = UDim2.new(1, -40, 0, 1)
HeaderLine.Position = UDim2.new(0, 20, 0, 56)
HeaderLine.BackgroundColor3 = Color3.fromRGB(42, 47, 61)
HeaderLine.BorderSizePixel = 0
HeaderLine.Parent = Main

-- Scroll
local Scroll = Instance.new("ScrollingFrame")
Scroll.Size = UDim2.new(1, -40, 1, -80)
Scroll.Position = UDim2.new(0, 20, 0, 68)
Scroll.BackgroundTransparency = 1
Scroll.BorderSizePixel = 0
Scroll.ScrollBarThickness = 5
Scroll.ScrollBarImageColor3 = Color3.fromRGB(59, 130, 246)
Scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
Scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
Scroll.Parent = Main

local ListLayout = Instance.new("UIListLayout")
ListLayout.Padding = UDim.new(0, 10)
ListLayout.SortOrder = Enum.SortOrder.LayoutOrder
ListLayout.Parent = Scroll

-- ===== TOAST =====
local Toast = Instance.new("TextLabel")
Toast.Size = UDim2.new(0, 320, 0, 40)
Toast.Position = UDim2.new(0.5, -160, 1, -70)
Toast.BackgroundColor3 = Color3.fromRGB(31, 41, 55)
Toast.Text = ""
Toast.TextColor3 = Color3.fromRGB(241, 245, 249)
Toast.Font = Enum.Font.GothamMedium
Toast.TextSize = 13
Toast.Visible = false
Toast.ZIndex = 50
Toast.Parent = ScreenGui
Instance.new("UICorner", Toast).CornerRadius = UDim.new(0, 10)

local toastToken = 0
local function showToast(msg)
    toastToken = toastToken + 1
    local myToken = toastToken
    Toast.Text = msg
    Toast.Visible = true
    task.delay(2.5, function()
        if toastToken == myToken then Toast.Visible = false end
    end)
end

-- ===== TẢI + CHẠY SCRIPT TỪ RAW LINK =====
local function fetchScript(url)
    local ok, res = pcall(function()
        return game:HttpGet(url, true)
    end)
    if ok and type(res) == "string" and #res > 0 then
        return res
    end
    return nil, ok and "Nội dung rỗng" or tostring(res)
end

local function runScript(url, name)
    showToast("Đang tải " .. name .. "...")
    local code, err = fetchScript(url)
    if not code then
        showToast("❌ Lỗi tải " .. name .. ": " .. tostring(err))
        return
    end
    local fn, compileErr = loadstring(code)
    if not fn then
        showToast("❌ Lỗi compile " .. name .. ": " .. tostring(compileErr))
        return
    end
    local ok, runErr = pcall(fn)
    if ok then
        showToast("✅ Đã chạy " .. name)
    else
        showToast("❌ Lỗi khi chạy " .. name .. ": " .. tostring(runErr))
    end
end

-- ===== MODAL XEM CODE (tùy chọn) =====
local Modal = Instance.new("Frame")
Modal.Size = UDim2.new(0, 560, 0, 420)
Modal.Position = UDim2.new(0.5, -280, 0.5, -210)
Modal.BackgroundColor3 = Color3.fromRGB(20, 22, 31)
Modal.BorderSizePixel = 0
Modal.Visible = false
Modal.Active = true
Modal.Draggable = true
Modal.ZIndex = 10
Modal.Parent = ScreenGui
Instance.new("UICorner", Modal).CornerRadius = UDim.new(0, 14)
local ModalStroke = Instance.new("UIStroke")
ModalStroke.Color = Color3.fromRGB(42, 47, 61)
ModalStroke.Thickness = 1
ModalStroke.Parent = Modal

local ModalTitle = Instance.new("TextLabel")
ModalTitle.Size = UDim2.new(1, -100, 0, 46)
ModalTitle.Position = UDim2.new(0, 18, 0, 0)
ModalTitle.BackgroundTransparency = 1
ModalTitle.Text = "Script"
ModalTitle.TextColor3 = Color3.fromRGB(241, 245, 249)
ModalTitle.Font = Enum.Font.GothamBold
ModalTitle.TextSize = 16
ModalTitle.TextXAlignment = Enum.TextXAlignment.Left
ModalTitle.ZIndex = 11
ModalTitle.Parent = Modal

local ModalClose = Instance.new("TextButton")
ModalClose.Size = UDim2.new(0, 30, 0, 30)
ModalClose.Position = UDim2.new(1, -40, 0, 10)
ModalClose.BackgroundColor3 = Color3.fromRGB(35, 39, 51)
ModalClose.Text = "×"
ModalClose.TextColor3 = Color3.fromRGB(200, 205, 215)
ModalClose.Font = Enum.Font.GothamBold
ModalClose.TextSize = 20
ModalClose.ZIndex = 11
ModalClose.Parent = Modal
Instance.new("UICorner", ModalClose).CornerRadius = UDim.new(0, 8)

local ModalLine = Instance.new("Frame")
ModalLine.Size = UDim2.new(1, -36, 0, 1)
ModalLine.Position = UDim2.new(0, 18, 0, 46)
ModalLine.BackgroundColor3 = Color3.fromRGB(42, 47, 61)
ModalLine.BorderSizePixel = 0
ModalLine.ZIndex = 11
ModalLine.Parent = Modal

local ScriptBox = Instance.new("ScrollingFrame")
ScriptBox.Size = UDim2.new(1, -36, 1, -120)
ScriptBox.Position = UDim2.new(0, 18, 0, 56)
ScriptBox.BackgroundColor3 = Color3.fromRGB(11, 13, 19)
ScriptBox.BorderSizePixel = 0
ScriptBox.ScrollBarThickness = 5
ScriptBox.ScrollBarImageColor3 = Color3.fromRGB(59, 130, 246)
ScriptBox.ZIndex = 11
ScriptBox.Parent = Modal
Instance.new("UICorner", ScriptBox).CornerRadius = UDim.new(0, 10)

local ScriptText = Instance.new("TextLabel")
ScriptText.Size = UDim2.new(1, -20, 0, 0)
ScriptText.Position = UDim2.new(0, 10, 0, 10)
ScriptText.BackgroundTransparency = 1
ScriptText.Text = ""
ScriptText.TextColor3 = Color3.fromRGB(201, 209, 224)
ScriptText.Font = Enum.Font.Code
ScriptText.TextSize = 13
ScriptText.TextXAlignment = Enum.TextXAlignment.Left
ScriptText.TextYAlignment = Enum.TextYAlignment.Top
ScriptText.TextWrapped = true
ScriptText.AutomaticSize = Enum.AutomaticSize.Y
ScriptText.ZIndex = 12
ScriptText.Parent = ScriptBox

local CopyBtn = Instance.new("TextButton")
CopyBtn.Size = UDim2.new(0, 130, 0, 34)
CopyBtn.Position = UDim2.new(1, -150, 1, -44)
CopyBtn.BackgroundColor3 = Color3.fromRGB(59, 130, 246)
CopyBtn.Text = "Copy script"
CopyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CopyBtn.Font = Enum.Font.GothamBold
CopyBtn.TextSize = 13
CopyBtn.ZIndex = 11
CopyBtn.Parent = Modal
Instance.new("UICorner", CopyBtn).CornerRadius = UDim.new(0, 8)

local RunBtn = Instance.new("TextButton")
RunBtn.Size = UDim2.new(0, 90, 0, 34)
RunBtn.Position = UDim2.new(1, -250, 1, -44)
RunBtn.BackgroundColor3 = Color3.fromRGB(34, 197, 94)
RunBtn.Text = "Chạy"
RunBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
RunBtn.Font = Enum.Font.GothamBold
RunBtn.TextSize = 13
RunBtn.ZIndex = 11
RunBtn.Parent = Modal
Instance.new("UICorner", RunBtn).CornerRadius = UDim.new(0, 8)

local CloseBtn2 = Instance.new("TextButton")
CloseBtn2.Size = UDim2.new(0, 90, 0, 34)
CloseBtn2.Position = UDim2.new(1, -350, 1, -44)
CloseBtn2.BackgroundColor3 = Color3.fromRGB(35, 39, 51)
CloseBtn2.Text = "Đóng"
CloseBtn2.TextColor3 = Color3.fromRGB(201, 209, 224)
CloseBtn2.Font = Enum.Font.GothamBold
CloseBtn2.TextSize = 13
CloseBtn2.ZIndex = 11
CloseBtn2.Parent = Modal
Instance.new("UICorner", CloseBtn2).CornerRadius = UDim.new(0, 8)

local currentCode = ""
local currentUrl = ""
local currentName = ""

local function closeModal()
    Modal.Visible = false
    currentCode = ""
end

local function openPreview(s)
    ModalTitle.Text = s.name
    ScriptText.Text = "Đang tải..."
    ScriptBox.CanvasPosition = Vector2.new(0, 0)
    currentCode = ""
    currentUrl = s.url
    currentName = s.name
    Modal.Visible = true
    task.spawn(function()
        local code, err = fetchScript(s.url)
        if code then
            currentCode = code
            ScriptText.Text = code
        else
            ScriptText.Text = "❌ Không thể tải:\n" .. tostring(err)
        end
    end)
end

-- ===== TẠO CARD =====
for i, s in ipairs(scripts) do
    local Card = Instance.new("Frame")
    Card.Name = "Card_" .. i
    Card.Size = UDim2.new(1, -10, 0, 62)
    Card.BackgroundColor3 = Color3.fromRGB(26, 29, 39)
    Card.BorderSizePixel = 0
    Card.Parent = Scroll
    Instance.new("UICorner", Card).CornerRadius = UDim.new(0, 10)

    local CardStroke = Instance.new("UIStroke")
    CardStroke.Color = Color3.fromRGB(42, 47, 61)
    CardStroke.Thickness = 1
    CardStroke.Parent = Card

    local Icon = Instance.new("TextLabel")
    Icon.Size = UDim2.new(0, 32, 0, 32)
    Icon.Position = UDim2.new(0, 14, 0.5, -16)
    Icon.BackgroundTransparency = 1
    Icon.Text = s.icon
    Icon.TextSize = 20
    Icon.Font = Enum.Font.GothamBold
    Icon.Parent = Card

    local Name = Instance.new("TextLabel")
    Name.Size = UDim2.new(1, -170, 0, 20)
    Name.Position = UDim2.new(0, 52, 0, 10)
    Name.BackgroundTransparency = 1
    Name.Text = s.name
    Name.TextColor3 = Color3.fromRGB(241, 245, 249)
    Name.Font = Enum.Font.GothamBold
    Name.TextSize = 14
    Name.TextXAlignment = Enum.TextXAlignment.Left
    Name.Parent = Card

    local Desc = Instance.new("TextLabel")
    Desc.Size = UDim2.new(1, -170, 0, 18)
    Desc.Position = UDim2.new(0, 52, 0, 30)
    Desc.BackgroundTransparency = 1
    Desc.Text = s.desc
    Desc.TextColor3 = Color3.fromRGB(139, 147, 167)
    Desc.Font = Enum.Font.Gotham
    Desc.TextSize = 12
    Desc.TextXAlignment = Enum.TextXAlignment.Left
    Desc.Parent = Card

    -- Nút Chạy (tải raw + loadstring)
    local RunButton = Instance.new("TextButton")
    RunButton.Size = UDim2.new(0, 64, 0, 28)
    RunButton.Position = UDim2.new(1, -140, 0.5, -14)
    RunButton.BackgroundColor3 = Color3.fromRGB(34, 197, 94)
    RunButton.Text = "Chạy"
    RunButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    RunButton.Font = Enum.Font.GothamBold
    RunButton.TextSize = 12
    RunButton.Parent = Card
    Instance.new("UICorner", RunButton).CornerRadius = UDim.new(0, 6)

    -- Nút Copy
    local CopyButton = Instance.new("TextButton")
    CopyButton.Size = UDim2.new(0, 64, 0, 28)
    CopyButton.Position = UDim2.new(1, -70, 0.5, -14)
    CopyButton.BackgroundColor3 = Color3.fromRGB(59, 130, 246)
    CopyButton.Text = "Copy"
    CopyButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    CopyButton.Font = Enum.Font.GothamBold
    CopyButton.TextSize = 12
    CopyButton.Parent = Card
    Instance.new("UICorner", CopyButton).CornerRadius = UDim.new(0, 6)

    -- Hover card
    Card.MouseEnter:Connect(function()
        CardStroke.Color = Color3.fromRGB(59, 130, 246)
        Card.BackgroundColor3 = Color3.fromRGB(32, 36, 48)
    end)
    Card.MouseLeave:Connect(function()
        CardStroke.Color = Color3.fromRGB(42, 47, 61)
        Card.BackgroundColor3 = Color3.fromRGB(26, 29, 39)
    end)

    -- Nhấn vào thân card = xem code
    local CardClick = Instance.new("TextButton")
    CardClick.Size = UDim2.new(1, -140, 1, 0)
    CardClick.BackgroundTransparency = 1
    CardClick.Text = ""
    CardClick.Parent = Card
    CardClick.MouseButton1Click:Connect(function()
        openPreview(s)
    end)

    -- Nút Chạy: tải raw + chạy luôn
    RunButton.MouseButton1Click:Connect(function()
        task.spawn(function()
            runScript(s.url, s.name)
        end)
    end)

    -- Nút Copy: tải raw + copy clipboard
    CopyButton.MouseButton1Click:Connect(function()
        task.spawn(function()
            showToast("Đang tải " .. s.name .. " để copy...")
            local code, err = fetchScript(s.url)
            if not code then
                showToast("❌ Lỗi tải: " .. tostring(err))
                return
            end
            local ok = pcall(function()
                setclipboard(code)
            end)
            if ok then
                showToast("✅ Đã copy " .. s.name)
            else
                showToast("❌ Executor không hỗ trợ setclipboard")
            end
        end)
    end)
end

-- ===== EVENTS MODAL =====
CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

ModalClose.MouseButton1Click:Connect(closeModal)
CloseBtn2.MouseButton1Click:Connect(closeModal)

RunBtn.MouseButton1Click:Connect(function()
    if currentCode == "" then
        showToast("Chưa có code để chạy")
        return
    end
    local fn, compileErr = loadstring(currentCode)
    if not fn then
        showToast("❌ Lỗi compile: " .. tostring(compileErr))
        return
    end
    local ok, runErr = pcall(fn)
    if ok then
        showToast("✅ Đã chạy " .. currentName)
    else
        showToast("❌ Lỗi chạy: " .. tostring(runErr))
    end
end)

CopyBtn.MouseButton1Click:Connect(function()
    if currentCode == "" then
        showToast("Chưa có code để copy")
        return
    end
    local ok = pcall(function()
        setclipboard(currentCode)
    end)
    if ok then
        showToast("✅ Đã copy " .. currentName)
    else
        showToast("❌ Executor không hỗ trợ setclipboard")
    end
end)

-- Phím tắt RightShift
UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        if Modal.Visible then
            closeModal()
        else
            ScreenGui:Destroy()
        end
    end
end)

showToast("JVC Hub đã sẵn sàng ✓")
