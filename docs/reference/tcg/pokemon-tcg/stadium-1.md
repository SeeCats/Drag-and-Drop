# 포켓몬 카드 게임(Pokémon TCG) — 스타디움

다른 게임의 사례를 찾아보기 위한 자료다. 이 게임(KCUPDH)의 규칙이 아니다.

**출처**
GitHub 저장소 PokemonTCG/pokemon-tcg-data의 영어판 카드 데이터(cards/en, 177개 세트, 20,776장). 2026-12-28에 읽음. 문장은 새로 썼다. 포켓몬의 한국어 이름은 PokeAPI 이름표에서 가져왔다.

**다루는 범위**
스타디움 카드 202줄을 모두 읽었다. 스타디움은 한 장만 놓이고 두 사람 모두에게 작용하며, 다른 이름의 스타디움이 나오면 버려진다. 그래서 내 덱만 이득을 보도록 짜거나 상대 것을 덮어 없애는 데 쓴다. 동전을 쓰는 스타디움은 coin-2에 있다. 전체 카드 글 28,350개에서 똑같거나 숫자, 타입, 어순만 다른 것을 합쳐 약 7,400줄로 줄인 뒤 주제별로 나누어 읽었다. 같은 게임의 다른 주제는 이 폴더의 다른 파일에 있다.

**빠진 것**
아무 조건 없이 데미지만 주는 기술은 뺐다. 숫자나 타입만 다른 카드는 대표 카드 한두 장으로 묶었다.

**읽는 법**
`이름 (종류, 대표 카드) · 조건 → 효과`. 이름은 이 자료에서 붙인 것이고, 대표 카드는 한국어 포켓몬 이름 뒤에 영어 카드 이름을 적었다. 같은 이름의 카드가 여러 장 있으므로 그 이름의 모든 카드가 이 효과를 가진 것은 아니다. 옛 카드와 지금은 쓰지 않는 규칙도 함께 실었다. 종류 가운데 "기술"은 포켓몬이 자기 턴에 에너지를 갖추고 쓰는 공격, "특성·포케파워·포케바디·포켓몬 파워"는 공격과 따로 쓰거나 저절로 작용하는 능력(시대마다 이름이 다르다)이다. "아이템"에는 구분이 없던 시절의 트레이너 카드도 넣었다.

**기본 규칙**
두 사람이 60장 덱으로 겨룬다. 앞에서 싸우는 배틀 포켓몬 한 마리와 뒤에서 기다리는 벤치 포켓몬(보통 다섯 마리까지)을 둔다. 한 턴에 에너지 카드 한 장을 손에서 붙일 수 있고, 기술을 쓰면 그 턴이 끝난다. 처음에 덱에서 여섯 장을 프라이즈로 엎어 두고, 상대 포켓몬을 기절시킬 때마다 한 장(강한 카드는 두세 장)을 가져온다. 프라이즈를 모두 가져오거나, 상대에게 남은 포켓몬이 없거나, 상대가 턴 시작에 뽑을 카드가 없으면 이긴다. 데미지 카운터 1개는 데미지 10이다. 기본 포켓몬 위에 1진화, 2진화 카드를 겹쳐 키운다. 후퇴는 정해진 만큼 에너지를 버리고 벤치와 바꾸는 것이다. 아이템은 한 턴에 몇 장이든, 서포트는 한 장만 쓴다. 스타디움은 두 사람 모두에게 작용하며 하나만 놓인다. 도구는 포켓몬 하나에 하나 붙인다. 특수 상태는 잠듦(공격과 후퇴 불가, 턴 사이에 동전으로 깸), 마비(한 턴 공격과 후퇴 불가), 혼란(공격할 때 동전 뒷면이면 실패하고 자기가 다침), 독과 화상(턴 사이에 데미지)이다.

---

## 1. 두 사람이 턴마다 한 번씩 쓴다

검색어: 공용 이득, 드로우, 탐색, 회복, 에너지 회수

