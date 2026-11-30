local GUI_NAME = "ScriptMenuHubPro"
local CONFIG_URL    = "https://raw.githubusercontent.com/daykits/roblox-scripts/refs/heads/main/scripts.json"
local CONFIG_REFRESH = 60 -- giây, 0 = tắt auto-refresh

-- Xoá instance cũ nếu chạy lại
for _, obj in ipairs(game.CoreGui:GetChildren()) do
    if obj.Name == GUI_NAME then obj:Destroy() end
end

local FALLBACK = {
    { name = "topi hub",  desc = "Auto farm, ESP, teleport", icon = "swords", color = {102,126,234}, url = "https://raw.githubusercontent.com/daykits/roblox-scripts/refs/heads/main/daykitstopi.lua" },
    { name = "moon prime",desc = "Combat, aimbot, visuals",  icon = "zap",    color = {240,147,251}, url = "https://raw.githubusercontent.com/daykits/baneno-hub-bf/refs/heads/main/moon-prime.lua" },
}

-- ============================================================
-- FETCH JSON
-- ============================================================
local HttpService = game:GetService("HttpService")

local function toColor(t)
    if type(t) ~= "table" then return Color3.fromRGB(235, 40, 40) end
    return Color3.fromRGB(tonumber(t[1]) or 235, tonumber(t[2]) or 40, tonumber(t[3]) or 40)
end

local function parseJSON(raw)
    local ok, data = pcall(function() return HttpService:JSONDecode(raw) end)
    if not ok or type(data) ~= "table" then return nil end
    local list = data.scripts or data
    if type(list) ~= "table" then return nil end

    local out, meta = {}, { version = data.version or "?", updated = data.updated or "?" }
    for _, s in ipairs(list) do
        if type(s) == "table" and s.name and s.url then
            table.insert(out, {
                name  = tostring(s.name),
                desc  = tostring(s.desc or ""),
                icon  = tostring(s.icon or "settings"),
                color = toColor(s.color),
                url   = tostring(s.url),
            })
        end
    end
    return #out > 0 and out or nil, meta
end

local function fetchScripts()
    local ok, raw = pcall(function() return game:HttpGet(CONFIG_URL, true) end)
    if not ok or not raw or raw == "" then return nil end
    return parseJSON(raw)
end

-- ============================================================
-- TẠO HUB
-- ============================================================
local Hub = NightZ.CreateWindow({
    Title    = "SCRIPT HUB",
    SubTitle = "Z  T O N G  H O P",
    Owner    = "daykits",
    Version  = "v2.0.0",
    About    = "Hub tổng hợp script — fetch danh sách từ GitHub.\nThêm/sửa script chỉ cần sửa file JSON.",
    Discord  = "discord.gg/daykits",
    Website  = "github.com/daykits",
    Subscription = {
        Plan    = "Owner",
        Status  = "ACTIVE",
        Started = os.time() - 86400 * 10,
        Expires = os.time() + 86400 * 355,
    },
})

-- ============================================================
-- HÀM CHẠY SCRIPT + TRẠNG THÁI
-- ============================================================
local running = false

local function makeRunButton(Tab, Info)
    local statusLabel = nil

    Tab.AddButton({
        Name  = "▶  Chạy " .. Info.name,
        Desc  = "Tải và execute script từ URL",
        Callback = function()
            if running then
                Hub:Notify({ Title = "Đang bận", Content = "Một script khác đang chạy, đợi chút...", Time = 3 })
                return
            end
            running = true
            Hub:Notify({ Title = "🚀 Đang chạy", Content = Info.name, Time = 3 })

            task.spawn(function()
                local ok, err = pcall(function()
                    local src = game:HttpGet(Info.url)
                    local fn, compileErr = loadstring(src)
                    if not fn then error("loadstring: " .. tostring(compileErr)) end
                    fn()
                end)
                running = false
                if ok then
                    Hub:Notify({ Title = "✅ Đã chạy", Content = Info.name, Time = 4 })
                    if statusLabel then statusLabel.Text = "Trạng thái: đã chạy ✓" end
                else
                    Hub:Notify({ Title = "❌ Lỗi", Content = tostring(err):sub(1, 100), Time = 6 })
                    warn("[Hub] " .. Info.name .. ": " .. tostring(err))
                    if statusLabel then statusLabel.Text = "Trạng thái: lỗi ✕" end
                end
            end)
        end,
    })

    Tab.AddButton({
        Name  = "🔄  Tải lại URL",
        Desc  = "Reload danh sách từ JSON",
        Callback = function() Hub:Reload and Hub:Reload() end,
    })

    Tab.AddLabel("URL:")
    Tab.AddLabel(Info.url)

    statusLabel = Tab.AddLabel("Trạng thái: chưa chạy")
