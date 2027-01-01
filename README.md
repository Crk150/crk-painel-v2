# CRK Painel

Painel de scripts para Roblox (execução via executor), com visual moderno: sidebar vertical,
fundo animado, sliders, switches animados, notificações e botão Unload.

## Arquivos

- `CRK Painel V3.lua` — versão atual (visual moderno).
- `CRK Painel V2.lua` — mesmo conteúdo da v3 (o arquivo antigo foi atualizado para o link antigo continuar servindo a versão atual).

## Loadstring

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/Crk150/crk-painel-v2/main/CRK%20Painel%20V3.lua"))()
```

## Fundo com vídeo ou imagem

No topo do script, `CONFIG.BG_VIDEO` aceita um `rbxassetid://` de vídeo do Roblox e
`CONFIG.BG_IMAGE` um de imagem. O Roblox não toca GIF; sem nada preenchido, o fundo é um
gradiente animado feito em UI (sempre funciona).

## Conteúdo

- **FARM**: Farm Peace, Gui Product, Infinity Yield (carregados de URL via `loadstring`) e
  **Reveal Anomal** (destaca os Deers com anomalia durante a noite; liga e desliga).
- **BUFFS**: Speed Hack (slider), Jump Power (slider), Noclip, SpinBot (Anti-Aim), NPC Aimbot, X-Ray.
- **OUTROS**: Anti Lag Ultra, FPS atual, Hide icon, PC Keybind, Unload.

## Login

A senha não fica em texto puro: o script compara o SHA-256 com sal (`crk-painel-v2|` + senha)
e bloqueia por 30 s após 5 tentativas erradas. Para trocar a senha, gere o SHA-256 de
`crk-painel-v2|<sua senha>` e substitua `PASSWORD_HASH` no início do script.

Como a checagem roda no cliente, isso apenas evita a leitura casual da senha no arquivo.
