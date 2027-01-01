--// TELA DE LOGIN
-- (dentro de uma funcao para nao estourar o limite de 200 variaveis locais do Luau em -O0 e em
--  versoes antigas do compilador; um bloco "do" nao reduz esse limite)
local function buildLogin()
LoginFrame = Instance.new("Frame", ScreenGui)
LoginFrame.Name = "LoginFrame"
LoginFrame.Size = UDim2.new(0, 380, 0, 330)
LoginFrame.Position = UDim2.new(0.5, -190, 0.5, -165)
LoginFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
LoginFrame.BackgroundTransparency = 0
LoginFrame.BorderSizePixel = 0
LoginFrame.ZIndex = 30
corner(LoginFrame, 18)
LoginScale = Instance.new("UIScale", LoginFrame)
LoginScale.Scale = 1
fitWindow()

-- fundo com o mesmo gradiente escuro/vermelho do painel
local loginBgGrad = Instance.new("UIGradient", LoginFrame)
loginBgGrad.Rotation = 20
loginBgGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(46, 5, 14)),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(8, 5, 8)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(34, 3, 12)),
})

-- borda em gradiente vermelho -> rosa
local loginStroke = stroke(LoginFrame, Color3.fromRGB(255, 255, 255), 1.5, 0.02)
local loginStrokeGrad = Instance.new("UIGradient", loginStroke)
loginStrokeGrad.Rotation = 45
loginStrokeGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 24, 48)),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 120, 190)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 24, 48)),
})

local LoginCard = Instance.new("Frame", LoginFrame)
LoginCard.Size = UDim2.new(1, 0, 1, 0)
LoginCard.BackgroundTransparency = 1

local LoginIcon = Instance.new("ImageLabel", LoginCard)
LoginIcon.Size = UDim2.new(0, 62, 0, 62)
LoginIcon.Position = UDim2.new(0.5, -31, 0, 22)
LoginIcon.BackgroundTransparency = 1
LoginIcon.Image = CONFIG.ICON_IMAGE
Instance.new("UICorner", LoginIcon).CornerRadius = UDim.new(1, 0)

-- borda do icone em gradiente vermelho -> rosa
local loginIconStroke = stroke(LoginIcon, Color3.fromRGB(255, 255, 255), 2, 0)
local loginIconGrad = Instance.new("UIGradient", loginIconStroke)
loginIconGrad.Rotation = 45
loginIconGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 24, 48)),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 120, 190)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 24, 48)),
})

local LoginTitle = Instance.new("TextLabel", LoginCard)
LoginTitle.Text = "CRK PAINEL"
LoginTitle.Font = Enum.Font.GothamBlack
LoginTitle.TextSize = 24
LoginTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
LoginTitle.TextXAlignment = Enum.TextXAlignment.Center
LoginTitle.BackgroundTransparency = 1
LoginTitle.Size = UDim2.new(1, 0, 0, 30)
LoginTitle.Position = UDim2.new(0, 0, 0, 92)
-- titulo: gradiente vermelho -> rosa com deslize
local loginTitleGrad = Instance.new("UIGradient", LoginTitle)
loginTitleGrad.Rotation = 0
loginTitleGrad.Color = SLIDE_GRAD
slideGradient(loginTitleGrad, 2.6)

local LoginSub = Instance.new("TextLabel", LoginCard)
LoginSub.Text = "Digite sua senha para continuar."
LoginSub.Font = Enum.Font.Gotham
LoginSub.TextSize = 12
LoginSub.TextColor3 = C.muted
LoginSub.TextXAlignment = Enum.TextXAlignment.Center
LoginSub.BackgroundTransparency = 1
LoginSub.Size = UDim2.new(1, 0, 0, 16)
LoginSub.Position = UDim2.new(0, 0, 0, 122)

