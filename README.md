# CRK Painel V2

Painel de scripts para Roblox (execução via executor/exploit), com abas FARM, BUFFS e OUTROS.

## Conteúdo

- `CRK Painel V2.lua` — o painel completo (v2).

## O que tem no painel

- **FARM**: Farm Peace, Gui Product, Infinity Yield (carregados de URL via `loadstring`) e **Reveal Anomal** (destaca os Deers com anomalia durante a noite; liga e desliga).
- **BUFFS**: Speed Hack, Jump Power, Noclip, SpinBot (Anti-Aim), NPC Aimbot (Aggro), X-Ray / Walls.
- **OUTROS**: Anti Lag Ultra, FPS atual, Hide icon, PC Keybind.

## Login

A senha não fica em texto puro no arquivo: o script compara o SHA-256 com sal
(`crk-painel-v2|` + senha) e bloqueia o login por 30 s após 5 tentativas erradas.
Para trocar a senha, gere o SHA-256 de `crk-painel-v2|<sua senha>` e substitua
`PASSWORD_HASH` no início do script.

Observação: como a checagem roda no cliente, isso apenas evita a leitura casual da
senha no arquivo — não é uma proteção real contra quem tem acesso ao script.

## Uso

Execute o conteúdo de `CRK Painel V2.lua` no seu executor dentro do jogo.
