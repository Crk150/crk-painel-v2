--// ABAS
-- (dentro de uma funcao: o nivel principal do chunk chega perto dos 200 registros de local do Luau)
local function buildTabs()
local FarmContainer = createTab("farm", "FARM", "Scripts de farm e Reveal Anomaly", 1, "house")
local BuffsContainer = createTab("buffs", "BUFFS", "Movimento, combate e visão", 2, "zap")
local OutrosContainer = createTab("outros", "OUTROS", "Interface e desempenho", 3, "settings")

--// ABA FARM
createSectionLabel("SCRIPTS", FarmContainer, "scroll-text")
-- URL fixada por commit: o script externo nao muda mais sozinho.
-- Para atualizar, troque o hash do commit novo depois de revisar o arquivo.
local URL_INFINITY_YIELD = "https://raw.githubusercontent.com/EdgeIY/infiniteyield/5e45a07b783dd042d0b6f832190a0e831c38f867/source"
createToggle("Infinity Yield", FarmContainer, function(s)
	if s then
		loadstring(game:HttpGet(URL_INFINITY_YIELD))()
		notify("Infinity Yield", "Script carregado", C.green)
	end
end, { isOneTime = true, icon = "infinity" })
local revealSet
local _, _, revealSetFn = createToggle("Reveal Anomaly", FarmContainer, function(s)
	if s then
		startRevealAnomal(function(err)
			if revealSet then revealSet(false, false) end
			notify("Reveal Anomaly", "Não deu: " .. tostring(err), C.accent)
		end)
	else
		stopRevealAnomal()
		notify("Reveal Anomaly", "Desativado", C.muted)
	end
end, { icon = "scan" })
revealSet = revealSetFn

--// ABA BUFFS
createSectionLabel("MOVIMENTO", BuffsContainer, "footprints")
local speedControl = createSliderToggle("Speed Hack", BuffsContainer, 16, 200, 50, {
	icon = "gauge",
	onToggle = function(state)
		if state then
			captureSpeedDefault()
			speedJump.speedActive = true
		else
			restoreSpeed()
			speedJump.speedActive = false
		end
	end,
	onValue = function(v, state)
		if state then
			local hum = getHum()
			if hum then hum.WalkSpeed = v end
		end
	end,
})
local jumpControl = createSliderToggle("Jump Power", BuffsContainer, 50, 300, 100, {
	icon = "rabbit",
	onToggle = function(state)
		if state then
			captureJumpDefault()
			speedJump.jumpActive = true
		else
			restoreJump()
			speedJump.jumpActive = false
		end
	end,
	onValue = function(v, state)
		if state then applyJumpValue(v) end
	end,
})

