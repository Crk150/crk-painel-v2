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

