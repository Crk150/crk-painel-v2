--// CRK PAINEL - VISUAL PRETO E VERMELHO
-- Versao 9.28 - FARM/BUFFS/DEV: automacao de prompts e remotes, voo/pulo infinito, ESP+aimbot novos e ferramentas do dono:
--   * FARM: Auto Prompt (aperta sozinho os ProximityPrompt de coleta/bau num raio, filtro Recompensa ou Tudo),
--     Gravar remotes (guarda os FireServer/InvokeServer do jogo com nome e argumentos), Repetir ultimo remote
--     (uma vez ou a cada X s) e Rejoin (mesma sala/servidor)
--   * BUFFS: Voo (BodyVelocity; analogico/WASD move, pulo sobe e Ctrl desce), Pulo infinito, Teleporte no toque
--     (celular), Aimbot Predicao (adianta o alvo pelo movimento) e Aimbot Auto-atirar; ESP com Distancia, Vida,
--     Filtrar time e lista de Ignorados
--   * DEV: Monitor de remotes ao vivo (nome, argumentos, copiar/repetir/limpar), caixinha para rodar Lua na hora,
--     lista de jogadores com teleporte em um toque, botao para ir ao NPC mais proximo e Gravidade ajustavel
--
-- Versao 9.27 - Xadrez Phonk: motor mais forte e automatico sozinho (hub 2.0):
--   * avaliacao nova: peoes dobrados/isolados/passados, torres em coluna aberta e na setima, escudo
--     do rei e rei centralizado no final; busca com killers/history e poda delta na quiescencia
--   * niveis renomeados e com mais tempo: Amateur (2,5 s), Medium (7 s), Max (15 s)
--   * o Lance automatico ja abre ligado (sem precisar ligar na mao)
--   * card da FARM aponta para o hub 2.0 (URL fixada no commit 7bfdd70) e a copia embutida e a 2.0
--
-- Versao 9.26 - Xadrez Phonk: nao some atras da tela do jogo, motor sem repeticao (hub 1.9) e login mais rapido:
--   * o ScreenGui do painel (2147483645) e o do hub (2147483640) e a seta (2147483647) ficaram com
--     DisplayOrder no maximo: a tela que o Xadrez Phonk cria quando comeca partida nova nao cobre
--     mais o painel principal, o hub nem os icones flutuantes
--   * o motor agora guarda as posicoes ja vistas na partida (pecas + vez + roque + en passant): o lance
--     que repete a mesma posicao pela 2a vez leva -30 e pela 3a vez vira 0 (empate), para de ficar
--     repetindo/shuffling as pecas
--   * carregamento do login encurtado de ~10 s para ~3 s (3 mensagens, barra em 3 s)
--   * card da FARM aponta para o hub 1.9 (URL fixada no commit 9f179ba) e a copia embutida e a 1.9
--
-- Versao 9.25 - Xadrez Phonk: icone flutuante tentando mais caminhos (hub 1.8):
--   * o hub tenta getcustomasset do jeito normal e, se o executor derrubar, chama direto numa thread
--     separada (Arceus X documenta getcustomasset, mas pode falhar dentro de pcall)
--   * se nao der, monta a imagem com EditableImage do Roblox (AssetService:CreateEditableImage +
--     WritePixelsBuffer + Content) usando xadrez-icone.rgba do repositorio, sem getcustomasset
--   * o Diagnostico ganhou as linhas "icone: ..." (qual caminho/erro) e "executor: ..."; a reserva
--     virou a letra Q (o cavalo ♞ nao tem glifo no celular e aparecia como quadradinho)
--   * card da FARM aponta para o hub 1.8 (URL fixada no commit 36ebf89) e a copia embutida e a 1.8
--
-- Versao 9.24 - Xadrez Phonk: icone flutuante com a arte da rainha (hub 1.7):
--   * o botao flutuante do hub virou a arte do arquivo xadrez-icone.png (no repo), recortada
--     em circulo, com aro verde e o mesmo pulso; o hub baixa a imagem e usa writefile + getcustomasset
--     para virar asset do ImageLabel; se o executor nao deixar, fica o simbolo de cavalo (♞)
--   * card da FARM aponta para o hub 1.7 (URL fixada no commit 5e82ae3) e a copia embutida e a 1.7
--
-- Versao 9.23 - Xadrez Phonk: lance automatico pelo remote do jogo (hub 1.6):
--   * o lance automatico nao depende mais do clique simulado: manda o mesmo pedido que o jogo manda
--     ao clicar (ChessBattle:FireServer("move", idDaPartida, ply, origem, destino, promocao));
--     o id da partida e o ply saem dos eventos do ChessBattle e do atributo Ply do ForkStudy
--   * funciona com o mouse parado e no celular, onde o clique simulado nao chega no jogo; o clique
--     na tela continua como reserva (com o ajuste da barra de topo como modo padrao)
--   * diagnostico mostra o remote, o id da partida, o ply e o ultimo lance mandado
--   * card da FARM aponta para o hub 1.6 (URL fixada no commit 00b8dc7) e a copia embutida e a 1.6
--
-- Versao 9.22 - Xadrez Phonk: clique do lance automatico na casa certa (hub 1.5):
--   * o clique estava somando o ajuste da barra de topo (que so vale para o desenho do overlay) e
--     caia fora da casa, com o mouse passeando perdido; agora o clique usa a mesma coordenada do
--     AbsolutePosition, que e a que o mouse/clique do jogo usa
--   * se o tabuleiro nao mudar depois do clique, ele tenta o outro modo (com ajuste) e guarda qual
--     funcionou; o diagnostico mostra o modo do clique e a ultima coordenada
--   * card da FARM aponta para o hub 1.5 (URL fixada no commit 6567dcb) e a copia embutida e a 1.5
--
-- Versao 9.21 - Xadrez Phonk: lance automatico funcionando e visual novo (hub 1.4):
--   * lance automatico voltou a jogar: o clique usava uma funcao que sumiu na 1.3 (cellCenter) e
--     derrubava a tarefa; agora o clique e protegido, confere se o tabuleiro mudou e tenta de novo
--     (para depois de 3 falhas seguidas)
--   * visual do painel do hub em verde e preto com gradiente, borda que pulsa, brilho na barra de
--     titulo e hover nos botoes; icone flutuante de peca de xadrez (ICON_SYMBOL) que abre/fecha o painel
--   * botoes + e - ao lado do X para aumentar/diminuir o painel (0.8x a 1.5x)
--   * delay do lance virou caixinha de texto: 0.1 s a 10 s (em vez do arrastavel)
--   * card da FARM aponta para o hub 1.4 (URL fixada no commit d089711) e a copia embutida e a 1.4
--
-- Versao 9.20 - Xadrez Phonk: leitura das pecas e desenho no lugar certo (hub 1.3):
--   * a seta, as casas destacadas e as ameacas estavam saindo deslocadas para cima (e o clique do
--     lance automatico errando a casa) porque o AbsolutePosition do jogo e medido depois da barra
--     de topo e o overlay/clique usam a tela inteira: agora uma sonda mede esse deslocamento sozinha
--   * a leitura das pecas usa as casas "a1".."h8" do proprio Board (cada peca vai para a casa mais
--     proxima pelo centro, sem depender de moldura nem de espelhamento); sem as casas, cai na grade
--     pela moldura do Board (continua espelhando no lado preto)
--   * leitura agora olha todos os descendentes do Board e espera a peca assentar na casa (em vez de
--     descartar o tabuleiro inteiro quando uma peca esta no meio da animacao)
--   * diagnostico mostra pecas lidas, casas fora do lugar, origem do mapa, ajuste da barra e FEN
--   * card da FARM aponta para o hub 1.3 (URL fixada no commit 19c1269) e a copia embutida e a 1.3
--
-- Versao 9.19 - Xadrez Phonk: mini menu no estilo do painel (hub 1.2):
--   * a janela virou um mini menu compacto (fica no canto direito, arrastavel, nao cobre mais o jogo)
--     com o TextLabel do melhor lance (ex.: g1 -> f3 + notacao/vantagem), "Seta no jogo",
--     "Ameacas no jogo", "Lance automatico" e o "Delay do lance" ajustavel (0.2–5.0 s) logo abaixo
--   * a seta do melhor lance e desenhada no tabuleiro do jogo; as ameacas (pecas suas que o adversario
--     pode capturar) aparecem destacadas em laranja no proprio tabuleiro, nao no painel
--   * "Lance automatico" clica o lance sozinho depois do delay (promocao: BattleMenu)
--   * sem mini tabuleiro dentro da janela (o desenho agora e no jogo); diagnóstico continua no botão
--   * card da FARM aponta para o hub 1.2 (URL fixada no commit b1e0e2c) e a copia embutida e a 1.2
--
-- Versao 9.18 - Xadrez Phonk: leitura do jogo de verdade e seta no tabuleiro:
--   * hub 1.1 le o tabuleiro direto do Phonk Chess (PlayerGui -> ForkStudy -> Backdrop -> Stage -> Board;
--     pecas com nome casa_lado_tipo, atributos PlayerSide/Turn/Ply/State/MatchOver/HomeOpen) com os
--     detectores genericos ainda de reserva (FEN, casas a1..h8, grade 8x8, pecas 3D) e FEN manual
--   * desenha a seta do melhor lance em cima do tabuleiro do jogo (overlay proprio, com destaque das
--     casas de origem/destino e rotulo), espelhando o tabuleiro quando o jogador e das pretas;
--     some quando e a vez do adversario, na animacao ou fora de partida
--   * "Seta: ON/OFF" liga/desliga a seta no jogo; "Jogar" clica pelo mouse (promocao: BattleMenu)
--   * card da FARM aponta para o hub 1.1 (URL fixada no commit 402864f) e a copia embutida e a 1.1
--
-- Versao 9.17 - Xadrez Phonk tambem funciona com o repositorio privado:
--   * o card da FARM tenta a URL fixada por commit e, se nao der (repo privado ou painel rodando de
--     arquivo salvo), carrega a copia embutida do CRK Xadrez Hub (C.xadrezHubSrc); o hub separado
--     continua na raiz do repo para carregar de fora
--
-- Versao 9.16 - Xadrez Phonk na aba FARM (hub separado):
--   * novo card "Xadrez Phonk" na FARM: liga/desliga o CRK Xadrez Hub, script separado com janela
--     propria, carregado por URL fixada por commit (o proprio hub fecha ao desligar o interruptor)
--   * o hub le o tabuleiro do jogo (FEN, casas a1..h8 na interface ou no 3D, grade 8x8 ou pecas
--     soltas no 3D), tem motor de xadrez proprio (minimax com poda alfa-beta) e mostra o melhor lance,
--     a vantagem e destaca/joga as casas no tabuleiro; tem modo manual por FEN e diagnostico da leitura
--   * o card entra no "Resetar tudo" (desliga e restaura o jogo) e tem legenda nova
--
-- Versao 9.15 - correcoes da revisao do Claude:
--   * cascata: guarda a transparencia original de cada texto uma vez (nao some mais ao trocar de
--     aba rapido); tocar na aba ja aberta nao reinicia a cascata
--   * "Reexecutar painel" baixa e compila a nova versao antes de derrubar a atual
--   * Infinity Yield: falha aparece como erro no toggle (podendo tentar de novo) e o save vai pro
--     disco quando o writefile funciona, caindo para a memoria so quando falha
--   * "Esconder console" vale tambem para os prints externos; eles entram no log interno sempre
--   * clique depois de segurar nao se perde; "Exportar logs" e "Testar executor" conferem de
--     verdade; preferencia do getgenv vence arquivo antigo; "Resetar tudo" conta falhas
--   * dono tambem identificado pelo UserId (1400971904); GOLD_GRAD removido (limite de locals)
--
-- Versao 9.14 - aba Dev: cor prismatica, alinhamento e funcoes novas:
--   * coroa e "DEV" do topo alinhados (icone maior, centralizado com o titulo) e em gradiente
--     prismatico animado; os nomes das funcoes da aba Dev tambem ficam prismaticos
--   * novas funcoes na aba Dev, todas com legenda: "Manter log entre reexecucoes" (toggle),
--     "Exportar logs" (crk_painel_log.txt), "Copiar status", "Testar executor" (card de ✔/✘ do
--     que o executor suporta) e "Resetar tudo" (desliga todas as funcoes sem fechar o painel)
--   * "Silenciar scripts externos" agora guarda a escolha (getgenv + arquivo)
--
-- Versao 9.13 - legendas e Infinity Yield:
--   * botoes de acao da aba Dev (sem interruptor): segurar abre/fecha a legenda; tocar executa a acao
--   * Infinity Yield: o save "IY_FE.iy" fica numa memoria da sessao (setfenv), entao o popup
--     "File Error" do script nao aparece quando o writefile do executor esta quebrado
--   * "Silenciar scripts externos" agora so liga/desliga o print/warn; o ambiente do script externo
--     (filesystem em memoria) vale sempre
--
-- Versao 9.12 - tema dourado na aba Dev:
--   * todos os cards/botoes da aba Dev (interruptores, acoes e secoes) seguem o tema preto e
--     dourado no lugar do gradiente rosa/preto: card, interruptor ligado, brilho do hover, pulso do
--     nome, icone, linha da secao e barra de rolagem ficam dourados; formato e animacoes iguais
--   * o resto do painel continua vermelho/rosa (so a aba Dev usa o tema, via atributo Tema no container)
--   * nome do executor em cache no status ao vivo (nao chama identifyexecutor a cada segundo)
--
-- Versao 9.11 - aba Dev: console escondido de verdade e ferramentas de teste:
--   * o console comeca escondido para todos (o "[CRK] Painel vX carregado" nao aparece mais);
--     a aba Dev liga/desliga e guarda a escolha (arquivo do executor ou getgenv)
--   * print/warn do painel vao para um log interno (buffer de 60 linhas) mostrado na aba Dev,
--     com "Copiar logs" e "Limpar logs": nada se perde com o console escondido
--   * Infinity Yield carrega com o print/warn silenciado (ambiente proprio, com pcall)
--   * aba Dev: "Status ao vivo" (velocidade, pulo, posicao, FPS, ping, conta, lugar, executor,
--     funcoes ligadas), "Simular erro" e "Reexecutar painel"
--
-- Versao 9.10 - aba Dev (so o dono ve) e console de volta ao normal:
--   * o script volta a mostrar print/warn no console para todos; o esconder virou um interruptor
--     dentro da aba Dev ("Esconder console"), que liga/desliga so para quem esta usando
--   * aba Dev embaixo de OUTROS, com icone de coroa; enquanto ela esta aberta o tema vira dourado
--     em gradiente (titulo, icone da pagina e a aba ativa)
--   * a aba so e criada para a conta do dono (LocalPlayer.Name == "nvidiacooler1")
--   * varredura de NPCs do carregamento protegida por pcall (nenhum erro escapa no console)
--
-- Versao 9.9 - correcao do erro no console:
--   * cascadeTexts lia "Visible" em objetos que nao tem essa propriedade (UIListLayout, UIStroke,
--     UIGradient...) e estourava erro vermelho ao carregar o script; agora confere se e GuiObject
--
-- Versao 9.8 - console limpo:
--   * print/warn do script viram print(): nao aparece "[CRK]", "[Deer]" nem erro nenhum no
--     console do cliente; os avisos na tela do painel continuam iguais
--
-- Versao 9.7 - ajustes do login e do Confirmar:
--   * ao apertar Entrar somem a caixa e o botao da senha; "Entrando...", a barra e a mensagem
--     ficam centralizados no card
--   * "Confirmar" do Encerrar painel agora e um label branco em cima do botao (o gradiente do
--     TextButton tingia o texto e o escondia)
--
-- Versao 9.6 - legenda embaixo da funcao e botao Confirmar legivel:
--   * legenda vira um card informativo embaixo da funcao tocada (mesma cara das subfuncoes), com
--     fade in ao abrir e fade out ao fechar; tocar de novo ou em outra funcao fecha o anterior
--   * "Confirmar" do Encerrar painel: escuro durante a contagem e em gradiente com texto branco
--     quando libera (antes o texto sumia no fundo claro)
--
-- Versao 9.5 - legendas e confirmacao:
--   * legenda da FARM atualizada (Infinity Yield e Reveal Anomaly), ESP sem legenda,
--     "Atalho de teclado" com "(PC e mobile)"
--   * Encerrar painel abre um aviso; o botao Confirmar so libera 5 s depois
--   * cards sem legenda nao ligam/desligam mais pelo toque, so pelo interruptor
--
-- Versao 9.4 - legendas e ajustes visuais:
--   * legenda das funcoes: tocar no card mostra numa caixinha o que ele faz (some sozinha);
--     agora so o interruptor liga/desliga o card
--   * subfuncoes com o card mais baixo (icone e texto continuam iguais)
--   * login: carregamento de ~10 s com mensagens em gradiente embaixo da barra
--   * transicoes: login e boas-vindas fecham encolhendo pro centro com fade; o painel abre do centro
--
-- Versao 9.3 - acertos visuais pedidos pelo Crk:
--   * brilho do nome alinhado nos cards de slider (Speed Hack, Jump Power, FOV e demais sliders)
--   * apelido e nick com gradiente (apelido vermelho -> rosa com deslize; nick cinza -> rosa)
--   * login: mini carregamento com barra antes de entrar
--   * tela de boas-vindas (avatar, "BEM-VINDO" em gradiente e CRK PAINEL v3.1) antes de abrir o
--     painel; um clique pula a espera
--
-- Versao 9.2 - animacoes de texto (so visual, nada muda no funcionamento):
--   * brilho rosa atravessa o nome do card quando o mouse passa por cima
--   * ao abrir uma aba, os textos e icones dos cards entram em cascata e o titulo desliza para dentro
--   * o nome de uma funcao ligada pulsa de leve entre o branco e o rosa
--
-- Versao 9.1 - identidade do jogador no topo da sidebar:
--   * o icone do painel vira o avatar de quem executou o script (HeadShot), num circulo com anel
--     em gradiente vermelho -> rosa e halo suave no tema; o icone do CONFIG fica de apoio
--   * "CRK" vira o apelido (DisplayName) e "PAINEL v9.0" vira o nick (username); os dois diminuem
--     a fonte quando o nome e longo e cortam com "..."; a coroa anda para a direita
--   * login, icone flutuante, rodape e o restante do painel ficam iguais
--
-- Versao 9.0 - visual novo:
--   * paleta reconstruida: preto quente (14,11,12) de fundo, cartao (26,20,22), bordas finas
--     neutras (62,45,50) no lugar do vinho em tudo; o vermelho (255,51,85) fica para o que esta ligado
--   * cartao com gradiente mais leve e hover mais claro; switch, slider, stepper e botoes na mesma pele
--   * sidebar: rodape vira a dica do RightControl; "PAINEL v" .. versao no lugar do antigo "PAINEL V4"
--   * cartao de status vira placar ao vivo de FPS e ping (atualiza 1x por segundo)
--   * login, icones e toasts acompanham a paleta nova
--
-- Versao 8.2 - Farm Peace removido a pedido do Crk:
--   * aba FARM: sai o "Farm Peace" (script externo ofuscado, MoonSec V3); ficam Infinity Yield e
--     Reveal Anomaly. Saem junto a chave de icone "wheat" e a URL fixada dele.
--
-- Versao 8.1 - correcoes da revisao do Claude sobre a 8.0:
--   * login movido para dentro de buildLogin(): estourava o limite de 200 variaveis locais do Luau
--     em -O0 e em versoes antigas do compilador (uns executores nem carregariam)
--   * CRK Painel V3.lua volta como carregador de uma linha do V2 (o link antigo continua valendo)
--   * cache de NPCs: confere de novo se o modelo e de jogador na leitura, tira NPC morto por
--     DescendantRemoving e nao varre o mapa inteiro a cada 5 s
--   * Speed/Jump so restauram depois de ter lido o valor original (sem gravar padrao chutado)
--   * tecla de abrir/fechar o painel passa a ser RightControl (RightShift conflita com o Shift Lock)
--   * anti-lag e X-Ray podam as pecas destruidas de suas tabelas enquanto estao ligados
--   * versao tambem no rodape da sidebar
--
-- Versao 8.0 - revisao de codigo (leituras do Spark e do Claude, 01/01/2027):
--   * aba FARM: sai o "Gui Product" (ficam Infinity Yield e Reveal Anomaly; o Farm Peace sai na 8.2)
--   * scripts externos fixados por commit (a URL nao muda mais sozinha)
--   * alvos de ESP/aimbot em cache: NPCs dentro de pastas agora aparecem
--   * caixa do ESP: uma caixa unica por personagem, com as pecas em cache
--   * aimbot: "Suavidade" suaviza de verdade (1 = brusco, 10 = macio) e o raycast de visao so roda
--     depois de escolher o alvo mais proximo
--   * Reveal Anomaly confere se o jogo tem os objetos esperados antes de dizer "Ativado"
--   * Speed/Jump guardam o valor original ao ligar; o login nao espera mais o personagem nascer
--   * atalho de teclado desliga de verdade; RightShift abre e fecha o painel
--   * senha mascarada, Enter entra, e a tela de login acompanha a escala automatica
--   * anti-lag e X-Ray em lotes (sem travada ao ligar) e limpam pecas destruidas
--   * slider recusa "nan"; um numero de versao so (PANEL_VERSION)
--
-- historico:
-- v7.6: gradiente vermelho -> rosa (SLIDE_GRAD) com animacao de deslize (slideGradient: Offset 0 -> 1 em
--       loop) no titulo do login, no "CRK PANEL" ao lado do icone na sidebar e nos titulos das abas.
-- v7.5: sub-funcoes (ESP e aimbots) menores que as principais (opts.sub em createToggle/createColorPicker/
--       createChoiceRow), e seletor "Mira" (cabeça/tronco/quadril/bracos/pernas, stepper − +) em cada aimbot
--       para escolher a parte do corpo onde a mira gruda.
-- v7.4: ESP com seletor de alvo (Players / NPCs / Ambos, sub-opcao do ESP mestre) e ESP desenhando NPCs;
--       aimbots com sub-opcao "Visible" (icone de olho) que trava so em alvo visivel (raycast, sem parede);
--       mira suave por frame com suavizacao por tempo (acabou o passo de 0,05 s).
-- v7.3: "Reveal Anomaly" (nome da funcao), arrastar do painel e do icone flutuante pela posicao original +
--       delta do mouse (sem AbsolutePosition: nao pula mais por inset/escala) e titulo da aba aberta com
--       gradiente vermelho -> rosa (a esquerda nao, so o titulo).
-- v7.2: ESP vira um switch mestre (as opcoes Linha/Esqueleto/Caixa/Aura e cores so aparecem com ele ligado);
--       arrastar por delta (nao pula pro cursor); Ocultar icone so esconde o icone flutuante;
--       texto do botao Entrar em label proprio (o gradiente do botao estava tingindo o texto).
-- v7.1: ScreenGui.IgnoreGuiInset (ESP e FOV alinhados com a tela), caixa do ESP projetando as quinas das
--       pecas do personagem, e tela de login no tema: fundo em gradiente escuro/vermelho, borda e icone
--       com gradiente vermelho-rosa, titulo com gradiente (preto nas pontas) e botao em gradiente.
-- v7: novas funcoes: Player Aimbot, NPC Aimbot melhorado (FOV/distancia/suavidade), ESP Linha/Esqueleto/
--     Caixa/Aura com cor por tipo, FOV com tamanho e cor, seletor de cores (inclui o gradiente do painel),
--     Ping junto do FPS e Anti-AFK.
-- v6: fidelidade a referencia (revisao do Gemini): icones lucide em ImageLabel (brancas, tingidas de
--     vermelho), cards sem caixa atras do icone e com brilho vermelho a esquerda, paleta preto neutro +
--     vermelho carmesim, sidebar 168px com avatar maior e divisoria, linha das secoes apos o titulo,
--     switch 48x24, slider mais grosso, stepper com o sinal de menos real, titulo em Montserrat italico,
--     e as 4 correcoes de UI (circulo do info, hover do card, tecla alinhada ao switch, fechar sem
--     deixar transparencia).
-- v5: visual refeito seguindo a referencia do Carlos: sidebar com avatar e icones, abas com icone,
--     secoes com linha vermelha, cards com icone, switch e slider com stepper (- valor +).
-- v4: Speed/Jump num controle so; escala automatica; JumpHeight convertido
-- v3.1: corrige crash no login (TextBox.ClearButtonMode nao existe)
-- Base: CRK Painel V2 (Reveal Anomal, senha em hash, anti-lag, xray, aimbot)
--
-- CONFIG: para colocar um video ou imagem de fundo, preencha BG_VIDEO ou BG_IMAGE
-- com um rbxassetid:// (o Roblox nao toca GIF; video precisa ser asset do Roblox).
-- Sem isso, o fundo e um gradiente animado feito em UI (sempre funciona).

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local LocalPlayer = Players.LocalPlayer

