# quick_sim: lucky loadout vs vanilla — pass-only policy, new dice identities (post-epoch pools)
# Models: RED [2,3,4], GREEN [1..6], BLUE [1..4] + innate lucky x1 (roll twice keep highest)
# Lucky loadout: each round a lucky token lands on a random die; at commit that die draws once from its pool, keeps higher.
# Resolver: strips first (reduce opponent anti), then armor (per_hit) / evade (hits); clamped at 0. Player attacks first.
import random

RED, GREEN, BLUE = 0, 1, 2
POOLS = {RED: [2,3,4], GREEN: [1,2,3,8], BLUE: [1,2,3,4]}  # GREEN re-based 2026-09-30 (GDD §4 spike die); committed v1 results used the old d6
GAUNTLET = [
    ("Alligator", 24, [[1,3,2,0],[3,1,2,0]]),
    ("Ghost",     20, [[2,5,1,0],[2,2,4,1],[5,2,1,0]]),
    ("Alien",      4, [[4,4,0,0]]),
    ("Slime",     25, [[4,3,3,0],[1,1,4,0],[3,5,3,1]]),
]
ARMOR, EVADE, STRIP = 0, 1, 2

def roll_die(elem):
    v = random.choice(POOLS[elem])
    if elem == BLUE:  # innate lucky x1
        v = max(v, random.choice(POOLS[elem]))
    return v

def resolve(p, m):
    pb, pm, pa, pat = p; mb, mm, ma, mat = m
    # strips first, applied to copies
    pa2, ma2 = pa, ma
    if pat == STRIP: ma2 = max(ma - pa, 0)
    if mat == STRIP: pa2 = max(pa - ma, 0)
    php, phits = pb, pm
    mhp_dmg, mhits = mb, mm
    if mat == ARMOR: php = max(pb - ma2, 0)
    if mat == EVADE: phits = max(pm - ma2, 0)
    if pat == ARMOR: mhp_dmg = max(mb - pa2, 0)
    if pat == EVADE: mhits = max(mm - pa2, 0)
    return php*phits, mhp_dmg*mhits

def run(lucky):
    hp = 20
    fights = 0
    for name, mhp_max, patterns in GAUNTLET:
        mhp = mhp_max; rnd = 0
        while True:
            dice = [roll_die(RED), roll_die(GREEN), roll_die(BLUE)]
            elems = [RED, GREEN, BLUE]  # pass-only: no moves, columns fixed
            if lucky:
                i = random.randrange(3)
                dice[i] = max(dice[i], random.choice(POOLS[elems[i]]))
            p = [dice[0], dice[1], dice[2], [ARMOR,EVADE,STRIP][elems[2]]]
            mp = patterns[rnd % len(patterns)]
            deal, take = resolve(p, mp)
            mhp -= deal
            if mhp <= 0: break
            hp -= take
            if hp <= 0: return fights, 0, False
            rnd += 1
        fights += 1
    return fights, hp, True

def arm(label, lucky, n=20000):
    random.seed(42 if lucky else 43)
    clears = 0; tot_fights = 0; tot_hp = 0
    for _ in range(n):
        f, hp, ok = run(lucky)
        clears += ok; tot_fights += f; tot_hp += hp if ok else 0
    print(f"{label:>10}: clear {clears/n:6.1%} | avg fights cleared {tot_fights/n:.2f} | avg final HP (clears) {tot_hp/max(clears,1):.1f}")

print("# quick_sim_lucky v1 | 2026-08-17 | N=20000/arm | pass-only policy | post-epoch pools | blue innate lucky in BOTH arms")
arm("vanilla", False)
arm("lucky", True)
