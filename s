task.wait(3)
local r = game:GetService("ReplicatedStorage")

local dropRemote = nil
for _,v in pairs(r:GetDescendants()) do
    if v:IsA("RemoteFunction") and v.Name:find("CLIENT_DROP_TOOL_REQUEST") then
        dropRemote = v
        print("found: " .. v:GetFullName())
        break
    end
end

local ScreenGui = Instance.new("ScreenGui")
local Frame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local ScrollFrame = Instance.new("ScrollingFrame")
local DupeCountBox = Instance.new("TextBox")
local ExecuteBtn = Instance.new("TextButton")
local CloseBtn = Instance.new("TextButton")
local StatusLabel = Instance.new("TextLabel")
local DupeCountLabel = Instance.new("TextLabel")

local ITEMS = {
    "trophy","trophy DV","festival Fish Trophy2022","hardcore Trophy2023",
    "christmas Event Trophy2022","mushroom Event Trophy2023","trophy RBB",
    "trophy Halloween","trophy PVP","halloween Event Trophy2022","trophy Winter",
    "gold","diamond","iron","coal","wood","sand","totem","coin_bag",
}

local selectedItem = ITEMS[1]
local selectedBtn = nil

ScreenGui.Name = "DupeGui"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = game:GetService("CoreGui")

Frame.Size = UDim2.new(0,260,0,420)
Frame.Position = UDim2.new(0.5,-130,0.5,-210)
Frame.BackgroundColor3 = Color3.fromRGB(18,18,24)
Frame.BorderSizePixel = 0
Frame.Active = true
Frame.Draggable = true
Frame.Parent = ScreenGui
Instance.new("UICorner",Frame).CornerRadius = UDim.new(0,10)

Title.Size = UDim2.new(1,-40,0,36)
Title.Position = UDim2.new(0,10,0,0)
Title.BackgroundTransparency = 1
Title.Text = "Islands Dupe 💀"
Title.TextColor3 = Color3.fromRGB(255,255,255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 15
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Frame

CloseBtn.Size = UDim2.new(0,30,0,30)
CloseBtn.Position = UDim2.new(1,-36,0,3)
CloseBtn.BackgroundColor3 = Color3.fromRGB(200,60,60)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255,255,255)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 13
CloseBtn.BorderSizePixel = 0
CloseBtn.Parent = Frame
Instance.new("UICorner",CloseBtn).CornerRadius = UDim.new(0,6)
CloseBtn.MouseButton1Click:Connect(function() ScreenGui:Destroy() end)

local div = Instance.new("Frame")
div.Size = UDim2.new(1,-20,0,1)
div.Position = UDim2.new(0,10,0,38)
div.BackgroundColor3 = Color3.fromRGB(50,50,70)
div.BorderSizePixel = 0
div.Parent = Frame

ScrollFrame.Size = UDim2.new(1,-16,0,220)
ScrollFrame.Position = UDim2.new(0,8,0,46)
ScrollFrame.BackgroundColor3 = Color3.fromRGB(12,12,18)
ScrollFrame.BorderSizePixel = 0
ScrollFrame.ScrollBarThickness = 4
ScrollFrame.ScrollBarImageColor3 = Color3.fromRGB(100,100,200)
ScrollFrame.Parent = Frame
Instance.new("UICorner",ScrollFrame).CornerRadius = UDim.new(0,8)

local UIList = Instance.new("UIListLayout")
UIList.SortOrder = Enum.SortOrder.LayoutOrder
UIList.Padding = UDim.new(0,2)
UIList.Parent = ScrollFrame