local PasswordBox = Instance.new("TextBox", LoginCard)
PasswordBox.Name = "PasswordBox"
PasswordBox.Size = UDim2.new(0, 300, 0, 40)
PasswordBox.Position = UDim2.new(0.5, -150, 0, 162)
PasswordBox.PlaceholderText = "Senha"
PasswordBox.Text = ""
PasswordBox.Font = Enum.Font.Gotham
PasswordBox.TextSize = 14
PasswordBox.TextColor3 = C.text
PasswordBox.BackgroundColor3 = C.card
PasswordBox.BorderSizePixel = 0
corner(PasswordBox, 10)
stroke(PasswordBox, C.stroke, 1, 0.6)

-- senha mascarada: o Roblox nao tem campo de senha; o texto vira bolinhas e o valor real fica aqui
local passwordValue = ""
local maskedPassword = ""
local updatingPassword = false

PasswordBox:GetPropertyChangedSignal("Text"):Connect(function()
	if updatingPassword then return end
	local raw = PasswordBox.Text
	updatingPassword = true
	if raw:sub(1, #maskedPassword) == maskedPassword then
		-- digitou no fim
		passwordValue = passwordValue .. raw:sub(#maskedPassword + 1)
	elseif maskedPassword:sub(1, #raw) == raw then
		-- apagou do fim
		passwordValue = passwordValue:sub(1, #raw)
	else
		-- selecao trocada, colagem no meio ou campo limpo: vale o texto digitado
		passwordValue = raw:gsub("%*", "")
	end
	local masked = string.rep("*", #passwordValue) -- "*" (1 byte) para as contas de tamanho baterem
	PasswordBox.Text = masked
	PasswordBox.CursorPosition = #masked + 1
	maskedPassword = masked
	updatingPassword = false
end)

local function clearPassword()
	passwordValue = ""
	maskedPassword = ""
	updatingPassword = true
	PasswordBox.Text = ""
	updatingPassword = false
end

local LoginButton = Instance.new("TextButton", LoginCard)
LoginButton.Name = "LoginButton"
LoginButton.Size = UDim2.new(0, 300, 0, 40)
LoginButton.Position = UDim2.new(0.5, -150, 0, 210)
LoginButton.Text = ""
LoginButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
LoginButton.BorderSizePixel = 0
LoginButton.AutoButtonColor = false
corner(LoginButton, 10)
local loginBtnGrad = Instance.new("UIGradient", LoginButton)
loginBtnGrad.Rotation = 0
loginBtnGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 24, 48)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 110, 170)),
})

local LoginButtonLabel = Instance.new("TextLabel", LoginButton)
LoginButtonLabel.Name = "Label"
LoginButtonLabel.Text = "Entrar"
LoginButtonLabel.Font = Enum.Font.GothamBold
LoginButtonLabel.TextSize = 14
LoginButtonLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
LoginButtonLabel.BackgroundTransparency = 1
LoginButtonLabel.Size = UDim2.new(1, 0, 1, 0)

local LoginButtonScale = Instance.new("UIScale", LoginButton)
LoginButtonScale.Scale = 1

local LoginStatus = Instance.new("TextLabel", LoginCard)
LoginStatus.Name = "LoginStatus"
LoginStatus.Size = UDim2.new(0, 300, 0, 18)
LoginStatus.Position = UDim2.new(0.5, -150, 0, 258)
LoginStatus.BackgroundTransparency = 1
LoginStatus.Text = ""
LoginStatus.Font = Enum.Font.GothamMedium
LoginStatus.TextSize = 12
LoginStatus.TextColor3 = C.accent
LoginStatus.TextXAlignment = Enum.TextXAlignment.Center

LoginButton.MouseEnter:Connect(function()
	tween(LoginButton, 0.12, { BackgroundTransparency = 0.12 })
end)
LoginButton.MouseLeave:Connect(function()
	tween(LoginButton, 0.12, { BackgroundTransparency = 0 })
end)
LoginButton.MouseButton1Down:Connect(function()
	tween(LoginButtonScale, 0.07, { Scale = 0.97 })
end)
LoginButton.MouseButton1Up:Connect(function()
	tween(LoginButtonScale, 0.12, { Scale = 1 })
end)

