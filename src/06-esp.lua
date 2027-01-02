--// CORES DOS ESP / FOV
local COLOR_VALUES = {
	panel = { a = Color3.fromRGB(255, 24, 48), b = Color3.fromRGB(255, 120, 190) },
	red = { a = Color3.fromRGB(255, 24, 48) },
	pink = { a = Color3.fromRGB(255, 120, 190) },
	white = { a = Color3.fromRGB(255, 255, 255) },
	green = { a = Color3.fromRGB(1, 238, 80) },
	blue = { a = Color3.fromRGB(80, 150, 255) },
	yellow = { a = Color3.fromRGB(255, 220, 80) },
}
local COLOR_ORDER = { "panel", "red", "pink", "white", "green", "blue", "yellow" }

local function colorPick(key, t)
	local v = COLOR_VALUES[key] or COLOR_VALUES.panel
	if v.b then
		return v.a:Lerp(v.b, t or 0.5)
	end
	return v.a
end

-- põe a cor num Frame; no gradiente do painel usa UIGradient vermelho -> rosa
local function applyColorGrad(frame, key)
	local v = COLOR_VALUES[key] or COLOR_VALUES.panel
	local existing = frame:FindFirstChildOfClass("UIGradient")
	if v.b then
		local g = existing
		if not g then
			g = Instance.new("UIGradient", frame)
		end
		g.Rotation = 0
		g.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, v.a),
			ColorSequenceKeypoint.new(1, v.b),
		})
		frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	else
		if existing then existing:Destroy() end
		frame.BackgroundColor3 = v.a
	end
end

-- seletor de cor: bolinhas; a primeira é o gradiente do painel
local function createColorPicker(text, parent, defaultKey, onChange, opts)
	opts = opts or {}
	local isSub = opts.sub == true
	local row = Instance.new("Frame", parent)
	row.Name = isSub and "SubColorRow" or "ColorRow"
	row.Size = UDim2.new(1, -4, 0, isSub and 30 or 42)
	row.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	row.BackgroundTransparency = isSub and 0.12 or 0.05
	row.BorderSizePixel = 0
	corner(row, isSub and 10 or 12)
	stroke(row, C.stroke, 1, 0.45)
	local rowGrad = Instance.new("UIGradient", row)
	rowGrad.Color = CARD_GRAD

	local lbl = Instance.new("TextLabel", row)
	lbl.Text = text
	lbl.Font = Enum.Font.GothamBold
	lbl.TextSize = isSub and 11 or 12
	lbl.TextColor3 = C.muted
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.BackgroundTransparency = 1
	lbl.Size = UDim2.new(1, -190, 1, 0)
	lbl.Position = UDim2.new(0, isSub and 34 or 14, 0, 0)
	row.MouseEnter:Connect(textShine(lbl, row))

	local selected = defaultKey or "panel"
	local swatches = {}

	local function refresh()
		for _, sw in ipairs(swatches) do
			sw.stroke.Transparency = (sw.key == selected) and 0 or 1
		end
	end

	for i, key in ipairs(COLOR_ORDER) do
		local sw = Instance.new("TextButton", row)
		sw.Name = "Sw_" .. key
		sw.Text = ""
		sw.AutoButtonColor = false
		sw.Size = UDim2.new(0, 16, 0, 16)
		sw.Position = UDim2.new(1, -30 - (#COLOR_ORDER - i) * 20, 0.5, -8)
		sw.BorderSizePixel = 0
		corner(sw, 8)
		applyColorGrad(sw, key)
		local st = Instance.new("UIStroke", sw)
		st.Color = Color3.fromRGB(255, 255, 255)
		st.Thickness = 2
		st.Transparency = 1
		st.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		swatches[i] = { key = key, stroke = st }
		sw.MouseButton1Click:Connect(function()
			selected = key
			refresh()
			if onChange then pcall(onChange, key) end
		end)
	end
	refresh()

	descOnTap(row, opts.desc)
	descOnTap(row, opts.desc)
	return { get = function() return selected end, row = row }
end

-- seletor de opcoes em pilulas (ex.: ESP em Players / NPCs / Ambos)
local function createChoiceRow(text, parent, options, defaultKey, onChange, opts)
	opts = opts or {}
	local isSub = opts.sub == true
	local row = Instance.new("Frame", parent)
	row.Name = isSub and "SubChoiceRow" or "ChoiceRow"
	row.Size = UDim2.new(1, -4, 0, isSub and 38 or 54)
	row.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	row.BackgroundTransparency = isSub and 0.12 or 0.05
	row.BorderSizePixel = 0
	corner(row, isSub and 12 or 14)
	stroke(row, C.stroke, 1, 0.45)
	local rowGrad = Instance.new("UIGradient", row)
	rowGrad.Color = CARD_GRAD

	local iconSize = isSub and 16 or 20
	local cardIcon = icon(row, opts.icon or "target", iconSize, C.accent)
	cardIcon.Position = UDim2.new(0, isSub and 34 or 16, 0.5, -iconSize / 2)

	local lbl = Instance.new("TextLabel", row)
	lbl.Name = "Label"
	lbl.Text = text
	lbl.Font = Enum.Font.GothamBold
	lbl.TextSize = isSub and 13 or 14
	lbl.TextColor3 = isSub and C.muted or C.text
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.BackgroundTransparency = 1
	lbl.Size = UDim2.new(0, isSub and 118 or 130, 1, 0)
	lbl.Position = UDim2.new(0, isSub and 60 or 48, 0, 0)
	row.MouseEnter:Connect(textShine(lbl, row))

	local selected = defaultKey or (options[1] and options[1].key)
	local pills = {}
	local total = #options
	local pillW, gap = 62, 6
	local pillH = isSub and 24 or 28
	local pillFont = isSub and 11 or 12

	local function refresh()
		for _, p in ipairs(pills) do
			local on = p.key == selected
			tween(p.btn, 0.14, { BackgroundTransparency = on and 0 or 1 })
			tween(p.st, 0.14, { Transparency = on and 0.15 or 1 })
			p.lbl.TextColor3 = on and Color3.fromRGB(255, 255, 255) or C.muted
		end
	end

	for i, o in ipairs(options) do
		local btn = Instance.new("TextButton", row)
		btn.Name = "Pill_" .. tostring(o.key)
		btn.Text = ""
		btn.AutoButtonColor = false
		btn.Size = UDim2.new(0, pillW, 0, pillH)
		btn.Position = UDim2.new(1, -12 - (total - i + 1) * pillW - (total - i) * gap, 0.5, -pillH / 2)
		btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		btn.BackgroundTransparency = 1
		btn.BorderSizePixel = 0
		corner(btn, 9)
		local bg = Instance.new("UIGradient", btn)
		bg.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(232, 16, 38)),
			ColorSequenceKeypoint.new(0.55, Color3.fromRGB(255, 44, 84)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 118, 158)),
		})
		local st = Instance.new("UIStroke", btn)
		st.Color = Color3.fromRGB(255, 96, 156)
		st.Thickness = 1
		st.Transparency = 1
		st.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

		local pl = Instance.new("TextLabel", btn)
		pl.Name = "Label"
		pl.Text = o.label
		pl.Font = Enum.Font.GothamBold
		pl.TextSize = pillFont
		pl.TextColor3 = C.muted
		pl.BackgroundTransparency = 1
		pl.Size = UDim2.new(1, 0, 1, 0)

		pills[i] = { key = o.key, btn = btn, lbl = pl, st = st }
		btn.MouseButton1Click:Connect(function()
			selected = o.key
			refresh()
			if onChange then pcall(onChange, o.key) end
		end)
	end
	refresh()

	return { get = function() return selected end, row = row }
