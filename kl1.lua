--[[ King Legacy Menu v2 | Delta ]]
if game.PlaceId ~= 4520749081 then
	warn("[KL] Script dành cho King Legacy (4520749081)")
end

local Players      = game:GetService("Players")
local UIS          = game:GetService("UserInputService")
local RunService   = game:GetService("RunService")
local StarterGui   = game:GetService("StarterGui")
local VirtualUser  = game:GetService("VirtualUser")
local plr = Players.LocalPlayer

local function notify(t)
	pcall(function()
		StarterGui:SetCore("SendNotification", {Title = "KL Menu", Text = t, Duration = 3})
	end)
end

local function getChar()
	local c = plr.Character
	if c and c:FindFirstChildOfClass("Humanoid") and c:FindFirstChild("HumanoidRootPart") then
		return c, c:FindFirstChildOfClass("Humanoid"), c.HumanoidRootPart
	end
end

plr.Idled:Connect(function()
	VirtualUser:CaptureController()
	VirtualUser:ClickButton2(Vector2.new())
end)

local okHui, hui = pcall(gethui)
local parent = (okHui and hui) or plr:WaitForChild("PlayerGui")
if parent:FindFirstChild("KLMenu") then parent.KLMenu:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "KLMenu"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = parent

local function drag(frame, handle)
	local dragging, startPos, startInput
	handle.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = true
			startInput = i.Position
			startPos = frame.Position
		end
	end)
	UIS.InputChanged:Connect(function(i)
		if dragging and (i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseMovement) then
			local d = i.Position - startInput
			frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
		end
	end)
	UIS.InputEnded:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = false
		end
	end)
end

-- ===== khung ngang =====
local main = Instance.new("Frame")
main.AnchorPoint = Vector2.new(0.5, 0.5)
main.Size = UDim2.new(0.96, 0, 0, 232)
main.Position = UDim2.new(0.5, 0, 0.5, 0)
main.BackgroundColor3 = Color3.fromRGB(18, 20, 26)
main.BorderSizePixel = 0
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 10)
local st = Instance.new("UIStroke", main)
st.Color = Color3.fromRGB(70, 80, 100)

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 30)
header.BackgroundColor3 = Color3.fromRGB(30, 34, 44)
header.BorderSizePixel = 0
header.Parent = main
Instance.new("UICorner", header).CornerRadius = UDim.new(0, 10)
drag(main, header)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -70, 1, 0)
title.Position = UDim2.fromOffset(10, 0)
title.BackgroundTransparency = 1
title.Font = Enum.Font.GothamBold
title.TextSize = 13
title.TextXAlignment = Enum.TextXAlignment.Left
title.TextColor3 = Color3.fromRGB(120, 200, 255)
title.Text = "KING LEGACY  —  kéo để di chuyển, vuốt ngang để xem hết"
title.Parent = header

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.fromOffset(26, 26)
closeBtn.Position = UDim2.new(1, -30, 0, 2)
closeBtn.BackgroundColor3 = Color3.fromRGB(200, 70, 70)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.new(1, 1, 1)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 12
closeBtn.BorderSizePixel = 0
closeBtn.Parent = header
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 6)

local iconBtn = Instance.new("TextButton")
iconBtn.Size = UDim2.fromOffset(46, 46)
iconBtn.Position = UDim2.new(0, 10, 0.5, -23)
iconBtn.BackgroundColor3 = Color3.fromRGB(28, 32, 42)
iconBtn.Text = "KL"
iconBtn.TextColor3 = Color3.fromRGB(120, 200, 255)
iconBtn.Font = Enum.Font.GothamBold
iconBtn.TextSize = 15
iconBtn.BorderSizePixel = 0
iconBtn.Visible = false
iconBtn.Parent = gui
Instance.new("UICorner", iconBtn).CornerRadius = UDim.new(1, 0)
local ist = Instance.new("UIStroke", iconBtn)
ist.Color = Color3.fromRGB(70, 90, 120)
drag(iconBtn, iconBtn)

closeBtn.MouseButton1Click:Connect(function() main.Visible = false; iconBtn.Visible = true end)
iconBtn.MouseButton1Click:Connect(function() main.Visible = true; iconBtn.Visible = false end)

