# 포켓몬 카드 게임(Pokémon TCG) — 아이템과 서포트

다른 게임의 사례를 찾아보기 위한 자료다. 이 게임(KCUPDH)의 규칙이 아니다.

**출처**
GitHub 저장소 PokemonTCG/pokemon-tcg-data의 영어판 카드 데이터(cards/en, 177개 세트, 20,776장). 2026-12-28에 읽음. 문장은 새로 썼다. 포켓몬의 한국어 이름은 PokeAPI 이름표에서 가져왔다.

**다루는 범위**
아이템과 서포트, 구분이 없던 시절의 트레이너, 로켓단 비밀 머신, 기술머신 850줄을 모두 읽었다. 아이템은 한 턴에 몇 장이든 쓰고 서포트는 한 장만 쓴다. 옛 서포트는 쓴 뒤 배틀 포켓몬 옆에 두었다가 턴이 끝날 때 버린다. 동전을 쓰는 것은 coin-2에, 로스트존과 퀴즈 카드는 special-win-1에 있다. 전체 카드 글 28,350개에서 똑같거나 숫자, 타입, 어순만 다른 것을 합쳐 약 7,400줄로 줄인 뒤 주제별로 나누어 읽었다. 같은 게임의 다른 주제는 이 폴더의 다른 파일에 있다.

**빠진 것**
아무 조건 없이 데미지만 주는 기술은 뺐다. 숫자나 타입만 다른 카드는 대표 카드 한두 장으로 묶었다.

**읽는 법**
`이름 (종류, 대표 카드) · 조건 → 효과`. 이름은 이 자료에서 붙인 것이고, 대표 카드는 한국어 포켓몬 이름 뒤에 영어 카드 이름을 적었다. 같은 이름의 카드가 여러 장 있으므로 그 이름의 모든 카드가 이 효과를 가진 것은 아니다. 옛 카드와 지금은 쓰지 않는 규칙도 함께 실었다. 종류 가운데 "기술"은 포켓몬이 자기 턴에 에너지를 갖추고 쓰는 공격, "특성·포케파워·포케바디·포켓몬 파워"는 공격과 따로 쓰거나 저절로 작용하는 능력(시대마다 이름이 다르다)이다. "아이템"에는 구분이 없던 시절의 트레이너 카드도 넣었다.

**기본 규칙**
두 사람이 60장 덱으로 겨룬다. 앞에서 싸우는 배틀 포켓몬 한 마리와 뒤에서 기다리는 벤치 포켓몬(보통 다섯 마리까지)을 둔다. 한 턴에 에너지 카드 한 장을 손에서 붙일 수 있고, 기술을 쓰면 그 턴이 끝난다. 처음에 덱에서 여섯 장을 프라이즈로 엎어 두고, 상대 포켓몬을 기절시킬 때마다 한 장(강한 카드는 두세 장)을 가져온다. 프라이즈를 모두 가져오거나, 상대에게 남은 포켓몬이 없거나, 상대가 턴 시작에 뽑을 카드가 없으면 이긴다. 데미지 카운터 1개는 데미지 10이다. 기본 포켓몬 위에 1진화, 2진화 카드를 겹쳐 키운다. 후퇴는 정해진 만큼 에너지를 버리고 벤치와 바꾸는 것이다. 아이템은 한 턴에 몇 장이든, 서포트는 한 장만 쓴다. 스타디움은 두 사람 모두에게 작용하며 하나만 놓인다. 도구는 포켓몬 하나에 하나 붙인다. 특수 상태는 잠듦(공격과 후퇴 불가, 턴 사이에 동전으로 깸), 마비(한 턴 공격과 후퇴 불가), 혼란(공격할 때 동전 뒷면이면 실패하고 자기가 다침), 독과 화상(턴 사이에 데미지)이다.

---

## 1. 카드를 뽑는다

검색어: 드로우, 손 갈기, 조건부 드로우

