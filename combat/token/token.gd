##A token class that holds the local variables of the status. A NONE state 
extends RefCounted
class_name Token

## the default state of having no particular status
const NONE: Glyph = preload("res://combat/effects/modifier/none/none.tres")

## the glyph/icon of this token
var glyph : Glyph = NONE
## the duration of this token
var duration : int = -1
## the pips(how strong the status is) of this token; for a die-valued token, its current roll + bonus_pips
var pips : int = 0
## > 0: the token's die size (re-rolled each round start); 0 = flat pips
var die_size : int = 0
## flat amount added on top of every roll (pip suffixes, compound merges)
var bonus_pips : int = 0
## multiplier on what the token pays (Ignite over Vuln, Puncture over Vuln)
var bonus_mult : int = 1
## its rolls take two draws and keep the higher (Parting Gift)
var lucky : bool = false

## Changes the glyph to none state.
func expire() -> void:
	glyph = NONE
	duration = -1
	pips = 0
	die_size = 0
	bonus_pips = 0
	bonus_mult = 1
	lucky = false


## checks if the token has a status via whether the glyph is NONE.
func is_empty():
	return glyph == NONE
