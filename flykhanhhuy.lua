-- KHANHHUY DELTA FLY HACK v3 - FIXED + KEY SYSTEM + DRAGGABLE MENU
local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Key System
local keyCorrect = "khanhhuy"
local enteredKey = ""

local keyGui = Instance.new("ScreenGui")
keyGui.Name = "KhanhHuyKeySystem"
keyGui.ResetOnSpawn = false
keyGui.Parent = playerGui

local keyFrame = Instance.new("Frame")
keyFrame.Size = UDim2.new(0, 350, 0, 200)
keyFrame.Position = UDim2.new(0.5, -175, 0.35, 0)
keyFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 25)
keyFrame.Parent = keyGui
Instance.new("UICorner", keyFrame).CornerRadius = UDim.new(0, 20)

local titleKey = Instance.new("TextLabel")
titleKey.Size = UDim2.new(1, 0, 0, 50)
titleKey.BackgroundTransparency = 1
titleKey.Text = "KHANHHUY FLY HACK"
titleKey.TextColor3 = Color3.fromRGB(0, 255, 170)
titleKey.TextScaled = true
titleKey.Font = Enum.Font.GothamBold
titleKey.Parent = keyFrame

local keyBox = Instance.new("TextBox")
keyBox.Size = UDim2.new(0.8, 0, 0, 50)
keyBox.Position = UDim2.new(0.1, 0, 0.4, 0)
keyBox.PlaceholderText = "Nhập key..."
keyBox.Text = ""
keyBox.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
keyBox.TextColor3 = Color3.new(1,1,1)
keyBox.TextScaled = true
keyBox.Parent = keyFrame
Instance.new("UICorner", keyBox).CornerRadius = UDim.new(0, 12)

local submitBtn = Instance.new("TextButton")
submitBtn.Size = UDim2.new(0.6, 0, 0, 45)
submitBtn.Position = UDim2.new(0.2, 0, 0.7, 0)
submitBtn.BackgroundColor3 = Color3.fromRGB(0, 180, 90)
submitBtn.Text = "XÁC NHẬN KEY"
submitBtn.TextColor3 = Color3.new(1,1,1)
submitBtn.TextScaled = true
submitBtn.Font = Enum.Font.GothamBold
submitBtn.Parent = keyFrame
Instance.new("UICorner", submitBtn).CornerRadius = UDim.new(0, 12)

submitBtn.MouseButton1Click:Connect(function()
    if keyBox.Text:lower() == keyCorrect:lower() then
        keyGui:Destroy()
        loadMainFly()
    else
        keyBox.Text = "Key sai! Thử lại"
        wait(1)
        keyBox.Text = ""
    end
end)