end

-- seletor com stepper (− valor +) para listas longas (ex.: parte do corpo da mira)
local function createCycleRow(text, parent, options, defaultKey, onChange, opts)
	opts = opts or {}
	local isSub = opts.sub == true
	local row = Instance.new("Frame", parent)
	row.Name = isSub and "SubCycleRow" or "CycleRow"
	row.Size = UDim2.new(1, -4, 0, isSub and 34 or 54)
	row.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	row.BackgroundTransparency = isSub and 0.12 or 0.05
	row.BorderSizePixel = 0
	corner(row, isSub and 12 or 14)
	stroke(row, C.stroke, 1, 0.45)
	local rowGrad = Instance.new("UIGradient", row)
	rowGrad.Color = CARD_GRAD

	local iconSize = isSub and 16 or 20
	local cardIcon = icon(row, opts.icon or "target", iconSize, C.accent)
	cardIcon.Position = UDim2.new(0, isSub and 34 or 16, 0.5, -iconSize / 2)

	local lbl = Instance.new("TextLabel", row)
	lbl.Name = "Label"
	lbl.Text = text
	lbl.Font = Enum.Font.GothamBold
	lbl.TextSize = isSub and 13 or 15
	lbl.TextColor3 = isSub and C.muted or C.text
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.BackgroundTransparency = 1
	lbl.Size = UDim2.new(0, isSub and 118 or 130, 1, 0)
	lbl.Position = UDim2.new(0, isSub and 60 or 48, 0, 0)
	row.MouseEnter:Connect(textShine(lbl, row))

	local stepW = isSub and 132 or 146
	local stepH = isSub and 26 or 30
	local stepper = Instance.new("Frame", row)
	stepper.Name = "Stepper"
	stepper.Size = UDim2.new(0, stepW, 0, stepH)
	stepper.Position = UDim2.new(1, -(stepW + 12), 0.5, -stepH / 2)
	stepper.BackgroundColor3 = Color3.fromRGB(12, 8, 9)
	stepper.BorderSizePixel = 0
	corner(stepper, 9)
	stroke(stepper, C.stroke, 1, 0.5)

	local minus = Instance.new("TextButton", stepper)
	minus.Name = "Minus"
	minus.Text = "−"
	minus.Font = Enum.Font.GothamBold
	minus.TextSize = isSub and 15 or 17
	minus.TextColor3 = C.text
	minus.BackgroundTransparency = 1
	minus.AutoButtonColor = false
	minus.Size = UDim2.new(0, 24, 1, 0)
	minus.Position = UDim2.new(0, 0, 0, 0)

	local valueLabel = Instance.new("TextLabel", stepper)
	valueLabel.Name = "Value"
	valueLabel.Font = Enum.Font.GothamBold
	valueLabel.TextSize = isSub and 11 or 12
	valueLabel.TextColor3 = C.text
	valueLabel.BackgroundTransparency = 1
	valueLabel.TextXAlignment = Enum.TextXAlignment.Center
	valueLabel.Size = UDim2.new(1, -52, 1, 0)
	valueLabel.Position = UDim2.new(0, 26, 0, 0)
	valueLabel.TextTruncate = Enum.TextTruncate.AtEnd

	local plus = Instance.new("TextButton", stepper)
	plus.Name = "Plus"
	plus.Text = "+"
	plus.Font = Enum.Font.GothamBold
	plus.TextSize = isSub and 15 or 17
	plus.TextColor3 = C.text
	plus.BackgroundTransparency = 1
	plus.AutoButtonColor = false
	plus.Size = UDim2.new(0, 24, 1, 0)
	plus.Position = UDim2.new(1, -24, 0, 0)

	local index = 1
	for i, o in ipairs(options) do
		if o.key == defaultKey then index = i break end
	end

	local function refresh(fire)
		local o = options[index]
		if not o then return end
		valueLabel.Text = o.label
		if fire and onChange then pcall(onChange, o.key) end
	end

	minus.MouseButton1Click:Connect(function()
		index = (index - 2) % #options + 1
		refresh(true)
	end)
	plus.MouseButton1Click:Connect(function()
		index = index % #options + 1
		refresh(true)
	end)
	refresh(false)

	descOnTap(row, opts.desc)
	return { get = function() return options[index] and options[index].key end, row = row }
end

