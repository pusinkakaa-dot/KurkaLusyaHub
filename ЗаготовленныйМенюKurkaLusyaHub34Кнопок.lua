local UserInputService = game:GetService("UserInputService")
local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Удаляем старый GUI и старые обработчики (если скрипт запускался повторно)
local oldGui = playerGui:FindFirstChild("KurkaLusyaHubScreenGui")
if oldGui then
	oldGui:Destroy()
end

if _G.KurkaLusyaHubInputConn then
	_G.KurkaLusyaHubInputConn:Disconnect()
	_G.KurkaLusyaHubInputConn = nil
end

if _G.KurkaLusyaHubEnabledConn then
	_G.KurkaLusyaHubEnabledConn:Disconnect()
	_G.KurkaLusyaHubEnabledConn = nil
end

-- ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "KurkaLusyaHubScreenGui"
screenGui.ResetOnSpawn = false
screenGui.DisplayOrder = 1000000
screenGui.Parent = playerGui

-- Frame
local frame = Instance.new("Frame")
frame.Name = "KurkaLusyaFrame"
frame.Parent = screenGui

frame.BackgroundColor3 = Color3.fromRGB(39, 39, 39)
frame.BackgroundTransparency = 0
frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
frame.BorderSizePixel = 2
frame.Position = UDim2.new(0.044, 0, 0.071, 0)
frame.Size = UDim2.new(0, 1020, 0, 620)

-- UIDragDetector
local dragDetector = Instance.new("UIDragDetector")
dragDetector.Parent = frame

-- ImageLabel
local imageLabel = Instance.new("ImageLabel")
imageLabel.Name = "KurkaLusyaImageLabel"
imageLabel.Parent = frame

imageLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
imageLabel.BackgroundTransparency = 0
imageLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
imageLabel.BorderSizePixel = 2
imageLabel.Position = UDim2.new(0.02, 0, 0.032, 0)
imageLabel.Size = UDim2.new(0, 100, 0, 100)
imageLabel.Image = "rbxassetid://118435609581479"

-- TextLabel 1
local textLabel1 = Instance.new("TextLabel")
textLabel1.Name = "KurkaLusyaTextLabel1"
textLabel1.Parent = frame

textLabel1.BackgroundColor3 = Color3.fromRGB(39, 39, 39)
textLabel1.BackgroundTransparency = 0
textLabel1.BorderColor3 = Color3.fromRGB(0, 0, 0)
textLabel1.BorderSizePixel = 2
textLabel1.Position = UDim2.new(0.137, 0, 0.032, 0)
textLabel1.Size = UDim2.new(0, 860, 0, 100)

textLabel1.Text = "KurkaLusyaHub"
textLabel1.Font = Enum.Font.FredokaOne
textLabel1.TextColor3 = Color3.fromRGB(39, 39, 39)
textLabel1.TextSize = 80
textLabel1.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
textLabel1.TextStrokeTransparency = 0

-- TextLabel 2
local textLabel2 = Instance.new("TextLabel")
textLabel2.Name = "KurkaLusyaTextLabel2"
textLabel2.Parent = frame

textLabel2.BackgroundColor3 = Color3.fromRGB(39, 39, 39)
textLabel2.BackgroundTransparency = 0
textLabel2.BorderColor3 = Color3.fromRGB(0, 0, 0)
textLabel2.BorderSizePixel = 0
textLabel2.Position = UDim2.new(0.804, 0, 0.895, 0)
textLabel2.Size = UDim2.new(0, 180, 0, 50)

textLabel2.Text = "Creator: KurkaLusya"
textLabel2.Font = Enum.Font.FredokaOne
textLabel2.TextColor3 = Color3.fromRGB(39, 39, 39)
textLabel2.TextSize = 20
textLabel2.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
textLabel2.TextStrokeTransparency = 0

-- Button
local button1 = Instance.new("TextButton")
button1.Name = "KurkaLusyaButton1"
button1.Parent = frame

button1.BackgroundColor3 = Color3.fromRGB(39, 39, 39)
button1.BackgroundTransparency = 0
button1.BorderColor3 = Color3.fromRGB(0, 0, 0)
button1.BorderSizePixel = 2

button1.Position = UDim2.new(0.02, 0, 0.226, 0)
button1.Size = UDim2.new(0, 180, 0, 50)

