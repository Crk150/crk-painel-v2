# CRK Painel V2

Painel de scripts para Roblox, com três abas (FARM / BUFFS / OUTROS). Versão atual: **9.9** — o mesmo número no título do arquivo e aqui; o rodapé da aba lateral traz o rótulo **CRK PAINEL v3.1**.

## Carregar

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/Crk150/crk-painel-v2/main/CRK%20Painel%20V2.lua"))()
```

## O que tem

- **Login** — senha guardada em hash SHA-256 com sal e bloqueio de 30 s depois de 5 tentativas erradas. Ao acertar, a caixa e o botão da senha somem e fica um carregamento de ~10 s centralizado (barra e mensagens decorativas); depois a tela de login fecha pro centro e abre a tela de boas-vindas (um clique pula a espera) antes do painel. Depois de entrar, **RightControl** abre e fecha o painel (útil quando o ícone flutuante está escondido).
- **FARM** — Infinity Yield e Reveal Anomaly (destaca os Deers anômalos).
- **BUFFS** — Speed Hack, Jump Power, Noclip, SpinBot (Anti-Aim), Player Aimbot e NPC Aimbot (Visível, Mira, distância, suavidade), X-Ray / Walls, ESP (Linha, Esqueleto, Caixa, Aura; alvo Players / NPCs / Ambos; cor por tipo) e círculo de FOV.
- **OUTROS** — Anti Lag Ultra, FPS e Ping, Anti-AFK, Ocultar ícone, Atalho de teclado e Encerrar painel.

## Detalhes

- Cada opção tem uma caixa de tecla: clique nela, aperte a tecla e a opção passa a responder por ela. O interruptor **Atalho de teclado** liga e desliga todos de uma vez.
- **Encerrar painel** (ou rodar o script de novo) desfaz o que estava ligado e devolve as configurações do jogo (velocidade, pulo, materiais, transparência, luz). Ao clicar, abre um aviso e o botão Confirmar só libera depois de 5 s.
- **Console limpo**: o script não escreve nada no console do Roblox (sem `print`/`warn`); os avisos do painel continuam aparecendo na tela normalmente.
- **Animações de texto** (só visual): brilho rosa no nome do card ao passar o mouse, cascata ao abrir a aba, título deslizando e pulso no nome da função ligada.
- **Legendas**: tocar num card abre, em baixo dele, um card informativo igual às subfunções com o que a função faz (fade in ao abrir e fade out ao fechar; tocar de novo ou em outra função fecha). O card liga e desliga pelo interruptor; as subfunções têm o card mais baixo.
- O **Reveal Anomaly** só funciona em jogos que tenham `GameState`, `DeerAgents` e `DeerVisuals`; onde não tem, o painel desiste depois de algumas tentativas curtas de espera, avisa e desliga o botão sozinho.
- **Speed e Jump** guardam o valor original do jogo na hora em que você liga e restauram esse valor ao desligar; se o personagem ainda não nasceu, eles esperam ler o valor antes de guardar.
- **RightControl** abre e fecha o painel; **RightShift** ficou de fora porque conflita com o Shift Lock do Roblox.

## Link antigo (V3)

Quem ainda carrega `CRK Painel V3.lua` continua funcionando: esse arquivo é um carregador de uma linha que abre o `CRK Painel V2.lua`.

## Scripts externos

Infinity Yield vem de outro repositório, com a URL fixada por commit — ele não muda sozinho. Para atualizar, troque o hash do endereço pelo commit novo, depois de revisar o arquivo.

O Farm Peace, que carregava um script ofuscado de terceiro, saiu na versão 8.2.

## Desenvolvimento

A fonte está em `src/`, em partes por seção (`01-topo.lua` até `09-login-e-fim.lua`). O `CRK Painel V2.lua` da raiz é **gerado** — não edite ele direto: edite a parte em `src/` e rode o build.

```bash
./tools/build.sh
```

O script concatena `src/[0-9][0-9]-*.lua` em `CRK Painel V2.lua` e, se `luau-compile` estiver instalado, roda `luau-compile --binary -O0` no resultado. Cheque sempre com `-O0`: o limite de 200 variáveis locais do Luau já derrubou uma versão em `-O0` e em compilador antigo (0.640/0.680/0.700).

## Histórico

O topo de `CRK Painel V2.lua` traz o changelog por versão; os commits do repositório seguem o mesmo padrão.
