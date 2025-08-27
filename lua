-- Roblox Compact Loading Screen
-- Safe cosmetic UI only

local player = game.Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "CompactLoadingUI"
gui.Parent = player:WaitForChild("PlayerGui")

-- Main box frame
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 400, 0, 250) -- smaller box
frame.Position = UDim2.new(0.5, -200, 0.5, -125) -- center screen
frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
frame.BorderSizePixel = 0
frame.BackgroundTransparency = 0.2
frame.Parent = gui

-- Title
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 50)
title.Position = UDim2.new(0, 0, 0, 10)
title.Text = "Grow A Garden Script"
title.TextColor3 = Color3.fromRGB(255, 100, 100)
title.Font = Enum.Font.GothamBold
title.TextScaled = true
title.Parent = frame

-- Warning
local warning = Instance.new("TextLabel")
warning.Size = UDim2.new(1, -20, 0, 40)
warning.Position = UDim2.new(0, 10, 0, 60)
warning.Text = "IMPORTANT: Don’t leave while loading!"
warning.TextColor3 = Color3.fromRGB(150, 150, 255)
warning.Font = Enum.Font.Gotham
warning.TextScaled = true
warning.Parent = frame

-- Loading %
local loadText = Instance.new("TextLabel")
loadText.Size = UDim2.new(1, 0, 0, 60)
loadText.Position = UDim2.new(0, 0, 0, 110)
loadText.TextColor3 = Color3.fromRGB(255, 255, 255)
loadText.Font = Enum.Font.GothamBold
loadText.TextScaled = true
loadText.Parent = frame

-- Extra Note
local note = Instance.new("TextLabel")
note.Size = UDim2.new(1, -20, 0, 40)
note.Position = UDim2.new(0, 10, 0, 180)
note.Text = "READ: If the server restarts, it’s normal."
note.TextColor3 = Color3.fromRGB(255, 200, 100)
note.Font = Enum.Font.Gotham
note.TextScaled = true
note.Parent = frame

-- Loading simulation
task.spawn(function()
	for i = 1, 100 do
		loadText.Text = "Loading... " .. i .. "%"
		task.wait(0.05)
	end
	loadText.Text = "Done!"
	task.wait(1)
	gui:Destroy()
end)