createToggle("Noclip", BuffsContainer, function(s) isNoclipActive = s end, { icon = "eye" })
createSectionLabel("COMBATE", BuffsContainer, "swords")
createToggle("SpinBot (Anti-Aim)", BuffsContainer, function(s) isSpin = s end, { icon = "crosshair" })
local playerAimSubs, npcAimSubs = {}, {}
createToggle("Player Aimbot", BuffsContainer, function(s)
	isPlayerAimbotActive = s
	for _, r in ipairs(playerAimSubs) do r.Visible = s end
end, { icon = "user" })
do
	local _, row = createToggle("Visible", BuffsContainer, function(s)
		aimbotPlayerVisibleOnly = s
	end, { icon = "eye", sub = true })
	row.Visible = false
	playerAimSubs[#playerAimSubs + 1] = row

	local cyc = createCycleRow("Mira", BuffsContainer, BODY_PARTS, aimPartPlayer, function(k)
		aimPartPlayer = k
	end, { icon = "crosshair", sub = true })
	cyc.row.Visible = false
	playerAimSubs[#playerAimSubs + 1] = cyc.row
end
createToggle("NPC Aimbot (Aggro)", BuffsContainer, function(s)
	isNpcAimbotActive = s
	for _, r in ipairs(npcAimSubs) do r.Visible = s end
	if s then requestNpcScan() end
end, { icon = "skull" })
do
	local _, row = createToggle("Visible", BuffsContainer, function(s)
		aimbotNpcVisibleOnly = s
	end, { icon = "eye", sub = true })
	row.Visible = false
	npcAimSubs[#npcAimSubs + 1] = row

	local cyc = createCycleRow("Mira", BuffsContainer, BODY_PARTS, aimPartNpc, function(k)
		aimPartNpc = k
	end, { icon = "crosshair", sub = true })
	cyc.row.Visible = false
	npcAimSubs[#npcAimSubs + 1] = cyc.row
end
createSlider("Aimbot Distância", BuffsContainer, 50, 2000, 1000, {
	icon = "move",
	onValue = function(v) aimbotMaxDist = v end,
})
createSlider("Aimbot Suavidade", BuffsContainer, 1, 10, 4, {
	icon = "focus",
	onValue = function(v) aimbotSmooth = v / 10 end,
})
createSectionLabel("VISÃO", BuffsContainer, "eye")
createToggle("X-Ray / Walls", BuffsContainer, function(s) setXRay(s) end, { icon = "glasses" })

local espSubRows = {}
local espMasterRow
do
	local getter, row = createToggle("ESP", BuffsContainer, function(s)
		espEnabled = s
		for _, r in ipairs(espSubRows) do
			r.Visible = s
		end
		if s then
			requestNpcScan()
		else
			for _, t in pairs(espTracks) do hideTrack(t) end
		end
	end, { icon = "scan" })
	espMasterRow = row
end

local function addEspRow(row)
	if row then
		row.Visible = false
		espSubRows[#espSubRows + 1] = row
	end
end

-- alvo do ESP: players, NPCs ou os dois (sub-opcao do switch mestre ESP)
do
	local picker = createChoiceRow("ESP em", BuffsContainer, {
		{ key = "players", label = "Players" },
		{ key = "npcs", label = "NPCs" },
		{ key = "both", label = "Ambos" },
	}, (espTargetPlayers and espTargetNpcs) and "both" or (espTargetPlayers and "players" or "npcs"), function(key)
		espTargetPlayers = (key == "players" or key == "both")
		espTargetNpcs = (key == "npcs" or key == "both")
	end, { icon = "target", sub = true })
	addEspRow(picker.row)
end

do
	local _, row = createToggle("ESP Linha", BuffsContainer, function(s) espLine = s end, { icon = "route", sub = true })
	addEspRow(row)
	local pick = createColorPicker("Cor — ESP Linha", BuffsContainer, ESP_COLORS.line, function(k)
		ESP_COLORS.line = k
		refreshEspColors()
	end, { sub = true })
	addEspRow(pick.row)
end

do
	local _, row = createToggle("ESP Esqueleto", BuffsContainer, function(s) espSkeleton = s end, { icon = "bone", sub = true })
	addEspRow(row)
	local pick = createColorPicker("Cor — ESP Esqueleto", BuffsContainer, ESP_COLORS.skeleton, function(k)
		ESP_COLORS.skeleton = k
		refreshEspColors()
	end, { sub = true })
	addEspRow(pick.row)
end

do
	local _, row = createToggle("ESP Caixa", BuffsContainer, function(s) espBox = s end, { icon = "square", sub = true })
	addEspRow(row)
	local pick = createColorPicker("Cor — ESP Caixa", BuffsContainer, ESP_COLORS.box, function(k)
		ESP_COLORS.box = k
		refreshEspColors()
	end, { sub = true })
	addEspRow(pick.row)
end

do
	local _, row = createToggle("ESP Aura", BuffsContainer, function(s) espAura = s end, { icon = "sparkles", sub = true })
	addEspRow(row)
	local pick = createColorPicker("Cor — ESP Aura", BuffsContainer, ESP_COLORS.aura, function(k)
		ESP_COLORS.aura = k
		refreshEspColors()
	end, { sub = true })
	addEspRow(pick.row)
end

createSliderToggle("FOV", BuffsContainer, 60, 600, 260, {
	icon = "target",
	onToggle = function(state)
		fovEnabled = state
		fovCircle.Visible = state
	end,
	onValue = function(v)
		fovSize = v
		fovCircle.Size = UDim2.new(0, v, 0, v)
	end,
})
createColorPicker("Cor do FOV", BuffsContainer, ESP_COLORS.fov, function(k)
	ESP_COLORS.fov = k
	fovStroke.Color = colorPick(k, 0.5)
	fovDot.BackgroundColor3 = colorPick(k, 0.5)
end)

--// ABA OUTROS
createSectionLabel("DESEMPENHO", OutrosContainer, "gauge")
createToggle("Anti Lag Ultra", OutrosContainer, function(s) handleAntiLag(s) end, { icon = "rocket" })
createToggle("FPS e Ping", OutrosContainer, function(s) FpsHUD.Visible = s end, { icon = "bar-chart" })
createToggle("Anti-AFK", OutrosContainer, function(s) setAntiAfk(s) end, { icon = "user" })
createSectionLabel("INTERFACE", OutrosContainer, "monitor")
createToggle("Ocultar ícone", OutrosContainer, function(s)
	if FloatIconRef and FloatIconRef.Parent then
		FloatIconRef.BackgroundTransparency = s and 1 or 0
		FloatIconRef.ImageTransparency = s and 1 or 0
		local st = FloatIconRef:FindFirstChildOfClass("UIStroke")
		if st then st.Enabled = not s end
	end
	if s then
		notify("CRK Painel", "Ícone escondido: RightControl abre e fecha o painel.", C.muted)
	end
end, { icon = "eye-off" })
createToggle("Atalho de teclado", OutrosContainer, function(s)
	keybindsEnabled = s
	for _, box in ipairs(allKeybindBoxes) do
		if box and box.Parent then
			box.Visible = s
		end
	end
end, { icon = "keyboard" })

createActionButton("Encerrar painel", OutrosContainer, function()
	unloadAll()
end, true, "power")

return speedControl, jumpControl
end
local speedControl, jumpControl = buildTabs()