end

-- ============================================================
-- BUILD TAB TỪ DANH SÁCH
-- ============================================================
local builtTabs = {}
local lastScripts = nil

local function buildTabs(list)
    -- Xoá tab cũ
    for _, t in ipairs(builtTabs) do
        if t.Page and t.Page.Parent then t.Page:Destroy() end
    end
    builtTabs = {}

    for _, info in ipairs(list) do
        local Tab = Hub:AddTab({
            Name = info.name,
            Desc = info.desc,
            Icon = info.icon,
        })

        -- Đổi màu icon/tile theo màu JSON nếu bạn muốn
        -- (NightZ dùng Accent toàn cục; muốn riêng từng tab thì custom thêm)
        makeRunButton(Tab, info)
        table.insert(builtTabs, Tab)
    end

    -- Tab Settings (theme)
    local Set = Hub:AddTab({ Name = "settings", Desc = "Giao diện & thiết bị", Icon = "settings" })
    Set.AddButton({
        Name = "Máy mạnh (3D car)",
        Desc = "Bật siêu xe 3D",
        Callback = function() Hub:SetDevice("Strong") end,
    })
    Set.AddButton({
        Name = "Máy yếu (banner)",
        Desc = "Tắt xe, dùng banner nhẹ",
        Callback = function() Hub:SetDevice("Weak") end,
    })
    Set.AddButton({
        Name = "🔄  Tải lại danh sách",
        Desc = "Fetch JSON mới nhất",
        Callback = function() Hub:Reload and Hub:Reload() end,
    })

    -- Tab About đã có sẵn trong NightZ (nút About)
end

-- ============================================================
-- RELOAD (gọi được từ nút trong tab)
-- ============================================================
Hub.Reload = function(showMsg)
    if showMsg ~= false then
        Hub:Notify({ Title = "🔄 Đang tải", Content = "Fetch JSON...", Time = 3 })
    end
    task.spawn(function()
        local list, meta = fetchScripts()
        if list then
            lastScripts = list
            buildTabs(list)
            Hub:Notify({ Title = "✅ Đã tải", Content = #list .. " script (v" .. (meta.version or "?") .. ")", Time = 4 })
        else
            if not lastScripts then
                lastScripts = FALLBACK
                buildTabs(FALLBACK)
            end
            Hub:Notify({ Title = "⚠ Lỗi HTTP", Content = "Dùng danh sách fallback", Time = 4 })
        end
    end)
end

-- ============================================================
-- KHỞI CHẠY
-- ============================================================
buildTabs(FALLBACK)   -- hiển thị ngay
Hub:Reload(true)      -- rồi fetch thật

-- Auto refresh
if CONFIG_REFRESH > 0 then
    task.spawn(function()
        while Hub.Gui and Hub.Gui.Parent do
            task.wait(CONFIG_REFRESH)
            if Hub.Gui and Hub.Gui.Parent then
                task.spawn(function()
                    local list = fetchScripts()
                    if list then
                        lastScripts = list
                        buildTabs(list)
                    end
                end)
            end
        end
    end)
end

Hub:Notify({ Title = "NIGHTZ HUB", Content = "RightCtrl để ẩn/hiện · Settings để chỉnh", Time = 5 })
