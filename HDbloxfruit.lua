-- 🔥 Kem Hub | Bản Full - Auto Farm Leviathan 🔥

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local TweenService = game:GetService("TweenService")
local VirtualUser = game:GetService("VirtualUser")
local player = game.Players.LocalPlayer
local currentTween = nil

local Window = Rayfield:CreateWindow({
   Name = "🔥 KEM HUB | BẢN FULL CHỨC NĂNG 🔥",
   LoadingTitle = "Đang khởi động hệ thống...",
   LoadingSubtitle = "Auto Farm Leviathan",
   ConfigurationSaving = { Enabled = false },
   KeySystem = false
})

Rayfield:Notify({
   Title = "Tải thành công!",
   Content = "Đã kích hoạt Core Auto Farm Leviathan!",
   Duration = 5,
   Image = 4483362458,
})

---------------------------------------------------------
-- CÁC HÀM LOGIC CƠ BẢN (CORE LOGIC)
---------------------------------------------------------

-- 1. Hàm bay mượt (Tween)
local function TweenTo(targetPos)
    local char = player.Character
    if char and char:FindFirstChild("HumanoidRootPart") then
        local rootPart = char.HumanoidRootPart
        local distance = (rootPart.Position - targetPos).Magnitude
        local speed = 250 -- Tốc độ bay
        
        local tweenInfo = TweenInfo.new(distance / speed, Enum.EasingStyle.Linear)
        currentTween = TweenService:Create(rootPart, tweenInfo, {CFrame = CFrame.new(targetPos)})
        currentTween:Play()
    end
end

-- 2. Hàm Tự động Click chuột (Auto Attack)
local function AutoClick()
    VirtualUser:CaptureController()
    VirtualUser:ClickButton1(Vector2.new())
end

-- 3. Hàm Tự động cầm vũ khí (Melee)
local function EquipWeapon()
    local char = player.Character
    if char and not char:FindFirstChildOfClass("Tool") then
        for _, item in pairs(player.Backpack:GetChildren()) do
            -- Ưu tiên cầm Melee (bạn có thể đổi thành "Sword" hoặc "Blox Fruit")
            if item:IsA("Tool") and item.ToolTip == "Melee" then
                char.Humanoid:EquipTool(item)
                break
            end
        end
    end
end

---------------------------------------------------------
-- GIAO DIỆN & TÍNH NĂNG
---------------------------------------------------------
local TabSea = Window:CreateTab("🌊 Leviathan Farm", 4483362458)

TabSea:CreateSection("Auto Leviathan (Tự Động Hoàn Toàn)")

local isAutoLeviathanFarm = false
TabSea:CreateToggle({
   Name = "Bật Auto Farm Leviathan",
   CurrentValue = false,
   Flag = "AutoFarmLev",
   Callback = function(Value)
      isAutoLeviathanFarm = Value

      if isAutoLeviathanFarm then
         Rayfield:Notify({Title = "Khởi động!", Content = "Đang ra khơi săn Leviathan...", Duration = 3})
         
         task.spawn(function()
             while isAutoLeviathanFarm do
                 task.wait(0.1) -- Vòng lặp liên tục
                 
                 local leviathanFound = false
                 local targetPart = nil
                 
                 -- 1. Quét tìm Leviathan trên bản đồ
                 for _, obj in pairs(workspace:GetDescendants()) do
                     if obj.Name == "Leviathan" then
                         leviathanFound = true
                         -- Tìm vị trí Đầu hoặc Thân để đánh
                         if obj:FindFirstChild("Head") then
                             targetPart = obj.Head
                         elseif obj:IsA("BasePart") then
                             targetPart = obj
                         end
                         break
                     end
                 end

                 -- 2. Xử lý hành động
                 if leviathanFound and targetPart then
                     -- HỦY LỆNH BAY RA BIỂN (NẾU CÓ) ĐỂ BAY VÀO ĐÁNH BOSS
                     if currentTween then currentTween:Cancel() end
                     
                     -- Bay lơ lửng trên đầu Leviathan khoảng 20 studs để tránh đòn
                     local attackPos = targetPart.Position + Vector3.new(0, 20, 0)
                     
                     -- Di chuyển nhân vật tới vị trí đánh
                     local char = player.Character
                     if char and char:FindFirstChild("HumanoidRootPart") then
                         char.HumanoidRootPart.CFrame = CFrame.new(attackPos)
                     end
                     
                     -- Cầm vũ khí và liên tục chém
                     EquipWeapon()
                     AutoClick()
                 else
                     -- 3. NẾU KHÔNG CÓ LEVIATHAN -> TIẾP TỤC BAY RA BIỂN ĐỂ TÌM
                     -- Toạ độ vùng Danger 6 (Cần điều chỉnh tuỳ theo vị trí ban đầu của bạn)
                     TweenTo(Vector3.new(0, 100, -30000))
                 end
             end
         end)
      else
         -- Dừng mọi hành động khi tắt
         if currentTween then currentTween:Cancel() end
         Rayfield:Notify({Title = "Đã dừng", Content = "Đã tắt Auto Farm Leviathan.", Duration = 3})
      end
   end,
})

local TabMisc = Window:CreateTab("⚙️ Hệ Thống", 4483362458)
TabMisc:CreateButton({
   Name = "❌ Tắt Menu (Destroy UI)",
   Callback = function()
        Rayfield:Destroy()
   end,
})