- 버리고 뽑기 (스타디움, Scorched Earth·Prism Tower·Cycling Road·Tower of Darkness·Mystery Garden) · 각자 턴에 한 번 정해진 카드를 버리면 → 한두 장을 뽑는다. 맞는 에너지나 카드를 쓰는 쪽만 득을 본다
- 손이 적으면 채움 (스타디움, Rose Tower) · 각자 턴에 한 번 → 손이 석 장이 될 때까지 뽑는다
- 많이 뽑고 턴 끝 (스타디움, Tropical Beach·Jubilife Village) · 각자 턴에 한 번 일곱 장까지 채우거나 손을 섞고 다섯 장을 뽑는 대신 → 그 턴이 끝난다
- 뽑고 버리기 (스타디움, Holon Ruins) · 델타종 포켓몬이 있는 사람은 턴에 한 번 → 한 장 뽑고 한 장 버린다
- 손을 보여 주고 뽑기 (스타디움, Ancient Ruins) · 이번 턴에 서포트를 쓰지 않았고 손을 보여 줘서 서포트가 없으면 → 한 장 뽑는다. 손이 막힌 사람을 돕는다
- 서포트를 쓴 턴의 덤 (스타디움, Team Rocket's Factory·Community Center) · 이번 턴에 (정해진) 서포트를 썼으면 → 두 장 뽑거나 내 포켓몬 모두를 조금 회복한다
- 버리고 찾기 (스타디움, Viridian Forest·Giant Hearth) · 각자 턴에 한 번 손의 카드를 버리면 → 덱에서 기본 에너지나 불 에너지 둘을 찾는다
- 정해진 카드 찾기 (스타디움, Town Store·Ultra Space·Turffield Stadium·Spikemuth Gym) · 각자 턴에 한 번 → 도구, 울트라비스트, 진화한 풀 포켓몬, 특정 인물의 포켓몬을 덱에서 찾는다
- 벤치로 부르기 (스타디움, Brooklet Hill·Artazon·Stormy Mountains·Fossil Quarry) · 각자 턴에 한 번 → 조건에 맞는 기본 포켓몬을 덱에서 벤치에 놓는다
- 벤치로 부르고 턴 끝 (스타디움, Lumiose City·Pokémon Research Lab) · 덱에서 포켓몬을 벤치에 놓으면 → 그 턴이 끝난다
- 진화 카드와 에너지 교환 (스타디움, Mystery Zone) · 손에 진화 카드가 있으면 덱에서 기본 에너지를 찾고 → 진화 카드 한 장을 덱에 넣는다
- 덱 석 장을 버리고 아이템 건지기 (스타디움, PokéStop) · 각자 턴에 한 번 덱 위 석 장을 버리고 → 그 안의 아이템만 손에 넣는다
- 덱 위 확인 (스타디움, Primordial Altar·Radio Tower) · 각자 턴에 한 번 덱 위를 보고 → 버릴 수 있거나 그대로 둔다
- 손을 덱 위로 (스타디움, Academy at Night) · 각자 턴에 한 번 → 손의 카드 한 장을 덱 위에 올린다. 상대의 손 버리기를 피하거나 다음 뽑기를 정한다
- 버린 에너지 회수 (스타디움, Training Court·Mt. Coronet·Levincia·Power Plant) · 각자 턴에 한 번 → 버린 기본 에너지(강철이나 번개는 둘)를 손에 넣는다. Power Plant의 옛 판본은 손의 에너지와 맞바꾼다
- 특수 에너지를 안 쓰면 회수 (스타디움, Power Tree) · 버린 카드에 특수 에너지가 없을 때만 → 기본 에너지 하나를 되찾는다
- 버린 에너지를 붙이고 다침 (스타디움, Magma Basin) · 각자 턴에 한 번 버린 불 에너지를 벤치의 불 포켓몬에 붙이면 → 데미지 카운터 2개를 받는다
- 에너지 옮기기 (스타디움, Stark Mountain·Ultimate Zone) · 각자 턴에 → 불이나 격투 에너지, 또는 아르세우스에게 가는 에너지를 옮긴다. Ultimate Zone은 몇 번이든 된다
- 도구 거두기 (스타디움, Shopping Center) · 각자 턴에 한 번 → 내 포켓몬의 도구를 손으로 가져온다
- 교대시키기 (스타디움, Surfing Beach) · 각자 턴에 한 번 → 물 포켓몬끼리 자리를 바꾼다
- 회복 (스타디움, Pokémon Center·Rough Seas·Crystal Cave·Moonlit Hill) · 각자 턴에 한 번 → 벤치 하나나 정해진 타입 전부를 회복시킨다. Moonlit Hill은 에너지를 버려야 한다
- 여섯을 채우면 회복 (스타디움, Champions Festival) · 포켓몬을 여섯 마리 모두 놓은 사람은 턴에 한 번 → 모두 10씩 회복한다
- 깨우며 회복 (스타디움, All-Night Party) · 배틀 포켓몬이 잠들어 있으면 턴에 한 번 → 깨우고 30을 회복한다
- 상대 손 보기 (스타디움, Lavender Town) · 각자 턴에 한 번 → 상대 손을 공개시킨다
- 진화를 두 단계까지 (스타디움, Grand Tree) · 각자 턴에 한 번 덱에서 1진화를 올리고 → 이어서 2진화까지 올린다. 첫 턴이나 막 놓은 포켓몬에는 안 된다. 덱에 한 장만 넣는 카드다
- 화석을 기본으로 (스타디움, Strange Cave·Underground Lake) · 각자 턴에 한 번 → 손이나 버린 카드의 화석 포켓몬을 진화 없이 벤치에 놓는다

## 2. 정해진 무리만 강하게 한다

검색어: 타입 강화, 체력, 비용, 후퇴, 약점

- 데미지 증가 (스타디움, Devoured Field·Fighting Stadium·Practice Studio·Postwick·Misty's Cerulean City Gym) · 정해진 타입, 단계, 인물의 포켓몬이 → 10에서 40을 더 준다
- 지고 있으면 더 세게 (스타디움, Martial Arts Dojo) · 격투 에너지가 붙은 포켓몬이 10을 더 주고 → 프라이즈가 상대보다 많이 남은 사람은 40을 더 준다
- 데미지 감소 (스타디움, Full Metal Lab·Aether Paradise Conservation Area·Lake Acuity·Granite Cave·Circhester Bath) · 정해진 포켓몬(강철, 기본 풀과 번개, 특정 에너지, 기본 전부)이 → 20이나 30 덜 맞는다
- 체력 증가 (스타디움, Lively Stadium·Training Center·Aspertia City Gym·Snowpoint Temple·Low Pressure System·Rocket's Hideout) · 기본, 진화, 무색, 로켓단 같은 정해진 포켓몬의 → 체력이 는다
- 체력 감소 (스타디움, Gravity Mountain) · 양쪽 2진화 포켓몬의 → 체력이 30 준다. 놓는 순간 다친 2진화가 쓰러지기도 한다
- 비용 감소와 증가 (스타디움, Dimension Valley·Thunder Mountain ◇·Pokémon League Headquarters·Wondrous Labyrinth ◇·Nighttime Mine) · 초나 번개는 비용이 하나 줄고 → 기본, 페어리가 아닌 포켓몬, 테라 포켓몬은 하나 는다
- 후퇴를 가볍게 (스타디움, Skyarrow Bridge·Fairy Garden·Altar of the Moone·Dark City·Tower of Waters·N's Castle) · 기본 포켓몬이나 정해진 에너지, 타입, 무리의 → 후퇴 비용이 줄거나 없어진다
- 후퇴를 무겁게 (스타디움, Mount Lanakila·Galar Mine·Team Aqua's Secret Base·The Rocket's Training Gym·Calamitous Wasteland) · 기본 포켓몬이나 모든 배틀 포켓몬, 우리 조직이 아닌 포켓몬의 → 후퇴 비용이 는다
- 고라파덕 전용 휴양지 (스타디움, Paradise Resort) · 양쪽의 Psyduck만 → 후퇴 비용이 하나 준다
- 약점 제거 (스타디움, Altar of the Sunne·Shadow Circle·Plasma Frigate·Sunyshore City Gym·Holon Legacy) · 정해진 타입이나 에너지가 붙은 포켓몬이 → 약점을 잃는다. Holon Legacy는 델타종의 약점을 없애는 대신 포케파워를 막는다
- 상성 전체를 고침 (스타디움, Ancient Tomb·Lake Boundary·Ruins of Alph·Resistance Gym) · 모든 포켓몬의 → 약점이나 저항을 없애거나, 배수를 두 배로 통일하거나, 저항을 20 깎는다
- 상태 면역 (스타디움, Festival Grounds·Steel Shelter·Sidney's Stadium) · 에너지가 붙은 포켓몬이나 강철, 악 포켓몬이 → 특수 상태에 걸리지 않는다
- 진화 전 기술 (스타디움, Shrine of Memories·Meteor Falls) · 양쪽의 진화 포켓몬이 → 진화 전 단계의 기술도 쓸 수 있다
- 장소가 기술을 줌 (스타디움, Rocket's Tricky Gym·Holon Lake) · 이름에 Dark나 Rocket's가 있는 포켓몬, 또는 델타종이 → 자기 기술 대신 스타디움에 적힌 기술을 쓸 수 있다
- 기본 에너지에 색을 더함 (스타디움, Holon Research Tower) · 델타종에 붙은 기본 에너지가 → 원래 타입과 강철을 겸한다
- 빨리 진화 (스타디움, Forest of Giant Plants·Forest of Vitality·Broken Time-Space) · 풀 포켓몬(Broken Time-Space는 모두)이 → 놓거나 진화한 턴에도 진화할 수 있다
- 에너지를 붙이면 회복 (스타디움, Dawn Stadium·Pokémon Park·Island Cave) · 정해진 포켓몬에 손의 에너지를 붙이면 → 데미지나 상태가 조금 낫는다
- 진화하면 회복 (스타디움, Wyndon Stadium·Battle Tower·Viridian City Gym) · VMAX로 진화하거나, 레벨업하거나, 특정 인물의 포켓몬이 진화하면 → 회복한다
- 회복량 두 배 (스타디움, Legendary Trench) · 누구 것이든 포켓몬이 회복하면 → 회복량이 두 배가 된다
- 프라이즈를 줄여 줌 (스타디움, Legendary Summit·Black Market ◇) · 무색 포켓몬이나 악 에너지가 붙은 악 포켓몬이 공격으로 기절하면 → 상대가 프라이즈를 한 장 덜 가져간다
- 관장의 체육관 (스타디움, Saffron City Gym·Cerulean City Gym·Celadon City Gym·Cinnabar City Gym·Pewter City Gym) · 이름에 그 관장이 들어간 포켓몬만 → 에너지 거두기, 가벼운 후퇴, 상태 치료, 물에 대한 약점 무시, 저항 무시를 얻는다

## 3. 능력과 도구, 회복을 끈다

검색어: 특성 봉쇄, 도구 무효, 회복 금지

- 기본 포켓몬의 능력 끔 (스타디움, Silent Lab·Space Center) · 판, 손, 버린 카드에 있는 기본 포켓몬이 → 특성(포케바디)을 잃는다
- 진화 포켓몬의 능력 끔 (스타디움, Legendary Pyroduct·Battle Frontier) · 진화한 포켓몬(Battle Frontier는 무색, 악, 강철만)이 → 특성을 잃는다
- 규칙 카드의 능력 끔 (스타디움, Path to the Peak·Power Plant) · V, GX, EX처럼 규칙 상자가 있는 포켓몬이 → 특성을 잃는다
- 무색 포켓몬의 능력 끔 (스타디움, Team Rocket's Watchtower) · 양쪽 무색 포켓몬이 → 특성을 잃는다
- 작은 포켓몬의 능력 끔 (스타디움, Mt. Moon) · 최대 체력이 70보다 작은 포켓몬은 → 포케파워를 쓸 수 없다
- 도구 끔 (스타디움, Lysandre Labs·Jamming Tower) · 양쪽의 모든 도구가 → 효과를 잃는다
- 특수 에너지 끔 (스타디움, Crystal Beach) · 둘 이상을 내는 특수 에너지가 → 무색 하나만 낸다
- 회복 금지 (스타디움, Dyna Tree Hill) · 양쪽 모두 → 포켓몬을 회복할 수 없다
- 버린 카드 회수 금지 (스타디움, Pokémon Tower) · 버린 카드가 → 어떤 효과로도 손에 돌아오지 않는다
- 스타디움끼리의 자폭 (스타디움, Chaotic Swell) · 누구든 새 스타디움을 내면 → 이것을 버리고 새 스타디움도 효과 없이 버려진다. 한 번 막아 주는 방패다
- 에너지 파괴에 세금 (스타디움, No Removal Gym·Ecogym) · 에너지를 떼는 카드를 쓰려면 손을 두 장 버려야 하거나 → 떼인 에너지가 주인 손으로 돌아온다
- 빈사 포켓몬의 공격 금지 (스타디움, Blizzard Town) · 남은 체력이 40 이하인 포켓몬은 → 공격할 수 없다
- 무색 공격 약화 (스타디움, Sprout Tower) · 무색 포켓몬이 주는 데미지가 → 30 준다
- 진화해도 상태가 남음 (스타디움, Sea of Nothingness·Dizzying Valley·Full Flame) · 진화해도 → 특수 상태(또는 혼란, 화상)가 낫지 않는다. Full Flame은 화상 데미지도 두 배로 한다
- 교체하면 독을 물려줌 (스타디움, Dust Island) · 트레이너 카드로 독에 걸린 배틀 포켓몬을 바꾸면 → 새로 나온 포켓몬이 그 상태를 이어받는다

## 4. 벤치를 지키거나 좁히거나 넓힌다

검색어: 벤치 보호, 벤치 제한, 벤치 확장

- 벤치 보호 (스타디움, Mountain Ring·Sky Pillar·Battle Cage) · 양쪽 벤치가 → 공격의 데미지나 효과를 받지 않는다. Battle Cage는 데미지 카운터 올리기만 막는다
- 벤치 여덟 자리 (스타디움, Sky Field·Area Zero Underdepths) · 벤치를 여덟까지 놓을 수 있고(Area Zero Underdepths는 테라 포켓몬이 있는 사람만) → 스타디움이 사라지면 다섯만 남기고 버린다. 상대가 스타디움을 바꾸는 것이 공격이 된다
- 벤치 줄이기 (스타디움, Collapsed Stadium·Giant Stump·Narrow Gym) · 벤치가 넷이나 셋으로 줄고 → 넘친 포켓몬을 버리거나 손으로 돌린다. 짐이 된 내 포켓몬을 치우는 데도 쓴다
- 규칙 카드에게서 보호 (스타디움, Neutralization Zone) · 규칙 상자가 없는 포켓몬이 → 상대 ex와 V의 데미지를 받지 않는다. 버려지면 되찾을 수 없다
- 서로 공격이 한 번 무효 (스타디움, Holon Circle) · 누구든 배틀 포켓몬이 공격하면 → 그 공격이 통째로 막히고 이 카드가 버려진다

## 5. 있는 것만으로 상처나 벌을 준다

검색어: 지속 피해, 벌칙, 세금

- 턴 사이마다 상처 (스타디움, Shrine of Punishment·Desert Ruins·Cursed Stone·Faded Town) · 턴 사이마다 → GX와 EX, 체력 100 이상 ex, 포케파워를 가진 포켓몬, 메가진화에 데미지 카운터가 오른다
- 독을 독하게 (스타디움, Virbank City Gym·Perilous Jungle) · 독에 걸린 포켓몬이 → 턴 사이에 데미지 카운터를 2개 더 받는다. Perilous Jungle은 악 포켓몬을 뺀다
- 벤치에 놓으면 다침 (스타디움, Gapejaw Bog·Miasma Valley·Risky Ruins·Team Magma's Secret Base) · 손에서 기본 포켓몬을 벤치에 놓으면 → 데미지 카운터 2개를 받는다. 정해진 타입이나 조직은 빠진다
- 진화하면 다침 (스타디움, Po Town·Galactic HQ) · 손에서 진화시키면 → 데미지 카운터 2개나 3개를 받는다
- 에너지를 붙이면 다침 (스타디움, Old Cemetery·Frozen City·Calamitous Snowy Mountain) · 손에서 에너지를 붙이면(정해진 타입은 빼고) → 데미지 카운터 2개를 받는다
- 벤치로 물러나면 다침 (스타디움, Spikemuth) · 내 턴에 배틀 포켓몬이 벤치로 가면 → 데미지 카운터 2개를 받는다
- 손이 많으면 버림 (스타디움, Championship Arena) · 턴이 끝날 때 손이 여덟 장 이상이면 → 일곱 장까지 버린다
- 기절하면 로스트존으로 (스타디움, Lost City) · 기절한 포켓몬이 버려지지 않고 → 되찾을 수 없는 로스트존으로 간다
- 로스트존 여섯이면 승리 (스타디움, Lost World) · 상대의 로스트존에 상대 포켓몬이 여섯 장 이상 있으면 → 내 턴에 게임에서 이기겠다고 선언할 수 있다. 프라이즈와 다른 승리 길이다
- 후퇴 에너지를 손으로 (스타디움, Skaters' Park) · 후퇴할 때 버릴 기본 에너지가 → 손으로 돌아온다

## 6. 놓는 방향이나 놓는 방법이 특별하다

검색어: 방향 스타디움, 조건부 설치, 보호받는 스타디움

- 방향을 고르는 스타디움 (스타디움, Parallel City·Reverse Valley·Chaos Tower) · 놓을 때 어느 쪽을 누구에게 향하게 할지 정하고 → 두 사람이 서로 다른 효과를 받는다. 한쪽은 벤치가 셋으로 줄고 다른 쪽은 풀, 불, 물 포켓몬의 공격이 약해지는 식이다
- 다른 스타디움을 딛고 놓음 (스타디움, 플라엣테 Ange Floette) · 놓인 Prism Tower를 버려야만 놓을 수 있고 → 같은 턴에 이어서 놓을 수 있다. 정해진 메가진화의 체력을 150 늘린다
- 건드릴 수 없는 스타디움 (스타디움, Heat Factory ◇·Life Forest ◇) · 아이템과 서포트의 효과로 치울 수 없고 → 턴마다 세 장 뽑기나 60 회복처럼 강한 효과를 준다. 덱에 한 장뿐이며 버려지면 로스트존으로 간다