--// LOGS: o console comeca escondido para todos; a aba Dev (so o dono ve) liga/desliga e guarda a escolha
--   * print/warn do painel vao tambem para um log interno (buffer) mostrado na aba Dev
local hideConsoleLogs = true
local realPrint, realWarn = print, warn
local CRKLog = (function()
	local MAX = 60
	local buf = {}
	local api = { quietExternal = true }

	local function clock()
		local ok, t = pcall(os.date, "%H:%M:%S")
		return ok and t or ""
	end

	local function text(...)
		local n = select("#", ...)
		local parts = {}
		for i = 1, n do parts[i] = tostring(select(i, ...)) end
		return table.concat(parts, " ")
	end

	local GV = nil
	local keepLog = true

	local function add(level, msg)
		buf[#buf + 1] = { level = level, time = clock(), msg = msg }
		if #buf > MAX then table.remove(buf, 1) end
		if keepLog and GV then GV.__CRK_LOG_BUF = buf end
	end

	local function logWarn(msg)
		add("erro", msg)
		if not hideConsoleLogs then realWarn(msg) end
	end

	-- preferencias salvas: valem antes do print de carregamento (getgenv vence arquivo antigo)
	do
		local hasConsole, hasQuiet = false, false
		local ok, g = pcall(function() return getgenv and getgenv() end)
		if ok and type(g) == "table" then
			GV = g
			if g.__CRK_SHOW_CONSOLE ~= nil then
				hideConsoleLogs = g.__CRK_SHOW_CONSOLE ~= true
				hasConsole = true
			end
			if type(g.__CRK_SAVE_LOG) == "boolean" then
				keepLog = g.__CRK_SAVE_LOG
			end
			if keepLog and type(g.__CRK_LOG_BUF) == "table" then
				buf = g.__CRK_LOG_BUF
			end
			if type(g.__CRK_QUIET_EXTERNAL) == "boolean" then
				api.quietExternal = g.__CRK_QUIET_EXTERNAL
				hasQuiet = true
			end
		end
		if (not hasConsole or not hasQuiet) and isfile and readfile then
			if not hasConsole then
				local okF, val = pcall(function()
					if not isfile("crk_painel_console.txt") then return nil end
					return readfile("crk_painel_console.txt")
				end)
				if okF and val == "mostrar" then
					hideConsoleLogs = false
				elseif okF and val == "esconder" then
					hideConsoleLogs = true
				end
			end
			if not hasQuiet then
				local okQ, q = pcall(function()
					if not isfile("crk_painel_quiet.txt") then return nil end
					return readfile("crk_painel_quiet.txt")
				end)
				if okQ and q == "0" then
					api.quietExternal = false
				elseif okQ and q == "1" then
					api.quietExternal = true
				end
			end
		end
	end

	api.add = add
	api.text = text
	function api.lines() return buf end
	function api.clear() table.clear(buf) end

	function api.isKeepingLog() return keepLog end
	function api.setKeepLog(on)
		keepLog = on
		if GV then
			GV.__CRK_SAVE_LOG = on
			GV.__CRK_LOG_BUF = on and buf or nil
		end
	end

	function api.setHidden(h)
		hideConsoleLogs = h
		local ok, g = pcall(function() return getgenv and getgenv() end)
		if ok and type(g) == "table" then g.__CRK_SHOW_CONSOLE = not h end
		if writefile then
			pcall(writefile, "crk_painel_console.txt", h and "esconder" or "mostrar")
		end
	end

	function api.setQuietExternal(q)
		api.quietExternal = q
		if GV then GV.__CRK_QUIET_EXTERNAL = q end
		if writefile then
			pcall(writefile, "crk_painel_quiet.txt", q and "1" or "0")
		end
	end

	-- carrega script externo: com "quietExternal" ligado o print/warn dele vai para o log interno;
	-- o save "IY_FE.iy" do Infinity Yield fica numa memoria da sessao (evita o popup "File Error"
	-- quando o writefile do executor esta quebrado)
	function api.loadExternal(url)
		local okS, src = pcall(function() return game:HttpGet(url) end)
		if not okS or type(src) ~= "string" then
			logWarn("[CRK] Nao consegui baixar o script externo.")
			return false
		end
		local fn = loadstring(src)
		if type(fn) ~= "function" then
			logWarn("[CRK] Nao consegui carregar o script externo.")
			return false
		end
		if setfenv and getgenv then
			local okG, g = pcall(getgenv)
			if okG and type(g) == "table" then
				local origWrite, origRead, origIsFile = g.writefile, g.readfile, g.isfile
				local origDelete = g.delfile
				-- o writefile real funciona? (grava e le de volta um arquivo de teste)
				local useVfs = true
				if type(origWrite) == "function" and type(origRead) == "function" then
					local probe = "crk_painel_probe.txt"
					local mark = "crk" .. tostring(math.floor((os.clock and os.clock() or 0) * 1000))
					local okW = pcall(origWrite, probe, mark)
					if okW then
						local okR1, a1, b1 = pcall(origRead, probe)
						local okR2, a2, b2 = pcall(origRead, probe, true)
						if (okR1 and (a1 == mark or b1 == mark))
							or (okR2 and (a2 == mark or b2 == mark or (a2 == true and b2 == mark))) then
							useVfs = false
						end
					end
					if origDelete then pcall(origDelete, probe) end
				end
				local files = g.__CRK_IY_SAVE
				if type(files) ~= "table" then
					files = {}
					g.__CRK_IY_SAVE = files
				end
				if useVfs and files["IY_FE.iy"] == nil and type(origRead) == "function" then
					local okRd, data = pcall(origRead, "IY_FE.iy")
					if okRd and type(data) == "string" and data ~= "" then
						files["IY_FE.iy"] = data
					end
				end
				local SAVE_NAME = "IY_FE.iy"
				local function realIsFile(name)
					if type(origIsFile) == "function" then
						local ok, r = pcall(origIsFile, name)
						return ok and r == true
					end
					if type(origRead) == "function" then
						local ok, a, b = pcall(origRead, name)
						if ok then
							if type(a) == "string" then return a ~= "" end
							if a == true and type(b) == "string" then return b ~= "" end
						end
					end
					return false
				end
				local env = setmetatable({}, {
					__index = function(_, k)
						if k == "print" then
							return function(...)
								add("externo", text(...))
								if not hideConsoleLogs and not api.quietExternal then realPrint(...) end
							end
						elseif k == "warn" then
							return function(...)
								add("externo", text(...))
								if not hideConsoleLogs and not api.quietExternal then realWarn(...) end
							end
						elseif k == "writefile" then
							return function(name, data, safe)
								if useVfs and name == SAVE_NAME then
									files[name] = tostring(data)
									if safe == true then return true end
									return
								end
								if type(origWrite) ~= "function" then
									if safe == true then return false end
									return
								end
								if safe == true then return pcall(origWrite, name, data) end
								return origWrite(name, data)
							end
						elseif k == "readfile" then
							return function(name, safe)
								if useVfs and name == SAVE_NAME then
									local data = files[name]
									if safe == true then return data ~= nil, data end
									return data
								end
								if type(origRead) ~= "function" then
									if safe == true then return false, nil end
									return nil
								end
								if safe == true then return pcall(origRead, name) end
								return origRead(name)
							end
						elseif k == "isfile" then
							return function(name)
								if useVfs and name == SAVE_NAME then return files[name] ~= nil end
								return realIsFile(name)
							end
						end
						return g[k]
					end,
					__newindex = function(_, k, v) g[k] = v end,
				})
				pcall(setfenv, fn, env)
			end
		end
		local okR, err = pcall(fn)
		if not okR then
			logWarn("[CRK] Erro no script externo: " .. tostring(err))
		end
		return okR
	end

	-- capacidades reais do executor (testa writefile/readfile de verdade); guarda na sessao
	function api.getCaps()
		if api.caps then return api.caps end
		if GV and type(GV.__CRK_CAPS) == "table" then
			api.caps = GV.__CRK_CAPS
			return api.caps
		end
		local caps = {
			{ "getgenv", type(getgenv) == "function" },
			{ "gethui", type(gethui) == "function" },
			{ "setfenv", type(setfenv) == "function" },
			{ "loadstring", type(loadstring) == "function" },
			{ "setclipboard", type(setclipboard) == "function" },
			{ "identifyexecutor", type(identifyexecutor) == "function" },
			{ "hookfunction", type(hookfunction) == "function" },
			{ "hookmetamethod", type(hookmetamethod) == "function" },
			{ "cloneref", type(cloneref) == "function" },
		}
		local ioOk = false
		if type(writefile) == "function" and type(readfile) == "function" then
			local probe = "crk_painel_probe.txt"
			local mark = "crk" .. tostring(math.floor((os.clock and os.clock() or 0) * 1000))
			local okW = pcall(writefile, probe, mark)
			if okW then
				local okR1, a1, b1 = pcall(readfile, probe)
				local okR2, a2, b2 = pcall(readfile, probe, true)
				ioOk = (okR1 and (a1 == mark or b1 == mark))
					or (okR2 and (a2 == mark or b2 == mark or (a2 == true and b2 == mark)))
			end
			if delfile then pcall(delfile, probe) end
		end
		caps[#caps + 1] = { "writefile/readfile", ioOk }
		api.caps = caps
		if GV then GV.__CRK_CAPS = caps end
		return caps
	end

	return api
end)()
local function print(...)
	CRKLog.add("info", CRKLog.text(...))
	if hideConsoleLogs then return end
	realPrint(...)
end
local function warn(...)
	CRKLog.add("erro", CRKLog.text(...))
	if hideConsoleLogs then return end
	realWarn(...)
end

--// VERSAO
local PANEL_VERSION = "9.28"
print("[CRK] Painel v" .. PANEL_VERSION .. " carregado")

--// CONFIG VISUAL
local CONFIG = {
	BG_VIDEO = "", -- ex.: "rbxassetid://..."
	BG_IMAGE = "", -- ex.: "rbxassetid://..."
	ICON_IMAGE = "rbxassetid://96351081727254",
}

local C = {
	bg = Color3.fromRGB(14, 11, 12),
	sidebar = Color3.fromRGB(20, 16, 17),
	card = Color3.fromRGB(26, 20, 22),
	cardHover = Color3.fromRGB(34, 26, 28),
	stroke = Color3.fromRGB(62, 45, 50),
	text = Color3.fromRGB(245, 241, 242),
	muted = Color3.fromRGB(170, 157, 161),
	accent = Color3.fromRGB(255, 51, 85),
	accent2 = Color3.fromRGB(176, 16, 44),
	green = Color3.fromRGB(52, 224, 122),
	track = Color3.fromRGB(42, 32, 35),
	gold = Color3.fromRGB(255, 196, 84),
	goldSoft = Color3.fromRGB(255, 214, 130),
	goldLight = Color3.fromRGB(255, 232, 150),
	goldDark = Color3.fromRGB(196, 140, 26),
	-- tema preto/dourado da aba Dev: card, hover e interruptor ligado
	cardGradGold = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(46, 37, 20)),
		ColorSequenceKeypoint.new(0.35, Color3.fromRGB(30, 25, 19)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(22, 19, 16)),
	}),
	cardGradGoldHover = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(66, 50, 20)),
		ColorSequenceKeypoint.new(0.35, Color3.fromRGB(40, 33, 23)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(28, 23, 18)),
	}),
	switchGradGold = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(196, 140, 26)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 196, 84)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 232, 150)),
	}),
	-- cor prismatica (arco-iris) da aba Dev: coroa, "DEV" e nomes das funcoes
	prismaGrad = ColorSequence.new({
		ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 80, 110)),
		ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 172, 70)),
		ColorSequenceKeypoint.new(0.33, Color3.fromRGB(250, 240, 90)),
		ColorSequenceKeypoint.new(0.50, Color3.fromRGB(90, 235, 150)),
		ColorSequenceKeypoint.new(0.67, Color3.fromRGB(80, 200, 255)),
		ColorSequenceKeypoint.new(0.83, Color3.fromRGB(165, 130, 255)),
		ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 80, 110)),
	}),
}

