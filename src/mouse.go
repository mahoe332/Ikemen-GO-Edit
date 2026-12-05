package main

import (
	"github.com/veandco/go-sdl2/sdl"
)

// Mouse state collected from SDL events. Wheel and click are edge values;
// they accumulate between frames and are consumed when Lua reads them.
var mouseState struct {
	wheel   int32
	clicked bool
	rclick  bool
}

// Called from Window.pollEvents.
func mouseOnWheel(dy int32) { mouseState.wheel += dy }

// SDL button numbers: 1 = left, 3 = right.
func mouseOnButton[T ~uint8 | ~uint16 | ~uint32 | ~uint64 | ~int8 | ~int16 | ~int32 | ~int64 | ~int](button T, pressed bool) {
	if !pressed {
		return
	}
	switch int(button) {
	case 1:
		mouseState.clicked = true
	case 3:
		mouseState.rclick = true
	}
}

// Returns the current pointer position normalized to the active game viewport
// (0..1), whether the pointer is inside it, and the held button states.
// This is sampled directly from SDL when Lua requests it, rather than relying
// on positions copied during the event-poll phase.
func mouseGet() (nx, ny float32, inside bool, left, right bool) {
	if sys.window == nil {
		return
	}
	mx, my, buttons := sdl.GetMouseState()
	vx, vy, vw, vh := sys.window.GetScaledViewportSize()
	if vw <= 0 || vh <= 0 {
		return
	}
	nx = (float32(mx) - float32(vx)) / float32(vw)
	ny = (float32(my) - float32(vy)) / float32(vh)
	inside = nx >= 0 && nx <= 1 && ny >= 0 && ny <= 1
	b := uint32(buttons)
	left = b&1 != 0
	right = b&4 != 0
	return
}