function loadMainFly()
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "KhanhHuyFlyDelta"
    screenGui.ResetOnSpawn = false
    screenGui.Parent = playerGui

    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 340, 0, 260)
    frame.Position = UDim2.new(0.5, -170, 0.2, 0)
    frame.BackgroundColor3 = Color3.fromRGB(10, 10, 25)
    frame.BorderSizePixel = 0
    frame.Parent = screenGui
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 18)

    local stroke = Instance.new("UIStroke", frame)
    stroke.Color = Color3.fromRGB(0, 255, 170)
    stroke.Thickness = 3

    -- Draggable
    local dragging, dragInput, dragStart, startPos
    local function update(input)
        local delta = input.Position - dragStart
        frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
    frame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = frame.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)
    frame.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)
    game:GetService("UserInputService").InputChanged:Connect(function(input)
        if dragging and input == dragInput then
            update(input)
        end
    end)

    local title = Instance.new("TextLabel", frame)
    title.Size = UDim2.new(1, 0, 0, 50)
    title.BackgroundTransparency = 1
    title.Text = "KHANHHUY FLY HACK"
    title.TextColor3 = Color3.fromRGB(0, 255, 170)
    title.TextScaled = true
    title.Font = Enum.Font.GothamBold

    local speedLabel = Instance.new("TextLabel", frame)
    speedLabel.Size = UDim2.new(1, 0, 0, 30)
    speedLabel.Position = UDim2.new(0, 0, 0, 55)
    speedLabel.BackgroundTransparency = 1
    speedLabel.Text = "Tốc Độ: 80"
    speedLabel.TextColor3 = Color3.fromRGB(255,255,255)
    speedLabel.TextScaled = true
    speedLabel.Font = Enum.Font.GothamSemibold

    local speedBox = Instance.new("TextBox", frame)
    speedBox.Size = UDim2.new(0.6, 0, 0, 40)
    speedBox.Position = UDim2.new(0.2, 0, 0, 90)
    speedBox.Text = "80"
    speedBox.BackgroundColor3 = Color3.fromRGB(30,30,45)
    speedBox.TextColor3 = Color3.new(1,1,1)
    speedBox.TextScaled = true
    Instance.new("UICorner", speedBox).CornerRadius = UDim.new(0, 10)

    local toggleBtn = Instance.new("TextButton", frame)
    toggleBtn.Size = UDim2.new(0.85, 0, 0, 60)
    toggleBtn.Position = UDim2.new(0.075, 0, 0, 145)
    toggleBtn.BackgroundColor3 = Color3.fromRGB(0, 180, 90)
    toggleBtn.Text = "BẬT FLY"
    toggleBtn.TextColor3 = Color3.new(1,1,1)
    toggleBtn.TextScaled = true
    toggleBtn.Font = Enum.Font.GothamBold
    Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(0, 14)

    local flying = false
    local flySpeed = 80
    local bv, bg
    local root, humanoid, character

    local function updateCharacter()
        character = player.Character or player.CharacterAdded:Wait()
        root = character:WaitForChild("HumanoidRootPart", 5)
        humanoid = character:WaitForChild("Humanoid", 5)
    end
    updateCharacter()
    player.CharacterAdded:Connect(updateCharacter)

    local function startFly()
        if flying or not root then return end
        flying = true
        toggleBtn.Text = "TẮT FLY"
        toggleBtn.BackgroundColor3 = Color3.fromRGB(180, 0, 0)

        bv = Instance.new("BodyVelocity")
        bv.Name = "KhanhHuyBV"
        bv.MaxForce = Vector3.new(4e5, 4e5, 4e5)
        bv.Velocity = Vector3.new(0,0,0)
        bv.Parent = root

        bg = Instance.new("BodyGyro")
        bg.Name = "KhanhHuyBG"
        bg.MaxTorque = Vector3.new(4e5, 4e5, 4e5)
        bg.P = 9000
        bg.D = 500
        bg.Parent = root

        humanoid.PlatformStand = true
    end

    local function stopFly()
        if not flying then return end
        flying = false
        toggleBtn.Text = "BẬT FLY"
        toggleBtn.BackgroundColor3 = Color3.fromRGB(0, 180, 90)
        if bv then bv:Destroy() end
        if bg then bg:Destroy() end
        if humanoid then humanoid.PlatformStand = false end
    end

    toggleBtn.MouseButton1Click:Connect(function()
        if flying then
            stopFly()
        else
            startFly()
        end
    end)

    -- Fixed Movement Loop
    game:GetService("RunService").Heartbeat:Connect(function()
        if not flying or not root or not bv then return end
        local cam = workspace.CurrentCamera
        local dir = Vector3.new(0,0,0)
        local uis = game:GetService("UserInputService")

        if uis:IsKeyDown(Enum.KeyCode.W) then dir = dir + cam.CFrame.LookVector end
        if uis:IsKeyDown(Enum.KeyCode.S) then dir = dir - cam.CFrame.LookVector end
        if uis:IsKeyDown(Enum.KeyCode.A) then dir = dir - cam.CFrame.RightVector end
        if uis:IsKeyDown(Enum.KeyCode.D) then dir = dir + cam.CFrame.RightVector end
        if uis:IsKeyDown(Enum.KeyCode.Space) then dir = dir + Vector3.new(0,1,0) end
        if uis:IsKeyDown(Enum.KeyCode.LeftControl) then dir = dir - Vector3.new(0,1,0) end

        if dir.Magnitude > 0 then
            bv.Velocity = dir.Unit * flySpeed
        else
            bv.Velocity = Vector3.new(0, 1, 0)  -- Nhẹ nhàng giữ độ cao
        end
        bg.CFrame = cam.CFrame
    end)

    -- Speed change
    speedBox.FocusLost:Connect(function(enter)
        local num = tonumber(speedBox.Text)
        if num then
            flySpeed = math.clamp(num, 20, 400)
            speedLabel.Text = "Tốc Độ: " .. flySpeed
        end
    end)

    print("KHANHHUY FLY HACK ĐÃ LOAD THÀNH CÔNG!")
    print("Menu có thể kéo thả | Nhập tốc độ vào ô textbox")
end