button1.Text = "Aimbot (Press X)"
button1.Font = Enum.Font.FredokaOne
button1.TextColor3 = Color3.fromRGB(39, 39, 39)
button1.TextSize = 14
button1.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
button1.TextStrokeTransparency = 0

-- Button 2
local button2 = Instance.new("TextButton")
button2.Name = "KurkaLusyaButton2"
button2.Parent = frame

button2.BackgroundColor3 = Color3.fromRGB(39, 39, 39)
button2.BackgroundTransparency = 0
button2.BorderColor3 = Color3.fromRGB(0, 0, 0)
button2.BorderSizePixel = 2

button2.Position = UDim2.new(0.216, 0, 0.226, 0)
button2.Size = UDim2.new(0, 180, 0, 50)

button2.Text = "An indicator of those closest to you"
button2.Font = Enum.Font.FredokaOne
button2.TextColor3 = Color3.fromRGB(39, 39, 39)
button2.TextSize = 11
button2.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
button2.TextStrokeTransparency = 0

-- Button 3
local button3 = Instance.new("TextButton")
button3.Name = "KurkaLusyaButton3"
button3.Parent = frame

button3.BackgroundColor3 = Color3.fromRGB(39, 39, 39)
button3.BackgroundTransparency = 0
button3.BorderColor3 = Color3.fromRGB(0, 0, 0)
button3.BorderSizePixel = 2

button3.Position = UDim2.new(0.412, 0, 0.226, 0)
button3.Size = UDim2.new(0, 180, 0, 50)

button3.Text = "A ring on the face"
button3.Font = Enum.Font.FredokaOne
button3.TextColor3 = Color3.fromRGB(39, 39, 39)
button3.TextSize = 14
button3.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
button3.TextStrokeTransparency = 0

-- Button 4
local button4 = Instance.new("TextButton")
button4.Name = "KurkaLusyaButton4"
button4.Parent = frame

button4.BackgroundColor3 = Color3.fromRGB(39, 39, 39)
button4.BackgroundTransparency = 0
button4.BorderColor3 = Color3.fromRGB(0, 0, 0)
button4.BorderSizePixel = 2

button4.Position = UDim2.new(0.608, 0, 0.226, 0)
button4.Size = UDim2.new(0, 180, 0, 50)

button4.Text = "Nickname"
button4.Font = Enum.Font.FredokaOne
button4.TextColor3 = Color3.fromRGB(39, 39, 39)
button4.TextSize = 14
button4.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
button4.TextStrokeTransparency = 0

-- Button 5
local button5 = Instance.new("TextButton")
button5.Name = "KurkaLusyaButton5"
button5.Parent = frame

button5.BackgroundColor3 = Color3.fromRGB(39, 39, 39)
button5.BackgroundTransparency = 0
button5.BorderColor3 = Color3.fromRGB(0, 0, 0)
button5.BorderSizePixel = 2

button5.Position = UDim2.new(0.804, 0, 0.226, 0)
button5.Size = UDim2.new(0, 180, 0, 50)

button5.Text = "Health"
button5.Font = Enum.Font.FredokaOne
button5.TextColor3 = Color3.fromRGB(39, 39, 39)
button5.TextSize = 14
button5.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
button5.TextStrokeTransparency = 0

-- Button 6
local button6 = Instance.new("TextButton")
button6.Name = "KurkaLusyaButton6"
button6.Parent = frame

button6.BackgroundColor3 = Color3.fromRGB(39, 39, 39)
button6.BackgroundTransparency = 0
button6.BorderColor3 = Color3.fromRGB(0, 0, 0)
button6.BorderSizePixel = 2

button6.Position = UDim2.new(0.02, 0, 0.339, 0)
button6.Size = UDim2.new(0, 180, 0, 50)

button6.Text = "Camera Zoom (Press Alt)"
button6.Font = Enum.Font.FredokaOne
button6.TextColor3 = Color3.fromRGB(39, 39, 39)
button6.TextSize = 14
button6.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
button6.TextStrokeTransparency = 0

-- Button 7
local button7 = Instance.new("TextButton")
button7.Name = "KurkaLusyaButton7"
button7.Parent = frame

button7.BackgroundColor3 = Color3.fromRGB(39, 39, 39)
button7.BackgroundTransparency = 0
button7.BorderColor3 = Color3.fromRGB(0, 0, 0)
button7.BorderSizePixel = 2