-- toggles do painel (fora da aba Dev) viram funcoes de reset no "Resetar tudo"
C.toggleResets = {}
-- opcoes novas do ESP (V9.28): distancia, barra de vida, filtro de time e nomes ignorados
C.espOpts = { distance = false, health = false, team = false, ignore = {} }
-- transparencia original de cada texto/icone (cascata das abas guarda uma vez so)
C.cascadeBase = setmetatable({}, { __mode = "k" })

-- tema dourado da aba Dev: o container da aba tem o atributo Tema = "gold"
function C.isGoldParent(parent)
	return parent ~= nil and parent.GetAttribute ~= nil and parent:GetAttribute("Tema") == "gold"
end

-- gradiente do card: leve brilho vermelho no lado esquerdo (como na referencia)
local CARD_GRAD = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(40, 22, 26)),
	ColorSequenceKeypoint.new(0.35, Color3.fromRGB(28, 22, 24)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(24, 18, 20)),
})
local CARD_GRAD_HOVER = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(56, 28, 33)),
	ColorSequenceKeypoint.new(0.35, Color3.fromRGB(36, 27, 30)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(30, 22, 25)),
})

-- gradiente periodico vermelho -> rosa para titulos com animacao de deslize (Offset 0 -> 1 em loop)
local SLIDE_GRAD = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 51, 85)),
	ColorSequenceKeypoint.new(0.25, Color3.fromRGB(255, 132, 180)),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 51, 85)),
	ColorSequenceKeypoint.new(0.75, Color3.fromRGB(255, 132, 180)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 51, 85)),
})

--// ABA DEV: so aparece para a conta do dono (por nick; por UserId quando tiver)
local DEV_OWNER_NAME = "nvidiacooler1"
local isDevOwner = LocalPlayer.UserId == 1400971904 or string.lower(LocalPlayer.Name or "") == DEV_OWNER_NAME

--// ICONES (lucide-roblox: folhas 256px, icone branco, tingido por ImageColor3)
local ICON_SHEET = 256
local ICONS = {
	house = { 16898673271, 257, 514 },
	zap = { 16898791349, 257, 257 },
	settings = { 16898734421, 514, 0 },
	gauge = { 16898672166, 0, 514 },
	rabbit = { 16898732504, 514, 257 },
	eye = { 16898669897, 0, 0 },
	crosshair = { 16898668482, 514, 257 },
	skull = { 16898734905, 257, 514 },
	glasses = { 16898672599, 257, 0 },
	rocket = { 16898733317, 0, 514 },
	["bar-chart"] = { 16898615143, 0, 257 },
	["eye-off"] = { 16898669772, 514, 514 },
	keyboard = { 16898673794, 257, 0 },
	["shopping-cart"] = { 16898734664, 257, 514 },
	infinity = { 16898673523, 514, 0 },
	crown = { 16898668482, 257, 514 },
	info = { 16898673523, 257, 257 },
	close = { 16898791349, 257, 0 },
	swords = { 16898787671, 514, 514 },
	footprints = { 16898671684, 514, 0 },
	monitor = { 16898729141, 514, 257 },
	["scroll-text"] = { 16898734065, 257, 257 },
	scan = { 16898733817, 514, 0 },
	power = { 16898732262, 514, 257 },
	play = { 16898731919, 0, 514 },
	alert = { 16898789153, 0, 257 },
	flower = { 16898671019, 257, 257 },
	user = { 16898790259, 0, 0 },
	bone = { 16898615799, 257, 514 },
	square = { 16898736597, 257, 257 },
	sparkles = { 16898735175, 514, 514 },
	route = { 16898733415, 0, 514 },
	target = { 16898788248, 257, 0 },
	move = { 16898729752, 0, 514 },
	focus = { 16898671019, 0, 514 },
	minus = { 16898728878, 514, 0 },
	plus = { 16898732061, 514, 0 },
}

--// VARIAVEIS DE ESTADO
local gameDefaultSpeed = 16
local gameDefaultJump = 50

local isNoclipActive = false
local isNpcAimbotActive = false
local isSpin = false

local allKeybindBoxes = {}
local miscTimers = { lastNpcScan = 0, pruneAt = 0 } -- relogios de varredura de NPCs e de poda das tabelas
local keybindActions = {}
local keybindsEnabled = true
local panelUnlocked = false
local LoginFrame = nil
local LoginScale = nil
local FloatIconRef = nil
local MainFrame = nil
local unloadAll = nil

--// SENHA (hash SHA-256 com sal; a senha não fica em texto puro)
local PASSWORD_SALT = "crk-painel-v2|"
local PASSWORD_HASH = "4d5391d1592550304eda3e78c22752442319903f2d3c9ef170397b4a03adfadc"
local MAX_LOGIN_ATTEMPTS = 5
local LOGIN_LOCK_SECONDS = 30
local loginAttempts = 0
local lockedUntil = 0