local list = Instance.new("ScrollingFrame")
list.Size = UDim2.new(1, -10, 1, -36)
list.Position = UDim2.fromOffset(5, 33)
list.BackgroundTransparency = 1
list.BorderSizePixel = 0
list.ScrollBarThickness = 3
list.ScrollingDirection = Enum.ScrollingDirection.X
list.CanvasSize = UDim2.new(0, 0, 0, 0)
list.AutomaticCanvasSize = Enum.AutomaticSize.X
list.Parent = main
local ll = Instance.new("UIListLayout", list)
ll.FillDirection = Enum.FillDirection.Horizontal
ll.Padding = UDim.new(0, 6)

local function mkCol(w)
	local c = Instance.new("Frame")
	c.Size = UDim2.new(0, w, 1, -6)
	c.BackgroundColor3 = Color3.fromRGB(24, 27, 35)
	c.BorderSizePixel = 0
	c.Parent = list
	Instance.new("UICorner", c).CornerRadius = UDim.new(0, 8)
	local p = Instance.new("UIPadding", c)
	p.PaddingTop = UDim.new(0, 5)
	p.PaddingBottom = UDim.new(0, 5)
	p.PaddingLeft = UDim.new(0, 5)
	p.PaddingRight = UDim.new(0, 5)
	local l = Instance.new("UIListLayout", c)
	l.Padding = UDim.new(0, 5)
	return c
end

local function mkBtn(par, text, color, h)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(1, 0, 0, h or 28)
	b.BackgroundColor3 = color or Color3.fromRGB(38, 43, 55)
	b.TextColor3 = Color3.new(1, 1, 1)
	b.Font = Enum.Font.GothamSemibold
	b.TextSize = 11
	b.TextWrapped = true
	b.BorderSizePixel = 0
	b.Text = text
	b.Parent = par
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
	return b
end

local function mkLabel(par, text, color, h)
	local l = Instance.new("TextLabel")
	l.Size = UDim2.new(1, 0, 0, h or 16)
	l.BackgroundTransparency = 1
	l.Font = Enum.Font.GothamBold
	l.TextSize = 10
	l.TextColor3 = color or Color3.fromRGB(130, 145, 170)
	l.TextXAlignment = Enum.TextXAlignment.Left
	l.Text = text
	l.Parent = par
	return l
end

local function onOff(btn, state, txtOn, txtOff, colorOn)
	btn.Text = state and txtOn or txtOff
	btn.BackgroundColor3 = state and (colorOn or Color3.fromRGB(35, 130, 75)) or Color3.fromRGB(38, 43, 55)
end

-- ===== CỘT 1: NGƯỜI CHƠI =====
local colP = mkCol(176)
mkLabel(colP, "NGƯỜI CHƠI")
local selLabel = mkLabel(colP, "Chưa chọn ai", Color3.fromRGB(255, 200, 90))
selLabel.TextTruncate = Enum.TextTruncate.AtEnd

local pick = Instance.new("ScrollingFrame")
pick.Size = UDim2.new(1, 0, 0, 78)
pick.BackgroundColor3 = Color3.fromRGB(16, 18, 24)
pick.BorderSizePixel = 0
pick.ScrollBarThickness = 3
pick.CanvasSize = UDim2.new(0, 0, 0, 0)
pick.AutomaticCanvasSize = Enum.AutomaticSize.Y
pick.Parent = colP
Instance.new("UICorner", pick).CornerRadius = UDim.new(0, 6)
Instance.new("UIListLayout", pick).Padding = UDim.new(0, 3)
local pp = Instance.new("UIPadding", pick)
pp.PaddingTop = UDim.new(0, 3)
pp.PaddingLeft = UDim.new(0, 3)
pp.PaddingRight = UDim.new(0, 3)

local selected, rows, lastSig = nil, {}, ""

local function setSelected(name)
	selected = name
	selLabel.Text = name and ("Chọn: " .. name) or "Chưa chọn ai"
	for n, b in pairs(rows) do
		b.BackgroundColor3 = (n == name) and Color3.fromRGB(45, 110, 70) or Color3.fromRGB(36, 41, 52)
	end
end

