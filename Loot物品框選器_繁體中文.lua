local Workspace = game:GetService("Workspace")

local TARGET_NAME = "Diamond Necklace"
local HIGHLIGHT_NAME = "DiamondNecklaceESP"

local function markObject(obj)
    if not obj:IsA("Model") and not obj:IsA("BasePart") then
        return
    end

    if obj:FindFirstChild(HIGHLIGHT_NAME) then
        return
    end

    local highlight = Instance.new("Highlight")
    highlight.Name = HIGHLIGHT_NAME
    highlight.Adornee = obj
    highlight.FillTransparency = 1
    highlight.OutlineColor = Color3.fromRGB(0, 120, 255)
    highlight.OutlineTransparency = 0
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.Parent = obj
end

local function scan()
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj.Name == TARGET_NAME then
            markObject(obj)
        end
    end
end

scan()

Workspace.DescendantAdded:Connect(function(obj)
    if obj.Name == TARGET_NAME then
        task.wait(0.1)
        markObject(obj)
    end
end)
