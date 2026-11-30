-- ============================================================
-- HUB TỔNG HỢP — chỉ gọi API NightZ, KHÔNG sửa NightZ
-- Yêu cầu: file NightZ gốc đã load trước (hoặc dán ở trên)
-- ============================================================

-- Nếu NightZ chưa load, load nó trước:
if not NightZ then
    loadstring(game:HttpGet("https://raw.githubusercontent.com/daykits/luoiqua/refs/heads/main/UI-NIGHT-Z.lua"))()
end

-- ============================================================
-- 1. TẠO WINDOW (gọi API có sẵn)
-- ============================================================
local Hub = NightZ.CreateWindow({
    Title    = "SCRIPT HUB",
    SubTitle = "Z  T O N G  H O P",
    Owner    = "daykits",
    Version  = "v2.0.0",
    About    = "Hub tổng hợp script",
    Discord  = "discord.gg/daykits",
    Website  = "github.com/daykits",
    Subscription = {
        Plan = "Owner", Status = "ACTIVE",
        Started = os.time() - 86400 * 10,
        Expires = os.time() + 86400 * 355,
    },
})

-- ============================================================
-- 2. DANH SÁCH SCRIPT (hardcode hoặc HTTP GET JSON)
-- ============================================================
local SCRIPT_LIST = {
    {
        name = "topi hub",
        desc = "Auto farm, ESP, teleport",
        icon = "swords",   -- key có sẵn trong NightZSettings.Icons
        url  = "https://raw.githubusercontent.com/daykits/roblox-scripts/refs/heads/main/daykitstopi.lua",
    },
    {
        name = "moon prime",
        desc = "Combat, aimbot, visuals",
        icon = "zap",
        url  = "https://raw.githubusercontent.com/daykits/baneno-hub-bf/refs/heads/main/moon-prime.lua",
    },
    {
        name = "banana",
        desc = "Fruit farm, raid",
        icon = "crown",
        url  = "https://raw.githubusercontent.com/daykits/roblox-scripts/refs/heads/main/daykits_banana.lua",
    },
    {
        name = "winnex hub",
        desc = "Sea events, race v4",
        icon = "globe",
        url  = "https://raw.githubusercontent.com/daykits/luoiqua/refs/heads/main/winnex_hub",
    },
    {
        name = "bacon hub",
        desc = "Auto quest, daily rewards",
        icon = "tag",
        url  = "https://raw.githubusercontent.com/daykits/baneno-hub-bf/refs/heads/main/bacon.hub",
    },
    {
        name = "night hop",
        desc = "Boss hop, auto hop",
        icon = "eye",
        url  = "https://raw.githubusercontent.com/daykits/roblox-scripts/refs/heads/main/hopboss.lua",
    },
}

-- ============================================================
-- 3. HÀM CHẠY SCRIPT
-- ============================================================
local running = false

local function runScript(Info, StatusLabel)
    if running then
        Hub:Notify({ Title = "Đang bận", Content = "Đợi script khác chạy xong...", Time = 3 })
        return
    end
    running = true

    Hub:Notify({ Title = "🚀 Đang chạy", Content = Info.name, Time = 3 })
    if StatusLabel then StatusLabel.Text = "Trạng thái: đang chạy..." end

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
            if StatusLabel then StatusLabel.Text = "Trạng thái: đã chạy ✓" end
        else
            Hub:Notify({ Title = "❌ Lỗi", Content = tostring(err):sub(1, 90), Time = 6 })
            warn("[Hub] " .. Info.name .. ": " .. tostring(err))
            if StatusLabel then StatusLabel.Text = "Trạng thái: lỗi ✕" end
        end
    end)
end

-- ============================================================
-- 4. TẠO TAB CHO MỖI SCRIPT
-- ============================================================
for _, Info in ipairs(SCRIPT_LIST) do
    -- Tạo tab (dùng AddTab có sẵn)
    local Tab = Hub:AddTab({
        Name = Info.name,
        Desc = Info.desc,
        Icon = Info.icon,
    })

    -- Nút chạy chính
    Tab:AddButton({
        Name = "▶  Chạy " .. Info.name,
        Desc = "Tải và execute script từ URL",
        Callback = function()
            runScript(Info, statusLabel)
        end,
    })

    -- Nút reload raw (tải lại và chạy lại)
    Tab:AddButton({
        Name = "🔄  Tải lại & chạy",
        Desc = "Bỏ qua cache, fetch URL mới",
        Callback = function()
            runScript(Info, statusLabel)
        end,
    })

    -- Hiển thị URL
    Tab:AddLabel("URL: " .. Info.url)

    -- Hiển thị trạng thái (lưu reference để update)
    local statusLabel = Tab:AddLabel("Trạng thái: chưa chạy")
end

-- ============================================================
-- 5. TAB SETTINGS (tuỳ chọn)
-- ============================================================
local Settings = Hub:AddTab({
    Name = "settings",
    Desc = "Thiết bị & giao diện",
    Icon = "settings",
})

Settings:AddButton({
    Name = "Máy mạnh (3D car)",
    Desc = "Bật siêu xe 3D",
    Callback = function() Hub:SetDevice("Strong") end,
})
Settings:AddButton({
    Name = "Máy yếu (banner)",
    Desc = "Tắt xe, dùng banner nhẹ",
    Callback = function() Hub:SetDevice("Weak") end,
})

Hub:Notify({ Title = "NIGHTZ HUB", Content = "Đã load " .. #SCRIPT_LIST .. " script", Time = 5 })
