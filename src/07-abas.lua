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
local URL_XADREZ_HUB = "https://raw.githubusercontent.com/Crk150/crk-painel-v2/ba2146263f665f6b06bbf5d6c98d2f7d81f8b820/CRK%20Xadrez%20Hub.lua"
createToggle("Xadrez Phonk", FarmContainer, function(s)
	if s then
		local ok = CRKLog.loadExternal(URL_XADREZ_HUB)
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
end, { icon = "target", desc = "Abre o Hub do Xadrez Phonk: mostra o melhor lance e destaca as casas no tabuleiro (lê o jogo ou aceita uma FEN)." })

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