--// SHA-256 em Lua puro (usa bit32, disponível no Luau)
local function sha256hex(message)
	local bit = bit32

	local function rrotate(x, n)
		return bit.bor(bit.rshift(x, n), bit.lshift(x, 32 - n))
	end

	local K = {
		0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1, 0x923f82a4, 0xab1c5ed5,
		0xd807aa98, 0x12835b01, 0x243185be, 0x550c7dc3, 0x72be5d74, 0x80deb1fe, 0x9bdc06a7, 0xc19bf174,
		0xe49b69c1, 0xefbe4786, 0x0fc19dc6, 0x240ca1cc, 0x2de92c6f, 0x4a7484aa, 0x5cb0a9dc, 0x76f988da,
		0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7, 0xc6e00bf3, 0xd5a79147, 0x06ca6351, 0x14292967,
		0x27b70a85, 0x2e1b2138, 0x4d2c6dfc, 0x53380d13, 0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85,
		0xa2bfe8a1, 0xa81a664b, 0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070,
		0x19a4c116, 0x1e376c08, 0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a, 0x5b9cca4f, 0x682e6ff3,
		0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208, 0x90befffa, 0xa4506ceb, 0xbef9a3f7, 0xc67178f2,
	}

	local bytes = {}
	for i = 1, #message do
		bytes[i] = message:byte(i)
	end
	local bitlen = #bytes * 8
	bytes[#bytes + 1] = 0x80
	while (#bytes % 64) ~= 56 do
		bytes[#bytes + 1] = 0
	end
	bytes[#bytes + 1] = 0
	bytes[#bytes + 1] = 0
	bytes[#bytes + 1] = 0
	bytes[#bytes + 1] = 0
	bytes[#bytes + 1] = bit.band(math.floor(bitlen / 16777216), 0xff)
	bytes[#bytes + 1] = bit.band(math.floor(bitlen / 65536), 0xff)
	bytes[#bytes + 1] = bit.band(math.floor(bitlen / 256), 0xff)
	bytes[#bytes + 1] = bit.band(bitlen, 0xff)

	local h0, h1, h2, h3 = 0x6a09e667, 0xbb67ae85, 0x3c6ef372, 0xa54ff53a
	local h4, h5, h6, h7 = 0x510e527f, 0x9b05688c, 0x1f83d9ab, 0x5be0cd19

	local w = {}
	for chunk = 1, #bytes, 64 do
		for i = 0, 15 do
			local j = chunk + i * 4
			w[i] = bit.bor(
				bit.lshift(bytes[j], 24),
				bit.bor(bit.lshift(bytes[j + 1], 16), bit.bor(bit.lshift(bytes[j + 2], 8), bytes[j + 3]))
			)
		end
		for i = 16, 63 do
			local s0 = bit.bxor(rrotate(w[i - 15], 7), bit.bxor(rrotate(w[i - 15], 18), bit.rshift(w[i - 15], 3)))
			local s1 = bit.bxor(rrotate(w[i - 2], 17), bit.bxor(rrotate(w[i - 2], 19), bit.rshift(w[i - 2], 10)))
			w[i] = (w[i - 16] + s0 + w[i - 7] + s1) % 4294967296
		end

		local a, b, c, d, e, f, g, h = h0, h1, h2, h3, h4, h5, h6, h7

		for i = 0, 63 do
			local S1 = bit.bxor(rrotate(e, 6), bit.bxor(rrotate(e, 11), rrotate(e, 25)))
			local ch = bit.bxor(bit.band(e, f), bit.band(bit.bnot(e), g))
			local temp1 = (h + S1 + ch + K[i + 1] + w[i]) % 4294967296
			local S0 = bit.bxor(rrotate(a, 2), bit.bxor(rrotate(a, 13), rrotate(a, 22)))
			local maj = bit.bxor(bit.bxor(bit.band(a, b), bit.band(a, c)), bit.band(b, c))
			local temp2 = (S0 + maj) % 4294967296

			h = g
			g = f
			f = e
			e = (d + temp1) % 4294967296
			d = c
			c = b
			b = a
			a = (temp1 + temp2) % 4294967296
		end

		h0 = (h0 + a) % 4294967296
		h1 = (h1 + b) % 4294967296
		h2 = (h2 + c) % 4294967296
		h3 = (h3 + d) % 4294967296
		h4 = (h4 + e) % 4294967296
		h5 = (h5 + f) % 4294967296
		h6 = (h6 + g) % 4294967296
		h7 = (h7 + h) % 4294967296
	end

	local function hex32(v)
		return string.format("%08x", v)
	end
	return hex32(h0) .. hex32(h1) .. hex32(h2) .. hex32(h3)
		.. hex32(h4) .. hex32(h5) .. hex32(h6) .. hex32(h7)
end

--// ONDE COLOCAR A GUI (gethui esconde de scripts do jogo; cai para CoreGui)
local GuiParent
do
	local hui
	if gethui then
		local ok, res = pcall(gethui)
		if ok then hui = res end
	end
	GuiParent = hui or game:GetService("CoreGui")
end

for _, gui in ipairs(GuiParent:GetChildren()) do
	if gui.Name == "CRK_PAINEL" or gui.Name == "CRK_PAINEL_V2" or gui.Name == "CRK_PAINEL_V3" then
		gui:Destroy()
	end
end

-- se o painel for reexecutado, desliga o painel anterior (corta os loops de speed, noclip, spin, aimbot)
if getgenv then
	local okU, gU = pcall(getgenv)
	if okU and type(gU) == "table" and type(gU.__CRK_PAINEL_UNLOAD) == "function" then
		pcall(gU.__CRK_PAINEL_UNLOAD)
		gU.__CRK_PAINEL_UNLOAD = nil
	end
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "CRK_PAINEL"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.IgnoreGuiInset = true
-- bem acima das telas do jogo (o Xadrez Phonk cria uma tela por cima quando comeca partida nova)
ScreenGui.DisplayOrder = 2147483645
ScreenGui.Parent = GuiParent

--// HELPERS DE UI
local trackedConns = {}

local function track(conn)
	table.insert(trackedConns, conn)
	return conn
end

local function disconnectTracked()
	for _, conn in ipairs(trackedConns) do
		pcall(function() conn:Disconnect() end)
	end
	table.clear(trackedConns)
end

local function tween(obj, duration, props, style, direction)
	if not obj then return nil end
	local info = TweenInfo.new(duration or 0.15, style or Enum.EasingStyle.Quad, direction or Enum.EasingDirection.Out)
	local t = TweenService:Create(obj, info, props)
	t:Play()
	return t
end

-- deslize no texto: o gradiente corre de ponta a ponta (Offset 0 -> 1, repete; padrao periodico = loop sem pulo)
local function slideGradient(grad, duration)
	if not grad then return nil end
	grad.Offset = Vector2.new(0, 0)
	local info = TweenInfo.new(duration or 2.4, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1)
	local t = TweenService:Create(grad, info, { Offset = Vector2.new(1, 0) })
	t:Play()
	return t
end

local function corner(parent, radius)
	local c = Instance.new("UICorner", parent)
	c.CornerRadius = UDim.new(0, radius)
	return c
end

local function stroke(parent, color, thickness, transparency)
	local s = Instance.new("UIStroke", parent)
	s.Color = color or C.stroke
	s.Thickness = thickness or 1
	s.Transparency = transparency or 0.5
	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	return s
end
--// HELPER DE ICONE (ImageLabel branco tingido)
local function applyIcon(img, key, color)
	local def = ICONS[key] or ICONS.zap
	img.Image = "rbxassetid://" .. tostring(def[1])
	img.ImageRectOffset = Vector2.new(def[2], def[3])
	img.ImageRectSize = Vector2.new(ICON_SHEET, ICON_SHEET)
	if color then
		img.ImageColor3 = color
	end
	return img
end

local function icon(parent, key, size, color)
	local img = Instance.new("ImageLabel", parent)
	img.Name = "Icon"
	img.BackgroundTransparency = 1
	img.Size = UDim2.new(0, size, 0, size)
	img.ScaleType = Enum.ScaleType.Fit
	applyIcon(img, key, color or C.accent)
	return img
end

--// NOTIFICACOES (toasts)
local ToastHolder = Instance.new("Frame", ScreenGui)
ToastHolder.Name = "ToastHolder"
ToastHolder.Size = UDim2.new(0, 300, 0, 400)
ToastHolder.Position = UDim2.new(0.5, -150, 0, 40)
ToastHolder.BackgroundTransparency = 1
ToastHolder.ClipsDescendants = false
ToastHolder.ZIndex = 50
local ToastLayout = Instance.new("UIListLayout", ToastHolder)
ToastLayout.Padding = UDim.new(0, 8)
ToastLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center

local function notify(title, body, color)
	if not ScreenGui.Parent then return end
	local toast = Instance.new("Frame", ToastHolder)
	toast.Name = "Toast"
	toast.Size = UDim2.new(1, 0, 0, 54)
	toast.BackgroundColor3 = C.card
	toast.BackgroundTransparency = 0.05
	toast.BorderSizePixel = 0
	corner(toast, 12)
	stroke(toast, C.stroke, 1, 0.5)

	local bar = Instance.new("Frame", toast)
	bar.Size = UDim2.new(0, 4, 1, -12)
	bar.Position = UDim2.new(0, 8, 0, 6)
	bar.BackgroundColor3 = color or C.accent
	bar.BorderSizePixel = 0
	corner(bar, 2)

	local tl = Instance.new("TextLabel", toast)
	tl.Text = title or ""
	tl.Font = Enum.Font.GothamBold
	tl.TextSize = 13
	tl.TextColor3 = C.text
	tl.TextXAlignment = Enum.TextXAlignment.Left
	tl.BackgroundTransparency = 1
	tl.Size = UDim2.new(1, -30, 0, 20)
	tl.Position = UDim2.new(0, 20, 0, 6)

	local bl = Instance.new("TextLabel", toast)
	bl.Text = body or ""
	bl.Font = Enum.Font.Gotham
	bl.TextSize = 12
	bl.TextColor3 = C.muted
	bl.TextXAlignment = Enum.TextXAlignment.Left
	bl.BackgroundTransparency = 1
	bl.Size = UDim2.new(1, -30, 0, 18)
	bl.Position = UDim2.new(0, 20, 0, 27)

	tween(toast, 0.2, { BackgroundTransparency = 0.05 })
	task.delay(3, function()
		if toast and toast.Parent then
			tween(toast, 0.2, { BackgroundTransparency = 1 })
			tween(bar, 0.2, { BackgroundTransparency = 1 })
			tween(tl, 0.2, { TextTransparency = 1 })
			tween(bl, 0.2, { TextTransparency = 1 })
			local st = toast:FindFirstChildOfClass("UIStroke")
			if st then tween(st, 0.2, { Transparency = 1 }) end
			task.delay(0.25, function()
				if toast and toast.Parent then toast:Destroy() end
			end)
		end
	end)
end

--// FUNDO ANIMADO (orbs de gradiente + vídeo/imagem opcional)
MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 660, 0, 440)
MainFrame.Position = UDim2.new(0.5, -330, 0.5, -220)
MainFrame.BackgroundColor3 = C.bg
MainFrame.BackgroundTransparency = 0.02
MainFrame.Visible = false
MainFrame.BorderSizePixel = 0
MainFrame.ZIndex = 10
MainFrame.ClipsDescendants = true
corner(MainFrame, 18)
stroke(MainFrame, C.stroke, 1, 0.45)

-- escala automática: a janela cabe em qualquer tela (PC e celular)
local winScale = Instance.new("UIScale", MainFrame)
winScale.Scale = 1
local function fitWindow()
	local screenSize = ScreenGui.AbsoluteSize
	if (not screenSize or screenSize.X == 0) and workspace.CurrentCamera then
		screenSize = workspace.CurrentCamera.ViewportSize
	end
	local k = 1
	if screenSize and screenSize.X and screenSize.Y and screenSize.X > 0 and screenSize.Y > 0 then
		k = math.min(1, (screenSize.X - 24) / 660, (screenSize.Y - 16) / 440)
		k = math.max(k, 0.45)
	end
	winScale.Scale = k
	MainFrame.Position = UDim2.new(0.5, -330 * k, 0.5, -220 * k)
	if LoginScale then
		LoginScale.Scale = k
		LoginFrame.Position = UDim2.new(0.5, -190 * k, 0.5, -165 * k)
	end
	return k
end
fitWindow()
track(ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(fitWindow))

local BgLayer = Instance.new("Frame", MainFrame)
BgLayer.Name = "BgLayer"
BgLayer.Size = UDim2.new(1, 0, 1, 0)
BgLayer.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
BgLayer.BackgroundTransparency = 0
BgLayer.BorderSizePixel = 0
BgLayer.ClipsDescendants = true
BgLayer.ZIndex = 1

-- mídia opcional (vídeo ou imagem)
if CONFIG.BG_VIDEO ~= "" then
	pcall(function()
		local v = Instance.new("VideoFrame", BgLayer)
		local okA = pcall(function() v.Video = CONFIG.BG_VIDEO end)
		if not okA then pcall(function() v.VideoId = CONFIG.BG_VIDEO end) end
		v.Size = UDim2.new(1, 0, 1, 0)
		v.Looped = true
		v.Playing = true
		v.Volume = 0
		v.BackgroundTransparency = 1
	end)
elseif CONFIG.BG_IMAGE ~= "" then
	pcall(function()
		local img = Instance.new("ImageLabel", BgLayer)
		img.Image = CONFIG.BG_IMAGE
		img.Size = UDim2.new(1, 0, 1, 0)
		img.BackgroundTransparency = 1
		img.ImageTransparency = 0.4
		img.ScaleType = Enum.ScaleType.Crop
	end)
end

-- fundo: gradiente animado (uma camada) + dois glows sutis movidos por TweenService (sem loop Lua por frame)
corner(BgLayer, 18)
local bgGrad = Instance.new("UIGradient", BgLayer)
bgGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(42, 4, 10)),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(6, 6, 8)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(28, 3, 8)),
})
bgGrad.Rotation = 20
local bgTween = TweenService:Create(bgGrad, TweenInfo.new(14, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Rotation = 70 })
bgTween:Play()

local Scrim = Instance.new("Frame", MainFrame)
Scrim.Name = "Scrim"
Scrim.Size = UDim2.new(1, 0, 1, 0)
Scrim.BackgroundColor3 = C.bg
Scrim.BackgroundTransparency = (CONFIG.BG_VIDEO ~= "" or CONFIG.BG_IMAGE ~= "") and 0.3 or 1
Scrim.ZIndex = 2
corner(Scrim, 18)
Scrim.BorderSizePixel = 0

--// SIDEBAR
local Sidebar = Instance.new("Frame", MainFrame)
Sidebar.Name = "Sidebar"
Sidebar.Position = UDim2.new(0, 10, 0, 10)
Sidebar.Size = UDim2.new(0, 168, 1, -20)
Sidebar.BackgroundColor3 = C.sidebar
Sidebar.BackgroundTransparency = 0.04
Sidebar.ZIndex = 5
Sidebar.BorderSizePixel = 0
corner(Sidebar, 16)
stroke(Sidebar, C.stroke, 1, 0.35)

local LogoBox = Instance.new("Frame", Sidebar)
LogoBox.Size = UDim2.new(1, 0, 0, 82)
LogoBox.BackgroundTransparency = 1
LogoBox.Active = true

--// IDENTIDADE: avatar, apelido e nick de quem executou o script
do
	-- halo suave atras do avatar (some para o canto, no tom do tema)
	local LogoGlow = Instance.new("Frame", LogoBox)
	LogoGlow.Name = "LogoGlow"
	LogoGlow.Size = UDim2.new(0, 64, 0, 64)
	LogoGlow.Position = UDim2.new(0, 4, 0, 6)
	LogoGlow.BackgroundColor3 = C.accent
	LogoGlow.BorderSizePixel = 0
	Instance.new("UICorner", LogoGlow).CornerRadius = UDim.new(1, 0)
	local glowGrad = Instance.new("UIGradient", LogoGlow)
	glowGrad.Rotation = 45
	glowGrad.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.55),
		NumberSequenceKeypoint.new(0.55, 0.85),
		NumberSequenceKeypoint.new(1, 1),
	})

	-- anel em gradiente vermelho -> rosa ao redor do avatar (mesma paleta do login)
	local LogoRing = Instance.new("Frame", LogoBox)
	LogoRing.Name = "LogoRing"
	LogoRing.Size = UDim2.new(0, 54, 0, 54)
	LogoRing.Position = UDim2.new(0, 9, 0, 11)
	LogoRing.BackgroundColor3 = C.accent
	LogoRing.BorderSizePixel = 0
	Instance.new("UICorner", LogoRing).CornerRadius = UDim.new(1, 0)
	local ringGrad = Instance.new("UIGradient", LogoRing)
	ringGrad.Rotation = 45
	ringGrad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 24, 48)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 120, 190)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 24, 48)),
	})
	slideGradient(ringGrad, 3.2)

	local Logo = Instance.new("ImageLabel", LogoBox)
	Logo.Name = "Logo"
	Logo.Size = UDim2.new(0, 48, 0, 48)
	Logo.Position = UDim2.new(0, 12, 0, 14)
	Logo.BackgroundColor3 = C.card
	Logo.BorderSizePixel = 0
	Logo.ScaleType = Enum.ScaleType.Fit
	Logo.Image = CONFIG.ICON_IMAGE
	Instance.new("UICorner", Logo).CornerRadius = UDim.new(1, 0)

	-- avatar de quem executou o script; o icone do CONFIG fica de apoio ate a foto chegar
	task.spawn(function()
		local okThumb, thumb = pcall(function()
			return Players:GetUserThumbnailAsync(LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
		end)
		if okThumb and type(thumb) == "string" and thumb ~= "" and Logo.Parent then
			Logo.Image = thumb
		end
	end)

	local nick = LocalPlayer.DisplayName
	local user = LocalPlayer.Name

	local Brand = Instance.new("TextLabel", LogoBox)
	Brand.Text = (nick ~= "" and nick) or "JOGADOR"
	Brand.Font = Enum.Font.GothamBlack
	Brand.TextSize = math.clamp(math.floor(21 * 7 / math.max(1, #Brand.Text)), 12, 21)
	Brand.TextColor3 = Color3.fromRGB(255, 255, 255)
	Brand.TextXAlignment = Enum.TextXAlignment.Left
	Brand.TextTruncate = Enum.TextTruncate.AtEnd
	Brand.BackgroundTransparency = 1
	Brand.Size = UDim2.new(0, 90, 0, 24)
	Brand.Position = UDim2.new(0, 68, 0, 16)
	local brandGrad = Instance.new("UIGradient", Brand)
	brandGrad.Rotation = 0
	brandGrad.Color = SLIDE_GRAD
	slideGradient(brandGrad, 3.0)

	local BrandSub = Instance.new("TextLabel", LogoBox)
	BrandSub.Text = (user ~= "" and user) or "-"
	BrandSub.Font = Enum.Font.GothamBold
	BrandSub.TextSize = math.clamp(math.floor(10 * 12 / math.max(1, #BrandSub.Text)), 8, 10)
	BrandSub.TextColor3 = Color3.fromRGB(255, 255, 255)
	BrandSub.TextXAlignment = Enum.TextXAlignment.Left
	BrandSub.TextTruncate = Enum.TextTruncate.AtEnd
	BrandSub.BackgroundTransparency = 1
	BrandSub.Size = UDim2.new(0, 74, 0, 14)
	BrandSub.Position = UDim2.new(0, 68, 0, 42)
	local subGrad = Instance.new("UIGradient", BrandSub)
	subGrad.Rotation = 45
	subGrad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(190, 168, 176)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 128, 178)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(190, 168, 176)),
	})
	slideGradient(subGrad, 3.6)

	local Crown = icon(LogoBox, "crown", 12, C.accent)
	Crown.Position = UDim2.new(0, 146, 0, 44)
end

local Divider = Instance.new("Frame", Sidebar)
Divider.Name = "Divider"
Divider.Size = UDim2.new(1, -24, 0, 1)
Divider.Position = UDim2.new(0, 12, 0, 80)
Divider.BackgroundColor3 = C.stroke
Divider.BackgroundTransparency = 0.45
Divider.BorderSizePixel = 0

local NavHolder = Instance.new("Frame", Sidebar)
NavHolder.Name = "NavHolder"
NavHolder.Size = UDim2.new(1, 0, 1, -216)
NavHolder.Position = UDim2.new(0, 0, 0, 92)
NavHolder.BackgroundTransparency = 1
local NavLayout = Instance.new("UIListLayout", NavHolder)
NavLayout.Padding = UDim.new(0, 8)
NavLayout.SortOrder = Enum.SortOrder.LayoutOrder

local NavPad = Instance.new("UIPadding", NavHolder)
NavPad.PaddingLeft = UDim.new(0, 10)
NavPad.PaddingRight = UDim.new(0, 10)
NavPad.PaddingTop = UDim.new(0, 4)

local StatusCard = Instance.new("Frame", Sidebar)
StatusCard.Name = "StatusCard"
StatusCard.Size = UDim2.new(1, -20, 0, 50)
StatusCard.Position = UDim2.new(0, 10, 1, -116)
StatusCard.BackgroundColor3 = C.card
StatusCard.BackgroundTransparency = 0.05
StatusCard.BorderSizePixel = 0
corner(StatusCard, 12)
stroke(StatusCard, C.stroke, 1, 0.5)

local StatusIcon = icon(StatusCard, "info", 16, C.accent)
StatusIcon.Position = UDim2.new(0, 12, 0, 17)

local StatusTitle = Instance.new("TextLabel", StatusCard)
StatusTitle.Text = "Desempenho"
StatusTitle.Font = Enum.Font.GothamBold
StatusTitle.TextSize = 11
StatusTitle.TextColor3 = C.text
StatusTitle.TextXAlignment = Enum.TextXAlignment.Left
StatusTitle.BackgroundTransparency = 1
StatusTitle.Size = UDim2.new(1, -40, 0, 14)
StatusTitle.Position = UDim2.new(0, 34, 0, 8)

local StatusDot = Instance.new("Frame", StatusCard)
StatusDot.Size = UDim2.new(0, 6, 0, 6)
StatusDot.Position = UDim2.new(0, 34, 0, 30)
StatusDot.BackgroundColor3 = C.green
StatusDot.BorderSizePixel = 0
Instance.new("UICorner", StatusDot).CornerRadius = UDim.new(1, 0)

local StatusOnline = Instance.new("TextLabel", StatusCard)
StatusOnline.Text = "FPS --  ·  -- ms"
StatusOnline.Font = Enum.Font.Gotham
StatusOnline.TextSize = 11
StatusOnline.TextColor3 = C.green
StatusOnline.TextXAlignment = Enum.TextXAlignment.Left
StatusOnline.BackgroundTransparency = 1
StatusOnline.Size = UDim2.new(1, -60, 0, 14)
StatusOnline.Position = UDim2.new(0, 46, 0, 26)

local SidebarFooter = Instance.new("Frame", Sidebar)
SidebarFooter.Size = UDim2.new(1, 0, 0, 54)
SidebarFooter.Position = UDim2.new(0, 0, 1, -56)
SidebarFooter.BackgroundTransparency = 1

local FooterCrown = icon(SidebarFooter, "crown", 20, C.accent)
FooterCrown.Position = UDim2.new(0, 14, 0, 18)

local FooterTitle = Instance.new("TextLabel", SidebarFooter)
FooterTitle.Text = "CRK PAINEL v3.1"
FooterTitle.Font = Enum.Font.GothamBlack
FooterTitle.TextSize = 12
FooterTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
FooterTitle.TextXAlignment = Enum.TextXAlignment.Left
FooterTitle.BackgroundTransparency = 1
FooterTitle.Size = UDim2.new(1, -46, 0, 14)
FooterTitle.Position = UDim2.new(0, 44, 0, 17)
-- CRK PANEL em gradiente vermelho -> rosa com deslize
local footerGrad = Instance.new("UIGradient", FooterTitle)
footerGrad.Rotation = 0
footerGrad.Color = SLIDE_GRAD
slideGradient(footerGrad, 2.2)

local FooterSub = Instance.new("TextLabel", SidebarFooter)
FooterSub.Text = "RightControl mostra e esconde"
FooterSub.Font = Enum.Font.Gotham
FooterSub.TextSize = 9
FooterSub.TextColor3 = C.muted
FooterSub.TextXAlignment = Enum.TextXAlignment.Left
FooterSub.BackgroundTransparency = 1
FooterSub.Size = UDim2.new(1, -46, 0, 12)
FooterSub.Position = UDim2.new(0, 44, 0, 32)

--// CONTEUDO
local Content = Instance.new("Frame", MainFrame)
Content.Name = "Content"
Content.Size = UDim2.new(1, -200, 1, 0)
Content.Position = UDim2.new(0, 190, 0, 0)
Content.BackgroundTransparency = 1
Content.ZIndex = 5

local Header = Instance.new("Frame", Content)
Header.Name = "Header"
Header.Size = UDim2.new(1, 0, 0, 68)
Header.BackgroundTransparency = 1
Header.Active = true

local PageIcon = Instance.new("ImageLabel", Header)
PageIcon.Name = "PageIcon"
PageIcon.BackgroundTransparency = 1
PageIcon.Size = UDim2.new(0, 30, 0, 30)
-- centralizado com o titulo: label em y=8 com 36 de altura -> centro em 26 (11 + 15)
PageIcon.Position = UDim2.new(0, 17, 0, 11)
PageIcon.ScaleType = Enum.ScaleType.Fit
applyIcon(PageIcon, "zap", C.accent)
-- gradiente prismatico do icone: ligado so na aba Dev (switchTab)
C.pageIconGrad = Instance.new("UIGradient", PageIcon)
C.pageIconGrad.Color = C.prismaGrad
C.pageIconGrad.Enabled = false
slideGradient(C.pageIconGrad, 2.8)

local PageTitle = Instance.new("TextLabel", Header)
PageTitle.Name = "PageTitle"
PageTitle.Text = "FARM"
PageTitle.Font = Enum.Font.GothamBlack
PageTitle.TextSize = 32
PageTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
PageTitle.TextXAlignment = Enum.TextXAlignment.Left
PageTitle.BackgroundTransparency = 1
PageTitle.Size = UDim2.new(0, 280, 0, 36)
PageTitle.Position = UDim2.new(0, 52, 0, 8)
pcall(function()
	PageTitle.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.ExtraBold, Enum.FontStyle.Italic)
end)
-- titulo da aba aberta em gradiente vermelho -> rosa (acompanha a largura do texto) com deslize
pcall(function() PageTitle.AutomaticSize = Enum.AutomaticSize.X end)
local pageGrad = Instance.new("UIGradient", PageTitle)
pageGrad.Rotation = 0
pageGrad.Color = SLIDE_GRAD
slideGradient(pageGrad, 2.4)

local PageSub = Instance.new("TextLabel", Header)
PageSub.Name = "PageSub"
PageSub.Text = ""
PageSub.Font = Enum.Font.Gotham
PageSub.TextSize = 12
PageSub.TextColor3 = C.muted
PageSub.TextXAlignment = Enum.TextXAlignment.Left
PageSub.BackgroundTransparency = 1
PageSub.Size = UDim2.new(0.7, 0, 0, 16)
PageSub.Position = UDim2.new(0, 54, 0, 46)

local CloseButton = Instance.new("TextButton", Header)
CloseButton.Name = "CloseButton"
CloseButton.Text = ""
CloseButton.Size = UDim2.new(0, 30, 0, 30)
CloseButton.Position = UDim2.new(1, -44, 0, 14)
CloseButton.BackgroundColor3 = C.card
CloseButton.BackgroundTransparency = 0.1
CloseButton.AutoButtonColor = false
corner(CloseButton, 9)
stroke(CloseButton, C.stroke, 1, 0.5)

-- X em icone vetorial com gradiente vermelho -> rosa
local CloseIcon = icon(CloseButton, "close", 14, Color3.fromRGB(255, 255, 255))
CloseIcon.Name = "CloseIcon"
CloseIcon.Position = UDim2.new(0.5, -7, 0.5, -7)
local closeGrad = Instance.new("UIGradient", CloseIcon)
closeGrad.Rotation = 45
closeGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 51, 85)),
	ColorSequenceKeypoint.new(0.55, Color3.fromRGB(255, 90, 130)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 150, 200)),
})

CloseButton.MouseButton1Click:Connect(function()
	MainFrame.Visible = false
end)
CloseButton.MouseEnter:Connect(function()
	tween(CloseButton, 0.12, { BackgroundColor3 = C.accent })
end)
CloseButton.MouseLeave:Connect(function()
	tween(CloseButton, 0.12, { BackgroundColor3 = C.card })
end)

local dragTarget = nil
local dragMoved = false
local dragStartPos = nil
local dragStartInput = nil

-- arrastar = posicao original + delta do mouse (nao usa AbsolutePosition, entao nao pula por inset/escala)
track(UIS.InputChanged:Connect(function(input)
	if dragTarget and dragTarget.Parent and dragStartPos and dragStartInput then
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			local pos = input.Position
			if pos then
				local dx = pos.X - dragStartInput.X
				local dy = pos.Y - dragStartInput.Y
				if (not dragMoved) and (math.abs(dx) + math.abs(dy)) >= 4 then
					dragMoved = true
				end
				dragTarget.Position = UDim2.new(
					dragStartPos.X.Scale, dragStartPos.X.Offset + dx,
					dragStartPos.Y.Scale, dragStartPos.Y.Offset + dy
				)
			end
		end
	end
end))

track(UIS.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragTarget = nil
		dragStartPos = nil
		dragStartInput = nil
	end
end))

local function makeDraggable(handle, target)
	handle.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			if input.Position then
				dragTarget = target or handle
				dragMoved = false
				dragStartPos = dragTarget.Position
				dragStartInput = input.Position
			end
		end
	end)
end
makeDraggable(Header, MainFrame)
makeDraggable(LogoBox, MainFrame)