button7.Position = UDim2.new(0.216, 0, 0.339, 0)
button7.Size = UDim2.new(0, 180, 0, 50)

button7.Text = "Aiming point in the center of the screen"
button7.Font = Enum.Font.FredokaOne
button7.TextColor3 = Color3.fromRGB(39, 39, 39)
button7.TextSize = 10
button7.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
button7.TextStrokeTransparency = 0

-- Button 8
local button8 = Instance.new("TextButton")
button8.Name = "KurkaLusyaButton8"
button8.Parent = frame

button8.BackgroundColor3 = Color3.fromRGB(39, 39, 39)
button8.BackgroundTransparency = 0
button8.BorderColor3 = Color3.fromRGB(0, 0, 0)
button8.BorderSizePixel = 2

button8.Position = UDim2.new(0.412, 0, 0.339, 0)
button8.Size = UDim2.new(0, 180, 0, 50)

button8.Text = "PlayerVisibilityCheckThroughCircle"
button8.Font = Enum.Font.FredokaOne
button8.TextColor3 = Color3.fromRGB(39, 39, 39)
button8.TextSize = 11
button8.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
button8.TextStrokeTransparency = 0

-- Button 9
local button9 = Instance.new("TextButton")
button9.Name = "KurkaLusyaButton9"
button9.Parent = frame

button9.BackgroundColor3 = Color3.fromRGB(39, 39, 39)
button9.BackgroundTransparency = 0
button9.BorderColor3 = Color3.fromRGB(0, 0, 0)
button9.BorderSizePixel = 2

button9.Position = UDim2.new(0.608, 0, 0.339, 0)
button9.Size = UDim2.new(0, 180, 0, 50)

button9.Text = "Skeleton"
button9.Font = Enum.Font.FredokaOne
button9.TextColor3 = Color3.fromRGB(39, 39, 39)
button9.TextSize = 14
button9.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
button9.TextStrokeTransparency = 0

-- Button 10
local button10 = Instance.new("TextButton")
button10.Name = "KurkaLusyaButton10"
button10.Parent = frame

button10.BackgroundColor3 = Color3.fromRGB(39, 39, 39)
button10.BackgroundTransparency = 0
button10.BorderColor3 = Color3.fromRGB(0, 0, 0)
button10.BorderSizePixel = 2

button10.Position = UDim2.new(0.804, 0, 0.339, 0)
button10.Size = UDim2.new(0, 180, 0, 50)

button10.Text = "Box"
button10.Font = Enum.Font.FredokaOne
button10.TextColor3 = Color3.fromRGB(39, 39, 39)
button10.TextSize = 14
button10.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
button10.TextStrokeTransparency = 0

-- Button 11
local button11 = Instance.new("TextButton")
button11.Name = "KurkaLusyaButton11"
button11.Parent = frame

button11.BackgroundColor3 = Color3.fromRGB(39, 39, 39)
button11.BackgroundTransparency = 0
button11.BorderColor3 = Color3.fromRGB(0, 0, 0)
button11.BorderSizePixel = 2

button11.Position = UDim2.new(0.02, 0, 0.452, 0)
button11.Size = UDim2.new(0, 180, 0, 50)

button11.Text = "Snow made from chicken photo textures"
button11.Font = Enum.Font.FredokaOne
button11.TextColor3 = Color3.fromRGB(39, 39, 39)
button11.TextSize = 9
button11.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
button11.TextStrokeTransparency = 0

-- Button 12
local button12 = Instance.new("TextButton")
button12.Name = "KurkaLusyaButton12"
button12.Parent = frame

button12.BackgroundColor3 = Color3.fromRGB(39, 39, 39)
button12.BackgroundTransparency = 0
button12.BorderColor3 = Color3.fromRGB(0, 0, 0)
button12.BorderSizePixel = 2

button12.Position = UDim2.new(0.216, 0, 0.452, 0)
button12.Size = UDim2.new(0, 180, 0, 50)

button12.Text = "FreeCamera (Press ')"
button12.Font = Enum.Font.FredokaOne
button12.TextColor3 = Color3.fromRGB(39, 39, 39)
button12.TextSize = 14
button12.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
button12.TextStrokeTransparency = 0