-- slider sem switch (para ajustes: distância, suavidade)
local function createSlider(text, parent, min, max, default, opts)
	opts = opts or {}
	local row = Instance.new("Frame", parent)
	row.Name = "SliderRow"
	row.Size = UDim2.new(1, -4, 0, 70)
	row.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	row.BackgroundTransparency = 0.05
	row.BorderSizePixel = 0
	corner(row, 14)
	stroke(row, C.stroke, 1, 0.45)
	local rowGrad = Instance.new("UIGradient", row)
	rowGrad.Color = CARD_GRAD

	local cardIcon = icon(row, opts.icon or "gauge", 20, C.accent)
	cardIcon.Position = UDim2.new(0, 16, 0, 12)

	local label = Instance.new("TextLabel", row)
	label.Name = "Label"
	label.Text = text
	label.Font = Enum.Font.GothamBold
	label.TextSize = 15
	label.TextColor3 = C.text
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.BackgroundTransparency = 1
	label.Size = UDim2.new(1, -140, 0, 22)
	label.Position = UDim2.new(0, 48, 0, 10)
	row.MouseEnter:Connect(textShine(label, row))

	local valueBox = Instance.new("TextBox", row)
	valueBox.Name = "Value"
	valueBox.Font = Enum.Font.GothamBold
	valueBox.TextSize = 13
	valueBox.TextColor3 = C.text
	valueBox.BackgroundColor3 = Color3.fromRGB(12, 8, 9)
	valueBox.BorderSizePixel = 0
	valueBox.TextXAlignment = Enum.TextXAlignment.Center
	valueBox.ClearTextOnFocus = true
	valueBox.Size = UDim2.new(0, 56, 0, 24)
	valueBox.Position = UDim2.new(1, -70, 0, 8)
	corner(valueBox, 7)
	stroke(valueBox, C.stroke, 1, 0.55)

	local track = Instance.new("Frame", row)
	track.Name = "SliderTrack"
	track.Active = true
	track.Size = UDim2.new(1, -64, 0, 8)
	track.Position = UDim2.new(0, 48, 0, 46)
	track.BackgroundColor3 = Color3.fromRGB(52, 38, 44)
	track.BorderSizePixel = 0
	corner(track, 4)

	local fill = Instance.new("Frame", track)
	fill.Name = "Fill"
	fill.Size = UDim2.new(0, 0, 1, 0)
	fill.BackgroundColor3 = C.accent
	fill.BorderSizePixel = 0
	corner(fill, 4)

	local knob = Instance.new("Frame", track)
	knob.Name = "Knob"
	knob.Size = UDim2.new(0, 16, 0, 16)
	knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	knob.BorderSizePixel = 0
	corner(knob, 8)

	local value = default

	local function apply(v, fire)
		if type(v) ~= "number" or v ~= v then v = value end -- recusa "nan"
		v = math.floor(math.clamp(v, min, max) + 0.5)
		value = v
		local alpha = (v - min) / (max - min)
		fill.Size = UDim2.new(alpha, 0, 1, 0)
		knob.Position = UDim2.new(alpha, -8, 0.5, -8)
		valueBox.Text = tostring(v)
		if fire and opts.onValue then pcall(opts.onValue, v) end
	end
	apply(default, false)

	valueBox.FocusLost:Connect(function()
		apply(tonumber(valueBox.Text) or value, true)
	end)

	track.InputBegan:Connect(function(input)
		if activeSlider then return end
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			local scroll = nil
			pcall(function() scroll = row:FindFirstAncestorOfClass("ScrollingFrame") end)
			if scroll then pcall(function() scroll.ScrollingEnabled = false end) end
			activeSlider = { input = input, frame = track, apply = apply, min = min, max = max, scroll = scroll }
			local pos = input.Position
			if pos and track.AbsolutePosition and track.AbsoluteSize then
				local rel = (pos.X - track.AbsolutePosition.X) / math.max(1, track.AbsoluteSize.X)
				apply(min + (max - min) * math.clamp(rel, 0, 1), true)
			end
		end
	end)

	descOnTap(row, opts.desc)
	return { value = function() return value end, row = row }
end

--// ESP E FOV
local ESP_COLORS = { line = "panel", skeleton = "panel", box = "panel", aura = "panel", fov = "panel" }
local espEnabled = false
local espLine, espSkeleton, espBox, espAura = false, false, false, false
local espTargetPlayers = true
local espTargetNpcs = true
local isPlayerAimbotActive = false
local aimbotPlayerVisibleOnly = false
local aimbotNpcVisibleOnly = false
-- parte do corpo onde a mira gruda (R15 e R6)
local BODY_PARTS = {
	{ key = "head", label = "Cabeça", r15 = "Head", r6 = "Head" },
	{ key = "torso", label = "Tronco", r15 = "UpperTorso", r6 = "Torso" },
	{ key = "pelvis", label = "Quadril", r15 = "LowerTorso", r6 = "Torso" },
	{ key = "armL", label = "Braço Esq", r15 = "LeftUpperArm", r6 = "Left Arm" },
	{ key = "armR", label = "Braço Dir", r15 = "RightUpperArm", r6 = "Right Arm" },
	{ key = "legL", label = "Perna Esq", r15 = "LeftUpperLeg", r6 = "Left Leg" },
	{ key = "legR", label = "Perna Dir", r15 = "RightUpperLeg", r6 = "Right Leg" },
}
local aimPartPlayer = "head"
local aimPartNpc = "head"
local fovEnabled = false
local fovSize = 260
local aimbotMaxDist = 1000
local aimbotSmooth = 0.4
local espTracks = {}

local espLayer = Instance.new("Frame", ScreenGui)
espLayer.Name = "EspLayer"
espLayer.Size = UDim2.new(1, 0, 1, 0)
espLayer.BackgroundTransparency = 1
espLayer.BorderSizePixel = 0
espLayer.ZIndex = 3

local function makeSeg(thickness)
	local f = Instance.new("Frame", espLayer)
	f.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	f.BorderSizePixel = 0
	f.AnchorPoint = Vector2.new(0.5, 0.5)
	f.Size = UDim2.new(0, 0, 0, thickness or 1)
	f.Visible = false
	return f
end

-- traça um segmento de reta entre (ax, ay) e (bx, by)
local function placeSeg(seg, ax, ay, bx, by, thickness)
	local dx, dy = bx - ax, by - ay
	local len = math.sqrt(dx * dx + dy * dy)
	if len < 1 then
		seg.Visible = false
		return
	end
	seg.Visible = true
	seg.Size = UDim2.new(0, len, 0, thickness or 1)
	seg.Position = UDim2.new(0, (ax + bx) / 2, 0, (ay + by) / 2)
	seg.Rotation = math.deg(math.atan2(dy, dx))
