extends Resource
## One relic/status as a resource: a declared trigger_list + typed conditions + a payload.
class_name Effect

# 
# The EVENT judges whether this effect applies (event.matches(effect)); game code never names an effect.
# Simple effects are data-configured .tres on a template script; only novel payloads need new scripts.

## the trigger condition enum. (PRE_ROLL, POST_ROLL, REROLLED, MOVE_GATE, COMMIT, PROJECT_PATTERN)
enum Trigger {
	PRE_ROLL,      # before the base roll — edit the roll mask
	POST_ROLL,     # after the base roll — perform reroll ops on the face values
	REROLLED,      # react to the reroll instance record
	MOVE_GATE,     # is event.allowed = false
	COMMIT,        # the turn was committed
	PROJECT_PATTERN,  # dice -> pattern projection; modify the pattern (ProjectPatternEvent, ALWAYS dry)
	STAGED_WRITES, # modify staged token writes before they apply
	MONSTER_LAND,  # monster host only: placements just landed; stage lasting monster state (MonsterSeamEvent, real)
	MONSTER_PROJECT, # monster host only: live dice -> this round's numbers; modify the dice (MonsterProjectEvent, ALWAYS dry)
	MONSTER_COMMIT, # monster host only: the player committed (their commit writes are in); stage lasting monster state (MonsterSeamEvent, real)
	TOKEN_DEATH,   # a token is about to be overwritten (TokenDeathEvent, real): change the incoming write, pay damage
	TOKEN_ROLL,    # die-valued tokens are about to re-roll at round start (TokenRollEvent, real): raise floors, add luck, hold
	LEDGER         # the board's damage modifiers for the resolver (LedgerEvent, ALWAYS dry): shield, Vuln, Puncture, exposure
	}

@export var id : String = ""                 # log tag; shows in run_log "events" + the trace
## player-facing one-liner for offer cards (hand-written for now; a per-mod format string later)
@export var description : String = ""
# Which moments this effect listens to — a BITMASK so one effect (e.g. a charge relic) can tune to several.
# Bit n = enum Trigger value n; event.matches tests (trigger_list & 1 << event.trigger).

@export_flags("Pre Roll", "Post Roll", "Rerolled", "Move Gate", "Commit", "Project Pattern", "Staged Write", "Monster Land", "Monster Project", "Monster Commit", "Token Death", "Token Roll", "Ledger")
## An int that stores a collection of Trigger (one bit per Trigger value).
var trigger_list : int = 0

@export var duration : int = 0               # 0 = permanent relic; >0 = status, ticks down per planning phase, self-removes at 0

# Declared conditions, typed on purpose: typos should fail at authoring time, not silently at runtime.
# -1 / "" = no condition.
## Rollables.Element the event entry must have
@export var condition_element : int = -1     

## MOVE_GATE: "swap" / "rotate"
@export var condition_verb : String = ""     
## COMMIT: "swap" / "rotate" / "pass"
@export var condition_action : String = ""   
## REROLLED: base-roll instances also count (default: effect ops only)
@export var condition_include_base : bool = false   
## mod's tier, higher tiers are more powerful and overwrite lower tiers
@export var tier : int
## granted automatically every combat (the always-on kit); the controller scans modifier/ for flagged .tres
@export var base_mod : bool = false
## if the current mod is active in the effect ladder
var active : bool = true

# The debug phase-label readout polls it.
## Live state as a short string (cooldown ticks, charges); "" = stateless.
func state_readout() -> String:
	return ""


## Player-facing name (the id with spaces); the id itself stays for logs and tier lookup.
func title() -> String:
	return id.replace("_", " ")


# Subclasses fill tier-scaled placeholders ({chance}, {value}) so offer cards state the drawn tier's numbers.
## Player-facing card text at a given tier.
func describe(_described_tier: int) -> String:
	return description


# Effects mutate the EVENT only (masks, ops, accumulators); the dispatching seam applies results to the world and logs actual deltas.
# Matched-but-idle (on cooldown, no valid target, nothing to add) returns false and stays out of acted/log/trace-ACTED.
## The payload: mutate the event; return true only if something was actually done.
func effect(_event: GameEvent) -> bool:
	return false