local function makeItemBtn(name, idx)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1,-8,0,32)
    btn.Position = UDim2.new(0,4,0,0)
    btn.BackgroundColor3 = Color3.fromRGB(22,22,32)
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(200,200,220)
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 13
    btn.BorderSizePixel = 0
    btn.LayoutOrder = idx
    btn.Parent = ScrollFrame
    Instance.new("UICorner",btn).CornerRadius = UDim.new(0,6)
    btn.MouseButton1Click:Connect(function()
        if selectedBtn then
            selectedBtn.BackgroundColor3 = Color3.fromRGB(22,22,32)
            selectedBtn.TextColor3 = Color3.fromRGB(200,200,220)
        end
        selectedItem = name
        selectedBtn = btn
        btn.BackgroundColor3 = Color3.fromRGB(60,60,180)
        btn.TextColor3 = Color3.fromRGB(255,255,255)
        StatusLabel.Text = "selected: "..name
    end)
end

ScrollFrame.CanvasSize = UDim2.new(0,0,0,#ITEMS*34+4)
for i,name in ipairs(ITEMS) do makeItemBtn(name,i) end

DupeCountLabel.Size = UDim2.new(0,80,0,28)
DupeCountLabel.Position = UDim2.new(0,10,0,276)
DupeCountLabel.BackgroundTransparency = 1
DupeCountLabel.Text = "Dupe count:"
DupeCountLabel.TextColor3 = Color3.fromRGB(160,160,180)
DupeCountLabel.Font = Enum.Font.Gotham
DupeCountLabel.TextSize = 13
DupeCountLabel.TextXAlignment = Enum.TextXAlignment.Left
DupeCountLabel.Parent = Frame

DupeCountBox.Size = UDim2.new(0,80,0,28)
DupeCountBox.Position = UDim2.new(1,-98,0,276)
DupeCountBox.BackgroundColor3 = Color3.fromRGB(22,22,32)
DupeCountBox.Text = "64"
DupeCountBox.TextColor3 = Color3.fromRGB(255,255,255)
DupeCountBox.Font = Enum.Font.Gotham
DupeCountBox.TextSize = 13
DupeCountBox.BorderSizePixel = 0
DupeCountBox.Parent = Frame
Instance.new("UICorner",DupeCountBox).CornerRadius = UDim.new(0,6)

ExecuteBtn.Size = UDim2.new(1,-16,0,38)
ExecuteBtn.Position = UDim2.new(0,8,0,316)
ExecuteBtn.BackgroundColor3 = Color3.fromRGB(60,60,200)
ExecuteBtn.Text = "DUPE ✌️"
ExecuteBtn.TextColor3 = Color3.fromRGB(255,255,255)
ExecuteBtn.Font = Enum.Font.GothamBold
ExecuteBtn.TextSize = 15
ExecuteBtn.BorderSizePixel = 0
ExecuteBtn.Parent = Frame
Instance.new("UICorner",ExecuteBtn).CornerRadius = UDim.new(0,8)

StatusLabel.Size = UDim2.new(1,-16,0,24)
StatusLabel.Position = UDim2.new(0,8,0,362)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Text = "select an item above"
StatusLabel.TextColor3 = Color3.fromRGB(120,120,160)
StatusLabel.Font = Enum.Font.Gotham
StatusLabel.TextSize = 12
StatusLabel.TextXAlignment = Enum.TextXAlignment.Center
StatusLabel.Parent = Frame

ExecuteBtn.MouseButton1Click:Connect(function()
    if not dropRemote then
        StatusLabel.Text = "❌ remote not found"
        return
    end
    local count = tonumber(DupeCountBox.Text) or 64
    StatusLabel.Text = "duping "..selectedItem.."..."
    ExecuteBtn.BackgroundColor3 = Color3.fromRGB(30,30,100)
    for i=1,count do
        dropRemote:InvokeServer({
            tool = selectedItem,
            amount = 1,
            player_tracking_category = "join_from_web"
        })
        task.wait(0.03)
        dropRemote:InvokeServer({
            tool = selectedItem,
            amount = 1,
            player_tracking_category = "join_from_web"
        })
        task.wait(0.1)
    end
    StatusLabel.Text = "✅ done! "..count.."x "..selectedItem
    ExecuteBtn.BackgroundColor3 = Color3.fromRGB(60,60,200)
end)