end

local SKEL_R15 = {
	{ "Head", "UpperTorso" },
	{ "UpperTorso", "LowerTorso" },
	{ "UpperTorso", "LeftUpperArm" },
	{ "UpperTorso", "RightUpperArm" },
	{ "LeftUpperArm", "LeftLowerArm" },
	{ "LeftLowerArm", "LeftHand" },
	{ "RightUpperArm", "RightLowerArm" },
	{ "RightLowerArm", "RightHand" },
	{ "LowerTorso", "LeftUpperLeg" },
	{ "LowerTorso", "RightUpperLeg" },
	{ "LeftUpperLeg", "LeftLowerLeg" },
	{ "LeftLowerLeg", "LeftFoot" },
	{ "RightUpperLeg", "RightLowerLeg" },
	{ "RightLowerLeg", "RightFoot" },
}
local SKEL_R6 = {
	{ "Head", "Torso" },
	{ "Torso", "Left Arm" },
	{ "Torso", "Right Arm" },
	{ "Torso", "Left Leg" },
	{ "Torso", "Right Leg" },
}

local function newTrack()
	local t = { skeleton = {}, highlight = nil }
	t.line = makeSeg(1)
	t.box = { makeSeg(1), makeSeg(1), makeSeg(1), makeSeg(1) }
	applyColorGrad(t.line, ESP_COLORS.line)
	for _, seg in ipairs(t.box) do
		applyColorGrad(seg, ESP_COLORS.box)
	end
	-- V9.28: texto da distancia e barra de vida do alvo
	local distLbl = Instance.new("TextLabel", espLayer)
	distLbl.Name = "Dist"
	distLbl.BackgroundTransparency = 1
	distLbl.Font = Enum.Font.GothamBold
	distLbl.TextSize = 12
	distLbl.TextColor3 = colorPick(ESP_COLORS.aura, 0.9)
	distLbl.Size = UDim2.new(0, 70, 0, 14)
	distLbl.AnchorPoint = Vector2.new(0.5, 0.5)
	distLbl.Text = ""
	distLbl.Visible = false
	t.distLbl = distLbl

	local hpBack = Instance.new("Frame", espLayer)
	hpBack.Name = "HpBack"
	hpBack.BackgroundColor3 = Color3.fromRGB(20, 14, 16)
	hpBack.BackgroundTransparency = 0.35
	hpBack.BorderSizePixel = 0
	hpBack.AnchorPoint = Vector2.new(0, 0.5)
	hpBack.Size = UDim2.new(0, 4, 0, 36)
	hpBack.Visible = false
	local hpFill = Instance.new("Frame", hpBack)
	hpFill.Name = "Fill"
	hpFill.BackgroundColor3 = C.green
	hpFill.BorderSizePixel = 0
	hpFill.AnchorPoint = Vector2.new(0, 1)
	hpFill.Position = UDim2.new(0, 0, 1, 0)
	hpFill.Size = UDim2.new(1, 0, 1, 0)
	t.hpBack = hpBack
	t.hpFill = hpFill
	return t
end

local function hideTrack(t)
	t.line.Visible = false
	for _, seg in ipairs(t.box) do seg.Visible = false end
	for _, seg in ipairs(t.skeleton) do seg.Visible = false end
	if t.highlight then t.highlight.Enabled = false end
	if t.distLbl then t.distLbl.Visible = false end
	if t.hpBack then t.hpBack.Visible = false end
end

local function refreshEspColors()
	for _, t in pairs(espTracks) do
		applyColorGrad(t.line, ESP_COLORS.line)
		for _, seg in ipairs(t.box) do applyColorGrad(seg, ESP_COLORS.box) end
		for _, seg in ipairs(t.skeleton) do applyColorGrad(seg, ESP_COLORS.skeleton) end
		if t.highlight then
			t.highlight.FillColor = colorPick(ESP_COLORS.aura, 0.25)
			t.highlight.OutlineColor = colorPick(ESP_COLORS.aura, 0.85)
		end
		if t.distLbl then t.distLbl.TextColor3 = colorPick(ESP_COLORS.aura, 0.9) end
	end
end

-- pecas visiveis do personagem, em cache por 1 s (evita GetDescendants a cada quadro)
local function charParts(char, trk)
	local now = os.clock()
	if trk and trk.parts and (now - (trk.partsAt or 0)) < 1 then
		return trk.parts
	end
	local list, n = {}, 0
	for _, d in ipairs(char:GetDescendants()) do
		if d:IsA("BasePart") and d.Transparency < 1 then
			n = n + 1
			list[n] = d
		end
	end
	if trk then
		trk.parts = list
		trk.partsAt = now
	end
	return list
end

-- caixa 2D: uma caixa unica por personagem (8 cantos da caixa envolvente no espaco do mundo)
local function projectCharBox(char, cam, trk)
	local lo, hi = nil, nil
	for _, d in ipairs(charParts(char, trk)) do
		local cf, sz = d.CFrame, d.Size
		if d.Parent then
			local hx, hy, hz = sz.X / 2, sz.Y / 2, sz.Z / 2
			local ax = cf:VectorToWorldSpace(Vector3.new(1, 0, 0))
			local ay = cf:VectorToWorldSpace(Vector3.new(0, 1, 0))
			local az = cf:VectorToWorldSpace(Vector3.new(0, 0, 1))
			local p = cf.Position
			local ex = math.abs(ax.X) * hx + math.abs(ay.X) * hy + math.abs(az.X) * hz
			local ey = math.abs(ax.Y) * hx + math.abs(ay.Y) * hy + math.abs(az.Y) * hz
			local ez = math.abs(ax.Z) * hx + math.abs(ay.Z) * hy + math.abs(az.Z) * hz
			local p1 = Vector3.new(p.X - ex, p.Y - ey, p.Z - ez)
			local p2 = Vector3.new(p.X + ex, p.Y + ey, p.Z + ez)
			if not lo then
				lo, hi = p1, p2
			else
				lo = Vector3.new(math.min(lo.X, p1.X), math.min(lo.Y, p1.Y), math.min(lo.Z, p1.Z))
				hi = Vector3.new(math.max(hi.X, p2.X), math.max(hi.Y, p2.Y), math.max(hi.Z, p2.Z))
			end
		end
	end
	if not lo then return false, 0, 0, 0, 0 end

	local minX, minY, maxX, maxY = math.huge, math.huge, -math.huge, -math.huge
	local any = false
	for i = 0, 7 do
		local x = (i % 2 == 0) and lo.X or hi.X
		local y = (math.floor(i / 2) % 2 == 0) and lo.Y or hi.Y
		local z = (math.floor(i / 4) % 2 == 0) and lo.Z or hi.Z
		local sp = cam:WorldToViewportPoint(Vector3.new(x, y, z))
		if sp.Z > 0 then
			any = true
			if sp.X < minX then minX = sp.X end
			if sp.X > maxX then maxX = sp.X end
			if sp.Y < minY then minY = sp.Y end
			if sp.Y > maxY then maxY = sp.Y end
		end
	end
	return any, minX, minY, maxX, maxY