local function buildList()
	local names = {}
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= plr then table.insert(names, p.Name) end
	end
	table.sort(names)
	local sig = table.concat(names, "|")
	if sig == lastSig then
		if selected and not rows[selected] then setSelected(nil) end
		return
	end
	lastSig = sig
	for _, v in pairs(rows) do v:Destroy() end
	rows = {}
	for _, n in ipairs(names) do
		local b = Instance.new("TextButton")
		b.Size = UDim2.new(1, 0, 0, 22)
		b.BackgroundColor3 = (n == selected) and Color3.fromRGB(45, 110, 70) or Color3.fromRGB(36, 41, 52)
		b.TextColor3 = Color3.new(1, 1, 1)
		b.Font = Enum.Font.Gotham
		b.TextSize = 10
		b.TextXAlignment = Enum.TextXAlignment.Left
		b.Text = "  " .. n
		b.BorderSizePixel = 0
		b.Parent = pick
		Instance.new("UICorner", b).CornerRadius = UDim.new(0, 5)
		b.MouseButton1Click:Connect(function() setSelected(n) end)
		rows[n] = b
	end
	if selected and not rows[selected] then setSelected(nil) end
end

buildList()
Players.PlayerAdded:Connect(function() task.wait(0.5) buildList() end)
Players.PlayerRemoving:Connect(function() task.wait(0.3) buildList() end)
task.spawn(function()
	while gui.Parent do task.wait(2) buildList() end
end)

local function getTargetChar()
	if not selected then return end
	local p = Players:FindFirstChild(selected)
	if not p then return end
	local c = p.Character
	if c and c:FindFirstChildOfClass("Humanoid") and c:FindFirstChild("HumanoidRootPart") then
		return c, c.HumanoidRootPart
	end
end

-- TELE: giữ vị trí nhiều frame để server không kéo về
local function teleTo()
	local _, myHrp = getChar()
	if not myHrp then return notify("Chưa có nhân vật") end
	local _, tHrp = getTargetChar()
	if not tHrp then return notify("Không tìm thấy người đó (đã chết hoặc rời server)") end
	local _, hum = getChar()
	if hum then hum:ChangeState(Enum.HumanoidStateType.Freefall) end
	task.spawn(function()
		for _ = 1, 34 do
			local _, m = getChar()
			if not m then break end
			local _, t = getTargetChar()
			if t then
				m.CFrame = t.CFrame * CFrame.new(0, 0, 4)
			end
			m.AssemblyLinearVelocity = Vector3.zero
			RunService.Heartbeat:Wait()
		end
	end)
	notify("Tele tới " .. selected)
end

mkBtn(colP, "TELE ĐẾN NGƯỜI CHỌN", Color3.fromRGB(40, 90, 150), 30).MouseButton1Click:Connect(teleTo)

local bringing = false
local bringBtn = mkBtn(colP, "BRING: OFF", Color3.fromRGB(90, 60, 140), 30)

local function stopBring()
	bringing = false
	onOff(bringBtn, false, "", "BRING: OFF", Color3.fromRGB(90, 60, 140))
end

bringBtn.MouseButton1Click:Connect(function()
	if bringing then return stopBring() end
	if not selected then return notify("Chọn người trước đã") end
	local _, t = getTargetChar()
	if not t then return notify("Không tìm thấy người đó") end
	bringing = true
	onOff(bringBtn, true, "STOP BRING", "", Color3.fromRGB(190, 60, 60))
	task.spawn(function()
		local n = 0
		while bringing do
			local _, m = getChar()
			local tc, th = getTargetChar()
			if not m then break end
			if not selected or not Players:FindFirstChild(selected) then break end
			if th then
				th.CFrame = m.CFrame * CFrame.new(0, 0, -4)
				th.AssemblyLinearVelocity = Vector3.zero
				n += 1
				if n % 12 == 0 and tc then
					local h = tc:FindFirstChildOfClass("Humanoid")
					if h then h:MoveTo(m.Position) end
				end
			end
			RunService.Heartbeat:Wait()
		end
		stopBring()
	end)
end)

-- ===== CỘT 2: DI CHUYỂN =====
local colM = mkCol(158)
mkLabel(colM, "DI CHUYỂN")

local fly, flySpeed, upHeld, downHeld = false, 60, false, false
local bv, bg

local function stopFly()
	fly = false
	if bv then bv:Destroy() end
	if bg then bg:Destroy() end
	bv, bg = nil, nil