-- Button 13
local button13 = Instance.new("TextButton")
button13.Name = "KurkaLusyaButton13"
button13.Parent = frame

button13.BackgroundColor3 = Color3.fromRGB(39, 39, 39)
button13.BackgroundTransparency = 0
button13.BorderColor3 = Color3.fromRGB(0, 0, 0)
button13.BorderSizePixel = 2

button13.Position = UDim2.new(0.412, 0, 0.452, 0)
button13.Size = UDim2.new(0, 180, 0, 50)

button13.Text = "18-Speed (SpeedHack)"
button13.Font = Enum.Font.FredokaOne
button13.TextColor3 = Color3.fromRGB(39, 39, 39)
button13.TextSize = 14
button13.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
button13.TextStrokeTransparency = 0

-- Button 14
local button14 = Instance.new("TextButton")
button14.Name = "KurkaLusyaButton14"
button14.Parent = frame

button14.BackgroundColor3 = Color3.fromRGB(39, 39, 39)
button14.BackgroundTransparency = 0
button14.BorderColor3 = Color3.fromRGB(0, 0, 0)
button14.BorderSizePixel = 2

button14.Position = UDim2.new(0.608, 0, 0.452, 0)
button14.Size = UDim2.new(0, 180, 0, 50)

button14.Text = "Hitbox"
button14.Font = Enum.Font.FredokaOne
button14.TextColor3 = Color3.fromRGB(39, 39, 39)
button14.TextSize = 14
button14.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
button14.TextStrokeTransparency = 0

-- Button 15
local button15 = Instance.new("TextButton")
button15.Name = "KurkaLusyaButton15"
button15.Parent = frame

button15.BackgroundColor3 = Color3.fromRGB(39, 39, 39)
button15.BackgroundTransparency = 0
button15.BorderColor3 = Color3.fromRGB(0, 0, 0)
button15.BorderSizePixel = 2

button15.Position = UDim2.new(0.804, 0, 0.452, 0)
button15.Size = UDim2.new(0, 180, 0, 50)

button15.Text = "SkullUponPlayerDeath"
button15.Font = Enum.Font.FredokaOne
button15.TextColor3 = Color3.fromRGB(39, 39, 39)
button15.TextSize = 14
button15.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
button15.TextStrokeTransparency = 0

-- Button 16
local button16 = Instance.new("TextButton")
button16.Name = "KurkaLusyaButton16"
button16.Parent = frame

button16.BackgroundColor3 = Color3.fromRGB(39, 39, 39)
button16.BackgroundTransparency = 0
button16.BorderColor3 = Color3.fromRGB(0, 0, 0)
button16.BorderSizePixel = 2

button16.Position = UDim2.new(0.02, 0, 0.565, 0)
button16.Size = UDim2.new(0, 180, 0, 50)

button16.Text = "Hitbox (Alternative version)"
button16.Font = Enum.Font.FredokaOne
button16.TextColor3 = Color3.fromRGB(39, 39, 39)
button16.TextSize = 14
button16.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
button16.TextStrokeTransparency = 0

-- Button 17
local button17 = Instance.new("TextButton")
button17.Name = "KurkaLusyaButton17"
button17.Parent = frame

button17.BackgroundColor3 = Color3.fromRGB(39, 39, 39)
button17.BackgroundTransparency = 0
button17.BorderColor3 = Color3.fromRGB(0, 0, 0)
button17.BorderSizePixel = 2

button17.Position = UDim2.new(0.216, 0, 0.565, 0)
button17.Size = UDim2.new(0, 180, 0, 50)

button17.Text = "FlareGunDetect"
button17.Font = Enum.Font.FredokaOne
button17.TextColor3 = Color3.fromRGB(39, 39, 39)
button17.TextSize = 14
button17.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
button17.TextStrokeTransparency = 0

-- Button 18
local button18 = Instance.new("TextButton")
button18.Name = "KurkaLusyaButton18"
button18.Parent = frame

button18.BackgroundColor3 = Color3.fromRGB(39, 39, 39)
button18.BackgroundTransparency = 0
button18.BorderColor3 = Color3.fromRGB(0, 0, 0)
button18.BorderSizePixel = 2

button18.Position = UDim2.new(0.412, 0, 0.565, 0)
button18.Size = UDim2.new(0, 180, 0, 50)

