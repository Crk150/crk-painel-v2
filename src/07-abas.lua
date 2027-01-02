--// ABAS
-- (dentro de uma funcao: o nivel principal do chunk chega perto dos 200 registros de local do Luau)
local function buildTabs()
local FarmContainer = createTab("farm", "FARM", "Scripts de farm e Reveal Anomaly", 1, "house")
local BuffsContainer = createTab("buffs", "BUFFS", "Movimento, combate e visão", 2, "zap")
local OutrosContainer = createTab("outros", "OUTROS", "Interface e desempenho", 3, "settings")
-- aba Dev: criada so para a conta do dono (tema dourado via atributo Tema)
local DevContainer
if isDevOwner then
	local devTab = createTab("dev", "DEV", "Testes do dono", 4, "crown")
	devTab:SetAttribute("Tema", "gold")
	devTab.ScrollBarImageColor3 = C.gold
	DevContainer = devTab
end

--// V9.28: card com caixa de texto + botao OK (usado no "Ignorados" do ESP e no "Rodar Lua" da DEV)
local function createInputRow(text, parent, placeholder, onApply, opts)
	opts = opts or {}
	local isSub = opts.sub == true
	local gold = C.isGoldParent(parent)
	local row = Instance.new("Frame", parent)
	row.Name = isSub and "SubInputRow" or "InputRow"
	row.Size = UDim2.new(1, -4, 0, isSub and 44 or 54)
	row.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	row.BackgroundTransparency = isSub and 0.12 or 0.05
	row.BorderSizePixel = 0
	corner(row, isSub and 12 or 14)
	stroke(row, gold and C.goldDark or C.stroke, 1, 0.45)
	local grad = Instance.new("UIGradient", row)
	grad.Rotation = 0
	grad.Color = gold and C.cardGradGold or CARD_GRAD

	local lbl = Instance.new("TextLabel", row)
	lbl.Name = "Label"
	lbl.Text = text
	lbl.Font = Enum.Font.GothamBold
	lbl.TextSize = isSub and 12 or 13
	lbl.TextColor3 = isSub and C.muted or C.text
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.BackgroundTransparency = 1
	lbl.Size = UDim2.new(1, -16, 0, 16)
	lbl.Position = UDim2.new(0, 14, 0, 5)

	local box = Instance.new("TextBox", row)
	box.Name = "Value"
	box.Font = Enum.Font.GothamBold
	box.TextSize = 12
	box.TextColor3 = C.text
	box.BackgroundColor3 = Color3.fromRGB(12, 8, 9)
	box.BorderSizePixel = 0
	box.Text = ""
	box.PlaceholderText = placeholder or ""
	box.ClearTextOnFocus = false
	box.TextXAlignment = Enum.TextXAlignment.Left
	box.Size = UDim2.new(1, -112, 0, 20)
	box.Position = UDim2.new(0, 14, 0, isSub and 20 or 26)
	corner(box, 6)
	stroke(box, C.stroke, 1, 0.55)

	local btn = Instance.new("TextButton", row)
	btn.Name = "Apply"
	btn.Text = "OK"
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 12
	btn.TextColor3 = gold and Color3.fromRGB(20, 16, 8) or Color3.fromRGB(255, 255, 255)
	btn.BackgroundColor3 = gold and C.gold or C.accent
	btn.AutoButtonColor = false
	btn.Size = UDim2.new(0, 52, 0, 22)
	btn.Position = UDim2.new(1, -64, 0, isSub and 19 or 25)
	corner(btn, 7)

	local function apply()
		if onApply then pcall(onApply, box.Text) end
	end
	btn.MouseButton1Click:Connect(apply)
	box.FocusLost:Connect(function(enter)
		if enter then apply() end
	end)
	descOnTap(row, opts.desc)
	return { row = row, box = box }
end

--// ABA FARM
createSectionLabel("SCRIPTS", FarmContainer, "scroll-text")
-- URL fixada por commit: o script externo nao muda mais sozinho.
-- Para atualizar, troque o hash do commit novo depois de revisar o arquivo.
local URL_INFINITY_YIELD = "https://raw.githubusercontent.com/EdgeIY/infiniteyield/5e45a07b783dd042d0b6f832190a0e831c38f867/source"
createToggle("Infinity Yield", FarmContainer, function(s)
	if s then
		local ok = CRKLog.loadExternal(URL_INFINITY_YIELD)
		notify("Infinity Yield", ok and "Script carregado" or "Não deu pra carregar", ok and C.green or C.accent)
		if not ok then error("Infinity Yield não carregou") end
	end
end, { isOneTime = true, icon = "infinity", desc = "Carrega Script universal de comandos." })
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
end, { icon = "scan", desc = "Destaca as anomalias depois da primeira aparição (shoot the anomaly)." })
revealSet = revealSetFn

-- Xadrez Phonk: hub separado (janela propria), carregado por URL fixada por commit.
-- Desligar o interruptor fecha o hub (getgenv().__CRK_XADREZ_STOP chamado pelo proprio hub).
local URL_XADREZ_HUB = "https://raw.githubusercontent.com/Crk150/crk-painel-v2/7bfdd702cd60aab1cc81e12b81d6f4d7124c51a6/CRK%20Xadrez%20Hub.lua"
createToggle("Xadrez Phonk", FarmContainer, function(s)
	if s then
		-- 1) tenta a URL fixada por commit; 2) se nao der (repo privado / arquivo salvo), usa a copia embutida
		local ok = CRKLog.loadExternal(URL_XADREZ_HUB)
		if not ok and type(C.xadrezHubSrc) == "string" then
			local fn = loadstring(C.xadrezHubSrc)
			ok = type(fn) == "function" and pcall(fn) or false
		end
		notify("Xadrez Phonk", ok and "Hub aberto" or "Não deu pra abrir o Hub", ok and C.green or C.accent)
		if not ok then error("Xadrez Phonk não carregou") end
	else
		local okG, g = pcall(function() return getgenv and getgenv() end)
		if okG and type(g) == "table" and type(g.__CRK_XADREZ_STOP) == "function" then
			pcall(g.__CRK_XADREZ_STOP)
			g.__CRK_XADREZ_STOP = nil
		end
		notify("Xadrez Phonk", "Desativado", C.muted)
	end
end, { icon = "target", desc = "Abre o painel do Xadrez Phonk: melhor lance, seta e ameaças no tabuleiro, lance automático e delay (0.1 a 10 s)." })

--// FARM V9.28: automacao (prompts), remotes e servidor
createSectionLabel("AUTOMAÇÃO", FarmContainer, "zap")
createSliderToggle("Auto Prompt", FarmContainer, 4, 40, 12, {
	icon = "scan",
	desc = "Aperta sozinho os prompts de pegar/abrir (baú, coleta, recompensa) que aparecem num raio em volta do personagem.",
	onToggle = function(state)
		C.ext.prompt.enabled = state
		if state then
			notify("Auto Prompt", "Ligado: prompts de recompensa no raio.", C.green)
		else
			notify("Auto Prompt", "Desativado", C.muted)
		end
	end,
	onValue = function(v) C.ext.prompt.radius = v end,
})
createChoiceRow("Filtro do prompt", FarmContainer, {
	{ key = "collect", label = "Recompensa" },
	{ key = "all", label = "Tudo" },
}, "collect", function(key)
	C.ext.prompt.filter = key
end, { icon = "target", sub = true, desc = "Recompensa = só prompts com texto de coleta (claim, abrir, pegar, receber...). Tudo = qualquer prompt." })

createSectionLabel("REMOTES", FarmContainer, "route")
createToggle("Gravar remotes", FarmContainer, function(s)
	local ok, err = C.ext.remote.want("record", s)
	if s and not ok then
		notify("Remotes", "Não deu: " .. tostring(err), C.accent)
		error("sem hookmetamethod")
	end
	if s then
		notify("Remotes", "Gravando os remotes que o jogo manda.", C.green)
	else
		notify("Remotes", "Gravação parada.", C.muted)
	end
end, { icon = "scan", desc = "Guarda os RemoteEvents que o jogo dispara (nome, argumentos e hora) para repetir depois." })
createSliderToggle("Repetir último remote", FarmContainer, 1, 60, 5, {
	icon = "play",
	desc = "Manda de novo, a cada X segundos, o último remote gravado (ex: abrir baú, resgatar recompensa).",
	onToggle = function(state)
		if state then
			local ok, err = C.ext.remote.want("repeat", true)
			if not ok then
				notify("Remotes", "Não deu: " .. tostring(err), C.accent)
				error("sem hookmetamethod")
			end
			if not C.ext.remote.records[1] then
				notify("Remotes", "Faça a ação no jogo uma vez para gravar o remote.", C.muted)
			end
		else
			C.ext.remote.want("repeat", false)
		end
		C.ext.remote.repeatOn = state
	end,
	onValue = function(v) C.ext.remote.repeatEvery = v end,
})
createActionButton("Repetir uma vez", FarmContainer, function()
	local ok, err = C.ext.remote.repeatOnce()
	notify("Remotes", ok and "Remote repetido." or ("Não deu: " .. tostring(err)), ok and C.green or C.accent)
end, false, "play", "Manda o último remote gravado uma vez.", true)
createActionButton("Copiar último remote", FarmContainer, function()
	local rec = C.ext.remote.records[1]
	if not rec then
		notify("Remotes", "Nada gravado ainda.", C.muted)
		return
	end
	local ok = false
	if setclipboard then ok = pcall(setclipboard, C.ext.remote.code(rec)) end
	notify("Remotes", ok and "Copiado." or "Não consegui copiar.", ok and C.green or C.muted)
end, false, "scroll-text", "Copia o último remote gravado como linha de Lua (para usar em script).", true)

createSectionLabel("SERVIDOR", FarmContainer, "power")
createActionButton("Rejoin (mesma sala)", FarmContainer, function()
	local ok = pcall(function()
		local ts = game:GetService("TeleportService")
		ts:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
	end)
	notify("Servidor", ok and "Rejoin iniciado..." or "Não consegui rejoinar.", ok and C.green or C.accent)
end, false, "play", "Reconecta na mesma sala em que você está agora.", true)

