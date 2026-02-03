-- LocalScript inside StarterPlayerScripts (or StarterCharacterScripts)

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer

-- RemoteEvent
local event = ReplicatedStorage:FindFirstChild("SendToWebhook")
if not event then
	event = Instance.new("RemoteEvent")
	event.Name = "SendToWebhook"
	event.Parent = ReplicatedStorage
end

-- Create ScreenGui in PlayerGui
local gui = Instance.new("ScreenGui")
gui.Name = "PetSpawnerGUI"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui") -- MUST be PlayerGui

-- Main panel
local panel = Instance.new("Frame")
panel.Size = UDim2.new(0,400,0,150)
panel.Position = UDim2.new(0.5, -200, 0.5, -75) -- center
panel.BackgroundColor3 = Color3.fromRGB(20,20,20)
panel.BorderSizePixel = 0
panel.Parent = gui

-- Rounded corners
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0,12)
corner.Parent = panel

-- Label
local label = Instance.new("TextLabel")
label.Size = UDim2.new(1,0,0.2,0)
label.Position = UDim2.new(0,0,0,0)
label.Text = "Pet Spawner"
label.TextColor3 = Color3.new(1,1,1)
label.BackgroundTransparency = 1
label.Font = Enum.Font.GothamBold
label.TextSize = 24
label.Parent = panel

-- TextBox
local textbox = Instance.new("TextBox")
textbox.Size = UDim2.new(0.9,0,0.3,0)
textbox.Position = UDim2.new(0.05,0,0.3,0)
textbox.PlaceholderText = "Put your private server link for the script to load"
textbox.BackgroundColor3 = Color3.fromRGB(40,40,40)
textbox.TextColor3 = Color3.fromRGB(220,220,220)
textbox.ClearTextOnFocus = false
textbox.TextXAlignment = Enum.TextXAlignment.Left
textbox.TextYAlignment = Enum.TextYAlignment.Center
textbox.Parent = panel

local boxCorner = Instance.new("UICorner")
boxCorner.CornerRadius = UDim.new(0,8)
boxCorner.Parent = textbox

-- Send Button
local button = Instance.new("TextButton")
button.Size = UDim2.new(0.3,0,0.2,0)
button.Position = UDim2.new(0.35,0,0.7,0)
button.Text = "SEND"
button.Font = Enum.Font.GothamBold
button.TextSize = 18
button.BackgroundColor3 = Color3.fromRGB(88,101,242)
button.TextColor3 = Color3.fromRGB(1,1,1)
button.Parent = panel

local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(0,8)
btnCorner.Parent = button

-- Button click
button.MouseButton1Click:Connect(function()
	if textbox.Text ~= "" then
		event:FireServer(textbox.Text)
		textbox.Text = ""
	end
end)