--// ANIMACOES DE TEXTO (so visual: nada aqui muda o funcionamento do painel)
-- facho de brilho rosa que atravessa o nome do card quando o mouse passa por cima
local function textShine(label, card, shineColor, rainbow)
	local clip = Instance.new("Frame", card)
	clip.Name = "ShineClip"
	clip.BackgroundTransparency = 1
	clip.ClipsDescendants = true
	local sizeY = label.Size.Y
	clip.Size = UDim2.new(0, 0, sizeY.Scale, sizeY.Offset)
	clip.Position = label.Position
	clip.ZIndex = 30
	clip.Visible = false
	local copy = Instance.new("TextLabel", clip)
	copy.Name = "Shine"
	copy.BackgroundTransparency = 1
	copy.Font = label.Font
	copy.TextSize = label.TextSize
	copy.TextXAlignment = label.TextXAlignment
	copy.TextYAlignment = label.TextYAlignment
	copy.TextColor3 = shineColor or Color3.fromRGB(255, 146, 190)
	if rainbow then
		copy.TextColor3 = Color3.fromRGB(255, 255, 255)
		local shineGrad = Instance.new("UIGradient", copy)
		shineGrad.Color = C.prismaGrad
		slideGradient(shineGrad, 1.4)
	end
	copy.Size = UDim2.new(1, 0, 1, 0)
	local busy = false
	return function()
		if busy or not clip.Parent then return end
		local w = label.AbsoluteSize.X
		if w <= 0 then return end
		busy = true
		copy.Text = label.Text
		copy.TextTransparency = 0
		clip.Size = UDim2.new(0, 0, sizeY.Scale, sizeY.Offset)
		clip.Visible = true
		tween(clip, 0.45, { Size = UDim2.new(0, w, sizeY.Scale, sizeY.Offset) })
		task.delay(0.47, function()
			if not clip.Parent then return end
			tween(copy, 0.18, { TextTransparency = 1 })
			task.delay(0.2, function()
				clip.Visible = false
				busy = false
			end)
		end)
	end
end

-- pulso suave na cor do nome enquanto a funcao esta ligada
local function textPulse(label, pulseColor)
	local baseColor = nil
	local tw = nil
	local function stop()
		if tw then
			pcall(function() tw:Cancel() end)
			tw = nil
		end
		if baseColor then
			label.TextColor3 = baseColor
			baseColor = nil
		end
	end
	local function start()
		if tw then return end
		baseColor = label.TextColor3
		tw = TweenService:Create(label, TweenInfo.new(0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
			TextColor3 = pulseColor or Color3.fromRGB(255, 170, 200),
		})
		tw:Play()
	end
	return start, stop
end

-- ao abrir a aba, os textos e icones dos cards entram em cascata (fade em sequencia)
local function cascadeTexts(container)
	local token = (container:GetAttribute("Cascata") or 0) + 1
	container:SetAttribute("Cascata", token)
	local baseMap = C.cascadeBase
	local groups = {}
	for _, child in ipairs(container:GetChildren()) do
		if child:IsA("GuiObject") and child.Visible then
			local fades = {}
			for _, d in ipairs(child:GetDescendants()) do
				if d:IsA("GuiObject") and d.Visible and d.Name ~= "Shine" then
					local prop = nil
					if d:IsA("TextLabel") then
						prop = "TextTransparency"
					elseif d:IsA("ImageLabel") then
						prop = "ImageTransparency"
					end
					if prop then
						-- guarda o valor original uma vez: nao pega a transparencia do meio da animacao
						local entry = baseMap[d]
						if not entry then
							entry = { prop = prop, base = d[prop] }
							baseMap[d] = entry
						end
						fades[#fades + 1] = { d, prop, entry.base }
					end
				end
			end
			if #fades > 0 then
				groups[#groups + 1] = fades
				for _, f in ipairs(fades) do
					if f[3] < 1 then f[1][f[2]] = 1 end
				end
			end
		end
	end
	for i, fades in ipairs(groups) do
		task.delay((i - 1) * 0.04, function()
			if container:GetAttribute("Cascata") ~= token then return end
			for _, f in ipairs(fades) do
				local obj, prop, base = f[1], f[2], f[3]
				if obj.Parent then
					tween(obj, 0.18, { [prop] = base })
				end
			end
		end)
	end
end

--// LEGENDA DAS FUNCOES: tocar no card abre, em baixo dele, um card informativo igual as subfuncoes
local descOnTap, descOnHover, descHold
do
	local descPanels = setmetatable({}, { __mode = "k" })
	local descParts = setmetatable({}, { __mode = "k" })
	local descHeights = {}
	local openPanel = nil

	local function layoutOrder(container)
		if not container or container:GetAttribute("OrdemCards") then return end
		container:SetAttribute("OrdemCards", true)
		local i = 0
		for _, child in ipairs(container:GetChildren()) do
			if child:IsA("GuiObject") then
				i = i + 1
				child.LayoutOrder = i * 2
			end
		end
	end

	local function alphaParts(panel)
		local list = descParts[panel]
		if not list then
			list = { { panel, "BackgroundTransparency", 0.12 } }
			local st = panel:FindFirstChildOfClass("UIStroke")
			if st then list[#list + 1] = { st, "Transparency", 0.45 } end
			local ic = panel:FindFirstChild("Info")
			if ic then list[#list + 1] = { ic, "ImageTransparency", 0 } end
			local tx = panel:FindFirstChild("DescText")
			if tx then list[#list + 1] = { tx, "TextTransparency", 0 } end
			descParts[panel] = list
		end
		return list
	end

	local function getPanel(card, text)
		local panel = descPanels[card]
		if panel and panel.Parent then
			return panel
		end
		local container = card.Parent
		layoutOrder(container)
		local cardW = card.AbsoluteSize.X
		if cardW <= 0 then cardW = 340 end
		local textW = math.max(120, cardW - 74)
		local textH = 18
		local okT, ts = pcall(function() return game:GetService("TextService") end)
		if okT and ts then
			local okSz, sz = pcall(function()
				return ts:GetTextSize(text, 12, Enum.Font.GothamMedium, Vector2.new(textW, 400))
			end)
			if okSz and type(sz) == "Vector2" then
				textH = sz.Y
			end
		end
		local h = math.clamp(math.floor(textH) + 20, 32, 96)

		panel = Instance.new("Frame", container)
		panel.Name = "DescRow"
		panel.Size = UDim2.new(1, -4, 0, 0)
		panel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		panel.BackgroundTransparency = 0.12
		panel.BorderSizePixel = 0
		panel.ClipsDescendants = true
		panel.LayoutOrder = (card.LayoutOrder or 0) + 1
		panel.Visible = false
		corner(panel, 12)
		stroke(panel, C.stroke, 1, 0.45)
		local goldPanel = C.isGoldParent(container)
		local pGrad = Instance.new("UIGradient", panel)
		pGrad.Rotation = 0
		pGrad.Color = goldPanel and C.cardGradGold or CARD_GRAD

		local ic = icon(panel, "info", 14, goldPanel and C.gold or C.accent)
		ic.Name = "Info"
		ic.Position = UDim2.new(0, 34, 0, 10)

		local tx = Instance.new("TextLabel", panel)
		tx.Name = "DescText"
		tx.Text = text
		tx.Font = Enum.Font.GothamMedium
		tx.TextSize = 12
		tx.TextColor3 = C.muted
		tx.BackgroundTransparency = 1
		tx.TextXAlignment = Enum.TextXAlignment.Left
		tx.TextYAlignment = Enum.TextYAlignment.Top
		tx.TextWrapped = true
		tx.Size = UDim2.new(1, -74, 0, h - 12)
		tx.Position = UDim2.new(0, 56, 0, 9)

		descPanels[card] = panel
		descHeights[panel] = h
		return panel
	end

	local function showPanel(panel)
		local h = descHeights[panel] or 32
		local parts = alphaParts(panel)
		panel.Visible = true
		panel.Size = UDim2.new(1, -4, 0, 0)
		for _, f in ipairs(parts) do
			f[1][f[2]] = 1
			tween(f[1], 0.22, { [f[2]] = f[3] })
		end
		tween(panel, 0.22, { Size = UDim2.new(1, -4, 0, h) })
	end

	local function hidePanel(panel)
		local parts = alphaParts(panel)
		for _, f in ipairs(parts) do
			f[1][f[2]] = f[3]
			tween(f[1], 0.18, { [f[2]] = 1 })
		end
		tween(panel, 0.18, { Size = UDim2.new(1, -4, 0, 0) })
		task.delay(0.2, function()
			if panel.Parent and panel.Size.Y.Offset <= 0 and panel.Size.Y.Scale == 0 then
				panel.Visible = false
			end
		end)
	end

	descOnTap = function(card, text)
		local function activate()
			local cur = openPanel
			if cur and cur ~= descPanels[card] then
				hidePanel(cur)
				openPanel = nil
			end
			if type(text) ~= "string" or text == "" then
				if openPanel then
					hidePanel(openPanel)
					openPanel = nil
				end
				return
			end
			local already = descPanels[card]
			if openPanel and already and openPanel == already and openPanel.Visible then
				hidePanel(openPanel)
				openPanel = nil
				return
			end
			local panel = getPanel(card, text)
			openPanel = panel
			showPanel(panel)
		end
		if card:IsA("GuiButton") then
			card.MouseButton1Click:Connect(activate)
			return
		end
		local tap = Instance.new("TextButton", card)
		tap.Name = "DescTap"
		tap.Text = ""
		tap.AutoButtonColor = false
		tap.BackgroundTransparency = 1
		tap.BorderSizePixel = 0
		tap.Size = UDim2.new(1, 0, 1, 0)
		tap.ZIndex = 0
		tap.MouseButton1Click:Connect(activate)
	end

	descOnHover = function(card, text)
		if type(text) ~= "string" or text == "" then return end
		card.MouseEnter:Connect(function()
			if openPanel and openPanel == descPanels[card] and openPanel.Visible then return end
			local panel = getPanel(card, text)
			openPanel = panel
			showPanel(panel)
		end)
	end

	-- segurar abre/fecha a legenda (botoes de acao da aba Dev): devolve a funcao que faz o toggle
	descHold = function(card, text)
		return function()
			local already = descPanels[card]
			local cur = openPanel
			if cur and cur ~= already then
				hidePanel(cur)
				openPanel = nil
			end
			if type(text) ~= "string" or text == "" then return end
			if openPanel and already and openPanel == already and openPanel.Visible then
				hidePanel(openPanel)
				openPanel = nil
				return
			end
			local panel = getPanel(card, text)
			openPanel = panel
			showPanel(panel)
		end
	end
end

--// CONFIRMACAO (ex.: Encerrar painel): o botao Confirmar so libera 5 s depois do aviso
local showConfirm
do
	local Mask = Instance.new("Frame", ScreenGui)
	Mask.Name = "ConfirmMask"
	Mask.Size = UDim2.new(1, 0, 1, 0)
	Mask.BackgroundColor3 = Color3.fromRGB(8, 5, 6)
	Mask.BackgroundTransparency = 0.45
	Mask.BorderSizePixel = 0
	Mask.ZIndex = 70
	Mask.Visible = false
	Mask.Active = true

	local Card = Instance.new("Frame", Mask)
	Card.Name = "ConfirmCard"
	Card.Size = UDim2.new(0, 340, 0, 170)
	Card.Position = UDim2.new(0.5, -170, 0.5, -85)
	Card.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Card.BorderSizePixel = 0
	Card.ZIndex = 71
	corner(Card, 16)
	local cardBg = Instance.new("UIGradient", Card)
	cardBg.Rotation = 20
	cardBg.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(46, 5, 14)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(8, 5, 8)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(34, 3, 12)),
	})
	local cardStroke = stroke(Card, Color3.fromRGB(255, 255, 255), 1.5, 0.02)
	local cardStrokeGrad = Instance.new("UIGradient", cardStroke)
	cardStrokeGrad.Rotation = 45
	cardStrokeGrad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 24, 48)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 120, 190)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 24, 48)),
	})

	local title = Instance.new("TextLabel", Card)
	title.Text = "Encerrar painel?"
	title.Font = Enum.Font.GothamBlack
	title.TextSize = 20
	title.TextColor3 = Color3.fromRGB(255, 255, 255)
	title.BackgroundTransparency = 1
	title.Size = UDim2.new(1, -32, 0, 26)
	title.Position = UDim2.new(0, 16, 0, 18)
	title.ZIndex = 72
	local titleGrad = Instance.new("UIGradient", title)
	titleGrad.Rotation = 0
	titleGrad.Color = SLIDE_GRAD
	slideGradient(titleGrad, 2.4)

	local sub = Instance.new("TextLabel", Card)
	sub.Text = "Tudo que estiver ligado no painel será desligado."
	sub.Font = Enum.Font.Gotham
	sub.TextSize = 12
	sub.TextColor3 = C.muted
	sub.BackgroundTransparency = 1
	sub.TextWrapped = true
	sub.TextXAlignment = Enum.TextXAlignment.Left
	sub.Size = UDim2.new(1, -32, 0, 34)
	sub.Position = UDim2.new(0, 16, 0, 50)
	sub.ZIndex = 72

	local cancel = Instance.new("TextButton", Card)
	cancel.Text = "Cancelar"
	cancel.Font = Enum.Font.GothamBold
	cancel.TextSize = 13
	cancel.TextColor3 = C.text
	cancel.BackgroundColor3 = C.card
	cancel.AutoButtonColor = false
	cancel.BorderSizePixel = 0
	cancel.Size = UDim2.new(0, 140, 0, 38)
	cancel.Position = UDim2.new(0, 16, 1, -52)
	corner(cancel, 10)
	stroke(cancel, C.stroke, 1, 0.4)
	cancel.ZIndex = 72

	local okBtn = Instance.new("TextButton", Card)
	okBtn.Text = ""
	okBtn.AutoButtonColor = false
	okBtn.BackgroundColor3 = C.card
	okBtn.BackgroundTransparency = 0.05
	okBtn.BorderSizePixel = 0
	okBtn.Size = UDim2.new(0, 150, 0, 38)
	okBtn.Position = UDim2.new(1, -166, 1, -52)
	corner(okBtn, 10)
	okBtn.ZIndex = 72
	local okStroke = stroke(okBtn, C.stroke, 1, 0.4)
	local okGrad = Instance.new("UIGradient", okBtn)
	okGrad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 24, 48)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 110, 170)),
	})
	okGrad.Enabled = false

	-- texto em label proprio: o UIGradient do botao tinge o texto do TextButton e o deixava invisivel
	local okLabel = Instance.new("TextLabel", okBtn)
	okLabel.Name = "Label"
	okLabel.Text = "Confirmar (5)"
	okLabel.Font = Enum.Font.GothamBold
	okLabel.TextSize = 13
	okLabel.TextColor3 = C.muted
	okLabel.BackgroundTransparency = 1
	okLabel.Size = UDim2.new(1, 0, 1, 0)
	okLabel.ZIndex = 73

	local confirmFn = nil
	local gen = 0
	local confirmReady = false

	showConfirm = function(onConfirm)
		confirmFn = onConfirm
		gen = gen + 1
		local myGen = gen
		confirmReady = false
		okLabel.Text = "Confirmar (5)"
		okBtn.BackgroundColor3 = C.card
		okBtn.BackgroundTransparency = 0.05
		okLabel.TextColor3 = C.muted
		okStroke.Transparency = 0.4
		okGrad.Enabled = false
		Mask.Visible = true
		task.spawn(function()
			for i = 4, 1, -1 do
				task.wait(1)
				if gen ~= myGen or not Mask.Visible then return end
				okLabel.Text = "Confirmar (" .. i .. ")"
			end
			task.wait(1)
			if gen ~= myGen or not Mask.Visible then return end
			confirmReady = true
			okLabel.Text = "Confirmar"
			okBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			okBtn.BackgroundTransparency = 0
			okLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
			okStroke.Transparency = 1
			okGrad.Enabled = true
		end)
	end

	cancel.MouseButton1Click:Connect(function()
		gen = gen + 1
		confirmReady = false
		Mask.Visible = false
	end)

	okBtn.MouseButton1Click:Connect(function()
		if not confirmReady then return end
		confirmReady = false
		Mask.Visible = false
		local fn = confirmFn
		confirmFn = nil
		if fn then pcall(fn) end
	end)
end

--// COMPONENTES
local function createKeybindBox(parent, yOffset)
	local keyBox = Instance.new("TextBox", parent)
	keyBox.Name = "KeyBox"
	keyBox.Size = UDim2.new(0, 28, 0, 22)
	if yOffset then
		keyBox.Position = UDim2.new(1, -96, 0, yOffset)
	else
		keyBox.Position = UDim2.new(1, -96, 0.5, -11)
	end
	keyBox.BackgroundColor3 = Color3.fromRGB(18, 13, 14)
	keyBox.TextColor3 = C.text
	keyBox.Font = Enum.Font.GothamBold
	keyBox.TextSize = 11
	keyBox.Text = ""
	keyBox.PlaceholderText = "key"
	keyBox.Visible = false
	corner(keyBox, 6)
	table.insert(allKeybindBoxes, keyBox)

	keyBox:GetPropertyChangedSignal("Text"):Connect(function()
		local trimmed = keyBox.Text:sub(1, 1):upper()
		if keyBox.Text ~= trimmed then
			keyBox.Text = trimmed
		end
	end)

	return keyBox
end

