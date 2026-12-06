-- Central configuration for the character-select layout.
-- All coordinates are expressed in the active screenpack localcoord space.
-- Edit this file to reorganize the character-selection viewport and its elements.

local layout = {
    enabled = true,
    panel = {
        anchor = "left",
        x = 0,
        y = 0,
        widthRatio = 1 / 3,
        heightRatio = 1,
        clip = true,
        background = {
            enabled = true,
            color = {12, 16, 25},
            alpha = {205, 50},
            layer = 0,
        },
    },
    grid = {
        groupColumns = 9, -- 9 slots in each row
        groupRows = 5,    -- 5 rows in each group
        groupCount = 5, -- show five groups (25 rows) for scroll testing
        groupGapY = 40,  -- moderate separation between five-row universes
        visibleRows = 10, -- rows visible at once; additional rows are reached by scrolling
        gap = {3, 3},
        slotSize = nil,
    },
    slots = {
        position = {12, 50},
        size = nil,
        scale = {1, 1},
    },
    characterImage = {
        position = nil, -- nil = preserve the screenpack's portrait offset
        scale = {1, 1},
    },
    characterName = {
        position = nil,
        offset = {0, 0},
    },
    cursor = {
        positionOffset = {0, 0},
        scale = {1, 1},
    },
    elements = {
        playerFace = {position = nil, scale = {1, 1}},
        randomSlot = {position = nil, scale = {1, 1}},
        slotIndicator = {position = nil, scale = {1, 1}},
        title = {position = nil, scale = {1, 1}},
        stagePortrait = {position = nil, scale = {1, 1}},
        timer = {position = nil, scale = {1, 1}},
        teamMenu = {position = nil, scale = {1, 1}},
    },
}

local state = nil
local panelRect = nil

local function copy2(v)
    return {v[1], v[2]}
end

-- The HTML editor stores positions as percentages. Hand-written Lua configs
-- without editor metadata continue to use native screenpack localcoord values.
local function positionToScreen(position, screenW, screenH)
    if type(position) ~= "table" then
        return nil
    end
    if layout.editor ~= nil and layout.editor.positionUnits ~= "localcoord" then
        return {
            screenW * position[1] / 100,
            screenH * position[2] / 100,
        }
    end
    return copy2(position)
end

local function scaleParams(params, sx, sy)
    if type(params) ~= "table" or type(params.scale) ~= "table" then
        return
    end
    params.scale = {params.scale[1] * sx, params.scale[2] * sy}
end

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
    local gapX, gapY = layout.grid.gap[1], layout.grid.gap[2]
    local groupGapY = layout.grid.groupGapY

    local slotW, slotH
    if layout.slots.size ~= nil then
        slotW, slotH = layout.slots.size[1], layout.slots.size[2]
    elseif layout.grid.slotSize ~= nil then
        slotW, slotH = layout.grid.slotSize[1], layout.grid.slotSize[2]
    else
        slotW = math.max(1, (panelW - padX * 2 - gapX * (cols - 1)) / cols)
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
    si.portrait.scale = {
        si.portrait.scale[1] * sx * layout.characterImage.scale[1],
        si.portrait.scale[2] * sy * layout.characterImage.scale[2],
    }

    local clip = {panelX, panelY, panelX + panelW, panelY + panelH}
    si.portrait.window = clip
    if si.portrait.loading ~= nil then
        si.portrait.loading.window = clip
    end

    local nameOffset = copy2(layout.characterName.offset)
    if layout.characterName.position ~= nil then
        local target = positionToScreen(layout.characterName.position, screenW, screenH)
        local targetX, targetY = target[1], target[2]
        for side = 1, 2 do
            local name = si["p" .. side] and si["p" .. side].name
            if name ~= nil and name.pos ~= nil then
                nameOffset[1] = targetX - name.pos[1]
                nameOffset[2] = targetY - name.pos[2]
                break
            end
        end
    end

    state = {
        panel = {x = panelX, y = panelY, width = panelW, height = panelH},
        clip = clip,
        nameOffset = nameOffset,
        cursorOffset = copy2(layout.cursor.positionOffset),
        cursorScale = {sx * layout.cursor.scale[1], sy * layout.cursor.scale[2]},
        slots = {width = slotW, height = slotH, gapX = gapX, gapY = gapY},
        groupRows = layout.grid.groupRows,
        groupGapY = groupGapY,
        totalRows = rows,
        visibleRows = visibleRows,
        basePosY = panelY + padY,
        scrollRows = 0,
        targetPosY = panelY + padY,
        currentPosY = panelY + padY,
    }

    -- A real translucent panel, independent from the screenpack background.
    if layout.panel.background.enabled then
        if panelRect == nil then
            panelRect = rectNew()
        end
        rectSetLocalcoord(panelRect, screenW, screenH)
        rectSetWindow(panelRect, clip[1], clip[2], clip[3], clip[4])
        rectSetColor(
            panelRect,
            layout.panel.background.color[1],
            layout.panel.background.color[2],
            layout.panel.background.color[3]
        )
        rectSetAlpha(
            panelRect,
            layout.panel.background.alpha[1],
            layout.panel.background.alpha[2]
        )
        rectSetLayerno(panelRect, layout.panel.background.layer)
    end
    return state
