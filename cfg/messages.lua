return {
	GAME_INPUT = hash("__game_input__"),
	SET_SCORE = hash("__set_score__"), --{ value: num, delta: num }
	RESTART = hash("__restart__"),
	SET_ROTATION_TICKETS = hash("__set_rotation_tickets__"), --{ value: num, delta: num }
	SET_ROTATOR_HIGHLIGHTED = hash("__set_rotator_highlighted__"), --{ state: bool, id: hash }
	SET_ROTATOR_JIGGLE = hash("__set_rotator_jiggle__"), -- { state: bool, id: hash }
}