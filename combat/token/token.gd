##A token class that holds the local variables of the status. A NONE state 
extends RefCounted
class_name Token

## the default state of having no particular status
const NONE: Glyph = preload("res://combat/effects/modifier/none/none.tres")

## the glyph/icon of this token
var glyph : Glyph = NONE
## the duration of this token
var duration : int = -1
## the pips(how strong the status is) of this token
var pips : int = 0

## Changes the glyph to none state.
func expire() -> void:
	glyph = NONE
	duration = -1
	pips = 0


## checks if the token has a status via whether the glyph is NONE.
func is_empty():
	return glyph == NONE
