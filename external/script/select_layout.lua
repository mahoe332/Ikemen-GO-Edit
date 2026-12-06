-- Central configuration for the character-select layout.
-- All coordinates are expressed in the active screenpack localcoord space.
-- Edit this file to reorganize the character-selection viewport and its elements.

local layout = {
    enabled = true,
    panel = {
        anchor = "left",
        x = 0,
        y = 0,
        widthRatio = 0.3333333333333333,
        heightRatio = 1,
        clip = true,
        background = {
            enabled = true,
            color = {
                12,
                16,
                25
            },
            alpha = {
                205,
                50
            },
            layer = 0
        }
    },
    grid = {
        groupColumns = 9,
        groupRows = 5,
        groupCount = 6,
        groupGapY = 52,
        visibleRows = 10,
        gap = {
            3,
            3
        },
        slotSize = nil
    },
    slots = {
        position = {
            50,
            50
        },
        size = nil,
        scale = {
            1,
            1
        }
    },
    characterImage = {
        position = {
            39.02479338842975,
            30.375606375606374
        },
        scale = {
            1,
            1
        }
    },
    characterName = {
        position = {
            38.52892561983471,
            15.475398475398475
        },
        offset = {
            0,
            0
        }
    },
    cursor = {
        positionOffset = {
            0,
            0
        },
        scale = {
            1,
            1
        }
    },
    elements = {
        playerFace = {
            position = nil,
            scale = {
                1,
                1
            }
        },
        randomSlot = {
            position = nil,
            scale = {
                1,
                1
            }
        },
        slotIndicator = {
            position = nil,
            scale = {
                1,
                1
            }
        },
        title = {
            position = nil,
            scale = {
                1,
                1
            }
        },
        stagePortrait = {
            position = nil,
            scale = {
                1,
                1
            }
        },
        timer = {
            position = nil,
            scale = {
                1,
                1
            }
        },
        teamMenu = {
            position = nil,
            scale = {
                1,
                1
            }
        }
    },
    -- Character roster exported by the visual editor. Paths are relative to chars/.
    characters = {},
    editor = {
        universes = {
            {
                name = "Universo 1",
                cols = 9,
                rows = 5,
                gap = 52,
                slots = {
                    {
                        id = "u0s0",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s1",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s2",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s3",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s4",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s5",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s6",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s7",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s8",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s9",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s10",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s11",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s12",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s13",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s14",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s15",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s16",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s17",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s18",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s19",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s20",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s21",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s22",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s23",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s24",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s25",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s26",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s27",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s28",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s29",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s30",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s31",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s32",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s33",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s34",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s35",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s36",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s37",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s38",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s39",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s40",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s41",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s42",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s43",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u0s44",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    }
                }
            },
            {
                name = "Universo 2",
                cols = 9,
                rows = 5,
                gap = 52,
                slots = {
                    {
                        id = "u1s0",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s1",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s2",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s3",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s4",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s5",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s6",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s7",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s8",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s9",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s10",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s11",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s12",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s13",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s14",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s15",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s16",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s17",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s18",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s19",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s20",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s21",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s22",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s23",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s24",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s25",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s26",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s27",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s28",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s29",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s30",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s31",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s32",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s33",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s34",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s35",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s36",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s37",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s38",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s39",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s40",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s41",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s42",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s43",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u1s44",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    }
                }
            },
            {
                name = "Universo 3",
                cols = 9,
                rows = 5,
                gap = 52,
                slots = {
                    {
                        id = "u2s0",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s1",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s2",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s3",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s4",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s5",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s6",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s7",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s8",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s9",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s10",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s11",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s12",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s13",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s14",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s15",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s16",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s17",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s18",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s19",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s20",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s21",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s22",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s23",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s24",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s25",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s26",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s27",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s28",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s29",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s30",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s31",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s32",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s33",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s34",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s35",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s36",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s37",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s38",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s39",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s40",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s41",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s42",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s43",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u2s44",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    }
                }
            },
            {
                name = "Universo 4",
                cols = 9,
                rows = 5,
                gap = 52,
                slots = {
                    {
                        id = "u3s0",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s1",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s2",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s3",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s4",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s5",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s6",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s7",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s8",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s9",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s10",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s11",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s12",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s13",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s14",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s15",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s16",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s17",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s18",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s19",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s20",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s21",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s22",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s23",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s24",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s25",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s26",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s27",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s28",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s29",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s30",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s31",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s32",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s33",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s34",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s35",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s36",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s37",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s38",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s39",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s40",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s41",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s42",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s43",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u3s44",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    }
                }
            },
            {
                name = "Universo 5",
                cols = 9,
                rows = 5,
                gap = 52,
                slots = {
                    {
                        id = "u4s0",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s1",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s2",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s3",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s4",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s5",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s6",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s7",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s8",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s9",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s10",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s11",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s12",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s13",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s14",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s15",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s16",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s17",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s18",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s19",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s20",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s21",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s22",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s23",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s24",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s25",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s26",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s27",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s28",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s29",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s30",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s31",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s32",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s33",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s34",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s35",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s36",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s37",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s38",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s39",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s40",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s41",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s42",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s43",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u4s44",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    }
                }
            },
            {
                name = "Universo 6",
                cols = 9,
                rows = 6,
                gap = 52,
                slots = {
                    {
                        id = "u5s0",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s1",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s2",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s3",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s4",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s5",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s6",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s7",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s8",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s9",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s10",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s11",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s12",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s13",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s14",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s15",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s16",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s17",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s18",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s19",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s20",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s21",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s22",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s23",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s24",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s25",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s26",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s27",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s28",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s29",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s30",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s31",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s32",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s33",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s34",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s35",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s36",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s37",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s38",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s39",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s40",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s41",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s42",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s43",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s44",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    },
                    {
                        id = "u5s1796518977602",
                        x = nil,
                        y = nil,
                        w = nil,
                        h = nil
                    }
                }
            }
        },
        selectedUniverse = 5,
        grid = {
            slotWidth = 38,
            slotHeight = 38,
            slotSizeExplicit = false
        },
        positionUnits = "percent"
    }
}

