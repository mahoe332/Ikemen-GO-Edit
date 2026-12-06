package main

// Mouse position and held buttons are read from the per-frame input state.
// Window.pollEvents updates this state from SDL motion/button events and
// converts coordinates through the active viewport, including DPI scaling.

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

// Returns the current pointer position normalized to the active logical game
// viewport (0..1), whether the pointer is inside it, and held button states.
// Use the event-derived input coordinates populated by Window.pollEvents.
// On some Windows/SDL setups sdl.GetMouseState() can remain stale even while
// MouseMotionEvent is updating, which makes the cursor appear not to track.
func mouseGet() (nx, ny float32, inside bool, left, right bool) {
	if sys.window == nil || sys.gameWidth <= 0 || sys.gameHeight <= 0 {
		return
	}
	nx = float32(input.mouseX) / sys.gameWidth
	ny = float32(input.mouseY) / sys.gameHeight
	inside = nx >= 0 && nx <= 1 && ny >= 0 && ny <= 1
	left = input.mouseLeftDown
	right = input.mouseRightDown
	return
}