button18.Text = "RestrictionMovementWeapons"
button18.Font = Enum.Font.FredokaOne
button18.TextColor3 = Color3.fromRGB(39, 39, 39)
button18.TextSize = 13
button18.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
button18.TextStrokeTransparency = 0

-- Button 19
local button19 = Instance.new("TextButton")
button19.Name = "KurkaLusyaButton19"
button19.Parent = frame

button19.BackgroundColor3 = Color3.fromRGB(39, 39, 39)
button19.BackgroundTransparency = 0
button19.BorderColor3 = Color3.fromRGB(0, 0, 0)
button19.BorderSizePixel = 2

button19.Position = UDim2.new(0.608, 0, 0.565, 0)
button19.Size = UDim2.new(0, 180, 0, 50)

button19.Text = "PlayerNotifications"
button19.Font = Enum.Font.FredokaOne
button19.TextColor3 = Color3.fromRGB(39, 39, 39)
button19.TextSize = 14
button19.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
button19.TextStrokeTransparency = 0

-- Button 20
local button20 = Instance.new("TextButton")
button20.Name = "KurkaLusyaButton20"
button20.Parent = frame

button20.BackgroundColor3 = Color3.fromRGB(39, 39, 39)
button20.BackgroundTransparency = 0
button20.BorderColor3 = Color3.fromRGB(0, 0, 0)
button20.BorderSizePixel = 2

button20.Position = UDim2.new(0.804, 0, 0.565, 0)
button20.Size = UDim2.new(0, 180, 0, 50)

button20.Text = "Corpse ESP (Text)"
button20.Font = Enum.Font.FredokaOne
button20.TextColor3 = Color3.fromRGB(39, 39, 39)
button20.TextSize = 14
button20.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
button20.TextStrokeTransparency = 0

-- Button 21
local button21 = Instance.new("TextButton")
button21.Name = "KurkaLusyaButton21"
button21.Parent = frame

button21.BackgroundColor3 = Color3.fromRGB(39, 39, 39)
button21.BackgroundTransparency = 0
button21.BorderColor3 = Color3.fromRGB(0, 0, 0)
button21.BorderSizePixel = 2

button21.Position = UDim2.new(0.02, 0, 0.677, 0)
button21.Size = UDim2.new(0, 180, 0, 50)

button21.Text = "MuzzleEffectGun"
button21.Font = Enum.Font.FredokaOne
button21.TextColor3 = Color3.fromRGB(39, 39, 39)
button21.TextSize = 14
button21.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
button21.TextStrokeTransparency = 0

-- Button 22
local button22 = Instance.new("TextButton")
button22.Name = "KurkaLusyaButton22"
button22.Parent = frame

button22.BackgroundColor3 = Color3.fromRGB(39, 39, 39)
button22.BackgroundTransparency = 0
button22.BorderColor3 = Color3.fromRGB(0, 0, 0)
button22.BorderSizePixel = 2

button22.Position = UDim2.new(0.216, 0, 0.677, 0)
button22.Size = UDim2.new(0, 180, 0, 50)

button22.Text = "SightAlert"
button22.Font = Enum.Font.FredokaOne
button22.TextColor3 = Color3.fromRGB(39, 39, 39)
button22.TextSize = 14
button22.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
button22.TextStrokeTransparency = 0

-- Button 23
local button23 = Instance.new("TextButton")
button23.Name = "KurkaLusyaButton23"
button23.Parent = frame

button23.BackgroundColor3 = Color3.fromRGB(39, 39, 39)
button23.BackgroundTransparency = 0
button23.BorderColor3 = Color3.fromRGB(0, 0, 0)
button23.BorderSizePixel = 2

button23.Position = UDim2.new(0.412, 0, 0.677, 0)
button23.Size = UDim2.new(0, 180, 0, 50)

button23.Text = "Button"
button23.Font = Enum.Font.FredokaOne
button23.TextColor3 = Color3.fromRGB(39, 39, 39)
button23.TextSize = 14
button23.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
button23.TextStrokeTransparency = 0

-- Button 24
local button24 = Instance.new("TextButton")
button24.Name = "KurkaLusyaButton24"
button24.Parent = frame

button24.BackgroundColor3 = Color3.fromRGB(39, 39, 39)
button24.BackgroundTransparency = 0
button24.BorderColor3 = Color3.fromRGB(0, 0, 0)
button24.BorderSizePixel = 2

