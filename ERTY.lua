repeat task.wait() until game:IsLoaded()

local Players = game:GetService("Players")
local VirtualUser = game:GetService("VirtualUser")
local StarterGui = game:GetService("StarterGui")

local LocalPlayer = Players.LocalPlayer

pcall(function()
    StarterGui:SetCore("SendNotification", {
        Title = "CYOTIC Script",
        Text = "Sleep For UGC | Loaded Successfully!",
        Duration = 5
    })
end)

LocalPlayer.Idled:Connect(function()
    VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
    task.wait(1)
    VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
end)

local function getCoins()
    local coins = {}
    for _, v in ipairs(workspace:GetDescendants()) do
        if v:IsA("BasePart") and (v:FindFirstChild("TouchTransmitter") or v.Name:lower():find("coin") or v.Name:lower():find("zz")) then
            table.insert(coins, v)
        end
    end
    return coins
end

task.spawn(function()
    while task.wait(0.3) do
        local char = LocalPlayer.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        
        if hrp then
            local coinList = getCoins()
            for _, coin in ipairs(coinList) do
                if coin and coin.Parent and hrp then
                    hrp.CFrame = coin.CFrame
                    task.wait(0.08)
                end
            end
        end
    end
end)