end

local function startFly()
	local _, _, hrp = getChar()
	if not hrp then return notify("Chưa có nhân vật") end
	fly = true
	bv = Instance.new("BodyVelocity")
	bv.MaxForce = Vector3.new(1e5, 1e5, 1e5)
	bv.Velocity = Vector3.zero
	bv.Parent = hrp
	bg = Instance.new("BodyGyro")
	bg.MaxTorque = Vector3.new(1e5, 1e5, 1e5)
	bg.P = 1500
	bg.Parent = hrp
	task.spawn(function()
		while fly and bv and bv.Parent do
			local cam = workspace.CurrentCamera
			local _, h = getChar()
			local move = Vector3.zero
			if h and h.MoveDirection.Magnitude > 0.05 then
				local lc = cam.CFrame:VectorToObjectSpace(h.MoveDirection)
				move = cam.CFrame:VectorToWorldSpace(Vector3.new(lc.X, 0, lc.Z)).Unit * flySpeed
			end
			if upHeld then move += Vector3.yAxis * flySpeed end
			if downHeld then move -= Vector3.yAxis * flySpeed end
			bv.Velocity = move
			bg.CFrame = cam.CFrame
			RunService.Heartbeat:Wait()
		end
	end)
end

local flyBtn = mkBtn(colM, "Fly: OFF")
flyBtn.MouseButton1Click:Connect(function()
	if fly then stopFly() else startFly() end
	onOff(flyBtn, fly, "Fly: ON", "Fly: OFF")
end)

local upBtn = mkBtn(colM, "Bay Lên", Color3.fromRGB(45, 60, 80), 24)
upBtn.MouseButton1Down:Connect(function() upHeld = true end)
upBtn.MouseButton1Up:Connect(function() upHeld = false end)
local downBtn = mkBtn(colM, "Bay Xuống", Color3.fromRGB(45, 60, 80), 24)
downBtn.MouseButton1Down:Connect(function() downHeld = true end)
downBtn.MouseButton1Up:Connect(function() downHeld = false end)

local ws = 16
mkLabel(colM, "TỐC ĐỘ (16-500)")
local spRow = Instance.new("Frame")
spRow.Size = UDim2.new(1, 0, 0, 26)
spRow.BackgroundTransparency = 1
spRow.Parent = colM

local spBox = Instance.new("TextBox")
spBox.Size = UDim2.fromOffset(50, 26)
spBox.BackgroundColor3 = Color3.fromRGB(48, 55, 70)
spBox.Text = "16"
spBox.PlaceholderText = "16"
spBox.Font = Enum.Font.GothamBold
spBox.TextSize = 12
spBox.TextColor3 = Color3.new(1, 1, 1)
spBox.ClearTextOnFocus = false
spBox.BorderSizePixel = 0
spBox.Parent = spRow
Instance.new("UICorner", spBox).CornerRadius = UDim.new(0, 6)

local function setSpeed(v)
	ws = math.clamp(math.floor(v), 16, 500)
	local _, h = getChar()
	if h then h.WalkSpeed = ws end
	spBox.Text = tostring(ws)
end

local function applyBox()
	local n = tonumber(spBox.Text)
	if n then setSpeed(n) else spBox.Text = tostring(ws) end
end
spBox.FocusLost:Connect(applyBox)

local setBtn = Instance.new("TextButton")
setBtn.Size = UDim2.fromOffset(34, 26)
setBtn.Position = UDim2.fromOffset(54, 0)
setBtn.BackgroundColor3 = Color3.fromRGB(35, 130, 75)
setBtn.Text = "SET"
setBtn.TextColor3 = Color3.new(1, 1, 1)
setBtn.Font = Enum.Font.GothamBold
setBtn.TextSize = 10
setBtn.BorderSizePixel = 0
setBtn.Parent = spRow
Instance.new("UICorner", setBtn).CornerRadius = UDim.new(0, 6)
setBtn.MouseButton1Click:Connect(applyBox)