end

--// CACHE DE ALVOS (NPCs com Humanoid, inclusive dentro de pastas)
local npcModels = {}

local function rememberNpcFromHumanoid(hum)
	local model = hum:FindFirstAncestorOfClass("Model")
	if not model then return end
	if Players:GetPlayerFromCharacter(model) then return end
	npcModels[model] = true
end

-- varredura completa: uma vez na carga e ao ligar ESP/aimbot (com folga de 5 s entre uma e outra)
local function scanNpcs()
	for model in pairs(npcModels) do
		if not (model and model.Parent) or Players:GetPlayerFromCharacter(model) then
			npcModels[model] = nil
		end
	end
	for _, v in ipairs(Workspace:GetDescendants()) do
		if v:IsA("Humanoid") then rememberNpcFromHumanoid(v) end
	end
end

local function requestNpcScan()
	local now = os.clock()
	if now - miscTimers.lastNpcScan < 5 then return end
	miscTimers.lastNpcScan = now
	task.spawn(function()
		local ok, err = pcall(scanNpcs)
		if not ok then warn("[CRK] Erro ao listar NPCs: " .. tostring(err)) end
	end)
end

track(Workspace.DescendantAdded:Connect(function(v)
	if v:IsA("Humanoid") then rememberNpcFromHumanoid(v) end
end))
track(Workspace.DescendantRemoving:Connect(function(v)
	if v:IsA("Humanoid") then
		local model = v:FindFirstAncestorOfClass("Model")
		if model then npcModels[model] = nil end
	elseif v:IsA("Model") then
		npcModels[v] = nil
	end
end))
task.delay(0.5, function()
	miscTimers.lastNpcScan = os.clock()
	local ok, err = pcall(scanNpcs)
	if not ok then warn("[CRK] Erro ao listar NPCs: " .. tostring(err)) end
end)