local state = nil
local panelRect = nil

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
-- Build one rectangular engine matrix from independently-sized universes.
local function buildUniverseMetrics()
    local definitions = layout.editor and layout.editor.universes
    if type(definitions) ~= "table" or #definitions == 0 then
        definitions = {}
        local count = math.max(1, tonumber(layout.grid.groupCount) or 1)
        for i = 1, count do
            definitions[i] = {name = "Universo " .. tostring(i), cols = layout.grid.groupColumns or 9,
                rows = layout.grid.groupRows or 5, gap = layout.grid.groupGapY or 0}
        end
    end
    local maxCols, totalRows, gapTotal = 1, 0, 0
    local metrics, rowMap, rowGapOffsets, byPosition = {}, {}, {}, {}
    for _, item in ipairs(layout.characters or {}) do
        if type(item) == "table" and type(item.def) == "string" and item.def ~= "" then
            local group = math.max(1, math.floor(tonumber(item.universe) or 1))
            local slot = math.max(1, math.floor(tonumber(item.slot) or 1))
            local key = group .. ":" .. slot
            byPosition[key] = byPosition[key] or item.def:gsub("\\", "/")
        end
    end
    for index, universe in ipairs(definitions) do
        local cols = math.max(1, math.floor(tonumber(universe.cols) or layout.grid.groupColumns or 9))
        local configuredRows = math.max(1, math.floor(tonumber(universe.rows) or layout.grid.groupRows or 5))
        local slots = type(universe.slots) == "table" and universe.slots or nil
        local capacity = slots and #slots or (cols * configuredRows)
        for slotIndex, slot in ipairs(slots or {}) do
            if type(slot) == "table" then
                local entry = slot.entry or slot.folder or slot.character
                if type(entry) == "string" and entry ~= "" then
                    byPosition[index .. ":" .. slotIndex] = byPosition[index .. ":" .. slotIndex] or entry
                end
            end
        end
        for key in pairs(byPosition) do
            local groupText, slotText = key:match("^(%d+):(%d+)$")
            if tonumber(groupText) == index then capacity = math.max(capacity, tonumber(slotText) or 0) end
        end
        local rows = math.max(configuredRows, math.ceil(capacity / cols))
        maxCols = math.max(maxCols, cols)
        local item = {
            index = index, config = universe, name = universe.name or ("Universo " .. tostring(index)),
            cols = cols, rows = rows, capacity = capacity, startRow = totalRows,
            gap = math.max(0, tonumber(universe.gap) or tonumber(layout.grid.groupGapY) or 0),
            offsetX = tonumber(universe.offsetX) or 0, offsetY = tonumber(universe.offsetY) or 0,
            align = universe.align or "left",
        }
        metrics[#metrics + 1] = item
        for localRow = 0, rows - 1 do
            rowMap[totalRows + localRow + 1] = {universe = item, localRow = localRow}
            rowGapOffsets[totalRows + localRow + 1] = gapTotal
        end
        totalRows = totalRows + rows
        if index < #definitions then gapTotal = gapTotal + item.gap end
    end
    rowGapOffsets[totalRows + 1] = gapTotal
    return {universes = metrics, rowMap = rowMap, rowGapOffsets = rowGapOffsets,
        maxCols = maxCols, totalRows = totalRows, byPosition = byPosition}
end

function layout.loadCharacters()
    if type(layout.characters) ~= "table" then layout.characters = {} end
    if type(main) ~= "table" or type(main.f_addChar) ~= "function"
        or type(main.f_findCharRef) ~= "function" then
        print("[select_layout] Character roster could not be loaded: main character API unavailable.")
        return false
    end
    local metrics = buildUniverseMetrics()
    layout._gridMetrics = metrics
    local newGrid = {}
    local function getCharacterRow(path)
        local defPath = tostring(path):gsub("\\", "/"):gsub("^%s+", ""):gsub("%s+$", "")
        defPath = defPath:gsub("^/+", ""):gsub("/+", "/")
        if defPath == "" then return nil end
        if not defPath:lower():match("%.def$") then
            local folder = defPath:gsub("/+$", "")
            local folderName = folder:match("([^/]+)$")
            if folderName == nil or folderName == "" then return nil end
            defPath = folder .. "/" .. folderName .. ".def"
        end
        local ref = main.f_findCharRef(defPath)
        if ref == nil then
            main.f_addChar(defPath .. ", order = 1", true, true)
            ref = main.f_findCharRef(defPath)
        end
        if ref == nil then
            print("[select_layout] Could not load character definition: " .. defPath)
            return nil
        end
        return ref + 1
    end
    for _, universe in ipairs(metrics.universes) do
        for localRow = 0, universe.rows - 1 do
            for col = 1, metrics.maxCols do
                local localSlot = localRow * universe.cols + col
                if col <= universe.cols and localSlot <= universe.capacity then
                    local def = metrics.byPosition[universe.index .. ":" .. localSlot]
                    local row
                    if def ~= nil then row = getCharacterRow(def) end
                    if row == nil then
                        main.f_addChar("dummyslot", false, true)
                        row = #main.t_selChars
                    end
                    newGrid[#newGrid + 1] = {chars = {row}, slot = 1}
                else
                    newGrid[#newGrid + 1] = {chars = {}}
                end
            end
        end
    end
    main.t_selGrid = newGrid
    print("[select_layout] Loaded " .. tostring(#layout.characters) .. " configured character entries across "
        .. tostring(#metrics.universes) .. " independent universes.")
    return true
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
    local metrics = layout._gridMetrics or buildUniverseMetrics()
    local cols, rows = metrics.maxCols, metrics.totalRows
    local visibleRows = math.min(rows, math.max(1, tonumber(layout.grid.visibleRows) or rows))
    si.columns, si.rows = cols, rows
    local padX, padY = layout.slots.position[1], layout.slots.position[2]
    local padRightX = layout.slots.rightPadding or padX
    local gapX, gapY = layout.grid.gap[1], layout.grid.gap[2]
    local visibleGroupGap = metrics.rowGapOffsets[visibleRows] or 0
    local slotW, slotH
    if layout.slots.size ~= nil then
        slotW, slotH = layout.slots.size[1], layout.slots.size[2]
    elseif layout.grid.slotSize ~= nil then
        slotW, slotH = layout.grid.slotSize[1], layout.grid.slotSize[2]
    else
        slotW = math.max(1, (panelW - padX - padRightX - gapX * (cols - 1)) / cols)
        slotH = math.max(1, (panelH - padY * 2 - gapY * (visibleRows - 1) - visibleGroupGap) / visibleRows)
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
    -- Do not scale si.portrait here: it is the image inside each slot.
    -- characterImage.scale is applied only to the selected large portrait by
    -- applyPortraitTransform(), keeping the slot artwork independent.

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
        screenW = screenW, screenH = screenH, clip = clip,
        nameOffset = nameOffset, namePosition = namePosition,
        cursorOffset = copy2(layout.cursor.positionOffset),
        cursorScale = {sx * layout.cursor.scale[1], sy * layout.cursor.scale[2]},
        slots = {width = slotW, height = slotH, gapX = gapX, gapY = gapY},
        universes = metrics.universes, rowMap = metrics.rowMap,
        rowGapOffsets = metrics.rowGapOffsets, maxCols = cols,
        totalRows = rows, visibleRows = visibleRows,
        basePosY = panelY + padY, scrollRows = 0,
        targetPosY = panelY + padY, currentPosY = panelY + padY,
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
    if not layout.enabled or state == nil or motif == nil or motif.select_info == nil then return end
    local name = motif.select_info.p1 and motif.select_info.p1.name
    if name == nil or name.TextSpriteData == nil then return end
    local sprite = name.TextSpriteData
    local padX = layout.slots.position[1]
    for _, universe in ipairs(state.universes or {}) do
        local firstRow = universe.startRow
        local groupOffset = firstRow * (state.slots.height + state.slots.gapY)
            + (state.rowGapOffsets[firstRow + 1] or 0)
        local alignOffset = 0
        if universe.align == "center" then
            alignOffset = (state.maxCols - universe.cols) * (state.slots.width + state.slots.gapX) / 2
        elseif universe.align == "right" then
            alignOffset = (state.maxCols - universe.cols) * (state.slots.width + state.slots.gapX)
        end
        local headingX = state.panel.x + padX + alignOffset + universe.offsetX * state.screenW / 100
        local headingY = motif.select_info.pos[2] + groupOffset - 28 + universe.offsetY * state.screenH / 100
        textImgReset(sprite, {"pos", "text", "scale"})
        textImgSetPos(sprite, headingX, headingY)
        textImgSetScale(sprite, 0.5, 0.5)
        textImgSetText(sprite, universe.name or ("Universo " .. tostring(universe.index)))
        textImgDraw(sprite)
    end
    textImgReset(sprite, {"pos", "text", "scale"})
end

function layout.getPortraitPosition(layer, motif)
    if not layout.enabled or motif == nil or motif.info == nil then return nil end
    local element = layout.characterImage
    if layer == "characterSprite" or layer == "playerFace" then
        element = layout.elements and layout.elements.characterSprite
        if element == nil or element.position == nil then
            element = layout.elements and layout.elements.playerFace
        end
    end
    local position = element and element.position
    if type(position) ~= "table" then return nil end
    return positionToScreen(position, motif.info.localcoord[1], motif.info.localcoord[2])
end

-- Transform only the selected character's portrait layer, never the slot grid.
function layout.applyPortraitTransform(anim, layer, baseScale)
    if not layout.enabled or anim == nil then return false end
    local element = layout.characterImage
    if layer == "characterSprite" or layer == "playerFace" then
        element = layout.elements and layout.elements.characterSprite
        if element == nil then element = layout.elements and layout.elements.playerFace end
    end
    if element == nil then return false end
    local scale = element.scale or {1, 1}
    if type(scale) == "table" and type(scale[1]) == "number" and type(scale[2]) == "number" then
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

function layout.applySlotPortraitTransform(item, motif)
    if not layout.enabled or item == nil or motif == nil
        or motif.select_info == nil or motif.select_info.cell == nil then return false end
    local cfg = layout.slotPortrait or {}
    local offset = cfg.positionOffset or {0, 0}
    local size = motif.select_info.cell.size or {0, 0}
    if type(offset) == "table" then
        if type(offset[1]) == "number" then item.x = item.x + size[1] * offset[1] / 100 end
        if type(offset[2]) == "number" then item.y = item.y + size[2] * offset[2] / 100 end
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
function layout.getCellOffset(col, row)
    if not layout.enabled or state == nil then return {0, 0} end
    local rowInfo = state.rowMap and state.rowMap[row + 1]
    if rowInfo == nil then return {0, 0} end
    local universe = rowInfo.universe
    local alignOffset = 0
    if universe.align == "center" then
        alignOffset = (state.maxCols - universe.cols) * (state.slots.width + state.slots.gapX) / 2
    elseif universe.align == "right" then
        alignOffset = (state.maxCols - universe.cols) * (state.slots.width + state.slots.gapX)
    end
    return {
        alignOffset + universe.offsetX * state.screenW / 100,
        (state.rowGapOffsets[row + 1] or 0) + universe.offsetY * state.screenH / 100,
    }
end

function layout.isCellSkipped(col, row)
    if not layout.enabled then return false end
    local metrics = layout._gridMetrics
    local rowInfo = metrics and metrics.rowMap and metrics.rowMap[row + 1]
    if rowInfo == nil then return true end
    local universe = rowInfo.universe
    if col < 0 or col >= universe.cols then return true end
    local localSlot = rowInfo.localRow * universe.cols + col + 1
    return localSlot > universe.capacity
end

local function rowPosition(row)
    return row * (state.slots.height + state.slots.gapY)
        + (state.rowGapOffsets[row + 1] or 0)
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