local rstBtn = Instance.new("TextButton")
rstBtn.Size = UDim2.fromOffset(34, 26)
rstBtn.Position = UDim2.fromOffset(92, 0)
rstBtn.BackgroundColor3 = Color3.fromRGB(60, 70, 95)
rstBtn.Text = "16"
rstBtn.TextColor3 = Color3.new(1, 1, 1)
rstBtn.Font = Enum.Font.GothamBold
rstBtn.TextSize = 10
rstBtn.BorderSizePixel = 0
rstBtn.Parent = spRow
Instance.new("UICorner", rstBtn).CornerRadius = UDim.new(0, 6)
rstBtn.MouseButton1Click:Connect(function() setSpeed(16) end)

-- ===== CỘT 3: ESP =====
local colE = mkCol(150)
mkLabel(colE, "ESP  (tên + mét)")

local tagFolder = Instance.new("Folder", gui)
tagFolder.Name = "Tags"

local function distColor(d)
	if d < 50 then return Color3.fromRGB(90, 230, 120)
	elseif d < 200 then return Color3.fromRGB(255, 210, 90)
	else return Color3.fromRGB(255, 110, 110) end
end

local function setTag(key, adornee, text, dist, offset)
	local tag = tagFolder:FindFirstChild(key)
	if not adornee then
		if tag then tag:Destroy() end
		return
	end
	if not tag then
		tag = Instance.new("BillboardGui")
		tag.Name = key
		tag.Size = UDim2.fromOffset(170, 32)
		tag.AlwaysOnTop = true
		tag.MaxDistance = 2500
		local lbl = Instance.new("TextLabel")
		lbl.Name = "L"
		lbl.Size = UDim2.fromScale(1, 1)
		lbl.BackgroundTransparency = 1
		lbl.Font = Enum.Font.GothamBold
		lbl.TextSize = 12
		lbl.TextStrokeTransparency = 0.25
		lbl.Parent = tag
		tag.Parent = tagFolder
	end
	tag.Adornee = adornee
	tag.StudsOffsetWorldSpace = Vector3.new(0, offset, 0)
	local lbl = tag:FindFirstChild("L")
	lbl.Text = text
	lbl.TextColor3 = distColor(dist)
end

