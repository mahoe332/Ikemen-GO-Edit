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
        padding = {12, 12},
        clip = true,
        background = {
            enabled = true,
            color = {12, 16, 25},
            alpha = {205, 50},
            layer = 0,
        },
    },
    grid = {
        groupColumns = 7,
        groupRows = 5,
        gap = {3, 3},
        origin = {12, 12},
        slotSize = nil,
    },
    slots = {
        position = {12, 12},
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

local function scaleParams(params, sx, sy)
    if type(params) ~= "table" or type(params.scale) ~= "table" then
        return
    end
    params.scale = {params.scale[1] * sx, params.scale[2] * sy}
end

function layout.apply(motif)
    if not layout.enabled or motif == nil or motif.select_info == nil then
        return nil
    end

    local si = motif.select_info
    local screenW, screenH = motif.info.localcoord[1], motif.info.localcoord[2]
    local panelX, panelY = layout.panel.x, layout.panel.y
    local panelW = math.floor(screenW * layout.panel.widthRatio + 0.5)
    local panelH = math.floor(screenH * layout.panel.heightRatio + 0.5)
    local cols = math.max(1, si.columns or layout.grid.groupColumns)
    local rows = math.max(1, si.rows or layout.grid.groupRows)
    local padX, padY = layout.panel.padding[1], layout.panel.padding[2]
    local gapX, gapY = layout.grid.gap[1], layout.grid.gap[2]

    local slotW, slotH
    if layout.slots.size ~= nil then
        slotW, slotH = layout.slots.size[1], layout.slots.size[2]
    elseif layout.grid.slotSize ~= nil then
        slotW, slotH = layout.grid.slotSize[1], layout.grid.slotSize[2]
    else
        slotW = math.max(1, (panelW - padX * 2 - gapX * (cols - 1)) / cols)
        slotH = math.max(1, (panelH - padY * 2 - gapY * (rows - 1)) / rows)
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

    if layout.characterImage.position ~= nil then
        si.portrait.offset = copy2(layout.characterImage.position)
    end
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
        for side = 1, 2 do
            local name = si["p" .. side] and si["p" .. side].name
            if name ~= nil and name.pos ~= nil then
                nameOffset[1] = layout.characterName.position[1] - name.pos[1]
                nameOffset[2] = layout.characterName.position[2] - name.pos[2]
                break
            end
        end
    end

    state = {
        panel = {x = panelX, y = panelY, width = panelW, height = panelH},
        clip = clip,
        nameOffset = nameOffset,
        cursorOffset = copy2(layout.cursor.positionOffset),
        cursorScale = copy2(layout.cursor.scale),
        slots = {width = slotW, height = slotH, gapX = gapX, gapY = gapY},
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

function layout.getState()
    return state
end

function layout.applyWindow(anim)
    if layout.enabled and layout.panel.clip and state ~= nil and anim ~= nil then
        animSetWindow(anim, state.clip[1], state.clip[2], state.clip[3], state.clip[4])
    end
end

return layout