-- switch no estilo da referencia: desligado preto com borda rosa, ligado vermelho -> rosa, com flor
local function createSwitch(parent, position, clickable, gold)
	local holder
	if clickable then
		holder = Instance.new("TextButton", parent)
		holder.Text = ""
		holder.AutoButtonColor = false
	else
		holder = Instance.new("Frame", parent)
	end
	holder.Name = "Switch"
	holder.Size = UDim2.new(0, 48, 0, 24)
	holder.Position = position
	holder.BackgroundTransparency = 1
	holder.BorderSizePixel = 0

	local glow = Instance.new("Frame", holder)
	glow.Name = "Glow"
	glow.Size = UDim2.new(0, 58, 0, 34)
	glow.Position = UDim2.new(0.5, -29, 0.5, -17)
	glow.BackgroundColor3 = gold and C.gold or Color3.fromRGB(255, 51, 85)
	glow.BackgroundTransparency = 0.84
	glow.BorderSizePixel = 0
	corner(glow, 17)

	local track = Instance.new("Frame", holder)
	track.Name = "Track"
	track.Size = UDim2.new(1, 0, 1, 0)
	track.BackgroundColor3 = Color3.fromRGB(24, 17, 19)
	track.BorderSizePixel = 0
	corner(track, 12)
	local trackStroke = stroke(track, gold and C.goldSoft or Color3.fromRGB(255, 70, 100), 1.25, 0.15)

	local fill = Instance.new("Frame", track)
	fill.Name = "Fill"
	fill.Size = UDim2.new(1, 0, 1, 0)
	fill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	fill.BackgroundTransparency = 1
	fill.BorderSizePixel = 0
	corner(fill, 12)
	local fillGrad = Instance.new("UIGradient", fill)
	fillGrad.Color = gold and C.switchGradGold or ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 51, 85)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 96, 128)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 140, 176)),
	})

	local flower = icon(track, "flower", 12, gold and C.goldSoft or Color3.fromRGB(255, 150, 195))
	flower.Name = "Flower"
	flower.Position = UDim2.new(0, 29, 0.5, -6)

	local knob = Instance.new("Frame", track)
	knob.Name = "Knob"
	knob.Size = UDim2.new(0, 20, 0, 20)
	knob.Position = UDim2.new(0, 2, 0.5, -10)
	knob.BackgroundColor3 = Color3.fromRGB(236, 224, 228)
	knob.BorderSizePixel = 0
	corner(knob, 10)
	stroke(knob, gold and C.goldSoft or Color3.fromRGB(255, 96, 140), 1, 0.3)

	local function setVisual(on)
		tween(fill, 0.18, { BackgroundTransparency = on and 0 or 1 })
		tween(trackStroke, 0.18, { Transparency = on and 0.02 or 0.14 })
		tween(glow, 0.18, { BackgroundTransparency = on and 0.68 or 0.84 })
		tween(knob, 0.18, {
			Position = on and UDim2.new(0, 26, 0.5, -10) or UDim2.new(0, 2, 0.5, -10),
			BackgroundColor3 = on and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(236, 224, 228),
		})
		tween(flower, 0.18, {
			Position = on and UDim2.new(0, 7, 0.5, -6) or UDim2.new(0, 29, 0.5, -6),
		})
	end

	return { frame = holder, setVisual = setVisual }
end

local function createToggle(text, parent, callback, opts)
	opts = opts or {}
	local isOneTime = opts.isOneTime == true
	local isSub = opts.sub == true
	local gold = C.isGoldParent(parent)

	local row = Instance.new("TextButton", parent)
	row.Name = isSub and "SubToggleRow" or "ToggleRow"
	row.Size = UDim2.new(1, -4, 0, isSub and 32 or 54)
	row.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	row.BackgroundTransparency = isSub and 0.12 or 0.05
	row.AutoButtonColor = false
	row.Text = ""
	row.ClipsDescendants = false
	corner(row, isSub and 12 or 14)
	local rowStroke = stroke(row, gold and C.goldDark or C.stroke, 1, 0.45)
	local rowGrad = Instance.new("UIGradient", row)
	rowGrad.Rotation = 0
	rowGrad.Color = gold and C.cardGradGold or CARD_GRAD

	local scale = Instance.new("UIScale", row)
	scale.Scale = 1

	local iconSize = isSub and 16 or 20
	local cardIcon = icon(row, opts.icon or "play", iconSize, gold and Color3.fromRGB(255, 255, 255) or C.accent)
	if gold then
		-- icone com cor prismatica (o gradiente tinge a imagem)
		local iconGrad = Instance.new("UIGradient", cardIcon)
		iconGrad.Color = C.prismaGrad
		slideGradient(iconGrad, 3.6)
	end
	cardIcon.Position = UDim2.new(0, isSub and 34 or 16, 0.5, -iconSize / 2)

	local label = Instance.new("TextLabel", row)
	label.Name = "Label"
	label.Text = text
	label.Font = Enum.Font.GothamBold
	label.TextSize = isSub and 13 or 15
	label.TextColor3 = isSub and C.muted or C.text
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.BackgroundTransparency = 1
	label.Size = UDim2.new(1, isSub and -150 or -170, 1, 0)
	label.Position = UDim2.new(0, isSub and 60 or 48, 0, 0)

	if gold then
		label.TextColor3 = Color3.fromRGB(255, 255, 255)
		local labelGrad = Instance.new("UIGradient", label)
		labelGrad.Color = C.prismaGrad
		slideGradient(labelGrad, 3.2)
	end

	local playShine = textShine(label, row, gold and C.goldSoft or nil, gold == true)
	local pulseOn, pulseOff = textPulse(label, gold and C.goldSoft or nil)
	if gold then
		-- nome prismatico: o pulso de cor mudaria a paleta do gradiente
		pulseOn = function() end
		pulseOff = function() end
	end

	local keyBox = createKeybindBox(row)

	local sw = createSwitch(row, isSub and UDim2.new(1, -58, 0.5, -12) or UDim2.new(1, -60, 0.5, -12), true, gold)

	local toggled = false

	local function setVisual(on)
		sw.setVisual(on)
		tween(rowStroke, 0.18, { Color = on and (gold and C.gold or C.accent) or (gold and C.goldDark or C.stroke), Transparency = on and 0.25 or 0.45 })
		if not isOneTime then
			if on then pulseOn() else pulseOff() end
		end
	end

	local function toggleAction()
		if toggled and isOneTime then return end
		local previous = toggled
		toggled = not toggled
		setVisual(toggled)
		if isOneTime and toggled then
			-- tira o "[ERRO]" de uma tentativa anterior
			label.Text = text
			label.TextColor3 = isSub and C.muted or C.text
		end

		if callback then
			local ok, err = pcall(callback, toggled)
			if not ok then
				warn("[CRK] Erro no toggle '" .. text .. "': " .. tostring(err))
				toggled = previous
				setVisual(toggled)
				if isOneTime then
					label.Text = text .. " [ERRO]"
					label.TextColor3 = C.accent
				end
				return
			end
		end

		if isOneTime and toggled then
			label.Text = text .. " [LOADED]"
			label.TextColor3 = C.green
		end
	end

	-- o interruptor liga/desliga; tocar no card mostra a legenda (quando o card tem uma)
	sw.frame.MouseButton1Click:Connect(toggleAction)
	descOnTap(row, opts.desc)
	keybindActions[keyBox] = toggleAction

	row.MouseEnter:Connect(function()
		rowGrad.Color = gold and C.cardGradGoldHover or CARD_GRAD_HOVER
		playShine()
	end)
	row.MouseLeave:Connect(function()
		rowGrad.Color = gold and C.cardGradGold or CARD_GRAD
		tween(scale, 0.1, { Scale = 1 })
	end)
	row.MouseButton1Down:Connect(function()
		tween(scale, 0.07, { Scale = 0.975 })
	end)
	row.MouseButton1Up:Connect(function()
		tween(scale, 0.12, { Scale = 1 })
	end)

	local function setState(on, runCallback)
		if toggled == on then return end
		toggled = on
		setVisual(toggled)
		if runCallback ~= false and callback then
			pcall(callback, toggled)
		end
	end

	-- toggles do painel (fora da aba Dev e fora dos "uma vez so") entram no "Resetar tudo"
	if not isOneTime and not gold then
		C.toggleResets[#C.toggleResets + 1] = function()
			if toggled then setState(false, true) end
		end
	end

	return function() return toggled end, row, setState
end

-- slider: arrasta ou clica na barra
local activeSlider = nil
local function releaseSlider()
	if activeSlider and activeSlider.scroll then
		pcall(function() activeSlider.scroll.ScrollingEnabled = true end)
	end
	activeSlider = nil
end
track(UIS.InputChanged:Connect(function(input)
	local s = activeSlider
	if not s then return end
	local sameTouch = s.input == input
	local mouseDrag = s.input.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseMovement
	if sameTouch or mouseDrag then
		local pos = input.Position
		if pos and s.frame.AbsolutePosition and s.frame.AbsoluteSize then
			local rel = (pos.X - s.frame.AbsolutePosition.X) / math.max(1, s.frame.AbsoluteSize.X)
			s.apply(s.min + (s.max - s.min) * math.clamp(rel, 0, 1), true)
		end
	end
end))
track(UIS.InputEnded:Connect(function(input)
	local s = activeSlider
	if s and input == s.input then releaseSlider() end
end))

local function createSliderToggle(text, parent, min, max, default, opts)
	opts = opts or {}

	local row = Instance.new("Frame", parent)
	row.Name = "SliderToggleRow"
	row.Size = UDim2.new(1, -4, 0, 86)
	row.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	row.BackgroundTransparency = 0.05
	row.BorderSizePixel = 0
	corner(row, 14)
	local rowStroke = stroke(row, C.stroke, 1, 0.45)
	local rowGrad = Instance.new("UIGradient", row)
	rowGrad.Rotation = 0
	rowGrad.Color = CARD_GRAD

	local cardIcon = icon(row, opts.icon or "play", 20, C.accent)
	cardIcon.Position = UDim2.new(0, 16, 0, 14)

	local label = Instance.new("TextLabel", row)
	label.Name = "Label"
	label.Text = text
	label.Font = Enum.Font.GothamBold
	label.TextSize = 15
	label.TextColor3 = C.text
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.BackgroundTransparency = 1
	label.Size = UDim2.new(1, -130, 0, 22)
	label.Position = UDim2.new(0, 48, 0, 10)

	local playShine = textShine(label, row)
	local pulseOn, pulseOff = textPulse(label)

	local sw = createSwitch(row, UDim2.new(1, -60, 0, 14), true)
	local switch = sw.frame

	local keyBox = createKeybindBox(row, 15)

	local trackFrame = Instance.new("Frame", row)
	trackFrame.Name = "SliderTrack"
	trackFrame.Active = true
	trackFrame.Size = UDim2.new(1, -154, 0, 8)
	trackFrame.Position = UDim2.new(0, 48, 0, 56)
	trackFrame.BackgroundColor3 = C.track
	trackFrame.BorderSizePixel = 0
	corner(trackFrame, 4)

	local fill = Instance.new("Frame", trackFrame)
	fill.Name = "Fill"
	fill.Size = UDim2.new(0, 0, 1, 0)
	fill.BackgroundColor3 = C.accent
	fill.BorderSizePixel = 0
	corner(fill, 4)

	local knob = Instance.new("Frame", trackFrame)
	knob.Name = "Knob"
	knob.Size = UDim2.new(0, 16, 0, 16)
	knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	knob.BorderSizePixel = 0
	corner(knob, 8)

	-- stepper: − valor +
	local stepper = Instance.new("Frame", row)
	stepper.Name = "Stepper"
	stepper.Size = UDim2.new(0, 88, 0, 28)
	stepper.Position = UDim2.new(1, -100, 0, 46)
	stepper.BackgroundColor3 = Color3.fromRGB(16, 12, 13)
	stepper.BorderSizePixel = 0
	corner(stepper, 9)
	stroke(stepper, C.stroke, 1, 0.55)

	local minus = Instance.new("TextButton", stepper)
	minus.Name = "Minus"
	minus.Text = "−"
	minus.Font = Enum.Font.GothamBold
	minus.TextSize = 17
	minus.TextColor3 = C.text
	minus.BackgroundTransparency = 1
	minus.AutoButtonColor = false
	minus.Size = UDim2.new(0, 26, 1, 0)
	minus.Position = UDim2.new(0, 0, 0, 0)

	local valueLabel = Instance.new("TextBox", stepper)
	valueLabel.Name = "Value"
	valueLabel.Font = Enum.Font.GothamBold
	valueLabel.TextSize = 13
	valueLabel.TextColor3 = C.text
	valueLabel.BackgroundTransparency = 1
	valueLabel.BorderSizePixel = 0
	valueLabel.TextXAlignment = Enum.TextXAlignment.Center
	valueLabel.ClearTextOnFocus = true
	valueLabel.Size = UDim2.new(0, 32, 1, 0)
	valueLabel.Position = UDim2.new(0, 28, 0, 0)

	local plus = Instance.new("TextButton", stepper)
	plus.Name = "Plus"
	plus.Text = "+"
	plus.Font = Enum.Font.GothamBold
	plus.TextSize = 17
	plus.TextColor3 = C.text
	plus.BackgroundTransparency = 1
	plus.AutoButtonColor = false
	plus.Size = UDim2.new(0, 26, 1, 0)
	plus.Position = UDim2.new(0, 62, 0, 0)

	local toggled = false
	local value = default

	local function applyValue(v, fire)
		if type(v) ~= "number" or v ~= v then v = value end -- recusa "nan"
		v = math.floor(math.clamp(v, min, max) + 0.5)
		value = v
		local alpha = (v - min) / (max - min)
		fill.Size = UDim2.new(alpha, 0, 1, 0)
		knob.Position = UDim2.new(alpha, -8, 0.5, -8)
		valueLabel.Text = tostring(v)
		if fire and opts.onValue then pcall(opts.onValue, v, toggled) end
	end
	applyValue(default, false)

	valueLabel.FocusLost:Connect(function()
		applyValue(tonumber(valueLabel.Text) or value, true)
	end)
	minus.MouseButton1Click:Connect(function()
		applyValue(value - 1, true)
	end)
	plus.MouseButton1Click:Connect(function()
		applyValue(value + 1, true)
	end)

	local function setSwitchVisual(on)
		sw.setVisual(on)
		tween(rowStroke, 0.18, { Color = on and C.accent or C.stroke, Transparency = on and 0.25 or 0.45 })
		if on then pulseOn() else pulseOff() end
	end

	local function toggleAction()
		toggled = not toggled
		setSwitchVisual(toggled)
		if opts.onToggle then
			local ok, err = pcall(opts.onToggle, toggled)
			if not ok then
				warn("[CRK] Erro no toggle '" .. text .. "': " .. tostring(err))
				toggled = not toggled
				setSwitchVisual(toggled)
				return
			end
		end
		if toggled and opts.onValue then
			pcall(opts.onValue, value, toggled)
		end
	end

	switch.MouseButton1Click:Connect(toggleAction)
	keybindActions[keyBox] = toggleAction
	if not C.isGoldParent(parent) then
		C.toggleResets[#C.toggleResets + 1] = function()
			if toggled then toggleAction() end
		end
	end
	row.MouseEnter:Connect(function()
		rowGrad.Color = CARD_GRAD_HOVER
		playShine()
	end)
	row.MouseLeave:Connect(function()
		rowGrad.Color = CARD_GRAD
	end)
	descOnTap(row, opts.desc)

	trackFrame.InputBegan:Connect(function(input)
		if activeSlider then return end
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			local scroll = nil
			pcall(function() scroll = row:FindFirstAncestorOfClass("ScrollingFrame") end)
			if scroll then pcall(function() scroll.ScrollingEnabled = false end) end
			activeSlider = { input = input, frame = trackFrame, apply = applyValue, min = min, max = max, scroll = scroll }
			local pos = input.Position
			if pos and trackFrame.AbsolutePosition and trackFrame.AbsoluteSize then
				local rel = (pos.X - trackFrame.AbsolutePosition.X) / math.max(1, trackFrame.AbsoluteSize.X)
				applyValue(min + (max - min) * math.clamp(rel, 0, 1), true)
			end
		end
	end)

	return {
		enabled = function() return toggled end,
		value = function() return value end,
		row = row,
	}
end

local function createActionButton(text, parent, callback, danger, iconKey, desc, holdLegend)
	local gold = C.isGoldParent(parent)
	local row = Instance.new("TextButton", parent)
	row.Name = "ActionRow"
	row.Size = UDim2.new(1, -4, 0, 54)
	row.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	row.BackgroundTransparency = 0.05
	row.AutoButtonColor = false
	row.Text = ""
	row.ClipsDescendants = false
	corner(row, 14)
	stroke(row, danger and C.accent or (gold and C.goldDark or C.stroke), 1, 0.5)
	local rowGrad = Instance.new("UIGradient", row)
	rowGrad.Rotation = 0
	rowGrad.Color = gold and C.cardGradGold or CARD_GRAD

	local scale = Instance.new("UIScale", row)
	scale.Scale = 1

	local cardIcon = icon(row, iconKey or (danger and "power" or "play"), 20, (danger and C.accent) or (gold and Color3.fromRGB(255, 255, 255) or C.accent))
	if gold and not danger then
		local iconGrad = Instance.new("UIGradient", cardIcon)
		iconGrad.Color = C.prismaGrad
		slideGradient(iconGrad, 3.6)
	end
	cardIcon.Position = UDim2.new(0, 16, 0.5, -10)

	local label = Instance.new("TextLabel", row)
	label.Name = "Label"
	label.Text = text
	label.Font = Enum.Font.GothamBold
	label.TextSize = 15
	label.TextColor3 = danger and Color3.fromRGB(255, 190, 195) or C.text
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.BackgroundTransparency = 1
	label.Size = UDim2.new(1, -70, 1, 0)
	label.Position = UDim2.new(0, 48, 0, 0)

	if gold then
		label.TextColor3 = Color3.fromRGB(255, 255, 255)
		local labelGrad = Instance.new("UIGradient", label)
		labelGrad.Color = C.prismaGrad
		slideGradient(labelGrad, 3.0)
	end

	local playShine = textShine(label, row, gold and C.goldSoft or nil, gold == true)

	local skipClick = false
	row.MouseButton1Click:Connect(function()
		if skipClick then
			skipClick = false
			return
		end
		if callback then
			local ok, err = pcall(callback)
			if not ok then warn("[CRK] Erro em '" .. text .. "': " .. tostring(err)) end
		end
	end)
	row.MouseButton1Down:Connect(function() tween(scale, 0.07, { Scale = 0.975 }) end)
	row.MouseButton1Up:Connect(function() tween(scale, 0.12, { Scale = 1 }) end)
	row.MouseEnter:Connect(function()
		rowGrad.Color = gold and C.cardGradGoldHover or CARD_GRAD_HOVER
		playShine()
	end)
	row.MouseLeave:Connect(function() rowGrad.Color = gold and C.cardGradGold or CARD_GRAD end)

	if holdLegend then
		-- segurar (0,4 s) abre/fecha a legenda; tocar continua executando a acao
		local toggleDesc = descHold(row, desc)
		local holdSeq = 0
		local function cancelHold() holdSeq = holdSeq + 1 end
		row.MouseButton1Down:Connect(function()
			skipClick = false
			holdSeq = holdSeq + 1
			local mine = holdSeq
			task.delay(0.4, function()
				if row.Parent == nil or holdSeq ~= mine then return end
				skipClick = true
				toggleDesc()
			end)
		end)
		row.MouseButton1Up:Connect(cancelHold)
		row.MouseLeave:Connect(cancelHold)
	else
		descOnHover(row, desc)
	end

	return row
end

local function createSectionLabel(text, parent, iconKey)
	local gold = C.isGoldParent(parent)
	local wrap = Instance.new("Frame", parent)
	wrap.Name = "SectionLabel"
	wrap.Size = UDim2.new(1, -4, 0, 22)
	wrap.BackgroundTransparency = 1

	local ic = icon(wrap, iconKey or "zap", 14, gold and C.gold or C.accent)
	ic.Position = UDim2.new(0, 2, 0, 4)

	local lbl = Instance.new("TextLabel", wrap)
	lbl.Name = "Text"
	lbl.Text = text
	lbl.Font = Enum.Font.GothamBold
	lbl.TextSize = 12
	lbl.TextColor3 = C.text
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.TextYAlignment = Enum.TextYAlignment.Center
	lbl.BackgroundTransparency = 1
	lbl.AutomaticSize = Enum.AutomaticSize.X
	lbl.Size = UDim2.new(0, 0, 1, 0)
	lbl.Position = UDim2.new(0, 24, 0, 0)

	local line = Instance.new("Frame", wrap)
	line.Name = "Line"
	line.BackgroundColor3 = gold and C.gold or C.accent
	line.BorderSizePixel = 0
	local grad = Instance.new("UIGradient", line)
	grad.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.1),
		NumberSequenceKeypoint.new(1, 1),
	})
	local function layoutLine()
		local startX = 24 + lbl.AbsoluteSize.X + 10
		line.Position = UDim2.new(0, startX, 0.5, -1)
		line.Size = UDim2.new(1, -startX, 0, 2)
	end
	lbl:GetPropertyChangedSignal("AbsoluteSize"):Connect(layoutLine)
	task.defer(layoutLine)

	return wrap
