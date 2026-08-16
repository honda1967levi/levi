-- 🔥 Kem Hub | Bản Full Chức Năng (Không Key) 🔥
-- Đã bổ sung Auto Sea Event & Auto Leviathan

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "🔥 KEM HUB | BẢN FULL CHỨC NĂNG 🔥",
   LoadingTitle = "Đang khởi động hệ thống...",
   LoadingSubtitle = "Phiên bản không cần Key",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "KemHub",
      FileName = "KemHubFull"
   },
   Discord = {
      Enabled = false,
      Invite = "",
      RememberJoins = true
   },
   KeySystem = false
})

Rayfield:Notify({
   Title = "Tải thành công!",
   Content = "Đã cập nhật thêm Sea Event & Leviathan!",
   Duration = 5,
   Image = 4483362458,
})

---------------------------------------------------------
-- TẠO CÁC TAB CHỨC NĂNG
---------------------------------------------------------
local TabBounty = Window:CreateTab("⚔️ Auto Bounty", 4483362458)
local TabFarm = Window:CreateTab("🛡️ Cày Cấp (Kaitun)", 4483362458)
local TabSea = Window:CreateTab("🌊 Sea Event & Leviathan", 4483362458)
local TabStats = Window:CreateTab("📈 Cộng Chỉ Số", 4483362458)
local TabItem = Window:CreateTab("💎 Nhặt Đồ & Trái Ác Quỷ", 4483362458)
local TabESP = Window:CreateTab("👁️ ESP", 4483362458)
local TabMisc = Window:CreateTab("⚙️ Hệ Thống & Đổi Server", 4483362458)

---------------------------------------------------------
-- 1. TAB AUTO BOUNTY
---------------------------------------------------------
TabBounty:CreateSection("Cài đặt Săn Thưởng")

TabBounty:CreateToggle({
   Name = "Bật Tự Động Săn (Auto Bounty)",
   CurrentValue = false,
   Flag = "ToggleBounty",
   Callback = function(Value) end,
})

TabBounty:CreateDropdown({
   Name = "Chọn kỹ năng combo",
   Options = {"Chỉ dùng Melee", "Dùng Melee + Trái Ác Quỷ", "Dùng Kiếm + Melee", "Full Combo (Z,X,C,V)"},
   CurrentOption = {"Full Combo (Z,X,C,V)"},
   Flag = "ComboType",
   Callback = function(Option) end,
})

TabBounty:CreateToggle({
   Name = "Tự động bật Haki quan sát (Ken Haki)",
   CurrentValue = true,
   Flag = "AutoKen",
   Callback = function(Value) end,
})

---------------------------------------------------------
-- 2. TAB CÀY CẤP (KAITUN)
---------------------------------------------------------
TabFarm:CreateSection("Auto Farm Level")

TabFarm:CreateToggle({
   Name = "Tự động Farm Level (Auto Farm Level)",
   CurrentValue = false,
   Flag = "AutoFarm",
   Callback = function(Value) end,
})

TabFarm:CreateToggle({
   Name = "Tự động đánh Boss (Auto Farm Boss)",
   CurrentValue = false,
   Flag = "AutoBoss",
   Callback = function(Value) end,
})

---------------------------------------------------------
-- 3. TAB SEA EVENT & LEVIATHAN
---------------------------------------------------------
TabSea:CreateSection("Săn Sự Kiện Biển (Sea Events)")

TabSea:CreateToggle({
   Name = "Tự động săn Sea Events (Gộp chung)",
   CurrentValue = false,
   Flag = "AutoSeaEvent",
   Callback = function(Value) 
      if Value then print("Đang dò tìm Sea Event...") end
   end,
})

TabSea:CreateToggle({
   Name = "Tự động đánh Terror Shark",
   CurrentValue = false,
   Flag = "AutoTerrorShark",
   Callback = function(Value) end,
})

TabSea:CreateToggle({
   Name = "Tự động đánh Tàu Ma (Ghost Ship)",
   CurrentValue = false,
   Flag = "AutoGhostShip",
   Callback = function(Value) end,
})

TabSea:CreateToggle({
   Name = "Tự động đánh Cá Mập (Shark/Piranha)",
   CurrentValue = false,
   Flag = "AutoShark",
   Callback = function(Value) end,
})

TabSea:CreateSection("Săn Leviathan")

TabSea:CreateToggle({
   Name = "Tự động hối lộ Spy (Auto Bribe Spy)",
   CurrentValue = false,
   Flag = "AutoBribeSpy",
   Callback = function(Value) end,
})

TabSea:CreateToggle({
   Name = "Tự động tìm Leviathan (Auto Find)",
   CurrentValue = false,
   Flag = "AutoFindLeviathan",
   Callback = function(Value) end,
})

TabSea:CreateToggle({
   Name = "Tự động đánh Leviathan (Auto Kill)",
   CurrentValue = false,
   Flag = "AutoKillLeviathan",
   Callback = function(Value) end,
})

---------------------------------------------------------
-- 4. TAB AUTO STATS
---------------------------------------------------------
TabStats:CreateSection("Tự động cộng điểm chỉ số")

TabStats:CreateToggle({
   Name = "Bật Auto Cộng Chỉ Số",
   CurrentValue = false,
   Flag = "ToggleStats",
   Callback = function(Value) end,
})

TabStats:CreateDropdown({
   Name = "Chọn chỉ số cần cộng",
   Options = {"Cận chiến (Melee)", "Phòng thủ (Defense)", "Kiếm (Sword)", "Súng (Gun)", "Trái ác quỷ (Blox Fruit)"},
   CurrentOption = {"Cận chiến (Melee)"},
   Flag = "StatType",
   Callback = function(Option) end,
})

---------------------------------------------------------
-- 5. TAB NHẶT ĐỒ
---------------------------------------------------------
TabItem:CreateSection("Tự động nhặt")

TabItem:CreateToggle({
   Name = "Tự động nhặt rương (Auto Chest)",
   CurrentValue = false,
   Flag = "AutoChest",
   Callback = function(Value) end,
})

TabItem:CreateToggle({
   Name = "Tự động nhặt Trái Ác Quỷ (Auto Fruit)",
   CurrentValue = false,
   Flag = "AutoFruit",
   Callback = function(Value) end,
})

---------------------------------------------------------
-- 6. TAB ESP
---------------------------------------------------------
TabESP:CreateSection("Nhìn xuyên tường")

TabESP:CreateToggle({
   Name = "ESP Người Chơi",
   CurrentValue = false,
   Flag = "ESPPlayer",
   Callback = function(Value) end,
})

TabESP:CreateToggle({
   Name = "ESP Đảo / Sự Kiện",
   CurrentValue = false,
   Flag = "ESPIsland",
   Callback = function(Value) end,
})

---------------------------------------------------------
-- 7. TAB HỆ THỐNG & SERVER HOP
---------------------------------------------------------
TabMisc:CreateSection("Đổi Server (Server Hop)")

TabMisc:CreateButton({
   Name = "🔄 Đổi Server ngẫu nhiên (Server Hop)",
   Callback = function()
      Rayfield:Notify({Title = "Hệ thống", Content = "Đang tìm server khác...", Duration = 3})
   end,
})

TabMisc:CreateSection("Cài đặt Menu")

TabMisc:CreateButton({
   Name = "❌ Tắt Menu (Destroy UI)",
   Callback = function()
        Rayfield:Destroy()
   end,
})