end

function layout.drawPanel()
    if panelRect ~= nil then
        rectUpdate(panelRect)
        rectDraw(panelRect, layout.panel.background.layer)
    end
end

-- Draw one heading immediately above each five-row universe.
-- Reuse the screenpack title sprite so headings inherit its font and styling.
function layout.drawGroupLabels(motif)
    if not layout.enabled or state == nil or motif == nil or motif.select_info == nil then
        return
    end

    -- The player-name sprite supplies the screenpack's configured font.
    -- Set its position explicitly: name.pos is not present in every motif.
    local name = motif.select_info.p1 and motif.select_info.p1.name
    if name == nil or name.TextSpriteData == nil then
        return
    end

    local sprite = name.TextSpriteData
    local headingX = state.panel.x + 12

    for group = 0, layout.grid.groupCount - 1 do
        local firstRow = group * state.groupRows
        local groupOffset = firstRow * (state.slots.height + state.slots.gapY)
            + math.floor(firstRow / state.groupRows) * state.groupGapY
        local headingY = motif.select_info.pos[2] + groupOffset - 28

        -- Reset only mutable text/position, then set an absolute position.
        textImgReset(sprite, {"pos", "text", "scale"})
        textImgSetPos(sprite, headingX, headingY)
        textImgSetScale(sprite, 0.5, 0.5)
        textImgSetText(sprite, "Universo " .. tostring(group + 1))
        textImgDraw(sprite)
    end

    -- The normal character-name drawing resets this sprite later in the frame.
    -- Restore it here as well, so no heading state leaks into other draw calls.
    textImgReset(sprite, {"pos", "text", "scale"})
end

-- Return an absolute screen position for a selected-character portrait layer.
-- "characterImage" controls the primary face; "playerFace" controls the secondary
-- face layer used by screenpacks that display an additional character sprite.
function layout.getPortraitPosition(layer, motif)
    if not layout.enabled or motif == nil or motif.info == nil then
        return nil
    end
    local element = layout.characterImage
    if layer == "playerFace" then
        element = layout.elements and layout.elements.playerFace or nil
    end
    local position = element and element.position
    if type(position) ~= "table" then
        return nil
    end
    local screenW = motif.info.localcoord[1]
    local screenH = motif.info.localcoord[2]
    return positionToScreen(position, screenW, screenH)
end

function layout.getState()
    return state
end

-- Extra vertical offset applied once, at the beginning of group two.
-- row is zero-based, matching the engine's cell coordinates.
function layout.getCellOffset(col, row)
    if not layout.enabled or state == nil then
        return {0, 0}
    end
    local groupIndex = math.floor(row / state.groupRows)
    return {0, groupIndex * state.groupGapY}
end

local function rowPosition(row)
    return row * (state.slots.height + state.slots.gapY)
        + math.floor(row / state.groupRows) * state.groupGapY
end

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

function layout.applyWindow(anim)
    if layout.enabled and layout.panel.clip and state ~= nil and anim ~= nil then
        animSetWindow(anim, state.clip[1], state.clip[2], state.clip[3], state.clip[4])
    end
end

return layout
