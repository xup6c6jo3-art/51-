--[=[
  Loot 物品框選器（繁體中文）
  使用方式：把本檔內容放進你自己的 Roblox 體驗：
  StarterPlayer > StarterPlayerScripts > LocalScript

  需求：Workspace 內有一個名為「Loot」的資料夾，裡面放置物品 Model。
  物品模型的內部名稱維持原本英文；介面會顯示對應的繁體中文名稱。
]=]

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- 避免重複執行時產生多個介面。
local oldGui = playerGui:FindFirstChild("Loot物品框選器")
if oldGui then
    oldGui:Destroy()
end

-- 英文模型名稱 -> 介面顯示的繁體中文名稱
local ITEMS = {
    { "Bicycle", "自行車" },
    { "BigTV", "大型電視" },
    { "Binoculars", "雙筒望遠鏡" },
    { "Camera", "相機" },
    { "Cash", "現金" },
    { "CashBag", "現金袋" },
    { "Computer", "電腦" },
    { "CreditCard", "信用卡" },
    { "DiamondNecklace", "鑽石項鍊" },
    { "Drone", "無人機" },
    { "EspressoMachine", "義式咖啡機" },
    { "EvidenceBag", "證物袋" },
    { "EvidenceJewels", "證物珠寶" },
    { "FabergeEgg", "法貝熱彩蛋" },
    { "Fixed", "固定部件" },
    { "FlatTV", "平面電視" },
    { "GameConsole", "遊戲主機" },
    { "GamingPC", "電競電腦" },
    { "GiftCard100", "100 元禮品卡" },
    { "GiftCard50", "50 元禮品卡" },
    { "GoldBar", "金條" },
    { "Guitar", "吉他" },
    { "HairDryer", "吹風機" },
    { "Handbag", "手提包" },
    { "Headphones", "耳機" },
    { "JewelryBox", "珠寶盒" },
    { "Laptop", "筆記型電腦" },
    { "LuxuryWatch", "精品手錶" },
    { "ManagerKeycard", "經理門禁卡" },
    { "Masterpiece", "名畫傑作" },
    { "Microwave", "微波爐" },
    { "Moped", "輕型機車" },
    { "Painting", "畫作" },
    { "Parts", "零件" },
    { "Perfume", "香水" },
    { "Phone", "手機" },
    { "PoliceBadge", "警徽" },
    { "PoliceRadio", "警用無線電" },
    { "PowerDrill", "電鑽" },
    { "RingBox", "戒指盒" },
    { "RustysJournal", "Rusty 的日記" },
    { "Silverware", "餐具" },
    { "Skateboard", "滑板" },
    { "SmartWatch", "智慧手錶" },
    { "Sneakers", "運動鞋" },
    { "Speaker", "喇叭" },
    { "StandMixer", "桌上型攪拌機" },
    { "Stone", "石頭" },
    { "Sunglasses", "太陽眼鏡" },
    { "TV", "電視" },
    { "Tablet", "平板電腦" },
    { "TaserItem", "電擊器" },
    { "Tire", "輪胎" },
    { "Toolbox", "工具箱" },
    { "Vase", "花瓶" },
    { "VinylRecords", "黑膠唱片" },
    { "Wallet", "錢包" },
    { "Watch", "手錶" },
    { "WaterLilies", "睡蓮" },
    { "WineBottle", "葡萄酒瓶" },
}

local enabledByName = {}
for _, item in ipairs(ITEMS) do
    enabledByName[item[1]] = true
end

local masterEnabled = true
local boxesByModel = {}

-- 建立介面
local gui = Instance.new("ScreenGui")
gui.Name = "Loot物品框選器"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = false
gui.Parent = playerGui

local main = Instance.new("Frame")
main.Name = "主視窗"
main.Size = UDim2.fromOffset(310, 430)
main.Position = UDim2.new(0, 24, 0.28, 0)
main.BackgroundColor3 = Color3.fromRGB(24, 27, 34)
main.BorderSizePixel = 0
main.Parent = gui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 10)
mainCorner.Parent = main

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = Color3.fromRGB(76, 145, 220)
mainStroke.Thickness = 1.4
mainStroke.Parent = main

local title = Instance.new("TextLabel")
title.Name = "標題"
title.Size = UDim2.new(1, -20, 0, 38)
title.Position = UDim2.fromOffset(10, 6)
title.BackgroundTransparency = 1
title.Font = Enum.Font.GothamBold
title.Text = "物品框選器"
title.TextColor3 = Color3.fromRGB(245, 248, 255)
title.TextSize = 19
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = main

local masterButton = Instance.new("TextButton")
masterButton.Name = "總開關"
masterButton.Size = UDim2.new(1, -20, 0, 38)
masterButton.Position = UDim2.fromOffset(10, 48)
masterButton.BackgroundColor3 = Color3.fromRGB(39, 119, 83)
masterButton.BorderSizePixel = 0
masterButton.Font = Enum.Font.GothamBold
masterButton.TextColor3 = Color3.fromRGB(255, 255, 255)
masterButton.TextSize = 14
masterButton.Parent = main

local masterCorner = Instance.new("UICorner")
masterCorner.CornerRadius = UDim.new(0, 7)
masterCorner.Parent = masterButton

local status = Instance.new("TextLabel")
status.Name = "狀態"
status.Size = UDim2.new(1, -20, 0, 25)
status.Position = UDim2.fromOffset(10, 91)
status.BackgroundTransparency = 1
status.Font = Enum.Font.Gotham
status.Text = "正在搜尋 Loot 資料夾…"
status.TextColor3 = Color3.fromRGB(190, 199, 215)
status.TextSize = 12
status.TextXAlignment = Enum.TextXAlignment.Left
status.Parent = main