- 조건 없는 뽑기 (아이템·서포트, Bill·Cheren) · 두 장이나 석 장을 → 뽑는다
- 손을 버리고 새로 (서포트, Professor Juniper·Professor Oak·Carmine) · 손을 전부 버리고 → 다섯이나 일곱 장을 뽑는다. 다른 카드를 먼저 다 쓰고 낸다
- 손을 섞고 새로 (서포트, Shauna·Professor Oak's Research) · 손을 덱에 섞고 → 다섯 장 안팎을 뽑는다. 아낄 카드를 잃지 않는다
- 정해진 수까지 채움 (아이템·서포트, Bianca·Bicycle·Professor Birch·Surfer) · 손이 네 장에서 여덟 장이 될 때까지 → 뽑는다. 아이템을 많이 써 손을 비우는 덱에 좋다
- 턴이 끝나는 큰 뽑기 (아이템·서포트, 로토무 Rotom Bike·Professor Oak's Hint·Katy·Steven's Resolve·Camping Gear) · 많이 뽑거나 원하는 카드를 찾는 대신 → 그 턴이 끝난다
- 턴 끝에 뽑기 (서포트, Blue's Tactics) · 쓴 순간이 아니라 이 턴이 끝날 때 → 여덟 장까지 뽑는다. 손을 다 쓰고 공격까지 마친 뒤 채운다
- 많이 뽑되 턴 끝에 정산 (서포트, Lillie's Full Force·Amarys) · 네 장을 뽑되 턴 끝에 손이 셋(다섯) 이상이면 → 두 장만 남기거나 전부 버린다. 그 턴 안에 써야 한다
- 버린 만큼 뽑기 (서포트, Milo·Roxie·Felicity's Drawing·Juggler·Gwynn·Sophocles) · 손의 카드(때로는 정해진 종류)를 한두 장 버리면 → 두세 배로 뽑는다
- 맞는 카드를 버리면 한 장 더 (서포트, Team Magma Grunt·Rocket's Mission·Roller Skater·Holon Adventurer) · 한 장 버리고 석 장 뽑되 → 버린 것이 우리 조직이나 에너지, 델타종이면 더 뽑는다
- 한 장만 남기고 새로 (서포트, Kamado·Professor Rowan) · 손의 한 장을 고르고 나머지를 버리거나 섞은 뒤 → 네 장을 뽑는다
- 덱 밑에 두고 뽑기 (서포트, Kofu·Dendra·Caitlin·Brassius) · 손의 카드를 덱 밑(또는 덱 속)에 두고 → 같은 수나 그보다 많이 뽑는다
- 덱 밑에서 뽑기 (서포트, Looker·Underground Expedition·Ingo & Emmet) · 덱 맨 밑에서 → 뽑거나 고른다. Ingo & Emmet은 덱 윗장을 보고 위에서 뽑을지 밑에서 뽑을지 정한다
- 상황이 맞으면 두 장 더 (서포트, Gym Trainer·Schoolboy·Doctor·Falkner·Samson Oak·Iscan) · 두 장을 뽑고 지난 턴에 내 포켓몬이 기절했거나, 상대 프라이즈가 홀수이거나, 상대가 VMAX이거나, 스타디움이 있으면 → 두 장 더 뽑는다. 같은 틀에 조건만 다른 카드가 열 종이 넘는다
- 후공 첫 턴이면 더 (서포트, Dancer·Parasol Lady·Lillie) · 후공의 첫 턴(Lillie는 내 첫 턴)이면 → 훨씬 많이 뽑는다
- 프라이즈 상황에 따라 여덟 장 (서포트, Lacey·Lillie's Determination·Cynthia's Ambition·Bruno) · 손을 섞고 뽑는데 상대 프라이즈가 셋 이하, 내 프라이즈가 여섯 그대로, 또는 지난 턴에 동료를 잃었으면 → 더 많이 뽑는다
- 홀로 남으면 여덟 장 (서포트, Kabu·Grusha·Team Rocket's Ariana) · 배틀 포켓몬 하나뿐이거나, 내 포켓몬에 에너지가 하나도 없거나, 모두 같은 조직이면 → 더 많이 뽑는다
- 상대 판을 세어 뽑기 (서포트, Steven's Advice·Erika's Hospitality·Honey·Jett·Lass's Special) · 상대 포켓몬(전체, V, 메가진화, 벤치의 기본) 하나마다 → 한 장 뽑는다. 상대가 판을 넓힐수록 이득이다
- 양쪽 벤치를 세어 뽑기 (서포트, Colress·Brandon) · 양쪽 벤치 수만큼 → 뽑는다. 최대 열 장이다
- 상대 손만큼 뽑기 (서포트, Copycat·Battle Reporter·Zisu·Holon Scientist) · 상대 손과 같은 수(또는 한 장 많게) → 뽑는다
- 상대 손을 보고 종류를 세어 뽑기 (서포트, Emma·Clive·Acerola's Premonition) · 상대 손을 공개시켜 → 포켓몬이나 서포트, 트레이너 한 장마다 한두 장 뽑는다
- 상대 손의 아이템을 치우고 뽑기 (서포트, Ghetsis) · 상대 손의 아이템을 모두 덱에 섞고 → 그 수만큼 뽑는다
- 쓸수록 커지는 (서포트, Whitney) · 한 장을 뽑고 버린 카드에 같은 카드가 있을 때마다 → 두 장씩 더 뽑는다
- 동료의 색만큼 (서포트·아이템, Blaine's Last Stand·Awakening Drum) · 내 판의 불 포켓몬마다 두 장, 고대 포켓몬마다 → 한 장 뽑는다
- 상대도 함께 뽑음 (서포트, Cheerleader's Cheer·Erika·Wallace·Computer Error) · 내가 여러 장 뽑고 → 상대도 원하면 뽑는다. 상대가 뽑으면 내가 한 장 더 뽑거나, 내 턴이 끝나는 판본도 있다
- 뽑으면서 공격 강화 (서포트, Professor Kukui·Buck's Training) · 두 장 뽑고 → 이번 턴 데미지가 10이나 20 는다
- 둘 중 하나 고르기 (서포트, Tate & Liza·Giovanni's Scheme·Serena·Kieran) · 뽑기와 교체, 뽑기와 데미지, 뽑기와 끌어내기처럼 → 한 카드의 두 효과 가운데 하나를 고른다
- 아이템 비용을 추가로 내면 더 (서포트, Cynthia & Caitlin·Mallow & Lana·Guzma & Hala·Red & Blue·Bellelba & Brycen-Man·Sabrina & Brycen) · 태그팀 서포트는 기본 효과가 있고 쓸 때 손을 한 장에서 다섯 장 더 버리면 → 둘째 효과까지 얻는다. 낼지 말지를 고른다
- 마지막 한 장일 때만 (서포트, Archie's Ace in the Hole·Cassiopeia·Gladion's Final Battle·Rapid Strike Style Mustard·Brandon) · 이 카드가 손의 마지막 한 장일 때만 쓸 수 있고 → 진화 포켓몬을 바로 벤치에 놓고 다섯 장 뽑거나, 아무 카드 둘을 찾거나, 80을 더한다. 손을 비우는 것이 준비다
- 손에 이것뿐이어야 (아이템, Blaine's Last Resort·Mail from Bill) · 손에 다른 카드가 없거나 다섯 장보다 적을 때만 → 뽑을 수 있다
- 세 장을 다 버려야 쓰는 (서포트, Morgan) · Dana, Evelyn, Nita 세 서포트를 손에서 버려야 쓸 수 있고 → 덱 위 열두 장에서 나온 에너지를 모두 붙인다. 세트를 모으는 카드다
- 쓰고 나면 트레이너를 더 못 씀 (아이템, Professor Elm·PokéGear·Time Capsule) · 일곱 장을 뽑거나 카드를 찾는 대신 → 이번 턴에 트레이너 카드를 더 쓸 수 없다. 턴의 마지막에 쓴다
- 손을 값으로 통째로 냄 (아이템·서포트, Rose·Giovanni's Last Resort·Peony) · 버린 에너지 둘을 VMAX에 붙이거나, 이름에 Giovanni가 있는 포켓몬을 완전히 고치거나, 트레이너 둘을 찾는 대신 → 손을 전부 버린다
- 버리고 싶은 만큼 버리고 뽑기 (아이템·서포트, Secret Mission·Psychic's Third Eye·Naveen·Sightseer) · 손에서 원하는 만큼 버리고 → 같은 수만큼, 또는 손이 다섯 장이 될 때까지 뽑는다. 앞의 둘은 상대 손까지 본다
- 뽑고 나서 되돌림 (아이템·서포트, Mary·Professor Oak's Visit·TV Reporter) · 두세 장을 뽑은 뒤 → 손의 한두 장을 덱에 넣거나 덱 밑에 두거나 버린다. 뽑은 것까지 보고 고른다

## 2. 덱에서 원하는 카드를 찾는다

검색어: 서치, 볼, 조건부 탐색, 공개

- 포켓몬 찾기 (아이템, Ultra Ball·Master Ball·Mysterious Treasure·Quick Ball) · 손의 카드를 한두 장 버리면 → 덱에서 포켓몬을 찾는다. ACE SPEC인 Master Ball은 값이 없다
- 손과 맞바꿔 찾기 (아이템, Pokémon Communication·Pokémon Trader·Perrin) · 손의 포켓몬을 덱에 넣고 → 다른 포켓몬을 찾는다
- 덱 위에서만 찾기 (아이템, Great Ball·Pokégear 3.0·Energy Loto·Bug Catching Set·Tool Box) · 덱 위 일곱 장 안에서 → 정해진 종류를 찾는다. 없으면 실패한다
- 덱 밑에서 찾기 (아이템, Dusk Ball) · 덱 밑 일곱 장에서 → 포켓몬 하나를 찾는다
- 특징으로 찾기 (아이템, Level Ball·Heavy Ball·Feather Ball·Poké Pad·Net Ball) · 체력 90 이하, 후퇴 비용 셋 이상, 후퇴 비용 없음, 규칙 상자 없음, 특정 타입처럼 → 조건에 맞는 포켓몬만 찾는다
- 판과 이름을 맞춰 찾기 (아이템, Repeat Ball·Love Ball·Friend Ball·Familiar Bell) · 내 판, 상대 판, 버린 카드에 있는 것과 같은 이름이나 타입의 포켓몬을 → 찾는다
- 이미 썼으면 못 씀 (아이템, Luxury Ball) · 아무 포켓몬이나 찾지만 버린 카드에 같은 카드가 있으면 → 쓸 수 없다. 사실상 한 번뿐이다
- 나올 때까지 넘기기 (아이템, Fast Ball·Random Receiver·Quick Ball) · 정해진 종류가 나올 때까지 덱을 펼쳐 → 그 카드를 갖고 나머지를 섞는다. 무엇이 나올지 고를 수 없다
- 아무 카드나 (아이템·서포트, Computer Search·Red's Challenge·Teammates·Twins) · 손을 두 장 버리거나, 동료가 기절했거나, 지고 있을 때 → 덱에서 아무 카드나 한두 장 찾는다
- 종류별로 한 장씩 (아이템·서포트, Secret Box·Larry's Skill·Rosa·Castaway·Dawn) · 서로 다른 종류(아이템, 도구, 서포트, 스타디움 또는 기본, 1진화, 2진화)를 → 한 장씩 찾는다
- 무리만 찾기 (아이템·서포트, Techno Radar·Cyrano·Cherish Ball·Team Plasma Ball·Adventurer's Discovery) · ex, GX, V, 미래, 플라스마단처럼 → 표시가 있는 포켓몬을 찾는다
- 쓸수록 많이 찾기 (서포트, Paldean Student) · 규칙 상자 없는 포켓몬을 찾되 버린 카드에 같은 카드가 있을수록 → 더 찾는다
- 상대가 고르게 하기 (서포트, Rival·Marley's Request·Riley) · 카드 몇 장을 펼치고 상대가 골라 → 나머지나 고른 것을 갖는다. 두 장을 버리게 하거나 덱 위에 둔다
- 에너지 찾기 (아이템·서포트, Energy Search·Professor's Letter·Lady·Fiery Flint·Firebreather) · 덱에서 에너지를 한 장에서 일곱 장까지 → 손에 넣는다
- 덱 위에 심기 (아이템·서포트, Mallow·Oracle·로토무 Rotom Phone) · 원하는 카드를 골라 → 덱 위에 올린다. 바로 뽑는 능력과 함께 쓴다
- 덱 위 정렬 (아이템, Pokédex·Research Record·Deduction Kit·Expedition Uniform) · 덱 위(또는 밑)를 보고 → 순서를 바꾸거나 밑으로 보낸다
- 원하는 만큼 버리기 (아이템·서포트, Battle Compressor Team Flare Gear·Brilliant Blender·Professor Burnet) · 덱에서 원하는 카드를 골라 → 버린 카드 더미로 보낸다. 버린 카드를 쓰는 덱을 한 번에 준비한다
- 덱 석 장에서 일곱 장을 버리고 건짐 (서포트, Clay·Bea·N's Resolve·Sage's Training·Hapu) · 덱 위를 몇 장 버리면서 → 아이템을 손에 넣거나 에너지를 붙이거나 두 장을 고른다
- 첫 턴에만 (아이템, Battle VIP Pass) · 내 첫 턴에만 쓸 수 있고 → 기본 포켓몬 둘을 벤치에 놓는다. 나중에 뽑으면 쓸모없는 카드다
- 선공 첫 턴에도 쓰는 서포트 (서포트, Beauty·Carmine·Team Rocket's Proton) · 보통 선공은 첫 턴에 서포트를 못 쓰지만 → 이 카드는 쓸 수 있다
- 후공 첫 턴에만 (아이템, Wait and See Hammer·Chill Teaser Toy·Wait and See Turbo·Call Bell) · 후공의 첫 턴에만 쓸 수 있고 → 상대 에너지를 떼거나 에너지를 붙이거나 서포트를 찾는다. 뒤에 시작하는 사람을 돕는다
- 뽑은 순간에만 (아이템, Nugget) · 턴 시작에 뽑은 그 순간 손에 넣기 전에만 쓸 수 있고 → 세 장을 뽑는다
- 프라이즈로 나온 순간에만 (아이템, Dream Ball) · 엎어 둔 프라이즈로 가져온 순간에만 쓸 수 있고 → 덱에서 아무 포켓몬이나 벤치에 놓는다
- 손에 기본 포켓몬이 없어야 (아이템, Good Manners) · 손에 기본 포켓몬이 없음을 보여 주면 → 덱에서 기본 포켓몬 하나를 찾는다
- 덱 위를 보고 나머지를 버림 (아이템, Misty's Wrath·Fervor·Acro Bike) · 덱 위 두 장에서 일곱 장을 보고 한두 장(Fervor는 불 에너지 전부)을 손에 넣고 → 나머지는 버린다
- 마음에 안 들면 다음 장 (아이템, Trekking Shoes) · 덱 윗장을 보고 가질지 정한다 → 안 가지면 그것을 버리고 다음 장을 뽑는다
- 남은 프라이즈만큼 보기 (서포트, Holon Lass) · 손을 한 장 버리고 두 사람의 남은 프라이즈를 합한 수만큼 덱 위를 보고 → 에너지를 원하는 만큼 갖는다. 게임 초반일수록 많이 본다
- 덱 윗장과 손 맞바꾸기 (아이템, Switching Cups) · 손의 한 장을 → 덱 윗장과 바꾼다

## 3. 두 사람의 손을 흔든다

검색어: 손 리셋, 핸드 파괴, 엿보기, 방해

- 함께 갈아엎기 (서포트, Judge·N·Iono·Rocket's Admin.·Marnie) · 두 사람의 손을 덱에 섞고 → 네 장씩, 또는 각자 남은 프라이즈 수만큼 뽑는다. 이기고 있는 쪽일수록 손이 준다
- 나는 많이, 상대는 적게 (아이템·서포트, Ace Trainer·Roxanne·Unfair Stamp·Team Rocket's Archer) · 둘 다 손을 섞고 나는 대여섯, 상대는 두세 장을 뽑는다 → 지고 있거나, 상대 프라이즈가 셋 이하이거나, 동료가 막 기절했을 때만 쓸 수 있다
- 상대 손만 갈아엎기 (아이템, Red Card·Reset Stamp·Impostor Professor Oak·Special Red Card·Meddling Memo) · 상대 손을 덱에 섞고 → 넷, 남은 프라이즈 수, 일곱 등 정해진 수를 뽑게 한다
- 보고 나서 정하기 (아이템·서포트, Peeking Red Card·Looker's Investigation) · 상대 손을 본 뒤 → 갈아엎을지(또는 누구 손을 갈아엎을지) 고른다
- 다섯 장으로 맞추기 (아이템·서포트, Hugh·Hand Trimmer·Xerosic's Machinations) · 두 사람 모두 다섯 장이 되도록 뽑거나 버리거나 → 상대를 세 장까지 줄인다
- 손을 보고 버리기 (아이템·서포트, Eri·Team Skull Grunt·Sidney·Tormenting Spray) · 상대 손에서 → 아이템, 에너지, 서포트처럼 정해진 종류를 버린다
- 손의 카드를 덱 밑으로 (아이템·서포트, Ortega·Grabber·Energy Swatter·Oleana) · 상대 손을 보고 한 장을 → 덱 밑에 둔다
- 트레이너를 모두 덱으로 (아이템, Lass) · 두 사람이 손을 공개하고 → 트레이너 카드를 전부 각자 덱에 섞는다
- 스타디움을 부수면 손 셋 (서포트, Delinquent) · 스타디움을 버리면 → 상대가 손의 카드 석 장을 버린다
- 함께 버리기 (서포트, Jessie & James) · 두 사람 모두 손의 두 장을 → 버린다. 버려질 때 터지는 포켓몬과 짝이다
- 상대 손의 서포트를 씀 (서포트, Sabrina's Suggestion) · 상대 손을 보고 서포트 하나를 골라 → 그 효과를 이 카드의 효과로 쓴다
- 상대 덱 만지기 (아이템·서포트, Trick Shovel·Chip-Chip Ice Axe·Hiker·Miss Fortune Sisters) · 상대 덱 위를 보고 → 버리거나, 다음에 뽑을 카드를 정하거나, 아이템을 버린다
- 상대 버린 카드 만지기 (아이템, Surprise Box·Return Label) · 상대가 버린 카드를 → 상대 손이나 덱 밑으로 보낸다. 되살릴 재료를 없애거나 손의 수를 늘린다
- 각자 같은 수로 새 손 (아이템·서포트, Sabrina's Gaze·Wicke) · 두 사람이 손을 덱에 섞고 → 각자 들고 있던 수만큼 다시 뽑는다. 장수는 그대로고 내용만 바뀐다
- 덱 위 석 장에서 포켓몬을 나눠 가짐 (아이템, Lure Module) · 두 사람이 덱 위 석 장을 펼쳐 → 나온 포켓몬을 각자 갖고 나머지를 섞는다
- 서로 버린 포켓몬을 되찾음 (아이템, Buddy-Buddy Rescue) · 상대가 먼저, 이어서 내가 → 버린 포켓몬 하나를 손에 넣는다
- 버린 카드를 덱과 맞바꿈 (아이템, Trash Exchange) · 내 버린 카드의 수를 세어 모두 덱에 섞고 → 덱 위에서 같은 수를 버린다. 무엇이 다시 버려질지는 모른다

## 4. 포켓몬을 벤치에 놓거나 진화시킨다

검색어: 전개, 진화 가속, 화석, 인형, 교체

- 기본 포켓몬 부르기 (아이템·서포트, Nest Ball·Buddy-Buddy Poffin·Precious Trolley·Pokémon Fan Club·Gloria·Brigette) · 덱에서 기본 포켓몬을 한 마리에서 원하는 만큼 → 벤치에 놓는다
- 중간 단계 건너뛰기 (아이템, Rare Candy·Pokémon Breeder) · 손의 2진화 카드를 → 1진화 없이 기본 포켓몬 위에 바로 올린다. 막 놓은 포켓몬에는 안 된다
- 덱에서 진화 (아이템·서포트, Evosoda·Wally·Pokémon Breeder's Nurturing·Boost Shake·Salvatore) · 내 포켓몬을 덱의 다음 단계로 진화시킨다 → 막 놓은 포켓몬에도 되는 것은 턴이 끝나거나 특성 없는 포켓몬에만 되는 제한이 있다
- 한 턴에 여러 번 진화 (아이템, Giovanni) · 이름에 Giovanni가 있는 포켓몬 하나는 이번 턴 → 놓자마자, 또 진화한 뒤에도 계속 진화할 수 있다
- 2진화를 바로 벤치에 (서포트, Maxie·Archie·Archie's Ace in the Hole) · 정해진 조직이나 물 포켓몬을 진화 단계와 관계없이 → 벤치에 놓는다. 2진화면 데미지 카운터 2개를 지고 나온다
- 화석을 포켓몬처럼 (아이템, Mysterious Fossil·Antique Dome Fossil·Armor Fossil·Rare Fossil) · 아이템 카드를 기본 포켓몬으로 놓는다 → 후퇴할 수 없고 상태에 걸리지 않으며 언제든 버릴 수 있다. 그 위에 화석 포켓몬이 진화한다
- 덱 밑에서 화석 찾기 (아이템, 아노딥스 Claw Fossil Anorith·Jaw Fossil) · 덱 밑 일곱 장에서 → 정해진 화석 포켓몬이 있으면 바로 벤치에 놓는다
- 인형을 앞에 세움 (아이템, 삐삐 Clefairy Doll·Lillie's Poké Doll·Robo Substitute Team Flare Gear·잠만보 Snorlax Doll) · 아이템을 체력 낮은 포켓몬으로 놓는다 → 기절해도 상대가 프라이즈를 얻지 못한다. 한 턴을 벌어 주는 방패다. Snorlax Doll은 게임 준비 때만 놓는다
- 엎어 놓은 가짜 포켓몬 (아이템, Lt. Surge's Secret Plan) · 손의 아무 카드나 엎어 벤치에 놓고 기본 포켓몬으로 친다 → 공격받거나 쓰거나 확인이 필요하면 뒤집고, 기본 포켓몬이 아니면 붙은 카드와 함께 버린다. 속임수를 허용하는 카드다
- 다른 포켓몬으로 바꿔치기 (아이템·서포트, Ninja Boy·Swoop! Teleporter·Thorton·Nanu·Transformation Tome·Ogre's Mask) · 판의 기본 포켓몬을 덱이나 버린 카드의 다른 포켓몬과 바꾼다 → 에너지, 데미지, 상태, 나온 턴 수가 그대로 이어져 바로 공격할 수 있다
- 진화를 갈아탐 (로켓단 비밀 머신, Surprise! Time Machine) · 진화 포켓몬을 한 단계 되돌리고 → 덱에서 다른 진화 카드를 올린다
- 내 진화를 되돌림 (아이템, Devolution Spray·Hyper Devolution Spray·Strange Timepiece) · 내 진화 포켓몬을 되돌려 → 진화 카드를 손에 넣는다. 이번 턴에는 다시 진화할 수 없다
- 버린 포켓몬 되살리기 (아이템, Revive·Max Revive) · 버린 기본 포켓몬을 → 벤치에 놓는다. 체력이 절반이거나 에너지 둘을 버리는 판본이 있다
- 상대 벤치에 놓아 줌 (아이템·서포트, Pokémon Flute·Echoing Horn·Captivating Poké Puff·Accompanying Flute·Erika's Invitation) · 상대가 버린, 손의, 또는 덱의 기본 포켓몬을 → 상대 벤치에 놓는다. 약한 표적을 만들거나 자리를 채우고, Erika's Invitation은 바로 배틀 자리로 끌어낸다
- 함께 벤치 채우기 (아이템, Pokémon March·Challenge!) · 상대가 원하면 덱에서 기본 포켓몬을 놓고 → 나도 똑같이 한다
- 전설 두 조각을 한 번에 (아이템, Legend Box) · 덱 위 열 장에 LEGEND의 두 조각이 모두 있으면 → 바로 벤치에 놓고 나온 에너지를 모두 붙인다
- 내 벤치 비우기 (아이템·서포트, Mr. Fuji·Cassius·Giovanni's Exile·Volo) · 내 벤치 포켓몬을 덱에 섞거나 버린다 → 다친 V처럼 프라이즈를 내줄 카드를 치운다
- 막 놓은 포켓몬도 진화시키는 돌 (아이템, Dusk Stone) · Mismagius, Honchkrow, Chandelure, Aegislash만 덱에서 찾아 올리되 → 내 첫 턴에도, 이번 턴에 놓은 포켓몬에도 된다

## 5. 에너지를 붙이거나 옮기거나 되찾는다

검색어: 에너지 가속, 회수, 이동, 파괴

- 버린 에너지 붙이기 (아이템·서포트, Dark Patch·Max Elixir·Blacksmith·Welder·Professor Sada's Vitality·Raihan) · 버린 카드, 손, 덱 위의 에너지를 → 정해진 타입이나 무리의 포켓몬에 붙인다. 카드를 뽑는 것까지 겸하기도 한다
- 벤치에 붙이고 턴 끝 (서포트, Kiawe·Café Master·Misty's Vitality) · 덱에서 에너지를 넷까지, 또는 벤치 셋에 하나씩 붙이고 → 그 턴이 끝난다
- 붙이는 대신 공격 불가 (서포트, Geeta) · 덱에서 기본 에너지 둘을 붙이고 → 이번 턴에는 내 포켓몬이 공격할 수 없다
- 이번 턴 에너지 붙이기를 바꿈 (아이템, Blaine) · 이번 턴 에너지 하나를 붙이는 대신 → 이름에 Blaine이 있는 포켓몬에 불 에너지 둘을 붙인다
- 버린 에너지를 손으로 (아이템·서포트, Energy Retrieval·Superior Energy Retrieval·Fisherman·Fire Crystal) · 버린 기본 에너지를 둘에서 넷까지 → 손에 넣는다. 많이 되찾는 것은 손을 버려야 한다
- 버린 카드를 덱에 (아이템·서포트, Super Rod·Sacred Ash·Energy Recycler·Lysandre's Trump Card·Karen) · 버린 포켓몬이나 에너지를 덱에 섞는다 → 두 사람의 버린 카드 전부를 되돌려 덱이 마르지 않게 하는 카드도 있다
- 에너지 옮기기 (아이템·서포트, Energy Switch·Multi Switch·Lucian's Assignment·N's Plan) · 내 포켓몬 사이에서 → 에너지를 옮긴다
- 에너지 거두기 (아이템, Energy Flow·Energy Reset) · 내 포켓몬의 에너지를 원하는 만큼 → 손에 넣는다
- 상대 에너지 제거 (아이템·서포트, Energy Removal·Super Energy Removal·Team Flare Grunt·Plumeria) · 상대 에너지를 버린다 → 내 에너지나 손의 카드를 함께 버려야 하는 것이 많다
- 상대 특수 에너지 제거 (아이템·서포트, Enhanced Hammer·Giacomo·Faba) · 상대 포켓몬의 특수 에너지를 → 하나 또는 포켓몬마다 하나씩 버리거나 로스트존에 둔다
- 상대 에너지를 손이나 덱으로 (서포트, Team Yell Grunt·Team Star Grunt·Giovanni's Charisma·Nita) · 상대 에너지를 → 손이나 덱 위로 돌린다. 덱 위로 가면 다음 뽑기까지 낭비된다
- 상대 특수 에너지를 옮김 (아이템, Eneporter) · 상대의 특수 에너지를 → 상대의 다른 포켓몬으로 옮긴다
- 도구와 스타디움 치우기 (아이템·서포트, Field Blower·Tool Scrapper·Startling Megaphone·Megaton Blower·Blowtorch·Paint Roller) · 도구나 스타디움(때로는 특수 에너지)을 → 버린다. 손을 한 장 버리거나 한 장 뽑는 덤이 붙기도 한다
- 덱 위에서 나온 에너지를 바로 붙임 (아이템·서포트, Electric Generator·Ether·Gutsy Pickaxe·Waitress) · 덱 위 한 장에서 여섯 장을 보고 → 정해진 에너지가 나오면 바로 붙인다. 없으면 카드만 쓴 셈이다
- 에너지를 다른 색으로 교환 (아이템, Rainbow Brush) · 내 포켓몬의 에너지 하나를 → 덱의 기본 에너지와 바꿔 끼운다. 원래 것은 덱으로 간다
- 상대가 에너지를 못 떼게 함 (아이템, Brock's Protection) · 이름에 Brock이 있는 포켓몬에 붙이면 → 상대의 공격이나 트레이너 카드가 그 에너지를 떼지 못한다
- 고르거나 둘 다 하거나 (아이템·서포트, Ordinary Rod·Great Haul Net·Rescue Stretcher·Klara·Roseanne's Backup) · 버린 포켓몬 되돌리기와 에너지 되돌리기처럼 적힌 효과 가운데 → 하나 또는 여럿을 골라 한다. 버릴 일이 없는 카드가 된다
- 붙이는 대신 독 (서포트, Janine's Secret Art) · 악 포켓몬 둘까지에 덱의 악 에너지를 하나씩 붙이고 → 배틀 포켓몬에 붙였다면 그 포켓몬이 독에 걸린다
- 하나는 손, 하나는 판 (서포트, Crispin) · 덱에서 타입이 다른 기본 에너지 둘을 찾아 → 하나는 손에 넣고 하나는 바로 붙인다
- 내 도구 거두기 (아이템, Tool Retriever) · 내 포켓몬에 붙은 도구를 둘까지 → 손으로 되돌린다

## 6. 자리를 바꾸거나 상대를 끌어낸다

검색어: 교체, 끌어내기, 역전 카드

- 내 배틀 포켓몬 교체 (아이템·서포트, Switch·Olympia·Bird Keeper·Zinnia's Trust) · 후퇴 비용 없이 → 벤치와 바꾼다. 회복, 뽑기, 에너지 이동이 함께 붙기도 한다
- 상대 벤치 끌어내기 (아이템·서포트, Gust of Wind·Boss's Orders·Lysandre·Guzma) · 상대 벤치에서 고른 포켓몬을 → 배틀 자리로 끌어낸다. 게임을 끝낼 표적을 고르는 가장 센 카드라 서포트에 묶어 둔다
- 값을 치르는 끌어내기 (아이템, Great Catcher·Counter Catcher·Toy Catcher·Mega Catcher) · 손을 두 장 버리거나, 지고 있거나, 체력이 50 이하이거나, 메가진화인 상대만 → 끌어낸다
- 상대가 고르는 교체 (아이템, Pokémon Circulator·Repel) · 상대가 스스로 고른 벤치 포켓몬과 → 배틀 포켓몬을 바꾸게 한다
- 함께 교체 (아이템, Escape Rope·Warp Point·Double Gust·Prime Catcher) · 두 사람이 모두 바꾼다 → 누가 고르는지, 누가 먼저 하는지가 카드마다 다르다
- 맞기 직전에 교체 (아이템, Koga's Ninja Trick) · 배틀 포켓몬에 붙여 두면 상대가 공격할 때 데미지 전에 → 벤치와 바꿔치기한다
- 손의 포켓몬을 바로 앞으로 (아이템, Lt. Surge) · 손의 기본 포켓몬을 배틀 자리에 놓고 → 원래 있던 포켓몬을 벤치로 보낸다
- 둘을 한꺼번에 내면 다른 카드 (아이템, Custom Catcher·Puzzle of Time·Cross Switcher·Poké Drawer +·Mixed Herbs) · 같은 카드를 한 장 쓰면 약한 효과, 두 장을 한꺼번에 쓰면 → 끌어내기, 아무 카드 둘 회수, 덱에서 둘 찾기 같은 강한 효과가 된다. 두 장을 모을 때까지 참게 한다
- 넷을 한꺼번에 (아이템, Quad Stone) · 한 장이면 10을 회복하지만 네 장을 함께 쓰면 → 내 포켓몬 모두가 완전히 낫는다
- 손으로 거두기 (아이템·서포트, Acerola·AZ·Scoop Up Net·Penny·Seeker·Professor Turo's Scenario) · 내 포켓몬을 붙은 카드째 또는 포켓몬만 → 손으로 가져온다. 다친 것만 되거나 서로 한 마리씩 거두는 것도 있다
- 상대 벤치를 둘만 남김 (서포트, Cyrus ◇·Avery) · 상대가 벤치에서 둘(셋)을 고르고 → 나머지를 덱에 섞거나 버린다. 내 배틀 포켓몬이 물이나 강철이어야 하는 식의 조건이 있다
- 독에 걸리면 못 도망침 (서포트, Roxie's Performance) · 다음 상대 턴에 → 독에 걸린 상대 포켓몬은 후퇴할 수 없다
- 지고 있을 때 떼거나 끌어냄 (로켓단 비밀 머신, Pow! Hand Extension) · 내 프라이즈가 더 많이 남았을 때만 → 상대 배틀 포켓몬의 에너지를 옮기거나 벤치를 끌어내는 것 가운데 하나를 한다

## 7. 회복하거나 지킨다

검색어: 회복, 방어, 상태 치료

- 조금 회복 (아이템, Potion·Fresh Water Set·Tasty Rice Ball) · 포켓몬 하나나 전체를 → 조금 회복한다. Tasty Rice Ball은 버린 같은 카드마다 30씩 더 낫는다
- 에너지를 버리고 크게 (아이템, Super Potion·Hyper Potion·Max Potion·Suspicious Food Tin) · 크게(또는 완전히) 회복하고 → 붙은 에너지를 버린다
- 전체 완전 회복의 대가 (아이템·서포트, Pokémon Center·Cheryl·Wally's Compassion) · 다친 내 포켓몬을 모두(또는 메가진화 하나를) 완전히 고치고 → 그 에너지를 버리거나 손으로 돌린다
- 빈사일 때만 (아이템·서포트, Last Chance Potion·Bianca's Devotion) · 남은 체력이 30 이하인 포켓몬만 → 120 또는 전부 회복한다
- 화상을 입고 회복 (아이템, Spicy Seasoned Curry) · 배틀 포켓몬이 40을 회복하는 대신 → 화상을 입는다
- 모두 회복 (아이템, Erika's Kindness·Picnic Basket·Team Yell Towel) · 두 사람의 포켓몬이 → 함께 회복한다
- 상처 옮기기 (아이템·서포트, Damage Mover·Damage Pump·Agatha·Grimsley) · 데미지 카운터를 → 내 포켓몬 사이에서, 상대에게로, 또는 상대 포켓몬끼리 옮긴다
- 상태 치료 (아이템, Full Heal·Pokémon Center Lady·Big Malasada) · 상태를 지우고 → 조금 회복한다
- 다음 턴 방어 (아이템·서포트, Iron Defender·Jasmine's Gaze·Defender·Transparent Walls·Lusamine ◇) · 다음 상대 턴에 → 내 포켓몬 전체나 벤치, 정해진 무리가 데미지를 덜 받거나 안 받는다
- 둘 다의 효과를 지움 (서포트, Pokémon Ranger·Channeler) · 공격이 남긴 지속 효과(공격 불가, 보호 등)를 → 모두 없앤다. 봉쇄에서 빠져나오는 열쇠다
- 약점을 한 턴 지움 (아이템, Weakness Guard) · 붙은 포켓몬이 다음 상대 턴이 끝날 때까지 → 약점이 없다

## 8. 이번 턴 공격을 키우거나 규칙을 바꾼다

검색어: 데미지 증가, 역전, 능력 봉쇄, 특이 규칙

- 이번 턴 데미지 추가 (아이템·서포트, PlusPower·Electropower·Leon·Black Belt's Training·Premium Power Pro) · 이번 턴 → 내 포켓몬의 데미지가 10에서 40 는다. 아이템은 여러 장을 겹쳐 쓴다
- 지고 있을 때만 (아이템·서포트, Black Belt·Iris·Karen's Conviction·Fighting Au Lait·Rosa's Encouragement·Lt. Surge's Strategy) · 내 프라이즈가 더 많이 남았거나 상대가 가져간 프라이즈만큼 → 큰 데미지, 회복, 에너지, 한 턴에 서포트 세 장 같은 역전 효과를 얻는다
- 동료가 막 쓰러졌을 때만 (아이템·서포트, Mela·Hassel·Morty·Letter of Encouragement·Diantha·Zinnia) · 지난 상대 턴에 내 포켓몬이 기절했을 때만 → 에너지, 카드, 손 공격을 얻는다
- 상대 프라이즈가 딱 맞을 때만 (아이템·서포트, Briar·Beast Ring·Acerola's Mischief) · 상대 프라이즈가 정확히 둘, 셋이나 넷, 둘 이하일 때만 → 프라이즈 하나 더, 에너지 둘, ex에게 무적을 얻는다
- 상대 진화 단계에 따라 셋 (서포트, Dana·Evelyn·Nita) · 상대 배틀 포켓몬이 2진화, 1진화, 기본일 때 각각 → 카드 둘 찾기, 넉 장 뽑기, 에너지를 덱 위로 되돌리기를 할 수 있다. 셋이 한 벌이다
- 이번 턴 방어 효과 무시 (서포트, Phoebe·Ultra Forest Kartenvoy) · 이번 턴 VMAX나 울트라비스트의 데미지가 → 상대에게 걸린 어떤 효과에도 막히지 않는다
- 다음 턴까지 능력 봉쇄 (아이템·서포트, Hex Maniac·Goop Gas Attack·Canceling Cologne) · 다음 상대 턴까지(또는 이번 턴 상대 배틀 포켓몬만) → 모두의 특성을 끈다
- 상대 턴에 끼어드는 카드 (아이템, Team Galactic's Invention G-103 Power Spray) · 상대가 포케파워를 쓸 때 상대 턴에 손에서 내어 → 효과를 막는다. 내 SP 포켓몬이 셋 이상 있어야 한다. 상대 턴에 쓰는 드문 카드다
- 상대를 독과 혼란에 (아이템·서포트, Koga's Trap·Dangerous Laser·Yell Horn·Dark Bell) · 상대나 양쪽 배틀 포켓몬을 → 혼란, 독, 화상에 빠뜨린다
- 데미지를 일부러 줄임 (아이템, Charity) · 붙은 포켓몬이 주는 데미지를 원하는 만큼 줄일 수 있고 → 기절하지 않으면 턴 끝에 손으로 돌아온다. 이번 턴에 쓰러뜨리지 않으려 할 때 쓴다
- 내 턴에 스스로 되찾는 서포트 (서포트, Grant·Caretaker·Tate & Liza's Training) · 손의 두 장을 버리거나 정해진 스타디움이 있으면 → 쓴 서포트가 손이나 덱으로 돌아온다
- 버린 서포트 되찾기 (아이템, VS Seeker·Pal Pad·Miracle Headset) · 버린 서포트를 → 손이나 덱으로 되돌린다. 상황에 맞는 한 장짜리 서포트를 여러 종 넣게 해 준다
- 버린 트레이너 되찾기 (아이템, Item Finder·Junk Arm·Dowsing Machine) · 손을 두 장 버리면 → 버린 트레이너 하나를 되찾는다
- 관장의 이름이 붙은 포켓몬만 강화 (아이템, Misty·Koga) · 이번 턴 이름에 그 관장이 들어간 포켓몬이 공격하면 → 데미지를 20 더하거나(손 두 장을 버려야 한다) 상대를 독에 빠뜨린다
- 상대가 독이면 새 손 (서포트, Atticus) · 상대 배틀 포켓몬이 독에 걸려 있을 때만 쓸 수 있고 → 손을 덱에 섞고 일곱 장을 뽑는다
- 능력을 가진 포켓몬이 없으면 (서포트, Green's Exploration) · 내 판에 특성을 가진 포켓몬이 없을 때만 → 트레이너 카드 둘을 찾는다. 특성을 포기한 덱의 보상이다
- 저항을 무시하는 돋보기 (아이템, Magnifier) · 붙은 포켓몬의 이번 턴 공격은 → 저항을 계산하지 않는다

## 9. 프라이즈를 만진다

검색어: 프라이즈 엿보기, 공개, 교환, 재배치

- 내 프라이즈에서 꺼내기 (아이템·서포트, Hisuian Heavy Ball·Beast Ball·Gladion) · 내 프라이즈를 모두 보고 정해진 카드를 꺼내며 → 이 카드가 그 자리를 대신한다. 묻힌 핵심 카드를 구한다
- 원하는 만큼 꺼내고 메우기 (서포트, Peonia) · 내 프라이즈를 셋까지 손에 넣고 → 같은 수만큼 손의 카드를 프라이즈로 놓는다
- 프라이즈 다시 깔기 (아이템, 로토무 Rotom Dex·Redeemable Ticket) · 내 프라이즈를 덱에 섞거나 밑에 두고 → 같은 수를 새로 놓는다
- 프라이즈 공개 (아이템·서포트, Town Map·Here Comes Team Rocket!·Alph Lithograph·Island Hermit) · 내(또는 모두의) 프라이즈를 게임 끝까지 앞면으로 두거나 → 한 번 본다. 앞면이면 원하는 것을 골라 가져올 수 있다
- 상대 프라이즈를 섞음 (아이템, Impostor Professor Oak's Invention·Team Rocket's Bother-Bot) · 상대 프라이즈를 보고 새로 깔게 하거나 → 뒤집은 한 장을 상대 손의 카드와 바꾼다
- 덱 윗장과 바꾸기 (아이템, Arc Phone) · 덱 윗장을 보고 → 엎어 둔 내 프라이즈 하나와 바꿀 수 있다

## 10. 기술을 주는 카드

검색어: 기술머신, 한 턴 기술

- 타입이 맞으면 쓰는 큐브 (기술머신, Darkness Cube 01·Fighting Cube 01·Psychic Cube 01) · 정해진 타입의 포켓몬에 붙이면 → 카드에 적힌 기술을 대신 쓰고 턴이 끝나면 버려진다
- 누구나 쓰는 기술머신 (기술머신, Technical Machine TS-1·Multi Technical Machine 01·Ancient Technical Machine [Ice]) · 아무(또는 진화한) 포켓몬에 붙이면 → 카드에 적힌 기술을 쓸 수 있다. 한 턴만 남는 것과 계속 남는 것이 있다
- 조직 전용 기술머신 (기술머신, Team Aqua Technical Machine 01·Team Galactic's Invention G-107 Technical Machine G) · 이름이나 표시가 맞는 포켓몬만 붙일 수 있고 → 상태 고르기나 상처만큼 데미지 같은 기술을 준다
- 진화 전 기술을 한 번 (아이템, Recall) · 이번 턴 배틀 포켓몬이 → 진화 전 단계의 기술을 쓸 수 있다