local function tryLogin()
	local now = os.clock()

	if now < lockedUntil then
		clearPassword()
		LoginStatus.Text = string.format("Aguarde %ds para tentar de novo.", math.ceil(lockedUntil - now))
		return
	end

	if sha256hex(PASSWORD_SALT .. passwordValue) == PASSWORD_HASH then
		loginAttempts = 0
		clearPassword()
		LoginStatus.Text = ""
		LoginFrame.Visible = false
		panelUnlocked = true
		MainFrame.Visible = true
		local targetScale = fitWindow()
		winScale.Scale = targetScale * 0.94
		tween(winScale, 0.2, { Scale = targetScale })
		notify("CRK Painel", "Acesso liberado.", C.green)

		if not FloatIconRef then
			FloatIconRef = Instance.new("ImageButton", ScreenGui)
			FloatIconRef.Name = "FloatIcon"
			FloatIconRef.Size = UDim2.new(0, 46, 0, 46)
			FloatIconRef.Position = UDim2.new(0.015, 0, 0.5, -23)
			FloatIconRef.Image = CONFIG.ICON_IMAGE
			FloatIconRef.BackgroundColor3 = C.card
			FloatIconRef.BackgroundTransparency = 0.05
			FloatIconRef.BorderSizePixel = 0
			FloatIconRef.ZIndex = 20
			corner(FloatIconRef, 23)
			stroke(FloatIconRef, C.accent, 2, 0)
			FloatIconRef.MouseButton1Click:Connect(function()
				if dragMoved then
					dragMoved = false
					return
				end
				MainFrame.Visible = not MainFrame.Visible
			end)
			makeDraggable(FloatIconRef, FloatIconRef)
		end
	else
		clearPassword()
		loginAttempts = loginAttempts + 1
		if loginAttempts >= MAX_LOGIN_ATTEMPTS then
			loginAttempts = 0
			lockedUntil = now + LOGIN_LOCK_SECONDS
			LoginStatus.Text = "Muitas tentativas. Tente novamente em " .. LOGIN_LOCK_SECONDS .. " s."
		else
			LoginStatus.Text = string.format("Senha incorreta. Restam %d tentativas.", MAX_LOGIN_ATTEMPTS - loginAttempts)
		end
	end
end

LoginButton.MouseButton1Click:Connect(tryLogin)
PasswordBox.FocusLost:Connect(function(enterPressed)
	if enterPressed then tryLogin() end
end)

end
buildLogin()

--// UNLOAD
unloadAll = function()
	pcall(stopRevealAnomal)
	pcall(function() setXRay(false) end)
	pcall(function() handleAntiLag(false) end)
	pcall(restoreSpeed)
	pcall(restoreJump)
	speedJump.speedActive = false
	speedJump.jumpActive = false

	isNoclipActive = false
	isNpcAimbotActive = false
	isSpin = false
	for part, collide in pairs(noclipOriginals) do
		pcall(function()
			if part and part.Parent then part.CanCollide = collide end
		end)
	end
	table.clear(noclipOriginals)

	local okG, g = pcall(function() return getgenv and getgenv() end)
	if okG and type(g) == "table" and g.__CRK_REVEAL_ANOMAL_STOP then
		pcall(g.__CRK_REVEAL_ANOMAL_STOP)
		g.__CRK_REVEAL_ANOMAL_STOP = nil
	end

	pcall(function() setAntiAfk(false) end)
	for _, t in pairs(espTracks) do
		if t.highlight then pcall(function() t.highlight:Destroy() end) end
	end
	table.clear(espTracks)

	disconnectTracked()
	if ScreenGui then ScreenGui:Destroy() end
end

-- deixa o unload registrado: uma proxima execucao do script chama ele e derruba os loops deste painel
do
	local okU2, gU2 = pcall(function() return getgenv and getgenv() end)
	if okU2 and type(gU2) == "table" then
		gU2.__CRK_PAINEL_UNLOAD = unloadAll
	end
end

--// PAGINA INICIAL
switchTab("farm")
