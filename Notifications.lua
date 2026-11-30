local TweenService = game:GetService("TweenService")
local Notifications = {}
Notifications.__index = Notifications
local tones = {Info = Color3.fromRGB(100,160,220), Good = Color3.fromRGB(105,195,120), Warn = Color3.fromRGB(235,185,75)}

local function tween(object, duration, props)
    local t = TweenService:Create(object, TweenInfo.new(duration, Enum.EasingStyle.Quint), props)
    t:Play()
    return t
end

local function stack(gui, important)
    local frame = Instance.new("Frame")
    frame.BackgroundTransparency = 1
    frame.AnchorPoint = important and Vector2.new(.5,0) or Vector2.new(1,1)
    frame.Position = important and UDim2.new(.5,0,0,24) or UDim2.new(1,-16,1,-16)
    frame.Size = UDim2.new(.9,0,.4,0)
    frame.Parent = gui
    local constraint = Instance.new("UISizeConstraint")
    constraint.MaxSize = Vector2.new(important and 560 or 380, 400)
    constraint.Parent = frame
    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0,8)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.VerticalAlignment = important and Enum.VerticalAlignment.Top or Enum.VerticalAlignment.Bottom
    layout.Parent = frame
    return frame
end

function Notifications.new(playerGui, reducedMotion)
    local gui = Instance.new("ScreenGui")
    gui.Name, gui.ResetOnSpawn, gui.DisplayOrder = "NotificationDemo", false, 80
    gui.Parent = playerGui
    return setmetatable({Gui = gui, Stack = stack(gui,false), Banner = stack(gui,true), Order = 0,
        ReducedMotion = reducedMotion == true}, Notifications)
end

function Notifications:Push(message, duration, tone, important)
    if not self.Gui or type(message) ~= "string" then return end
    duration = tonumber(duration) or 4
    if duration ~= duration then duration = 4 end
    duration = math.clamp(duration, .8, 15)
    local parent = important and self.Banner or self.Stack
    local color = tones[tone] or tones.Info
    self.Order += 1
    local holder = Instance.new("Frame")
    holder.BackgroundTransparency = 1
    holder.Size = UDim2.new(1,0,0,64)
    holder.LayoutOrder = important and self.Order or -self.Order
    holder.Parent = parent
    local card = Instance.new("CanvasGroup")
    card.BackgroundColor3 = Color3.fromRGB(20,20,24)
    card.BorderSizePixel = 0
    card.Size = UDim2.fromScale(1,1)
    card.GroupTransparency = self.ReducedMotion and 0 or 1
    card.Parent = holder
    local corner = Instance.new("UICorner"); corner.CornerRadius = UDim.new(0,6); corner.Parent = card
    local edge = Instance.new("Frame"); edge.Size = UDim2.new(0,4,1,0); edge.BackgroundColor3 = color; edge.BorderSizePixel = 0; edge.Parent = card
    local label = Instance.new("TextLabel")
    label.BackgroundTransparency = 1; label.TextColor3 = Color3.new(1,1,1); label.TextSize = 16
    label.Font = Enum.Font.Gotham; label.TextWrapped = true; label.TextTruncate = Enum.TextTruncate.AtEnd
    label.TextXAlignment = Enum.TextXAlignment.Left; label.Text = message
    label.Position = UDim2.fromOffset(14,4); label.Size = UDim2.new(1,-24,1,-12); label.Parent = card
    local bar = Instance.new("Frame")
    bar.AnchorPoint = Vector2.new(0,1); bar.Position = UDim2.new(0,4,1,0)
    bar.Size = UDim2.new(1,-4,0,3); bar.BackgroundColor3 = color; bar.BorderSizePixel = 0; bar.Parent = card
    local children = {}
    for _, child in parent:GetChildren() do if child:IsA("Frame") then table.insert(children, child) end end
    table.sort(children,function(a,b) return math.abs(a.LayoutOrder) < math.abs(b.LayoutOrder) end)
    for i = 1, #children - (important and 2 or 4) do children[i]:Destroy() end
    if not self.ReducedMotion then
        tween(card,.2,{GroupTransparency=0}); tween(bar,duration,{Size=UDim2.new(0,0,0,3)})
    end
    task.delay(duration,function()
        if not holder.Parent then return end
        if self.ReducedMotion then holder:Destroy(); return end
        local fade = tween(card,.2,{GroupTransparency=1})
        fade.Completed:Wait()
        if holder.Parent then holder:Destroy() end
    end)
end

function Notifications:Destroy()
    if self.Gui then self.Gui:Destroy(); self.Gui = nil end
end
return Notifications
