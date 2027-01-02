--// AIMBOTS (Player e NPC)
local aimRayParams = nil

-- o alvo esta visivel? (linha de visao sem parede no meio)
local function isTargetVisible(cam, root)
	local parentModel = root.Parent
	if not parentModel then return false end
	if not aimRayParams then
		local ok, p = pcall(function()
			local rp = RaycastParams.new()
			pcall(function() rp.FilterType = Enum.RaycastFilterType.Exclude end)
			pcall(function() rp.FilterType = Enum.RaycastFilterType.Blacklist end)
			rp.IgnoreWater = true
			return rp
		end)
		if not ok or not p then return true end
		aimRayParams = p
	end
	local myChar = LocalPlayer.Character
	aimRayParams.FilterDescendantsInstances = myChar and { myChar } or {}
	local origin = cam.CFrame.Position
	local dir = root.Position - origin
	if dir.Magnitude < 1 then return true end
	local hit = Workspace:Raycast(origin, dir, aimRayParams)
	if not hit then return true end
	local inst = hit.Instance
	return inst ~= nil and inst:IsDescendantOf(parentModel)
end

-- pega a peca do corpo escolhida no seletor "Mira" (cai no root se a peca nao existir)
local function getAimPart(char, partKey, fallback)
	if not char then return fallback end
	for _, bp in ipairs(BODY_PARTS) do
		if bp.key == partKey then
			local isR15 = char:FindFirstChild("UpperTorso") ~= nil
			local part = char:FindFirstChild(isR15 and bp.r15 or bp.r6)
			if not part then part = char:FindFirstChild(bp.r15) or char:FindFirstChild(bp.r6) end
			if part then return part end
			break
		end
	end
	return fallback
end

local function pickAimTarget(cam, wantPlayers)
	local myChar = LocalPlayer.Character
	local best, bestDist = nil, math.huge
	local vp = cam.ViewportSize
	local cx, cy = vp.X / 2, vp.Y / 2
	local fovRadius = fovSize / 2
	local onlyVisible = wantPlayers and aimbotPlayerVisibleOnly or ((not wantPlayers) and aimbotNpcVisibleOnly)
	local partKey = wantPlayers and aimPartPlayer or aimPartNpc

	local function consider(root)
		local aimPart = getAimPart(root.Parent, partKey, root) or root
		local sp, onScreen = cam:WorldToViewportPoint(aimPart.Position)
		if not onScreen or sp.Z <= 0 then return end
		if fovEnabled then
			local dx, dy = sp.X - cx, sp.Y - cy
			if math.sqrt(dx * dx + dy * dy) > fovRadius then return end
		end
		local dist = (aimPart.Position - cam.CFrame.Position).Magnitude
		-- primeiro ve se o alvo e mais perto que o melhor ate agora; o raycast de visao e o ultimo teste
		if dist >= bestDist or dist > aimbotMaxDist then return end
		if onlyVisible and not isTargetVisible(cam, aimPart) then return end
		bestDist = dist
		best = aimPart
	end

	if wantPlayers then
		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= LocalPlayer and not C.espOpts.ignore[string.lower(player.Name)] then
				local char = player.Character
				local hum = char and char:FindFirstChildOfClass("Humanoid")
				local root = char and char:FindFirstChild("HumanoidRootPart")
				if hum and hum.Health > 0 and root then
					consider(root)
				end
			end
		end
	else
		for model in pairs(npcModels) do
			if model.Parent and model ~= myChar and not C.espOpts.ignore[string.lower(model.Name)] then
				if Players:GetPlayerFromCharacter(model) then
					npcModels[model] = nil -- virou personagem de jogador: sai do cache
				else
					local hum = model:FindFirstChildOfClass("Humanoid")
					if hum and hum.Health > 0 then
						local root = model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Head")
						if root then consider(root) end
					end
				end
			end
		end
	end
	return best
end