button24.Position = UDim2.new(0.608, 0, 0.677, 0)
button24.Size = UDim2.new(0, 180, 0, 50)

button24.Text = "Button"
button24.Font = Enum.Font.FredokaOne
button24.TextColor3 = Color3.fromRGB(39, 39, 39)
button24.TextSize = 14
button24.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
button24.TextStrokeTransparency = 0

-- Button 25
local button25 = Instance.new("TextButton")
button25.Name = "KurkaLusyaButton25"
button25.Parent = frame

button25.BackgroundColor3 = Color3.fromRGB(39, 39, 39)
button25.BackgroundTransparency = 0
button25.BorderColor3 = Color3.fromRGB(0, 0, 0)
button25.BorderSizePixel = 2

button25.Position = UDim2.new(0.804, 0, 0.677, 0)
button25.Size = UDim2.new(0, 180, 0, 50)

button25.Text = "Button"
button25.Font = Enum.Font.FredokaOne
button25.TextColor3 = Color3.fromRGB(39, 39, 39)
button25.TextSize = 14
button25.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
button25.TextStrokeTransparency = 0

-- Button 26
local button26 = Instance.new("TextButton")
button26.Name = "KurkaLusyaButton26"
button26.Parent = frame

button26.BackgroundColor3 = Color3.fromRGB(39, 39, 39)
button26.BackgroundTransparency = 0
button26.BorderColor3 = Color3.fromRGB(0, 0, 0)
button26.BorderSizePixel = 2

button26.Position = UDim2.new(0.02, 0, 0.79, 0)
button26.Size = UDim2.new(0, 180, 0, 50)

button26.Text = "Button"
button26.Font = Enum.Font.FredokaOne
button26.TextColor3 = Color3.fromRGB(39, 39, 39)
button26.TextSize = 14
button26.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
button26.TextStrokeTransparency = 0

-- Button 27
local button27 = Instance.new("TextButton")
button27.Name = "KurkaLusyaButton27"
button27.Parent = frame

button27.BackgroundColor3 = Color3.fromRGB(39, 39, 39)
button27.BackgroundTransparency = 0
button27.BorderColor3 = Color3.fromRGB(0, 0, 0)
button27.BorderSizePixel = 2

button27.Position = UDim2.new(0.216, 0, 0.79, 0)
button27.Size = UDim2.new(0, 180, 0, 50)

button27.Text = "Button"
button27.Font = Enum.Font.FredokaOne
button27.TextColor3 = Color3.fromRGB(39, 39, 39)
button27.TextSize = 14
button27.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
button27.TextStrokeTransparency = 0

-- Button 28
local button28 = Instance.new("TextButton")
button28.Name = "KurkaLusyaButton28"
button28.Parent = frame

button28.BackgroundColor3 = Color3.fromRGB(39, 39, 39)
button28.BackgroundTransparency = 0
button28.BorderColor3 = Color3.fromRGB(0, 0, 0)
button28.BorderSizePixel = 2

button28.Position = UDim2.new(0.412, 0, 0.79, 0)
button28.Size = UDim2.new(0, 180, 0, 50)

button28.Text = "Button"
button28.Font = Enum.Font.FredokaOne
button28.TextColor3 = Color3.fromRGB(39, 39, 39)
button28.TextSize = 14
button28.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
button28.TextStrokeTransparency = 0

-- Button 29
local button29 = Instance.new("TextButton")
button29.Name = "KurkaLusyaButton29"
button29.Parent = frame

button29.BackgroundColor3 = Color3.fromRGB(39, 39, 39)
button29.BackgroundTransparency = 0
button29.BorderColor3 = Color3.fromRGB(0, 0, 0)
button29.BorderSizePixel = 2

button29.Position = UDim2.new(0.608, 0, 0.79, 0)
button29.Size = UDim2.new(0, 180, 0, 50)

button29.Text = "Button"
button29.Font = Enum.Font.FredokaOne
button29.TextColor3 = Color3.fromRGB(39, 39, 39)
button29.TextSize = 14
button29.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
button29.TextStrokeTransparency = 0

-- Button 30
local button30 = Instance.new("TextButton")
button30.Name = "KurkaLusyaButton30"
button30.Parent = frame