end

--// ABAS (sidebar vertical)
local tabs = {}
local currentTab = nil
local switchTab

-- gradientes da aba ativa: vermelho (tema normal) e dourado (tema da aba Dev)
local TAB_GRAD_RED = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(247, 0, 25)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(111, 1, 16)),
})
local TAB_GRAD_GOLD = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(176, 120, 20)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(94, 62, 10)),
})

local function createTab(id, label, subtitle, index, iconKey)
	local btn = Instance.new("TextButton", NavHolder)
	btn.Name = "Nav_" .. id
	btn.LayoutOrder = index
	btn.Size = UDim2.new(1, 0, 0, 40)
	btn.BackgroundColor3 = C.accent
	btn.BackgroundTransparency = 1
	btn.AutoButtonColor = false
	btn.Text = ""
	corner(btn, 12)

	local grad = Instance.new("UIGradient", btn)
	grad.Color = TAB_GRAD_RED
	grad.Rotation = 0

	local btnStroke = Instance.new("UIStroke", btn)
	btnStroke.Color = Color3.fromRGB(255, 130, 140)
	btnStroke.Thickness = 1
	btnStroke.Transparency = 1
	btnStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

	local scale = Instance.new("UIScale", btn)
	scale.Scale = 1

	local ic = icon(btn, iconKey or "play", 18, C.muted)
	ic.Position = UDim2.new(0, 12, 0.5, -9)

	local lbl = Instance.new("TextLabel", btn)
	lbl.Name = "Label"
	lbl.Text = label
	lbl.Font = Enum.Font.GothamBold
	lbl.TextSize = 13
	lbl.TextColor3 = C.muted
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.BackgroundTransparency = 1
	lbl.Size = UDim2.new(1, -50, 1, 0)
	lbl.Position = UDim2.new(0, 40, 0, 0)

	local cont = Instance.new("ScrollingFrame", Content)
	cont.Name = "Container_" .. id
	cont.Size = UDim2.new(1, 0, 1, -68)
	cont.Position = UDim2.new(0, 0, 0, 68)
	cont.BackgroundTransparency = 1
	cont.BorderSizePixel = 0
	cont.ScrollBarThickness = 2
	cont.ScrollBarImageColor3 = C.accent
	cont.Visible = false
	pcall(function() cont.AutomaticCanvasSize = Enum.AutomaticSize.Y end)
	local layout = Instance.new("UIListLayout", cont)
	layout.Padding = UDim.new(0, 8)
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	local pad = Instance.new("UIPadding", cont)
	pad.PaddingLeft = UDim.new(0, 16)
	pad.PaddingRight = UDim.new(0, 16)
	pad.PaddingTop = UDim.new(0, 6)
	pad.PaddingBottom = UDim.new(0, 10)

	btn.MouseButton1Click:Connect(function()
		switchTab(id)
	end)
	btn.MouseEnter:Connect(function()
		if currentTab ~= id then
			tween(btn, 0.12, { BackgroundTransparency = 0.82 })
			tween(lbl, 0.12, { TextColor3 = C.text })
			tween(ic, 0.12, { ImageColor3 = C.text })
		end
	end)
	btn.MouseLeave:Connect(function()
		if currentTab ~= id then
			tween(btn, 0.12, { BackgroundTransparency = 1 })
			tween(lbl, 0.12, { TextColor3 = C.muted })
			tween(ic, 0.12, { ImageColor3 = C.muted })
		end
	end)
	btn.MouseButton1Down:Connect(function() tween(scale, 0.07, { Scale = 0.97 }) end)
	btn.MouseButton1Up:Connect(function() tween(scale, 0.12, { Scale = 1 }) end)

	tabs[id] = {
		button = btn,
		container = cont,
		label = lbl,
		icon = ic,
		stroke = btnStroke,
		gradient = grad,
		labelText = label,
		subtitle = subtitle,
		iconKey = iconKey,
	}
	return cont
end

switchTab = function(id)
	if not tabs[id] then return end
	if currentTab == id then return end -- tocar na aba ja aberta nao reinicia a cascata
	currentTab = id
	for k, t in pairs(tabs) do
		t.container.Visible = (k == id)
		if k == id then
			t.container.Position = UDim2.new(0, 0, 0, 76)
			tween(t.container, 0.18, { Position = UDim2.new(0, 0, 0, 68) })
			tween(t.button, 0.16, { BackgroundTransparency = 0 })
			tween(t.label, 0.16, { TextColor3 = Color3.fromRGB(255, 255, 255) })
			tween(t.icon, 0.16, { ImageColor3 = Color3.fromRGB(255, 255, 255) })
			tween(t.stroke, 0.16, { Transparency = 0.2 })
		else
			tween(t.button, 0.16, { BackgroundTransparency = 1 })
			tween(t.label, 0.16, { TextColor3 = C.muted })
			tween(t.icon, 0.16, { ImageColor3 = C.muted })
			tween(t.stroke, 0.16, { Transparency = 1 })
		end
	end
	-- tema dourado enquanto a aba Dev esta aberta (volta ao vermelho nas outras)
	local gold = (id == "dev")
	for k, t in pairs(tabs) do
		t.gradient.Color = (k == id and gold) and TAB_GRAD_GOLD or TAB_GRAD_RED
		t.stroke.Color = (k == id and gold) and Color3.fromRGB(255, 214, 130) or Color3.fromRGB(255, 130, 140)
	end
	pageGrad.Color = gold and C.prismaGrad or SLIDE_GRAD
	PageTitle.Text = tabs[id].labelText
	PageSub.Text = tabs[id].subtitle or ""
	if gold then
		-- aba Dev: icone da coroa e titulo em cor prismatica
		applyIcon(PageIcon, tabs[id].iconKey or "zap", Color3.fromRGB(255, 255, 255))
		if C.pageIconGrad then C.pageIconGrad.Enabled = true end
	else
		applyIcon(PageIcon, tabs[id].iconKey or "zap", C.accent)
		if C.pageIconGrad then C.pageIconGrad.Enabled = false end
	end
	-- titulo desliza para dentro e os cards entram em cascata (so visual)
	PageTitle.TextTransparency = 1
	PageTitle.Position = UDim2.new(0, 42, 0, 8)
	tween(PageTitle, 0.22, { TextTransparency = 0, Position = UDim2.new(0, 52, 0, 8) })
	PageSub.TextTransparency = 1
	tween(PageSub, 0.25, { TextTransparency = 0 })
	cascadeTexts(tabs[id].container)
end
--// LÓGICA ANTI LAG ULTRA (reversível: guarda tudo e restaura ao desligar)
local antiLag = {
	active = false,
	gen = 0,
	parts = {},
	decals = {},
	effects = {},
	skies = {},
	hadGlobalShadows = true,
	qualityLevel = nil,
}

local function handleAntiLag(state)
	if state then
		if antiLag.active then return end
		antiLag.active = true

		antiLag.hadGlobalShadows = Lighting.GlobalShadows
		Lighting.GlobalShadows = false

		local okQ, q = pcall(function() return settings().Rendering.QualityLevel end)
		if okQ and q then
			antiLag.qualityLevel = q
			pcall(function() settings().Rendering.QualityLevel = 1 end)
		end

		-- varredura em lotes (400 por passo): nao trava o quadro em mapa cheio
		antiLag.gen = antiLag.gen + 1
		local gen = antiLag.gen
		task.spawn(function()
			local list = Workspace:GetDescendants()
			local i = 1
			while i <= #list do
				if not antiLag.active or antiLag.gen ~= gen then return end
				local last = math.min(i + 399, #list)
				for k = i, last do
					local v = list[k]
					if v.Parent ~= nil then
						if v:IsA("BasePart") then
							if antiLag.parts[v] == nil then
								antiLag.parts[v] = { v.Material, v.Reflectance }
							end
							v.Material = Enum.Material.SmoothPlastic
							v.Reflectance = 0
						elseif v:IsA("Decal") or v:IsA("Texture") then
							if antiLag.decals[v] == nil then
								antiLag.decals[v] = v.Transparency
							end
							v.Transparency = 1
						end
					end
				end
				i = last + 1
				if i <= #list then task.wait() end
			end
		end)

		for _, v in ipairs(Lighting:GetChildren()) do
			if v:IsA("Sky") then
				antiLag.skies[v] = true
				v.Parent = nil
			elseif v:IsA("Atmosphere") then
				antiLag.effects[v] = { density = v.Density }
				v.Density = 0
			elseif v:IsA("BlurEffect") or v:IsA("BloomEffect") or v:IsA("SunRaysEffect")
				or v:IsA("ColorCorrectionEffect") or v:IsA("DepthOfFieldEffect") then
				antiLag.effects[v] = { enabled = v.Enabled }
				v.Enabled = false
			end
		end
	else
		if not antiLag.active then return end
		antiLag.active = false
		antiLag.gen = antiLag.gen + 1 -- cancela a varredura em lotes que ainda estiver rodando

		for part, props in pairs(antiLag.parts) do
			if part and part.Parent then
				part.Material = props[1]
				part.Reflectance = props[2]
			end
		end
		antiLag.parts = {}

		for decal, tr in pairs(antiLag.decals) do
			if decal and decal.Parent then decal.Transparency = tr end
		end
		antiLag.decals = {}

		for effect, data in pairs(antiLag.effects) do
			if effect and effect.Parent then
				if effect:IsA("Atmosphere") then
					effect.Density = data.density
				else
					effect.Enabled = data.enabled
				end
			end
		end
		antiLag.effects = {}

		for sky in pairs(antiLag.skies) do
			if sky then sky.Parent = Lighting end
		end
		antiLag.skies = {}

		Lighting.GlobalShadows = antiLag.hadGlobalShadows
		if antiLag.qualityLevel then
			pcall(function() settings().Rendering.QualityLevel = antiLag.qualityLevel end)
		end
	end
end

--// X-RAY / WALLS (só visual: usa LocalTransparencyModifier, não mexe em colisão)
local xrayOriginals = {}
local xrayConn = nil
local xrayGen = 0

local function applyXRayToPart(part)
	if part.Transparency >= 1 then return end
	if xrayOriginals[part] == nil then
		xrayOriginals[part] = part.LocalTransparencyModifier
	end
	part.LocalTransparencyModifier = 0.7
end

local function setXRay(state)
	xrayGen = xrayGen + 1
	local gen = xrayGen
	if state then
		xrayConn = Workspace.DescendantAdded:Connect(function(v)
			if v:IsA("BasePart") then
				local char2 = LocalPlayer.Character
				if char2 and v:IsDescendantOf(char2) then return end
				pcall(applyXRayToPart, v)
			end
		end)
		-- varredura em lotes (400 por passo): nao trava o quadro em mapa cheio
		task.spawn(function()
			local list = Workspace:GetDescendants()
			local i = 1
			while i <= #list do
				if xrayGen ~= gen then return end
				local char = LocalPlayer.Character
				local last = math.min(i + 399, #list)
				for k = i, last do
					local v = list[k]
					if v.Parent ~= nil and v:IsA("BasePart") and (not char or not v:IsDescendantOf(char)) then
						pcall(applyXRayToPart, v)
					end
				end
				i = last + 1
				if i <= #list then task.wait() end
			end
		end)
	else
		if xrayConn then
			xrayConn:Disconnect()
			xrayConn = nil
		end
		for part, old in pairs(xrayOriginals) do
			if part and part.Parent then
				pcall(function() part.LocalTransparencyModifier = old end)
			end
		end
		table.clear(xrayOriginals)
	end
end

-- poda: anti-lag e X-Ray guardam pecas ate desligar; de 5 em 5 s tira das tabelas o que ja foi destruido
track(RunService.Heartbeat:Connect(function(dt)
	miscTimers.pruneAt = miscTimers.pruneAt + dt
	if miscTimers.pruneAt < 5 then return end
	miscTimers.pruneAt = 0
	for part in pairs(antiLag.parts) do
		if not part.Parent then antiLag.parts[part] = nil end
	end
	for decal in pairs(antiLag.decals) do
		if not decal.Parent then antiLag.decals[decal] = nil end
	end
	for part in pairs(xrayOriginals) do
		if not part.Parent then xrayOriginals[part] = nil end
	end
end))

--// REVEAL ANOMAL (aba FARM) - liga/desliga
-- A lógica é a do script original, mas dentro de uma sessão que pode ser
-- desligada: ao desativar, todas as conexões são cortadas e os highlights somem.
local REVEAL_KNOWN_ACTIONS = {
	Tongue = true, Wave = true, Exploded = true,
	SixLegs = true, Broken = true, Negative = true,
}
local revealSession = nil

-- se o painel for reexecutado, derruba uma sessão antiga que tenha ficado viva
if getgenv then
	local ok, g = pcall(getgenv)
	if ok and type(g) == "table" and type(g.__CRK_REVEAL_ANOMAL_STOP) == "function" then
		pcall(g.__CRK_REVEAL_ANOMAL_STOP)
	end
end

local function stopRevealAnomal()
	local session = revealSession
	revealSession = nil
	if session then
		local ok, err = pcall(session.stop)
		if not ok then warn("[CRK] Erro ao parar Reveal Anomaly: " .. tostring(err)) end
	end
end

local function startRevealAnomal(onFail)
	if revealSession then return end

	local session = {
		stopped = false,
		conns = {},
		listeners = {},
		marks = {},
		matches = {},
		night = nil,
	}

	local function clearMarks()
		for _, h in pairs(session.marks) do
			pcall(function()
				if h and h.Parent then h:Destroy() end
			end)
		end
		table.clear(session.marks)
		table.clear(session.matches)
	end

	local function dropListeners()
		for _, conns in pairs(session.listeners) do
			for _, conn in ipairs(conns) do
				pcall(function() conn:Disconnect() end)
			end
		end
		table.clear(session.listeners)
		for _, conn in ipairs(session.conns) do
			pcall(function() conn:Disconnect() end)
		end
		table.clear(session.conns)
	end

	local function stopSession()
		session.stopped = true
		dropListeners()
		clearMarks()
		if revealSession == session then
			revealSession = nil
		end
		local ok, g = pcall(function() return getgenv and getgenv() end)
		if ok and type(g) == "table" and g.__CRK_REVEAL_ANOMAL_STOP == stopSession then
			g.__CRK_REVEAL_ANOMAL_STOP = nil
		end
	end
	session.stop = stopSession
	revealSession = session

	local okG, g = pcall(function() return getgenv and getgenv() end)
	if okG and type(g) == "table" then
		g.__CRK_REVEAL_ANOMAL_STOP = stopSession
	end

	task.spawn(function()
		local ok, err = pcall(function()
			-- tempo limite curto em cada espera: em jogo sem os objetos do modo, desiste em vez de esperar para sempre
			local state = game:GetService("ReplicatedStorage"):WaitForChild("GameState", 2)
			local agents = workspace:WaitForChild("DeerAgents", 1)
			local visuals = workspace:WaitForChild("DeerVisuals", 1)
			if session.stopped then return end
			if not (state and agents and visuals) then
				error("este jogo não tem os objetos do modo (GameState / DeerAgents / DeerVisuals)")
			end
			local run = game:GetService("RunService")

			local function active()
				if session.stopped then return false end
				local current = state:GetAttribute("Night")
				if state:GetAttribute("Phase") ~= "Night" or state:GetAttribute("NightOver") then
					if session.night ~= nil then clearMarks() end
					session.night = nil
					return false
				end
				if current ~= session.night then
					clearMarks()
					session.night = current
				end
				return session.night ~= nil
			end

			local function record(id, clue)
				if not id or session.matches[id] then return end
				session.matches[id] = clue
				print(("[Deer] Night %s | Deer%s | %s | Storm=%s"):format(
					tostring(session.night), tostring(id), clue, tostring(state:GetAttribute("Storm"))
				))
			end

			local function observe(agent)
				if not active() then return end
				local action = agent:GetAttribute("Action")
				if type(action) ~= "string" or action == "" or action == "SkyGaze" then
					return
				end
				local clue = REVEAL_KNOWN_ACTIONS[action] and action or ("Unrecognized: " .. action)
				record(agent:GetAttribute("Id"), clue)
			end

			local function watch(agent)
				if session.listeners[agent] or not agent:IsA("BasePart") then return end
				local conns = {
					agent:GetAttributeChangedSignal("Action"):Connect(function() observe(agent) end),
					agent:GetAttributeChangedSignal("Id"):Connect(function() observe(agent) end),
				}
				if session.stopped then
					for _, conn in ipairs(conns) do conn:Disconnect() end
					return
				end
				session.listeners[agent] = conns
				observe(agent)
			end

			table.insert(session.conns, agents.ChildAdded:Connect(watch))
			table.insert(session.conns, agents.ChildRemoved:Connect(function(agent)
				for _, conn in ipairs(session.listeners[agent] or {}) do conn:Disconnect() end
				session.listeners[agent] = nil
				local id = agent:GetAttribute("Id")
				if id then session.matches[id] = nil end
			end))

			for _, agent in ipairs(agents:GetChildren()) do watch(agent) end

			table.insert(session.conns, run.Heartbeat:Connect(function()
				if not active() then return end
				for agent in pairs(session.listeners) do observe(agent) end

				local visible = {}
				for _, model in ipairs(visuals:GetChildren()) do
					if model:IsA("Model") then
						local id = model:GetAttribute("AgentId")
						if id and session.matches[id] then
							visible[model] = true
							if not session.marks[model] or session.marks[model].Parent ~= model then
								local h = Instance.new("Highlight")
								h.Name = "MadiumAnomalyHighlight"
								h.Adornee = model
								h.FillColor = Color3.fromRGB(255, 65, 15)
								h.OutlineColor = Color3.fromRGB(255, 235, 30)
								h.FillTransparency = 0.48
								h.OutlineTransparency = 0
								h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
								h.Parent = model
								session.marks[model] = h
							end
						end
					end
				end

				for model, h in pairs(session.marks) do
					if not visible[model] then
						h:Destroy()
						session.marks[model] = nil
					end
				end
			end))

			print("[Deer] Watching across rounds")
		end)
		if not ok then
			warn("[CRK] Erro no Reveal Anomaly: " .. tostring(err))
			stopRevealAnomal()
			if onFail then pcall(onFail, tostring(err)) end
		elseif not session.stopped then
			notify("Reveal Anomaly", "Ativado: destacando Deers anômalos", C.green)
		end
	end)
end

--// DEFAULTS DO JOGO
-- Os valores originais sao lidos na hora em que a funcao e ligada (nunca na carga do script,
-- para o login nao ficar esperando o personagem nascer).
local speedJump = { speedActive = false, jumpActive = false, speedCaptured = false, jumpCaptured = false }

local function getHum()
	local char = LocalPlayer.Character
	if not char then return nil, nil end
	return char:FindFirstChildOfClass("Humanoid"), char
end

local function captureSpeedDefault()
	local hum = getHum()
	if hum then
		gameDefaultSpeed = hum.WalkSpeed
		speedJump.speedCaptured = true
	end
end

local function captureJumpDefault()
	local hum = getHum()
	if hum then
		if hum.UseJumpPower then
			gameDefaultJump = hum.JumpPower
		else
			gameDefaultJump = hum.JumpHeight
		end
		speedJump.jumpCaptured = true
	end
end

local function restoreSpeed()
	if not (speedJump.speedActive and speedJump.speedCaptured) then return end
	local hum = getHum()
	if hum then hum.WalkSpeed = gameDefaultSpeed end
end

local function restoreJump()
	if not (speedJump.jumpActive and speedJump.jumpCaptured) then return end
	local hum = getHum()
	if hum then
		if hum.UseJumpPower then
			hum.JumpPower = gameDefaultJump
		else
			hum.JumpHeight = gameDefaultJump
		end
	end
end

-- mantem os valores originais frescos quando o personagem nasce
track(LocalPlayer.CharacterAdded:Connect(function()
	task.delay(0.5, function()
		if not speedJump.speedActive then captureSpeedDefault() end
		if not speedJump.jumpActive then captureJumpDefault() end
	end)
end))

-- o slider trabalha em "JumpPower"; se o jogo usa JumpHeight, converte (h = v² / (2g))
local function applyJumpValue(v)
	local hum = getHum()
	if not hum then return end
	if hum.UseJumpPower then
		hum.JumpPower = v
	else
		local g = Workspace.Gravity
		if not g or g <= 0 then g = 196.2 end
		hum.JumpHeight = (v * v) / (2 * g)
	end
end

--// HUD DE FPS
local FpsHUD = Instance.new("Frame", ScreenGui)
FpsHUD.Name = "FpsHUD"
FpsHUD.Size = UDim2.new(0, 210, 0, 34)
FpsHUD.Position = UDim2.new(0, 16, 1, -50)
FpsHUD.BackgroundColor3 = C.card
FpsHUD.BackgroundTransparency = 0.1
FpsHUD.BorderSizePixel = 0
FpsHUD.Visible = false
corner(FpsHUD, 10)
stroke(FpsHUD, C.stroke, 1, 0.55)

local FPSLabel = Instance.new("TextLabel", FpsHUD)
FPSLabel.Size = UDim2.new(1, 0, 1, 0)
FPSLabel.BackgroundTransparency = 1
FPSLabel.TextColor3 = C.text
FPSLabel.Font = Enum.Font.GothamBold
FPSLabel.TextSize = 14
FPSLabel.Text = "FPS: 0"

local lastTime = tick()
local framesCount = 0
track(RunService.RenderStepped:Connect(function()
	framesCount = framesCount + 1
	local now = tick()
	if now - lastTime >= 1 then
		local ping = 0
		local okP, p = pcall(function()
			return stats().Network.ServerStatsItem["Data Ping"]:GetValue()
		end)
		if okP and type(p) == "number" then
			ping = math.floor(p + 0.5)
		end
		-- placar ao vivo no cartao da sidebar (sempre ligado)
		if StatusOnline then
			StatusOnline.Text = "FPS " .. framesCount .. "  ·  " .. ping .. " ms"
		end
		if FpsHUD.Visible then
			FPSLabel.Text = "FPS: " .. framesCount .. "   ·   Ping: " .. ping .. " ms"
		end
		framesCount = 0
		lastTime = now
	end
end))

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

-- barra de carregamento do login (mini carregamento antes de entrar)
local LoginBar = Instance.new("Frame", LoginCard)
LoginBar.Name = "LoadingBar"
LoginBar.Size = UDim2.new(0, 300, 0, 4)
LoginBar.Position = UDim2.new(0.5, -150, 0, 284)
LoginBar.BackgroundColor3 = C.track
LoginBar.BorderSizePixel = 0
LoginBar.Visible = false
corner(LoginBar, 2)
local LoginFill = Instance.new("Frame", LoginBar)
LoginFill.Name = "Fill"
LoginFill.Size = UDim2.new(0, 0, 1, 0)
LoginFill.BorderSizePixel = 0
LoginFill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
corner(LoginFill, 2)
local loginFillGrad = Instance.new("UIGradient", LoginFill)
loginFillGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 24, 48)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 120, 190)),
})