track(RunService.RenderStepped:Connect(function(dt)
	if not isNpcAimbotActive and not isPlayerAimbotActive then return end

	local cam = Workspace.CurrentCamera
	if not cam then return end

	local target = nil
	if isPlayerAimbotActive then
		target = pickAimTarget(cam, true)
	end
	if not target and isNpcAimbotActive then
		target = pickAimTarget(cam, false)
	end

	if target and target.Parent then
		local camPos = cam.CFrame.Position
		local targetPos = target.Position
		local aimCfg = C.ext and C.ext.aim
		if aimCfg and aimCfg.predict > 0 then
			local vel = nil
			local okV, v1 = pcall(function() return target.AssemblyLinearVelocity end)
			if okV and typeof(v1) == "Vector3" then
				vel = v1
			else
				local okV2, v2 = pcall(function() return target.Velocity end)
				if okV2 and typeof(v2) == "Vector3" then vel = v2 end
			end
			if vel then
				local dist = (targetPos - camPos).Magnitude
				targetPos = targetPos + vel * (dist / 1000 * aimCfg.predict)
			end
		end
		local desired = CFrame.lookAt(camPos, targetPos)
		-- suavizacao por tempo (todo frame): valor 1 = mira brusca, valor 10 = mira bem suave
		local rate = 24 / math.clamp(aimbotSmooth * 10, 1, 10)
		local step = math.min(dt or (1 / 60), 0.1)
		local alpha = 1 - math.exp(-rate * step)
		cam.CFrame = cam.CFrame:Lerp(desired, alpha)
		if aimCfg and aimCfg.autoFire then
			local now = os.clock()
			if now >= (aimCfg.nextFire or 0) then
				local to = targetPos - camPos
				if to.Magnitude > 0.5 and cam.CFrame.LookVector:Dot(to.Unit) > 0.997 then
					aimCfg.nextFire = now + (aimCfg.fireInterval or 0.12)
					pcall(function()
						local vu = game:GetService("VirtualUser")
						vu:CaptureController()
						local vp = cam.ViewportSize
						vu:ClickButton1(Vector2.new(vp.X / 2, vp.Y / 2))
					end)
				end
			end
		end
	end
end))

--// LOOP PRINCIPAL (speed/jump, noclip, spin)
local noclipOriginals = {}

track(RunService.Stepped:Connect(function()
	local char = LocalPlayer.Character
	if not char then return end
	local hum = char:FindFirstChildOfClass("Humanoid")

	if hum then
		pcall(function()
			if speedControl.enabled() then
				if not speedJump.speedCaptured then captureSpeedDefault() end
				hum.WalkSpeed = speedControl.value()
			end
			if jumpControl.enabled() then
				if not speedJump.jumpCaptured then captureJumpDefault() end
				applyJumpValue(jumpControl.value())
			end
		end)
	end

	if isNoclipActive then
		for _, v in ipairs(char:GetDescendants()) do
			if v:IsA("BasePart") then
				if noclipOriginals[v] == nil then
					noclipOriginals[v] = v.CanCollide
				end
				v.CanCollide = false
			end
		end
	elseif next(noclipOriginals) then
		for part, collide in pairs(noclipOriginals) do
			if part and part.Parent then part.CanCollide = collide end
		end
		table.clear(noclipOriginals)
	end

	if isSpin then
		local root = char:FindFirstChild("HumanoidRootPart")
		if root then
			root.CFrame = root.CFrame * CFrame.Angles(0, math.rad(25), 0)
		end
	end
end))

--// LISTENER DE TECLADO
local KEYCODE_ALIAS = {
	One = "1", Two = "2", Three = "3", Four = "4", Five = "5",
	Six = "6", Seven = "7", Eight = "8", Nine = "9", Zero = "0",
}
track(UIS.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end
	if input.UserInputType ~= Enum.UserInputType.Keyboard then return end

	local keyName = input.KeyCode.Name
	-- RightControl abre e fecha o painel depois do login (util quando o icone flutuante esta escondido;
	-- RightShift fica de fora porque conflita com o Shift Lock do Roblox)
	if keyName == "RightControl" then
		if panelUnlocked and MainFrame then
			MainFrame.Visible = not MainFrame.Visible
		end
		return
	end
	if not keybindsEnabled then return end

	local pressedKey = (KEYCODE_ALIAS[keyName] or keyName):upper()
	for box, action in pairs(keybindActions) do
		if box and box.Parent then
			local key = box.Text
			if key ~= "" and key:upper() == pressedKey then
				local ok, err = pcall(action)
				if not ok then warn("[CRK] Erro no keybind: " .. tostring(err)) end
			end
		end
	end
end))
