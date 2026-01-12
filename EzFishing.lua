local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local lp = Players.LocalPlayer

-- 1. MINIMALIST HACKER INTERFACE
local screenGui = Instance.new("ScreenGui", lp.PlayerGui)
screenGui.Name = "TransactionGhostV35"

local main = Instance.new("Frame", screenGui)
main.Size = UDim2.new(0, 280, 0, 150)
main.Position = UDim2.new(0.4, 0, 0.4, 0)
main.BackgroundColor3 = Color3.fromRGB(15, 0, 30) -- Purple Stealth Mode
main.Draggable = true
main.Active = true

local status = Instance.new("TextLabel", main)
status.Size = UDim2.new(1, 0, 0, 60)
status.Text = "LOG: STANDBY\n[SELECT FISH IN INV]"
status.TextColor3 = Color3.new(1, 1, 1)
status.BackgroundTransparency = 1
status.Font = Enum.Font.Code
status.TextSize = 14

local btnGhost = Instance.new("TextButton", main)
btnGhost.Size = UDim2.new(0, 240, 0, 50)
btnGhost.Position = UDim2.new(0, 20, 0, 80)
btnGhost.Text = "EXECUTE GHOST SELL"
btnGhost.BackgroundColor3 = Color3.fromRGB(60, 0, 120)
btnGhost.TextColor3 = Color3.new(1, 1, 1)
btnGhost.Font = Enum.Font.Code

local targetObj = nil

-- 2. PACKET SNIFFER
game:GetService("UserInputService").InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        local objects = lp.PlayerGui:GetGuiObjectsAtPosition(input.Position.X, input.Position.Y)
        for _, obj in pairs(objects) do
            if not obj:IsDescendantOf(main) and (obj:IsA("Frame") or obj:IsA("ImageLabel")) then
                targetObj = obj
                status.Text = "SNIFFED: " .. obj.Name
                break
            end
        end
    end
end)

-- 3. THE GHOST ENGINE (RACE CONDITION ATTACK)
btnGhost.MouseButton1Click:Connect(function()
    if not targetObj then return end
    
    status.Text = "LOG: STARTING RACE CONDITION..."
    local sellRemote = ReplicatedStorage:FindFirstChild("CreateRewardInfoEvent", true) or 
                       ReplicatedStorage:FindFirstChild("SellItem", true)

    -- Kita gunakan 'task.spawn' untuk mengirim paket secara paralel tanpa delay
    for i = 1, 100 do
        task.spawn(function()
            if sellRemote then
                -- Mengirim sinyal jual berkali-kali secara simultan
                -- Mencoba memicu 'double-spend' di server
                sellRemote:FireServer(targetObj.Name, true)
            end
        end)
    end
    
    status.Text = "LOG: 100 PACKETS SENT\nCHECK BALANCE!"
end)