-- mensagens decorativas do carregamento (uma por segundo, ~3 s no total)
local LOAD_MSGS = {
	"Carregando scripts…",
	"Montando a interface…",
	"Quase pronto…",
}
local LoginMsg = Instance.new("TextLabel", LoginCard)
LoginMsg.Name = "LoadingMsg"
LoginMsg.Size = UDim2.new(0, 300, 0, 16)
LoginMsg.Position = UDim2.new(0.5, -150, 0, 294)
LoginMsg.BackgroundTransparency = 1
LoginMsg.Font = Enum.Font.GothamBold
LoginMsg.TextSize = 12
LoginMsg.TextColor3 = Color3.fromRGB(255, 255, 255)
LoginMsg.Text = ""
LoginMsg.Visible = false
local loginMsgGrad = Instance.new("UIGradient", LoginMsg)
loginMsgGrad.Rotation = 0
loginMsgGrad.Color = SLIDE_GRAD
slideGradient(loginMsgGrad, 2.0)

-- tela de boas-vindas antes de abrir o painel (mesmo tema: escuro/vermelho, borda e titulo em gradiente)
local Welcome = Instance.new("Frame", ScreenGui)
Welcome.Name = "WelcomeFrame"
Welcome.Size = UDim2.new(0, 420, 0, 250)
Welcome.Position = UDim2.new(0.5, -210, 0.5, -125)
Welcome.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Welcome.BorderSizePixel = 0
Welcome.ZIndex = 40
Welcome.Visible = false
Welcome.Active = true
corner(Welcome, 20)
local welcomeBg = Instance.new("UIGradient", Welcome)
welcomeBg.Rotation = 20
welcomeBg.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(46, 5, 14)),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(8, 5, 8)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(34, 3, 12)),
})
local welcomeStroke = stroke(Welcome, Color3.fromRGB(255, 255, 255), 1.5, 0.02)
local welcomeStrokeGrad = Instance.new("UIGradient", welcomeStroke)
welcomeStrokeGrad.Rotation = 45
welcomeStrokeGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 24, 48)),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 120, 190)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 24, 48)),
})
local WelcomeScale = Instance.new("UIScale", Welcome)
WelcomeScale.Scale = 1

local welcomeRing = Instance.new("Frame", Welcome)
welcomeRing.Size = UDim2.new(0, 76, 0, 76)
welcomeRing.Position = UDim2.new(0.5, -38, 0, 26)
welcomeRing.BackgroundColor3 = C.accent
welcomeRing.BorderSizePixel = 0
Instance.new("UICorner", welcomeRing).CornerRadius = UDim.new(1, 0)
local welcomeRingGrad = Instance.new("UIGradient", welcomeRing)
welcomeRingGrad.Rotation = 45
welcomeRingGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 24, 48)),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 120, 190)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 24, 48)),
})
slideGradient(welcomeRingGrad, 3.2)

local welcomeAvatar = Instance.new("ImageLabel", Welcome)
welcomeAvatar.Size = UDim2.new(0, 68, 0, 68)
welcomeAvatar.Position = UDim2.new(0.5, -34, 0, 30)
welcomeAvatar.BackgroundColor3 = C.card
welcomeAvatar.BorderSizePixel = 0
welcomeAvatar.ScaleType = Enum.ScaleType.Fit
welcomeAvatar.Image = CONFIG.ICON_IMAGE
Instance.new("UICorner", welcomeAvatar).CornerRadius = UDim.new(1, 0)
task.spawn(function()
	local okT, th = pcall(function()
		return Players:GetUserThumbnailAsync(LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
	end)
	if okT and type(th) == "string" and th ~= "" and welcomeAvatar.Parent then
		welcomeAvatar.Image = th
	end
end)

local welcomeTitle = Instance.new("TextLabel", Welcome)
welcomeTitle.Text = "BEM-VINDO"
welcomeTitle.Font = Enum.Font.GothamBlack
welcomeTitle.TextSize = 34
welcomeTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
welcomeTitle.BackgroundTransparency = 1
welcomeTitle.Size = UDim2.new(1, 0, 0, 40)
welcomeTitle.Position = UDim2.new(0, 0, 0, 112)
pcall(function()
	welcomeTitle.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.ExtraBold, Enum.FontStyle.Italic)
end)
local welcomeTitleGrad = Instance.new("UIGradient", welcomeTitle)
welcomeTitleGrad.Rotation = 0
welcomeTitleGrad.Color = SLIDE_GRAD
slideGradient(welcomeTitleGrad, 2.4)

local welcomeName = Instance.new("TextLabel", Welcome)
welcomeName.Text = "Olá, " .. ((LocalPlayer.DisplayName ~= "" and LocalPlayer.DisplayName) or LocalPlayer.Name)
welcomeName.Font = Enum.Font.GothamBold
welcomeName.TextSize = 14
welcomeName.TextColor3 = Color3.fromRGB(255, 150, 190)
welcomeName.BackgroundTransparency = 1
welcomeName.Size = UDim2.new(1, 0, 0, 18)
welcomeName.Position = UDim2.new(0, 0, 0, 154)

local welcomeBrand = Instance.new("TextLabel", Welcome)
welcomeBrand.Text = "CRK PAINEL v3.1"
welcomeBrand.Font = Enum.Font.GothamBlack
welcomeBrand.TextSize = 11
welcomeBrand.TextColor3 = Color3.fromRGB(255, 255, 255)
welcomeBrand.BackgroundTransparency = 1
welcomeBrand.Size = UDim2.new(1, 0, 0, 14)
welcomeBrand.Position = UDim2.new(0, 0, 0, 212)
local welcomeBrandGrad = Instance.new("UIGradient", welcomeBrand)
welcomeBrandGrad.Rotation = 0
welcomeBrandGrad.Color = SLIDE_GRAD
slideGradient(welcomeBrandGrad, 3.4)

local welcomeSkip = false
Welcome.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		welcomeSkip = true
	end
end)

--// TRANSICOES: a tela fecha encolhendo pro centro com fade e a proxima abre do centro pra fora
local fadeBases = {}
local function collectFade(root)
	local list = {}
	for _, d in ipairs(root:GetDescendants()) do
		if d:IsA("GuiObject") then
			if d.Visible then
				if d.BackgroundTransparency < 1 then
					list[#list + 1] = { d, "BackgroundTransparency", d.BackgroundTransparency }
				end
				if (d:IsA("TextLabel") or d:IsA("TextButton") or d:IsA("TextBox")) and d.TextTransparency < 1 then
					list[#list + 1] = { d, "TextTransparency", d.TextTransparency }
				end
				if (d:IsA("ImageLabel") or d:IsA("ImageButton")) and d.ImageTransparency < 1 then
					list[#list + 1] = { d, "ImageTransparency", d.ImageTransparency }
				end
			end
		elseif d:IsA("UIStroke") then
			if d.Transparency < 1 then
				list[#list + 1] = { d, "Transparency", d.Transparency }
			end
		end
	end
	return list
end

local function fadeClose(root, duration)
	local list = collectFade(root)
	fadeBases[root] = list
	for _, f in ipairs(list) do
		if f[1].Parent then
			f[1][f[2]] = f[3]
			tween(f[1], duration, { [f[2]] = 1 })
		end
	end
end

local function fadeOpen(root, duration)
	local list = fadeBases[root]
	if not list then return end
	for _, f in ipairs(list) do
		if f[1].Parent then
			f[1][f[2]] = 1
			tween(f[1], duration, { [f[2]] = f[3] })
		end
	end
end

-- valores de repouso das telas que abrem do centro (antes de qualquer fade)
fadeBases[Welcome] = collectFade(Welcome)
fadeBases[MainFrame] = collectFade(MainFrame)

local entering = false

-- abre o painel (do centro pra fora, com fade, e o icone flutuante)
local function openPanel()
	panelUnlocked = true
	MainFrame.Visible = true
	local targetScale = fitWindow()
	winScale.Scale = targetScale * 0.86
	fadeOpen(MainFrame, 0.28)
	tween(winScale, 0.26, { Scale = targetScale })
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
end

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
	if entering then return end
	local now = os.clock()

	if now < lockedUntil then
		clearPassword()
		LoginStatus.Text = string.format("Aguarde %ds para tentar de novo.", math.ceil(lockedUntil - now))
		return
	end

	if sha256hex(PASSWORD_SALT .. passwordValue) == PASSWORD_HASH then
		entering = true
		loginAttempts = 0
		clearPassword()
		-- some a caixa e o botao da senha; o carregamento fica no meio do card
		LoginSub.Visible = false
		PasswordBox.Visible = false
		LoginButton.Visible = false
		LoginStatus.Position = UDim2.new(0.5, -150, 0, 195)
		LoginBar.Position = UDim2.new(0.5, -150, 0, 227)
		LoginMsg.Position = UDim2.new(0.5, -150, 0, 239)
		LoginStatus.TextColor3 = C.muted
		LoginStatus.Text = "Entrando..."
		LoginButtonLabel.Text = "Entrando..."
		LoginBar.Visible = true
		LoginMsg.Visible = true
		LoginFill.Size = UDim2.new(0, 0, 1, 0)
		tween(LoginFill, 3.0, { Size = UDim2.new(1, 0, 1, 0) })
		for _, msg in ipairs(LOAD_MSGS) do
			LoginMsg.Text = msg
			LoginMsg.TextTransparency = 1
			tween(LoginMsg, 0.2, { TextTransparency = 0 })
			task.wait(0.6)
			tween(LoginMsg, 0.2, { TextTransparency = 1 })
		end
		LoginMsg.Visible = false

		-- fecha a tela de login encolhendo pro centro
		fadeClose(LoginFrame, 0.28)
		tween(LoginScale, 0.3, { Scale = LoginScale.Scale * 0.82 })
		task.wait(0.32)
		LoginFrame.Visible = false

		-- boas-vindas abrem do centro pra fora (clique pula a espera)
		welcomeSkip = false
		Welcome.Visible = true
		WelcomeScale.Scale = 0.84
		fadeOpen(Welcome, 0.25)
		tween(WelcomeScale, 0.28, { Scale = 1 })
		local t0 = os.clock()
		while not welcomeSkip and os.clock() - t0 < 2.2 do
			task.wait(0.06)
		end
		fadeClose(Welcome, 0.25)
		tween(WelcomeScale, 0.28, { Scale = 0.8 })
		task.wait(0.3)
		Welcome.Visible = false

		openPanel()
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
	pcall(function() if C.ext and C.ext.stopAll then C.ext.stopAll() end end)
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