local function clearTags(prefix)
	for _, v in ipairs(tagFolder:GetChildren()) do
		if v.Name:sub(1, #prefix) == prefix then v:Destroy() end
	end
end

local espP, espF, espI = false, false, false

local pBtn = mkBtn(colE, "ESP Người: OFF")
pBtn.MouseButton1Click:Connect(function()
	espP = not espP
	onOff(pBtn, espP, "ESP Người: ON", "ESP Người: OFF")
	if not espP then clearTags("P_") end
end)

local fBtn = mkBtn(colE, "ESP Fruit: OFF")
fBtn.MouseButton1Click:Connect(function()
	espF = not espF
	onOff(fBtn, espF, "ESP Fruit: ON", "ESP Fruit: OFF")
	if not espF then clearTags("F_") end
end)

local iBtn = mkBtn(colE, "ESP Đảo: OFF")
iBtn.MouseButton1Click:Connect(function()
	espI = not espI
	onOff(iBtn, espI, "ESP Đảo: ON", "ESP Đảo: OFF")
	if not espI then clearTags("I_") end
end)

mkBtn(colE, "Tắt hết ESP", Color3.fromRGB(70, 55, 55), 26).MouseButton1Click:Connect(function()
	espP, espF, espI = false, false, false
	onOff(pBtn, false, "", "ESP Người: OFF")
	onOff(fBtn, false, "", "ESP Fruit: OFF")
	onOff(iBtn, false, "", "ESP Đảo: OFF")
	for _, v in ipairs(tagFolder:GetChildren()) do v:Destroy() end
end)

-- quét fruit (cache 2 giây)
local fruitCache = {}
task.spawn(function()
	while gui.Parent do
		if espF then
			local found = {}
			for _, v in ipairs(workspace:GetDescendants()) do
				if #found >= 60 then break end
				if (v:IsA("Model") or v:IsA("Tool")) and v.Name:lower():find("fruit") then
					if not Players:GetPlayerFromCharacter(v) then
						local okp, pos = pcall(function() return v:GetPivot().Position end)
						if okp and pos then
							local part = v:FindFirstChild("Handle") or v.PrimaryPart
							table.insert(found, {name = v.Name, adornee = part or v, pos = pos})
						end
					end
				end
			end
			fruitCache = found
		end
		task.wait(2)
	end
end)

local islandSet = {}
for _, n in ipairs({
	"Starter Island","Shells Town","Orange Town","Syrup Village","Baratie","Arlong Park","Loguetown",
	"Reverse Mountain","Whiskey Peak","Little Garden","Drum Island","Alabasta","Jaya","Skypiea",
	"Long Ring Long Land","Water 7","Enies Lobby","Thriller Bark","Sabaody","Amazon Lily",
	"Impel Down","Marineford","Fishman Island","Punk Hazard","Dressrosa","Zou","Whole Cake Island",
	"Wano","Egghead","Laugh Tale","Skull Island","Zombie Island","Scoo Island","The Shadow","Halloween Island"
}) do islandSet[n:lower()] = true end

-- vòng cập nhật ESP
task.spawn(function()
	while gui.Parent do
		local _, myHrp = getChar()
		if myHrp then
			local myPos = myHrp.Position

			for _, p in ipairs(Players:GetPlayers()) do
				if p ~= plr then
					local key = "P_" .. p.Name
					local c = p.Character
					local hrp = c and c:FindFirstChild("HumanoidRootPart")
					if espP and hrp then
						local d = (hrp.Position - myPos).Magnitude * 0.28
						setTag(key, hrp, p.Name .. "  [" .. math.floor(d) .. "m]", d, 3.2)
					elseif tagFolder:FindFirstChild(key) then
						setTag(key, nil)
					end
				end
			end

			if espF then
				local seen = {}
				for i, f in ipairs(fruitCache) do
					local key = "F_" .. i
					seen[key] = true
					local d = (f.pos - myPos).Magnitude * 0.28
					setTag(key, f.adornee, f.name .. "  [" .. math.floor(d) .. "m]", d, 2.5)
				end
				for _, t in ipairs(tagFolder:GetChildren()) do
					if t.Name:sub(1, 2) == "F_" and not seen[t.Name] then t:Destroy() end
				end
			end

			if espI then
				for _, v in ipairs(workspace:GetChildren()) do
					if v:IsA("Model") and (islandSet[v.Name:lower()] or v.Name:lower():find("island")) then
						local okp, pos = pcall(function() return v:GetPivot().Position end)
						if okp and pos then
							local d = (pos - myPos).Magnitude * 0.28
							setTag("I_" .. v.Name, v, v.Name .. "  [" .. math.floor(d) .. "m]", d, 22)
						end
					end
				end
			end
		end
		task.wait(0.4)
	end
end)

-- ===== CỘT 4: KHÁC =====
local colO = mkCol(120)
mkLabel(colO, "KHÁC")

local infJump = false
UIS.JumpRequest:Connect(function()
	local _, h = getChar()
	if infJump and h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
end)
local ijBtn = mkBtn(colO, "Inf Jump: OFF")
ijBtn.MouseButton1Click:Connect(function()
	infJump = not infJump
	onOff(ijBtn, infJump, "Inf Jump: ON", "Inf Jump: OFF")
end)

local noclip = false
RunService.Stepped:Connect(function()
	if not noclip then return end
	local c = plr.Character
	if not c then return end
	for _, p in ipairs(c:GetDescendants()) do
		if p:IsA("BasePart") then p.CanCollide = false end
	end
end)
local ncBtn = mkBtn(colO, "Noclip: OFF")
ncBtn.MouseButton1Click:Connect(function()
	noclip = not noclip
	onOff(ncBtn, noclip, "Noclip: ON", "Noclip: OFF")
end)

mkBtn(colO, "Rejoin", Color3.fromRGB(60, 70, 95)).MouseButton1Click:Connect(function()
	game:GetService("TeleportService"):Teleport(game.PlaceId, plr)
end)

mkBtn(colO, "Đóng menu", Color3.fromRGB(90, 45, 45)).MouseButton1Click:Connect(function()
	main.Visible = false
	iconBtn.Visible = true
end)

plr.CharacterAdded:Connect(function(c)
	local h = c:WaitForChild("Humanoid", 10)
	if h then h.WalkSpeed = ws end
	stopFly()
	onOff(flyBtn, false, "Fly: ON", "Fly: OFF")
	if bringing then stopBring() end
end)

notify("KL Menu v2 đã load")