local list = Instance.new("ScrollingFrame")
list.Name = "物品子項目"
list.Size = UDim2.new(1, -20, 1, -130)
list.Position = UDim2.fromOffset(10, 120)
list.BackgroundColor3 = Color3.fromRGB(17, 20, 26)
list.BorderSizePixel = 0
list.ScrollBarThickness = 5
list.ScrollBarImageColor3 = Color3.fromRGB(100, 132, 170)
list.AutomaticCanvasSize = Enum.AutomaticSize.Y
list.CanvasSize = UDim2.new(0, 0, 0, 0)
list.Parent = main

local listCorner = Instance.new("UICorner")
listCorner.CornerRadius = UDim.new(0, 7)
listCorner.Parent = list

local listPadding = Instance.new("UIPadding")
listPadding.PaddingTop = UDim.new(0, 6)
listPadding.PaddingBottom = UDim.new(0, 6)
listPadding.PaddingLeft = UDim.new(0, 6)
listPadding.PaddingRight = UDim.new(0, 6)
listPadding.Parent = list

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 4)
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = list

local function updateMasterButton()
    if masterEnabled then
        masterButton.Text = "總開關：開啟"
        masterButton.BackgroundColor3 = Color3.fromRGB(39, 119, 83)
    else
        masterButton.Text = "總開關：關閉"
        masterButton.BackgroundColor3 = Color3.fromRGB(135, 62, 62)
    end
end

local function updateItemButton(button, itemName, chineseName)
    if enabledByName[itemName] then
        button.Text = "☑  " .. chineseName
        button.TextColor3 = Color3.fromRGB(235, 244, 255)
        button.BackgroundColor3 = Color3.fromRGB(40, 53, 69)
    else
        button.Text = "□  " .. chineseName
        button.TextColor3 = Color3.fromRGB(151, 160, 174)
        button.BackgroundColor3 = Color3.fromRGB(29, 33, 41)
    end
end

masterButton.MouseButton1Click:Connect(function()
    masterEnabled = not masterEnabled
    updateMasterButton()
end)

for index, item in ipairs(ITEMS) do
    local itemName = item[1]
    local chineseName = item[2]

    local itemButton = Instance.new("TextButton")
    itemButton.Name = itemName .. "開關"
    itemButton.Size = UDim2.new(1, -2, 0, 30)
    itemButton.BackgroundColor3 = Color3.fromRGB(40, 53, 69)
    itemButton.BorderSizePixel = 0
    itemButton.Font = Enum.Font.Gotham
    itemButton.TextSize = 13
    itemButton.TextXAlignment = Enum.TextXAlignment.Left
    itemButton.LayoutOrder = index
    itemButton.Parent = list

    local itemCorner = Instance.new("UICorner")
    itemCorner.CornerRadius = UDim.new(0, 5)
    itemCorner.Parent = itemButton

    updateItemButton(itemButton, itemName, chineseName)

    itemButton.MouseButton1Click:Connect(function()
        enabledByName[itemName] = not enabledByName[itemName]
        updateItemButton(itemButton, itemName, chineseName)
    end)
end

updateMasterButton()

-- 找出 Loot 資料夾；只掃描該資料夾內的物品模型。
local function findLootFolder()
    return Workspace:FindFirstChild("Loot", true)
end

local function removeBox(model)
    local box = boxesByModel[model]
    if box then
        box:Destroy()
        boxesByModel[model] = nil
    end
end

local function clearAllBoxes()
    for model, box in pairs(boxesByModel) do
        if box then
            box:Destroy()
        end
        boxesByModel[model] = nil
    end
end

local function updateBox(model)
    local ok, boundingCFrame, boundingSize = pcall(function()
        return model:GetBoundingBox()
    end)
    if not ok then
        removeBox(model)
        return false
    end

    local adornee = model.PrimaryPart or model:FindFirstChildWhichIsA("BasePart", true)
    if not adornee then
        removeBox(model)
        return false
    end

    local box = boxesByModel[model]
    if not box or not box.Parent then
        box = Instance.new("BoxHandleAdornment")
        box.Name = "物品框線"
        box.Adornee = adornee
        box.Color3 = Color3.fromRGB(70, 190, 255)
        box.Transparency = 0.12
        box.AlwaysOnTop = false -- 不穿透牆壁顯示
        box.ZIndex = 5
        box.Parent = adornee
        boxesByModel[model] = box
    end

    box.Adornee = adornee
    box.Size = boundingSize
    box.CFrame = adornee.CFrame:ToObjectSpace(boundingCFrame)
    return true
end

-- 定期更新，支援遊戲中新增、移除或移動的物品。
task.spawn(function()
    while gui.Parent do
        local lootFolder = findLootFolder()

        if not lootFolder then
            status.Text = "找不到 Loot 資料夾（請確認它位於 Workspace）"
            clearAllBoxes()
        elseif not masterEnabled then
            status.Text = "總開關已關閉"
            clearAllBoxes()
        else
            local seen = {}
            local foundCount = 0

            for _, object in ipairs(lootFolder:GetDescendants()) do
                if object:IsA("Model") and enabledByName[object.Name] then
                    seen[object] = true
                    if updateBox(object) then
                        foundCount += 1
                    end
                end
            end

            for model in pairs(boxesByModel) do
                if not seen[model] or not model:IsDescendantOf(lootFolder) then
                    removeBox(model)
                end
            end

            status.Text = string.format("已框選 %d 個物品模型", foundCount)
        end

        task.wait(0.5)
    end

    clearAllBoxes()
end)
