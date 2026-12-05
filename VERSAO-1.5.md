# Versão 1.5 — Divisão dos slots em dois grupos

## Organização
- Dois grupos verticais, um abaixo do outro.
- Cada grupo contém 5 filas com 9 slots por fila.
- Total previsto: 90 posições de seleção.
- Pequeno espaço vertical entre o quinto e o sexto nível de filas.
- A separação não consome uma posição/slot.

## Configuração central
A divisão é controlada em `external/script/select_layout.lua`:
- `groupColumns = 9`
- `groupRows = 5`
- `groupCount = 2`
- `groupGapY = 12`

## Ficheiros alterados
- [select_layout.lua](external/script/select_layout.lua)
- [start.lua](external/script/start.lua)

## Recompilação
Não é necessário recompilar o EXE. As alterações são exclusivamente em Lua.

## Teste
A organização foi integrada no código, mas precisa de ser testada no jogo para confirmar o aspeto, a navegação e o comportamento com o screenpack utilizado.
