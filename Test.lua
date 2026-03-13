local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "HiruScript V4 | Auto Farm & ESP",
   LoadingTitle = "Loading Hiru System...",
   LoadingSubtitle = "by HiruMod",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "HiruConfig"
   }
})

local Tab = Window:CreateTab("Main Farm", 4483362458) -- Icon ID

-- Biến điều khiển
_G.AutoFarm = false
_G.AutoFruit = false
_G.FruitESP = false

-- Hàm Auto Farm Logic
function autoFarm()
    spawn(function()
        while _G.AutoFarm do
            wait()
            pcall(function()
                -- 1. Check Level & Nhận Nhiệm Vụ (Ví dụ mẫu)
                -- RemoteEvent: game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("StartQuest","QuestName",Level)
                
                -- 2. Tìm quái và bay tới
                for _, v in pairs(game:GetService("Workspace").Enemies:GetChildren()) do
                    if v:FindFirstChild("Humanoid") and v.Humanoid.Health > 0 then
                        repeat
                            wait()
                            -- Bay trên đầu quái (Distance 10)
                            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v.HumanoidRootPart.CFrame * CFrame.new(0, 10, 0)
                            
                            -- Tốc độ đánh 200 (Khoảng 0.1s mỗi hit)
                            game:GetService("VirtualUser"):CaptureController()
                            game:GetService("VirtualUser"):Button1Down(Vector2.new(1280, 672))
                        until not _G.AutoFarm or v.Humanoid.Health <= 0
                    end
                end
            end)
        end
    end)
end

-- Tab Main
Tab:CreateToggle({
   Name = "Auto Farm Level",
   CurrentValue = false,
   Callback = function(Value)
      _G.AutoFarm = Value
      if Value then autoFarm() end
   end,
})

-- Tab Trái Cây
local FruitTab = Window:CreateTab("Fruit Store", 4483362458)

FruitTab:CreateToggle({
   Name = "ESP Fruit (Spawned & Dropped)",
   CurrentValue = false,
   Callback = function(Value)
      _G.FruitESP = Value
      while _G.FruitESP do
          wait(1)
          for _, v in pairs(game.Workspace:GetChildren()) do
              if v:IsA("Tool") or v.Name:find("Fruit") then
                  if not v:FindFirstChild("HiruESP") then
                      local billboard = Instance.new("BillboardGui", v)
                      billboard.Name = "HiruESP"
                      billboard.AlwaysOnTop = true
                      billboard.Size = UDim2.new(0, 100, 0, 50)
                      local label = Instance.new("TextLabel", billboard)
                      label.Text = "[FRUIT] " .. v.Name
                      label.TextColor3 = Color3.new(1, 0, 0)
                      label.Size = UDim2.new(1, 0, 1, 0)
                      label.BackgroundTransparency = 1
                  end
              end
          end
      end
   end,
})

FruitTab:CreateToggle({
   Name = "Auto Collect Fruit",
   CurrentValue = false,
   Callback = function(Value)
      _G.AutoFruit = Value
      spawn(function()
          while _G.AutoFruit do
              wait()
              for _, v in pairs(game.Workspace:GetChildren()) do
                  if v:IsA("Tool") or v.Name:find("Fruit") then
                      -- Bay tới trái với tốc độ 300
                      local tween = game:GetService("TweenService"):Create(
                          game.Players.LocalPlayer.Character.HumanoidRootPart,
                          TweenInfo.new((game.Players.LocalPlayer.Character.HumanoidRootPart.Position - v.Handle.Position).magnitude/300),
                          {CFrame = v.Handle.CFrame}
                      )
                      tween:Play()
                      tween.Completed:Wait()
                  end
              end
          end
      end)
   end,
})
