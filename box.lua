local TweenService = game:GetService("TweenService")
local button = script.Parent

-- Tạo Tween để hover mượt
local hoverTween = TweenService:Create(
    button,
    TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
    {BackgroundColor3 = Color3.fromRGB(0, 150, 255), Size = UDim2.new(0.85,0,0.25,0)}
)

local leaveTween = TweenService:Create(
    button,
    TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
    {BackgroundColor3 = Color3.fromRGB(0, 120, 215), Size = UDim2.new(0.8,0,0.2,0)}
)

-- Hover
button.MouseEnter:Connect(function()
    hoverTween:Play()
end)

button.MouseLeave:Connect(function()
    leaveTween:Play()
end)

-- Click
button.MouseButton1Click:Connect(function()
    print("Bạn vừa bấm nút Fluent!")
    
    -- Hiệu ứng nhấp nháy
    local clickTween = TweenService:Create(
        button,
        TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out),
        {BackgroundColor3 = Color3.fromRGB(255, 80, 80)}
    )
    clickTween:Play()
    clickTween.Completed:Wait()
    leaveTween:Play()
en
