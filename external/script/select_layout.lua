-- Central configuration for the character-select layout.
-- All coordinates are expressed in the active screenpack localcoord space.
-- Edit this file to reorganize the character-selection viewport and its elements.

-- ============================================================================
-- CONFIGURAÇÃO VISUAL (EDITAR PRINCIPALMENTE ESTA SECÇÃO)
-- Ordem: painel -> grelha/slots -> imagem -> nome -> cursor -> elementos extra.
-- Todas as posições usam {X, Y}; escalas usam {largura, altura}.
-- Com editor.positionUnits = "percent", posições são percentagens do ecrã.
-- ============================================================================

local layout = {
    -- Interruptor geral: false desativa este layout personalizado.
  enabled = true,
    -- x/y = canto superior esquerdo; widthRatio/heightRatio = fração do ecrã.
    -- clip limita os slots ao painel; background controla fundo/transparência.
  panel = {
    anchor = "left",
    x = 0,
    -- 1. PAINEL: área/caixa que contém a grelha de seleção.
    y = 0,
    widthRatio = 0.3333,
    heightRatio = 1,
    clip = true,
    background = {
      enabled = true,
      color = { 12, 16, 25 },
      alpha = { 205, 50 },
      layer = 0,
    },
  },
    -- slotSize = tamanho fixo opcional; nil calcula automaticamente.
  grid = {
    groupColumns = 9,
    -- 2. GRELHA: quantidade de slots e organização dos universos.
    groupRows = 6,
    -- groupColumns/groupRows = colunas/linhas em cada universo.
    groupCount = 6,
    groupGapY = 52,
    -- groupCount = universos; groupGapY = espaço vertical entre universos.
    visibleRows = 10,
    gap = { 3, 3 },
    -- visibleRows = linhas visíveis antes do scroll; gap = espaço entre slots.
    slotSize = nil,
  },
    -- scale = escala dos elementos internos dos slots.
  slots = {
    -- 3. SLOTS: posição inicial, tamanho e escala das células da grelha.
    position = { 5, 50 },
    rightPadding = 80,
    size = nil,
    -- position = margem esquerda e superior {X,Y}; rightPadding = margem direita.
    scale = { 1, 1 },
  },
    -- Imagem pequena desenhada dentro de cada slot (independente da grelha).
  -- positionOffset é uma percentagem do tamanho do slot; scale é um multiplicador. (NAO MEXER MAIS NESSA MERDA)
  slotPortrait = {
    positionOffset = { 0, 0 },
    scale = { 1.75, 2.1 },
  },
  -- flat = true remove inclinação/perspetiva no desenho do motor.
  -- Imagem Sprite. Escala X/Y independente.
  characterImage = {
    -- Sprite do personagem
    -- A posição é o centro da área; escala independente da grelha.
    position = { 48.8, 61.5 },
    scale = { 1.5, 1.5 },
    flat = true,
  },
    -- position = posição absoluta; offset = correção adicional {X,Y}.
  characterName = {
    -- Nome apresentado abaixo do sprite do personagem.
    position = { 46, 69 },
    offset = { 0, 0 },
  },
    -- 6. CURSOR: deslocamento e tamanho do cursor de seleção.
  cursor = {
    positionOffset = { 0, 0 },
    scale = { 1, 1 },
  },
    -- position=nil mantém a posição definida pelo screenpack.
  elements = {
    -- 7. ELEMENTOS ADICIONAIS DO ECRÃ.
    -- IMAGEM GRANDE DO PERSONAGEM.
    characterSprite = {
      -- Sprite/corpo do personagem imediatamente abaixo do retrato principal.
      position = { 45, 1.5 },
      scale = { 0.26, 0.3 }, --(NAO MUDAR)
      flat = true,
    },
    -- Alias de compatibilidade com screenpacks/configurações antigas.
    playerFace = {
      position = nil,
      scale = { 1, 1 },
      flat = true,
    },
    randomSlot = {
    -- 5. NOME: posição global do nome do personagem selecionado.
      position = nil,
      scale = { 1, 1 },
    },
    -- playerFace = imagem secundária; randomSlot = aspeto do slot aleatório.
    slotIndicator = {
      position = nil,
      scale = { 1, 1 },
    },
    title = {
    -- timer = temporizador; teamMenu = menu de equipa.
      position = nil,
      scale = { 1, 1 },
    },
    stagePortrait = {
      position = nil,
      scale = { 1, 1 },
    },
    -- slotIndicator = indicador; title = título; stagePortrait = imagem da fase.
    timer = {
      position = nil,
      scale = { 1, 1 },
    },
    teamMenu = {
      position = nil,
      scale = { 1, 1 },
    },
  },
    -- def = caminho do .def relativo a chars/; universe = universo; slot = posição.
    -- Esta lista pode ser preenchida/exportada pelo editor visual.
  characters = {
    { def = "Future_Gohan_JUS/Future_Gohan_JUS.def", universe = 1, slot = 1 },
  },
    -- positionUnits = "percent" (percentagens) ou "localcoord" (coordenadas nativas).
  editor = {
    universes = {
      {
        name = "Dragon Ball",
        cols = 9,
        rows = 5,
        gap = 52,
        slots = {
          { id = "u0s0", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s1", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s2", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s3", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s4", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s5", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s6", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s7", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s8", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s9", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s10", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s11", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s12", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s13", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s14", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s15", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s16", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s17", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s18", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s19", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s20", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s21", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s22", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s23", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s24", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s25", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s26", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s27", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s28", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s29", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s30", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s31", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s32", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s33", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s34", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s35", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s36", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s37", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s38", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s39", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s40", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s41", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s42", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s43", x = nil, y = nil, w = nil, h = nil },
          { id = "u0s44", x = nil, y = nil, w = nil, h = nil },
        },
        offsetX = 0,
        offsetY = 0,
      },
      {
        name = "Naruto",
        cols = 9,
        rows = 5,
        gap = 52,
        slots = {
          { id = "u1s0", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s1", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s2", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s3", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s4", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s5", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s6", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s7", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s8", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s9", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s10", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s11", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s12", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s13", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s14", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s15", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s16", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s17", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s18", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s19", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s20", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s21", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s22", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s23", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s24", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s25", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s26", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s27", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s28", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s29", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s30", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s31", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s32", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s33", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s34", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s35", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s36", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s37", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s38", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s39", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s40", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s41", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s42", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s43", x = nil, y = nil, w = nil, h = nil },
          { id = "u1s44", x = nil, y = nil, w = nil, h = nil },
        },
        offsetX = 0,
        offsetY = 0,
      },
      {
        name = "Boku no hero",
        cols = 9,
        rows = 5,
        gap = 52,
        slots = {
          { id = "u2s0", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s1", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s2", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s3", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s4", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s5", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s6", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s7", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s8", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s9", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s10", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s11", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s12", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s13", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s14", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s15", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s16", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s17", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s18", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s19", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s20", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s21", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s22", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s23", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s24", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s25", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s26", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s27", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s28", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s29", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s30", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s31", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s32", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s33", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s34", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s35", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s36", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s37", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s38", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s39", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s40", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s41", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s42", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s43", x = nil, y = nil, w = nil, h = nil },
          { id = "u2s44", x = nil, y = nil, w = nil, h = nil },
        },
        offsetX = 0,
        offsetY = 0,
      },
      {
        name = "Universo 4",
        cols = 9,
        rows = 5,
        gap = 52,
        slots = {
          { id = "u3s0", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s1", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s2", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s3", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s4", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s5", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s6", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s7", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s8", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s9", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s10", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s11", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s12", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s13", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s14", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s15", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s16", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s17", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s18", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s19", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s20", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s21", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s22", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s23", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s24", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s25", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s26", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s27", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s28", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s29", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s30", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s31", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s32", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s33", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s34", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s35", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s36", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s37", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s38", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s39", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s40", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s41", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s42", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s43", x = nil, y = nil, w = nil, h = nil },
          { id = "u3s44", x = nil, y = nil, w = nil, h = nil },
        },
        offsetX = 0,
        offsetY = 0,
      },
      {
        name = "Universo 5",
        cols = 9,
        rows = 5,
        gap = 52,
        slots = {
          { id = "u4s0", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s1", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s2", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s3", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s4", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s5", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s6", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s7", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s8", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s9", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s10", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s11", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s12", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s13", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s14", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s15", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s16", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s17", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s18", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s19", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s20", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s21", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s22", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s23", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s24", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s25", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s26", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s27", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s28", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s29", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s30", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s31", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s32", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s33", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s34", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s35", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s36", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s37", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s38", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s39", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s40", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s41", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s42", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s43", x = nil, y = nil, w = nil, h = nil },
          { id = "u4s44", x = nil, y = nil, w = nil, h = nil },
        },
        offsetX = 0,
        offsetY = 0,
      },
      {
        name = "Universo 6",
        cols = 9,
        rows = 6,
        gap = 52,
        slots = {
          { id = "u5s0", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s1", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s2", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s3", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s4", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s5", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s6", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s7", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s8", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s9", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s10", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s11", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s12", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s13", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s14", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s15", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s16", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s17", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s18", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s19", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s20", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s21", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s22", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s23", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s24", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s25", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s26", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s27", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s28", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s29", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s30", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s31", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s32", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s33", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s34", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s35", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s36", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s37", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s38", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s39", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s40", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s41", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s42", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s43", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s44", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s45", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s46", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s47", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s48", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s49", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s50", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s51", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s52", x = nil, y = nil, w = nil, h = nil },
          { id = "u5s53", x = nil, y = nil, w = nil, h = nil },
        },
        offsetX = 0,
        offsetY = 0,
      },
    },
    -- slots[].x/y/w/h = posição/tamanho individual; nil = cálculo automático.
    selectedUniverse = 1,
    grid = { slotWidth = 38, slotHeight = 38, slotSizeExplicit = false },
    -- grid.slotWidth/slotHeight = tamanho de pré-visualização do editor.
    positionUnits = "percent",
  },
    -- 8. PERSONAGENS: lista efetiva carregada no ecrã.
    -- 9. METADADOS DO EDITOR VISUAL (não são a grelha principal do motor).
    -- universes guarda nomes, dimensões, slots e deslocamentos de cada universo.
    -- selectedUniverse = universo aberto no editor.
}

-- ============================================================================
-- MOTOR INTERNO: funções abaixo aplicam as opções acima. Em geral, não editar.
-- ============================================================================

local state = nil
local panelRect = nil
local scrollbarTrackRect = nil
local scrollbarThumbRect = nil
-- Estado persistente por universo: true = recolhido, false/nil = expandido.
local collapsedGroups = {}

local function copy2(v)
    return {v[1], v[2]}
end

-- The HTML editor stores positions as percentages. Hand-written Lua configs
-- without editor metadata continue to use native screenpack localcoord values.
local function positionToScreen(position, screenW, screenH)
    -- Ignore incomplete editor coordinates instead of multiplying by nil.
    if type(position) ~= "table"
        or type(position[1]) ~= "number"
        or type(position[2]) ~= "number" then
        return nil
    end

    if layout.editor ~= nil and layout.editor.positionUnits ~= "localcoord" then
        if type(screenW) ~= "number" or type(screenH) ~= "number" then
            return nil
        end
        return {
            screenW * position[1] / 100,
            screenH * position[2] / 100,
        }
    end
    return {position[1], position[2]}
end

local function scaleParams(params, sx, sy)
    if type(params) ~= "table" or type(params.scale) ~= "table" then
        return
    end
    params.scale = {params.scale[1] * sx, params.scale[2] * sy}
end

-- Load the roster exported by the editor. The engine exposes addChar() to Lua,
-- while main.f_addChar() keeps the screenpack's character metadata in sync.
-- Lê layout.characters e constrói a ordem real de slots/personagens no motor.
function layout.loadCharacters()
    -- An empty roster is intentional: build the configured grid using only
    -- dummy slots, so the layout remains available for manual editing.
    if type(layout.characters) ~= "table" then
        layout.characters = {}
    end
    if type(main) ~= "table" or type(main.f_addChar) ~= "function"
        or type(main.f_findCharRef) ~= "function" then
        print("[select_layout] Character roster could not be loaded: main character API unavailable.")
        return false
    end

    local cols = math.max(1, tonumber(layout.grid.groupColumns) or 9)
    local rows = math.max(1, tonumber(layout.grid.groupRows) or 5)
    local groups = math.max(1, tonumber(layout.grid.groupCount) or 1)
    local byPosition = {}

    for _, item in ipairs(layout.characters) do
        if type(item) == "table" and type(item.def) == "string" and item.def ~= "" then
            local group = math.max(1, math.floor(tonumber(item.universe) or 1))
            local slot = math.max(1, math.floor(tonumber(item.slot) or 1))
            groups = math.max(groups, group)
            local key = group .. ":" .. slot
            if byPosition[key] == nil then
                byPosition[key] = item.def:gsub("\\", "/")
            end
        end
    end

    local function getCharacterRow(path)
        -- The editor exports the exact .def path relative to chars/.
        -- Keep that path intact: the engine addChar() API resolves a character
        -- definition file, while select.def's folder shorthand is a separate format.
        local defPath = tostring(path):gsub("\\", "/"):gsub("^%s+", ""):gsub("%s+$", "")
        defPath = defPath:gsub("^/+", ""):gsub("/+", "/")
        if defPath == "" then
            return nil
        end
        -- Older editor exports stored only the folder (e.g. Future_Gohan_JUS).
        -- Convert that select.def-style declaration to the actual DEF path expected by addChar().
        if not defPath:lower():match("%.def$") then
            local folder = defPath:gsub("/+$", "")
            local folderName = folder:match("([^/]+)$")
            if folderName == nil or folderName == "" then
                return nil
            end
            defPath = folder .. "/" .. folderName .. ".def"
        end

        local ref = main.f_findCharRef(defPath)
        if ref == nil then
            local added = main.f_addChar(defPath .. ", order = 1", true, true)
            if added then
                ref = main.f_findCharRef(defPath)
            end
        end
        if ref == nil then
            print("[select_layout] Could not load character definition: " .. defPath)
            return nil
        end
        return ref + 1
    end

    local newGrid = {}
    for group = 1, groups do
        for slot = 1, cols * rows do
            local def = byPosition[group .. ":" .. slot]
            local row
            if def ~= nil then
                row = getCharacterRow(def)
            end
            if row == nil then
                main.f_addChar("dummyslot", false, true)
                row = #main.t_selChars
            end
            newGrid[#newGrid + 1] = {chars = {row}, slot = 1}
        end
    end

    -- Keep all previously loaded engine references intact, but expose only
    -- the roster and slot order configured in this file to the select screen.
    main.t_selGrid = newGrid
    print("[select_layout] Loaded " .. tostring(#layout.characters) .. " configured character entries.")
    return true
end

-- Aplica painel, dimensões da grelha, retrato, nome, cursor e janelas de desenho.
function layout.apply(motif, totalCells)
    if not layout.enabled or motif == nil or motif.select_info == nil then
        return nil
    end

    local si = motif.select_info
    local screenW, screenH = motif.info.localcoord[1], motif.info.localcoord[2]
    local panelX, panelY = layout.panel.x, layout.panel.y
    local panelW = math.floor(screenW * layout.panel.widthRatio + 0.5)
    local panelH = math.floor(screenH * layout.panel.heightRatio + 0.5)
    -- Keep 9 columns and add complete 5-row groups as the roster grows.
    local cols = layout.grid.groupColumns
    local minRows = layout.grid.groupRows * layout.grid.groupCount
    local neededRows = math.ceil(math.max(0, totalCells or 0) / cols)
    local groupRows = math.max(layout.grid.groupCount, math.ceil(neededRows / layout.grid.groupRows))
    local rows = math.max(minRows, groupRows * layout.grid.groupRows)
    local visibleRows = math.min(rows, layout.grid.visibleRows)
    si.columns = cols
    si.rows = rows
    local padX, padY = layout.slots.position[1], layout.slots.position[2]
    -- Reserve a visible 6-unit scrollbar plus the requested 1.5-unit gap
    -- before the first column. This keeps the bar separate from the slots.
    padX = math.max(padX, 14.5)
    local padRightX = layout.slots.rightPadding or padX
    local gapX, gapY = layout.grid.gap[1], layout.grid.gap[2]
    local groupGapY = layout.grid.groupGapY

    local slotW, slotH
    if layout.slots.size ~= nil then
        slotW, slotH = layout.slots.size[1], layout.slots.size[2]
    elseif layout.grid.slotSize ~= nil then
        slotW, slotH = layout.grid.slotSize[1], layout.grid.slotSize[2]
    else
        slotW = math.max(1, (panelW - padX - padRightX - gapX * (cols - 1)) / cols)
        slotH = math.max(1, (panelH - padY * 2 - gapY * (visibleRows - 1) - math.floor((visibleRows - 1) / layout.grid.groupRows) * groupGapY) / visibleRows)
    end

    local oldW, oldH = math.max(1, si.cell.size[1]), math.max(1, si.cell.size[2])
    local sx = slotW / oldW * layout.slots.scale[1]
    local sy = slotH / oldH * layout.slots.scale[2]

    si.pos = {panelX + padX, panelY + padY}
    si.cell.size = {slotW, slotH}
    si.cell.spacing = {gapX, gapY}

    scaleParams(si.cell.bg, sx, sy)
    scaleParams(si.cell.random, sx, sy)
    scaleParams(si.cell.slot, sx, sy)

    -- The editor's characterImage position is an absolute screen position,
    -- not an offset from every character cell. The selected face is positioned
    -- in start.lua through getPortraitPosition() below.
    -- A escala do retrato é aplicada apenas à animação selecionada
    -- em applyPortraitTransform(); não alterar si.portrait nem as imagens dos slots.

    local clip = {panelX, panelY, panelX + panelW, panelY + panelH}
    -- Character portraits may be positioned anywhere on the screen by the editor.
    -- Do not clip them to the left-hand slot panel.
    local portraitWindow = {0, 0, screenW, screenH}
    si.portrait.window = portraitWindow
    if si.portrait.loading ~= nil then
        si.portrait.loading.window = portraitWindow
    end

    -- The screenpack may define a narrow window for the large P1 portrait
    -- (for example 0,46,476,629). The editor positions that portrait in
    -- absolute screen coordinates, so the old window can clip it completely.
    -- Expand every configured P1 face variant, including loading/random/done,
    -- and the optional secondary face, to the full localcoord screen.
    local function expandPortraitWindows(params)
        if type(params) ~= "table" then
            return
        end
        if type(params.window) == "table" then
            params.window = portraitWindow
        end
        for _, value in pairs(params) do
            if type(value) == "table" then
                expandPortraitWindows(value)
            end
        end
    end
    if si.p1 ~= nil then
        expandPortraitWindows(si.p1.face)
        expandPortraitWindows(si.p1.face2)
    end

    local nameOffset = copy2(layout.characterName.offset)
    local namePosition = nil
    if layout.characterName.position ~= nil then
        namePosition = positionToScreen(layout.characterName.position, screenW, screenH)
        if namePosition ~= nil then
            for side = 1, 2 do
                local name = si["p" .. side] and si["p" .. side].name
                if name ~= nil and type(name.pos) == "table" then
                    nameOffset[1] = namePosition[1] - name.pos[1]
                    nameOffset[2] = namePosition[2] - name.pos[2]
                    break
                end
            end
        end
    end

    state = {
        panel = {x = panelX, y = panelY, width = panelW, height = panelH},
        screenW = screenW,
        screenH = screenH,
        clip = clip,
        nameOffset = nameOffset,
        namePosition = namePosition,
        cursorOffset = copy2(layout.cursor.positionOffset),
        cursorScale = {sx * layout.cursor.scale[1], sy * layout.cursor.scale[2]},
        slots = {width = slotW, height = slotH, gapX = gapX, gapY = gapY},
        groupRows = layout.grid.groupRows,
        groupGapY = groupGapY,
        groupCount = layout.grid.groupCount,
        collapsed = collapsedGroups,
        totalRows = rows,
        visibleRows = visibleRows,
        basePosY = panelY + padY,
        slotStartX = panelX + padX,
        scrollbar = {x = 1, width = 12, y = panelY + padY, height = math.max(1, panelH - padY * 2)},
        scrollRows = 0,
        targetPosY = panelY + padY,
        currentPosY = panelY + padY,
    }

    -- Draw the panel through the rect helper defined in external/script/main.lua.
    -- This avoids depending on rectSetColor/rectSetAlpha engine bindings, which
    -- are not callable in every mouse-edition binary.
    if layout.panel.background.enabled then
        if type(rect) == "table" and type(rect.create) == "function" then
            if panelRect == nil then
                panelRect = rect:create({})
            end
            if type(panelRect.update) == "function" then
                panelRect:update({
                    x1 = panelX,
                    y1 = panelY,
                    x2 = panelW,
                    y2 = panelH,
                    r = layout.panel.background.color[1],
                    g = layout.panel.background.color[2],
                    b = layout.panel.background.color[3],
                    src = layout.panel.background.alpha[1],
                    dst = layout.panel.background.alpha[2],
                    defsc = false,
                })
            end
        else
            panelRect = nil
            print("[select_layout] Panel background disabled: rect helper unavailable.")
        end
    else
        panelRect = nil
    end
    return state
end

-- Desenha o fundo do painel de seleção.
function layout.drawPanel()
    if panelRect ~= nil and type(panelRect.draw) == "function" then
        panelRect:draw()
    end
end

-- Slim vertical scrollbar, fixed to the far left and separated from the slots.
local function scrollbarGeometry()
    if state == nil then return nil end
    local maxFirst = math.max(0, state.totalRows - state.visibleRows)
    local track = state.scrollbar
    local trackH = track.height
    local thumbH = math.max(35, trackH * state.visibleRows / math.max(1, state.totalRows))
    thumbH = math.min(trackH, thumbH)
    local travel = math.max(0, trackH - thumbH)
    local fraction = maxFirst > 0 and state.scrollRows / maxFirst or 0
    return {
        x = track.x, y = track.y, w = track.width, h = trackH,
        thumbX = track.x, thumbY = track.y + travel * fraction,
        thumbW = track.width, thumbH = thumbH,
        travel = travel, maxFirst = maxFirst,
    }
end

local function updateScrollbarRect(which, x, y, w, h, color, alpha)
    -- Use the same rect helper as the panel background. rectSetWindow()
    -- controls clipping in this engine; it does not define rectangle geometry.
    local obj = which == "track" and scrollbarTrackRect or scrollbarThumbRect
    if type(rect) ~= "table" or type(rect.create) ~= "function" then
        return
    end
    if obj == nil then
        obj = rect:create({})
        if which == "track" then
            scrollbarTrackRect = obj
        else
            scrollbarThumbRect = obj
        end
    end
    if type(obj.update) == "function" then
        obj:update({
            x1 = x,
            y1 = y,
            x2 = x + w,
            y2 = y + h,
            r = color[1],
            g = color[2],
            b = color[3],
            src = alpha[1],
            dst = alpha[2],
            defsc = false,
        })
    end
    if type(obj.draw) == "function" then
        obj:draw()
    end
end

function layout.getScrollbarGeometry()
    return scrollbarGeometry()
end

function layout.setScrollFromScrollbar(motif, mouseY, grabOffset)
    local g = scrollbarGeometry()
    if g == nil or g.maxFirst <= 0 or g.travel <= 0 then return false end
    local top = math.max(g.y, math.min(g.y + g.travel, mouseY - (grabOffset or g.thumbH / 2)))
    local fraction = (top - g.y) / g.travel
    local target = math.floor(fraction * g.maxFirst + 0.5)
    local old = state.scrollRows
    layout.setScrollRows(motif, target)
    return old ~= state.scrollRows
end

function layout.drawScrollbar()
    local g = scrollbarGeometry()
    if g == nil or g.maxFirst <= 0 then return end
    updateScrollbarRect("track", g.x, g.y, g.w, g.h, {35, 40, 50}, {255, 0})
    updateScrollbarRect("thumb", g.thumbX, g.thumbY, g.thumbW, g.thumbH, {255, 190, 35}, {255, 0})
end

-- Draw a clickable heading above each universe.
-- The universe name itself is the only visible heading and click target.
function layout.drawGroupLabels(motif)
    if not layout.enabled or state == nil or motif == nil or motif.select_info == nil then
        return
    end

    local name = motif.select_info.p1 and motif.select_info.p1.name
    if name == nil or name.TextSpriteData == nil then
        return
    end

    local sprite = name.TextSpriteData
    for group = 1, state.groupCount do
        local firstRow = (group - 1) * state.groupRows
        local offset = layout.getCellOffset(0, firstRow)
        local groupOffset = firstRow * (state.slots.height + state.slots.gapY) + offset[2]
        local headingX = state.panel.x + 1 + offset[1]
        local headingY = motif.select_info.pos[2] + groupOffset - 7
        local universe = layout.editor and layout.editor.universes and layout.editor.universes[group]
        local label = universe and type(universe.name) == "string" and universe.name or ""
        if label == "" then
            label = "Universo " .. tostring(group)
        end
        textImgReset(sprite, {"pos", "text", "scale"})
        textImgSetPos(sprite, headingX, headingY)
        textImgSetScale(sprite, 0.5, 0.5)
        textImgSetText(sprite, label)
        textImgDraw(sprite)
    end

    textImgReset(sprite, {"pos", "text", "scale"})
end

-- Returns the universe whose heading is under the mouse pointer.
-- Coordinates are in the screenpack's localcoord space.
function layout.getGroupAtPoint(motif, mouseX, mouseY)
    if not layout.enabled or state == nil or motif == nil or motif.select_info == nil then
        return nil
    end
    for group = 1, state.groupCount do
        local firstRow = (group - 1) * state.groupRows
        local offset = layout.getCellOffset(0, firstRow)
        local groupOffset = firstRow * (state.slots.height + state.slots.gapY) + offset[2]
        local universe = layout.editor and layout.editor.universes and layout.editor.universes[group]
        local label = universe and type(universe.name) == "string" and universe.name or ""
        if label == "" then
            label = "Universo " .. tostring(group)
        end
        local headingX = state.panel.x + 1 + offset[1]
        local headingY = motif.select_info.pos[2] + groupOffset - 7
        -- Use the full heading row as the hit area. Font metrics and mouse
        -- coordinates can differ between screenpacks, so a calculated text
        -- width can truncate longer names (for example after three letters).
        -- The vertical bounds keep the clickable area limited to this title.
        local hitLeft = state.panel.x
        local hitRight = state.panel.x + state.panel.width
        if mouseX >= hitLeft and mouseX <= hitRight
            and mouseY >= headingY - 11 and mouseY <= headingY + 9 then
            return group
        end
    end
    return nil
end

function layout.isRowCollapsed(row)
    if not layout.enabled or state == nil then
        return false
    end
    local group = math.floor(row / state.groupRows) + 1
    return state.collapsed[group] == true
end

function layout.isGroupCollapsed(group)
    return state ~= nil and state.collapsed[group] == true
end

-- Do not allow the last visible universe to be collapsed.
function layout.toggleGroup(group)
    if not layout.enabled or state == nil or group < 1 or group > state.groupCount then
        return false
    end
    if state.collapsed[group] then
        state.collapsed[group] = false
        return true
    end

    local expanded = 0
    for index = 1, state.groupCount do
        if not state.collapsed[index] then
            expanded = expanded + 1
        end
    end
    if expanded <= 1 then
        return false
    end
    state.collapsed[group] = true
    return true
end

-- Find the closest row that still belongs to an expanded universe.
function layout.findNearestVisibleRow(row)
    if not layout.enabled or state == nil then
        return row
    end
    for distance = 1, state.totalRows do
        local below = row + distance
        if below < state.totalRows and not layout.isRowCollapsed(below) then
            return below
        end
        local above = row - distance
        if above >= 0 and not layout.isRowCollapsed(above) then
            return above
        end
    end
    return nil
end

-- Apply collapse state to the engine's existing cell table. Original skip
-- values are retained separately, so expanding restores the exact grid.
function layout.applyCollapsedGrid(grid)
    if not layout.enabled or state == nil or type(grid) ~= "table" then
        return
    end
    for rowIndex, row in ipairs(grid) do
        local collapsed = layout.isRowCollapsed(rowIndex - 1)
        for _, cell in ipairs(row) do
            if not cell._layoutBaseSkipSet then
                cell._layoutBaseSkip = cell.skip
                cell._layoutBaseSkipSet = true
            end
            if collapsed then
                cell.skip = 1
            else
                cell.skip = cell._layoutBaseSkip
            end
        end
    end
end

-- Return an absolute screen position for a selected-character portrait layer.
-- "characterImage" controls the primary face; "playerFace" controls the secondary
-- face layer used by screenpacks that display an additional character sprite.
-- Devolve a posição absoluta do retrato principal ou da imagem secundária.
function layout.getPortraitPosition(layer, motif)
    if not layout.enabled or motif == nil or motif.info == nil then
        return nil
    end

    local element
    if layer == "characterSprite" or layer == "playerFace" then
        element = layout.elements and layout.elements.characterSprite
        -- Compatibilidade com configurações antigas que só definem playerFace.
        if element == nil or element.position == nil then
            element = layout.elements and layout.elements.playerFace
        end
    else
        element = layout.characterImage
    end

    local position = element and element.position
    if type(position) ~= "table" then
        return nil
    end
    return positionToScreen(position, motif.info.localcoord[1], motif.info.localcoord[2])
end

-- Escala e modo plano aplicados exclusivamente à animação do personagem selecionado.
-- Não altera si.portrait, as células nem as imagens dos restantes slots.
function layout.applyPortraitTransform(anim, layer, baseScale)
    if not layout.enabled or anim == nil then
        return false
    end

    local element
    if layer == "characterSprite" or layer == "playerFace" then
        element = layout.elements and layout.elements.characterSprite
        if element == nil then
            element = layout.elements and layout.elements.playerFace
        end
    else
        element = layout.characterImage
    end
    if element == nil then
        return false
    end

    local scale = element.scale or {1, 1}
    if type(scale) == "table" and type(scale[1]) == "number"
        and type(scale[2]) == "number" then
        -- animSetScale substitui a escala atual: multiplicar pela escala
        -- original do screenpack evita deformar ou redimensionar em excesso.
        local originalX = type(baseScale) == "table" and tonumber(baseScale[1]) or 1
        local originalY = type(baseScale) == "table" and tonumber(baseScale[2]) or 1
        animSetScale(anim, originalX * scale[1], originalY * scale[2])
    end

    if element.flat ~= false then
        animSetXShear(anim, 0)
        animSetAngle(anim, 0)
        animSetXAngle(anim, 0)
        animSetYAngle(anim, 0)
        animSetProjection(anim, "orthographic")
    end
    return true
end

-- Ajusta apenas o retrato pequeno desenhado dentro da célula da grelha.
-- O deslocamento é relativo ao tamanho do slot; não altera posição/tamanho da grelha.
function layout.applySlotPortraitTransform(item, motif)
    if not layout.enabled or item == nil or motif == nil
        or motif.select_info == nil or motif.select_info.cell == nil then
        return false
    end

    local cfg = layout.slotPortrait or {}
    local offset = cfg.positionOffset or {0, 0}
    local size = motif.select_info.cell.size or {0, 0}
    if type(offset) == "table" then
        if type(offset[1]) == "number" then
            item.x = item.x + size[1] * offset[1] / 100
        end
        if type(offset[2]) == "number" then
            item.y = item.y + size[2] * offset[2] / 100
        end
    end

    local scale = cfg.scale or {1, 1}
    if type(item.scale) == "table" and type(scale) == "table"
        and type(scale[1]) == "number" and type(scale[2]) == "number" then
        item.scale = {item.scale[1] * scale[1], item.scale[2] * scale[2]}
    end
    return true
end

function layout.getState()
    return state
end

-- Extra vertical offset applied once, at the beginning of group two.
-- row is zero-based, matching the engine's cell coordinates.
-- Calcula o deslocamento de cada universo na grelha.
local function collapsedHeightBefore(groupIndex)
    local removed = 0
    local groupHeight = state.groupRows * (state.slots.height + state.slots.gapY)
        + state.groupGapY
    -- Leave a clear 64-unit interval from a collapsed universe title
    -- to the next universe. This affects only groups after collapsed ones;
    -- spacing between expanded universes remains exactly as configured.
    local collapsedHeadingGap = 64
    local releasedHeight = math.max(0, groupHeight - collapsedHeadingGap)
    for group = 1, groupIndex do
        if state.collapsed[group] then
            removed = removed + releasedHeight
        end
    end
    return removed
end

function layout.getCellOffset(col, row)
    if not layout.enabled or state == nil then
        return {0, 0}
    end
    local groupIndex = math.floor(row / state.groupRows)
    local universe = layout.editor and layout.editor.universes and layout.editor.universes[groupIndex + 1]
    local offsetX = universe and type(universe.offsetX) == "number" and universe.offsetX or 0
    local offsetY = universe and type(universe.offsetY) == "number" and universe.offsetY or 0
    return {
        offsetX * state.screenW / 100,
        groupIndex * state.groupGapY + offsetY * state.screenH / 100
            - collapsedHeightBefore(groupIndex),
    }
end

local function rowPosition(row)
    local groupIndex = math.floor(row / state.groupRows)
    return row * (state.slots.height + state.slots.gapY)
        + groupIndex * state.groupGapY
        - collapsedHeightBefore(groupIndex)
end

-- Define a primeira linha visível da grelha (scroll vertical).
function layout.setScrollRows(motif, firstRow)
    if not layout.enabled or state == nil then return 0 end
    local maxFirst = math.max(0, state.totalRows - state.visibleRows)
    state.scrollRows = math.max(0, math.min(maxFirst, firstRow or 0))
    state.targetPosY = state.basePosY - rowPosition(state.scrollRows)
    return state.scrollRows
end

-- Reapply the target viewport position every frame. Other selection code can
-- update motif.select_info.pos while processing the cursor; enforcing the
-- target here keeps the grid from being reset before its draw list is rebuilt.
-- Anima/aplica o scroll definido por setScrollRows().
function layout.updateScroll(motif)
    if not layout.enabled or state == nil or motif == nil then return false end
    local current = state.currentPosY or state.targetPosY
    local target = state.targetPosY or current
    local difference = target - current
    if math.abs(difference) < 0.15 then
        if current == target then return false end
        current = target
    else
        current = current + difference * 0.12
    end
    state.currentPosY = current
    motif.select_info.pos[2] = current
    return true
end

-- Ajusta o scroll automaticamente para manter o cursor visível.
function layout.ensureCursorVisible(motif, row)
    if not layout.enabled or state == nil then return false end
    local firstRow = state.scrollRows
    local lastVisibleRow = firstRow + state.visibleRows - 1
    -- Keep one row of breathing room: move the viewport as soon as the
    -- cursor reaches the first or last visible row, not after it leaves.
    if row <= firstRow and firstRow > 0 then
        firstRow = math.max(0, row - 1)
    elseif row >= lastVisibleRow and lastVisibleRow < state.totalRows - 1 then
        firstRow = math.min(state.totalRows - state.visibleRows, row - state.visibleRows + 2)
    else
        return false
    end
    if firstRow == state.scrollRows then return false end
    layout.setScrollRows(motif, firstRow)
    return true
end

function layout.getScrollRows()
    return state and state.scrollRows or 0
end

-- Recorta uma animação à área do painel quando panel.clip está ativo.
function layout.applyWindow(anim)
    if layout.enabled and layout.panel.clip and state ~= nil and anim ~= nil then
        animSetWindow(anim, state.clip[1], state.clip[2], state.clip[3], state.clip[4])
    end
end

return layout
