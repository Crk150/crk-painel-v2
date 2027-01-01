# CRK Painel V2

Painel de scripts para Roblox, com três abas (FARM / BUFFS / OUTROS). Versão atual: **8.0** — um só número de versão para o arquivo, o título e o nome da interface.

## Carregar

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/Crk150/crk-painel-v2/main/CRK%20Painel%20V2.lua"))()
```

## O que tem

- **Login** — senha guardada em hash SHA-256 com sal e bloqueio de 30 s depois de 5 tentativas erradas. Depois de entrar, **RightShift** abre e fecha o painel (útil quando o ícone flutuante está escondido).
- **FARM** — Farm Peace, Infinity Yield e Reveal Anomaly (destaca os Deers anômalos).
- **BUFFS** — Speed Hack, Jump Power, Noclip, SpinBot (Anti-Aim), Player Aimbot e NPC Aimbot (Visível, Mira, distância, suavidade), X-Ray / Walls, ESP (Linha, Esqueleto, Caixa, Aura; alvo Players / NPCs / Ambos; cor por tipo) e círculo de FOV.
- **OUTROS** — Anti Lag Ultra, FPS e Ping, Anti-AFK, Ocultar ícone, Atalho de teclado e Encerrar painel.

## Detalhes

- Cada opção tem uma caixa de tecla: clique nela, aperte a tecla e a opção passa a responder por ela. O interruptor **Atalho de teclado** liga e desliga todos de uma vez.
- **Encerrar painel** (ou rodar o script de novo) desfaz o que estava ligado e devolve as configurações do jogo (velocidade, pulo, materiais, transparência, luz).
- O **Reveal Anomaly** só funciona em jogos que tenham `GameState`, `DeerAgents` e `DeerVisuals`; onde não tem, o painel avisa em 3 s e o botão volta a desligar sozinho.
- **Speed e Jump** guardam o valor original do jogo na hora em que você liga e restauram esse valor ao desligar.

## Scripts externos

Farm Peace e Infinity Yield vêm de outros repositórios, com a URL fixada por commit — eles não mudam sozinhos. Para atualizar um deles, troque o hash do endereço pelo commit novo, depois de revisar o arquivo.

## Histórico

O topo de `CRK Painel V2.lua` traz o changelog por versão; os commits do repositório seguem o mesmo padrão.