--// ABA BUFFS
createSectionLabel("MOVIMENTO", BuffsContainer, "footprints")
local speedControl = createSliderToggle("Speed Hack", BuffsContainer, 16, 200, 50, {
	icon = "gauge",
	desc = "Ajusta a velocidade de andar (16–200).",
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
	desc = "Ajusta a força do pulo (50–300).",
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

createToggle("Noclip", BuffsContainer, function(s) isNoclipActive = s end, { icon = "eye", desc = "Atravessa paredes e chão." })
local flyControl = createSliderToggle("Voo (Fly)", BuffsContainer, 20, 200, 60, {
	icon = "rocket",
	desc = "Voa: analógico/WASD move, pulo sobe e Ctrl desce (no celular, toque no pulo para subir).",
	onToggle = function(state)
		if state then
			C.ext.fly.active = true
			notify("Voo", "Ligado: analógico/WASD move, pulo sobe.", C.green)
		else
			C.ext.fly.stop()
		end
	end,
	onValue = function(v) C.ext.fly.speed = v end,
})
createToggle("Pulo infinito", BuffsContainer, function(s) C.ext.infJump.active = s end, { icon = "rabbit", desc = "Deixa pular de novo no ar, sem precisar tocar no chão." })
createToggle("Teleporte no toque", BuffsContainer, function(s) C.ext.touchTp.active = s end, { icon = "route", desc = "Toca no chão do mapa e o personagem vai para lá (feito para celular)." })

createSectionLabel("COMBATE", BuffsContainer, "swords")
createToggle("SpinBot (Anti-Aim)", BuffsContainer, function(s) isSpin = s end, { icon = "crosshair", desc = "Gira o personagem para dificultar que te acertem." })
local playerAimSubs, npcAimSubs = {}, {}
createToggle("Player Aimbot", BuffsContainer, function(s)
	isPlayerAimbotActive = s
	for _, r in ipairs(playerAimSubs) do r.Visible = s end
end, { icon = "user", desc = "A mira trava no jogador mais próximo." })
do
	local _, row = createToggle("Visible", BuffsContainer, function(s)
		aimbotPlayerVisibleOnly = s
	end, { icon = "eye", sub = true, desc = "Só em jogador visível." })
	row.Visible = false
	playerAimSubs[#playerAimSubs + 1] = row

	local cyc = createCycleRow("Mira", BuffsContainer, BODY_PARTS, aimPartPlayer, function(k)
		aimPartPlayer = k
	end, { icon = "crosshair", sub = true, desc = "Parte do corpo onde a mira gruda." })
	cyc.row.Visible = false
	playerAimSubs[#playerAimSubs + 1] = cyc.row
end
createToggle("NPC Aimbot (Aggro)", BuffsContainer, function(s)
	isNpcAimbotActive = s
	for _, r in ipairs(npcAimSubs) do r.Visible = s end
	if s then requestNpcScan() end
end, { icon = "skull", desc = "A mira trava no NPC mais próximo." })
do
	local _, row = createToggle("Visible", BuffsContainer, function(s)
		aimbotNpcVisibleOnly = s
	end, { icon = "eye", sub = true, desc = "Só em NPC visível." })
	row.Visible = false
	npcAimSubs[#npcAimSubs + 1] = row

	local cyc = createCycleRow("Mira", BuffsContainer, BODY_PARTS, aimPartNpc, function(k)
		aimPartNpc = k
	end, { icon = "crosshair", sub = true, desc = "Parte do corpo onde a mira gruda." })
	cyc.row.Visible = false
	npcAimSubs[#npcAimSubs + 1] = cyc.row
end
createSlider("Aimbot Distância", BuffsContainer, 50, 2000, 1000, {
	icon = "move",
	desc = "Distância máxima do alvo.",
	onValue = function(v) aimbotMaxDist = v end,
})
createSlider("Aimbot Suavidade", BuffsContainer, 1, 10, 4, {
	icon = "focus",
	desc = "1 = mira brusca, 10 = mira macia.",
	onValue = function(v) aimbotSmooth = v / 10 end,
})
createSlider("Aimbot Predição", BuffsContainer, 0, 100, 0, {
	icon = "move",
	desc = "Adianta o alvo pelo movimento dele (0 = mira na posição atual; 100 = prevê ~0,1 s a cada 100 studs).",
	onValue = function(v) C.ext.aim.predict = v / 100 end,
})
createToggle("Aimbot Auto-atirar", BuffsContainer, function(s) C.ext.aim.autoFire = s end, { icon = "crosshair", desc = "Dá o clique sozinho quando a mira trava no alvo." })

createSectionLabel("VISÃO", BuffsContainer, "eye")
createToggle("X-Ray / Walls", BuffsContainer, function(s) setXRay(s) end, { icon = "glasses", desc = "Deixa paredes transparentes." })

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

do
	local _, row = createToggle("ESP Distância", BuffsContainer, function(s) C.espOpts.distance = s end, { icon = "move", sub = true, desc = "Mostra a distância em metros de cada alvo." })
	addEspRow(row)
end
do
	local _, row = createToggle("ESP Vida", BuffsContainer, function(s) C.espOpts.health = s end, { icon = "gauge", sub = true, desc = "Barra de vida ao lado do alvo." })
	addEspRow(row)
end
do
	local _, row = createToggle("ESP Filtrar time", BuffsContainer, function(s) C.espOpts.team = s end, { icon = "user", sub = true, desc = "Não desenha jogadores do seu time." })
	addEspRow(row)
end
do
	local inp = createInputRow("ESP Ignorados (nomes)", BuffsContainer, "Ex.: Fulano, NPC_Chefe", function(txt)
		local set = {}
		for name in string.gmatch(txt or "", "[^,%s]+") do
			set[string.lower(name)] = true
		end
		C.espOpts.ignore = set
		notify("ESP", "Ignorados: " .. ((txt ~= nil and txt ~= "") and txt or "nenhum"), C.muted)
	end, { sub = true, desc = "Nomes separados por vírgula que o ESP e o aimbot ignoram." })
	addEspRow(inp.row)
end

createSliderToggle("FOV", BuffsContainer, 60, 600, 260, {
	icon = "target",
	desc = "Círculo do alcance do aimbot.",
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
end, { desc = "Cor do círculo do FOV." })

--// ABA OUTROS
createSectionLabel("DESEMPENHO", OutrosContainer, "gauge")
createToggle("Anti Lag Ultra", OutrosContainer, function(s) handleAntiLag(s) end, { icon = "rocket", desc = "Baixa os efeitos do jogo para ganhar FPS." })
createToggle("FPS e Ping", OutrosContainer, function(s) FpsHUD.Visible = s end, { icon = "bar-chart", desc = "Mostra FPS e ping na tela." })
createToggle("Anti-AFK", OutrosContainer, function(s) setAntiAfk(s) end, { icon = "user", desc = "Evita ser expulso por inatividade." })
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
end, { icon = "eye-off", desc = "Esconde o ícone flutuante." })
createToggle("Atalho de teclado", OutrosContainer, function(s)
	keybindsEnabled = s
	for _, box in ipairs(allKeybindBoxes) do
		if box and box.Parent then
			box.Visible = s
		end
	end
end, { icon = "keyboard", desc = "Liga as caixinhas de tecla (PC e mobile)." })

createActionButton("Encerrar painel", OutrosContainer, function()
	showConfirm(unloadAll)
end, true, "power", "Desliga tudo e restaura o jogo.")

--// ABA DEV (so o dono ve): ferramentas de teste do dono
if DevContainer then
	-- card com titulo e texto (usado pelo log interno e pelo status ao vivo)
	local function devCard(parent, height, title)
		local card = Instance.new("Frame", parent)
		card.Name = "DevCard"
		card.Size = UDim2.new(1, -4, 0, height)
		card.BackgroundColor3 = C.card
		card.BackgroundTransparency = 0.05
		card.BorderSizePixel = 0
		corner(card, 14)
		stroke(card, C.stroke, 1, 0.45)
		local grad = Instance.new("UIGradient", card)
		grad.Rotation = 0
		grad.Color = C.cardGradGold

		local head = Instance.new("TextLabel", card)
		head.Name = "Title"
		head.Text = title
		head.Font = Enum.Font.GothamBold
		head.TextSize = 12
		head.TextColor3 = C.gold
		head.TextXAlignment = Enum.TextXAlignment.Left
		head.BackgroundTransparency = 1
		head.Size = UDim2.new(1, -32, 0, 16)
		head.Position = UDim2.new(0, 16, 0, 9)

		local body = Instance.new("TextLabel", card)
		body.Name = "Body"
		body.Text = ""
		body.Font = Enum.Font.Code
		body.TextSize = 11
		body.TextColor3 = C.text
		body.TextXAlignment = Enum.TextXAlignment.Left
		body.TextYAlignment = Enum.TextYAlignment.Top
		body.TextWrapped = true
		body.TextTruncate = Enum.TextTruncate.AtEnd
		body.BackgroundTransparency = 1
		body.Size = UDim2.new(1, -32, 1, -36)
		body.Position = UDim2.new(0, 16, 0, 28)

		return card, body
	end

	-- CONSOLE: esconder o console (padrao ligado para todos) e silenciar scripts externos
	createSectionLabel("CONSOLE", DevContainer, "eye-off")
	local _, _, devHideSet = createToggle("Esconder console", DevContainer, function(s)
		CRKLog.setHidden(s)
		notify("Dev", s and "Console escondido." or "Console visível.", s and C.gold or C.muted)
	end, { icon = "eye-off", desc = "Tira do console os print e warn do painel e dos scripts externos (padrão ligado para todos)." })
	if devHideSet then devHideSet(hideConsoleLogs, false) end

	local _, _, devQuietSet = createToggle("Silenciar scripts externos", DevContainer, function(s)
		CRKLog.setQuietExternal(s)
		notify("Dev", s and "Scripts externos silenciados." or "Scripts externos com console normal.", s and C.gold or C.muted)
	end, { icon = "scroll-text", desc = "Manda o print/warn dos scripts externos para o log interno, sem sair no console." })
	if devQuietSet then devQuietSet(CRKLog.quietExternal, false) end

	local _, _, devKeepSet = createToggle("Manter log entre reexecuções", DevContainer, function(s)
		CRKLog.setKeepLog(s)
		notify("Dev", s and "Log guardado entre reexecuções." or "Log reinicia a cada execução.", s and C.gold or C.muted)
	end, { icon = "scroll-text", desc = "Guarda o log interno no getgenv para ver erros que aconteceram antes da última reexecução do painel." })
	if devKeepSet then devKeepSet(CRKLog.isKeepingLog(), false) end

	-- LOG INTERNO: ultimas linhas do que o painel imprimiu
	local logCard, logBody = devCard(DevContainer, 184, "LOG INTERNO (ULTIMAS LINHAS)")
	local function refreshDevLog()
		local lines = CRKLog.lines()
		local out = {}
		local first = math.max(1, #lines - 5)
		for i = first, #lines do
			local e = lines[i]
			out[#out + 1] = (e.time ~= "" and (e.time .. "  ") or "") .. "[" .. e.level .. "] " .. e.msg
		end
		logBody.Text = (#out > 0) and table.concat(out, "\n") or "(sem registros ainda)"
	end
	refreshDevLog()

	createActionButton("Copiar logs", DevContainer, function()
		local lines = CRKLog.lines()
		local out = {}
		for i = 1, #lines do
			local e = lines[i]
			out[i] = e.time .. " [" .. e.level .. "] " .. e.msg
		end
		local ok = false
		if setclipboard then ok = pcall(setclipboard, table.concat(out, "\n")) end
		notify("Dev", ok and "Logs copiados." or "Não consegui copiar os logs.", ok and C.gold or C.muted)
	end, false, "scroll-text", "Copia o log interno para a área de transferência.", true)

	createActionButton("Exportar logs", DevContainer, function()
		local lines = CRKLog.lines()
		local out = {}
		for i = 1, #lines do
			local e = lines[i]
			out[i] = e.time .. " [" .. e.level .. "] " .. e.msg
		end
		local content = table.concat(out, "\n")
		local ok = false
		if writefile then
			local okW = pcall(writefile, "crk_painel_log.txt", content)
			if okW and readfile then
				-- confere lendo de volta (alguns executores aceitam writefile e nao gravam nada)
				local okR1, a1, b1 = pcall(readfile, "crk_painel_log.txt")
				local okR2, a2, b2 = pcall(readfile, "crk_painel_log.txt", true)
				ok = (okR1 and type(a1) == "string" and #a1 > 0)
					or (okR2 and ((type(a2) == "string" and #a2 > 0) or (a2 == true and type(b2) == "string" and #b2 > 0)))
			elseif okW then
				ok = true
			end
		end
		notify("Dev", ok and "Log salvo em crk_painel_log.txt." or "Não consegui salvar o arquivo.", ok and C.gold or C.muted)
	end, false, "scroll-text", "Salva o log interno em crk_painel_log.txt (usa o writefile do executor).", true)

	createActionButton("Limpar logs", DevContainer, function()
		CRKLog.clear()
		refreshDevLog()
		notify("Dev", "Logs limpos.", C.gold)
	end, false, "close", "Apaga o log interno.", true)

	-- STATUS AO VIVO: le o estado real do jogo e do painel
	createSectionLabel("DIAGNÓSTICO", DevContainer, "monitor")
	local statusCard, statusBody = devCard(DevContainer, 176, "STATUS AO VIVO")

	local fpsFrames, fpsValue = 0, 0
	track(RunService.RenderStepped:Connect(function() fpsFrames = fpsFrames + 1 end))

	local execName = nil
	local function devExecutorName()
		if execName then return execName end
		execName = "?"
		if type(identifyexecutor) == "function" then
			local ok, n = pcall(identifyexecutor)
			if ok and n then execName = tostring(n) end
		end
		return execName
	end

	local function devActiveList()
		local on = {}
		if speedJump.speedActive then on[#on + 1] = "Speed" end
		if speedJump.jumpActive then on[#on + 1] = "Jump" end
		if isNoclipActive then on[#on + 1] = "Noclip" end
		if isSpin then on[#on + 1] = "Spin" end
		if isPlayerAimbotActive then on[#on + 1] = "Aimbot Player" end
		if isNpcAimbotActive then on[#on + 1] = "Aimbot NPC" end
		if espEnabled then on[#on + 1] = "ESP" end
		if fovEnabled then on[#on + 1] = "FOV" end
		if xrayConn then on[#on + 1] = "X-Ray" end
		if antiLag.active then on[#on + 1] = "Anti Lag" end
		if antiAfkConn then on[#on + 1] = "Anti-AFK" end
		if #on == 0 then return "nada" end
		return table.concat(on, ", ")
	end

	local function devStatusText(ping)
		local out = {}
		out[#out + 1] = "Conta: " .. LocalPlayer.Name .. " (ID " .. tostring(LocalPlayer.UserId) .. ")"
		out[#out + 1] = "Lugar: " .. tostring(game.PlaceId) .. "   Executor: " .. devExecutorName()
		local hum = getHum()
		if hum then
			local jumpTxt
			if hum.UseJumpPower then
				jumpTxt = string.format("JumpPower %.0f", hum.JumpPower)
			else
				jumpTxt = string.format("JumpHeight %.0f", hum.JumpHeight)
			end
			out[#out + 1] = string.format("Velocidade: %.0f   %s", hum.WalkSpeed, jumpTxt)
		else
			out[#out + 1] = "Sem personagem vivo agora."
		end
		local char = LocalPlayer.Character
		local root = char and char:FindFirstChild("HumanoidRootPart")
		if root then
			local p = root.Position
			out[#out + 1] = string.format("Posição: %.0f, %.0f, %.0f", p.X, p.Y, p.Z)
		end
		out[#out + 1] = "FPS: " .. tostring(fpsValue) .. "   Ping: " .. (ping >= 0 and (ping .. " ms") or "?")
		out[#out + 1] = "Ligado: " .. devActiveList()
		return table.concat(out, "\n")
	end

	local function refreshDevStatus(ping)
		statusBody.Text = devStatusText(ping)
	end

	local function devPing()
		local ok, p = pcall(function()
			return stats().Network.ServerStatsItem["Data Ping"]:GetValue()
		end)
		if ok and type(p) == "number" then return math.floor(p + 0.5) end
		return -1
	end

	refreshDevStatus(devPing())

	createActionButton("Copiar status", DevContainer, function()
		local ok = false
		if setclipboard then ok = pcall(setclipboard, devStatusText(devPing())) end
		notify("Dev", ok and "Status copiado." or "Não consegui copiar o status.", ok and C.gold or C.muted)
	end, false, "monitor", "Copia o diagnóstico ao vivo (conta, lugar, velocidade, pulo, posição, FPS, ping e o que está ligado).", true)

	local execCard, execBody = devCard(DevContainer, 116, "TESTES DO EXECUTOR")
	execBody.RichText = true
	local function refreshExecTests()
		local caps = CRKLog.getCaps()
		local parts = {}
		for i = 1, #caps do
			local ok = caps[i][2]
			parts[i] = (ok and '<font color="#7CE38B">OK</font> ' or '<font color="#FF5A6E">X</font> ') .. caps[i][1]
		end
		local rows = {}
		for i = 1, #parts, 2 do
			rows[#rows + 1] = parts[i] .. (parts[i + 1] and ("    " .. parts[i + 1]) or "")
		end
		execBody.Text = table.concat(rows, "\n")
	end
	refreshExecTests()

	createActionButton("Testar executor", DevContainer, function()
		refreshExecTests()
		notify("Dev", "Testes do executor atualizados.", C.gold)
	end, false, "scan", "Confere o que o executor suporta (gethui, setfenv, writefile, setclipboard, hookfunction e mais).", true)

	task.spawn(function()
		local last = tick()
		while statusCard.Parent ~= nil do
			task.wait(1)
			local now = tick()
			local dt = now - last
			if dt > 0 then fpsValue = math.floor(fpsFrames / dt + 0.5) end
			fpsFrames = 0
			last = now
			if DevContainer.Visible then
				refreshDevStatus(devPing())
				refreshDevLog()
			end
		end
	end)

	--// V9.28: ferramentas novas da DEV
	createSectionLabel("REMOTES", DevContainer, "route")
	createToggle("Monitor de remotes", DevContainer, function(s)
		local ok, err = C.ext.remote.want("monitor", s)
		if s and not ok then
			notify("Dev", "Não deu: " .. tostring(err), C.accent)
			error("sem hookmetamethod")
		end
		if s then
			notify("Dev", "Monitorando os remotes.", C.gold)
		else
			notify("Dev", "Monitor parado.", C.muted)
		end
	end, { icon = "scan", desc = "Mostra ao vivo os RemoteEvents que o jogo dispara (nome e argumentos)." })
	local remoteCard, remoteBody = devCard(DevContainer, 150, "REMOTES AO VIVO (ULTIMOS)")
	local function refreshRemoteCard()
		local recs = C.ext.remote.records
		local out = {}
		for i = 1, math.min(5, #recs) do
			local r = recs[i]
			local nm = r.fullName or "?"
			local short = string.match(nm, "([^%.]+)$") or nm
			out[#out + 1] = short .. ":" .. r.method .. "(" .. (r.argsText or "") .. ")" .. (r.count > 1 and ("  x" .. r.count) or "")
		end
		remoteBody.Text = (#out > 0) and table.concat(out, "\n") or "(nenhum remote ainda)"
	end
	refreshRemoteCard()
	task.spawn(function()
		while remoteCard.Parent ~= nil do
			task.wait(0.5)
			if DevContainer.Visible then refreshRemoteCard() end
		end
	end)
	createActionButton("Copiar último remote", DevContainer, function()
		local rec = C.ext.remote.records[1]
		if not rec then
			notify("Dev", "Nada gravado ainda.", C.muted)
			return
		end
		local ok = false
		if setclipboard then ok = pcall(setclipboard, C.ext.remote.code(rec)) end
		notify("Dev", ok and "Copiado." or "Não consegui copiar.", ok and C.gold or C.muted)
	end, false, "scroll-text", "Copia o último remote gravado como linha de Lua.", true)
	createActionButton("Repetir último remote", DevContainer, function()
		local ok, err = C.ext.remote.repeatOnce()
		notify("Dev", ok and "Remote repetido." or ("Não deu: " .. tostring(err)), ok and C.gold or C.accent)
	end, false, "play", "Manda o último remote gravado de novo.", true)
	createActionButton("Limpar remotes", DevContainer, function()
		table.clear(C.ext.remote.records)
		refreshRemoteCard()
		notify("Dev", "Remotes limpos.", C.gold)
	end, false, "close", "Apaga a lista de remotes gravados.", true)

	createSectionLabel("EXECUTAR LUA", DevContainer, "play")
	createInputRow("Rodar Lua (resultado vai pro log)", DevContainer, "print(1 + 1)", function(code)
		if code == nil or code == "" then return end
		if type(loadstring) ~= "function" then
			notify("Dev", "Este executor não tem loadstring.", C.accent)
			return
		end
		local fn, err = loadstring(code)
		if type(fn) ~= "function" then
			CRKLog.add("erro", "Lua: " .. tostring(err))
			notify("Dev", "Não compilei: " .. tostring(err), C.accent)
			refreshDevLog()
			return
		end
		local ok, res = pcall(fn)
		if ok then
			CRKLog.add("info", "Lua ok: " .. tostring(res))
			notify("Dev", "Rodou: " .. tostring(res), C.gold)
		else
			CRKLog.add("erro", "Lua erro: " .. tostring(res))
			notify("Dev", "Deu erro: " .. tostring(res), C.accent)
		end
		refreshDevLog()
	end, { icon = "play", desc = "Roda um pedaço de Lua na hora; o resultado aparece no log interno." })

	createSectionLabel("MUNDO", DevContainer, "gauge")
	local gravControl
	gravControl = createSliderToggle("Gravidade", DevContainer, 20, 400, 196, {
		icon = "gauge",
		desc = "Ajusta a gravidade do lugar (padrão 196). Desligar volta ao normal.",
		onToggle = function(state)
			if state then
				C.ext.gravity.setG(gravControl and gravControl.value() or 196)
			else
				C.ext.gravity.restore()
			end
		end,
		onValue = function(v, state)
			if state then C.ext.gravity.setG(v) end
		end,
	})

	createSectionLabel("TELEPORTE", DevContainer, "route")
	local tpList = Instance.new("Frame", DevContainer)
	tpList.Name = "DevPlayerList"
	tpList.Size = UDim2.new(1, -4, 0, 0)
	tpList.BackgroundTransparency = 1
	tpList.BorderSizePixel = 0
	tpList.ClipsDescendants = false
	local tpLayout = Instance.new("UIListLayout", tpList)
	tpLayout.Padding = UDim.new(0, 4)
	tpLayout.SortOrder = Enum.SortOrder.LayoutOrder

	local function buildPlayerRows()
		for _, ch in ipairs(tpList:GetChildren()) do
			if ch:IsA("TextButton") then ch:Destroy() end
		end
		local idx = 0
		for _, pl in ipairs(Players:GetPlayers()) do
			if pl ~= LocalPlayer then
				idx = idx + 1
				local btn = Instance.new("TextButton", tpList)
				btn.Name = "TP_" .. tostring(idx)
				btn.LayoutOrder = idx
				btn.Size = UDim2.new(1, 0, 0, 30)
				btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				btn.BackgroundTransparency = 0.06
				btn.AutoButtonColor = false
				btn.Text = "TP  " .. pl.Name
				btn.Font = Enum.Font.GothamBold
				btn.TextSize = 13
				btn.TextColor3 = C.text
				btn.TextXAlignment = Enum.TextXAlignment.Left
				corner(btn, 10)
				stroke(btn, C.goldDark, 1, 0.5)
				local pad = Instance.new("UIPadding", btn)
				pad.PaddingLeft = UDim.new(0, 12)
				btn.MouseButton1Click:Connect(function()
					local myChar = LocalPlayer.Character
					local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
					local tChar = pl.Character
					local tRoot = tChar and tChar:FindFirstChild("HumanoidRootPart")
					if myRoot and tRoot then
						myRoot.CFrame = CFrame.new(tRoot.Position + Vector3.new(4, 0, 0))
						notify("Dev", "Teleportado para " .. pl.Name, C.gold)
					else
						notify("Dev", "Sem personagem de " .. pl.Name .. " agora.", C.muted)
					end
				end)
			end
		end
		tpList.Size = UDim2.new(1, -4, 0, math.max(1, idx) * 34)
	end
	buildPlayerRows()
	local lastTpSig = ""
	task.spawn(function()
		while tpList.Parent ~= nil do
			task.wait(1.5)
			if DevContainer.Visible then
				local parts = {}
				for _, pl in ipairs(Players:GetPlayers()) do
					if pl ~= LocalPlayer then parts[#parts + 1] = pl.Name end
				end
				local sig = table.concat(parts, ",")
				if sig ~= lastTpSig then
					lastTpSig = sig
					buildPlayerRows()
				end
			end
		end
	end)
	createActionButton("Ir para o NPC mais próximo", DevContainer, function()
		local myChar = LocalPlayer.Character
		local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
		if not myRoot then
			notify("Dev", "Sem personagem agora.", C.muted)
			return
		end
		local best, bestD = nil, math.huge
		for model in pairs(npcModels) do
			if model.Parent and model ~= myChar and not Players:GetPlayerFromCharacter(model) then
				local r = model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Head")
				if r then
					local d = (r.Position - myRoot.Position).Magnitude
					if d < bestD then
						bestD = d
						best = r
					end
				end
			end
		end
		if best then
			myRoot.CFrame = CFrame.new(best.Position + Vector3.new(4, 0, 0))
			notify("Dev", string.format("Teleportado para o NPC a %.0f studs.", bestD), C.gold)
		else
			notify("Dev", "Nenhum NPC encontrado.", C.muted)
		end
	end, false, "skull", "Vai para o NPC mais próximo (usa a lista de NPCs do ESP/aimbot).", true)

	-- TESTES
	createSectionLabel("TESTES", DevContainer, "crown")
	createActionButton("Simular erro (teste)", DevContainer, function()
		warn("[CRK] Erro simulado na aba Dev")
		refreshDevLog()
		notify("Dev", "Erro simulado: veja o log interno.", C.gold)
	end, false, "alert", "Gera um warn de teste para conferir o log interno.", true)

	createActionButton("Resetar tudo", DevContainer, function()
		local fails = 0
		for _, reset in ipairs(C.toggleResets) do
			if not pcall(reset) then fails = fails + 1 end
		end
		pcall(function() C.ext.gravity.restore() end)
		if fails == 0 then
			notify("Dev", "Tudo desligado e o jogo restaurado.", C.gold)
		else
			notify("Dev", "Reset com falha em " .. fails .. " função(ões).", C.accent)
		end
	end, false, "power", "Desliga todas as funções e restaura o jogo, sem fechar o painel.", true)

	createActionButton("Reexecutar painel", DevContainer, function()
		local url = "https://raw.githubusercontent.com/Crk150/crk-painel-v2/main/CRK%20Painel%20V2.lua"
		-- baixa e compila primeiro: se falhar, o painel atual continua aberto
		local okD, fn = pcall(function()
			local f = loadstring(game:HttpGet(url))
			if type(f) ~= "function" then error("loadstring falhou") end
			return f
		end)
		if not okD or type(fn) ~= "function" then
			warn("[CRK] Não consegui reexecutar o painel: " .. tostring(fn))
			notify("Dev", "Não consegui baixar a nova versão.", C.accent)
			return
		end
		pcall(unloadAll)
		task.wait()
		local okR, err = pcall(fn)
		if not okR then warn("[CRK] Não consegui reexecutar o painel: " .. tostring(err)) end
	end, false, "play", "Recarrega o painel pelo mesmo link do loader.", true)
end

return speedControl, jumpControl
end
local speedControl, jumpControl = buildTabs()

--// COPIA EMBUTIDA DO CRK XADREZ HUB (arquivo "CRK Xadrez Hub.lua" na raiz do repo)
-- O card "Xadrez Phonk" da FARM tenta carregar pela URL fixada; se nao der (repositorio privado ou
-- painel rodando de arquivo salvo), usa esta copia. Se mudar o hub, gere esta copia de novo.
C.xadrezHubSrc = [======[
--// CRK XADREZ HUB - melhores lances para o jogo Xadrez Phonk (Roblox)
-- Versao 2.0 - script separado, carregado pela aba FARM do CRK Painel V2 (mini menu no estilo do painel).
-- Leitura feita para o Phonk Chess: PlayerGui -> ForkStudy -> Backdrop -> Stage -> Board
-- (pecas "e2_wp"/"e2_bn", atributos PlayerSide/Turn/Ply/State/MatchOver/HomeOpen do ForkStudy)
-- e seta do melhor lance desenhada em cima do tabuleiro do jogo (overlay proprio).
-- Janela propria (Hub). Fecha com getgenv().__CRK_XADREZ_STOP() quando o interruptor da FARM e desligado.
--
-- O que faz:
--   * le o tabuleiro do jogo (FEN em attribute/StringValue, casas a1..h8 em GUI ou no 3D, grade 8x8 de 64 celulas, ou pecas no 3D)
--   * se nao achar no jogo, tem o modo manual: cole uma FEN que ele analisa do mesmo jeito
--   * motor de xadrez proprio (minimax com poda alfa-beta, quiescencia, avaliacao por material + tabelas)
--   * mostra o melhor lance (casa a casa e em notacao de xadrez), a vantagem, e destaca/joga no tabuleiro
--   * "Diagnostico" lista o que a leitura encontrou no jogo (pecas, mapa das casas, ajuste da barra de topo, FEN)
--   * o lance automatico manda o proprio pedido que o jogo manda ao clicar:
--     ChessBattle:FireServer("move", idDaPartida, ply, origem, destino, promocao). O id da partida e o
--     ply vem dos eventos do ChessBattle (start/move) e do atributo Ply do ForkStudy; o servidor
--     responde com os mesmos eventos que atualizam o tabuleiro. Funciona com o mouse parado e no
--     celular, onde o clique simulado nao chega no jogo (e nao depende da barra de topo)
--   * se o remote nao der (sem o id da partida, servidor recusou), cai no clique na tela e testa os dois
--     modos de coordenada (com e sem o ajuste da barra de topo), guardando qual funcionou
--   * visual verde e preto com gradiente/borda pulsando, icone flutuante que abre/fecha o painel
--   * o icone flutuante usa a arte da rainha (xadrez-icone.png / xadrez-icone.rgba no repositorio, recortada
--     em circulo com aro verde): tenta writefile + getcustomasset e, se nao tiver, monta a imagem com o
--     EditableImage do Roblox (AssetService:CreateEditableImage + WritePixelsBuffer + Content) — Arceus X
--     e afins; se nada disso der, o botao fica com o simbolo ICON_SYMBOL. Arrasta pelo canto e toca para abrir/fechar
--   * o hub e a seta ficam com DisplayOrder no maximo (2147483640/2147483647): a tela do jogo que
--     aparece por cima quando comeca partida nova nao cobre mais o painel nem os icones
--   * o motor lembra das posicoes ja vistas na partida (pecas + vez + roque + en passant): o lance que
--     repete a mesma posicao pela 2a vez leva uma penalidade leve e pela 3a vez (empate) fica valendo 0,
--     para de ficar repetindo/shuffling de pecas
--   * motor mais forte: avaliacao com estrutura de peoes (dobrados, isolados, passados), torres em coluna
--     aberta/setima, escudo do rei e rei centralizado no final; busca com killers/history e poda delta na
--     quiescencia; niveis Amateur (2,5 s), Medium (7 s) e Max (15 s) - espera mais para responder em vez
--     de jogar lance fraco
--   * o Lance automatico ja comeca ligado (sem precisar ligar na mao)
--   * botoes + / - ao lado do X para aumentar e diminuir o painel; delay do lance em caixinha de texto (0.1 a 10 s)
--
-- Aviso: e um auxiliar de estudo/partidas casuais contra bot; use com bom senso.

local HUB_VERSION = "2.0"

-- se ja existir um hub aberto, fecha antes de abrir de novo
-- (variavel global de verdade: o painel le pelo getgenv dele; e a aba FARM liga/desliga por ela)
if type(__CRK_XADREZ_STOP) == "function" then
	pcall(__CRK_XADREZ_STOP)
	__CRK_XADREZ_STOP = nil
end

local task_wait = (task and task.wait) or wait
local task_spawn = (task and task.spawn) or spawn
local task_delay = (task and task.delay) or delay

local function now()
	return os.clock and os.clock() or tick()
end

--// PALETA (verde e preto, com gradiente)
local C = {
	bg = Color3.fromRGB(6, 13, 9),
	card = Color3.fromRGB(13, 27, 19),
	cardHover = Color3.fromRGB(19, 40, 28),
	stroke = Color3.fromRGB(38, 96, 66),
	text = Color3.fromRGB(236, 250, 242),
	muted = Color3.fromRGB(140, 172, 154),
	accent = Color3.fromRGB(52, 224, 122),
	accent2 = Color3.fromRGB(18, 122, 68),
	green = Color3.fromRGB(52, 224, 122),
	track = Color3.fromRGB(18, 34, 26),
	lightSq = Color3.fromRGB(214, 194, 168),
	darkSq = Color3.fromRGB(118, 86, 72),
	mark = Color3.fromRGB(52, 224, 122),
}

local Services = {}
do
	local names = { "Players", "ReplicatedStorage", "TweenService", "UserInputService", "VirtualInputManager", "VirtualUser", "CoreGui" }
	for _, n in ipairs(names) do
		local ok, s = pcall(function() return game:GetService(n) end)
		if ok then Services[n] = s end
	end
end
local LocalPlayer = Services.Players and Services.Players.LocalPlayer
local TweenService = Services.TweenService

--==============================================================================
-- 1) MOTOR DE XADREZ (Lua puro)
--==============================================================================

--// MOTOR DE XADREZ (Lua puro; roda igual em Luau e Lua 5.3)
-- Regras completas: roque, en passant, promocao, xeque, mate e afogamento.
local Xadrez = {}
do
	local function sqName(sq)
		local f = sq % 8
		local r = math.floor(sq / 8)
		return string.sub("abcdefgh", f + 1, f + 1) .. tostring(r + 1)
	end

	local function nameSq(name)
		local file = string.find("abcdefgh", string.lower(string.sub(name, 1, 1)), 1, true)
		local rank = tonumber(string.sub(name, 2, 2))
		if not file or not rank or rank < 1 or rank > 8 then return nil end
		return (rank - 1) * 8 + (file - 1)
	end

	local function isWhite(p) return p ~= nil and p == string.upper(p) end
	local function isBlack(p) return p ~= nil and p ~= string.lower(p) end
	local function colorOf(p) return p == string.upper(p) and "w" or "b" end
	local function pieceOf(p) return string.lower(p) end

	-- tabuleiro 0..63: sq = (rank-1)*8 + file (a1 = 0, h8 = 63)
	local function newState()
		return {
			b = {
				[0] = "R", [1] = "N", [2] = "B", [3] = "Q", [4] = "K", [5] = "B", [6] = "N", [7] = "R",
				[8] = "P", [9] = "P", [10] = "P", [11] = "P", [12] = "P", [13] = "P", [14] = "P", [15] = "P",
				[48] = "p", [49] = "p", [50] = "p", [51] = "p", [52] = "p", [53] = "p", [54] = "p", [55] = "p",
				[56] = "r", [57] = "n", [58] = "b", [59] = "q", [60] = "k", [61] = "b", [62] = "n", [63] = "r",
			},
			turn = "w",
			c = { K = true, Q = true, k = true, q = true },
			ep = -1,
			half = 0,
			full = 1,
		}
	end

	local FEN_START = "rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1"

	local function fromFEN(fen)
		fen = string.gsub(fen, "^%s+", "")
		fen = string.gsub(fen, "%s+$", "")
		local spd = string.find(fen, " ", 1, true)
		local placement = spd and string.sub(fen, 1, spd - 1) or fen
		local rest = spd and string.sub(fen, spd + 1) or "w KQkq - 0 1"
		local rows = {}
		for row in string.gmatch(placement, "[^/]+") do rows[#rows + 1] = row end
		if #rows ~= 8 then return nil, "FEN invalida: precisa de 8 fileiras separadas por /" end
		local st = { b = {}, turn = "w", c = { K = false, Q = false, k = false, q = false }, ep = -1, half = 0, full = 1 }
		for i = 1, 8 do
			local r = 8 - i -- fileira 8 em cima
			local f = 0
			local row = rows[i]
			local j = 1
			while j <= #row do
				local ch = string.sub(row, j, j)
				if ch == " " then break end
				if string.match(ch, "%d") then
					f = f + tonumber(ch)
				elseif string.find("pnbrqkPNBRQK", ch, 1, true) then
					if f > 7 then return nil, "FEN invalida: fileira com pecas demais" end
					st.b[r * 8 + f] = ch
					f = f + 1
				else
					return nil, "FEN invalida: caractere '" .. ch .. "'"
				end
				j = j + 1
			end
			if f ~= 8 then return nil, "FEN invalida: fileira " .. i .. " nao tem 8 casas" end
		end
		local fields = {}
		for part in string.gmatch(rest, "%S+") do fields[#fields + 1] = part end
		if fields[1] == "b" then st.turn = "b" elseif fields[1] ~= "w" then return nil, "FEN invalida: vez invalida" end
		local cast = fields[2] or "-"
		if string.find(cast, "K", 1, true) then st.c.K = true end
		if string.find(cast, "Q", 1, true) then st.c.Q = true end
		if string.find(cast, "k", 1, true) then st.c.k = true end
		if string.find(cast, "q", 1, true) then st.c.q = true end
		local epf = fields[3]
		if epf and epf ~= "-" then
			local sq = nameSq(epf)
			if sq then st.ep = sq end
		end
		st.half = tonumber(fields[4] or "0") or 0
		st.full = tonumber(fields[5] or "1") or 1
		-- confere se ha rei dos dois lados
		local wk, bk = false, false
		for _, p in pairs(st.b) do
			if p == "K" then wk = true elseif p == "k" then bk = true end
		end
		if not wk or not bk then return nil, "FEN invalida: falta rei de um dos lados" end
		return st
	end

	local function toFEN(st)
		local out = {}
		for r = 7, 0, -1 do
			local row, empty = {}, 0
			for f = 0, 7 do
				local p = st.b[r * 8 + f]
				if p then
					if empty > 0 then row[#row + 1] = tostring(empty); empty = 0 end
					row[#row + 1] = p
				else
					empty = empty + 1
				end
			end
			if empty > 0 then row[#row + 1] = tostring(empty) end
			out[#out + 1] = table.concat(row)
		end
		local cast = ""
		if st.c.K then cast = cast .. "K" end
		if st.c.Q then cast = cast .. "Q" end
		if st.c.k then cast = cast .. "k" end
		if st.c.q then cast = cast .. "q" end
		if cast == "" then cast = "-" end
		local ep = st.ep >= 0 and sqName(st.ep) or "-"
		return table.concat(out, "/") .. " " .. st.turn .. " " .. cast .. " " .. ep .. " " .. tostring(st.half) .. " " .. tostring(st.full)
	end

	local KNIGHT_D = { -17, -15, -10, -6, 6, 10, 15, 17 }
	local KING_D = { -9, -8, -7, -1, 1, 7, 8, 9 }
	local BISHOP_D = { -9, -7, 7, 9 }
	local ROOK_D = { -8, -1, 1, 8 }

	local function onBoard(f, r) return f >= 0 and f <= 7 and r >= 0 and r <= 7 end

	local function isAttacked(st, sq, byColor)
		local b = st.b
		local f = sq % 8
		local r = math.floor(sq / 8)
		-- peoes
		if byColor == "w" then
			-- peao branco em (f-1, r-1) ou (f+1, r-1) ataca sq
			if r >= 1 then
				if f >= 1 and b[(r - 1) * 8 + (f - 1)] == "P" then return true end
				if f <= 6 and b[(r - 1) * 8 + (f + 1)] == "P" then return true end
			end
		else
			if r <= 6 then
				if f >= 1 and b[(r + 1) * 8 + (f - 1)] == "p" then return true end
				if f <= 6 and b[(r + 1) * 8 + (f + 1)] == "p" then return true end
			end
		end
		-- cavalos
		local kn = byColor == "w" and "N" or "n"
		for i = 1, 8 do
			local d = KNIGHT_D[i]
			local ns = sq + d
			if ns >= 0 and ns <= 63 then
				local nf, nr = ns % 8, math.floor(ns / 8)
				if math.abs(nf - f) + math.abs(nr - r) == 3 and math.abs(nf - f) <= 2 and math.abs(nr - r) <= 2 then
					if b[ns] == kn then return true end
				end
			end
		end
		-- rei
		local kg = byColor == "w" and "K" or "k"
		for df = -1, 1 do
			for dr = -1, 1 do
				if not (df == 0 and dr == 0) then
					local nf, nr = f + df, r + dr
					if onBoard(nf, nr) and b[nr * 8 + nf] == kg then return true end
				end
			end
		end
		-- deslizantes
		local rq = byColor == "w" and "RQ" or "rq"
		local bq = byColor == "w" and "BQ" or "bq"
		local function ray(df, dr, set)
			local nf, nr = f + df, r + dr
			while onBoard(nf, nr) do
				local p = b[nr * 8 + nf]
				if p then
					if string.find(set, p, 1, true) then return true end
					return false
				end
				nf, nr = nf + df, nr + dr
			end
			return false
		end
		if ray(-1, -1, bq) or ray(1, -1, bq) or ray(-1, 1, bq) or ray(1, 1, bq) then return true end
		if ray(0, 1, rq) or ray(0, -1, rq) or ray(1, 0, rq) or ray(-1, 0, rq) then return true end
		return false
	end

	local function findKing(st, color)
		local k = color == "w" and "K" or "k"
		for sq = 0, 63 do
			if st.b[sq] == k then return sq end
		end
		return -1
	end

	local function inCheck(st, color)
		local ksq = findKing(st, color)
		if ksq < 0 then return false end
		return isAttacked(st, ksq, color == "w" and "b" or "w")
	end

	local function addPromotions(list, from, to, capture, ep)
		for _, pr in ipairs({ "q", "r", "b", "n" }) do
			list[#list + 1] = { from = from, to = to, promo = pr, capture = capture, ep = ep }
		end
	end

	-- gera lances pseudo-legais (sem conferir se o proprio rei fica em xeque)
	local function genPseudo(st, capturesOnly)
		local list = {}
		local b = st.b
		local turn = st.turn
		local white = turn == "w"
		for sq = 0, 63 do
			local p = b[sq]
			if p and (p == string.upper(p)) == white then
				local t = string.lower(p)
				local f = sq % 8
				local r = math.floor(sq / 8)
				if t == "p" then
					local dir = white and 8 or -8
					local startR = white and 1 or 6
					local promoR = white and 7 or 0
					local one = sq + dir
					local r1 = r + (white and 1 or -1)
					if r1 >= 0 and r1 <= 7 and not b[one] then
						if r1 == promoR then
							addPromotions(list, sq, one, nil, false)
						elseif not capturesOnly then
							list[#list + 1] = { from = sq, to = one }
							if r == startR then
								local two = sq + dir * 2
								if not b[two] then
									list[#list + 1] = { from = sq, to = two, dbl = true }
								end
							end
						end
					end
					-- capturas diagonais
					for _, df in ipairs({ -1, 1 }) do
						local nf = f + df
						local nr = r + (white and 1 or -1)
						if onBoard(nf, nr) then
							local tsq = nr * 8 + nf
							local tp = b[tsq]
							if tp and (tp == string.upper(tp)) ~= white then
								if nr == promoR then
									addPromotions(list, sq, tsq, tp, false)
								else
									list[#list + 1] = { from = sq, to = tsq, capture = tp }
								end
							elseif not tp and st.ep == tsq then
								list[#list + 1] = { from = sq, to = tsq, capture = (white and "p" or "P"), ep = true }
							end
						end
					end
				elseif t == "n" then
					for i = 1, 8 do
						local d = KNIGHT_D[i]
						local ns = sq + d
						if ns >= 0 and ns <= 63 then
							local nf, nr = ns % 8, math.floor(ns / 8)
							if math.abs(nf - f) + math.abs(nr - r) == 3 and math.abs(nf - f) <= 2 and math.abs(nr - r) <= 2 then
								local tp = b[ns]
								if tp then
									if (tp == string.upper(tp)) ~= white then
										list[#list + 1] = { from = sq, to = ns, capture = tp }
									end
								elseif not capturesOnly then
									list[#list + 1] = { from = sq, to = ns }
								end
							end
						end
					end
				elseif t == "k" then
					for _, d in ipairs(KING_D) do
						local ns = sq + d
						if ns >= 0 and ns <= 63 then
							local nf, nr = ns % 8, math.floor(ns / 8)
							if math.abs(nf - f) <= 1 and math.abs(nr - r) <= 1 then
								local tp = b[ns]
								if tp then
									if (tp == string.upper(tp)) ~= white then
										list[#list + 1] = { from = sq, to = ns, capture = tp }
									end
								elseif not capturesOnly then
									list[#list + 1] = { from = sq, to = ns }
								end
							end
						end
					end
					-- roque
					if not capturesOnly and not inCheck(st, turn) then
						local enemy = white and "b" or "w"
						if white then
							if st.c.K and not b[5] and not b[6] and b[7] == "R"
								and not isAttacked(st, 5, enemy) and not isAttacked(st, 6, enemy) then
								list[#list + 1] = { from = 4, to = 6, castle = "K" }
							end
							if st.c.Q and not b[3] and not b[2] and not b[1] and b[0] == "R"
								and not isAttacked(st, 3, enemy) and not isAttacked(st, 2, enemy) then
								list[#list + 1] = { from = 4, to = 2, castle = "Q" }
							end
						else
							if st.c.k and not b[61] and not b[62] and b[63] == "r"
								and not isAttacked(st, 61, enemy) and not isAttacked(st, 62, enemy) then
								list[#list + 1] = { from = 60, to = 62, castle = "K" }
							end
							if st.c.q and not b[59] and not b[58] and not b[57] and b[56] == "r"
								and not isAttacked(st, 59, enemy) and not isAttacked(st, 58, enemy) then
								list[#list + 1] = { from = 60, to = 58, castle = "Q" }
							end
						end
					end
				else
					-- bispo, torre, dama
					local dirs
					if t == "b" then dirs = BISHOP_D
					elseif t == "r" then dirs = ROOK_D
					else dirs = BISHOP_D end
					local function scan(df, dr)
						local nf, nr = f + df, r + dr
						while onBoard(nf, nr) do
							local ns = nr * 8 + nf
							local tp = b[ns]
							if tp then
								if (tp == string.upper(tp)) ~= white then
									list[#list + 1] = { from = sq, to = ns, capture = tp }
								end
								break
							end
							if not capturesOnly then
								list[#list + 1] = { from = sq, to = ns }
							end
							nf, nr = nf + df, nr + dr
						end
					end
					if t == "b" or t == "q" then
						scan(-1, -1); scan(-1, 1); scan(1, -1); scan(1, 1)
					end
					if t == "r" or t == "q" then
						scan(0, 1); scan(0, -1); scan(1, 0); scan(-1, 0)
					end
				end
			end
		end
		return list
	end

	-- faz o lance (mexe no estado) e devolve o "undo" para desfazer
	local function doMove(st, mv)
		local b = st.b
		local undo = {
			from = mv.from, to = mv.to,
			piece = b[mv.from], captured = b[mv.to],
			cK = st.c.K, cQ = st.c.Q, ck = st.c.k, cq = st.c.q,
			ep = st.ep, half = st.half, full = st.full,
			promo = mv.promo, castle = mv.castle, epCap = nil, epCapSq = nil, epCapPiece = nil,
		}
		local p = b[mv.from]
		if mv.ep then
			local capSq = mv.to + (st.turn == "w" and -8 or 8)
			undo.epCapSq = capSq
			undo.epCapPiece = b[capSq]
			b[capSq] = nil
		end
		b[mv.from] = nil
		if mv.promo then
			b[mv.to] = st.turn == "w" and string.upper(mv.promo) or string.lower(mv.promo)
		else
			b[mv.to] = p
		end
		if mv.castle == "K" then
			if st.turn == "w" then b[5] = b[7]; b[7] = nil else b[61] = b[63]; b[63] = nil end
		elseif mv.castle == "Q" then
			if st.turn == "w" then b[3] = b[0]; b[0] = nil else b[59] = b[56]; b[56] = nil end
		end
		-- direitos de roque
		local t = string.lower(p)
		if t == "k" then
			if st.turn == "w" then st.c.K, st.c.Q = false, false else st.c.k, st.c.q = false, false end
		end
		if mv.from == 0 or mv.to == 0 then st.c.Q = false end
		if mv.from == 7 or mv.to == 7 then st.c.K = false end
		if mv.from == 56 or mv.to == 56 then st.c.q = false end
		if mv.from == 63 or mv.to == 63 then st.c.k = false end
		-- en passant sauve ou seta
		if mv.dbl then
			st.ep = math.floor((mv.from + mv.to) / 2)
		else
			st.ep = -1
		end
		if t == "p" or undo.captured then st.half = 0 else st.half = st.half + 1 end
		if st.turn == "b" then st.full = st.full + 1 end
		st.turn = st.turn == "w" and "b" or "w"
		return undo
	end

	local function undoMove(st, mv, undo)
		local b = st.b
		b[mv.from] = undo.piece
		b[mv.to] = undo.captured
		if undo.epCapSq then b[undo.epCapSq] = undo.epCapPiece end
		if mv.castle == "K" then
			if undo.piece == "K" then b[7] = b[5]; b[5] = nil else b[63] = b[61]; b[61] = nil end
		elseif mv.castle == "Q" then
			if undo.piece == "K" then b[0] = b[3]; b[3] = nil else b[56] = b[59]; b[59] = nil end
		end
		st.c.K, st.c.Q, st.c.k, st.c.q = undo.cK, undo.cQ, undo.ck, undo.cq
		st.ep = undo.ep
		st.half = undo.half
		st.full = undo.full
		st.turn = st.turn == "w" and "b" or "w"
	end

	local function legalMoves(st)
		local out = {}
		local pseudo = genPseudo(st, false)
		local me = st.turn
		for i = 1, #pseudo do
			local mv = pseudo[i]
			local undo = doMove(st, mv)
			if not inCheck(st, me) then out[#out + 1] = mv end
			undoMove(st, mv, undo)
		end
		return out
	end

	local function sameMove(a, b)
		return a.from == b.from and a.to == b.to and (a.promo or "") == (b.promo or "")
	end

	-- chave da posicao (pecas + vez + direitos de roque + en passant) para achar repeticoes
	local function positionKey(st)
		local t = {}
		for sq = 0, 63 do t[sq + 1] = st.b[sq] or "." end
		local c = st.c or {}
		return table.concat(t) .. "|" .. tostring(st.turn) .. "|"
			.. (c.K and "K" or "") .. (c.Q and "Q" or "") .. (c.k and "k" or "") .. (c.q and "q" or "")
			.. "|" .. tostring(st.ep)
	end

	local function findMove(st, fromName, toName, promo)
		local from = nameSq(fromName)
		local to = nameSq(toName)
		if not from or not to then return nil end
		for _, mv in ipairs(legalMoves(st)) do
			if mv.from == from and mv.to == to and (not promo or mv.promo == string.lower(promo)) then
				return mv
			end
		end
		return nil
	end

	local function uciOf(mv)
		return sqName(mv.from) .. sqName(mv.to) .. (mv.promo or "")
	end

	-- notacao SAN (e4, Nf3, Qxf7#, O-O, e8=Q)
	local function sanOf(st, mv)
		local p = st.b[mv.from]
		local t = string.lower(p)
		local function suffix()
			local undo = doMove(st, mv)
			local opp = st.turn
			local check = inCheck(st, opp)
			local hasMoves = #legalMoves(st) > 0
			undoMove(st, mv, undo)
			if check and not hasMoves then return "#" end
			if check then return "+" end
			return ""
		end
		if mv.castle then
			return (mv.castle == "K" and "O-O" or "O-O-O") .. suffix()
		end
		local target = sqName(mv.to)
		local capture = mv.capture or (st.b[mv.to] ~= nil)
		if t == "p" then
			local s
			if capture then
				s = string.sub(sqName(mv.from), 1, 1) .. "x" .. target
			else
				s = target
			end
			if mv.promo then s = s .. "=" .. string.upper(mv.promo) end
			return s .. suffix()
		end
		local letter = string.upper(t)
		-- desambiguacao
		local sameFile, sameRank = false, false
		local others = false
		for _, m in ipairs(legalMoves(st)) do
			if m.to == mv.to and not sameMove(m, mv) and m.from ~= mv.from then
				local op = st.b[m.from]
				if op and string.lower(op) == t then
					others = true
					if m.from % 8 == mv.from % 8 then sameFile = true end
					if math.floor(m.from / 8) == math.floor(mv.from / 8) then sameRank = true end
				end
			end
		end
		local dis = ""
		if others then
			if not sameFile then dis = string.sub(sqName(mv.from), 1, 1)
			elseif not sameRank then dis = string.sub(sqName(mv.from), 2, 2)
			else dis = sqName(mv.from) end
		end
		return letter .. dis .. (capture and "x" or "") .. target .. (mv.promo and ("=" .. string.upper(mv.promo)) or "") .. suffix()
	end

	--// AVALIACAO (centipeoes, ponto de vista das brancas)
	local VAL = { p = 100, n = 320, b = 330, r = 500, q = 900, k = 0 }
	-- tabelas por fileira 1..8 (fileira 1 primeiro) e coluna a..h
	local PST = {
		p = {
			0, 0, 0, 0, 0, 0, 0, 0,
			5, 10, 10, -20, -20, 10, 10, 5,
			5, -5, -10, 0, 0, -10, -5, 5,
			0, 0, 0, 20, 20, 0, 0, 0,
			5, 5, 10, 25, 25, 10, 5, 5,
			10, 10, 20, 30, 30, 20, 10, 10,
			50, 50, 50, 50, 50, 50, 50, 50,
			0, 0, 0, 0, 0, 0, 0, 0,
		},
		n = {
			-50, -40, -30, -30, -30, -30, -40, -50,
			-40, -20, 0, 0, 0, 0, -20, -40,
			-30, 0, 10, 15, 15, 10, 0, -30,
			-30, 5, 15, 20, 20, 15, 5, -30,
			-30, 0, 15, 20, 20, 15, 0, -30,
			-30, 5, 10, 15, 15, 10, 5, -30,
			-40, -20, 0, 5, 5, 0, -20, -40,
			-50, -40, -30, -30, -30, -30, -40, -50,
		},
		b = {
			-20, -10, -10, -10, -10, -10, -10, -20,
			-10, 0, 0, 0, 0, 0, 0, -10,
			-10, 0, 5, 10, 10, 5, 0, -10,
			-10, 5, 5, 10, 10, 5, 5, -10,
			-10, 0, 10, 10, 10, 10, 0, -10,
			-10, 10, 10, 10, 10, 10, 10, -10,
			-10, 5, 0, 0, 0, 0, 5, -10,
			-20, -10, -10, -10, -10, -10, -10, -20,
		},
		r = {
			0, 0, 0, 0, 0, 0, 0, 0,
			5, 10, 10, 10, 10, 10, 10, 5,
			-5, 0, 0, 0, 0, 0, 0, -5,
			-5, 0, 0, 0, 0, 0, 0, -5,
			-5, 0, 0, 0, 0, 0, 0, -5,
			-5, 0, 0, 0, 0, 0, 0, -5,
			-5, 0, 0, 0, 0, 0, 0, -5,
			0, 0, 0, 5, 5, 0, 0, 0,
		},
		q = {
			-20, -10, -10, -5, -5, -10, -10, -20,
			-10, 0, 0, 0, 0, 0, 0, -10,
			-10, 0, 5, 5, 5, 5, 0, -10,
			-5, 0, 5, 5, 5, 5, 0, -5,
			0, 0, 5, 5, 5, 5, 0, -5,
			-10, 5, 5, 5, 5, 5, 0, -10,
			-10, 0, 5, 0, 0, 0, 0, -10,
			-20, -10, -10, -5, -5, -10, -10, -20,
		},
		k = {
			-30, -40, -40, -50, -50, -40, -40, -30,
			-30, -40, -40, -50, -50, -40, -40, -30,
			-30, -40, -40, -50, -50, -40, -40, -30,
			-30, -40, -40, -50, -50, -40, -40, -30,
			-20, -30, -30, -40, -40, -30, -30, -20,
			-10, -20, -20, -20, -20, -20, -20, -10,
			20, 20, 0, 0, 0, 0, 20, 20,
			20, 30, 10, 0, 0, 10, 30, 20,
		},
	}

	local PASSED_BONUS = { 10, 15, 25, 45, 70, 100, 140, 0 }

	local function evaluate(st)
		local b = st.b
		local score = 0
		local wb, bb = 0, 0
		local wPawn, bPawn = { 0, 0, 0, 0, 0, 0, 0, 0 }, { 0, 0, 0, 0, 0, 0, 0, 0 }
		local wP, bP = {}, {}
		local wR, bR = {}, {}
		local wKing, bKing = -1, -1
		local wMat, bMat = 0, 0
		for sq = 0, 63 do
			local p = b[sq]
			if p then
				local t = string.lower(p)
				local f = sq % 8
				local r = math.floor(sq / 8)
				local white = p == string.upper(p)
				local tab = PST[t]
				local ti
				if white then
					ti = r * 8 + f + 1
					score = score + VAL[t] + tab[ti]
				else
					ti = (7 - r) * 8 + f + 1
					score = score - (VAL[t] + tab[ti])
				end
				if t == "b" or t == "n" or t == "q" or t == "r" then
					if white then wMat = wMat + VAL[t] else bMat = bMat + VAL[t] end
				end
				if t == "b" then
					if white then wb = wb + 1 else bb = bb + 1 end
				elseif t == "r" then
					if white then wR[#wR + 1] = sq else bR[#bR + 1] = sq end
				elseif t == "p" then
					if white then wPawn[f + 1] = wPawn[f + 1] + 1; wP[#wP + 1] = sq
					else bPawn[f + 1] = bPawn[f + 1] + 1; bP[#bP + 1] = sq end
				elseif t == "k" then
					if white then wKing = sq else bKing = sq end
				end
			end
		end
		if wb >= 2 then score = score + 25 end
		if bb >= 2 then score = score - 25 end

		-- peoes dobrados e isolados
		for f = 1, 8 do
			if wPawn[f] > 1 then score = score - 12 * (wPawn[f] - 1) end
			if bPawn[f] > 1 then score = score + 12 * (bPawn[f] - 1) end
			if wPawn[f] > 0 and (wPawn[f - 1] or 0) == 0 and (wPawn[f + 1] or 0) == 0 then score = score - 14 end
			if bPawn[f] > 0 and (bPawn[f - 1] or 0) == 0 and (bPawn[f + 1] or 0) == 0 then score = score + 14 end
		end
		-- peoes passados
		for i = 1, #wP do
			local sq = wP[i]
			local f = sq % 8
			local r = math.floor(sq / 8)
			local passed = true
			for j = 1, #bP do
				local bsq = bP[j]
				if math.abs((bsq % 8) - f) <= 1 and math.floor(bsq / 8) > r then passed = false break end
			end
			if passed then score = score + PASSED_BONUS[r + 1] end
		end
		for i = 1, #bP do
			local sq = bP[i]
			local f = sq % 8
			local r = math.floor(sq / 8)
			local passed = true
			for j = 1, #wP do
				local wsq = wP[j]
				if math.abs((wsq % 8) - f) <= 1 and math.floor(wsq / 8) < r then passed = false break end
			end
			if passed then score = score - PASSED_BONUS[8 - r] end
		end
		-- torres em coluna aberta / meia aberta e na setima
		for i = 1, #wR do
			local sq = wR[i]
			local f = sq % 8
			if (wPawn[f + 1] or 0) == 0 then
				if (bPawn[f + 1] or 0) == 0 then score = score + 14 else score = score + 6 end
			end
			if math.floor(sq / 8) == 6 then score = score + 20 end
		end
		for i = 1, #bR do
			local sq = bR[i]
			local f = sq % 8
			if (bPawn[f + 1] or 0) == 0 then
				if (wPawn[f + 1] or 0) == 0 then score = score - 14 else score = score - 6 end
			end
			if math.floor(sq / 8) == 1 then score = score - 20 end
		end
		-- rei: escudo de peoes no meio jogo; centralizado no final
		local phase = wMat + bMat
		if phase > 1700 then
			if wKing >= 0 then
				local kf = wKing % 8
				local kr = math.floor(wKing / 8)
				local shield = 0
				for df = -1, 1 do
					local f = kf + df
					if f >= 0 and f <= 7 and kr >= 1 then
						if b[(kr - 1) * 8 + f] == "P" then shield = shield + 1 end
					end
				end
				score = score + shield * 12
				if kf >= 2 and kf <= 5 then score = score - 18 end
			end
			if bKing >= 0 then
				local kf = bKing % 8
				local kr = math.floor(bKing / 8)
				local shield = 0
				for df = -1, 1 do
					local f = kf + df
					if f >= 0 and f <= 7 and kr <= 6 then
						if b[(kr + 1) * 8 + f] == "p" then shield = shield + 1 end
					end
				end
				score = score - shield * 12
				if kf >= 2 and kf <= 5 then score = score + 18 end
			end
		else
			if wKing >= 0 then
				score = score + (3.5 - math.abs((wKing % 8) - 3.5)) * 6 + (3.5 - math.abs(math.floor(wKing / 8) - 3.5)) * 6
			end
			if bKing >= 0 then
				score = score - ((3.5 - math.abs((bKing % 8) - 3.5)) * 6 + (3.5 - math.abs(math.floor(bKing / 8) - 3.5)) * 6)
			end
		end
		return score
	end

	--// BUSCA: negamax com poda alfa-beta + quiescencia
	local MATE = 100000

	local function moveScore(st, mv, ctx, ply)
		local s = 0
		if mv.capture then
			s = 10000 + (VAL[string.lower(mv.capture)] or 0) * 10 - (VAL[string.lower(st.b[mv.from])] or 0)
		end
		if mv.promo then s = s + 8000 + VAL[mv.promo] end
		if mv.castle then s = s + 50 end
		if ctx then
			local k = ctx.killers and ctx.killers[ply]
			if k then
				if k[1] and k[1].from == mv.from and k[1].to == mv.to then s = s + 9000
				elseif k[2] and k[2].from == mv.from and k[2].to == mv.to then s = s + 8500 end
			end
			if ctx.hist then s = s + (ctx.hist[mv.from * 64 + mv.to] or 0) end
		end
		return s
	end

	local function sortMoves(st, moves, ctx, ply)
		local scored = {}
		for i = 1, #moves do
			scored[i] = { m = moves[i], s = moveScore(st, moves[i], ctx, ply) }
		end
		table.sort(scored, function(a, b) return a.s > b.s end)
		for i = 1, #scored do moves[i] = scored[i].m end
	end

	local function quiesce(st, alpha, beta, ctx, ply)
		ctx.nodes = ctx.nodes + 1
		if ctx.nodes % 512 == 0 then
			if ctx.tick then ctx.tick() end
			if ctx.deadline and os.clock() > ctx.deadline then
				ctx.stopped = true
				return 0
			end
		end
		local stand = evaluate(st)
		if st.turn == "b" then stand = -stand end
		if stand >= beta then return beta end
		if stand > alpha then alpha = stand end
		local caps = genPseudo(st, true)
		sortMoves(st, caps, ctx, ply)
		local me = st.turn
		for i = 1, #caps do
			local mv = caps[i]
			-- poda delta: captura que nem de longe alcanca o alpha
			local gain = 0
			if mv.capture then gain = VAL[string.lower(mv.capture)] or 0 end
			if mv.promo then gain = gain + (VAL[mv.promo] or 0) end
			if stand + gain + 200 > alpha or alpha <= -MATE + 1000 then
				local undo = doMove(st, mv)
				if not inCheck(st, me) then
					local sc = -quiesce(st, -beta, -alpha, ctx, ply + 1)
					undoMove(st, mv, undo)
					if ctx.stopped then return alpha end
					if sc >= beta then return beta end
					if sc > alpha then alpha = sc end
				else
					undoMove(st, mv, undo)
				end
			end
		end
		return alpha
	end

	local function negamax(st, depth, alpha, beta, ctx, ply)
		ctx.nodes = ctx.nodes + 1
		if ctx.nodes % 512 == 0 then
			if ctx.tick then ctx.tick() end
			if ctx.deadline and os.clock() > ctx.deadline then
				ctx.stopped = true
				return 0
			end
		end
		if depth <= 0 then
			return quiesce(st, alpha, beta, ctx, ply)
		end
		local moves = legalMoves(st)
		if #moves == 0 then
			if inCheck(st, st.turn) then
				return -(MATE - ply)
			end
			return 0
		end
		sortMoves(st, moves, ctx, ply)
		local best = -MATE * 2
		for i = 1, #moves do
			local mv = moves[i]
			local undo = doMove(st, mv)
			local sc = -negamax(st, depth - 1, -beta, -alpha, ctx, ply + 1)
			undoMove(st, mv, undo)
			if ctx.stopped then return best end
			if sc > best then best = sc end
			if sc > alpha then alpha = sc end
			if alpha >= beta then
				-- killer + history para ordenar melhor nas proximas
				local k = ctx.killers[ply]
				if not k then k = {}; ctx.killers[ply] = k end
				if not (k[1] and k[1].from == mv.from and k[1].to == mv.to) then
					k[2] = k[1]
					k[1] = { from = mv.from, to = mv.to, promo = mv.promo }
				end
				local hi = mv.from * 64 + mv.to
				local hv = (ctx.hist[hi] or 0) + depth * depth
				if hv > 50000 then hv = 50000 end
				ctx.hist[hi] = hv
				break
			end
		end
		return best
	end

	-- melhor lance: { mv, uci, san, score (brancas), depth, nodes, mate }
	local function bestMove(st, opts)
		opts = opts or {}
		local maxDepth = opts.depth or 3
		local timeLimit = opts.time or 3.0
		local ctx = { nodes = 0, deadline = os.clock() + timeLimit, stopped = false, tick = opts.tick, killers = {}, hist = {} }
		local seen = opts.seen
		local rootMoves = legalMoves(st)
		if #rootMoves == 0 then
			local check = inCheck(st, st.turn)
			return nil, { mate = check and 0 or nil, stalemate = not check, nodes = 0, depth = 0 }
		end
		sortMoves(st, rootMoves)
		local bestMv = rootMoves[1]
		local bestScore = -MATE * 2
		local reachedDepth = 0
		local alpha = -MATE * 2
		local beta = MATE * 2
		for d = 1, maxDepth do
			local iterBest, iterScore = rootMoves[1], -MATE * 2
			local fails = 0
			for i = 1, #rootMoves do
				local mv = rootMoves[i]
				local undo = doMove(st, mv)
				local repN = nil
				if seen then repN = seen[positionKey(st)] end
				local sc = -negamax(st, d - 1, -beta, -alpha, ctx, 1)
				undoMove(st, mv, undo)
				if ctx.stopped then break end
				if repN then
					-- repeticao: a 2a vez leva uma penalidade leve; a 3a vez (empate) vira 0
					if repN >= 2 then
						if sc > 0 then sc = 0 end
					else
						sc = sc - 30
					end
				end
				if sc > iterScore then
					iterScore = sc
					iterBest = mv
				end
				if sc > alpha then alpha = sc end
			end
			if ctx.stopped then break end
			bestMv = iterBest
			bestScore = iterScore
			reachedDepth = d
			-- coloca o melhor do nivel na frente da proxima busca
			for i = 1, #rootMoves do
				if sameMove(rootMoves[i], iterBest) and i > 1 then
					rootMoves[i], rootMoves[1] = rootMoves[1], rootMoves[i]
					break
				end
			end
			if iterScore > MATE - 100 then break end -- achou mate
		end
		local scoreWhite = st.turn == "w" and bestScore or -bestScore
		local san = nil
		local ok, v = pcall(sanOf, st, bestMv)
		if ok then san = v end
		local info = {
			score = bestScore,
			scoreWhite = scoreWhite,
			depth = reachedDepth,
			nodes = ctx.nodes,
		}
		if bestScore >= MATE - 100 then info.mate = math.floor((MATE - bestScore + 1) / 2) end
		if bestScore <= -MATE + 100 then info.mate = -math.floor((MATE + bestScore + 1) / 2) end
		return { mv = bestMv, uci = uciOf(bestMv), san = san }, info
	end

	-- casas das pecas de uma cor que estao sendo atacadas pelo adversario (ameacas)
	local function findAttacked(st, color)
		local out = {}
		local enemy = color == "w" and "b" or "w"
		for sq = 0, 63 do
			local p = st.b[sq]
			if p and ((p == string.upper(p)) == (color == "w")) then
				if isAttacked(st, sq, enemy) then out[#out + 1] = sq end
			end
		end
		return out
	end

	-- utilidades publicas
	Xadrez.newState = newState
	Xadrez.fromFEN = fromFEN
	Xadrez.toFEN = toFEN
	Xadrez.FEN_START = FEN_START
	Xadrez.legalMoves = legalMoves
	Xadrez.findMove = findMove
	Xadrez.sanOf = sanOf
	Xadrez.uciOf = uciOf
	Xadrez.sqName = sqName
	Xadrez.nameSq = nameSq
	Xadrez.inCheck = inCheck
	Xadrez.evaluate = evaluate
	Xadrez.bestMove = bestMove
	Xadrez.positionKey = positionKey
	Xadrez.findAttacked = findAttacked
	Xadrez.doMove = doMove
	Xadrez.undoMove = undoMove
	Xadrez.MATE = MATE
end

--==============================================================================
-- 2) LEITURA DO TABULEIRO (auto-deteccao + fallback manual)
--==============================================================================
--// CONVERSAO DE COORDENADAS (AbsolutePosition -> tela de verdade)
-- O AbsolutePosition de um GUI e medido a partir da area uteis (depois da barra de topo do Roblox),
-- enquanto um ScreenGui com IgnoreGuiInset=true e o mouse usam a tela inteira. Sem compensar, tudo
-- que o hub desenha (seta, casas, ameacas) e todo clique saem deslocados para cima pela barra.
-- A sonda mede esse deslocamento sozinha, qualquer que seja o aparelho/inset.
local CoordFix = {}
do
	local gui, probe
	local function ensure()
		if probe and probe.Parent then return true end
		local parent
		if gethui then
			local ok, r = pcall(gethui)
			if ok then parent = r end
		end
		parent = parent or Services.CoreGui
		if not parent then return false end
		gui = Instance.new("ScreenGui")
		gui.Name = "CRK_XADREZ_PROBE"
		gui.ResetOnSpawn = false
		gui.IgnoreGuiInset = true
		gui.DisplayOrder = -1
		gui.Parent = parent
		probe = Instance.new("Frame")
		probe.BackgroundTransparency = 1
		probe.BorderSizePixel = 0
		probe.Position = UDim2.new(0, 0, 0, 0)
		probe.Size = UDim2.new(0, 1, 0, 1)
		probe.Parent = gui
		return true
	end
	-- quanto somar (x, y) numa posicao vinda de AbsolutePosition para ela cair no lugar certo
	function CoordFix.offset()
		if not ensure() then return 0, 0 end
		local ok, p = pcall(function() return probe.AbsolutePosition end)
		if ok and p then return -p.X, -p.Y end
		return 0, 0
	end
	function CoordFix.destroy()
		if gui then pcall(function() gui:Destroy() end) end
		gui, probe = nil, nil
	end
end

local Reader = {}
do
	local function wordIn(low, word)
		if #word <= 2 then
			return string.find(low, "%f[%w]" .. word .. "%f[%W]") ~= nil
		end
		return string.find(low, word, 1, true) ~= nil
	end

	local function colorFromText(low)
		if string.find(low, "white", 1, true) or string.find(low, "branc", 1, true) then return "w" end
		if string.find(low, "black", 1, true) or string.find(low, "pret", 1, true) then return "b" end
		if string.find(low, "claro", 1, true) then return "w" end
		if string.find(low, "escuro", 1, true) then return "b" end
		if wordIn(low, "w") then return "w" end
		if wordIn(low, "b") then return "b" end
		return nil
	end

	local PIECE_WORDS = {
		{ "pawn", "p" }, { "peao", "p" }, { "peão", "p" },
		{ "knight", "n" }, { "cavalo", "n" },
		{ "bishop", "b" }, { "bispo", "b" },
		{ "rook", "r" }, { "torre", "r" },
		{ "queen", "q" }, { "rainha", "q" }, { "dama", "q" },
		{ "king", "k" }, { "rei", "k" },
	}
	local GLYPH_W = { ["♙"] = "p", ["♘"] = "n", ["♗"] = "b", ["♖"] = "r", ["♕"] = "q", ["♔"] = "k" }
	local GLYPH_B = { ["♟"] = "p", ["♞"] = "n", ["♝"] = "b", ["♜"] = "r", ["♛"] = "q", ["♚"] = "k" }

	local function lum(c)
		if c == nil then return nil end
		local ok, r = pcall(function() return c.R end)
		if not ok or type(r) ~= "number" then return nil end
		local ok2, g = pcall(function() return c.G end)
		local ok3, b = pcall(function() return c.B end)
		if not ok2 or not ok3 then return nil end
		return r * 0.3 + g * 0.59 + b * 0.11
	end

	local function colorFromInstance(o)
		local ok, v = pcall(function()
			if o:IsA("TextLabel") or o:IsA("TextButton") or o:IsA("TextBox") then
				return o.TextColor3
			elseif o:IsA("ImageLabel") or o:IsA("ImageButton") then
				return o.ImageColor3
			elseif o:IsA("BasePart") then
				return o.Color
			end
			return nil
		end)
		if not ok or v == nil then return nil end
		local l = lum(v)
		if not l then return nil end
		if l >= 0.6 then return "w" end
		if l <= 0.35 then return "b" end
		return nil
	end

	-- acha a peca dentro de um objeto (nome, atributos, glifo ou letra)
	local function findPiece(obj)
		local queue = { obj }
		local head = 1
		local seen = 0
		while head <= #queue and seen < 120 do
			local o = queue[head]
			head = head + 1
			seen = seen + 1

			local okN, nm = pcall(function() return o.Name end)
			local name = okN and tostring(nm) or ""
			local low = string.lower(name)
			local pc = nil
			for i = 1, #PIECE_WORDS do
				if wordIn(low, PIECE_WORDS[i][1]) then pc = PIECE_WORDS[i][2] break end
			end
			if pc then
				local col = colorFromText(low) or colorFromInstance(o)
				return pc, col, "nome:" .. name
			end

			local okA, attrs = pcall(function() return o:GetAttributes() end)
			if okA and type(attrs) == "table" then
				for k, v in pairs(attrs) do
					if type(v) == "string" then
						local lv = string.lower(tostring(k) .. " " .. v)
						for i = 1, #PIECE_WORDS do
							if wordIn(lv, PIECE_WORDS[i][1]) then
								return PIECE_WORDS[i][2], colorFromText(lv) or colorFromInstance(o), "atributo:" .. tostring(k)
							end
						end
					end
				end
			end

			local okT, txt = pcall(function()
				if o:IsA("TextLabel") or o:IsA("TextButton") or o:IsA("TextBox") then return o.Text end
				return nil
			end)
			if okT and type(txt) == "string" and #txt > 0 and #txt < 16 then
				local found = false
				for g, p in pairs(GLYPH_W) do
					if string.find(txt, g, 1, true) then return p, "w", "glifo" end
				end
				for g, p in pairs(GLYPH_B) do
					if string.find(txt, g, 1, true) then return p, "b", "glifo" end
				end
				local t = string.match(txt, "^%s*([KQRBNPkqrbnp])%s*$")
				if t then
					return string.lower(t), colorFromInstance(o), "letra:" .. t
				end
			end

			if seen < 120 then
				local okC, ch = pcall(function() return o:GetChildren() end)
				if okC and type(ch) == "table" then
					for i = 1, #ch do queue[#queue + 1] = ch[i] end
				end
			end
		end
		return nil, nil
	end

	local function squareNameOf(name)
		local low = string.lower(tostring(name or ""))
		local f, r = string.match(low, "^%s*([a-h])[ _%-]?([1-8])%s*$")
		if not f then
			f, r = string.match(low, "^[%a_%-]+[ _%-]([a-h])[ _%-]?([1-8])%s*$")
		end
		if not f then return nil end
		return f .. r
	end

	local function collectNamedSquares(root, maxScan)
		local map = {}
		local ok, list = pcall(function() return root:GetDescendants() end)
		if not ok or type(list) ~= "table" then return map end
		local lim = math.min(#list, maxScan or 40000)
		local scanned = 0
		for i = 1, lim do
			local o = list[i]
			scanned = scanned + 1
			local okN, nm = pcall(function() return o.Name end)
			if okN then
				local sn = squareNameOf(nm)
				if sn then
					local e = map[sn]
					if not e then e = { objs = {} }; map[sn] = e end
					if #e.objs < 4 then e.objs[#e.objs + 1] = o end
				end
			end
		end
		return map
	end

	local function countSquares(map)
		local n = 0
		for _ in pairs(map) do n = n + 1 end
		return n
	end

	local function sampleSquares(map, limit)
		local out = {}
		for sn in pairs(map) do
			out[#out + 1] = sn
			if #out >= (limit or 8) then break end
		end
		table.sort(out)
		return table.concat(out, ",")
	end

	-- transforma (u,v) da tela/grade em (file, rank) conforme o giro 0..7 (D4)
	local function orient(u, v, rot)
		rot = rot or 0
		local uu, vv = u, v
		if rot >= 4 then uu = 7 - uu end
		local k = rot % 4
		for _ = 1, k do
			uu, vv = vv, 7 - uu
		end
		return uu, 7 - vv
	end

	local function piecesToState(pieces, turn)
		local b = {}
		local wk, bk = false, false
		for sqName, p in pairs(pieces) do
			local idx = Xadrez.nameSq(sqName)
			if idx then
				b[idx] = p
				if p == "K" then wk = true elseif p == "k" then bk = true end
			end
		end
		if not wk or not bk then return nil, "faltou rei no tabuleiro lido" end
		local c = { K = false, Q = false, k = false, q = false }
		if b[4] == "K" and b[7] == "R" then c.K = true end
		if b[4] == "K" and b[0] == "R" then c.Q = true end
		if b[60] == "k" and b[63] == "r" then c.k = true end
		if b[60] == "k" and b[56] == "r" then c.q = true end
		return { b = b, turn = turn or "w", c = c, ep = -1, half = 0, full = 1 }
	end

	local function makeFenSource(obj, attr, initialFen)
		local function readFen()
			local ok, v = pcall(function()
				if attr then return obj:GetAttribute(attr) end
				if obj:IsA("StringValue") then return obj.Value end
				return nil
			end)
			if ok and type(v) == "string" and Xadrez.fromFEN(v) then return v end
			return initialFen
		end
		return {
			kind = "fen",
			label = "jogo (FEN" .. (attr and (": " .. tostring(attr)) or "") .. ")",
			read = function() return readFen() end,
		}
	end

	local function objPos(o)
		local ok1, p = pcall(function() return o:IsA("BasePart") and o.Position or nil end)
		if ok1 and p then return p end
		local ok2, pv = pcall(function() return o:GetPivot().Position end)
		if ok2 and pv then return pv end
		return nil
	end

	-- pecas soltas no workspace (Models/BaseParts com nome de peca)
	local function collectWorkspacePieces(root, squareObjs)
		local out = {}
		local addedModels = {}
		local ok, list = pcall(function() return root:GetDescendants() end)
		if not ok or type(list) ~= "table" then return out end
		local lim = math.min(#list, 40000)
		local function isInsideAdded(o)
			for _, m in ipairs(addedModels) do
				local okI, r = pcall(function() return o:IsDescendantOf(m) end)
				if okI and r then return true end
			end
			return false
		end
		for i = 1, lim do
			local o = list[i]
			local okN, nm = pcall(function() return o.Name end)
			if okN then
				local low = string.lower(tostring(nm))
				local pc = nil
				for j = 1, #PIECE_WORDS do
					if wordIn(low, PIECE_WORDS[j][1]) then pc = PIECE_WORDS[j][2] break end
				end
				if pc and not squareObjs[o] and not isInsideAdded(o) then
					local okIsModel, isModel = pcall(function() return o:IsA("Model") end)
					if okIsModel and isModel then
						addedModels[#addedModels + 1] = o
						out[#out + 1] = { obj = o, pc = pc, col = colorFromText(low) }
					else
						local okIsPart, isPart = pcall(function() return o:IsA("BasePart") end)
						if okIsPart and isPart then
							out[#out + 1] = { obj = o, pc = pc, col = colorFromText(low) }
						end
					end
				end
			end
		end
		return out
	end

	local function colorOfPiece(obj, col)
		if col then return col end
		return colorFromInstance(obj) or "w"
	end

	-- le pecas por proximidade das casas (3D), com cache (revarre as pecas a cada ~2.5 s)
	local function makeNearestReader(squareMap)
		local cache = nil
		local builtAt = 0

		local function build()
			builtAt = now()
			local centersList = {}
			for sn, e in pairs(squareMap) do
				local pos = objPos(e.objs[1])
				if pos then centersList[#centersList + 1] = { sn = sn, pos = pos } end
			end
			if #centersList < 32 then cache = false return end
			local spacing = nil
			for i = 1, #centersList do
				for j = i + 1, #centersList do
					local d = (centersList[i].pos - centersList[j].pos).Magnitude
					if d > 0.05 and (spacing == nil or d < spacing) then spacing = d end
				end
			end
			if not spacing then cache = false return end
			local squareObjs = {}
			for sn, e in pairs(squareMap) do
				for _, o in ipairs(e.objs) do squareObjs[o] = true end
			end
			local pieces3 = collectWorkspacePieces(workspace, squareObjs)
			if #pieces3 == 0 then cache = false return end
			cache = { centersList = centersList, spacing = spacing, pieces = pieces3 }
		end

		return function()
			if cache == false then
				if (now() - builtAt) < 2.5 then return nil end
				cache = nil
			end
			if not cache then build() end
			if not cache then return nil end
			if (now() - builtAt) > 2.5 then
				local gone = false
				for _, p in ipairs(cache.pieces) do
					if p.obj.Parent == nil then gone = true break end
				end
				if gone then cache = nil; build() end
				if cache then builtAt = now() end
			end
			if not cache then return nil end
			local pieces = {}
			local used = 0
			for _, p in ipairs(cache.pieces) do
				if p.obj.Parent ~= nil then
					local pos = objPos(p.obj)
					if pos then
						local bestSn, bestD = nil, nil
						for _, c in ipairs(cache.centersList) do
							local d = (pos - c.pos).Magnitude
							if d <= cache.spacing * 0.6 and (bestD == nil or d < bestD) then
								bestD = d
								bestSn = c.sn
							end
						end
						if bestSn then
							local col = colorOfPiece(p.obj, p.col)
							pieces[bestSn] = col == "w" and string.upper(p.pc) or p.pc
							used = used + 1
						end
					end
				end
			end
			if used == 0 then return nil end
			return pieces
		end
	end

	local function makeNamedSource(squareMap, kind, log)
		local total = countSquares(squareMap)
		if total < 32 then
			if total >= 8 then log("casas com nome de casa (" .. kind .. "): " .. total .. " (ex: " .. sampleSquares(squareMap) .. ")") end
			return nil
		end
		log("casas a1..h8 encontradas (" .. kind .. "): " .. total .. " (ex: " .. sampleSquares(squareMap) .. ")")
		-- teste de leitura
		local anyPiece = false
		local identified = 0
		local noColor = 0
		for sn, e in pairs(squareMap) do
			local pc, col
			for _, o in ipairs(e.objs) do
				local p1, c1 = findPiece(o)
				if p1 then pc, col = p1, c1 break end
			end
			if pc then
				anyPiece = true
				identified = identified + 1
				if not col then noColor = noColor + 1 end
			end
		end
		if not anyPiece then
			log("casas encontradas, mas nenhuma peca identificada pelo nome/texto - mostrando children de exemplo:")
			local shown = 0
			for sn, e in pairs(squareMap) do
				local o = e.objs[1]
				local names = {}
				local okC, ch = pcall(function() return o:GetDescendants() end)
				if okC and type(ch) == "table" then
					for i = 1, math.min(#ch, 6) do
						names[#names + 1] = tostring(ch[i].Name)
					end
				end
				log("  " .. sn .. ": " .. table.concat(names, ", "))
				shown = shown + 1
				if shown >= 5 then break end
			end
			return nil
		end
		log("pecas identificadas: " .. identified .. " (sem cor definida: " .. noColor .. ")")
		local clickables = {}
		for sn, e in pairs(squareMap) do
			for _, o in ipairs(e.objs) do
				local okG, isGui = pcall(function() return o:IsA("GuiObject") end)
				local okP, isPart = pcall(function() return o:IsA("BasePart") end)
				if (okG and isGui) or (okP and isPart) then
					clickables[sn] = o
					break
				end
			end
		end
		local nearest = (kind == "3d") and makeNearestReader(squareMap) or nil
		local function read(rot)
			local viaSquare = {}
			local count = 0
			for sn, e in pairs(squareMap) do
				local pc, col
				for _, o in ipairs(e.objs) do
					local p1, c1 = findPiece(o)
					if p1 then pc, col = p1, c1 break end
				end
				if pc then
					local col2 = col or "w"
					viaSquare[sn] = col2 == "w" and string.upper(pc) or pc
					count = count + 1
				end
			end
			if count > 0 then return viaSquare end
			if nearest then return nearest() end
			return nil
		end
		return {
			kind = kind,
			label = "jogo (" .. (kind == "gui" and "casas a1..h8 na interface" or "casas a1..h8 no 3D") .. ")",
			read = read,
			clickables = clickables,
		}
	end

	local function findGuiGrid(log)
		local roots = {}
		if LocalPlayer then
			local ok, pg = pcall(function() return LocalPlayer:FindFirstChild("PlayerGui") end)
			if ok and pg then roots[#roots + 1] = pg end
		end
		if Services.CoreGui then roots[#roots + 1] = Services.CoreGui end
		for _, root in ipairs(roots) do
			local ok, list = pcall(function() return root:GetDescendants() end)
			if ok and type(list) == "table" then
				for i = 1, math.min(#list, 20000) do
					local o = list[i]
					local okC, ch = pcall(function() return o:GetChildren() end)
					if okC and type(ch) == "table" and #ch == 64 then
						local cells = {}
						local allGui = true
						for j = 1, 64 do
							local c = ch[j]
							local okG, isGui = pcall(function() return c:IsA("GuiObject") end)
							if okG and isGui then cells[#cells + 1] = c else allGui = false break end
						end
						if allGui then
							local xs, ys = {}, {}
							for j = 1, 64 do
								local okP, pos = pcall(function() return cells[j].AbsolutePosition + cells[j].AbsoluteSize / 2 end)
								if okP and pos then
									xs[#xs + 1] = pos.X
									ys[#ys + 1] = pos.Y
								end
							end
							local function distinct(vals)
								local sorted = {}
								for _, v in ipairs(vals) do sorted[#sorted + 1] = v end
								table.sort(sorted)
								local out = {}
								for _, v in ipairs(sorted) do
									if #out == 0 or math.abs(v - out[#out]) > 2 then out[#out + 1] = v end
								end
								return out
							end
							local ux, uy = distinct(xs), distinct(ys)
							if #ux == 8 and #uy == 8 then
								log("grade 8x8 de 64 celulas na interface: " .. tostring(o.Name))
								local clickables = {}
								local function read(rot)
									local pieces = {}
									local count = 0
									for j = 1, 64 do
										local cell = cells[j]
										local okP, pos = pcall(function() return cell.AbsolutePosition + cell.AbsoluteSize / 2 end)
										if okP and pos then
											local u, v = 0, 0
											for k = 1, 8 do
												if math.abs(pos.X - ux[k]) <= 2 then u = k - 1 end
												if math.abs(pos.Y - uy[k]) <= 2 then v = k - 1 end
											end
											local pc, col = findPiece(cell)
											if pc then
												local f, r = orient(u, v, rot)
												local sn = string.sub("abcdefgh", f + 1, f + 1) .. tostring(r + 1)
												local col2 = col or "w"
												pieces[sn] = col2 == "w" and string.upper(pc) or pc
												count = count + 1
											end
										end
									end
									if count == 0 then return nil end
									return pieces
								end
								-- teste
								local test = read(0)
								if test then
									for j = 1, 64 do
										local cell = cells[j]
										local okP, pos = pcall(function() return cell.AbsolutePosition + cell.AbsoluteSize / 2 end)
										if okP and pos then
											local u, v = 0, 0
											for k = 1, 8 do
												if math.abs(pos.X - ux[k]) <= 2 then u = k - 1 end
												if math.abs(pos.Y - uy[k]) <= 2 then v = k - 1 end
											end
											local f, r = orient(u, v, 0)
											clickables[string.sub("abcdefgh", f + 1, f + 1) .. tostring(r + 1)] = cell
										end
									end
									return {
										kind = "grid",
										label = "jogo (grade 8x8 na interface)",
										read = read,
										clickables = clickables,
									}
								else
									log("grade 8x8 achada, mas sem pecas identificaveis nas celulas - exemplos:")
									for j = 1, math.min(8, 64) do
										local cell = cells[j]
										local names = {}
										local okD, ch2 = pcall(function() return cell:GetDescendants() end)
										if okD and type(ch2) == "table" then
											for k = 1, math.min(#ch2, 4) do
												names[#names + 1] = tostring(ch2[k].Name)
											end
										end
										log("  celula " .. j .. ": " .. table.concat(names, ", "))
									end
								end
							end
						end
					end
				end
			end
		end
		return nil
	end

	local function findWorkspacePiecesOnly(log)
		local pieces3 = collectWorkspacePieces(workspace, {})
		if #pieces3 < 4 then
			if #pieces3 > 0 then log("pecas soltas no 3D: " .. #pieces3) end
			return nil
		end
		log("pecas soltas no 3D: " .. #pieces3)
		local scannedAt = now()
		local function read(rot)
			if (now() - scannedAt) > 2.5 then
				pieces3 = collectWorkspacePieces(workspace, {})
				scannedAt = now()
			end
			local xs, zs = {}, {}
			local posList = {}
			for _, p in ipairs(pieces3) do
				if p.obj.Parent ~= nil then
					local pos = objPos(p.obj)
					if pos then
						posList[#posList + 1] = { p = p, pos = pos }
						xs[#xs + 1] = pos.X
						zs[#zs + 1] = pos.Z
					end
				end
			end
			if #posList == 0 then return nil end
			local function axisInfo(vals)
				local sorted = {}
				for _, v in ipairs(vals) do sorted[#sorted + 1] = v end
				table.sort(sorted)
				-- agrupa valores proximos (grade)
				local groups = {}
				for _, v in ipairs(sorted) do
					local placed = false
					for g = 1, #groups do
						if math.abs(v - groups[g]) < 1.0 then placed = true break end
					end
					if not placed then groups[#groups + 1] = v end
				end
				local minV, maxV = groups[1], groups[#groups]
				local spacing
				if #groups >= 2 then
					local minGap = nil
					for g = 2, #groups do
						local gap = groups[g] - groups[g - 1]
						if gap > 0.1 and (minGap == nil or gap < minGap) then minGap = gap end
					end
					spacing = minGap
				end
				if not spacing or spacing <= 0 then spacing = (maxV - minV) / 7 end
				if not spacing or spacing <= 0 then return nil end
				return minV, spacing
			end
			local minX, spX = axisInfo(xs)
			local minZ, spZ = axisInfo(zs)
			if not minX or not minZ then return nil end
			local pieces = {}
			local count = 0
			for _, e in ipairs(posList) do
				local u = math.floor((e.pos.X - minX) / spX + 0.5)
				local v = math.floor((e.pos.Z - minZ) / spZ + 0.5)
				if u >= 0 and u <= 7 and v >= 0 and v <= 7 then
					local f, r = orient(u, v, rot)
					local sn = string.sub("abcdefgh", f + 1, f + 1) .. tostring(r + 1)
					local col = colorOfPiece(e.p.obj, e.p.col)
					pieces[sn] = col == "w" and string.upper(e.p.pc) or e.p.pc
					count = count + 1
				end
			end
			if count == 0 then return nil end
			return pieces
		end
		return {
			kind = "pieces3d",
			label = "jogo (pecas soltas no 3D)",
			read = read,
		}
	end

	--// PHONK CHESS: leitura direta do tabuleiro do jogo
	-- Hierarquia (jogo Xadrez Phonk / Phonk Chess):
	--   PlayerGui -> ForkStudy (ScreenGui, atributos PlayerSide/Turn/Ply/State/MatchOver/HomeOpen/Bot)
	--     -> Backdrop -> Stage -> Board (Frame)
	--   filhos do Board: casas "a1".."h8", dicas "a1Hint".. e pecas "e2_wp"/"e2_bn" (casa de origem _ lado _ tipo)
	-- clique em coordenadas de TELA DO MOUSE: o espaco do mouse e o mesmo do AbsolutePosition
	-- (o jogo/Matcha clicam com board.AbsolutePosition direto); o ajuste da barra de topo so vale
	-- para o que e desenhado no overlay. Por via das duvidas o lance automatico testa os dois modos.
	local function screenClick(x, y)
		if type(mousemoveabs) == "function" and type(mouse1press) == "function" and type(mouse1release) == "function" then
			local okM = pcall(function() mousemoveabs(math.floor(x + 0.5), math.floor(y + 0.5)) end)
			if okM then
				task_wait(0.04)
				pcall(mouse1press)
				task_wait(0.04)
				pcall(mouse1release)
				return true
			end
		end
		local VU = Services.VirtualUser
		if VU then
			local ok = pcall(function()
				VU:CaptureController()
				VU:ClickButton1(Vector2.new(x, y), workspace.CurrentCamera.CFrame)
			end)
			if ok then return true end
		end
		local VIM = Services.VirtualInputManager
		if VIM then
			local ok = pcall(function()
				VIM:SendMouseMoveEvent(x, y, workspace)
				VIM:SendMouseButtonEvent(x, y, 0, true, game, 0)
				VIM:SendMouseButtonEvent(x, y, 0, false, game, 0)
			end)
			if ok then return true end
		end
		return false
	end

	local function pieceVisible(c)
		local okV, v = pcall(function() return c.Visible end)
		if not okV or not v then return false end
		local okT, tr = pcall(function()
			if c:IsA("ImageLabel") or c:IsA("ImageButton") then return c.ImageTransparency end
			return nil
		end)
		if okT and type(tr) == "number" and tr >= 0.95 then return false end
		return true
	end

	local function findPhonk(log)
		if not LocalPlayer then return nil end
		local pg
		local okPg, r = pcall(function() return LocalPlayer:FindFirstChild("PlayerGui") end)
		if okPg then pg = r end
		if not pg then return nil end
		local gui, board
		pcall(function()
			gui = pg:FindFirstChild("ForkStudy")
			local backdrop = gui and gui:FindFirstChild("Backdrop")
			local stage = backdrop and backdrop:FindFirstChild("Stage")
			board = stage and stage:FindFirstChild("Board")
		end)
		if not (gui and board) then return nil end

		local function getGame()
			local okP, par = pcall(function() return board.Parent end)
			if not okP or par == nil then
				pcall(function()
					gui = pg:FindFirstChild("ForkStudy")
					local backdrop = gui and gui:FindFirstChild("Backdrop")
					local stage = backdrop and backdrop:FindFirstChild("Stage")
					board = stage and stage:FindFirstChild("Board")
				end)
				if not board then return nil, nil end
			end
			local okB, bp = pcall(function() return board.AbsolutePosition end)
			if not okB or not bp then return nil, nil end
			return gui, board
		end

		local function getInfo()
			local g, b = getGame()
			if not (g and b) then return nil end
			local okS, side = pcall(function() return g:GetAttribute("PlayerSide") end)
			local okT, turn = pcall(function() return g:GetAttribute("Turn") end)
			local okM, over = pcall(function() return g:GetAttribute("MatchOver") end)
			local okH, home = pcall(function() return g:GetAttribute("HomeOpen") end)
			local okSt, stt = pcall(function() return g:GetAttribute("State") end)
			local okBp, bp = pcall(function() return b.AbsolutePosition end)
			local okBs, bs = pcall(function() return b.AbsoluteSize end)
			if not (okBp and okBs and bp and bs) then return nil end
			local active = (side == "w" or side == "b") and not over and not home
			local myTurn = active and ((side == "w" and turn == "White") or (side == "b" and turn == "Black"))
			return {
				active = active,
				myTurn = myTurn,
				flipped = side == "b",
				boardPos = bp,
				boardSize = bs,
				side = side,
				turn = turn,
				state = (okSt and type(stt) == "string") and stt or nil,
				matchOver = over == true,
				homeOpen = home == true,
			}
		end

		--// MAPA DAS CASAS: usa os quadros "a1".."h8" que o proprio jogo tem dentro do Board
		-- (cada casa tem a sua posicao real, entao nao depende de moldura nem de espelhamento);
		-- se eles nao existirem, monta a grade 8x8 pela moldura do Board.
		local function boardMap(b, bp, bs, flipped)
			local cell = bs.X / 8
			local centers = {}
			local okK, kids = pcall(function() return b:GetChildren() end)
			if okK and type(kids) == "table" then
				local got, sum = 0, 0
				for _, c in ipairs(kids) do
					local okN, nm = pcall(function() return c.Name end)
					local sq = (okN and type(nm) == "string") and string.match(nm, "^([a-h][1-8])$") or nil
					if sq then
						local idx = Xadrez.nameSq(sq)
						local okP, pos = pcall(function() return c.AbsolutePosition end)
						local okZ, size = pcall(function() return c.AbsoluteSize end)
						if idx and okP and okZ and pos and size and size.X >= 4 then
							centers[idx] = { x = pos.X + size.X / 2, y = pos.Y + size.Y / 2 }
							got = got + 1
							sum = sum + size.X
						end
					end
				end
				if got >= 56 then
					-- tamanho da casa: distancia entre casas vizinhas (mais fiel que a moldura do Board)
					local passo, n = 0, 0
					for idx = 0, 63 do
						local a, c2 = centers[idx], centers[idx + 1]
						if a and c2 and (idx % 8) < 7 then
							passo = passo + math.abs(c2.x - a.x)
							n = n + 1
						end
					end
					if n > 0 and passo / n >= 4 then
						cell = passo / n
					else
						cell = sum / got
					end
					return { centers = centers, cell = cell, source = "casas do Board" }
				end
			end
			centers = {}
			for idx = 0, 63 do
				local f = idx % 8
				local r = math.floor(idx / 8)
				if flipped then f = 7 - f else r = 7 - r end
				centers[idx] = { x = bp.X + (f + 0.5) * cell, y = bp.Y + (r + 0.5) * cell }
			end
			return { centers = centers, cell = cell, source = "grade do Board" }
		end

		local function nearestSquare(map, px, py)
			local bestIdx, bestD
			local lim = map.cell * 1.6
			for idx = 0, 63 do
				local c = map.centers[idx]
				if c then
					local dx = px - c.x
					local dy = py - c.y
					if math.abs(dx) <= lim and math.abs(dy) <= lim then
						local d = dx * dx + dy * dy
						if not bestD or d < bestD then bestD = d bestIdx = idx end
					end
				end
			end
			if not bestIdx then return nil, nil end
			return bestIdx, math.sqrt(bestD)
		end

		local lastRead = { pieces = 0, moving = 0, dup = 0, source = "-", cell = 0, at = 0, ok = false, err = nil }
		local movingSince = nil

		local function readPieces(force)
			local g, b = getGame()
			if not (g and b) then return nil end
			local okS, side = pcall(function() return g:GetAttribute("PlayerSide") end)
			local flipped = side == "b"
			local okBp, bp = pcall(function() return b.AbsolutePosition end)
			local okBs, bs = pcall(function() return b.AbsoluteSize end)
			if not (okBp and okBs and bp and bs) then return nil end
			local map = boardMap(b, bp, bs, flipped)
			local cell = map.cell
			if cell < 5 then return nil end
			local okC, kids = pcall(function() return b:GetDescendants() end)
			if not okC or type(kids) ~= "table" then return nil end
			local pieces = {}
			local seen = {}
			local kings, count, moving, dup = 0, 0, 0, 0
			for _, c in ipairs(kids) do
				local okN, nm = pcall(function() return c.Name end)
				if okN and type(nm) == "string" then
					local pside, kind = string.match(nm, "^[a-h][1-8]_([wb])([pnbrqk])$")
					if pside and pieceVisible(c) then
						local okP, pos = pcall(function() return c.AbsolutePosition end)
						local okZ, size = pcall(function() return c.AbsoluteSize end)
						if okP and okZ and pos and size then
							local idx, dist = nearestSquare(map, pos.X + size.X / 2, pos.Y + size.Y / 2)
							if idx and dist and dist <= cell * 0.34 then
								if seen[idx] then
									dup = dup + 1
								else
									seen[idx] = true
									local t = string.upper(kind)
									local code = pside == "w" and t or string.lower(t)
									-- o nome lembra a casa de origem; peao na ultima fileira e promocao -> dama
									if kind == "p" and (idx < 8 or idx > 55) then
										code = pside == "w" and "Q" or "q"
									end
									pieces[Xadrez.sqName(idx)] = code
									count = count + 1
									if code == "K" or code == "k" then kings = kings + 1 end
								end
							else
								moving = moving + 1
							end
						end
					end
				end
			end
			lastRead.pieces, lastRead.moving, lastRead.dup = count, moving, dup
			lastRead.source, lastRead.cell, lastRead.at = map.source, cell, now()
			lastRead.ok = false
			lastRead.err = nil
			if count == 0 then
				lastRead.err = "nenhuma peca encontrada no Board"
				return nil
			end
			-- peca entre duas casas = animacao rodando: espera assentar (se demorar, ignora a peca)
			if moving > 0 then
				if not movingSince then movingSince = now() end
				if not force and (now() - movingSince) < 1.5 then
					lastRead.err = "peca em movimento"
					return nil
				end
			else
				movingSince = nil
			end
			if kings < 2 then
				lastRead.err = "rei(s) nao encontrado(s)"
				return nil
			end
			lastRead.ok = true
			return pieces
		end

		-- centro da casa em coordenadas do tabuleiro (espaco do AbsolutePosition; o screenClick converte)
		local function cellCenter(idx, inf)
			local cell = inf.boardSize.X / 8
			local f = idx % 8
			local r = math.floor(idx / 8)
			if inf.flipped then f = 7 - f else r = 7 - r end
			return inf.boardPos.X + (f + 0.5) * cell, inf.boardPos.Y + (r + 0.5) * cell, cell
		end

		local function read(rot)
			local g = getGame()
			if not g then return nil end
			local pieces = readPieces()
			if not pieces then return nil end
			local hint = nil
			local okT, tv = pcall(function() return g:GetAttribute("Turn") end)
			if okT and tv == "White" then hint = "w" elseif okT and tv == "Black" then hint = "b" end
			return pieces, hint
		end

		local lastClick = { x = nil, y = nil, inset = false, at = 0 }

		local function clickFn(sn, useInset)
			local idx = Xadrez.nameSq(sn)
			if not idx then return false, "casa invalida" end
			local inf = getInfo()
			if not inf then return false, "sem tabuleiro" end
			local x, y = cellCenter(idx, inf)
			if useInset then
				local ox, oy = CoordFix.offset()
				x, y = x + ox, y + oy
			end
			lastClick.x, lastClick.y, lastClick.inset, lastClick.at = x, y, useInset == true, now()
			if not screenClick(x, y) then return false, "nao consegui clicar" end
			return true
		end

		local function clickPromo(letter, useInset)
			local inf = getInfo()
			if not inf then return false end
			local g = getGame()
			if not g then return false end
			local names = { q = "Queen", r = "Rook", b = "Bishop", n = "Knight" }
			local want = names[string.lower(letter or "q")] or "Queen"
			local deadline = now() + 3
			while now() < deadline do
				local menu = g:FindFirstChild("BattleMenu")
				local sheet = menu and menu:FindFirstChild("Sheet")
				local list = sheet and sheet:FindFirstChild("Contents")
				local button = list and (list:FindFirstChild(want) or list:FindFirstChild("Queen"))
				if button then
					local okV, vis = pcall(function() return menu.Visible end)
					if okV and vis then
						local okP, pos = pcall(function() return button.AbsolutePosition end)
						local okZ, size = pcall(function() return button.AbsoluteSize end)
						if okP and okZ and pos and size then
							task_wait(0.35)
							local bx, by = pos.X + size.X / 2, pos.Y + size.Y / 2
							if useInset then
								local ox, oy = CoordFix.offset()
								bx, by = bx + ox, by + oy
							end
							screenClick(bx, by)
							return true
						end
					end
				end
				task_wait(0.08)
			end
			return false
		end

		--// REMOTE DO JOGO (ChessBattle): o lance automatico joga sem depender do mouse
		-- O clique do jogador so vira um pedido ao servidor:
		--   ChessBattle:FireServer("move", idDaPartida, ply, origem, destino, promocao)
		-- e o servidor responde com eventos ("start"/"move"/"moveStatus"/"endGame") que trazem o id da
		-- partida e o estado (ply, pos...). Mandar o pedido direto funciona onde o clique simulado nao
		-- chega no jogo (celular, executor sem mouse1press) e nao depende da barra de topo.
		local Remote = { rem = nil, conn = nil, id = nil, ply = nil, color = nil, last = nil, err = nil }

		local function remoteTake(kind, data, ...)
			if type(data) ~= "table" then return end
			if data.id ~= nil then Remote.id = data.id end
			if type(data.color) == "string" then Remote.color = data.color end
			local st = data.state
			if type(st) ~= "table" and type(data.events) == "table" then
				local lastEv = data.events[#data.events]
				if type(lastEv) == "table" and type(lastEv.state) == "table" then st = lastEv.state end
			end
			if type(st) == "table" then
				local pl = tonumber(st.ply)
				if pl then Remote.ply = pl end
			end
			if kind == "endGame" or data.result then
				Remote.id = nil
				Remote.ply = nil
			end
		end

		local function ensureRemote()
			local okP, par = pcall(function() return Remote.rem and Remote.rem.Parent end)
			if okP and par then return Remote.rem end
			Remote.rem = nil
			local rs = Services.ReplicatedStorage
			if not rs then return nil end
			local okF, r = pcall(function() return rs:FindFirstChild("ChessBattle") end)
			if not (okF and r and r:IsA("RemoteEvent")) then return nil end
			Remote.rem = r
			local okC, c = pcall(function() return r.OnClientEvent:Connect(remoteTake) end)
			if okC then Remote.conn = c end
			return r
		end

		local function matchIdFromAttrs(g)
			local okA, attrs = pcall(function() return g:GetAttributes() end)
			if not okA or type(attrs) ~= "table" then return nil end
			for k, v in pairs(attrs) do
				local key = string.lower(tostring(k))
				if (type(v) == "string" or type(v) == "number") and string.find(key, "match", 1, true)
					and string.find(key, "id", 1, true) then
					return v
				end
			end
			return nil
		end

		-- confere o que tem pro remote agora (usado no diagnostico)
		local function remoteState()
			ensureRemote()
			local g = getGame()
			local id = Remote.id
			if id == nil and g then id = matchIdFromAttrs(g) end
			local ply = nil
			if g then
				local okP, v = pcall(function() return g:GetAttribute("Ply") end)
				if okP then ply = tonumber(v) end
			end
			if ply == nil then ply = Remote.ply end
			return {
				ready = Remote.rem ~= nil,
				id = id,
				ply = ply,
				color = Remote.color,
				last = Remote.last,
				err = Remote.err,
			}
		end

		-- manda o lance pelo remote; devolve true se o pedido saiu (o tabuleiro mudar e conferido depois)
		local function remoteMove(fromName, toName, promo)
			local r = ensureRemote()
			if not r then return false, "sem o remote ChessBattle" end
			local info = remoteState()
			if info.id == nil then return false, "sem id da partida (abra o hub antes da partida comecar)" end
			if info.ply == nil then return false, "sem o numero do lance (ply)" end
			local ok, err = pcall(function()
				r:FireServer("move", info.id, info.ply, fromName, toName, promo)
			end)
			if not ok then
				Remote.err = tostring(err)
				return false, "erro ao mandar o lance"
			end
			Remote.err = nil
			Remote.last = { from = fromName, to = toName, promo = promo, id = info.id, ply = info.ply, at = now() }
			return true
		end

		local function disconnectRemote()
			if Remote.conn then pcall(function() Remote.conn:Disconnect() end) end
			Remote.conn = nil
		end

		if log then log("Phonk Chess encontrado: PlayerGui.ForkStudy -> Backdrop -> Stage -> Board") end
		if ensureRemote() and log then log("remote ChessBattle encontrado em ReplicatedStorage") end
		return {
			kind = "phonk",
			label = "jogo (Phonk Chess)",
			read = read,
			getInfo = getInfo,
			clickFn = clickFn,
			clickPromo = clickPromo,
			remoteMove = remoteMove,
			remoteState = remoteState,
			disconnect = disconnectRemote,
			readInfo = lastRead,
			clickInfo = lastClick,
			coords = function() return CoordFix.offset() end,
		}
	end

	function Reader.findFen(log)
		local function tryVal(v, where)
			if type(v) ~= "string" then return nil end
			local s = string.gsub(v, "^%s+", "")
			s = string.gsub(s, "%s+$", "")
			if #s < 20 or #s > 120 then return nil end
			local slashes = select(2, string.gsub(s, "/", ""))
			if slashes ~= 7 then return nil end
			if Xadrez.fromFEN(s) then return s end
			return nil
		end
		local roots = {}
		local okR, rs = pcall(function() return game:GetService("ReplicatedStorage") end)
		if okR and rs then roots[#roots + 1] = { obj = rs, max = 6000 } end
		roots[#roots + 1] = { obj = workspace, max = 6000 }
		if LocalPlayer then
			local ok, pg = pcall(function() return LocalPlayer:FindFirstChild("PlayerGui") end)
			if ok and pg then roots[#roots + 1] = { obj = pg, max = 4000 } end
		end
		for _, r in ipairs(roots) do
			local ok, list = pcall(function() return r.obj:GetDescendants() end)
			if ok and type(list) == "table" then
				for i = 1, math.min(#list, r.max) do
					local o = list[i]
					local okV, v = pcall(function()
						if o:IsA("StringValue") then return o.Value end
						return nil
					end)
					local fen = tryVal(okV and v or nil)
					if fen then
						local fn = o:GetFullName()
						log("FEN em StringValue: " .. tostring(o.Name) .. " (" .. fn .. ")")
						return makeFenSource(o, nil, fen)
					end
					local okA, attrs = pcall(function() return o:GetAttributes() end)
					if okA and type(attrs) == "table" then
						for k, av in pairs(attrs) do
							local fen2 = tryVal(av)
							if fen2 then
								log("FEN em atributo '" .. tostring(k) .. "' de " .. o:GetFullName())
								return makeFenSource(o, k, fen2)
							end
						end
					end
				end
			end
		end
		return nil
	end

	function Reader.findTurnHint(log)
		local function fromValue(v)
			if type(v) ~= "string" then return nil end
			local low = string.lower(v)
			if low == "w" or low == "white" or low == "brancas" or low == "branca" or low == "branco" then return "w" end
			if low == "b" or low == "black" or low == "pretas" or low == "preta" or low == "preto" then return "b" end
			return nil
		end
		local roots = {}
		local okR, rs = pcall(function() return game:GetService("ReplicatedStorage") end)
		if okR and rs then roots[#roots + 1] = { obj = rs, max = 3000 } end
		roots[#roots + 1] = { obj = workspace, max = 3000 }
		for _, r in ipairs(roots) do
			local ok, list = pcall(function() return r.obj:GetDescendants() end)
			if ok and type(list) == "table" then
				for i = 1, math.min(#list, r.max) do
					local o = list[i]
					local okV, v = pcall(function()
						if o:IsA("StringValue") and string.find(string.lower(o.Name), "turn") then return o.Value end
						if o:IsA("StringValue") and string.find(string.lower(o.Name), "vez") then return o.Value end
						return nil
					end)
					local t = okV and fromValue(v) or nil
					if t then
						log("vez de jogar pelo jogo (StringValue " .. tostring(o.Name) .. ")")
						return t
					end
					local okA, attrs = pcall(function() return o:GetAttributes() end)
					if okA and type(attrs) == "table" then
						for k, av in pairs(attrs) do
							local lk = string.lower(tostring(k))
							if string.find(lk, "turn") or string.find(lk, "vez") or string.find(lk, "sidetomove") then
								local t2 = fromValue(av)
								if t2 then
									log("vez de jogar pelo jogo (atributo " .. tostring(k) .. ")")
									return t2
								end
							end
						end
					end
				end
			end
		end
		return nil
	end

	function Reader.detect(log)
		log = log or function() end
		local phonkSrc = findPhonk(log)
		if phonkSrc then return phonkSrc end
		local fenSrc = Reader.findFen(log)
		if fenSrc then return fenSrc end
		if LocalPlayer then
			local ok, pg = pcall(function() return LocalPlayer:FindFirstChild("PlayerGui") end)
			if ok and pg then
				local sq = collectNamedSquares(pg, 20000)
				local src = makeNamedSource(sq, "gui", log)
				if src then return src end
			end
		end
		local sq3 = collectNamedSquares(workspace, 40000)
		local src3 = makeNamedSource(sq3, "3d", log)
		if src3 then return src3 end
		local gridSrc = findGuiGrid(log)
		if gridSrc then return gridSrc end
		local p3 = findWorkspacePiecesOnly(log)
		if p3 then return p3 end
		return nil
	end

	Reader.piecesToState = piecesToState
	Reader.findPiece = findPiece
end

--==============================================================================
-- 3) MINI MENU (mesmo estilo do painel principal)
--==============================================================================
local state = {
	stopped = false,
	source = nil,
	boardState = nil,
	best = nil,
	info = nil,
	thinking = false,
	showMarks = true,
	drawThreats = true,
	autoPlay = true,
	moveDelay = 0.8,
	level = 2,
	sourceLabel = "-",
	diagLines = {},
	turnTracking = "w",
	turnHint = nil,
	lastPlacement = nil,
	lastAnalyzedKey = nil,
	statusHold = 0,
	phonkInfo = nil,
	autoPlanKey = nil,
	autoPlanAt = 0,
	autoPlaying = false,
	uiScale = 1,
	clickInset = true,
	consecFailed = 0,
	failKey = nil,
	gen = 0,
	conns = {},
	diagOpen = false,
	ui = {},
}

local App = {}

local function addConn(conn)
	if conn then state.conns[#state.conns + 1] = conn end
	return conn
end

local ScreenGui, win, ui

local function buildUI()
	local guiParent
	do
		local hui
		if gethui then
			local ok, res = pcall(gethui)
			if ok then hui = res end
		end
		guiParent = hui or Services.CoreGui
	end
	for _, g in ipairs(guiParent:GetChildren()) do
		if g.Name == "CRK_XADREZ_HUB" then g:Destroy() end
	end

	ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Name = "CRK_XADREZ_HUB"
	ScreenGui.ResetOnSpawn = false
	ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	ScreenGui.IgnoreGuiInset = true
	ScreenGui.DisplayOrder = 2147483640 -- bem acima de qualquer tela do jogo
	ScreenGui.Parent = guiParent

	local function new(class, props, parent)
		local inst = Instance.new(class)
		for k, v in pairs(props or {}) do inst[k] = v end
		if parent then inst.Parent = parent end
		return inst
	end
	local function round(parent, radius)
		local c = Instance.new("UICorner")
		c.CornerRadius = UDim.new(0, radius)
		c.Parent = parent
		return c
	end
	local function outline(parent, color, thickness, transparency)
		local s = Instance.new("UIStroke")
		s.Color = color or C.stroke
		s.Thickness = thickness or 1
		s.Transparency = transparency or 0.45
		s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		s.Parent = parent
		return s
	end
	local function tween(obj, duration, props)
		if not TweenService then return end
		local t = TweenService:Create(obj, TweenInfo.new(duration or 0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props)
		t:Play()
		return t
	end

	local W, H = 310, 324
	win = new("Frame", {
		Name = "Janela",
		Size = UDim2.new(0, W, 0, H),
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -10, 0.5, 0),
		BackgroundColor3 = C.bg,
		BorderSizePixel = 0,
		Active = true,
	}, ScreenGui)
	round(win, 16)
	-- efeito: fundo em gradiente verde escuro -> preto
	local winGrad = new("UIGradient", { Rotation = 55 }, win)
	winGrad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(17, 48, 31)),
		ColorSequenceKeypoint.new(0.45, Color3.fromRGB(8, 20, 14)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(4, 9, 7)),
	})
	-- efeito: borda em gradiente verde que pulsa de leve
	local winStroke = outline(win, C.mark, 1.4, 0.3)
	local winStrokeGrad = new("UIGradient", { Rotation = 20 }, winStroke)
	winStrokeGrad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(52, 224, 122)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(14, 62, 38)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(52, 224, 122)),
	})
	local borderPulse = TweenService and TweenService:Create(
		winStroke,
		TweenInfo.new(1.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
		{ Transparency = 0.68 }
	)
	if borderPulse then pcall(function() borderPulse:Play() end) end

	-- tamanho do painel: - e + ao lado do X
	local uiScale = new("UIScale", { Scale = 1 }, win)
	local function setScale(v)
		v = math.clamp(v, 0.8, 1.5)
		uiScale.Scale = v
		state.uiScale = v
	end
	setScale(1)

	-- barra de titulo (arrasta a janela)
	local titleBar = new("Frame", {
		Name = "Titulo",
		Size = UDim2.new(1, 0, 0, 38),
		BackgroundColor3 = Color3.fromRGB(10, 26, 18),
		BorderSizePixel = 0,
		ClipsDescendants = true,
	}, win)
	round(titleBar, 16)
	local titleGrad = new("UIGradient", { Rotation = 0 }, titleBar)
	titleGrad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(24, 74, 46)),
		ColorSequenceKeypoint.new(0.55, Color3.fromRGB(10, 24, 17)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(6, 14, 10)),
	})
	-- efeito: um brilho que passa devagar pela barra de titulo
	local shine = new("Frame", {
		Size = UDim2.new(0, 46, 1, 0),
		Position = UDim2.new(0, -60, 0, 0),
		BackgroundColor3 = Color3.fromRGB(180, 255, 214),
		BackgroundTransparency = 0.86,
		BorderSizePixel = 0,
		ZIndex = 2,
	}, titleBar)
	local shineGrad = new("UIGradient", { Rotation = 0 }, shine)
	shineGrad.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.45),
		NumberSequenceKeypoint.new(0.5, 0),
		NumberSequenceKeypoint.new(1, 0.45),
	})
	shineGrad.Rotation = 18
	if TweenService then
		task_spawn(function()
			while not state.stopped and shine.Parent do
				shine.Position = UDim2.new(0, -60, 0, 0)
				local t = TweenService:Create(shine, TweenInfo.new(2.8, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
					Position = UDim2.new(1, 20, 0, 0),
				})
				if t then pcall(function() t:Play() end) end
				task_wait(3.4)
			end
		end)
	end
	new("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 12, 0, 0),
		Size = UDim2.new(1, -96, 1, 0),
		Text = "CRK XADREZ HUB",
		Font = Enum.Font.GothamBold,
		TextSize = 13,
		TextColor3 = C.accent,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 3,
	}, titleBar)
	local function titleBtn(text, xOff, onClick)
		local b = new("TextButton", {
			Position = UDim2.new(1, xOff, 0, 7),
			Size = UDim2.new(0, 24, 0, 24),
			BackgroundColor3 = C.card,
			BackgroundTransparency = 0.1,
			Text = text,
			Font = Enum.Font.GothamBold,
			TextSize = 12,
			TextColor3 = C.muted,
			AutoButtonColor = false,
			BorderSizePixel = 0,
			ZIndex = 4,
		}, titleBar)
		round(b, 8)
		outline(b, C.stroke, 1, 0.4)
		b.MouseButton1Click:Connect(function()
			if state.stopped then return end
			onClick(b)
		end)
		return b
	end
	titleBtn("+", -62, function()
		setScale((uiScale.Scale or 1) + 0.1)
	end)
	titleBtn("-", -90, function()
		setScale((uiScale.Scale or 1) - 0.1)
	end)
	local closeBtn = titleBtn("X", -34, function()
		if App.stop then App.stop() end
	end)

	--// ICONE FLUTUANTE (arte da rainha): arrasta pelo canto e toca para abrir/fechar o painel
	-- A arte fica no repositorio em dois arquivos: "xadrez-icone.png" (recorte quadrado) e
	-- "xadrez-icone.rgba" (os mesmos pixels crus, 160x160 RGBA). O hub tenta, nesta ordem:
	--   1) writefile + getcustomasset (PC e executores que tem) com o PNG;
	--   2) EditableImage do Roblox (AssetService:CreateEditableImage + WritePixelsBuffer + Content),
	--      que funciona sem getcustomasset (Arceus X e afins), com os pixels crus;
	--   3) o simbolo da constante ICON_SYMBOL, se nada disso der.
	-- O Diagnostico mostra qual dos caminhos funcionou (state.iconStatus).
	local ICON_SYMBOL = "Q"
	local ICON_ART_URL = "https://raw.githubusercontent.com/Crk150/crk-painel-v2/3255a50c2222b30a0253f0bf289307b0a09ca65e/xadrez-icone.png"
	local ICON_RAW_URL = "https://raw.githubusercontent.com/Crk150/crk-painel-v2/e36446fa22077c83dd5e1c9541d26541e1865d01/xadrez-icone.rgba"
	local ICON_RAW_SIZE = 160
	local icon = new("TextButton", {
		Name = "IconeXadrez",
		Size = UDim2.new(0, 46, 0, 46),
		Position = UDim2.new(0, 14, 0.5, 80),
		BackgroundColor3 = Color3.fromRGB(10, 26, 18),
		Text = ICON_SYMBOL,
		Font = Enum.Font.GothamBold,
		TextSize = 26,
		TextColor3 = C.mark,
		AutoButtonColor = false,
		BorderSizePixel = 0,
		ZIndex = 20,
	}, ScreenGui)
	round(icon, 23)
	local iconGrad = new("UIGradient", { Rotation = 45 }, icon)
	iconGrad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(22, 60, 40)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(5, 12, 9)),
	})
	local iconImg = new("ImageLabel", {
		Name = "ArteIcone",
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		Image = "",
		ImageTransparency = 1,
		ScaleType = Enum.ScaleType.Crop,
		Active = false,
		ZIndex = 21,
	}, icon)
	round(iconImg, 23)
	local iconRing = new("Frame", {
		Name = "AroIcone",
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		Active = false,
		ZIndex = 22,
	}, icon)
	round(iconRing, 23)
	local iconStroke = outline(iconRing, C.mark, 2, 0.05)
	local iconPulse = TweenService and TweenService:Create(
		iconStroke,
		TweenInfo.new(1.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
		{ Transparency = 0.55 }
	)
	if iconPulse then pcall(function() iconPulse:Play() end) end
	do
		local function applyAsset(asset)
			local ok = pcall(function()
				iconImg.Image = asset
				iconImg.ImageTransparency = 0
				icon.TextTransparency = 1
				iconGrad.Enabled = false
			end)
			return ok
		end
		local function applyContent(content)
			local ok = pcall(function()
				iconImg.ImageContent = content
				iconImg.ImageTransparency = 0
				icon.TextTransparency = 1
				iconGrad.Enabled = false
			end)
			return ok
		end
		-- 2) EditableImage do Roblox (nao precisa de getcustomasset): usa os pixels crus do repositorio
		local function tryEditableImage()
			if type(buffer) ~= "table" or type(buffer.fromstring) ~= "function" then return nil, "sem buffer" end
			if type(Content) ~= "table" or type(Content.fromObject) ~= "function" then return nil, "sem Content" end
			local okS, assetService = pcall(function() return game:GetService("AssetService") end)
			if not (okS and assetService) then return nil, "sem AssetService" end
			local okH, data = pcall(function() return game:HttpGet(ICON_RAW_URL) end)
			local need = ICON_RAW_SIZE * ICON_RAW_SIZE * 4
			if not (okH and type(data) == "string" and #data == need) then return nil, "download dos pixels falhou" end
			local okB, buf = pcall(buffer.fromstring, data)
			if not (okB and buf) then return nil, "buffer.fromstring falhou" end
			local size = Vector2.new(ICON_RAW_SIZE, ICON_RAW_SIZE)
			local okC, ed = pcall(function()
				local e = assetService:CreateEditableImage({ Size = size })
				if not e then return nil end
				e:WritePixelsBuffer(Vector2.zero, size, buf)
				return e
			end)
			if not (okC and ed) then return nil, "CreateEditableImage falhou" end
			local okD, content = pcall(function() return Content.fromObject(ed) end)
			if not (okD and content) then return nil, "Content.fromObject falhou" end
			return content
		end
		task_spawn(function()
			state.iconDone = false
			state.iconStatus = "simbolo (sem arte)"
			-- 1) getcustomasset + writefile: usa o PNG do repositorio
			local fn = getcustomasset or getsynasset
			local path = "crk_xadrez_icone.png"
			local e1 = nil
			local wrote = false
			if type(fn) ~= "function" or type(writefile) ~= "function" then
				e1 = "sem getcustomasset/writefile"
			else
				local okH, data = pcall(function() return game:HttpGet(ICON_ART_URL) end)
				if not (okH and type(data) == "string" and #data > 100) then
					e1 = "download do PNG falhou: " .. tostring(data)
				else
					local okW, errW = pcall(function() writefile(path, data) end)
					wrote = okW and true or false
					if not okW then
						e1 = "writefile falhou: " .. tostring(errW)
					else
						local okA, asset = pcall(fn, path)
						if okA and type(asset) == "string" and #asset > 0 and applyAsset(asset) then
							state.iconDone = true
							state.iconStatus = "arte ok (getcustomasset)"
							return
						end
						e1 = "getcustomasset falhou: " .. tostring(okA and "vazio" or asset)
					end
				end
			end
			-- 1b) se o pcall derrubou o getcustomasset, tenta chamar direto (sem pcall) em outra thread
			if wrote and type(fn) == "function" then
				task_spawn(function()
					local asset = fn(path)
					if type(asset) == "string" and #asset > 0 and applyAsset(asset) then
						state.iconDone = true
						state.iconStatus = "arte ok (getcustomasset direto)"
					end
				end)
				local t0 = now()
				while now() - t0 < 2.5 and not state.iconDone and not state.stopped do task_wait(0.05) end
				if state.iconDone then return end
			end
			-- 2) EditableImage do Roblox
			local ok2, content, why2 = pcall(tryEditableImage)
			if ok2 and content and applyContent(content) then
				state.iconDone = true
				state.iconStatus = "arte ok (EditableImage)"
				return
			end
			local e2 = (not ok2) and tostring(content) or tostring(why2 or "?")
			state.iconStatus = "simbolo (" .. tostring(e1) .. " / " .. tostring(e2) .. ")"
		end)
	end
	do
		local down, moved, startPos, startIn, downAt = false, false, nil, nil, 0
		local function startDrag(input)
			down, moved = true, false
			startIn = input.Position
			startPos = icon.Position
			downAt = now()
		end
		icon.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				startDrag(input)
			end
		end)
		addConn(Services.UserInputService.InputChanged:Connect(function(input)
			if not down then return end
			if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
				local delta = input.Position - startIn
				if math.abs(delta.X) + math.abs(delta.Y) > 8 then moved = true end
				if moved then
					icon.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
				end
			end
		end))
		icon.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				if down and not moved then
					if App.toggleWindow then App.toggleWindow() end
				end
				down = false
			end
		end)
	end

	do
		local dragging, dragStart, startPos = false, nil, nil
		titleBar.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				dragging = true
				dragStart = input.Position
				startPos = win.Position
			end
		end)
		titleBar.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				dragging = false
			end
		end)
		addConn(Services.UserInputService.InputChanged:Connect(function(input)
			if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
				local delta = input.Position - dragStart
				win.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
			end
		end))
	end

	-- CARD DO MELHOR LANCE (textlabel que diz qual e o melhor lance)
	local bestCard = new("Frame", {
		Position = UDim2.new(0, 10, 0, 44),
		Size = UDim2.new(1, -20, 0, 64),
		BackgroundColor3 = C.card,
		BorderSizePixel = 0,
	}, win)
	round(bestCard, 12)
	outline(bestCard, C.stroke, 1, 0.4)
	local bestGrad = new("UIGradient", { Rotation = 0 }, bestCard)
	bestGrad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(22, 62, 40)),
		ColorSequenceKeypoint.new(0.45, Color3.fromRGB(11, 28, 19)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(7, 17, 12)),
	})
	bestGrad.Rotation = 20
	-- detalhe: barrinha verde na esquerda do card
	local bestBar = new("Frame", {
		Position = UDim2.new(0, 0, 0, 10),
		Size = UDim2.new(0, 3, 0, 44),
		BackgroundColor3 = C.mark,
		BorderSizePixel = 0,
	}, bestCard)
	round(bestBar, 2)
	local bestHead = new("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 10, 0, 6),
		Size = UDim2.new(1, -20, 0, 11),
		Text = "MELHOR LANCE",
		Font = Enum.Font.GothamBold,
		TextSize = 9,
		TextColor3 = C.accent,
		TextXAlignment = Enum.TextXAlignment.Left,
	}, bestCard)
	local bestBig = new("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 10, 0, 17),
		Size = UDim2.new(1, -20, 0, 26),
		Text = "—",
		Font = Enum.Font.GothamBlack,
		TextSize = 21,
		TextColor3 = C.text,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
	}, bestCard)
	local bestSub = new("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 10, 0, 44),
		Size = UDim2.new(1, -20, 0, 14),
		Text = "procurando o jogo...",
		Font = Enum.Font.Gotham,
		TextSize = 10,
		TextColor3 = C.muted,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
	}, bestCard)

	-- INTERRUPTORES (estilo do painel)
	local function switchRow(text, y, initial, onChange)
		local row = new("TextButton", {
			Position = UDim2.new(0, 10, 0, y),
			Size = UDim2.new(1, -20, 0, 32),
			BackgroundColor3 = C.card,
			BackgroundTransparency = 0.05,
			AutoButtonColor = false,
			Text = "",
			BorderSizePixel = 0,
		}, win)
		round(row, 11)
		outline(row, C.stroke, 1, 0.45)
		new("TextLabel", {
			BackgroundTransparency = 1,
			Position = UDim2.new(0, 10, 0, 0),
			Size = UDim2.new(1, -64, 1, 0),
			Text = text,
			Font = Enum.Font.GothamBold,
			TextSize = 12,
			TextColor3 = C.text,
			TextXAlignment = Enum.TextXAlignment.Left,
		}, row)
		local track = new("Frame", {
			Position = UDim2.new(1, -46, 0.5, -10),
			Size = UDim2.new(0, 36, 0, 20),
			BackgroundColor3 = C.track,
			BorderSizePixel = 0,
		}, row)
		round(track, 10)
		local trackStroke = outline(track, C.stroke, 1, 0.4)
		local fill = new("Frame", {
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundColor3 = C.accent,
			BorderSizePixel = 0,
		}, track)
		round(fill, 10)
		local fg = new("UIGradient", { Rotation = 0 }, fill)
		fg.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(72, 240, 138)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(18, 122, 68)),
		})
		local knob = new("Frame", {
			Size = UDim2.new(0, 14, 0, 14),
			Position = UDim2.new(0, 3, 0.5, -7),
			BackgroundColor3 = Color3.fromRGB(250, 246, 246),
			BorderSizePixel = 0,
		}, track)
		round(knob, 7)
		local on = initial == true
		local function apply(v, animate)
			on = v
			fill.Visible = on
			local pos = on and UDim2.new(0, 19, 0.5, -7) or UDim2.new(0, 3, 0.5, -7)
			if animate then tween(knob, 0.14, { Position = pos }) else knob.Position = pos end
			trackStroke.Color = on and C.accent or C.stroke
			trackStroke.Transparency = on and 0.25 or 0.4
		end
		apply(on, false)
		row.MouseEnter:Connect(function()
			if not state.stopped then tween(row, 0.12, { BackgroundColor3 = C.cardHover }) end
		end)
		row.MouseLeave:Connect(function()
			if not state.stopped then tween(row, 0.12, { BackgroundColor3 = C.card }) end
		end)
		row.MouseButton1Click:Connect(function()
			if state.stopped then return end
			apply(not on, true)
			if onChange then onChange(on) end
		end)
		return function(v) apply(v, false) end
	end

	local swSet = switchRow("Seta no jogo", 114, state.showMarks, function(v)
		if App.toggleMarks then App.toggleMarks(v) end
	end)
	local swThreats = switchRow("Ameaças no jogo", 150, state.drawThreats, function(v)
		if App.toggleThreats then App.toggleThreats(v) end
	end)
	local swAuto = switchRow("Lance automático", 186, state.autoPlay, function(v)
		if App.toggleAutoPlay then App.toggleAutoPlay(v) end
	end)

	-- DELAY DO LANCE (caixinha de texto, abaixo do lance automatico): 0.1 s a 10 s
	local DELAY_MIN, DELAY_MAX = 0.1, 10.0
	local delayCard = new("Frame", {
		Position = UDim2.new(0, 10, 0, 222),
		Size = UDim2.new(1, -20, 0, 48),
		BackgroundColor3 = C.card,
		BackgroundTransparency = 0.05,
		BorderSizePixel = 0,
	}, win)
	round(delayCard, 11)
	outline(delayCard, C.stroke, 1, 0.45)
	new("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 10, 0, 6),
		Size = UDim2.new(1, -90, 0, 16),
		Text = "Delay do lance (s)",
		Font = Enum.Font.GothamBold,
		TextSize = 12,
		TextColor3 = C.text,
		TextXAlignment = Enum.TextXAlignment.Left,
	}, delayCard)
	new("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 10, 0, 25),
		Size = UDim2.new(1, -90, 0, 14),
		Text = "de 0.1 a 10 segundos",
		Font = Enum.Font.Gotham,
		TextSize = 9.5,
		TextColor3 = C.muted,
		TextXAlignment = Enum.TextXAlignment.Left,
	}, delayCard)
	local delayBox = new("TextBox", {
		Position = UDim2.new(1, -76, 0, 12),
		Size = UDim2.new(0, 62, 0, 24),
		BackgroundColor3 = C.track,
		BorderSizePixel = 0,
		Text = "0.8",
		PlaceholderText = "0.8",
		PlaceholderColor3 = C.muted,
		Font = Enum.Font.GothamBold,
		TextSize = 12,
		TextColor3 = C.accent,
		TextXAlignment = Enum.TextXAlignment.Center,
		ClearTextOnFocus = false,
		TextEditable = true,
	}, delayCard)
	round(delayBox, 8)
	local delayStroke = outline(delayBox, C.stroke, 1, 0.35)

	local function setDelayUI(v)
		v = math.clamp(v, DELAY_MIN, DELAY_MAX)
		v = math.floor(v * 100 + 0.5) / 100
		state.moveDelay = v
		local txt = string.format("%.2f", v)
		txt = string.gsub(txt, "0+$", "")
		txt = string.gsub(txt, "%.$", "")
		if delayBox.Text ~= txt then delayBox.Text = txt end
	end
	local function applyDelayText(raw)
		local txt = string.gsub(tostring(raw or ""), ",", ".")
		txt = string.gsub(txt, "[^%d%.]", "")
		local n = tonumber(txt)
		if not n then
			setDelayUI(state.moveDelay)
			return
		end
		if n < DELAY_MIN then n = DELAY_MIN end
		if n > DELAY_MAX then n = DELAY_MAX end
		setDelayUI(n)
	end
	setDelayUI(state.moveDelay)
	delayBox.FocusLost:Connect(function()
		applyDelayText(delayBox.Text)
		delayStroke.Color = C.stroke
		delayStroke.Transparency = 0.35
	end)
	delayBox.Focused:Connect(function()
		delayStroke.Color = C.accent
		delayStroke.Transparency = 0.1
	end)

	-- RODAPE: nivel e diagnostico
	local function smallBtn(text, x, y, w, onClick)
		local b = new("TextButton", {
			Position = UDim2.new(0, x, 0, y),
			Size = UDim2.new(0, w, 0, 25),
			BackgroundColor3 = C.card,
			BackgroundTransparency = 0.05,
			Text = "",
			AutoButtonColor = false,
			BorderSizePixel = 0,
		}, win)
		round(b, 10)
		local s = outline(b, C.stroke, 1, 0.45)
		local lbl = new("TextLabel", {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, -8, 1, 0),
			Position = UDim2.new(0, 4, 0, 0),
			Text = text,
			Font = Enum.Font.GothamBold,
			TextSize = 11,
			TextColor3 = C.muted,
			TextTruncate = Enum.TextTruncate.AtEnd,
		}, b)
		b.MouseEnter:Connect(function()
			if not state.stopped then tween(b, 0.12, { BackgroundColor3 = C.cardHover }) end
		end)
		b.MouseLeave:Connect(function()
			if not state.stopped then tween(b, 0.12, { BackgroundColor3 = C.card }) end
		end)
		b.MouseButton1Click:Connect(function()
			if state.stopped then return end
			if onClick then onClick() end
		end)
		return b, lbl, s
	end

	local _, lblLevel = smallBtn("Nível: Medium", 10, 276, 146, function()
		if App.cycleLevel then App.cycleLevel() end
	end)
	local _, lblDiag = smallBtn("Diagnóstico", 162, 276, 138, function()
		if App.toggleDiag then App.toggleDiag() end
	end)

	-- status
	local status = new("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 12, 0, 304),
		Size = UDim2.new(1, -24, 0, 14),
		Text = "iniciando...",
		Font = Enum.Font.Gotham,
		TextSize = 9.5,
		TextColor3 = C.muted,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
	}, win)

	-- PAINEL DE DIAGNOSTICO (sobre o conteudo da janela)
	local diagFrame = new("Frame", {
		Position = UDim2.new(0, 8, 0, 44),
		Size = UDim2.new(1, -16, 0, 254),
		BackgroundColor3 = Color3.fromRGB(7, 17, 12),
		BackgroundTransparency = 0.04,
		BorderSizePixel = 0,
		Visible = false,
		ZIndex = 5,
	}, win)
	round(diagFrame, 12)
	outline(diagFrame, C.stroke, 1, 0.3)
	local diagHead = new("TextLabel", {
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 10, 0, 6),
		Size = UDim2.new(1, -80, 0, 14),
		Text = "DIAGNÓSTICO DA LEITURA",
		Font = Enum.Font.GothamBold,
		TextSize = 10,
		TextColor3 = C.accent,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 6,
	}, diagFrame)
	local diagClose = new("TextButton", {
		Position = UDim2.new(1, -52, 0, 4),
		Size = UDim2.new(0, 44, 0, 20),
		BackgroundColor3 = C.card,
		BackgroundTransparency = 0.1,
		Text = "Fechar",
		Font = Enum.Font.GothamBold,
		TextSize = 9,
		TextColor3 = C.muted,
		AutoButtonColor = false,
		BorderSizePixel = 0,
		ZIndex = 6,
	}, diagFrame)
	round(diagClose, 7)
	diagClose.MouseButton1Click:Connect(function()
		diagFrame.Visible = false
		state.diagOpen = false
	end)
	local diagScroll = new("ScrollingFrame", {
		Size = UDim2.new(1, -12, 1, -30),
		Position = UDim2.new(0, 6, 0, 24),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollBarThickness = 3,
		ScrollBarImageColor3 = C.accent,
		ZIndex = 6,
	}, diagFrame)
	local diagText = new("TextLabel", {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, -4, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Text = "",
		Font = Enum.Font.Code,
		TextSize = 9.5,
		TextColor3 = C.text,
		TextWrapped = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top,
		ZIndex = 6,
	}, diagScroll)

	ui = {
		new = new, round = round, outline = outline, tween = tween,
		bestBig = bestBig, bestSub = bestSub, bestHead = bestHead,
		lblLevel = lblLevel, status = status,
		diagFrame = diagFrame, diagText = diagText,
		swSet = swSet, swThreats = swThreats, swAuto = swAuto,
		setDelayUI = setDelayUI, win = win, icon = icon, uiScale = uiScale, delayBox = delayBox,
	}
	state.ui = ui
end

buildUI()

--==============================================================================
-- 4) LOGICA: ler o jogo, analisar, desenhar seta/ameacas, lance automatico
--==============================================================================
do
	local ui = state.ui

	local LEVELS = {
		{ name = "Amateur", depth = 4, time = 2.5 },
		{ name = "Medium", depth = 7, time = 7.0 },
		{ name = "Max", depth = 12, time = 15.0 },
	}

	--// OVERLAY: seta do melhor lance e ameacas desenhadas no tabuleiro do jogo
	local Overlay = {}
	do
		local gui, fromFill, toFill, shaft, headA, headB, label
		local threats = {}
		local THREAT_COLOR = Color3.fromRGB(255, 138, 30)
		local created = false

		local function atan2(y, x)
			if math.atan2 then return math.atan2(y, x) end
			return math.atan(y, x)
		end

		local function parentGui()
			local hui
			if gethui then
				local ok, res = pcall(gethui)
				if ok then hui = res end
			end
			return hui or Services.CoreGui
		end

		local function ensure()
			if created and gui and gui.Parent ~= nil then return true end
			created = true
			local parent = parentGui()
			if parent then
				for _, g2 in ipairs(parent:GetChildren()) do
					if g2.Name == "CRK_XADREZ_ARROW" then g2:Destroy() end
				end
			end
			gui = Instance.new("ScreenGui")
			gui.Name = "CRK_XADREZ_ARROW"
			gui.ResetOnSpawn = false
			gui.IgnoreGuiInset = true
			gui.DisplayOrder = 2147483647 -- acima da tela do jogo e do hub
			gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
			gui.Parent = parent
			if not parent then return false end

			local function mkFrame(color, trans)
				local f = Instance.new("Frame")
				f.AnchorPoint = Vector2.new(0.5, 0.5)
				f.BackgroundColor3 = color
				f.BackgroundTransparency = trans
				f.BorderSizePixel = 0
				f.Visible = false
				f.Parent = gui
				return f
			end
			fromFill = mkFrame(C.mark, 0.62)
			toFill = mkFrame(C.accent, 0.42)
			shaft = mkFrame(C.mark, 0.08)
			headA = mkFrame(C.mark, 0.08)
			headB = mkFrame(C.mark, 0.08)

			label = Instance.new("TextLabel")
			label.BackgroundColor3 = C.card
			label.BackgroundTransparency = 0.12
			label.BorderSizePixel = 0
			label.Font = Enum.Font.GothamBold
			label.TextSize = 14
			label.TextColor3 = C.text
			label.RichText = true
			label.TextXAlignment = Enum.TextXAlignment.Left
			label.Size = UDim2.new(0, 220, 0, 28)
			label.Visible = false
			label.ZIndex = 5
			label.Parent = gui
			local c1 = Instance.new("UICorner")
			c1.CornerRadius = UDim.new(0, 8)
			c1.Parent = label
			local s1 = Instance.new("UIStroke")
			s1.Color = C.mark
			s1.Thickness = 1.2
			s1.Transparency = 0.2
			s1.Parent = label
			local p1 = Instance.new("UIPadding")
			p1.PaddingLeft = UDim.new(0, 8)
			p1.PaddingRight = UDim.new(0, 8)
			p1.Parent = label

			threats = {}
			for i = 1, 14 do
				local t = mkFrame(THREAT_COLOR, 0.5)
				local stk = Instance.new("UIStroke")
				stk.Color = THREAT_COLOR
				stk.Thickness = 1.8
				stk.Transparency = 0.15
				stk.Parent = t
				threats[i] = t
			end
			return true
		end

		-- centro da casa no espaco DESTA GUI (AbsolutePosition do jogo + a compensacao da barra de topo)
		local function cellCentre(inf, sq)
			local cell = inf.boardSize.X / 8
			local f = sq % 8
			local r = math.floor(sq / 8)
			if inf.flipped then f = 7 - f else r = 7 - r end
			local ox, oy = CoordFix.offset()
			return inf.boardPos.X + (f + 0.5) * cell + ox, inf.boardPos.Y + (r + 0.5) * cell + oy, cell
		end

		function Overlay.hideArrow()
			if not created then return end
			for _, f in ipairs({ fromFill, toFill, shaft, headA, headB, label }) do
				if f then f.Visible = false end
			end
		end

		function Overlay.clearThreats()
			if not created then return end
			for i = 1, #threats do threats[i].Visible = false end
		end

		function Overlay.hideAll()
			Overlay.hideArrow()
			Overlay.clearThreats()
		end

		function Overlay.drawArrow(inf, fromIdx, toIdx, text)
			if not (inf and inf.boardPos and inf.boardSize) then return end
			if not ensure() then return end
			local x1, y1, cell = cellCentre(inf, fromIdx)
			local x2, y2 = cellCentre(inf, toIdx)
			if cell < 6 then return end
			fromFill.Position = UDim2.new(0, x1, 0, y1)
			fromFill.Size = UDim2.new(0, cell, 0, cell)
			fromFill.Visible = true
			toFill.Position = UDim2.new(0, x2, 0, y2)
			toFill.Size = UDim2.new(0, cell, 0, cell)
			toFill.Visible = true
			local dx, dy = x2 - x1, y2 - y1
			local len = math.sqrt(dx * dx + dy * dy)
			if len >= 2 then
				dx, dy = dx / len, dy / len
				local thick = math.max(3, math.floor(cell * 0.13))
				local headLen = math.max(8, cell * 0.34)
				local bx, by = x2 - dx * headLen, y2 - dy * headLen
				local sx, sy = (x1 + bx) / 2, (y1 + by) / 2
				local slen = math.sqrt((bx - x1) ^ 2 + (by - y1) ^ 2)
				shaft.Position = UDim2.new(0, sx, 0, sy)
				shaft.Size = UDim2.new(0, math.max(1, slen), 0, thick)
				shaft.Rotation = math.deg(atan2(dy, dx))
				shaft.Visible = true
				local back = atan2(-dy, -dx)
				local spread = math.rad(32)
				local function tipLine(ang)
					local lx = x2 + math.cos(ang) * headLen / 2
					local ly = y2 + math.sin(ang) * headLen / 2
					return lx, ly, math.deg(ang)
				end
				local ax, ay, ar = tipLine(back + spread)
				headA.Position = UDim2.new(0, ax, 0, ay)
				headA.Size = UDim2.new(0, headLen, 0, thick)
				headA.Rotation = ar
				headA.Visible = true
				local bx2, by2, br = tipLine(back - spread)
				headB.Position = UDim2.new(0, bx2, 0, by2)
				headB.Size = UDim2.new(0, headLen, 0, thick)
				headB.Rotation = br
				headB.Visible = true
			else
				shaft.Visible = false
				headA.Visible = false
				headB.Visible = false
			end
			if text then
				label.Text = text
				local ox, oy = CoordFix.offset()
				local vw = 1080
				pcall(function()
					local cam = workspace.CurrentCamera
					if cam and cam.ViewportSize then vw = cam.ViewportSize.X end
				end)
				local bx, by = inf.boardPos.X + ox, inf.boardPos.Y + oy
				local lw = 220
				if bx + inf.boardSize.X + 10 + lw > vw then
					label.Position = UDim2.new(0, bx, 0, by + inf.boardSize.Y + 6)
				else
					label.Position = UDim2.new(0, bx + inf.boardSize.X + 10, 0, by + 4)
				end
				label.Visible = true
			else
				label.Visible = false
			end
		end

		function Overlay.drawThreats(inf, squares)
			if not (inf and inf.boardPos and inf.boardSize) then return end
			if not ensure() then return end
			for i = 1, #threats do threats[i].Visible = false end
			local cell = inf.boardSize.X / 8
			if cell < 6 then return end
			for i = 1, math.min(#squares, #threats) do
				local x, y = cellCentre(inf, squares[i])
				local fr = threats[i]
				fr.Position = UDim2.new(0, x, 0, y)
				fr.Size = UDim2.new(0, cell * 0.86, 0, cell * 0.86)
				fr.Visible = true
			end
		end

		function Overlay.destroy()
			if gui then pcall(function() gui:Destroy() end) end
			gui = nil
			created = false
			pcall(CoordFix.destroy)
		end
	end

	local function setStatus(t)
		ui.status.Text = tostring(t)
		ui.status.TextColor3 = C.text
		state.statusHold = now() + 4
	end

	local function updateStatus()
		if state.statusHold and now() < state.statusHold then return end
		local msg
		if state.source then
			msg = "Fonte: " .. tostring(state.source.label)
		else
			msg = "Fonte: nenhuma · abra uma partida do Xadrez Phonk"
		end
		if ui.status.Text ~= msg then ui.status.Text = msg end
		ui.status.TextColor3 = C.muted
	end

	local function fmtScore(scoreWhite, info, turn)
		if info and info.mate ~= nil then
			if info.mate == 0 then return "xeque-mate" end
			if info.mate > 0 then
				return "mate em " .. tostring(info.mate) .. " para as " .. (turn == "w" and "brancas" or "pretas")
			end
			return "mate em " .. tostring(-info.mate) .. " para as " .. (turn == "w" and "pretas" or "brancas")
		end
		local v = (scoreWhite or 0) / 100
		local who = (scoreWhite or 0) >= 0 and "brancas" or "pretas"
		local sign = v > 0 and "+" or ""
		return string.format("%s%.2f (%s)", sign, v, who)
	end

	local function updateGameArrow(best)
		local src = state.source
		if src and src.kind == "phonk" then
			if state.showMarks and best and state.phonkInfo and state.phonkInfo.active then
				local mv = best.mv
				local txt = "<b>" .. Xadrez.sqName(mv.from) .. " → " .. Xadrez.sqName(mv.to)
					.. (mv.promo and ("=" .. string.upper(mv.promo)) or "") .. "</b>"
					.. (best.san and ("  " .. best.san) or "")
				Overlay.drawArrow(state.phonkInfo, mv.from, mv.to, txt)
			else
				Overlay.hideArrow()
			end
		else
			Overlay.hideArrow()
		end
	end

	local function updateThreats(st, pinfo)
		local src = state.source
		if not (src and src.kind == "phonk" and pinfo) then
			Overlay.clearThreats()
			return
		end
		if not (state.drawThreats and st and pinfo.active) then
			Overlay.clearThreats()
			return
		end
		local myColor = pinfo.side or st.turn
		local list = Xadrez.findAttacked(st, myColor)
		Overlay.drawThreats(pinfo, list)
	end

	local function setBest(best, info, st, note)
		state.best = best
		state.info = info
		if st then state.boardState = st end
		if not best then
			if info and info.stalemate then
				ui.bestBig.Text = "AFOGAMENTO"
				ui.bestSub.Text = "sem lances possíveis · empate"
				ui.bestBig.TextColor3 = C.text
			elseif info and info.mate == 0 then
				ui.bestBig.Text = "XEQUE-MATE"
				ui.bestSub.Text = "sem lances para o lado que joga agora"
				ui.bestBig.TextColor3 = C.accent
			else
				ui.bestBig.Text = "—"
				ui.bestSub.Text = note or "não consegui analisar"
				ui.bestBig.TextColor3 = C.text
			end
			Overlay.hideArrow()
			return
		end
		local mov = best.mv
		local fromName = Xadrez.sqName(mov.from)
		local toName = Xadrez.sqName(mov.to)
		local promo = mov.promo and ("=" .. string.upper(mov.promo)) or ""
		ui.bestBig.Text = " " .. fromName .. " → " .. toName .. promo
		ui.bestBig.TextColor3 = C.text
		local san = (best.san and (best.san .. " · ")) or ""
		ui.bestSub.Text = san .. fmtScore(info and info.scoreWhite or 0, info, st and st.turn or "w")
		updateGameArrow(best)
	end

	local function placementKey(st)
		local out = {}
		for sq = 0, 63 do out[sq + 1] = st.b[sq] or "." end
		return table.concat(out)
	end

	local function readPosition(rot)
		local src = state.source
		if not src then return nil, "sem leitura", nil, false end
		local ok, a, b = pcall(src.read, rot or 0)
		if not ok then return nil, "erro lendo: " .. tostring(a), nil, false end
		local hint = b
		if hint ~= "w" and hint ~= "b" then hint = state.turnHint end
		if type(a) == "string" then
			local st = Xadrez.fromFEN(a)
			if not st then return nil, "FEN do jogo inválida", nil, false end
			return st, src.label, hint, true
		elseif type(a) == "table" then
			local st, err = Reader.piecesToState(a, "w")
			if not st then return nil, err, nil, false end
			return st, src.label, hint, true
		end
		return nil, "leitura vazia", nil, false
	end

	local function resolveTurn(st, hint, fromGame)
		if state.turnOverride then
			st.turn = state.turnOverride
			return
		end
		if hint == "w" or hint == "b" then
			st.turn = hint
			return
		end
		if not fromGame then return end
		local pk = placementKey(st)
		if state.lastPlacement and pk ~= state.lastPlacement then
			state.turnTracking = state.turnTracking == "w" and "b" or "w"
		end
		state.lastPlacement = pk
		st.turn = state.turnTracking
	end

	local function detectSource()
		state.diagLines = {}
		local lines = state.diagLines
		local log = function(s) lines[#lines + 1] = tostring(s) end
		log("CRK Xadrez Hub v" .. HUB_VERSION)
		log("lugar: " .. tostring(game.PlaceId) .. " · " .. tostring(LocalPlayer and LocalPlayer.Name or "?"))
		local ok, src = pcall(Reader.detect, log)
		if ok and src then
			state.source = src
			state.sourceLabel = src.label
			log("fonte escolhida: " .. src.label)
		else
			state.source = nil
			state.sourceLabel = "nenhuma"
			log("nenhuma leitura automatica encontrada")
		end
		if state.source and state.source.kind == "phonk" then
			state.turnHint = nil
		else
			local okH, hint = pcall(Reader.findTurnHint, log)
			state.turnHint = (okH and (hint == "w" or hint == "b")) and hint or nil
		end
		state.lastPlacement = nil
		return state.source
	end

	App.detectSource = detectSource

	local function runSearch(st)
		if state.thinking then return end
		state.thinking = true
		state.gen = state.gen + 1
		local myGen = state.gen
		ui.bestHead.Text = "CALCULANDO..."
		ui.bestBig.Text = "…"
		ui.bestSub.Text = "analisando o tabuleiro"
		ui.bestBig.TextColor3 = C.muted
		task_spawn(function()
			local lv = LEVELS[state.level] or LEVELS[2]
			local ok, best, info = pcall(Xadrez.bestMove, st, { depth = lv.depth, time = lv.time, tick = task_wait, seen = state.repSeen })
			state.thinking = false
			if state.stopped or state.gen ~= myGen then return end
			ui.bestHead.Text = "MELHOR LANCE"
			if not ok then
				ui.bestBig.Text = "erro"
				ui.bestSub.Text = "não consegui analisar"
				return
			end
			if state.source and state.source.kind == "phonk" and state.source.getInfo then
				local okI, inf = pcall(state.source.getInfo)
				if okI and type(inf) == "table" then
					state.phonkInfo = inf
					if inf.active == false or inf.myTurn == false then
						return -- mudou a vez no meio da analise: nao desenha seta fora de hora
					end
				end
			end
			setBest(best, info, st)
		end)
	end

	local function phonkIdle(pinfo)
		Overlay.hideArrow()
		local key = "phonk:" .. (pinfo.active == false and ("off:" .. (pinfo.matchOver and "over" or (pinfo.homeOpen and "home" or "idle"))) or ("wait:" .. tostring(pinfo.turn)))
		if state.lastAnalyzedKey == key then return end
		state.lastAnalyzedKey = key
		state.best = nil
		ui.bestHead.Text = "MELHOR LANCE"
		ui.bestBig.Text = "—"
		ui.bestBig.TextColor3 = C.text
		if pinfo.active == false then
			ui.bestSub.Text = pinfo.matchOver and "partida encerrada" or (pinfo.homeOpen and "no menu do jogo (abrir partida)" or "fora de partida")
		elseif pinfo.myTurn == false then
			ui.bestSub.Text = "vez do adversário · aguardando..."
		end
	end

	local function step(force)
		if state.stopped then return end
		if not state.source then detectSource() end
		updateStatus()
		local pinfo = nil
		if state.source and state.source.kind == "phonk" and state.source.getInfo then
			local okI, inf = pcall(state.source.getInfo)
			if okI and type(inf) == "table" then pinfo = inf end
		end
		state.phonkInfo = pinfo
		local st, label, hint, fromGame = readPosition(0)
		if not st then
			if pinfo then
				if pinfo.active == false or pinfo.myTurn == false then
					updateThreats(nil, nil)
					phonkIdle(pinfo)
				end
				return -- animacao/transicao: mantem o que esta na tela
			end
			local key = "semleitura:" .. tostring(label)
			if force or state.lastAnalyzedKey ~= key then
				state.lastAnalyzedKey = key
				ui.bestHead.Text = "MELHOR LANCE"
				setBest(nil, nil, nil, label or "sem leitura")
				Overlay.clearThreats()
			end
			return
		end
		resolveTurn(st, hint, fromGame)
		state.boardState = st
		if state.source and state.source.kind == "phonk" then
			-- guarda as posicoes ja vistas nesta partida (o motor usa isso para nao repetir lances)
			if state.source.remoteState then
				local okRS, rsinfo = pcall(state.source.remoteState)
				local gid = okRS and type(rsinfo) == "table" and rsinfo.id or nil
				if gid ~= state.repGame then
					state.repGame = gid
					state.repSeen = nil
					state.repLastKey = nil
				end
			end
			local pk = Xadrez.positionKey and Xadrez.positionKey(st)
			if pk and pk ~= state.repLastKey then
				state.repLastKey = pk
				state.repSeen = state.repSeen or {}
				state.repSeen[pk] = math.min(9, (state.repSeen[pk] or 0) + 1)
			end
		end
		updateThreats(st, pinfo)
		if pinfo then
			if pinfo.active == false or pinfo.myTurn == false then
				if pinfo.active == false then
					Overlay.clearThreats()
					state.repSeen = nil
					state.repLastKey = nil
				end
				phonkIdle(pinfo)
				return
			end
		end
		if state.thinking then return end
		local key = placementKey(st) .. "|" .. st.turn
		if not force and key == state.lastAnalyzedKey and state.best then return end
		state.lastAnalyzedKey = key
		runSearch(st)
	end

	App.analyze = function(force)
		step(force)
	end

	App.toggleWindow = function(v)
		if not win then return end
		win.Visible = (v == nil) and (not win.Visible) or (v == true)
	end

	App.toggleMarks = function(v)
		state.showMarks = (v == nil) and (not state.showMarks) or (v == true)
		if ui.swSet then ui.swSet(state.showMarks) end
		if state.showMarks then
			if state.best then updateGameArrow(state.best) end
		else
			Overlay.hideArrow()
		end
	end

	App.toggleThreats = function(v)
		state.drawThreats = (v == nil) and (not state.drawThreats) or (v == true)
		if ui.swThreats then ui.swThreats(state.drawThreats) end
		if state.drawThreats then
			updateThreats(state.boardState, state.phonkInfo)
		else
			Overlay.clearThreats()
		end
	end

	App.toggleAutoPlay = function(v)
		state.autoPlay = (v == nil) and (not state.autoPlay) or (v == true)
		state.autoPlanKey = nil
		state.autoPlanAt = 0
		state.consecFailed = 0
		state.failKey = nil
		if ui.swAuto then ui.swAuto(state.autoPlay) end
		setStatus(state.autoPlay and "lance automático ligado" or "lance automático desligado")
	end

	App.cycleLevel = function()
		state.level = (state.level % #LEVELS) + 1
		ui.lblLevel.Text = "Nível: " .. LEVELS[state.level].name
		ui.lblLevel.TextColor3 = C.text
		state.lastAnalyzedKey = nil
		step(true)
	end

	-- clique "de verdade" na tela
	local function virtualClick(x, y)
		if type(mousemoveabs) == "function" and type(mouse1press) == "function" and type(mouse1release) == "function" then
			local okM = pcall(function() mousemoveabs(math.floor(x + 0.5), math.floor(y + 0.5)) end)
			if okM then
				task_wait(0.04)
				pcall(mouse1press)
				task_wait(0.04)
				pcall(mouse1release)
				return true
			end
		end
		local VU = Services.VirtualUser
		if VU then
			local ok = pcall(function()
				VU:CaptureController()
				VU:ClickButton1(Vector2.new(x, y), workspace.CurrentCamera.CFrame)
			end)
			if ok then return true end
		end
		local VIM = Services.VirtualInputManager
		if VIM then
			local ok = pcall(function()
				VIM:SendMouseMoveEvent(x, y, workspace)
				VIM:SendMouseButtonEvent(x, y, 0, true, game, 0)
				VIM:SendMouseButtonEvent(x, y, 0, false, game, 0)
			end)
			if ok then return true end
		end
		return false
	end

	-- jogar o lance agora (usado pelo lance automatico)
	App.play = function()
		if state.stopped or state.autoPlaying then return end
		local src = state.source
		local best = state.best
		if not (src and best and (src.remoteMove or src.clickFn)) then
			if not state.autoPlay then setStatus("sem lance pra jogar agora") end
			return
		end
		local mv = best.mv
		local fromName = Xadrez.sqName(mv.from)
		local toName = Xadrez.sqName(mv.to)
		local before = state.boardState and placementKey(state.boardState) or nil
		state.autoPlaying = true
		task_spawn(function()
			local function click(sq, useInset)
				local ok, a, b = pcall(src.clickFn, sq, useInset)
				if not ok then return false, tostring(a) end
				return a, b
			end
			-- espera o tabuleiro mudar (o lance entrou de verdade?)
			local function boardChanged(deadline)
				while now() < deadline and not state.stopped do
					task_wait(0.15)
					local st2 = readPosition(0)
					if st2 then
						local nowKey = placementKey(st2)
						if not before or nowKey ~= before then return true end
					end
				end
				return false
			end
			local played, note = false, nil
			-- 1) pelo remote do jogo (ChessBattle): nao depende do mouse e funciona no celular
			if src.remoteMove then
				local okR, errR = src.remoteMove(fromName, toName, mv.promo)
				if okR then
					played = boardChanged(now() + 2.5)
					if played then
						setStatus("lance jogado (remote) · " .. fromName .. " → " .. toName)
					else
						note = "o remote nao mudou o tabuleiro"
					end
				else
					note = tostring(errR or "remote indisponivel")
				end
			end
			-- 2) clique na tela: tenta primeiro o modo que funcionou da ultima vez (casa | casa + barra
			-- de topo); se o tabuleiro nao mudar, tenta o outro modo e guarda qual deu certo
			if not played and src.clickFn then
				local modes = { state.clickInset == true, state.clickInset ~= true }
				for attempt = 1, 2 do
					if state.stopped then break end
					local useInset = modes[attempt]
					local ok1, err1 = click(fromName, useInset)
					if not ok1 then note = tostring(err1) break end
					task_wait(0.3)
					if state.stopped then break end
					local ok2, err2 = click(toName, useInset)
					if not ok2 then note = tostring(err2) break end
					if mv.promo and src.clickPromo then
						task_wait(0.25)
						pcall(src.clickPromo, mv.promo, useInset)
					end
					played = boardChanged(now() + 2.5)
					if played then
						state.clickInset = useInset
						setStatus("lance jogado (clique) · " .. fromName .. " → " .. toName)
						break
					end
					note = note or "o jogo nao aceitou o clique"
					task_wait(0.2)
				end
			end
			if played then
				state.consecFailed = 0
			else
				state.consecFailed = (state.consecFailed or 0) + 1
				setStatus("jogar: " .. tostring(note or "nao consegui"))
			end
			task_wait(0.5)
			state.autoPlaying = false
			state.autoPlanKey = nil
			if not state.stopped then
				state.lastAnalyzedKey = nil
				step(false)
			end
		end)
	end

	local function autoPlayTick()
		if not state.autoPlay or state.stopped then
			state.autoPlanKey = nil
			return
		end
		if state.autoPlaying or state.thinking then return end
		local pinfo = state.phonkInfo
		local src = state.source
		if not (pinfo and pinfo.active and pinfo.myTurn and src and (src.remoteMove or src.clickFn)) then
			state.autoPlanKey = nil
			return
		end
		if pinfo.state and pinfo.state ~= "idle" then return end
		if not state.best then return end
		local key = state.lastAnalyzedKey
		if not key then return end
		if state.failKey ~= key then
			state.failKey = key
			state.consecFailed = 0
		end
		if (state.consecFailed or 0) >= 3 then return end
		if state.autoPlanKey ~= key then
			state.autoPlanKey = key
			state.autoPlanAt = now() + (state.moveDelay or 0.8)
			return
		end
		if now() < state.autoPlanAt then return end
		state.autoPlanKey = nil
		App.play()
	end

	App.toggleDiag = function()
		state.diagOpen = not state.diagOpen
		ui.diagFrame.Visible = state.diagOpen
		if state.diagOpen then
			local lines = {}
			for _, l in ipairs(state.diagLines) do lines[#lines + 1] = l end
			if state.source then lines[#lines + 1] = "fonte atual: " .. tostring(state.source.label) end
			if state.best then lines[#lines + 1] = "melhor lance calculado: " .. tostring(state.best.uci) end
			if state.phonkInfo then
				lines[#lines + 1] = "PlayerSide=" .. tostring(state.phonkInfo.side) .. "  Turn=" .. tostring(state.phonkInfo.turn)
				lines[#lines + 1] = "ativo=" .. tostring(state.phonkInfo.active) .. "  minhaVez=" .. tostring(state.phonkInfo.myTurn)
			end
			if state.source and state.source.readInfo then
				local ri = state.source.readInfo
				lines[#lines + 1] = "pecas lidas=" .. tostring(ri.pieces) .. "  fora da casa=" .. tostring(ri.moving)
					.. "  repetidas=" .. tostring(ri.dup) .. "  casa=" .. tostring(ri.cell and string.format("%.1f", ri.cell) or "?")
				lines[#lines + 1] = "mapa: " .. tostring(ri.source) .. (ri.ok and "  (leitura ok)" or ("  (" .. tostring(ri.err or "sem leitura") .. ")"))
			end
			if state.source and state.source.coords then
				local okC, dx, dy = pcall(state.source.coords)
				if okC then lines[#lines + 1] = string.format("ajuste da barra de topo: x=%.1f y=%.1f", tonumber(dx) or 0, tonumber(dy) or 0) end
			end
			if state.source and state.source.clickInfo then
				local ci = state.source.clickInfo
				lines[#lines + 1] = "clique: modo " .. (state.clickInset and "casa + ajuste" or "casa")
					.. "   ultimo: " .. tostring(ci.x and string.format("%.0f,%.0f", ci.x, ci.y) or "-")
					.. (ci.inset and " (com ajuste)" or " (sem ajuste)")
			end
			if state.source and state.source.remoteState then
				local okR, rinfo = pcall(state.source.remoteState)
				if okR and type(rinfo) == "table" then
					lines[#lines + 1] = "remote ChessBattle: " .. (rinfo.ready and "ok" or "nao encontrado")
						.. "   id=" .. tostring(rinfo.id ~= nil and rinfo.id or "-")
						.. "   ply=" .. tostring(rinfo.ply ~= nil and rinfo.ply or "-")
					if rinfo.last then
						lines[#lines + 1] = "ultimo lance pelo remote: " .. tostring(rinfo.last.from) .. " → "
							.. tostring(rinfo.last.to)
							.. (rinfo.last.promo and ("=" .. string.upper(tostring(rinfo.last.promo))) or "")
							.. "   ply " .. tostring(rinfo.last.ply) .. "   id " .. tostring(rinfo.last.id)
					end
					if rinfo.err then lines[#lines + 1] = "erro do remote: " .. tostring(rinfo.err) end
				end
			end
			lines[#lines + 1] = "icone: " .. tostring(state.iconStatus or "simbolo (sem arte)")
			if type(identifyexecutor) == "function" then
				local okE, nm = pcall(identifyexecutor)
				if okE and nm then lines[#lines + 1] = "executor: " .. tostring(nm) end
			end
			if state.boardState then lines[#lines + 1] = "FEN: " .. Xadrez.toFEN(state.boardState) end
			if #lines == 0 then lines[1] = "(sem registros)" end
			ui.diagText.Text = table.concat(lines, "\n")
			if setclipboard then pcall(setclipboard, table.concat(lines, "\n")) end
		end
	end

	-- loop principal (0.25 s): le o jogo, analisa quando muda e toca o lance automatico
	task_spawn(function()
		while not state.stopped do
			if not state.thinking then
				pcall(function() step(false) end)
			end
			pcall(autoPlayTick)
			task_wait(0.25)
		end
	end)

	-- primeira leitura
	task_spawn(function()
		task_wait(0.1)
		if state.stopped then return end
		ui.lblLevel.Text = "Nível: " .. LEVELS[state.level].name
		ui.lblLevel.TextColor3 = C.text
		step(false)
	end)

	App.stop = function()
		state.stopped = true
		Overlay.destroy()
		for _, c in ipairs(state.conns) do
			pcall(function() c:Disconnect() end)
		end
		state.conns = {}
		if state.source and state.source.disconnect then pcall(state.source.disconnect) end
		if ScreenGui then
			pcall(function() ScreenGui:Destroy() end)
		end
		if __CRK_XADREZ_STOP == App.stop then
			__CRK_XADREZ_STOP = nil
		end
	end
end

-- registra o stop pra o interruptor da aba FARM desligar o hub (variavel global)
__CRK_XADREZ_STOP = App.stop
]======]
