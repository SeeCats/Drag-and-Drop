# 포켓몬 카드 게임(Pokémon TCG) — 도구

다른 게임의 사례를 찾아보기 위한 자료다. 이 게임(KCUPDH)의 규칙이 아니다.

**출처**
GitHub 저장소 PokemonTCG/pokemon-tcg-data의 영어판 카드 데이터(cards/en, 177개 세트, 20,776장). 2026-12-28에 읽음. 문장은 새로 썼다. 포켓몬의 한국어 이름은 PokeAPI 이름표에서 가져왔다.

**다루는 범위**
포켓몬에게 붙여 두는 도구 카드 243줄을 모두 읽었다. 도구는 보통 포켓몬 하나에 하나만 붙고, 붙은 포켓몬이 기절하면 함께 버려진다. 기술을 새로 주는 기술머신도 여기에 넣었다. 동전을 쓰는 도구는 coin-2에 있다. 전체 카드 글 28,350개에서 똑같거나 숫자, 타입, 어순만 다른 것을 합쳐 약 7,400줄로 줄인 뒤 주제별로 나누어 읽었다. 같은 게임의 다른 주제는 이 폴더의 다른 파일에 있다.

**빠진 것**
아무 조건 없이 데미지만 주는 기술은 뺐다. 숫자나 타입만 다른 카드는 대표 카드 한두 장으로 묶었다.

**읽는 법**
`이름 (종류, 대표 카드) · 조건 → 효과`. 이름은 이 자료에서 붙인 것이고, 대표 카드는 한국어 포켓몬 이름 뒤에 영어 카드 이름을 적었다. 같은 이름의 카드가 여러 장 있으므로 그 이름의 모든 카드가 이 효과를 가진 것은 아니다. 옛 카드와 지금은 쓰지 않는 규칙도 함께 실었다. 종류 가운데 "기술"은 포켓몬이 자기 턴에 에너지를 갖추고 쓰는 공격, "특성·포케파워·포케바디·포켓몬 파워"는 공격과 따로 쓰거나 저절로 작용하는 능력(시대마다 이름이 다르다)이다. "아이템"에는 구분이 없던 시절의 트레이너 카드도 넣었다.

**기본 규칙**
두 사람이 60장 덱으로 겨룬다. 앞에서 싸우는 배틀 포켓몬 한 마리와 뒤에서 기다리는 벤치 포켓몬(보통 다섯 마리까지)을 둔다. 한 턴에 에너지 카드 한 장을 손에서 붙일 수 있고, 기술을 쓰면 그 턴이 끝난다. 처음에 덱에서 여섯 장을 프라이즈로 엎어 두고, 상대 포켓몬을 기절시킬 때마다 한 장(강한 카드는 두세 장)을 가져온다. 프라이즈를 모두 가져오거나, 상대에게 남은 포켓몬이 없거나, 상대가 턴 시작에 뽑을 카드가 없으면 이긴다. 데미지 카운터 1개는 데미지 10이다. 기본 포켓몬 위에 1진화, 2진화 카드를 겹쳐 키운다. 후퇴는 정해진 만큼 에너지를 버리고 벤치와 바꾸는 것이다. 아이템은 한 턴에 몇 장이든, 서포트는 한 장만 쓴다. 스타디움은 두 사람 모두에게 작용하며 하나만 놓인다. 도구는 포켓몬 하나에 하나 붙인다. 특수 상태는 잠듦(공격과 후퇴 불가, 턴 사이에 동전으로 깸), 마비(한 턴 공격과 후퇴 불가), 혼란(공격할 때 동전 뒷면이면 실패하고 자기가 다침), 독과 화상(턴 사이에 데미지)이다.

---

## 1. 때리는 힘을 키운다

검색어: 공격력, 특정 상대, 약점 이용, 비용 감소

