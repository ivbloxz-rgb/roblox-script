-- Extended Aim Line + Trajectory Follower
-- Host on GitHub and run via loadstring

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer

-- Config
local LINE_LENGTH = 500
local LINE_COLOR = Color3.fromRGB(255, 50, 50)
local LINE_THICKNESS = 0.05

-- Create the aim line part
local function createLinePart()
    local part = Instance.new("Part")
    part.Anchored = true
    part.CanCollide = false
    part.Size = Vector3.new(LINE_THICKNESS, LINE_THICKNESS, LINE_LENGTH)
    part.Color = LINE_COLOR
    part.Material = Enum.Material.Neon
    part.CastShadow = false
    part.Name = "AimLine"
    part.Parent = workspace
    return part
end

local linePart = createLinePart()

-- Update line every frame
RunService.RenderStepped:Connect(function()
    local character = player.Character
    if not character then return end

    local cueBall = workspace:FindFirstChild("CueBall")
                 or workspace:FindFirstChild("Ball")
                 or workspace:FindFirstChildWhichIsA("BasePart", true)

    if not cueBall then return end

    local origin = cueBall.Position
    local camera = workspace.CurrentCamera
    local direction = (camera.CFrame.LookVector * Vector3.new(1, 0, 1)).Unit

    local rayParams = RaycastParams.new()
    rayParams.FilterDescendantsInstances = {cueBall}
    rayParams.FilterType = Enum.RaycastFilterType.Exclude

    local result = workspace:Raycast(origin, direction * LINE_LENGTH, rayParams)

    local endPos
    if result then
        endPos = result.Position
    else
        endPos = origin + direction * LINE_LENGTH
    end

    local midPoint = (origin + endPos) / 2
    local dist = (endPos - origin).Magnitude

    linePart.Size = Vector3.new(LINE_THICKNESS, LINE_THICKNESS, dist)
    linePart.CFrame = CFrame.lookAt(midPoint, endPos)
end)

print("Aim line loaded!")