local function updateEsp()
	local cam = Workspace.CurrentCamera
	if not cam then return end
	local vp = cam.ViewportSize
	local centerX, centerY = vp.X / 2, vp.Y / 2

	for char, t in pairs(espTracks) do
		local hum = char and char.Parent and char:FindFirstChildOfClass("Humanoid")
		local root = char and (char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Head"))
		if not (char and hum and hum.Health > 0 and root) then
			hideTrack(t)
		else
			local rp, onScreen = cam:WorldToViewportPoint(root.Position)
			if not onScreen or rp.Z <= 0 then
				hideTrack(t)
			else
				if C.espOpts.distance then
					local d = (root.Position - cam.CFrame.Position).Magnitude
					t.distLbl.Text = tostring(math.floor(d + 0.5)) .. "m"
					t.distLbl.Position = UDim2.new(0, rp.X, 0, rp.Y - 28)
					t.distLbl.Visible = true
				else
					t.distLbl.Visible = false
				end
				if C.espOpts.health then
					local frac = math.clamp((hum.Health or 0) / math.max(1, hum.MaxHealth or 100), 0, 1)
					t.hpBack.Position = UDim2.new(0, rp.X + 26, 0, rp.Y)
					t.hpBack.Visible = true
					t.hpFill.Size = UDim2.new(1, 0, frac, 0)
				else
					t.hpBack.Visible = false
				end
				if espLine then
					placeSeg(t.line, centerX, vp.Y, rp.X, rp.Y, 1)
				else
					t.line.Visible = false
				end

				if espBox then
					local any, minX, minY, maxX, maxY = projectCharBox(char, cam, t)
					if any and maxX > minX and maxY > minY then
						placeSeg(t.box[1], minX, minY, maxX, minY, 1)
						placeSeg(t.box[2], maxX, minY, maxX, maxY, 1)
						placeSeg(t.box[3], maxX, maxY, minX, maxY, 1)
						placeSeg(t.box[4], minX, maxY, minX, minY, 1)
					else
						for _, seg in ipairs(t.box) do seg.Visible = false end
					end
				else
					for _, seg in ipairs(t.box) do seg.Visible = false end
				end

				if espSkeleton then
					local bones = char:FindFirstChild("UpperTorso") and SKEL_R15 or SKEL_R6
					while #t.skeleton < #bones do
						local seg = makeSeg(1)
						applyColorGrad(seg, ESP_COLORS.skeleton)
						t.skeleton[#t.skeleton + 1] = seg
					end
					for i, bone in ipairs(bones) do
						local pa = char:FindFirstChild(bone[1])
						local pb = char:FindFirstChild(bone[2])
						local seg = t.skeleton[i]
						if pa and pb then
							local a = cam:WorldToViewportPoint(pa.Position)
							local b = cam:WorldToViewportPoint(pb.Position)
							if a.Z > 0 and b.Z > 0 then
								placeSeg(seg, a.X, a.Y, b.X, b.Y, 1)
							else
								seg.Visible = false
							end
						else
							seg.Visible = false
						end
					end
					for i = #bones + 1, #t.skeleton do
						t.skeleton[i].Visible = false
					end
				else
					for _, seg in ipairs(t.skeleton) do seg.Visible = false end
				end

				if espAura then
					if not t.highlight then
						local h = Instance.new("Highlight")
						h.Name = "CRKEspAura"
						h.Adornee = char
						h.FillTransparency = 0.6
						h.OutlineTransparency = 0
						h.FillColor = colorPick(ESP_COLORS.aura, 0.25)
						h.OutlineColor = colorPick(ESP_COLORS.aura, 0.85)
						pcall(function() h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop end)
						h.Parent = char
						t.highlight = h
					else
						if t.highlight.Adornee ~= char then t.highlight.Adornee = char end
						t.highlight.Enabled = true
					end
				elseif t.highlight then
					t.highlight.Enabled = false
				end
			end
		end
	end
end

--// LAÇO DO ESP: desenha a cada quadro; a lista de alvos e recriada ~3x por segundo
local espRefreshAt = 0
track(RunService.RenderStepped:Connect(function(dt)
	local anyEsp = espEnabled and (espLine or espSkeleton or espBox or espAura)

	espRefreshAt = espRefreshAt + (dt or 0)
	if espRefreshAt >= 0.33 then
		espRefreshAt = 0
		local wanted = {}
		if anyEsp then
			if espTargetPlayers then
				for _, player in ipairs(Players:GetPlayers()) do
					if player ~= LocalPlayer then
						local skip = false
						if C.espOpts.team and player.Team ~= nil and player.Team == LocalPlayer.Team then skip = true end
						if C.espOpts.ignore[string.lower(player.Name)] then skip = true end
						local char = (not skip) and player.Character or nil
						if char and char.Parent then wanted[char] = true end
					end
				end
			end
			if espTargetNpcs then
				local myChar = LocalPlayer.Character
				for model in pairs(npcModels) do
					if model.Parent and model ~= myChar then
						if Players:GetPlayerFromCharacter(model) then
							npcModels[model] = nil -- virou personagem de jogador: sai do cache
						else
							local hum = model:FindFirstChildOfClass("Humanoid")
							if hum and hum.Health > 0 and not C.espOpts.ignore[string.lower(model.Name)] then wanted[model] = true end
						end
					end
				end
			end
			for char in pairs(wanted) do
				if espTracks[char] == nil then espTracks[char] = newTrack() end
			end
		end
		for char, t in pairs(espTracks) do
			if not wanted[char] then
				hideTrack(t)
				t.line:Destroy()
				for _, seg in ipairs(t.box) do seg:Destroy() end
				for _, seg in ipairs(t.skeleton) do seg:Destroy() end
				if t.highlight then pcall(function() t.highlight:Destroy() end) end
				if t.distLbl then t.distLbl:Destroy() end
				if t.hpBack then t.hpBack:Destroy() end
				espTracks[char] = nil
			end
		end
	end

	if not anyEsp then return end
	if next(espTracks) == nil then return end
	updateEsp()
end))

--// FOV (círculo na tela; o hitbox é só enfeite por enquanto)
local fovCircle = Instance.new("Frame", ScreenGui)
fovCircle.Name = "FovCircle"
fovCircle.AnchorPoint = Vector2.new(0.5, 0.5)
fovCircle.Position = UDim2.new(0.5, 0, 0.5, 0)
fovCircle.Size = UDim2.new(0, fovSize, 0, fovSize)
fovCircle.BackgroundTransparency = 1
fovCircle.BorderSizePixel = 0
fovCircle.ZIndex = 4
fovCircle.Visible = false
local fovCorner = Instance.new("UICorner", fovCircle)
fovCorner.CornerRadius = UDim.new(1, 0)
local fovStroke = Instance.new("UIStroke", fovCircle)
fovStroke.Thickness = 1.5
fovStroke.Transparency = 0.05
fovStroke.Color = colorPick("panel", 0.5)
fovStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

local fovDot = Instance.new("Frame", fovCircle)
fovDot.Name = "Center"
fovDot.AnchorPoint = Vector2.new(0.5, 0.5)
fovDot.Position = UDim2.new(0.5, 0, 0.5, 0)
fovDot.Size = UDim2.new(0, 4, 0, 4)
fovDot.BackgroundColor3 = colorPick("panel", 0.5)
fovDot.BorderSizePixel = 0
corner(fovDot, 2)

--// ANTI-AFK
local antiAfkConn = nil
local function setAntiAfk(state)
	if state then
		if not antiAfkConn then
			local ok, conn = pcall(function()
				return LocalPlayer.Idled:Connect(function()
					pcall(function()
						local vu = game:GetService("VirtualUser")
						vu:CaptureController()
						vu:ClickButton2(Vector2.new())
					end)
				end)
			end)
			if ok then antiAfkConn = conn end
		end
	else
		if antiAfkConn then
			pcall(function() antiAfkConn:Disconnect() end)
			antiAfkConn = nil
		end
	end
end


--// EXTRAS V9.28 (FARM / BUFFS / DEV)
-- Bloco fechado: o nivel principal do chunk ja usa ~197 locals, entao tudo mora numa unica tabela
-- (C.ext) para nao passar do limite de 200 registros do Luau.
do
	local ext = {
		_ = {
			promptSet = {},
			promptNext = 0,
			promptLast = setmetatable({}, { __mode = "k" }),
			collectWords = { "claim", "colet", "collect", "abrir", "open", "pegar", "pick", "take", "grab", "receber", "resgat", "reward", "recompensa", "bau", "báu", "chest", "saque", "loot" },
			flyBV = nil,
			touchStart = nil,
		},
	}
	C.ext = ext

	-- ===== Auto-ProximityPrompt (FARM) =====
	ext.prompt = { enabled = false, radius = 12, filter = "collect" }
	function ext.prompt.matches(p)
		if ext.prompt.filter ~= "collect" then return true end
		local txt = string.lower(tostring(p.ActionText or "") .. " " .. tostring(p.ObjectText or ""))
		for i = 1, #ext._.collectWords do
			if string.find(txt, ext._.collectWords[i], 1, true) then return true end
		end
		return false
	end
	track(Workspace.DescendantAdded:Connect(function(v)
		if v:IsA("ProximityPrompt") then ext._.promptSet[v] = true end
	end))
	task.delay(1, function()
		task.spawn(function()
			local ok, list = pcall(function() return Workspace:GetDescendants() end)
			if not ok or type(list) ~= "table" then return end
			for _, v in ipairs(list) do
				if v:IsA("ProximityPrompt") then ext._.promptSet[v] = true end
			end
		end)
	end)
	function ext.prompt.step()
		if not ext.prompt.enabled then return end
		local now = os.clock()
		if now < ext._.promptNext then return end
		ext._.promptNext = now + 0.35
		local char = LocalPlayer.Character
		local root = char and char:FindFirstChild("HumanoidRootPart")
		if not root then return end
		local center = root.Position
		local radius = ext.prompt.radius
		for p in pairs(ext._.promptSet) do
			local okPart, part = pcall(function() return p.Parent end)
			if not okPart or not part then
				ext._.promptSet[p] = nil
			elseif p.Enabled and part:IsA("BasePart") then
				local d = (part.Position - center).Magnitude
				local maxd = radius
				local okM, m = pcall(function() return p.MaxActivationDistance end)
				if okM and tonumber(m) then maxd = math.min(maxd, m) end
				if d <= maxd and ext.prompt.matches(p) and (now - (ext._.promptLast[p] or 0)) > 0.8 then
					ext._.promptLast[p] = now
					pcall(function() p:InputHoldBegin() end)
					local hold = 0
					local okH, h = pcall(function() return p.HoldDuration end)
					if okH and tonumber(h) then hold = h end
					task.delay(math.max(hold, 0.08), function()
						pcall(function() p:InputHoldEnd() end)
					end)
				end
			end
		end
	end

	-- ===== Monitor / gravador de remotes (FARM + DEV) =====
	ext.remote = {
		records = {},
		users = {},
		active = false,
		installed = false,
		oldNamecall = nil,
		repeatOn = false,
		repeatEvery = 5,
		nextRepeat = 0,
	}
	function ext.remote.fmt(v, depth)
		local t = typeof(v)
		if t == "string" then return string.format("%q", v)
		elseif t == "number" or t == "boolean" then return tostring(v)
		elseif t == "nil" then return "nil"
		elseif t == "Instance" then
			local ok, n = pcall(function() return v:GetFullName() end)
			return ok and n or "Instance"
		elseif t == "table" then
			if (depth or 0) >= 2 then return "{...}" end
			local parts, count = {}, 0
			for k, vv in pairs(v) do
				count = count + 1
				if count > 6 then
					parts[#parts + 1] = "..."
					break
				end
				parts[#parts + 1] = tostring(k) .. "=" .. ext.remote.fmt(vv, (depth or 0) + 1)
			end
			return "{" .. table.concat(parts, ", ") .. "}"
		else
			local ok, s = pcall(tostring, v)
			return ok and s or t
		end
	end
	function ext.remote.fmtArgs(args, count)
		local parts = {}
		for i = 1, count do
			parts[i] = ext.remote.fmt(args[i], 0)
		end
		return table.concat(parts, ", ")
	end
	function ext.remote.code(rec)
		local full = rec.fullName or "?"
		local segs = {}
		for seg in string.gmatch(full, "[^%.]+") do segs[#segs + 1] = seg end
		local head = nil
		if #segs >= 2 then
			local okSrv, srv = pcall(function() return game:GetService(segs[1]) end)
			if okSrv and srv then
				head = string.format('game:GetService("%s")', segs[1])
				for i = 2, #segs do
					head = head .. string.format(':WaitForChild("%s")', segs[i])
				end
			end
		end
		if not head then head = "-- remote: " .. full .. "\n-- " end
		return head .. ":" .. rec.method .. "(" .. rec.argsText .. ")"
	end
	function ext.remote.record(selfObj, method, ...)
		if not ext.remote.active then return end
		local args = table.pack(...)
		local okName, full = pcall(function() return selfObj:GetFullName() end)
		full = okName and full or tostring(selfObj)
		local argsText = ext.remote.fmtArgs(args, args.n)
		local now = os.clock()
		local recs = ext.remote.records
		local last = recs[1]
		if last and last.remote == selfObj and last.method == method and last.argsText == argsText and (now - last.time) < 1.5 then
			last.time = now
			last.count = last.count + 1
			return
		end
		table.insert(recs, 1, {
			remote = selfObj,
			method = method,
			args = args,
			argsCount = args.n,
			argsText = argsText,
			fullName = full,
			time = now,
			count = 1,
		})
		while #recs > 40 do table.remove(recs) end
	end
	function ext.remote.install()
		if ext.remote.installed then return true end
		if type(hookmetamethod) ~= "function" or type(getnamecallmethod) ~= "function" then
			return false, "o executor não tem hookmetamethod"
		end
		ext.remote.oldNamecall = nil
		local ok, res = pcall(function()
			return hookmetamethod(game, "__namecall", function(selfObj, ...)
				local okM, method = pcall(getnamecallmethod)
				if okM and (method == "FireServer" or method == "InvokeServer") then
					pcall(ext.remote.record, selfObj, method, ...)
				end
				local old = ext.remote.oldNamecall
				if old then
					return old(selfObj, ...)
				end
			end)
		end)
		if not ok or type(res) ~= "function" then
			return false, "hook falhou: " .. tostring(res)
		end
		ext.remote.oldNamecall = res
		ext.remote.installed = true
		return true
	end
	function ext.remote.uninstall()
		ext.remote.active = false
		if not ext.remote.installed then return end
		local old = ext.remote.oldNamecall
		if old then
			pcall(function() hookmetamethod(game, "__namecall", old) end)
		end
		ext.remote.installed = false
		ext.remote.oldNamecall = nil
	end
	function ext.remote.want(key, on)
		if on then
			ext.remote.users[key] = true
		else
			ext.remote.users[key] = nil
		end
		if next(ext.remote.users) ~= nil then
			local ok, err = ext.remote.install()
			if not ok then
				ext.remote.users[key] = nil
				return false, err
			end
			ext.remote.active = true
			return true
		end
		ext.remote.uninstall()
		return true
	end
	function ext.remote.repeatOnce(rec)
		rec = rec or ext.remote.records[1]
		if not rec then return false, "nada gravado" end
		local ok = pcall(function()
			if rec.method == "FireServer" then
				rec.remote:FireServer(table.unpack(rec.args, 1, rec.argsCount))
			elseif rec.method == "InvokeServer" then
				rec.remote:InvokeServer(table.unpack(rec.args, 1, rec.argsCount))
			else
				error("método não suportado")
			end
		end)
		if ok then return true end
		return false, "o remote deu erro ao repetir"
	end
	function ext.remote.step()
		if not ext.remote.repeatOn then return end
		local rec = ext.remote.records[1]
		if not rec then return end
		local now = os.clock()
		if now < ext.remote.nextRepeat then return end
		ext.remote.nextRepeat = now + math.max(1, ext.remote.repeatEvery or 5)
		local ok = ext.remote.repeatOnce(rec)
		if not ok then
			ext.remote.repeatOn = false
			pcall(notify, "Remotes", "A repetição parou: o remote deu erro.", C.accent)
		end
	end

	-- ===== Voo (BUFFS) =====
	ext.fly = { active = false, speed = 60, ascendUntil = 0 }
	function ext.fly.stop()
		ext.fly.active = false
		if ext._.flyBV then
			pcall(function() ext._.flyBV:Destroy() end)
			ext._.flyBV = nil
		end
	end
	function ext.fly.step()
		if not ext.fly.active then return end
		local char = LocalPlayer.Character
		local root = char and char:FindFirstChild("HumanoidRootPart")
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if not root or not hum then return end
		if not ext._.flyBV or ext._.flyBV.Parent ~= root then
			if ext._.flyBV then pcall(function() ext._.flyBV:Destroy() end) end
			ext._.flyBV = Instance.new("BodyVelocity")
			ext._.flyBV.Name = "CRKFly"
			ext._.flyBV.MaxForce = Vector3.new(1e5, 1e5, 1e5)
			ext._.flyBV.Velocity = Vector3.new(0, 0, 0)
			ext._.flyBV.Parent = root
		end
		local dir = hum.MoveDirection
		if dir.Magnitude < 0.01 then
			local cam = Workspace.CurrentCamera
			if cam then
				local f = (UIS:IsKeyDown(Enum.KeyCode.W) and 1 or 0) - (UIS:IsKeyDown(Enum.KeyCode.S) and 1 or 0)
				local r = (UIS:IsKeyDown(Enum.KeyCode.D) and 1 or 0) - (UIS:IsKeyDown(Enum.KeyCode.A) and 1 or 0)
				if f ~= 0 or r ~= 0 then
					local look, right = cam.CFrame.LookVector, cam.CFrame.RightVector
					dir = Vector3.new(look.X * f + right.X * r, 0, look.Z * f + right.Z * r)
				end
			end
		end
		local horiz = Vector3.new(dir.X, 0, dir.Z)
		if horiz.Magnitude > 0.01 then horiz = horiz.Unit end
		local speed = ext.fly.speed
		local vy = 0
		if UIS:IsKeyDown(Enum.KeyCode.Space) or os.clock() < ext.fly.ascendUntil then
			vy = speed
		end
		if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then
			vy = -speed
		end
		ext._.flyBV.Velocity = Vector3.new(horiz.X * speed, vy, horiz.Z * speed)
	end
	track(UIS.JumpRequest:Connect(function()
		if ext.fly.active then ext.fly.ascendUntil = os.clock() + 0.35 end
	end))

	-- ===== Pulo infinito (BUFFS) =====
	ext.infJump = { active = false }
	function ext.infJump.step()
		if not ext.infJump.active then return end
		local char = LocalPlayer.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if hum and hum:GetState() == Enum.HumanoidStateType.Freefall then
			hum:ChangeState(Enum.HumanoidStateType.Jumping)
		end
	end

	-- ===== Teleporte no toque (BUFFS, celular) =====
	ext.touchTp = { active = false }
	track(UIS.InputBegan:Connect(function(input, gp)
		if gp or not ext.touchTp.active then
			ext._.touchStart = nil
			return
		end
		if input.UserInputType == Enum.UserInputType.Touch then
			ext._.touchStart = { x = input.Position.X, y = input.Position.Y, t = os.clock() }
		end
	end))
	track(UIS.InputEnded:Connect(function(input)
		if not ext.touchTp.active or not ext._.touchStart or input.UserInputType ~= Enum.UserInputType.Touch then return end
		local st = ext._.touchStart
		ext._.touchStart = nil
		if os.clock() - st.t > 0.35 then return end
		local dx, dy = input.Position.X - st.x, input.Position.Y - st.y
		if dx * dx + dy * dy > 400 then return end
		local cam = Workspace.CurrentCamera
		local char = LocalPlayer.Character
		local root = char and char:FindFirstChild("HumanoidRootPart")
		if not cam or not root then return end
		local ray = cam:ViewportPointToRay(input.Position.X, input.Position.Y)
		local rp = RaycastParams.new()
		if not pcall(function() rp.FilterType = Enum.RaycastFilterType.Exclude end) then
			pcall(function() rp.FilterType = Enum.RaycastFilterType.Blacklist end)
		end
		rp.FilterDescendantsInstances = { char }
		local hit = Workspace:Raycast(ray.Origin, ray.Direction * 4000, rp)
		if hit then
			root.CFrame = CFrame.new(hit.Position + Vector3.new(0, 4, 0))
		end
	end))

	-- ===== Gravidade (DEV) =====
	ext.gravity = { default = nil, active = false }
	function ext.gravity.setG(v)
		if ext.gravity.default == nil then ext.gravity.default = Workspace.Gravity end
		Workspace.Gravity = v
		ext.gravity.active = true
	end
	function ext.gravity.restore()
		if ext.gravity.default ~= nil then
			pcall(function() Workspace.Gravity = ext.gravity.default end)
		end
		ext.gravity.active = false
	end

	-- ===== Ajustes do aimbot (BUFFS) =====
	ext.aim = { predict = 0, autoFire = false, fireInterval = 0.12, nextFire = 0 }

	-- ===== Laço geral dos extras =====
	track(RunService.Stepped:Connect(function()
		ext.prompt.step()
		ext.fly.step()
		ext.infJump.step()
		ext.remote.step()
	end))

	-- ===== Desligar tudo (unloadAll / Resetar tudo) =====
	function ext.stopAll()
		ext.prompt.enabled = false
		ext.fly.stop()
		ext.infJump.active = false
		ext.touchTp.active = false
		ext.remote.repeatOn = false
		ext.remote.users = {}
		ext.remote.uninstall()
		ext.gravity.restore()
	end
end