- 데미지 추가 (도구, Vitality Band·Muscle Band) · 붙은 포켓몬의 → 기술 데미지가 10이나 20 는다. 조건이 없는 대신 폭이 작다
- 규칙 카드에게 추가 (도구, Choice Belt·Choice Band·Maximum Belt·Silver Bangle·Brave Bangle) · 상대가 V, GX, EX, ex이면 → 30에서 50을 더한다. Brave Bangle은 붙은 쪽에 규칙 상자가 없어야 한다
- 한 타입에게만 추가 (도구, Digging Gloves·Crushing Gloves) · 상대가 격투나 강철처럼 정해진 타입이면 → 30을 더한다
- 벤치를 노리는 조준경 (도구, Telescopic Sight·Wide Lens) · 상대 벤치의 V나 GX에게 30을 더 주거나 → 벤치를 때릴 때도 약점과 저항을 적용한다
- 불리한 상성일 때 추가 (도구, Struggle Gloves) · 내가 상대 타입에 약하면 → 30을 더한다
- 지고 있을 때 추가 (도구, Defiance Band·Solid Rage) · 내 프라이즈가 상대보다 많이 남았으면 → 20이나 30을 더한다
- 지고 있을 때 비용 감소 (도구, Counter Gain) · 내 프라이즈가 상대보다 많이 남았으면 → 기술 비용이 하나 준다
- 빈사일 때 추가 (도구, Hustle Belt) · 다쳐서 남은 체력이 30 이하이면 → 60을 더한다
- 독에 걸려 있으면 추가 (도구, Binding Mochi) · 붙은 포켓몬이 독에 걸려 있으면 → 40을 더한다. 자신을 독에 빠뜨리는 동료와 짝이다
- 가져온 프라이즈마다 추가 (도구, Beastite) · 붙은 울트라비스트가 → 내가 가져온 프라이즈마다 10씩 더 준다
- 한 번 때리면 사라지는 힘 (도구, Strength Charm) · 데미지를 10 더하고 → 공격한 턴이 끝나면 버려진다
- 약점 배수를 키움 (도구, Supereffective Glasses) · 붙은 포켓몬이 약점을 찌르면 → 두 배가 아니라 세 배가 된다
- 전용 무기 (도구, Rusted Sword·Light Ball·Crystal Edge·Hop's Choice Band) · 이름이 정해진 포켓몬(자시안, 피카츄, 화이트큐레무, 호브의 포켓몬)에게 붙으면 → 큰 데미지나 비용 감소를 준다
- 비용 무시 무기 (도구, Victory Piece·Sparkling Crystal·Team Galactic's Invention G-101 Energy Gain) · 정해진 포켓몬에 붙으면 → 에너지 없이 기술을 쓰거나 비용이 하나 준다
- 어둠의 발톱 (도구, Dark Claw) · 악 포켓몬에 붙으면 → 20을 더한다
- 세지는 대신 프라이즈 하나 더 (도구, Expert Belt·Luxurious Cape) · 체력이나 데미지가 크게 느는 대신 → 기절하면 상대가 프라이즈를 한 장 더 가져간다
- 몸집과 힘을 함께 (도구, Fighting Fury Belt) · 기본 포켓몬에 붙으면 → 체력 40과 데미지 10을 얻는다

## 2. 체력을 늘리거나 덜 맞게 한다

검색어: 체력 증가, 데미지 감소, 면역, 약점 제거

- 체력 증가 (도구, Giant Cape·Big Charm·Hero's Cape·Bravery Charm·Bodybuilding Dumbbells) · 붙은 포켓몬의 → 최대 체력이 는다. 기본이나 1진화에만 되는 것일수록 폭이 크고, 덱에 한 장뿐인 Hero's Cape는 100을 준다
- 무거운 포켓몬에게 (도구, Buff Padding·Heavy Boots) · 후퇴 비용이 크면(4 또는 3 이상) → 체력이 늘거나 혼란에 안 걸린다
- 전용 갑옷 (도구, Rusted Shield·Crystal Wall·Cynthia's Power Weight·Ancient Crystal) · 정해진 포켓몬에게 붙으면 → 체력이 크게 늘거나 덜 맞는다
- 데미지 감소 (도구, Hard Charm·Eviolite·Rigid Band·Pot Helmet·Full Face Guard) · 받는 데미지가 20이나 30 준다 → 기본, 1진화, 규칙 상자 없음, 특성 없음 같은 조건을 만족해야 하는 것이 많다
- 특정 상대에게 덜 맞음 (도구, Choice Helmet·Assault Vest·Sacred Charm·Custom Vest·Thick Scale) · GX, 특수 에너지를 쓰는 상대, 특성을 가진 상대, 메가진화, 정해진 네 타입에게 → 30에서 60 덜 맞는다
- 한 번 막고 사라짐 (도구, Occa Berry·Babiri Berry) · 정해진 타입에게 맞으면 → 데미지를 60 줄이고 버려진다
- 다음 상대 턴까지만 (도구, Buffer Piece·Metal Core Barrier·Mysterious Shard) · 크게 막아 주지만 → 상대 턴이 끝나면 버려진다. Mysterious Shard는 ex의 공격을 완전히 막는다
- 지고 있을 때 덜 맞음 (도구, Defiance Vest) · 내 프라이즈가 더 많이 남았으면 → 40을 덜 맞는다
- 빈사 상대에게 무적 (도구, Panic Mask) · 남은 체력이 40 이하인 상대의 공격은 → 통하지 않는다
- 정해진 부적 (도구, Fairy Charm Grass·Fairy Charm Ability·Fairy Charm UB) · 페어리 포켓몬이 → 정해진 타입이나 특성, 울트라비스트인 GX와 EX에게 데미지를 받지 않는다. 상대 덱에 맞춰 골라 넣는다
- 약점 제거 (도구, Weakness Policy·Protective Goggles·Bubble Coat·Protective Orb·Metal Frying Pan) · 붙은 포켓몬이 → 약점을 잃는다. Bubble Coat는 맞으면 버려진다
- 가득 찬 체력이면 버팀 (도구, Focus Sash·Survival Brace) · 체력이 가득한 채 기절할 데미지를 받으면 → 체력 10으로 남고 버려진다
- 벤치에 있으면 안전 (도구, Bench Shield) · 붙은 포켓몬이 벤치에 있는 동안 → 공격의 데미지를 받지 않는다
- 효과만 막음 (도구, Bent Spoon·Stealthy Hood·Big Parasol·Metal Goggles) · 상대 공격이나 특성의 → 데미지 외 효과나 데미지 카운터를 받지 않는다. Big Parasol은 배틀 자리에 있으면 내 포켓몬 모두를 지킨다
- 서포트 효과를 막음 (도구, Leafy Camo Poncho·Moon & Sun Badge) · 상대 서포트의 효과가 → 붙은 VSTAR나 VMAX, 정해진 V에게 미치지 않는다. 끌어내기를 막는다
- 상태이상을 막음 (도구, Sparkling Robe·Ancient Booster Energy Capsule) · 붙은 포켓몬이 → 특수 상태에 걸리지 않는다
- 자기 반동을 막음 (도구, Protection Cube) · 붙은 포켓몬이 자기 기술로 입는 데미지를 → 막는다
- 적 조직을 막음 (도구, Silver Mirror) · 플라스마단 포켓몬의 공격을 → 받지 않는다
- 덱 버리기를 막음 (도구, Patrol Cap) · 배틀 자리에 있는 동안 → 상대 효과로 내 덱이 버려지지 않는다
- 네 가족의 배지 (도구, Snow Leaf Badge·Ribbon Badge·Elemental Badge) · 이브이 진화의 V에게만 붙이며 → 후퇴 비용과 약점 제거, 프라이즈 하나 감소, 비용 하나 감소처럼 짝마다 다른 이득을 준다

## 3. 맞거나 쓰러질 때 되갚는다

검색어: 가시, 폭탄, 유산, 보험

- 맞으면 데미지 카운터 (도구, Rocky Helmet·Punk Helmet·Dragon Talon·Rock Guard) · 배틀 자리에서 맞으면(기절해도) → 공격자에게 데미지 카운터를 올린다
- 한 번 터지는 폭탄 (도구, Deluxe Bomb·Bursting Balloon·Tremendous Bomb·Giant Bomb) · 맞으면(어떤 것은 180이나 240 이상 맞아야) → 6개에서 12개의 큰 반격을 하고 버려지거나, 상대 턴이 끝나면 사라진다
- 맞으면 상태이상 (도구, Poison Barb·Ear-Ringing Bell·Burning Scarf·Team Rocket's Hypnotizer) · 배틀 자리에서 맞으면 → 공격자가 독, 혼란, 화상, 잠듦에 걸린다
- 맞으면 에너지를 흩음 (도구, Rugged Helmet·Handheld Fan) · 맞으면 → 공격자의 에너지를 상대 손이나 벤치로 보낸다
- 맞으면 카드 이득 (도구, Lucky Helmet·Spirit Mask·Adversity Policy) · 맞으면 → 두세 장 뽑거나 상대가 손의 한 장을 버린다
- 쓰러지면 반격 (도구, Vengeful Punch·Spell Tag·Curse Powder·Cursed Shovel·Cursed Duster) · 공격으로 기절하면 → 데미지 카운터를 올리거나 상대 덱이나 손을 버린다
- 가득 찬 체력에서 한 방에 죽으면 (도구, Box of Disaster) · V가 체력이 가득한 채 한 번에 기절하면 → 공격자에게 데미지 카운터 8개를 올린다
- 쓰러지면 카드 찾기 (도구, Lucky Egg·Amulet of Hope·Farewell Bell·Reversal Trigger) · 공격으로 기절하면 → 일곱 장까지 뽑거나 아무 카드나 한 장에서 셋까지 찾는다
- 쓰러지면 에너지를 남김 (도구, Wishful Baton·Heavy Baton·Energy Pouch·Time Shard) · 기절하면 → 붙은 기본 에너지를 벤치로 옮기거나 손에 넣는다
- 쓰러진 동료의 에너지를 받음 (도구, Exp. Share·EXP.ALL) · 배틀 포켓몬이 기절하면 → 이 도구가 붙은 다른 포켓몬이 그 에너지 하나를 받는다. EXP.ALL은 한 번 쓰면 버려진다
- 쓰러지면 손으로 (도구, Rescue Scarf) · 공격으로 기절하면 → 그 포켓몬 카드가 손으로 돌아온다
- 프라이즈를 줄임 (도구, Life Dew·Lillie's Pearl) · 붙은 포켓몬이 기절하면 → 상대가 프라이즈를 한 장 덜 가져간다
- 작아지고 싸지는 거래 (도구, Island Challenge Amulet·Hero's Medal) · 체력이 100 줄어드는 대신 → 기절해도 상대가 프라이즈를 한 장 덜 가져간다
- 프라이즈를 연기로 날림 (도구, Billowing Smoke) · 공격으로 기절하면 → 상대가 가져갈 프라이즈가 손에 들어가지 않고 버려진다
- 잡으면 프라이즈 하나 더 (도구, Beast Bringer) · 내 프라이즈가 여섯 장 그대로일 때 붙은 울트라비스트로 GX나 EX를 잡으면 → 프라이즈를 한 장 더 가져간다

## 4. 턴마다 조금씩 이득을 준다

검색어: 회복, 에너지, 뽑기, 자동 진화, 열매

- 내 턴 끝마다 회복 (도구, Leftovers·Floral Crown) · 배틀 자리에 있으면 턴 끝마다 → 조금 회복한다
- 에너지를 붙이면 회복 (도구, Healing Scarf) · 손에서 에너지를 붙일 때마다 → 20을 회복한다
- 내 턴 끝에 에너지 (도구, Powerglass) · 배틀 자리에 있으면 내 턴 끝에 → 버린 기본 에너지 하나를 붙인다
- 내 턴 끝에 뽑기 (도구, Amulet Coin) · 배틀 자리에 있으면 내 턴 끝에 → 한 장 뽑는다
- 다치면 먹는 열매 (도구, Oran Berry·Gold Berry·Sitrus Berry·Emergency Jelly·Healing Berry) · 데미지 카운터가 정해진 수를 넘거나 체력이 낮아지면 턴 사이에 → 저절로 회복하고 버려진다. 언제 발동할지가 조건으로 정해져 있다
- 상태에 걸리면 먹는 열매 (도구, Lum Berry·Miracle Berry) · 특수 상태에 걸려 있으면 턴 사이에 → 모두 낫고 버려진다
- 저절로 진화 (도구, Star Piece·Team Aqua Belt·Team Magma Belt) · 벤치에서 다쳤거나(Star Piece) 조직 포켓몬이 배틀 자리에 있으면 턴 사이에 → 덱에서 다음 단계로 진화하고 버려진다
- 같은 도구끼리 에너지 통로 (도구, Energy Link) · 이 도구를 붙인 내 포켓몬 사이에서 → 에너지를 몇 번이든 옮긴다

## 5. 움직임을 돕거나 막는다

검색어: 후퇴, 상태 무시, 교체

- 후퇴를 가볍게 (도구, Air Balloon·Float Stone·Big Air Balloon·Rescue Board) · 붙은 포켓몬의 → 후퇴 비용이 줄거나 없어진다. Rescue Board는 체력이 30 이하이면 무료가 된다
- 후퇴에 쓴 에너지를 돌려받음 (도구, Dashing Pouch) · 후퇴하며 버린 에너지가 → 손으로 돌아온다
- 에너지 대신 도구를 버림 (도구, Balloon Berry) · 후퇴할 때 → 에너지를 버리지 않고 이 도구를 버린다
- 묶여도 후퇴 (도구, Escape Board) · 후퇴 비용이 하나 줄고 → 잠들거나 마비되어도 후퇴할 수 있다
- 묶여도 공격 (도구, Windup Arm) · 붙은 포켓몬이 → 잠들거나 마비되어도 공격할 수 있다
- 버려져도 돌아옴 (도구, U-Turn Board) · 후퇴 비용을 하나 줄이고 → 판에서 버려지면 손으로 돌아온다
- 둘 다 무겁게 (도구, Gravity Gemstone) · 배틀 자리에 있는 동안 → 양쪽 배틀 포켓몬의 후퇴 비용이 하나 는다
- 빠르지만 능력을 잃음 (도구, Energy Root) · 체력이 20 느는 대신 → 자기 포케파워와 포케바디를 못 쓴다

## 6. 새 기술이나 타입, 규칙을 준다

검색어: 기술머신, Z기술, 진화 전 기술, 타입 변경, 진화 도움

- 이번 턴만 쓰는 기술 (도구, Technical Machine: Blindside·Technical Machine: Fluorite) · 붙은 포켓몬이 카드에 적힌 기술을 쓸 수 있고 → 내 턴이 끝나면 버려진다. 어떤 포켓몬이든 상황에 맞는 기술을 하나 얻는다
- 무리 전용 기술서 (도구, Rapid Strike Scroll of Swirls·Single Strike Scroll of Scorn·Aqua Diffuser·Magma Pointer) · 정해진 무리의 포켓몬에 붙으면 → 카드에 적힌 기술을 계속 쓸 수 있다
- 전용 필살기 (도구, G Booster·Power Memory·Core Memory·레쿠쟈 Mega Rayquaza Cap) · 이름이 정해진 포켓몬에 붙으면 → 특별한 기술을 하나 더 쓴다
- 같은 기술 이름을 가진 자의 Z기술 (도구, Flyinium Z: Air Slash·Dragonium Z: Dragon Claw·Normalium Z: Tackle) · 붙은 포켓몬이 정해진 이름의 기술을 가졌으면 → 카드에 적힌 GX 기술을 쓸 수 있다. 게임에 한 번뿐인 GX를 평범한 포켓몬도 쓴다
- VSTAR 파워를 빌려 줌 (도구, Earthen Seal Stone) · 아무 V에 붙이면 → 카드에 적힌 VSTAR 파워를 쓸 수 있다. 게임에 한 번뿐인 기회를 다른 포켓몬이 쓴다
- 진화 전 기술을 기억 (도구, Memory Berry·Memory Capsule) · 붙은 포켓몬이 → 진화 전 단계의 기술도 쓴다. 옛 판본은 공격하면 버려진다
- 타입을 바꿈 (도구, Fighting Memory·Crystal Shard·Team Plasma Badge) · 붙은 포켓몬의 타입이나 소속이 → 정해진 것으로 바뀐다. Crystal Shard는 공격하면 버려지고, Fighting Memory는 실버디 GX에만 붙는다
- 메가진화해도 턴이 안 끝남 (도구, 리자몽 Charizard Spirit Link·그란돈 Groudon Spirit Link) · 정해진 포켓몬에 붙여 두면 → 메가진화나 원시회귀를 해도 내 턴이 끝나지 않는다. 진화 한 줄기마다 전용 도구가 있다(35종 안팎)
- 고대와 미래의 캡슐 (도구, Ancient Booster Energy Capsule·Future Booster Energy Capsule) · 고대 포켓몬이면 체력 60과 상태 면역을, 미래 포켓몬이면 → 후퇴 무료와 데미지 20을 얻는다

## 7. 상대를 방해하는 도구

검색어: 도구 무력화, 저주받은 도구, 능력 봉쇄

- 상대 도구를 끔 (도구, Tool Jammer) · 붙은 포켓몬이 배틀 자리에 있는 동안 → 상대 배틀 포켓몬의 도구가 효과를 잃는다
- 모두의 능력을 끔 (도구, Cessation Crystal) · 붙은 포켓몬이 배틀 자리에 있는 동안 → 양쪽 모두 포케파워와 포케바디를 쓸 수 없다
- 상대에게 붙이는 도구 (도구, Head Ringer Team Flare Hyper Gear·Jamming Net Team Flare Hyper Gear) · 상대 EX에게 붙인다 → 기술 비용이 하나 늘거나 데미지가 20 준다. 도구 자리까지 차지해 상대가 자기 도구를 못 붙인다