button30.BackgroundColor3 = Color3.fromRGB(39, 39, 39)
button30.BackgroundTransparency = 0
button30.BorderColor3 = Color3.fromRGB(0, 0, 0)
button30.BorderSizePixel = 2

button30.Position = UDim2.new(0.804, 0, 0.79, 0)
button30.Size = UDim2.new(0, 180, 0, 50)

button30.Text = "Button"
button30.Font = Enum.Font.FredokaOne
button30.TextColor3 = Color3.fromRGB(39, 39, 39)
button30.TextSize = 14
button30.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
button30.TextStrokeTransparency = 0

-- Button 31
local button31 = Instance.new("TextButton")
button31.Name = "KurkaLusyaButton31"
button31.Parent = frame

button31.BackgroundColor3 = Color3.fromRGB(39, 39, 39)
button31.BackgroundTransparency = 0
button31.BorderColor3 = Color3.fromRGB(0, 0, 0)
button31.BorderSizePixel = 2

button31.Position = UDim2.new(0.02, 0, 0.903, 0)
button31.Size = UDim2.new(0, 180, 0, 50)

button31.Text = "Button"
button31.Font = Enum.Font.FredokaOne
button31.TextColor3 = Color3.fromRGB(39, 39, 39)
button31.TextSize = 14
button31.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
button31.TextStrokeTransparency = 0

-- Button 32
local button32 = Instance.new("TextButton")
button32.Name = "KurkaLusyaButton32"
button32.Parent = frame

button32.BackgroundColor3 = Color3.fromRGB(39, 39, 39)
button32.BackgroundTransparency = 0
button32.BorderColor3 = Color3.fromRGB(0, 0, 0)
button32.BorderSizePixel = 2

button32.Position = UDim2.new(0.216, 0, 0.903, 0)
button32.Size = UDim2.new(0, 180, 0, 50)

button32.Text = "Button"
button32.Font = Enum.Font.FredokaOne
button32.TextColor3 = Color3.fromRGB(39, 39, 39)
button32.TextSize = 14
button32.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
button32.TextStrokeTransparency = 0

-- Button 33
local button33 = Instance.new("TextButton")
button33.Name = "KurkaLusyaButton33"
button33.Parent = frame

button33.BackgroundColor3 = Color3.fromRGB(39, 39, 39)
button33.BackgroundTransparency = 0
button33.BorderColor3 = Color3.fromRGB(0, 0, 0)
button33.BorderSizePixel = 2

button33.Position = UDim2.new(0.412, 0, 0.903, 0)
button33.Size = UDim2.new(0, 180, 0, 50)

button33.Text = "Button"
button33.Font = Enum.Font.FredokaOne
button33.TextColor3 = Color3.fromRGB(39, 39, 39)
button33.TextSize = 14
button33.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
button33.TextStrokeTransparency = 0

-- Button 34
local button34 = Instance.new("TextButton")
button34.Name = "KurkaLusyaButton34"
button34.Parent = frame

button34.BackgroundColor3 = Color3.fromRGB(39, 39, 39)
button34.BackgroundTransparency = 0
button34.BorderColor3 = Color3.fromRGB(0, 0, 0)
button34.BorderSizePixel = 2

button34.Position = UDim2.new(0.608, 0, 0.903, 0)
button34.Size = UDim2.new(0, 180, 0, 50)

button34.Text = "Click here to learn how to close or open the menu"
button34.Font = Enum.Font.FredokaOne
button34.TextColor3 = Color3.fromRGB(39, 39, 39)
button34.TextSize = 16
button34.TextWrapped = true
button34.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
button34.TextStrokeTransparency = 0

-- Защита от принудительного выключения Enabled сторонними скриптами
local isToggledByUser = true

_G.KurkaLusyaHubEnabledConn = screenGui:GetPropertyChangedSignal("Enabled"):Connect(function()
	if isToggledByUser and not screenGui.Enabled then
		screenGui.Enabled = true
	end
end)

-- ================= Off|On KurkaLusyaHub-menu =================
_G.KurkaLusyaHubInputConn = UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end
	
	if input.KeyCode == Enum.KeyCode.RightShift and screenGui.Parent then
		isToggledByUser = not screenGui.Enabled
		screenGui.Enabled = isToggledByUser
	end
end)
