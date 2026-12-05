# Versão 1.4 — Base da janela própria de seleção

Esta versão regista a primeira implementação da organização centralizada da tela de seleção de personagens.

## Alterações
- Criado `external/script/select_layout.lua` como ficheiro central de configuração da organização.
- Definida a base para uma janela/painel próprio com largura proporcional de aproximadamente 1/3 da tela.
- Centralizados parâmetros para posição e dimensões dos slots, imagem do personagem, nome, cursor e outros elementos da tela.
- Integrada a aplicação das configurações no script principal de seleção.
- Adicionada a base de recorte visual (clipping) e desenho do painel.

## Ficheiros principais
- [select_layout.lua](external/script/select_layout.lua)
- [start.lua](external/script/start.lua)

## Nota
Esta versão é a base inicial da janela e da configuração centralizada. Alguns parâmetros ainda poderão precisar de integração ou afinação à medida que a organização visual for testada no jogo.

## Recompilação
Não é necessário recompilar o executável: as alterações desta versão são em Lua.
