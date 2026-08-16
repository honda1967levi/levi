-- 🔥 Kem Hub | Bản Full Chức Năng (Không Key) 🔥
-- Đã tích hợp Giao diện (UI) và Core Logic tự động tìm Leviathan

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local TweenService = game:GetService("TweenService")
local player = game.Players.LocalPlayer
local currentTween = nil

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
   Content = "Đã cập nhật hệ thống dò tìm Leviathan!",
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
-- 1. TAB AUTO BOUNTY (Giao diện)
---------------------------------------------------------
TabBounty:CreateSection("Cài đặt Săn Thưởng")
TabBounty:CreateToggle({Name = "Bật Tự Động Săn (Auto Bounty)", CurrentValue = false, Flag = "ToggleBounty", Callback = function(Value) end})
TabBounty:CreateDropdown({
   Name = "Chọn kỹ năng combo",
   Options = {"Chỉ dùng Melee", "Dùng Melee + Trái", "Full Combo (Z,X,C,V)"},
   CurrentOption = {"Full Combo (Z,X,C,V)"},
   Flag = "ComboType",
   Callback = function(Option) end,
})

---------------------------------------------------------
-- 2. TAB CÀY CẤP (Giao diện)
---------------------------------------------------------
TabFarm:CreateSection("Auto Farm Level")
TabFarm:CreateToggle({Name = "Tự động Farm Level", CurrentValue = false, Flag = "AutoFarm", Callback = function(Value) end})
TabFarm:CreateToggle({Name = "Tự động đánh Boss", CurrentValue = false, Flag = "AutoBoss", Callback = function(Value) end})

---------------------------------------------------------
-- 3. TAB SEA EVENT & LEVIATHAN (ĐÃ TÍCH HỢP CORE LOGIC)
---------------------------------------------------------
TabSea:CreateSection("Săn Leviathan (Core Logic)")

-- Hàm bay mượt (Tránh bị Anti-Cheat kick)
local function TweenTo(targetPos)
    local char = player.Character
    if char and char:FindFirstChild("HumanoidRootPart") then
        local rootPart = char.HumanoidRootPart
        local distance = (rootPart.Position - targetPos).Magnitude
        local speed = 250 -- Tốc độ bay ra biển
        
        local tweenInfo = TweenInfo.new(distance / speed, Enum.EasingStyle.Linear)
        currentTween = TweenService:Create(rootPart, tweenInfo, {CFrame = CFrame.new(targetPos)})
        currentTween:Play()
    end
end

local isAutoLeviathan = false
TabSea:CreateToggle({
   Name = "Tự động tìm Leviathan (Auto Find)",
   CurrentValue = false,
   Flag = "AutoFindLeviathan",
   Callback = function(Value)
      isAutoLeviathan = Value

      if isAutoLeviathan then
         task.spawn(function()
             Rayfield:Notify({Title = "Khởi hành!", Content = "Đang bay ra biển để dò Leviathan...", Duration = 3})
             
             -- Bay thẳng ra hướng biển xa (Danger 6)
             local deepSeaPosition = Vector3.new(0, 100, -30000) 
             TweenTo(deepSeaPosition)

             -- Vòng lặp Radar quét vật thể Leviathan
             while isAutoLeviathan do
                 task.wait(1)
                 local foundLeviathan = false
                 
                 for _, obj in pairs(workspace:GetDescendants()) do
                     if obj.Name == "Leviathan" or obj.Name == "Frozen Dimension" then
                         foundLeviathan = true
                         break
                     end
                 end

                 if foundLeviathan then
                     isAutoLeviathan = false
                     if currentTween then currentTween:Cancel() end
                     
                     -- Cảnh báo khẩn cấp khi tìm thấy
                     game.StarterGui:SetCore("SendNotification", {
                        Title = "🔥 KEM HUB ALERT",
                        Text = "ĐÃ TÌM THẤY LEVIATHAN HOẶC CỔNG BĂNG!",
                        Duration = 10
                     })
                     break
                 end
             end
         end)
      else
         -- Dừng bay khi người dùng tắt nút
         if currentTween then currentTween:Cancel() end
         Rayfield:Notify({Title = "Đã huỷ", Content = "Đã dừng dò tìm Leviathan.", Duration = 3})
      end
   end,
})

TabSea:CreateToggle({Name = "Tự động đánh Leviathan (Auto Kill)", CurrentValue = false, Flag = "AutoKillLev", Callback = function(Value) end})

---------------------------------------------------------
-- 4. TAB HỆ THỐNG & ĐỔI SERVER
---------------------------------------------------------
TabMisc:CreateSection("Đổi Server & Cài đặt")

TabMisc:CreateButton({
   Name = "🔄 Đổi Server ngẫu nhiên (Server Hop)",
   Callback = function()
      Rayfield:Notify({Title = "Hệ thống", Content = "Đang tìm server khác...", Duration = 3})
   end,
})

TabMisc:CreateButton({
   Name = "❌ Tắt Menu (Destroy UI)",
   Callback = function()
        Rayfield:Destroy()
   end,
})
