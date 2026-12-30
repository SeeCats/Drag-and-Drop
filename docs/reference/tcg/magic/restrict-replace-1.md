# Magic: The Gathering — 제한과 대체 효과 모음 1

다른 게임의 사례를 찾아보기 위한 자료다. 이 게임(KCUPDH)의 규칙이 아니다.

**출처**
GitHub 저장소 Card-Forge/forge의 cardsfolder(카드 규칙 데이터). 2026-12-27에 읽음. 문장은 새로 썼다.

**다루는 범위**
카드 문구 가운데 "할 수 없다", "대신", "~인 동안", "~하지 않으면", "막는다"처럼 무언가를 제한하거나 바꿔치기하는 줄을 모은 묶음(restrict-replace)의 첫째 부분이다. 묶음 17개, 3,320줄을 모두 읽었다. 숫자나 색만 다른 카드는 읽기 전에 이미 한 줄로 합쳐져 있었다. 카드 한 장의 글이 여러 줄로 나뉘어 있어, 여기 적힌 것이 그 카드의 전부가 아닐 수 있다.

**빠진 것**
단순 능력치 강화, 평범한 피해·파괴·드로우, 특성만 나열한 줄은 계열마다 한 줄로 줄이거나 뺐다. 규칙을 풀어 주는 안내문도 뺐다. 같은 게임의 다른 부분은 이 폴더의 다른 파일에 있다.

**읽는 법**
`이름 (종류, 대표 카드) · 조건 → 효과`. 이름은 이 자료에서 붙인 것이다. 종류는 카드 글로 짐작한 것이라 실제 분류와 다를 수 있다. "지속"은 전장에 남아 계속 작용하는 카드, "주문"은 한 번 쓰고 끝나는 카드, "부착"은 다른 카드나 사람에게 붙는 카드다. 화살표 뒤 문장은 그 때문에 플레이어가 하게 되는 행동이다.

**기본 규칙**
두 명 이상이 각자 덱을 들고, 상대의 생명(보통 20)을 0으로 만들면 이긴다. 덱이 비었는데 뽑아야 하면 진다. 한 턴에 대지를 하나 놓을 수 있고, 대지를 눕혀 다섯 색의 자원을 얻어 카드를 쓴다. 눕힌(가로로 돌린) 카드는 다음 내 턴 시작에 다시 선다. 생물은 공격하면 눕고, 서 있는 생물만 막을 수 있다. 막히지 않은 생물은 상대 본체를 때린다. 생물이 받은 피해는 턴이 끝나면 사라지고, 방어력 이상 쌓이면 파괴된다. 일부 주문과 능력은 상대 턴에도 끼어들어 쓸 수 있다. 플레인즈워커는 턴마다 능력 하나를 쓰는 동료 카드로, 생물처럼 공격받는다. 지휘관은 일부 방식에서 덱을 대표하는 생물이다. 재생은 파괴될 상황을 한 번 넘기는 능력이다. 희생은 자기 카드를 스스로 전장에서 버린 카드 더미로 보내는 것이다. 도발된 생물은 매 전투 공격해야 하고, 가능하면 도발한 사람이 아닌 쪽을 친다. 군주는 한 명만 갖는 지위로, 그 사람을 전투로 때리면 빼앗는다. 도시의 축복은 전장에 카드 열 개를 모으면 얻는 달성 상태다.

---

## 1. 플레이어의 행동 수나 종류를 제한한다

검색어: 행동 제한, 사용 제한, 봉인, 금지, 이름 금지, 단계 건너뛰기, 드로우 제한, 침묵

- 앞선 사람 멈춤 (지속, Damping Engine) · 다른 모든 플레이어보다 전장에 놓인 카드가 많은 사람은 → 대지를 놓거나 주요 카드를 쓸 수 없다. 자기 것 하나를 희생하면 그 턴만 무시할 수 있다. 앞서가는 사람이 제 손으로 격차를 줄이게 된다
- 종류별 능력 봉쇄 (지속, Null Rod·Cursed Totem·Clarion Conqueror) · 놓여 있는 동안 → 정해진 종류(유물, 생물 등)의 비용을 내고 쓰는 능력을 아무도 쓸 수 없다. 상대 것만 막는 판본도 있다(Karn, the Great Creator)
- 이름을 불러 봉쇄 (지속, Voidstone Gargoyle·Meddling Mage·Null Chamber) · 카드 이름 하나나 전장의 카드 하나를 고르면 → 그것의 능력이나 그 이름의 주문을 쓸 수 없다. 상대 덱의 핵심을 예측해 부르게 된다
- 폭발적 자원 뒤의 제한 (주문, Irencrag Feat) · 자원을 한꺼번에 많이 받는 대신 → 이 턴에는 주문을 하나만 더 쓸 수 있다. 큰 것 하나에 몰아 쓰게 된다
- 내 턴에는 상대가 끼어들지 못함 (장비·생물, Conqueror's Flail·Wardscale Dragon·Jennifer Walters) · 붙어 있거나 공격 중인 동안 → 상대가 내 턴에 주문을 쓸 수 없다
- 되돌리기 수 제한 (지속, Winter Orb·Static Orb·Stoic Angel) · 서 있는 동안 → 모두가 턴 시작에 다시 쓸 수 있게 되는 대지나 카드 수가 하나, 둘로 묶인다. 내 턴 전에 이것을 눕혀 나만 벗어나는 수가 생긴다
- 한 종류만 되돌리기 (지속, Storage Matrix) · 턴 시작마다 유물, 생물, 대지 중 하나를 골라 → 그 종류만 다시 세울 수 있다
- 단계 하나 건너뛰기 (생물, Fatespinner) · 상대는 턴 시작마다 드로우, 주요, 전투 중 하나를 골라 → 그 턴에 건너뛴다. 무엇을 포기할지 상대가 고른다
- 상대 턴을 통째로 막고 손을 빌려 씀 (생물, Sen Triplets) · 내 턴 시작에 상대를 고르면 → 그 상대는 이번 턴 아무것도 쓰지 못하고 손을 공개한다. 나는 그 손의 카드를 내 것처럼 쓴다
- 다음 턴까지 이름 금지 (주문, Conjurer's Ban·Failure) · 카드 이름 하나를 부르면 → 내 다음 턴까지 그 이름의 카드를 쓸 수 없다
- 생물을 못 냄 (지속, Aether Storm) · 놓여 있는 동안 → 아무도 생물 주문을 쓸 수 없다
- 상대는 자기 차례 주요 시점에만 (생물, Teferi, Time Raveler) · 상대는 → 순간적으로 끼어드는 주문을 쓸 수 없고 느린 주문을 쓸 때에만 쓸 수 있다
- 턴당 주문 수 제한 (지속, I Bask in Your Silent Awe·Deafening Silence·Ethersworn Canonist) · 모두 또는 상대는 → 한 턴에 주문을 하나만 쓸 수 있다. 특정 종류는 세지 않는 판본도 있어 그 종류로 덱을 짜게 된다
- 턴당 드로우 한 장 제한 (지속, Narset, Parter of Veils·Spirit of the Labyrinth) · 상대 또는 모두가 → 한 턴에 한 장보다 많이 뽑지 못한다
- 공격이냐 주문이냐 택일 (생물, Angelic Arbiter) · 상대가 이번 턴 공격했으면 주문을 못 쓰고 → 주문을 썼으면 공격하지 못한다
- 나보다 많으면 못 늘림 (지속, Ward of Bones) · 생물, 유물, 부착물, 대지를 나보다 많이 가진 상대는 → 그 종류를 더 낼 수 없다. 적게 둘수록 상대를 묶는다
- 되돌리기 단계 생략 (지속, Sands of Time) · 모두가 → 턴 시작에 눕힌 카드를 다시 세우는 단계를 건너뛴다
- 자기편까지 묶는 생물 (생물, Akron Legionnaire) · 이 이름과 유물 생물을 빼면 → 내 생물은 공격할 수 없다
- 추가 턴 무효 (지속, Gerrard's Hourglass Pendant·Trouble in Pairs) · 누군가 추가 턴을 얻으면 → 그 턴을 건너뛴다
- 드로우 자체가 없어짐 (지속, Possessed Portal) · 놓여 있는 동안 → 누구도 카드를 뽑지 못한다
- 찾기 범위 좁히기 (생물, Aven Mindcensor) · 상대가 덱을 뒤질 때 → 맨 위 네 장만 볼 수 있다. 특정 카드를 찾는 덱이 흔들린다
- 나 스스로 공격과 주문 택일 (지속, Prahv) · 이번 턴 공격했으면 주문을 못 쓰고 → 주문을 썼으면 공격하지 못한다. 상대가 아니라 내가 묶인다
- 대지가 들어올 수 없음 (지속, Worms of the Earth) · 놓여 있는 동안 → 어떤 대지도 전장에 들어오지 못한다
- 남의 턴에 끼어들기 금지 (지속, City of Solitude·Dosan the Falling Leaf) · 모두 → 자기 턴에만 주문이나 능력을 쓸 수 있다
- 전투 중 주문 금지 (생물, Basandra, Battle Seraph·Marisi, Breaker of the Coil) · 전투하는 동안 → 아무도 주문을 쓸 수 없다. 전투 전에 모두 결정해야 한다
- 고른 종류 금지 (생물, Archon of Valor's Reach·Iona, Shield of Emeria) · 카드 종류나 색을 고르면 → 아무도(판본에 따라 상대만) 그에 해당하는 주문을 쓸 수 없다
- 직전 주문과 색이 겹치면 금지 (지속, Mana Maze) · 이번 턴 마지막에 쓰인 주문과 → 색이 겹치는 주문은 쓸 수 없다. 색을 번갈아 써야 한다
- 특정 발매 세트 금지 (유물, City in a Bottle) · 특정 확장 세트에 처음 나온 이름의 카드는 → 쓸 수 없다. 게임 밖 정보인 발매 이력이 기준이 된다
- 드로우나 회복 전면 금지 (생물, Maralen of the Mornsong·Mornsong Aria) · 놓여 있는 동안 → 모두 카드를 뽑지 못한다. 회복까지 막는 판본도 있다
- 생명과 희생을 값으로 못 씀 (생물, Yasharn, Implacable Earth·Angel of Jubilation) · 모두 → 주문이나 능력의 비용으로 생명을 내거나 전장의 것을 바칠 수 없다. 자기 것을 제물로 쓰는 덱이 멈춘다
- 대지 수 전체 상한 (지속, Limited Resources) · 전장 전체에 대지가 열 개 이상이면 → 아무도 대지를 놓지 못한다. 먼저 놓은 사람이 유리하다
- 덱 뒤지기 금지 (지속, Mindlock Orb·Shadow of Doubt) · 모두 → 자기 덱에서 카드를 찾아올 수 없다
- 단계 자체를 건너뜀 (지속, Eon Hub·The Eon Fog) · 모두가 턴 시작 처리 단계나 다시 세우는 단계를 건너뛴다. 매 턴 유지비를 요구하는 카드가 → 그 요구를 못하게 된다
- 스스로를 바쳐 한 턴 침묵 (생물, Ranger-Captain of Eos·Hope of Ghirapur·Pardic Miner) · 이 생물을 희생하면 → 상대는 한 턴 동안 생물 아닌 주문을 못 쓰거나 대지를 놓지 못한다
- 덱 맨 위와 같은 종류 금지 (지속, Skybreen) · 누군가의 덱 맨 위 카드와 종류가 같은 주문은 → 쓸 수 없다. 맨 위가 바뀔 때마다 금지 대상도 바뀐다
- 전투 단계 건너뛰게 하기 (주문, Empty City Ruse·Moment of Silence) · 상대는 이번이나 다음 턴의 → 전투 단계를 통째로 건너뛴다. 공격을 한 턴 늦춘다
- 다음 드로우 건너뛰게 하기 (주문, Fatigue) · 고른 사람은 → 다음 드로우 단계를 건너뛴다
- 이번 턴 주문 금지 (주문, Orim's Chant·Cease-Fire·Turf Wound) · 고른 사람은 → 이번 턴 주문, 생물, 대지 중 정해진 것을 쓰지 못한다. 상대 턴 시작에 써서 한 턴을 비운다
- 손에서만 쓸 수 있음 (주문·생물, Avatar's Wrath·Drannith Magistrate) · 정해진 기간이나 이것이 있는 동안 상대는 → 손이 아닌 곳(버린 더미, 덱 위 등)에서 주문을 쓰지 못한다
- 같은 이름은 하나만 (지속, Eye of Singularity) · 기본 대지를 뺀 카드는 → 같은 이름이 이미 있으면 기존 것이 파괴된다. 여러 장 쓰는 덱이 막힌다
- 돌려보낸 카드 다시 못 냄 (생물, Reflector Mage) · 상대 생물을 손으로 돌리고 → 다음 내 턴까지 같은 이름을 쓰지 못하게 한다
- 공격하면 상대 침묵 (생물, Xantid Swarm) · 이 생물이 공격하면 → 방어하는 쪽은 이번 턴 주문을 쓸 수 없다. 막을지와 상관없이 발동해 안전하게 다음 주문을 쓴다
- 맞은 사람의 다음 단계 없애기 (생물, Blinding Angel·Shisato, Whispering Hunter) · 전투 피해를 준 상대는 → 다음 전투 단계나 되돌리기 단계를 건너뛴다. 계속 맞히면 계속 묶인다
- 내 손을 묶는 대가 (생물·지속, Grid Monitor·Hymn of the Wilds·Nikya of the Old Ways·Codie, Vociferous Codex) · 놓여 있는 동안 나는 → 생물, 일회성 주문, 생물 아닌 주문 등 한 부류를 쓸 수 없다. 이점이 큰 카드의 대가이고 덱을 그에 맞춘다
- 손에서 아무것도 못 냄 (지속, Experimental Frenzy·Fires of Invention) · 나는 손에서 카드를 쓸 수 없거나 → 내 턴에만 두 장까지 쓸 수 있다. 다른 곳의 카드를 쓰게 된다
- 대지와 이 카드 중 하나만 (생물, Rock Jockey) · 이번 턴 대지를 놓았으면 이 생물을 못 쓰고 → 이 생물을 썼으면 대지를 못 놓는다
- 맞은 사람 침묵, 맞은 생물 눕힘 (주문, Aurelia's Fury) · 피해를 원하는 대로 나눠 → 1이라도 맞은 생물은 눕고 맞은 사람은 이번 턴 생물 아닌 주문을 못 쓴다

## 2. 특정 행동을 하면 대가가 따른다

검색어: 행동 벌칙, 벌금, 반응, 자해, 세금

- 돈을 안 내면 상대가 유리 (생물, Goblin Flotilla) · 전투마다 자원을 내지 않으면 → 이것과 맞붙는 생물이 먼저 때리는 능력을 얻는다
- 손패를 딱 맞춰야 함 (지속, Skullcage) · 상대는 턴 시작에 손패가 정확히 세 장이나 네 장이 아니면 → 피해를 받는다
- 싸우지 않으면 피해 (지속, Antagonism·Insubordination·Erg Raiders) · 그 턴에 상대에게 피해가 없었거나 해당 생물이 공격하지 않았으면 → 주인이 피해를 받는다. 대치를 깨게 한다
- 정해진 카드가 없으면 피해 (생물, Crimson Honor Guard·Furnace Punisher) · 지휘관이나 기본 대지 둘 이상을 두지 않은 사람은 → 턴마다 피해를 받는다
- 조건이 될 때까지 생명이 샘 (생물, Vampire Lacerator·Reaver Drone) · 상대 생명이 낮아지거나 짝이 있기 전까지 → 매 턴 내 생명을 1 잃는다. 싸고 센 몸의 대가다
- 전장에 없어도 매 턴 자해 (생물, Sahir, Visitor in Darkness) · 전장이나 지휘관 대기 자리에 있는 동안 → 내 턴마다 내가 피해를 받는다
- 짝이 없으면 자해 (생물, Fathom Fleet Boarder) · 들어올 때 같은 종족이 없으면 → 생명을 잃는다
- 뽑을 때마다 돈이나 생명 (지속, Phyrexian Tyranny) · 누구든 카드를 뽑으면 → 자원을 내거나 생명을 잃는다
- 때리면 대가 (생물, Archfiend of Spite·Elesh Norn) · 상대가 이 생물이나 나에게 피해를 주면 → 그 주인이 자원이나 카드를 내지 않는 한 생명을 잃는다
- 주문을 쓰면 벌금 (지속·생물, Painful Quandary·Isolation Cell·Spelltithe Enforcer·Aether Barrier) · 상대가 주문을 쓸 때마다 → 자원, 카드, 생명 중 정해진 값을 치르거나 손해를 본다. 싼 주문을 여러 번 쓰는 쪽이 더 아프다
- 값을 안 내면 내가 드로우 (지속, Mystic Remora·Esper Sentinel·White Rhystic Study) · 상대가 주문을 쓸 때 자원을 더 내지 않으면 → 내가 카드를 뽑는다. 매번 낼지 말지 상대를 고민하게 한다
- 잃은 생명만큼 판을 잃음 (지속, Oath of Lim-Dûl) · 내가 생명을 1 잃을 때마다 → 카드를 버리거나 전장의 것을 희생한다
- 노려지면 스스로 무너짐 (생물, Cursed Monstrosity) · 무언가의 대상이 되면 → 대지 카드를 버리지 않는 한 희생된다. 강한 몸의 약점이다
- 공격하면 대가 (플레인즈워커, Davriel, Soul Broker·Sivitri, Dragon Master) · 다음 내 턴까지 상대가 나를 공격하면 → 생명을 내거나 카드를 버리고, 없으면 공격한 생물을 희생한다

## 3. 누가 공격하고 막을 수 있는지를 바꾼다

검색어: 공격 강제, 도발, 막기 금지, 통행료, 못 막음, 추가 전투, 공격 조건

- 공격 강제 (지속, Seeker of Slaanesh) · 상대는 전투마다 → 가능하면 적어도 생물 하나로 공격해야 한다. 지키고만 있을 수 없다
- 막기 금지 (주문, Blinding Flare) · 고른 생물들은 → 이번 턴 막을 수 없다
- 반드시 막아야 하는 공격 (장비, The Masamune·Ace's Baseball Bat) · 공격 중이면 먼저 때리는 능력을 얻고 → 가능하면 누군가 막아야 한다. 특정 종족만 막게 강제하는 판본도 있다. 상대 생물을 끌어내 잡는다
- 조건부로 공격 허락되는 벽 (생물, Bristlepack Sentry·Mechan Shieldmate) · 원래 공격할 수 없는 생물이 → 큰 아군이 있거나 이번 턴 유물이 들어왔으면 공격할 수 있다
- 공격 통행료 (지속·주문, Dáin, Lord of the Iron Hills·Archangel of Tithes·War Tax) · 상대가 나를 공격하려면 → 생물 수만큼 자원을 내야 한다. 떼로 몰려오는 덱이 특히 막힌다
- 막기 통행료 (생물·주문, Archangel of Tithes·War Cadence) · 이 생물이 공격 중이거나 자원을 들인 턴에는 → 상대는 막는 생물마다 자원을 내야 한다. 같은 생물이 서 있을 때는 공격 쪽에 요금을 매긴다
- 손패 수만큼 공격세 (지속, Champions of Minas Tirith) · 내가 군주인 동안 상대는 전투마다 자기 손패 수만큼 자원을 내지 않으면 → 나를 공격할 수 없다
- 두 무리로 나눠 한쪽만 (지속·주문, Fight or Flight·Stand or Fall) · 내가 상대 생물을 두 무리로 나누면 상대가 한 무리를 골라 → 그 무리만 공격(또는 막기)할 수 있다. 나누는 쪽도 고르는 쪽도 고민한다
- 유물 수만큼 내야 공격 (부착, Overencumbered) · 상대는 전투마다 유물 하나당 자원을 내지 않으면 → 공격할 수 없다
- 매번 다른 상대를 무작위 공격 (생물, Territorial Hellkite) · 지난번에 공격하지 않은 상대 중 하나가 무작위로 뽑혀 → 반드시 공격해야 한다. 남은 상대가 없으면 눕는다
- 공격해도 눕지 않게 (생물, Johan) · 이 생물이 공격을 포기하고 서 있으면 → 이번 전투에서 내 생물은 공격해도 눕지 않아 수비도 할 수 있다
- 누가 싸울지 지휘 (생물, Boros Battleshaper) · 전투마다 한 생물은 반드시 싸우게 하고 → 다른 하나는 싸우지 못하게 한다. 상대 생물에도 쓸 수 있다
- 셋이 함께 공격하면 발동 (생물, Sontaran General·Firefist Striker) · 이 생물이 다른 둘 이상과 함께 공격하면 → 상대 생물을 막지 못하게 하거나 나 아닌 쪽을 공격하게 도발한다
- 색이나 종족으로 싸움 금지 (지속, Light of Day·Heat Wave·Boldwyr Intimidator) · 정해진 색이나 종족의 생물은 → 공격, 막기, 또는 특정 상대를 막는 일을 할 수 없다. Boldwyr Intimidator는 겁쟁이가 전사를 막지 못하게 한다
- 공격하려면 대지를 바침 (지속, Reclamation) · 정해진 색의 생물은 → 공격할 때마다 주인이 대지 하나를 희생해야 한다
- 가장 앞선 상대를 치면 통과 (생물·지속, Sword Coast Sailor·Undercover Butler) · 지휘관이나 이 생물이 생명이 가장 많은 사람을 공격하면 → 막히지 않는다. 선두를 치게 유도한다
- 커지는 공격세 (지속, Sphere of Safety) · 상대가 공격하려면 생물 하나마다 → 내 부착·지속 카드 수만큼 내야 한다
- 가위바위보 상성 (생물, Rock Lobster·Paper Tiger·Scissors Lizard) · 각자 자기가 이기는 이름의 생물이 → 공격도 막기도 못하게 한다
- 전역 전투 금지 (지속, Peacekeeper·Bedlam·Magus of the Moat) · 모두 공격 또는 막기를 할 수 없거나 → 날지 못하는 생물만 공격하지 못한다. 예외에 드는 내 생물만 싸우게 만든다
- 연속 공격 금지 (지속, Halls of Mist) · 지난 자기 턴에 공격한 생물은 → 이번에 공격할 수 없다. 공격대를 번갈아 써야 한다
- 부착된 생물은 싸우지 못함 (지속, Song of Serenity) · 무언가 부착된 생물은 → 공격도 막기도 못한다. 강화 부착이 족쇄가 된다
- 내 손패보다 센 생물은 공격 불가 (지속, Ensnaring Bridge) · 공격력이 내 손패 수보다 큰 생물은 → 공격할 수 없다. 손을 비울수록 안전해진다
- 크기로 막기 제한 (생물, Champion of Lambholt·Battering Wurm·Silumgar Assassin) · 이 생물보다 공격력이 작은(또는 큰) 생물은 → 이것이나 내 생물을 막을 수 없다
- 큰 것만 금지, 작은 것만 금지 (지속, Hedron Fields of Agadeem·Reverence) · 공격력이 기준 이상이거나 이하인 생물은 → 공격하지 못한다
- 작아서 막히지 않음 (생물, Delney, Streetwise Lookout·Tetsuko Umezawa, Fugitive·Sidar Kondo of Jamuraa) · 공격력이 낮은 내 생물은 → 큰 생물이나 날지 못하는 생물에게 막히지 않는다. 강화하면 오히려 막힐 수 있다
- 능력 없는 생물이 유리 (생물, Jasmine Boreal of the Seven) · 아무 능력도 없는 내 생물은 → 능력이 있는 생물에게 막히지 않는다
- 대지 종류 수만큼 공격세 (지속, Collective Restraint) · 상대가 나를 공격하려면 생물마다 → 내 기본 대지 종류 수만큼 내야 한다
- 전원 도발 (주문, Taunt from the Rampart·Bothersome Quasit) · 상대 생물이 모두 공격해야 하고 가능하면 나 아닌 쪽을 치며 → 그동안 막지도 못한다
- 전투 중 합류 (생물, Kira Nerys, Firebrand) · 내 생물이 공격 중일 때 새로 들어오는 내 생물은 → 바로 공격에 참가한 상태가 된다. 전투 중에 생물을 낼 수단을 찾게 된다
- 가장 건강한 상대를 공격해야 함 (생물, Galactus, Devourer of Worlds) · 매 전투 생명이 가장 많은 상대를 공격해야 하고 → 정해진 짝 카드가 있으면 이 강제가 풀린다
- 큰 바다 괴물끼리만 막기 (생물, Serpent of Yawning Depths) · 정해진 네 바다 종족의 내 생물은 → 같은 종족이 아니면 막을 수 없다
- 여럿이 달라붙어야 막힘 (생물·지속, Hexmark Destroyer·Tromokratis·Familiar Ground) · 여섯 이상이 함께 막아야 하거나 → 반대로 한 생물로만 막을 수 있다. Tromokratis는 상대 생물 전부가 함께 막아야 한다
- 색이 맞으면 무료, 아니면 통행료 (지속, Elephant Grass·Heat Wave) · 한 색의 생물은 아예 공격이나 막기를 못하고 → 나머지는 자원이나 생명을 내야 한다
- 공격을 헛되게 하고 다시 싸우게 함 (주문, Take the Bait) · 나에게 올 전투 피해를 막고 공격자들을 다시 세워 도발한 뒤 → 전투를 한 번 더 연다. 두 번째에는 다른 상대를 쳐야 한다
- 전투를 무르고 다시 (주문, Illusionist's Gambit) · 공격자들을 전투에서 빼고 전투를 한 번 더 열어 → 그들은 가능하면 나 아닌 쪽을 공격해야 한다. 나에게 온 군대를 다른 사람에게 돌린다
- 막는 상대를 바꿔치기 (주문·생물, False Orders·Balduvian Warlord) · 이미 막은 생물 하나를 빼서 → 막혔던 공격을 풀고 다른 공격자를 막게 한다
- 막은 수비를 모두 재움 (주문, Spore Cloud) · 막은 생물을 눕히고 전투 피해를 없앤 뒤 → 싸운 생물 모두가 다음 자기 턴에 다시 서지 못한다
- 상대에게 준 졸개는 나를 못 침 (생물, Varchild, Betrayer of Kjeldor·Combat Calligrapher) · 상대가 부리는 정해진 종족은 → 나를 공격할 수 없다. 막지도 못하는 판본이 있다
- 지목해서 막게 하고 처리 (주문, Mark for Death·Irresistible Prey·Compelled Duel) · 상대 생물 하나를 반드시 막게 하거나 내 생물을 반드시 막게 만들어 → 원하는 싸움을 붙이고 나머지 공격을 통과시킨다
- 조건을 채워야 싸우는 몸 (생물, Tiger-Dillo·Leviathan·Bog Serpent·Oketra the True) · 큰 몸이지만 → 큰 아군, 정해진 종족 둘, 상대의 특정 대지, 대지 희생 등 조건을 채워야 공격하거나 막을 수 있다
- 막을 수 있는 상대가 제한된 생물 (생물, Brushfire Elemental·Departed Deckhand·Bilbo, Luckwearer) · 작은 생물, 더 큰 생물, 정해진 종류에게는 → 막히지 않는다. 아예 막히지 않는 것도 있다
- 도발하고 막기도 금지 (주문·생물, Coronation of Chaos·Insufferable Balladeer) · 고른 상대 생물은 이번 턴 막지 못하고 → 다음에 공격해야 하며 가능하면 나 아닌 쪽을 친다
- 나와 상대 생물 둘 다 도발 (생물, Kang, Suspicious Captain) · 들어올 때 고른 상대 생물과 이 생물이 함께 → 매 전투 공격해야 한다
- 강을 사이에 두고 싸움 (지속, Raging River) · 내가 공격하면 상대는 날지 못하는 생물을 왼쪽과 오른쪽으로 나누고 → 나는 공격자마다 쪽을 정한다. 그쪽에 있는 생물만 막을 수 있다
- 전투를 한 번 더 (생물·지속, Akki Battle Squad·Aggravated Assault·Éomer, Marshal of Rohan) · 강화된 생물이 공격하거나 전설 동료가 죽으면 → 생물을 다시 세우고 전투를 한 번 더 한다. Aggravated Assault는 자원을 낼 때마다 할 수 있다
- 겁먹고 못 막음 (생물, Flummoxed Cyclops) · 상대 생물이 둘 이상 공격하면 → 이 생물은 막을 수 없다
- 쓴 주문이 길을 엶 (생물, Elusive Spellfist·Bria, Riptide Rogue·Goblin Battle Jester) · 정해진 종류의 주문을 쓸 때마다 → 내 생물이 막히지 않거나 상대 생물이 막지 못한다. 공격 전에 주문을 쓰게 된다
- 통과시키고 턴 끝에 회수 (생물, Alora, Merry Thief) · 공격하는 생물 하나를 막히지 않게 하고 → 턴이 끝날 때 손으로 돌린다. 들어올 때 효과가 있는 생물을 다시 낼 수 있다
- 혼자 공격하면 막히지 않음 (생물, Ma Chao, Western Warrior) · 단독으로 공격하면 → 막히지 않는다. 다른 상대를 함께 치면 통과하는 것도 있다(Canal Courier)
- 막기는 하나로만 (생물, Mirri, Weatherlight Duelist) · 이 생물이 공격하면 → 상대는 이번 전투에서 생물 하나로만 막을 수 있다
- 막히면 모든 전투가 무효 (생물, Leery Fogbeast·Ignoble Soldier) · 이 생물이 막히면 → 이번 턴 모든(또는 자신이 주는) 전투 피해가 사라진다. 상대가 막을지 말지로 전투 전체를 정한다
- 막은 공격자 다음 턴 쉬게 하기 (생물, Wall of Dust) · 이 생물이 막은 생물은 → 다음 자기 턴에 공격할 수 없다
- 대지 생물만 다시 공격 (생물, Bumi, Unleashed) · 상대를 때리면 대지를 모두 다시 세우고 전투를 한 번 더 하되 → 대지인 생물만 공격할 수 있다
- 구역이 같은 생물만 막음 (플레인즈워커, Space Beleren) · 전장을 구역으로 나눠 → 이번 턴 생물은 같은 구역의 생물만 막을 수 있다
- 특정 플레이어만 못 막게 (대지, The Black Gate) · 생명이 가장 많은 사람을 고르면 → 그 사람의 생물은 이번 턴 고른 공격자를 막지 못한다
- 막는 데 종족 수만큼 비용 (생물, Whipgrass Entangler) · 고른 생물은 이번 턴 → 전장의 특정 종족 수만큼 자원을 내야 공격하거나 막을 수 있다
- 방어력이 더 큰 생물은 못 막음 (생물, Immobilizer Eldrazi) · 이번 턴 방어력이 공격력보다 큰 생물은 → 막을 수 없다. 막으라고 만든 벽이 무력해진다
- 공격한 생물 무사히 빼기 (생물·유물, Elvish Scout·Ebony Horse) · 공격한 내 생물을 다시 세우며 전투 피해를 없애 → 다치지 않고 수비에 남긴다
- 싸우지 않으면 죽음 (생물, Norritt·Maddening Imp·Oracle en-Vec) · 고른 상대 생물은 그 턴 공격해야 하고 → 공격하지 않으면 턴 끝에 파괴된다. Oracle은 상대가 나설 생물을 직접 고르게 한다
- 막는 상대 맞바꾸기 (생물, General Jarkeld) · 막힌 공격자 둘을 고르면 → 각각을 막던 생물들이 서로 자리를 바꾼다
- 안 막힌 공격을 막힌 것으로 (생물, Trap Runner) · 막기가 끝난 뒤 → 막히지 않은 공격자를 막힌 상태로 만든다. 막는 생물 없이 피해를 피한다
- 원래 주인은 못 때림 (생물, Xantcha, Sleeper Agent·Alexios, Deimos of Kosmos) · 매 전투 공격해야 하지만 → 원래 주인은 공격할 수 없다. 남이 부리게 되면 그 사람 손으로 다른 사람을 치게 된다
- 짝이 있으면 말을 들음 (생물, Reckless Cohort·Marauding Maulhorn) · 매 전투 반드시 공격해야 하지만 → 정해진 동료가 있으면 쉴 수 있다
- 단독 공격만, 또는 단독 금지 (생물, Master of Cruelties·Bonded Construct·Craven Hulk) · 혼자서만 공격할 수 있거나 → 반대로 혼자서는 공격이나 막기를 못한다
- 추가 전투와 턴에 맞춘 제약 (생물, Bloodthirster·Medomai the Ageless) · 이번 턴 이미 공격한 사람을 다시 치지 못하거나 → 추가 턴에는 공격하지 못한다. 같은 상대에게 되풀이하는 것을 막는다
- 방어하는 쪽의 상태를 보고 공격 (생물, Orgg·Mogg Jailer·Branded Brawlers) · 상대에게 서 있는 큰 생물, 작은 생물, 대지가 있으면 → 공격하지 못한다. 상대가 하나만 세워 두면 막을 수 있다
- 격 턴으로만 공격 (생물, Giant Turtle) · 지난 내 턴에 공격했으면 → 이번 턴은 공격할 수 없다
- 상대보다 많아야 싸움 (생물, Mogg Toady·Monstrous Hound) · 생물이나 대지를 상대보다 많이 두어야 → 공격하거나 막을 수 있다
- 비용을 내야 싸우는 생물 (생물, Qal Sisma Behemoth·Hollow Warrior·Exalted Dragon·Floodtide Serpent) · 공격하거나 막을 때마다 → 자원을 내거나, 다른 생물을 눕히거나, 대지를 바치거나, 부착물을 돌려야 한다
- 손패 수로 깨어남 (생물, Hazoret the Fervent·Kefnet the Mindful·Lupine Prototype) · 손이 한 장 이하거나, 일곱 장 이상이거나, 누군가 빈손이어야 → 싸울 수 있다
- 센 동료와 함께여야 나섬 (생물, Okk·Orcish Conscripts·Scarred Puma) · 더 센 생물이나 정해진 수, 색의 동료가 함께 공격하거나 막아야 → 자신도 나설 수 있다
- 막히지도 막지도 않음 (생물, Inkfathom Infiltrator·Sneaky Homunculus) · 막히지 않는 대신 → 자신도 막지 못한다. 공격 전용이다
- 겁이 많아 큰 것은 못 막음 (생물, Brassclaw Orcs·Spitfire Handler·Hipparion) · 공격력이 기준 이상인 생물은 → 막을 수 없거나 자원을 내야 막는다
- 겁쟁이로 바꿔 길 트기 (주문, Craterous Stomp·Pyrophobia) · 상대 생물들에게 겁쟁이 종족을 붙이면 → 거인이나 전사를 막지 못한다
- 정확히 하나로 막게 강제 (생물, Nacatl War-Pride·Gorm the Great) · 가능하면 정확히 한 생물로, 또는 둘 이상으로 → 막아야 한다. 상대의 막기 수를 내가 정한다

## 4. 피해가 계산되는 방식을 바꾼다

검색어: 피해 규칙, 배율, 두 배, 감소, 상한, 하한, 넘친 피해

- 생물끼리만 두 배 (주문, Blind Fury) · 이번 턴 모든 생물이 남은 피해를 넘기는 능력을 잃고 → 생물이 생물에게 주는 전투 피해가 두 배가 된다
- 방어력으로 때리기 (부착, Solid Footing·Bark of Doran) · 조건을 갖춘 생물은 → 공격력이 아니라 방어력만큼 전투 피해를 준다. 수비용 몸이 공격수가 된다
- 생명 바닥선 (생물, Elderscale Wurm) · 생명이 7 이상인 동안 → 피해로는 7 아래로 내려가지 않는다. 피해가 아닌 방법으로 먼저 낮춰야 한다
- 막혀도 막히지 않은 것처럼 (생물, Siege Behemoth) · 이 생물이 공격 중이면 → 내 생물은 막혔어도 상대 본체에 피해를 줄 수 있다. 막는 의미가 사라진다
- 피해를 막을 수 없게 (지속, Frenzied Baloth·Questing Beast) · 전투 피해는 → 막거나 줄이는 효과가 통하지 않는다
- 막기 무시와 배율 (주문, Insult·Isengard Unleashed) · 이번 턴 피해를 막을 수 없게 하고 → 내가 주는 피해가 두 배나 세 배가 된다
- 생명 1에서 멈춤 (생물, Fortune Thief) · 피해가 생명을 0 이하로 만들 상황이면 → 1이 남는다. 피해로는 끝낼 수 없다
- 피해에 정수 더하기 (지속, Torbran, Thane of Red Fell·Mechanized Warfare·Valley Flamecaller) · 정해진 색, 종족, 종류가 피해를 줄 때마다 → 1이나 2가 더 붙는다. 작은 피해를 여러 번 나눠 줄수록 이득이 크다
- 피해 두 배, 세 배 (지속, Furnace of Rath·Gratuitous Violence·Fiery Emancipation) · 전장에 있는 동안 피해가 배로 들어간다. 모두에게 적용되는 판본과 → 내 것만 커지는 판본이 있다
- 작은 피해를 끌어올림 (생물, Ojer Axonil, Deepest Might) · 전투가 아닌 내 피해가 이 생물의 공격력보다 작으면 → 그 공격력만큼으로 올라간다. 1짜리 피해가 큰 한 방이 된다
- 모든 피해를 같은 값으로 (주문, Equal Treatment) · 이번 턴 1 이상의 모든 피해는 → 크기와 상관없이 2가 된다
- 큰 피해만 깎기 (지속, Divine Presence·Forethought Amulet) · 일정 이상 큰 피해는 → 정해진 작은 값으로 줄어든다. 작은 피해는 그대로다
- 작은 피해는 무시 (생물, Callous Giant) · 한 번에 3 이하인 피해는 → 모두 막힌다. 한 방이 커야 다친다
- 매번 조금씩 깎기 (지속, Urza's Armor·Daunting Defender·Battletide Alchemist) · 피해를 받을 때마다 → 1씩, 또는 특정 종족 수만큼 줄어든다. 잔 공격이 무력해진다
- 하나만 남기고 막기 (생물, Temple Altisaur·Hyperion, Supreme Hero) · 특정 종족이나 내가 받는 피해는 → 얼마든 1만 들어간다
- 피해 절반 (지속, Ghosts of the Innocent·Gisela, Blade of Goldnight) · 모든 피해가 반으로 내려 계산된다. Gisela는 → 내가 받는 것은 반, 상대가 받는 것은 두 배로 한다
- 두 사람 사이만 두 배 (지속, Bitter Feud·Curse of Bloodletting) · 정한 두 사람이 서로에게 주는 피해나 한 명이 받는 피해는 → 두 배가 된다. 다른 사람들이 싸움을 구경하거나 끼어든다
- 센 대신 두 배로 맞음 (생물, Goldnight Castigator) · 이 생물이 있는 동안 → 나와 이 생물이 받는 피해가 두 배가 된다
- 이번 턴 들어온 생물은 두 배 (생물, Neriv, Heart of the Storm) · 이번 턴 새로 들어온 내 생물이 주는 피해는 → 두 배가 된다. 계속 새로 내게 된다
- 주사위만큼 더 아픔 (생물, Goblin Bowling Team) · 이 생물이 피해를 줄 때마다 → 주사위를 굴려 나온 눈만큼 더한다
- 막은 만큼 상대가 드로우 (생물, Swans of Bryn Argoll) · 이 생물이 받을 피해는 막히고 → 피해를 준 쪽 주인이 그만큼 뽑는다. 내가 직접 때려 카드를 뽑는 데 쓴다
- 막은 만큼 되돌려 주기 (생물, Phyrexian Vindicator) · 받을 피해를 모두 막고 → 막은 만큼 다른 대상에게 준다
- 피해 대신 제물 (생물, Dralnu, Lich Lord) · 이 생물이 피해를 받으면 → 다치는 대신 그 수만큼 내 카드를 희생해야 한다
- 장비가 대신 부서짐 (생물, Outfitted Jouster) · 장비한 채 피해를 받으면 피해가 막히고 → 붙은 장비 하나를 희생한다. 장비 수가 목숨 수가 된다
- 맞을 때마다 옛 상처 회복 (생물, Wolverine, Fierce Fighter) · 새 피해를 받으면 → 그 전에 받은 피해가 모두 낫는다. 한 번에 큰 피해를 줘야 쓰러진다
- 피해를 회복으로 (생물, Purity) · 전투가 아닌 피해가 나에게 오면 → 막히고 그만큼 생명을 얻는다
- 생물이 있으면 1에서 멈춤 (지속, Worship·Serra the Benevolent) · 내 생물이 하나라도 있으면 → 피해로 생명이 1 아래로 떨어지지 않는다. 상대는 생물부터 모두 치워야 한다
- 내 턴의 생명 손실 두 배 (생물, Bloodletter of Aclazotz) · 내 턴에 상대가 잃는 생명은 → 두 배가 된다
- 피해를 드로우로 나눔 (생물, Sokrates, Athenian Teacher) · 고른 생물이 이번 턴 사람에게 줄 전투 피해는 막히고 → 때린 쪽과 맞은 쪽이 그 절반만큼씩 뽑는다. 협상의 수단이 된다
- 맞은 상대에게 표식 (생물, Lightning, Army of One) · 이 생물이 전투 피해를 준 상대는 → 다음 내 턴까지 자신과 자기 카드가 받는 피해가 두 배다. 모두가 그 상대를 노리게 된다
- 내 턴에는 방어력으로 (생물, E. Honda, Sumo Champion) · 내 턴 동안 모든 생물이 → 공격력 대신 방어력만큼 피해를 준다. 공격과 수비 때 기준이 달라진다
- 자기 힘으로 자기를 때림 (주문, Cut Propulsion·Delirium) · 고른 생물이 → 자기 공격력만큼 자신(날면 두 배)이나 자기 주인을 다치게 한다. 큰 생물일수록 손해다
- 넘친 피해가 주인에게 (주문·생물, Ram Through·Flame Spill·Ravenous Tyrannosaurus) · 내 생물이 상대 생물을 때리는 효과에서 정해진 조건이면 → 죽이고 남은 피해가 그 주인에게 간다
- 피해량을 내가 정하고 함께 맞음 (생물, Volcano Hellion) · 원하는 만큼의 피해를 → 나와 대상 생물이 똑같이 받는다. 막을 수도 없다
- 생물에 준 피해가 상대 본체에도 (생물, Imodane, the Pyrohammer) · 생물 하나만 겨눈 내 주문이 피해를 주면 → 같은 양이 모든 상대에게도 간다
- 다치면 그만큼 던지기 (생물, Jennifer Walters) · 내 생물이 피해를 받으면 → 같은 양을 원하는 대상에게 준다. 턴마다 한 번이다
- 통과했을 때 피해 대신 다른 일 (생물, Orcish Squatters·Stromgald Spy·Zealot il-Vec) · 막히지 않으면 피해를 주지 않는 대신 → 상대 대지를 가져오거나 손패를 계속 공개시키거나 생물을 맞힌다
- 상처가 낫지 않음 (생물·주문, Switchgrass Grazer·Melt Through) · 피해를 준 생물에게 → 턴이 끝나도 피해가 사라지지 않는 특성을 영구히 붙인다
- 생명이 고정됨 (생물, Platinum Emperion) · 있는 동안 → 내 생명이 늘지도 줄지도 않는다.
- 생물이 될 때는 다치지 않음 (플레인즈워커, Gideon Jura·Kytheon, Hero of Akros) · 이번 턴 생물로 변해 공격할 수 있고 → 그동안 피해를 받지 않는다
- 본체 대신 생물을 때림 (생물, Soltari Guerrillas) · 상대에게 줄 전투 피해를 → 원하는 생물에게 대신 준다
- 맞을 때마다 드로우와 손실 (유물, Requiem Monolith) · 이번 턴 고른 생물이 피해를 받을 때마다 → 주인이 그만큼 뽑고 생명을 잃는다. 주인은 1 피해를 바로 받을 수도 있다
- 낸 자원만큼 피해 덧붙이기 (생물, Taii Wakeen, Perfect Shot) · 자원을 X만큼 내면 → 이번 턴 내 전투 밖 피해마다 X가 더해진다
- 한 번에 죽을 피해여야 죽음 (생물, Ogre Enforcer) · 여러 원천의 피해를 합쳐서는 죽지 않고 → 하나가 단독으로 죽을 만큼 줘야 파괴된다

## 5. 피해나 효과를 맞는 대상을 옮긴다

검색어: 피해 전가, 대신 맞기, 반사, 표적 변경, 방패

- 공격 되돌리기 (주문, Mirror Strike·Turn the Tables) · 이번 턴 나에게 올 전투 피해를 → 때린 쪽 주인이나 공격 중인 다른 생물에게 돌린다
- 상대 주문 되돌리기 (주문, Reverberation) · 피해를 주는 주문 하나를 골라 → 그 피해를 쓴 사람에게 돌린다
- 피해를 옆으로 옮기기 (주문, Kor Chant·Sivvi's Valor) · 내 생물이 이번 턴 받을 피해를 → 다른 생물이나 나 자신이 대신 받게 한다
- 대신 맞는 방패 (생물·부착, Palisade Giant·Pariah's Shield·Protector of the Crown) · 놓여 있는 동안 나(와 내 다른 카드)에게 올 피해를 → 이것이나 붙은 생물이 모두 대신 받는다. 상대는 방패부터 치워야 한다
- 맞으면 주인이 다친다 (부착, Treacherous Link) · 붙은 생물이 받을 피해를 → 그 주인이 대신 받는다. 상대 생물에 붙여 약점으로 만든다
- 서 있는 동안 몸으로 막음 (생물, Veteran Bodyguard·Martyrs of Korlis) · 서 있는 동안 막히지 않은 생물이나 유물이 나에게 주는 피해를 → 자신이 받는다. 상대가 먼저 눕히면 뚫린다
- 표적 바꾸기 (주문, Divert·Rebound) · 상대 주문의 대상을 → 다른 대상으로 돌린다. Divert는 주문 주인이 자원을 내면 막을 수 있다
- 한 명이 모두 떠안기 (주문, Gideon's Sacrifice) · 내 카드 하나를 고르면 → 이번 턴 나와 내 모두에게 올 피해를 그것이 대신 받는다
- 고른 하나가 피해를 다 받음 (지속, Ascent of the Worthy) · 다음 내 턴까지 → 내 생물들에게 올 피해가 모두 고른 하나로 간다
- 주문 피해를 쓴 사람에게 (지속, Harsh Judgment) · 고른 색의 일회성 주문이 나에게 줄 피해는 → 쓴 사람이 받는다
- 대상을 다른 생물로 (주문, Meddle) · 생물 하나만 겨눈 주문을 → 다른 생물로 돌린다
- 피해 일부 옮기기 (주문·생물, Harm's Way·Captain's Maneuver·Zhalfirin Crusader) · 받을 피해 중 정해진 양을 → 원하는 대상이 대신 받게 한다
- 같은 피해를 돌려줌 (주문, Deflecting Palm·Eye for an Eye·New Way Forward) · 고른 원천이 줄 다음 피해를 막고 → 그 주인에게 같은 양을 준다. Eye for an Eye는 막지 않고 둘 다 맞는다
- 내가 대신 맞기 (주문, Blood of the Martyr·Martyrdom) · 이번 턴 생물이 받을 피해를 → 내가 대신 받거나 고른 내 생물 하나가 조금씩 받아 낼 수 있다
- 다른 생물 겨눈 것을 가로채기 (생물, Muck Drubb) · 들어오면서 생물 하나를 겨눈 주문의 대상을 → 자기 자신으로 바꾼다
- 상대가 반드시 겨눠야 하는 표적 (생물, Coalition Flag) · 상대가 대상을 고를 때 → 가능하면 깃발을 든 생물을 하나는 골라야 한다. 중요한 카드 대신 맞아 준다
- 피해 1씩 옆으로 (생물, Warrior en-Kor·Personal Incarnation·Eladamri) · 공짜로 이 생물이 받을 피해를 1씩 → 내 다른 생물이나 나에게 옮긴다. 비용이 없어 거듭 쓸 수 있다
- 생물이 맞을 것을 내가 (유물·지속, Jade Monolith·Vassal's Duty) · 자원을 내면 → 생물이 받을 피해를 내가 대신 받는다
- 공격자가 자기를 때림 (생물, Shield Dancer) · 자원을 내면 나를 공격한 생물의 다음 전투 피해를 → 그 생물 자신이 받는다
- 맞을 생물을 상대가 고름 (유물, Nova Pentacle) · 나에게 올 피해를 생물에게 돌리되 → 누가 맞을지는 상대가 정한다
- 자기를 겨눈 주문 돌리기 (생물, Torchling·Quicksilver Dragon) · 자신만 겨눈 주문의 대상을 → 자원을 내고 다른 곳으로 바꾼다

## 6. 피해를 막거나 영향을 받지 않는다

검색어: 보호, 면역, 피해 방지, 대상 지정 불가, 무적, 색 보호

- 다섯 색을 모두 두면 무적 (지속, Spirit of Resistance) · 색마다 하나씩 전장에 두고 있으면 → 내가 받을 피해가 모두 막힌다. 한 색만 빠져도 꺼진다
- 주문이 처리되기 전 탈출구 주기 (주문, Torrent of Lava) · 이 주문이 처리를 기다리는 동안 → 모든 생물이 자신을 눕혀 이 주문의 피해를 1 막는 능력을 얻는다
- 서 있을 때만 지킴 (생물, Pristine Angel·Guardian Beast·Spectral Guardian) · 서 있는 동안 → 자신이나 아군 유물이 보호받는다. 공격하면 보호가 풀린다
- 적게 가진 사람만 보호 (지속, Sheltering Prayers) · 대지가 셋 이하인 플레이어의 기본 대지는 → 아무에게도 지정되지 않는다
- 색을 골라 단체 보호 (주문, Akroma's Blessing·Reverent Mantra) · 색 하나를 고르면 → 이번 턴 내 생물(판본에 따라 모든 생물)이 그 색의 피해, 대상 지정, 막기에서 벗어난다. 제거를 피하거나 막히지 않게 공격하는 데 쓴다
- 상대를 게임에서 잠시 떼어 놓기 (주문, Teferi's Reproach) · 상대 한 명은 자기 다음 턴까지 → 무엇의 영향도 받지 않고 생명도 변하지 않는 대신 대지 외 카드가 모두 잠시 사라진다
- 버려서 위기 넘기기 (생물, Resilient Wanderer·Trained Pronghorn·Chromium, the Mutable) · 카드를 한 장 버릴 때마다 → 색 보호, 피해 막기, 대상 지정 회피, 막히지 않음 중 정해진 것을 얻는다. 손패 전부가 방패가 된다. Chromium은 작은 인간으로 변해 숨는다
- 내 턴에만 무적 (지속·생물, Personal Sanctuary·Frodo, Determined Hero·Bilbo's Ring) · 내 턴 동안 → 피해를 받지 않거나 대상이 되지 않는다. 스스로를 해치는 카드나 공격의 위험이 줄어든다
- 이번 턴 쓰인 것에 면역 (생물, Emrakul, the World Anew) · 주문과 이번 턴 새로 나온 카드에서 → 영향을 받지 않는다. 미리 놓아 둔 카드로만 대응할 수 있다
- 무엇에 면역인지가 정체성 (생물, Emrakul, the Promised End·Tsabo Tavoc·Teysa, Envoy of Ghosts) · 색, 카드 종류, 종족, 전설 여부처럼 정해진 부류에서 → 피해, 대상 지정, 막기를 받지 않는다
- 저절로 재생 (생물, Mossbridge Troll) · 파괴될 상황마다 → 비용 없이 살아남는다
- 전투 피해 전부 막기 (주문, Winds of Qal Sisma·Respite·Chant of Vitu-Ghazi) · 이번 턴 모든 전투 피해가 사라진다. 총공격을 한 번 헛되게 만들며 → 막은 만큼 회복이 붙는 판본도 있다
- 한쪽만 남기는 피해 막기 (주문, Vine Snare·Galadhrim Ambush·Tanglesap·Hunter's Ambush) · 정해진 색, 종족, 크기, 특성의 생물이 아니면 → 이번 턴 전투 피해를 주지 못한다. 내 생물만 예외에 들게 맞춘다
- 전투에서 완전히 빠진 벽 (생물·부착, Fog Bank·Ghostly Possession·Statecraft) · 놓여 있거나 붙어 있는 동안 → 전투 피해를 주지도 받지도 않는다. 막기는 하지만 죽이지는 못한다
- 공격하는 쪽은 다치지 않음 (지속, Dolmen Gate·Iroas, God of Victory) · 내 생물은 공격하는 동안 → 전투 피해를 받지 않는다. 마음 놓고 공격하게 된다
- 막은 만큼 돌려주기 (주문, Channel Harm·Comeuppance·Refraction Trap) · 이번 턴 받을 피해를 막고 → 막은 양을 상대나 다른 대상에게 준다
- 내 것끼리는 안 다침 (지속, Light of Sanction) · 내 카드가 내 생물에게 주는 피해는 → 막힌다. 모두를 때리는 효과를 나만 피한다
- 전투 밖 피해만 막기 (생물, The Wanderer·Mark of Asylum) · 전투가 아닌 피해는 → 나와 내 카드에 통하지 않는다
- 이름을 골라 그 카드 피해 막기 (지속, Gideon's Intervention) · 카드 이름을 정하면 → 그 이름의 카드가 나와 내 것에 주는 피해가 막힌다
- 남이 주는 피해만 막기 (지속, Energy Field) · 내가 조종하지 않는 것이 주는 피해는 → 모두 막힌다. 나 자신이 주는 피해는 들어온다
- 정해진 양만 막기 (주문, Bandage·Embolden·Divine Deflection) · 이번 턴 다음에 받을 피해를 → 정해진 수만큼 줄인다. 여러 대상에 나눌 수 있는 판본도 있다
- 모든 것에서 보호 (생물, Hexdrinker·Providence of Night) · 무엇의 영향도 받지 않는다. 한 색 카드만, 여러 색 카드만 막는 식으로 → 범위를 달리한 판본이 있다
- 손패를 덱 위로 돌려 막기 (지속, Hidden Retreat·Penance) · 손의 카드 한 장을 덱 맨 위에 올리면 → 주문이나 정해진 색 하나의 피해가 막힌다. 다음 드로우를 대가로 낸다
- 자기가 못 때리는 상대 (생물, Indentured Oaf·Goblin Furrier) · 정해진 색이나 종류의 생물에게는 → 이 생물이 피해를 주지 못한다. 센 몸의 약점이다
- 상대가 내게 강요하지 못함 (생물·지속, Tamiyo, Collector of Tales·Tajuru Preserver·Ashiok, Dream Render) · 상대의 주문과 능력은 → 나에게 버리기나 희생을 시킬 수 없다. Ashiok은 상대의 효과가 자기 덱을 뒤지게 하는 것을 막는다
- 잠시 사라지게 해 피하기 (주문, Galadriel's Dismissal) · 생물 하나나 한 플레이어의 생물 전부를 → 잠시 존재하지 않는 상태로 만든다. 내 것이면 보호, 상대 것이면 방해가 된다
- 공격할 때만 노릴 수 있음 (생물, Dhalsim, Pliable Pacifist) · 공격 중이 아니면 → 상대가 대상으로 지정할 수 없다
- 복사할 수 없는 주문 (주문, Choreographed Sparks) · 이 주문은 → 누구도 복사하지 못한다
- 가진 대지 종류만큼 색 보호 (주문, Dominaria's Judgment) · 내가 둔 기본 대지 종류마다 → 그에 맞는 색에서 내 생물이 보호받는다
- 한 바퀴 완전 도피 (주문, Teferi's Protection·Flare of Fortitude) · 다음 내 턴까지 (Flare는 이번 턴만) 내 생명이 변하지 않고 무엇의 영향도 받지 않으며 → 내 카드가 모두 잠시 사라진다. 전멸 효과를 통째로 넘긴다
- 들어오면 한 바퀴 무적 (유물, The One Ring) · 직접 써서 들어왔으면 → 다음 내 턴까지 무엇의 영향도 받지 않는다
- 주문을 쓰면 아군 전체 보호 (지속, Veilstone Amulet) · 내가 주문을 쓸 때마다 → 이번 턴 내 생물은 상대가 지정할 수 없다. 싼 주문이 방패가 된다
- 나 자신이 이름에서 보호 (지속, Runed Halo) · 카드 이름을 고르면 → 그 이름의 카드에게서 나 자신이 보호받는다
- 색마다 하나씩 있는 보호막 (지속, Circle of Protection: Blue·Prismatic Circle) · 자원을 낼 때마다 → 정해진 색이 나에게 줄 다음 피해 한 번을 막는다. 큰 한 방일수록 이득이고 잔 공격에는 자원이 많이 든다
- 1만 남기고 막기 (유물, Forcefield) · 자원을 내면 막지 못한 생물의 전투 피해가 → 1만 남고 사라진다
- 매 턴 하나씩 지켜 주는 생물 (생물, Mother of Runes·Pippin, Guard of the Citadel) · 눕히면 내 생물 하나가 이번 턴 → 고른 색이나 카드 종류에서 보호된다. 상대는 이 생물부터 처리해야 한다
- 싸운 턴에만 노릴 수 있음 (생물, Lurker) · 이번 턴 공격하거나 막지 않았으면 → 주문의 대상이 되지 않는다
- 한 색으로만 건드릴 수 있음 (생물, Gaea's Revenge·Thrun, Breaker of Silence) · 초록이 아닌 주문과 능력은 → 이 생물을 대상으로 삼을 수 없다
- 아직 주문을 안 썼으면 숨음 (생물, Stoic Sphinx) · 이번 턴 내가 주문을 쓰지 않은 동안 → 상대가 지정하지 못한다. 움직이면 노출된다
- 한 플레이어 전체에 면역 (생물, True-Name Nemesis·Absolute Virtue) · 고른 플레이어나 상대 모두에게서 → 피해, 대상 지정, 막기를 받지 않는다
- 자기 몸 안 다치기 (생물, King T'Challa·Istvan, Butcher of Eln·Tresserhorn Skyknight) · 자신이 받을 피해를 모두 막거나 → 생물, 유물, 정해진 특성이 주는 피해만 막는다. 파괴나 희생은 통한다
- 서 있거나 막 들어온 동안 숨음 (생물, Walking Skyscraper·Thrasta, Tempest's Roar·Crew Captain) · 서 있는 동안이나 들어온 그 턴에는 → 대상이 되지 않거나 파괴되지 않는다. 공격하면 노출된다

## 7. 파괴되거나 떠날 때 벌어질 일을 바꾼다

검색어: 파괴, 재생 금지, 대체 효과, 덱으로, 손으로, 전체 파괴

- 재생도 막는 파괴 (주문, Wrath of God·Terminate) · 생물을 파괴하되 → 파괴를 버티게 해 주는 재생이 통하지 않는다. 같은 문구가 붙은 파괴 주문이 많다
- 부착된 것만 살아남는 청소 (주문, Winds of Rath) · 전장의 생물 중 부착물이 붙지 않은 것을 → 모두 파괴한다
- 종족으로 번지는 청소 (주문, Endemic Plague) · 바친 생물과 종족이 같은 생물을 → 모두 파괴한다. 무엇을 바치느냐가 표적을 정한다
- 죽이고 장비를 챙김 (주문, Murderous Spoils) · 생물을 파괴하고 → 붙어 있던 장비를 모두 내가 갖는다
- 죽으면 손으로 (부착, Necromancer's Magemark·Firestorm Phoenix) · 죽을 상황이면 → 대신 손으로 돌아온다. Firestorm Phoenix는 다음 내 턴까지 공개된 채 쓸 수 없다
- 죽으면 덱으로 (생물, Gravebane Zombie·Nissa's Chosen·Saiba Syphoner) · 죽을 상황이면 → 덱 맨 위, 맨 아래, 또는 섞어 넣기로 간다. 맨 위로 가면 다음 드로우가 이것이 되어 새 카드를 못 본다
- 때리면 덱으로 보냄 (생물, Weeping Angel) · 이 생물이 다른 생물에게 줄 전투 피해는 → 대신 그 생물을 덱에 섞어 넣는다
- 돌려보내되 조건이면 덱으로 (주문, Sweep Away·Consign to Dream·Ether Well·Rona's Vortex) · 손으로 돌리는 주문이 → 대상이 공격 중이거나 정해진 색이거나 추가 비용을 냈으면 덱 맨 위나 아래로 보낸다
- 다치면 바로 죽음 (지속, Death Pits of Rath·Phage the Untouchable·Greven il-Vec) · 피해를 조금이라도 받은 생물은 → 파괴된다. 피해량이 아니라 닿는 것이 중요해진다
- 새로 온 생물과 색이 겹치면 죽음 (지속, Spreading Plague) · 생물이 들어올 때마다 → 그와 색이 겹치는 다른 생물이 모두 파괴된다. 늘 마지막에 온 것만 남는다
- 피해 대신 바로 파괴 (생물, Kill-Suit Cultist) · 고른 생물이 이번 턴 다음에 받을 피해는 → 피해 대신 파괴가 된다. 1의 피해로도 큰 생물을 잡는다
- 유물만 남기는 청소 (유물, Scourglass) · 내 턴 시작에 희생하면 → 유물과 대지를 뺀 모든 것이 파괴된다. 유물 위주로 판을 짜면 나만 남는다
- 대지가 부서질 때 대신 고침 (유물, Pyramids) · 고른 대지가 이번 턴 다음에 파괴될 상황이면 → 파괴되지 않고 쌓인 피해만 사라진다

## 8. 카드나 플레이어의 능력을 망가뜨린다

검색어: 능력 상실, 약화, 회복 금지, 봉쇄, 얼리기

- 특성 하나를 상대에게서 지움 (생물, Archetype of Imagination·Archetype of Finality) · 놓여 있는 동안 상대 생물은 정해진 특성(비행, 닿으면 죽임 등)을 → 잃고 새로 얻지도 못한다
- 약한 동물로 만들기 (부착, Retro-Mutation·Observed Stasis·Frozen in Ice) · 붙은 생물은 능력을 모두 잃고 → 작아지거나 공격, 막기를 못하거나 다시 서지 못한다
- 돌려줄 때 망가진 채로 (주문, Traumatic Prank) · 생물을 한 턴 빌려 쓴 뒤에도 → 막지 못하고 매 턴 주인을 해치는 특성이 영구히 남는다
- 있는 동안 얼려 두기 (지속·생물, Time of Ice·Dungeon Geists·The Phasing of Zhalfir) · 상대 카드를 눕히거나 잠시 사라지게 하고 → 이 카드가 남아 있는 동안 돌아오지 못한다
- 회복 금지와 역회복 (지속, Sulfuric Vortex·Tainted Remedy·Skullcrack) · 생명을 얻을 상황이면 → 아무것도 얻지 못하거나 같은 양을 잃는다. 상대에게 회복을 시켜 공격하기도 한다
- 겁쟁이로 만들기 (주문, Coward) · 생물 하나가 이번 턴 막지 못하고 → 종족에 겁쟁이가 붙는다. 종족을 보는 다른 규칙과 맞물린다
- 있는 동안 능력을 지움 (생물, The Wondrous Wasp) · 들어올 때 생물 하나를 눕히고 → 자신이 남아 있는 동안 그 생물의 능력을 모두 없앤다
- 뒤집을 때 발동하는 함정 (생물, Brine Elemental·Skinthinner·Karona's Zealot) · 뒷면으로 내 둔 생물을 앞면으로 뒤집으면 → 상대가 되돌리기 단계를 건너뛰거나 생물이 파괴되거나 피해가 옮겨진다. 무엇인지 모른 채 상대해야 한다
- 남은 게임 내내 회복 금지 (생물, Stigma Lasher·Screaming Nemesis) · 이 생물에게 피해를 받은 사람은 → 게임이 끝날 때까지 생명을 얻지 못한다. 생물이 사라져도 남는다
- 눕혀 둔 동안만 묶기 (생물·유물, Thalakos Dreamsower·Rust Tick) · 상대를 때리거나 자원을 내서 카드 하나를 눕히고 → 이것이 누워 있는 동안 다시 서지 못한다. 나도 이것을 세우지 않아야 유지된다
- 상대의 보호 모두 벗기기 (대지·생물, Arcane Lighthouse·Shay Cormac) · 이번 턴 상대 카드는 → 대상 지정 불가, 파괴 불가 같은 보호 특성을 잃는다
- 상대 생물을 영구히 염소로 (생물, The Grand Goatnapper) · 고른 생물에 염소라는 종족을 영구히 붙이고 → 염소를 노리는 카드를 손에 만든다. 표적을 스스로 만든다

## 9. 다른 카드에 붙어서 규칙을 바꾼다

검색어: 부착, 장비, 저주, 강화, 감옥

- 부착물의 두 얼굴 (부착, Dog Umbra·Mishra's Domination) · 붙은 생물이 내 것이면 보호나 강화가 되고 → 상대 것이면 공격이나 막기를 못하게 된다. 한 장이 강화와 방해를 겸한다
- 붙은 대상의 색에 따라 다른 효과 (부착, Steel of the Godhead·Runes of the Deus) · 대상이 두 색 각각에 해당하면 → 색마다 정해진 강화를 따로 준다. 두 색을 모두 가진 대상이면 둘 다 받는다
- 붙은 대상의 종류에 따라 다른 효과 (부착, Rune of Speed·Rune of Flight) · 생물에 붙으면 직접 강화하고 장비에 붙으면 → 그 장비를 든 생물이 강화를 받는다
- 어울리는 주인이면 추가 강화 (장비, Butcher's Cleaver·Champion's Helm) · 장비한 생물이 정해진 종족이거나 전설이면 → 추가 능력을 준다
- 붙은 카드의 유지비 (부착, Slow Motion·Curse Artifact·Aura Flux) · 붙은 생물, 유물, 대지의 주인은 매 턴 비용을 내지 않으면 → 그것을 잃거나 피해를 받는다
- 감옥 부착 (부착, Bound in Silence·Ice Cage·Weight of Conscience) · 붙은 생물은 → 공격, 막기, 능력 중 정해진 것을 할 수 없다. 죽이지 않고 묶어 두며, 부착물을 치우면 풀려난다
- 내 손패만큼 내야 움직임 (부착, Cowed by Wisdom·Oppressive Rays) · 붙은 생물은 주인이 내 손패 수나 정해진 만큼 자원을 내야 → 공격하거나 막을 수 있다
- 제물을 바치면 하루 풀림 (부착, Volrath's Curse) · 붙은 생물은 싸우지도 능력을 쓰지도 못하지만 → 주인이 전장의 것 하나를 희생하면 그 턴만 풀린다
- 남만 공격하게 만들기 (부착, Fealty to the Realm·Spectral Grasp) · 붙은 생물은 나를 공격할 수 없고 → 판본에 따라 매 전투 공격해야 한다. 상대의 생물이 다른 상대를 향한다
- 군주가 되면 풀리는 결박 (부착, Fall from Favor) · 붙은 생물은 턴 시작에 다시 서지 못하고 → 주인이 군주가 되어야 풀린다. 지위 다툼을 일으킨다
- 다른 부착까지 막기 (부착, Anti-Magic Aura·Spectra Ward) · 붙은 생물은 주문의 대상이 되지 않고 다른 부착물도 못 붙는다. Spectra Ward는 → 모든 색을 막으면서도 이미 붙은 부착물은 떨어지지 않는다
- 막히지 않게 해 주는 부착 (부착, Cloak of Mists·Invisibility·Awesome Presence) · 붙은 생물은 막히지 않거나 → 특정 종류만 막을 수 있거나, 막으려면 상대가 자원을 내야 한다
- 원주인만 막을 수 있음 (부착, Become the Pilot) · 붙은 생물은 → 원래 주인 쪽을 공격할 때가 아니면 막히지 않는다
- 강해지는 대신 못 싸움 (부착, Cagemail·Maniacal Rage) · 능력치가 오르는 대신 → 공격이나 막기 중 하나를 못한다. 내 것에는 강화로, 상대 것에는 방해로 쓴다
- 맞는 주인이면 약, 아니면 독 (부착, Bonds of Faith·Gift of Fangs·Burden of Proof) · 붙은 생물이 정해진 종족이면 강해지고 → 아니면 약해지거나 싸우지 못한다. 내 종족에는 강화, 상대에게는 제거로 쓴다
- 선물이지만 나는 못 때림 (부착, Vow of Lightning·Vow of Duty·Predatory Impetus) · 붙은 생물을 강하게 만들되 → 나를 공격하지 못하거나 계속 공격하게 만든다. 상대의 생물에 붙여 다른 상대를 치게 한다
- 혼자서만, 또는 혼자서는 못 (부착, Errantry·Sightless Brawler) · 크게 강해지는 대신 → 단독으로만 공격할 수 있거나 반대로 단독으로는 공격할 수 없다
- 흔한 색이면 강화 없음 (부착, Heroic Defiance) · 붙은 생물이 전장에서 가장 많은 색과 겹치면 → 강화가 꺼진다. 드문 색을 고르게 된다
- 싸우거나 사라지거나 (부착, Instill Furor) · 붙은 생물은 → 그 턴 공격하지 않으면 턴 끝에 희생된다
- 매 턴 값을 내지 않으면 넘어감 (부착, Custody Battle·Coral Net·Withercrown) · 붙은 생물의 주인이 매 턴 대지를 바치거나 카드를 버리지 않으면 → 생물을 상대에게 넘기거나 잃는다
- 부착된 종류에 따라 때리지 못함 (부착, Armament of Nyx) · 붙은 생물이 지속 마법 종류면 두 번 때리고 → 아니면 그 생물이 주는 피해가 모두 막힌다
- 생물 금지 저주 (부착, Brand of Ill Omen·Curse of Exhaustion·Grievous Wound) · 생물 주인이나 플레이어에게 붙이면 → 생물 주문을 못 쓰거나, 턴에 주문 하나만 쓰거나, 회복을 못한다
- 대지에 기능 달기 (부착, Hostile Realm·Security Blockade) · 붙은 대지는 자원을 내는 대신 → 눕혀서 막기를 금지하거나 피해를 1 막을 수 있다
- 짝을 이루는 장비 (장비, Groom's Finery·Bride's Gown·Combadge) · 정해진 다른 장비가 내 다른 생물에 붙어 있으면 → 둘 다 추가 강화를 받는다
- 장비를 여럿 겹치면 강화 (장비, Brass Knuckles) · 장비가 둘 이상 붙어 있으면 → 두 번 때린다
- 던지면 상대 손에 넘어감 (장비, Shuriken) · 장비를 떼어 피해를 주면 → 맞은 생물의 주인이 그 장비를 갖는다. 닌자가 던졌으면 넘어가지 않는다
- 떼어 내면 한 번 막기 (장비, Blinding Powder) · 장비를 생물에게서 떼면 → 그 턴 그 생물이 받을 전투 피해가 막힌다
- 빌려주는 갑옷 (장비, Assault Suit) · 장비한 생물은 강해지되 → 나를 공격할 수 없고 희생할 수도 없다
- 지휘관 색이 아닌 모든 색 막기 (장비, Commander's Plate) · 내 지휘관이 쓰지 않는 색 전부에서 → 보호받는다. 색이 적을수록 보호가 넓다
- 눕히면 다른 것이 선다 (부착, Nature's Chosen·Tourach's Gate) · 붙은 생물이나 대지를 눕히면 → 다른 카드를 세우거나 공격자를 강화한다
- 건드리면 죽는 강화 (부착, Spinal Graft·Fatal Mutation) · 붙은 생물이 무언가의 대상이 되거나 앞면으로 뒤집히면 → 바로 파괴된다
- 돈을 내고 전투에서 빼기 (부착, Imprison) · 붙은 생물이 공격이나 막기를 할 때마다 자원을 내면 전투에서 빠지고 → 내지 않으면 이 부착물이 파괴된다
- 누우면 벌금 (부착, Seizures) · 붙은 생물이 누울 때마다(공격이나 능력 사용) → 주인이 자원을 내지 않으면 피해를 받는다
- 맞은 생물은 계속 누움 (장비, Neko-Te) · 장비한 생물에게 다친 생물은 눕고 → 이 장비가 있는 동안 다시 서지 못한다
- 작게 줄여 통과시키기 (장비, Atomic Microsizer) · 장비한 생물이 공격할 때 고른 생물은 → 1/1로 작아지고 막히지 않는다. 큰 공격자나 작은 특수 공격자 중 누구에게 쓸지 고른다
- 상대 생물에 달아 주는 칼 (장비, Bloodthirsty Blade) · 내 생물이 아니라 → 상대의 생물에 붙인다
- 들 자격이 필요한 장비 (장비, O-Naginata·Gate Smasher·Konda's Banner) · 공격력이나 방어력이 기준 이상이거나 전설인 생물에만 → 붙일 수 있다

## 10. 조건이 되면 강해지거나 모습이 바뀐다

검색어: 조건부 강화, 변신, 짝, 종족, 손패 수, 생명 기준, 단계

- 상대가 다쳤을 때 강해짐 (생물, Guul Draz Vampire·Anya, Merciless Angel) · 상대 생명이 기준 아래면 → 능력치나 파괴되지 않음 같은 특성을 얻는다. 마무리 단계에서 살아난다
- 눕고 선 상태에 따라 다른 강화 (장비, Sword of the Paruns) · 장비한 생물이 행동해 누워 있으면 누운 아군의 공격력이 → 서 있으면 선 아군의 방어력이 오른다
- 남의 턴에만 강함 (생물, Oak Street Innkeeper·Warden of the Wall·Mesa Lynx) · 내 턴이 아닐 때만 → 단단해지거나 생물이 되거나 누운 아군을 보호한다. 반대로 내 턴에만 강한 것도 있다(Faithful Pikemaster)
- 덱이 비면 최강 (생물, Living Conundrum) · 덱에 카드가 한 장도 없으면 → 거대한 비행 생물이 된다. 패배 직전 상태를 일부러 노리게 한다
- 카드에 쌓이는 강도 (생물, Awestruck Cygnet) · 카드에 기록된 강도가 기준에 이르면 → 이름과 능력치가 다른 형태로 바뀐다
- 짝이 있으면 강해짐 (생물, Dragonloft Idol·Bant Sureblade·Cloudreach Cavalry) · 정해진 종족, 색, 종류의 다른 아군이 있으면 → 능력치와 특성을 얻는다. 대지 수, 유물 수처럼 개수를 보는 판본도 많다(Woodborn Behemoth)
- 짝이 있으면 오히려 묶임 (생물, Ethrimik, Imagined Fiend) · 다른 아군 생물이 있으면 → 공격도 막기도 못한다. 혼자 세워야 한다
- 혼자일 때 강함 (지속, Homicidal Seclusion·Deadly Wanderings) · 내 생물이 정확히 하나면 → 그 생물이 크게 강해진다
- 같은 이름을 많이 모으면 깨어남 (탈것, Phoenix Fleet Airship) · 같은 이름의 카드가 여덟 이상이면 → 스스로 생물이 된다
- 생명이 많으면 강함 (생물, Serra Ascendant·Blood Baron of Vizkopa) · 내 생명이 높은 기준을 넘으면(상대 생명 조건이 붙기도 한다) → 크게 강해진다. 회복이 곧 공격력이 된다
- 손패가 많으면 강함 (생물, Secretkeeper·Deathmask Nezumi) · 손에 일곱 장 이상이거나 모든 상대보다 많으면 → 강해진다. 쓰지 않고 쥐고 있게 된다
- 손패가 거의 없으면 강함 (생물, Neheb, the Worthy·Carnage Interpreter) · 손이 한 장 이하면 → 자신이나 종족이 강해진다. 빨리 털어 쓰게 된다
- 색 헌신으로 깨어나는 신 (지속, Thassa, God of the Sea·Iroas, God of Victory) · 전장 카드들의 비용에 든 특정 색 기호 수가 기준보다 적으면 → 생물이 아니다. 기준을 넘기면 몸이 생긴다. 평소에는 생물 제거에 걸리지 않는다
- 나온 턴에만 특전 (지속, The Wandering Emperor·Keldon Strike Team·Shardmage's Rescue) · 들어온 그 턴 동안만 → 능력을 상대 턴에도 쓰거나, 아군이 바로 공격하거나, 대상 지정을 피한다
- 첫 피해를 주기 전까지 숨음 (생물, Ratonhnhaké:ton) · 아직 피해를 준 적이 없는 동안 → 대상이 되지 않고 막히지 않는다. 첫 일격 뒤에는 평범해진다
- 붙은 부착물 수로 단계 성장 (생물, Timber Paladin) · 부착된 것이 하나, 둘, 셋 이상일 때마다 → 능력치와 특성이 다른 단계로 바뀐다
- 장비하거나 부착하면 깨어남 (생물, Raksha Golden Cub·Kor Duelist·Pillar of War) · 무언가 붙어 있으면 → 자신이나 같은 종족 전체가 강해지거나 공격할 수 있게 된다
- 한 번 거대화하면 영구 특성 (생물, Hundred-Handed One·Fleecemane Lion·Colossus of Akros) · 거대화 상태가 되면 → 이후 계속 새 특성을 갖는다. 백 마리를 한꺼번에 막는 것도 있다
- 둘이 짝을 맺음 (생물, Silverblade Paladin·Wolfir Silverheart·Tandem Lookout) · 다른 생물 하나와 짝이 되어 있는 동안 → 둘 다 같은 능력을 얻는다. 한쪽을 없애면 둘 다 약해진다
- 누우면 켜지는 전역 규칙 (생물, Archelos, Lagoon Mystic·Mirri, Weatherlight Duelist·Quicksilver, Speedster) · 누워 있으면 → 다른 카드가 누운 채 들어오거나, 나를 공격할 수 있는 생물이 하나로 줄거나, 주문을 아무 때나 쓴다. Archelos는 서 있으면 반대로 모두 선 채 들어온다
- 공격할 때와 아닐 때 기준이 다름 (생물, Gaea's Liege) · 평소에는 내 숲 수가 → 공격 중에는 상대 숲 수가 능력치가 된다
- 짝수 홀수로 달라짐 (생물, Kianne, Corrupted Memory) · 공격력이 짝수면 생물 아닌 주문을 → 홀수면 생물 주문을 아무 때나 쓸 수 있다
- 파티를 채우면 상향 (생물, The Destined Warrior·Linvala, Shield of Sea Gate) · 정해진 네 직업을 다 모으면 → 효과가 커지거나 상대 카드 하나를 공격, 막기, 능력 사용까지 통째로 멈춘다
- 특성 개수만큼 강해짐 (생물, Akroma, Vision of Ixidor) · 전투마다 내 다른 생물은 → 가진 특성 종류 하나마다 능력치가 오른다
- 두 색을 모두 두면 크게 (지속, Ana Sanctuary·Dega Sanctuary) · 정해진 두 색 중 하나가 있으면 작은 효과가 → 둘 다 있으면 큰 효과가 매 턴 난다
- 공격력이 서로 다른 셋 (생물, Augur of Autumn·Ritual of Hope·Sungold Sentinel) · 공격력이 모두 다른 생물 셋 이상을 두면 → 덱 위 생물을 쓰거나 효과가 커진다. 크기를 골고루 갖추게 된다
- 생물 수로 단계 강화 (생물, Jetmir, Nexus of Revels) · 내 생물이 여섯, 아홉 이상일 때마다 → 전체 강화가 겹겹이 더해진다
- 한 색으로만 채우면 강화 (지속, Angelic Voices) · 흰색이나 유물이 아닌 생물을 하나도 두지 않은 동안 → 내 생물 전체가 강해진다. 섞는 순간 꺼진다
- 생명이 위태로우면 강해짐 (주문·생물, Courageous Resolve·Thraben Doomsayer·Faith's Shield) · 내 생명이 5 이하면 → 아군이 강해지거나 이번 턴 지지 않게 되는 등 효과가 커진다. 일부러 낮게 버티는 선택이 생긴다
- 큰 생물이 있으면 강화 (주문, See the Unwritten·Crater's Claws·Winds of Qal Sisma) · 공격력 4 이상인 생물을 두고 있으면 → 주문이 더 크게 작동하거나 상대에게만 불리해진다
- 공격력 합이 기준이면 열리는 능력 (생물, Shaman of Forgotten Ways·Crater Elemental) · 내 생물의 공격력 합이 8 이상이면 → 능력을 쓸 수 있다. Shaman은 모두의 생명을 각자의 생물 수로 바꾼다
- 손이 완전히 비면 폭주 (주문·생물, Infernal Tutor·Rakdos Pit Dragon·Tragic Fall·Lyzolda, the Blood Witch Avatar) · 손에 카드가 없으면 → 생물이 강해지고 주문이 상향되고 능력이 열린다. 마지막 한 장까지 먼저 털게 된다
- 대지가 파괴될 때 대신 희생 (부착, Harmonious Emergence) · 붙은 대지가 파괴될 상황이면 → 이 부착물이 대신 사라지고 대지는 그 턴 파괴되지 않는다
- 놓은 대지의 종류로 달라짐 (생물, Akoum Hellkite·Guul Draz Overseer) · 대지를 놓을 때마다 효과가 나고 → 정해진 종류의 대지면 두 배가 된다
- 지휘관이 있을 때 함께 강해짐 (생물, Thunderfoot Baloth·Tyrant's Familiar·Loyal Unicorn) · 내 지휘관이 전장에 있으면 → 이 생물이 커지고 추가 능력을 얻는다
- 최고 속도에 이르면 열림 (지속·생물, Vnwxt, Verbose Host·Hour of Victory·Far Fortune, End Boss) · 단계로 오르는 속도가 최고가 되면 → 드로우가 두 배가 되거나 피해가 늘거나 강한 능력이 열린다
- 유물 셋이면 켜짐 (생물·주문, Puresteel Paladin·Etched Champion·Galvanic Blast) · 유물을 셋 이상 두면 → 강화, 면역, 무료 장비, 더 센 주문이 한꺼번에 켜진다. 상대는 유물 하나만 깨도 끌 수 있다
- 상대가 움직이면 깨어나는 카드 (지속, Opal Titan·Veiled Serpent·Veiled Apparition) · 상대가 주문이나 생물을 쓰면 → 가만히 있던 카드가 생물로 바뀐다. Opal Titan은 그 주문의 색에서 보호받는다. 상대가 주문을 아끼게 된다
- 조건을 채우면 뒤집히는 신 (생물, Ojer Axonil, Deepest Might·Ojer Kaslem, Deepest Growth·Aclazotz, Deepest Betrayal) · 이번 턴 붉은 피해를 넷 이상 줬거나 내 전장에 열 개 이상 깔렸거나 누군가 손이 한 장 이하면 → 다른 면으로 뒤집을 수 있다
- 이름이 다른 대지 아홉 (유물, Monument to Perfection) · 정해진 부류의 이름이 서로 다른 대지를 아홉 이상 두면 → 거대한 생물로 바뀐다
- 순서대로 진화하는 생물 (생물, Figure of Fable·Surge Engine) · 자원을 내 단계마다 종족, 색, 능력을 바꾸고 → 앞 단계가 되어 있어야 다음 단계로 간다
- 생물에 붙인 스티커가 힘이 됨 (생물, _____ _____ _____ Trespasser·Big Winner) · 카드에 이름 스티커를 붙인 수만큼 강해지거나 → 스티커 붙은 카드를 두면 특성을 얻는다
- 가장 흔한 색을 처단 (생물, Tsabo's Assassin) · 전장에서 가장 많은 색을 가진 생물만 → 파괴할 수 있다
- 짝 셋을 모으면 (생물·유물, Mine Worker·Scepter of Empires) · 정해진 이름의 다른 둘을 함께 두면 → 회복이나 피해가 세 배가 된다
- 자신이 커야 쓰는 능력 (생물, Bloodshot Trainee·Greenhilt Trainee·Kitsa, Otterball Elite) · 이 생물의 공격력이 기준 이상이면 → 큰 능력을 쓸 수 있다. 처음에는 모자라 강화가 필요하다
- 종족마다 다른 능력을 모음 (생물, Tribal Golem·Tek) · 정해진 종족이나 대지를 하나 둘 때마다 → 그에 맞는 능력이 하나씩 켜진다. 여러 가지를 섞을수록 완성된다
- 덱이 얇아지면 거대해짐 (생물, Isleback Spawn) · 누구의 덱이든 스무 장 이하가 되면 → 크게 강해진다
- 가장 흔한 색이면 약해짐 (생물, Halam Djinn) · 전장에서 정해진 색이 가장 많으면 → 이 생물이 약해진다
- 대지를 다 써야 강함 (생물, Spur Grappler·Fen Stalker·Vintara Snapper) · 서 있는 내 대지가 하나도 없으면 → 강해지거나 보호받는다. 자원을 남김없이 쓰게 된다
- 상대가 비어 있으면 강함 (생물, Guul Draz Specter·Vexing Beetle·Rankle, Pitiless Trickster) · 상대의 손이나 생물이 비어 있으면 → 크게 강해진다. 먼저 상대를 비우게 한다
- 여럿이 막으면 약해짐 (생물, Rampaging Cyclops) · 둘 이상이 함께 막으면 → 공격력이 떨어진다
- 써서 냈을 때만 특전 (생물, The Tarrasque) · 비용을 내고 써서 나왔으면 → 바로 공격하고 대상 지정에 큰 값을 요구한다. 다른 방법으로 불러내면 없다
- 남의 것 셋을 가져야 깨어남 (생물, Mind Flayer, the Shadow) · 원래 내 것이 아닌 카드를 셋 이상 부리고 있어야 → 생물이 된다

## 11. 이번 턴에 한 일이 다음 효과를 키운다

검색어: 이번 턴 조건, 순서, 사망, 대지 놓기, 공격 여부

- 이번 턴 한 일로 켜짐 (생물, Lyse Hext·Evangel of Synthesis·Darkblade Agent) · 이번 턴 주문을 몇 개 썼거나 카드를 두 장 뽑았거나 덱 위를 들여다봤으면 → 그 턴 동안 강해진다. 공격 전에 준비 행동을 하게 된다
- 이번 턴 둘 이상 놓으면 축제 (생물, Goddric, Cloaked Reveler·Armory Mice) · 이번 턴 대지 아닌 카드 둘 이상이 내 전장에 들어왔으면 → 그 턴 강해지거나 용으로 바뀐다. 한 턴에 몰아 놓게 된다
- 이번 턴 회복했으면 (지속·주문, Tragedy Feaster·Withering Curse) · 이번 턴 생명을 얻었으면 → 불리한 희생이 면제되거나 약화가 전체 파괴로 커진다
- 이번 턴 대지를 놓았으면 강화 (주문, Searing Blaze·Groundswell·Rest for the Weary) · 이번 턴 내 대지가 들어왔으면 → 효과가 두세 배로 커진다. 대지를 아꼈다가 맞춰 놓게 된다
- 이번 턴 누가 죽었으면 (주문, Tragic Slip·Brimstone Volley·Gruesome Discovery) · 이번 턴 생물이 죽었으면 → 효과가 훨씬 커진다. 전투나 희생을 먼저 치르고 쓰게 된다
- 이번 턴 공격했으면 (주문·생물, Arrow Storm·Perforating Artist·Bellowing Saddlebrute) · 이번 턴 공격했으면 → 전투 뒤에 쓰는 주문이 커지거나 상대가 대가를 치르거나 내 손해가 면제된다. 공격부터 하고 쓰게 된다
- 이번 턴 내 것이 떠났으면 (지속, Aether Revolt) · 이번 턴 내 전장의 것이 사라졌으면 → 내가 주는 전투 밖 피해가 2씩 커진다
- 이번 턴 일곱이 죽으면 대박 (생물, Tallyman of Nurgle) · 턴 끝에 이번 턴 죽은 생물이 있으면 한 장을 뽑고 생명 1을 잃으며 → 일곱 이상이면 일곱 장과 생명 7로 커진다
- 이번 턴 무언가 떠났으면 (주문·부착, Tragic Trajectory·Chorale of the Void) · 이번 턴 대지 아닌 카드가 전장을 떠났거나 특별한 방식으로 주문을 썼으면 → 효과가 크게 커지거나 유지 조건이 채워진다
- 이번 턴 죽은 것이 있어야 낼 수 있음 (생물, Grim Wanderer) · 이번 턴 생물이 죽었어야만 → 이 생물을 쓸 수 있다
- 이번 턴 다섯이 죽으면 뭐든 찾기 (생물, Lagomos, Hand of Hatred) · 이번 턴 생물 다섯 이상이 죽었으면 → 덱에서 아무 카드나 가져온다

## 12. 조건을 맞추거나 더 내면 강해지는 카드

검색어: 추가 비용, 상향, 색 비용, 둘 다 고르기

- 버린 턴에만 쓸 수 있음 (생물, Asmoranomardicadaistinaculdacar) · 이번 턴 카드를 버렸으면 → 정해진 비용으로 쓸 수 있다
- 조건이 되면 둘 다 고르기 (주문, Flame of Anor·Will of the Sultai·Inscription of Ruin) · 여러 효과 중 하나를 고르는 주문이 → 특정 종족이나 지휘관이 있거나 추가 비용을 냈으면 둘 이상을 함께 쓴다
- 조건이 맞으면 더 뽑기 (주문, Nasty End·Jace's Triumph·Secrets of the Golden City) · 두 장을 뽑되 바친 생물이 전설이거나 특정 카드가 있거나 달성 상태면 → 세 장을 뽑는다
- 낸 색에 따라 효과가 붙음 (주문, Batwing Brume·Boros Fury-Shield) · 비용을 어떤 색 자원으로 냈는지에 따라 → 피해 막기, 생명 손실 등이 각각 더해진다
- 더 내면 더 큰 효과 (주문, Might of Murasa·Grow from the Ashes·Candy Grapple) · 쓸 때 추가 비용을 내거나 무언가를 바치면 → 같은 주문이 큰 효과로 바뀐다. 초반에는 싸게, 후반에는 크게 쓴다
- 낸 색에 따라 금지 종류가 달라짐 (주문, Moonhold) · 어떤 색 자원을 냈느냐에 따라 → 대지 놓기, 생물 쓰기, 또는 둘 다를 막는다
- 정해진 색으로 내지 않으면 사라짐 (생물, Patagia Viper·Revenant Patriarch) · 비용에 특정 색 자원을 쓰지 않으면 → 들어오자마자 희생되거나 덤 효과를 잃는다
- 상대의 색에 맞추면 큰 피해 (주문, Burning Hands·Lithomantic Barrage) · 작은 피해를 주되 → 대상이 정해진 색이면 몇 배로 커진다. 상대에 따라 가치가 갈린다
- 큰 수를 내면 두 배 (주문, Shatterskull Smashing) · 낸 자원 X만큼 피해를 주되 → X가 6 이상이면 두 배가 된다. 후반까지 아끼게 된다

## 13. 쓸 수 있는 때가 정해져 있다

검색어: 타이밍, 시점 제한, 턴당 한 번, 게임당 한 번, 초반 금지, 기습

- 제때 쓰면 강화 (주문, Precognitive Perception·Summary Judgment) · 상대 턴에도 쓸 수 있는 주문을 자기 주요 단계에 쓰면 → 더 큰 효과로 바뀐다. 기습성과 위력 중 하나를 고르게 한다
- 조건이 맞으면 기습 배치 (생물, Hungering Yeti) · 정해진 색의 카드가 전장에 있으면 → 원래 내 턴에만 내는 생물을 아무 때나 낼 수 있다
- 쓸 수 있는 순간이 좁은 주문 (주문, Master Warcraft·Berserk·Mirror Match) · 공격 선언 전, 막기 선언 중, 상대 턴의 전투 중처럼 → 정해진 순간에만 쓸 수 있다. 미리 자원을 남기고 때를 재게 된다
- 상황이 맞아야 쓰는 주문 (주문, Even the Odds·Feast of Blood·Talara's Battalion·Lure of Prey) · 내 생물이 더 적거나, 특정 종족 둘을 두었거나, 이번 턴 다른 주문을 썼거나, 상대가 생물을 냈어야 → 쓸 수 있다
- 전장에 하나만 허용 (주문, Tidal Influence) · 같은 이름이 이미 놓여 있으면 → 쓸 수 없다
- 손에서 버려 쓰는 능력 (생물, Shinen of Fear's Chill·Ghost-Lit Stalker) · 전장에 내는 대신 자원을 내고 손에서 버리면 → 능력만 한 번 쓴다. 생물과 주문을 겸한다
- 상대가 움직이면 나도 아무 때나 (생물, Captain Mar-Vell, Space-Born) · 이번 턴 상대가 주문을 썼으면 → 나도 모든 주문을 아무 때나 쓸 수 있다
- 다른 곳에서 쓰면 더 큼 (주문, Twinned Vision·See the Truth) · 손이 아닌 곳에서 썼으면 → 가져오는 카드 수가 두세 배가 된다
- 쓸수록 커져 추가 턴까지 (주문, Piece It Together) · 카드에 쌓인 강도가 4면 → 카드 한 장 대신 턴을 하나 더 얻는다
- 손에서 보여 주기만 하는 능력 (주문, Writ of Passage) · 자원을 내고 손의 카드를 공개하면 → 쓰지 않고도 효과를 낸다. 카드는 손에 남는다
- 초반 세 턴 사용 금지 (생물, Spider-Man 2099·Jace Reawakened) · 게임의 내 첫째, 둘째, 셋째 턴에는 → 쓸 수 없다
- 같은 카드 한 장 더 버려 발동 (생물, Oriss, Samite Guardian) · 손에서 같은 이름의 카드를 버리면 → 상대 한 명이 이번 턴 주문도 공격도 못한다. 겹쳐서 놀던 전설 카드가 쓸모를 얻는다
- 내 턴 시작에만 터지는 능력 (생물, Augur of Skulls·Emberwilde Augur·Life Chisel) · 스스로를 희생하는 능력을 → 내 턴 시작 단계에만 쓸 수 있다. 상대에게 한 턴의 대응 시간을 준다
- 한 번만 쓰는 능력 (생물, Duggan, Private Detective·Touch of Vitae) · 강한 능력이지만 → 게임에서 딱 한 번만 쓸 수 있다. 언제 쓸지 아끼게 된다
- 상대가 생명을 잃은 턴에만 (생물, Rakdos, Lord of Riots) · 이번 턴 상대가 생명을 잃었어야 → 쓸 수 있다
- 누운 것만 빼앗을 수 있음 (부착, Enthralling Hold·Dream Leash) · 쓸 때 대상으로 → 이미 누워 있는 카드만 고를 수 있다. 상대가 행동한 직후를 노린다
- 한 턴 묵어야 쓰고, 쓰면 부서짐 (유물, Rocket Launcher) · 내 턴 시작부터 계속 갖고 있었어야 쓸 수 있고 → 쓰면 그 턴 끝에 파괴된다. 한 턴에 자원을 몰아 쓰게 된다
- 전투 중에만 생물 (유물, Jade Statue) · 전투하는 동안에만 자원을 내면 → 전투가 끝날 때까지 생물이 된다. 전투 밖의 생물 제거를 피한다
- 공격 선언 전 내 턴에만 (생물, Cao Cao, Lord of Wei·King's Assassin) · 강한 능력을 → 내 턴의 공격 전에만 쓸 수 있다. 상대 턴에 대응하는 데는 못 쓴다
- 달성 상태여야 추가 턴 (생물, Timestream Navigator) · 도시의 축복을 얻은 뒤 자원을 내고 자신을 덱 맨 아래로 보내면 → 턴을 하나 더 얻는다. 다시 뽑으면 또 쓸 수 있다
- 느린 시점에만 쓰는 능력 (생물·유물·대지, Brave-Kin Duo·The Raven Man) · 강화, 버리기, 드로우 같은 흔한 능력에 → 내 주요 단계에만 쓸 수 있다는 제한을 붙인다. 상대 턴 기습을 막는 이 문구가 매우 많다
- 턴마다 한 번 제한 (생물, Blazing Rootwalla·Heir of Falkenrath) · 자원이나 카드를 내고 강해지는 능력을 → 한 턴에 한 번만 쓸 수 있다. 자원이 많아도 몰아 쓰지 못한다

## 14. 유지하려면 계속 값을 치러야 한다

검색어: 유지비, 제물, 희생, 턴 시작 비용, 들어올 때 대가

- 매 턴 유지비 (지속, The Tabernacle at Pendrell Vale·Kataki, War's Wage·Vile Consumption) · 모든 생물이나 유물이 자기 주인의 턴 시작마다 자원이나 생명을 요구하고 → 내지 않으면 사라진다. 많이 깔수록 부담이 커진다
- 턴마다 하나씩 줄어드는 판 (지속, Possessed Portal) · 턴이 끝날 때마다 모두가 → 카드를 버리지 않으면 전장의 것을 하나 희생한다
- 매 턴 생물을 하나씩 바침 (생물·지속, Magus of the Abyss·Woebringer Demon·Mogis, God of Slaughter) · 턴 시작마다 각자 생물 하나를 잃거나 피해를 받는다. Woebringer Demon은 → 바칠 생물이 없는 사람이 나오면 스스로 사라진다
- 되돌리거나 생명 내기 (지속, Blood Clock) · 턴 시작마다 자기 카드 하나를 손으로 돌리지 않으면 → 생명을 낸다
- 셋 중 하나를 잃게 하는 저주 (부착, Torment of Scarabs·Cruel Reality·Starseer Mentor) · 상대는 매 턴 카드 버리기, 전장의 것 희생, 생명 손실 중 → 하나를 골라야 한다
- 전용 자원으로 유지 (생물·지속, Lathnu Hellion·Static Prison·Electrozoa) · 턴마다 따로 모은 에너지를 내지 않으면 → 희생되거나 눕는다. 정해진 턴 수만 쓰는 강한 카드가 된다
- 매 턴 가장 약한 것 제거 (지속, Porphyry Nodes) · 턴 시작마다 → 전장에서 공격력이 가장 낮은 생물이 파괴된다. 동률이면 내가 고른다. 큰 생물만 세우게 된다
- 많아지면 터지는 청소 (지속, Planar Collapse) · 전장의 생물이 넷 이상이 되면 → 스스로 희생되며 생물을 모두 파괴한다. 누구나 셋까지만 두려 한다
- 제물을 못 바치면 내가 다침 (생물, Lord of the Pit·Xathrid Demon·Ravenous Demon) · 매 턴 다른 생물이나 정해진 종족을 바쳐야 하고 → 못 바치면 큰 피해를 받는다. 강한 몸의 대가로 먹이를 대야 한다
- 제물을 못 바치면 상대가 내 것을 가져감 (생물, Infernal Denizen) · 매 턴 대지 둘을 바치지 못하면 → 누운 채 상대가 내 생물 하나를 가져갈 수 있다
- 손을 태워 유지 (생물, Molten-Tail Masticore) · 매 턴 카드를 한 장 버리지 않으면 → 희생된다
- 가진 만큼 늘어나는 유지비 (생물, Extravagant Spirit·Fettergeist) · 매 턴 손패 수나 다른 생물 수만큼 자원을 내지 않으면 → 희생된다. 손이나 전장을 비워 두게 된다
- 대지를 손으로 돌려 유지 (생물·부착, Waterspout Djinn·Vapor Snare) · 매 턴 내 대지 하나를 손으로 돌리지 않으면 → 희생된다
- 특정한 것을 바쳐 유지 (지속·생물, Contamination·Endless Wurm·Cosmic Larva) · 매 턴 생물, 대지, 부착물 등 정해진 것을 희생하지 않으면 → 사라진다
- 생물을 눕혀 유지 (지속, Koskun Falls) · 매 턴 내 생물 하나를 눕히지 않으면 → 사라진다
- 안 내면 이번 턴만 못 움직임 (생물, Carnophage·Heavyweight Demolisher·Apocalypse Demon) · 턴 시작에 생명이나 자원을 내지 않으면 → 사라지는 대신 눕기만 한다. 그 턴 공격을 쉬는 선택이 된다
- 누구든 대신 내 줄 수 있는 유지비 (지속, Icy Prison) · 매 턴 아무 플레이어나 비용을 내면 유지되고 → 아무도 내지 않으면 사라진다
- 안 내면 잠시 사라짐 (생물, Warping Wurm) · 매 턴 비용을 내지 않으면 → 희생되는 대신 잠시 존재하지 않는 상태가 된다
- 버리거나 바치거나 (주문, Read the Runes) · 원하는 수만큼 뽑고 한 장마다 → 손에서 버리거나 전장의 것을 희생한다
- 못 바치면 생명 절반 (지속, Skull Storm) · 상대마다 생물을 희생하고 → 못 하면 생명의 절반을 잃는다
- 셋 중 하나를 X번 (주문, Torment of Hailfire) · 낸 자원만큼 반복해 → 상대는 매번 생명 손실, 카드 버리기, 전장의 것 희생 중 하나를 치른다
- 바칠 종류마다 차례로 묻기 (주문, Invoke Despair) · 생물, 부착·지속, 플레인즈워커를 차례로 희생시키고 → 없는 종류마다 생명을 잃게 하고 내가 카드를 뽑는다
- 들어올 때 큰 제물 요구 (생물·대지, Jokulmorder·Phyrexian Dreadnought·Balduvian Horde) · 들어오면서 대지, 카드, 생물 등 정해진 값을 바치지 않으면 → 스스로 희생된다
- 바치지 못하면 버림 (지속, Momentum Breaker) · 상대마다 생물이나 탈것을 희생하고 → 없는 사람은 카드를 버린다
- 두 번 내야 정착 (생물, Greenbelt Rampager) · 에너지를 내지 못하면 손으로 돌아가며 에너지를 하나 준다 → 몇 번 다시 내면 남는다
- 상대에게 카드를 주고 유지 (생물, Tresserhorn's Lord, Returned) · 생물 셋, 생명, 상대에게 카드 세 장 주기를 모두 치르지 않으면 → 희생된다
- 이번 턴 상대를 때렸어야 남음 (생물, War Elemental) · 들어올 때 이번 턴 상대가 피해를 받지 않았으면 → 희생된다
- 싸울 때마다 값을 냄 (생물, Bebop & Rocksteady·Liberty Prime, Recharged·Hasran Ogress·Thing from the Deep) · 공격하거나 막을 때마다 → 자원, 카드, 대지 등을 치르지 않으면 희생되거나 내가 다친다
- 자기 시작 단계에만 큰 비용으로 세우기 (생물, Colossus of Sardia) · 거대한 생물이 → 턴 시작에 아주 많은 자원을 내면 다시 선다. 움직인 뒤 다시 쓰려면 한 턴 자원을 거의 쏟아야 한다

## 15. 플레이어가 쌓고 쓰는 자원을 다룬다

검색어: 자원, 생명 비용, 희생, 눕히기, 에너지, 회복

- 능력을 턴에 두 번 (지속, Quintorius, Fate Splitter) · 들어온 턴에는 → 보통 턴마다 한 번인 내 플레인즈워커들의 능력을 두 번씩 쓸 수 있다
- 한 번뿐인 보물 (생물, Pearl Collector·Sapphire Collector·Ruby Collector) · 한 턴에 생명을 많이 얻거나 셋 이상으로 공격하는 등 정해진 일을 해내면 → 강력한 자원 카드를 새로 만들어 손에 넣는다. 평생 한 번만 발동한다
- 생명으로 장비하기 (장비, Dark Knight's Greatsword) · 자원 대신 생명을 내고 장비하며 → 턴마다 한 번만 할 수 있다
- 상대가 풀 수 있는 부착 (부착, Soul Ransom·Hold for Ransom) · 상대가 카드 두 장을 버리거나 큰 비용을 내면 → 이 부착물을 희생시켜 풀 수 있고 나는 카드를 뽑는다. 몸값을 받는 구조다
- 한 번짜리 능력 다시 쓰기 (생물, Elvish Refueler) · 이번 턴 소진형 능력을 아직 쓰지 않았으면 → 이미 써 버린 소진형 능력을 안 쓴 것처럼 한 번 쓸 수 있다
- 플레인즈워커 능력 두 번 (지속, Urza Assembles the Titans·Oath of Teferi) · 정해진 순서의 마지막 단계에 이른 턴이나 이것이 있는 동안 → 내 플레인즈워커의 능력을 턴당 한 번이 아니라 두 번 쓴다
- 회복이 드로우로 (지속, Nefarious Lich) · 생명을 얻을 때마다 → 대신 그만큼 카드를 뽑는다
- 얻는 자원 덤 (지속, Boon Reflection·Aether Refinery·Bilbo, Birthday Celebrant) · 생명이나 에너지를 얻을 때마다 → 하나 더, 또는 두 배로 얻는다
- 생명을 방어나 힘으로 (생물·지속, Ethereal Champion·Putrid Leech·Martyrs' Tomb) · 생명을 내면 → 피해를 막거나 능력치를 올린다
- 내 것을 손으로 돌려 다시 쓰기 (생물, Quirion Ranger·Wirewood Symbiote·Gossamer Chains) · 대지나 생물을 손으로 돌리면 → 다른 생물을 다시 세우거나 피해를 막는다. 돌린 것은 다시 낼 수 있어 손해가 작다
- 바쳐서 얻기 (생물·지속, Cartel Aristocrat·Aggressive Mining·Gate to Phyrexia) · 생물, 대지, 유물을 하나 희생할 때마다 → 보호, 드로우, 파괴, 능력치 등을 얻는다. 어차피 죽을 것을 바치게 된다
- 놓아 둔 채 위협하다가 바침 (지속·생물, Seal of Doom·Kami of False Hope·Resistance Fighter) · 전장에 두었다가 원할 때 희생하면 → 파괴나 전투 피해 막기가 발동한다. 보이는 위협으로 상대 행동을 묶는다
- 생물을 눕혀 비용 대기 (생물·지속, Radiant, Serra Archangel·Whirler Rogue·Scotty, Chief Engineer) · 서 있는 다른 생물이나 유물을 눕히면 → 막히지 않기, 색 보호, 피해 막기 등을 얻는다. 공격 못하는 생물도 일감이 생긴다
- 앞선 상대의 속도를 낮춤 (생물, Spikeshell Harrier) · 상대 생물을 돌려보내고 → 그 상대의 속도 단계가 가장 높으면 1 낮춘다. 1 아래로는 못 내린다
- 때린 생물을 되돌리면 능력 두 번 (플레인즈워커, Kaito, Dancing Shadow) · 피해를 준 생물을 손으로 돌리면 → 이번 턴 이 카드의 능력을 두 번 쓴다
- 공격할 때 바치거나 눕혀 통과 (생물, Vampire Gourmand·Gravelgill Scoundrel) · 공격할 때 다른 생물을 희생하거나 눕히면 → 이번 턴 막히지 않는다
- 맞으면 나중에 갚을 독 (생물, Nafs Asp·Glass Asp) · 피해를 받은 사람은 → 다음 드로우 전까지 자원을 내지 않으면 생명을 더 잃는다
- 무리해서 공격 (생물, Rhonas's Stalwart·Ahn-Crop Crasher·Oketra's Avenger) · 공격할 때 '무리하기'를 고르면 → 막히기 어려워지거나 피해를 받지 않는 등 덤을 얻는다.
- 생물이 없을 때만 싸우는 갑옷 (장비, Haunted Plate Mail) · 내 생물이 하나도 없으면 → 이번 턴 장비가 스스로 생물이 된다
- 공격 중이거나 상대가 다친 턴에만 (생물, Glint-Horn Buccaneer·Falkenrath Pit Fighter·Minas Tirith) · 카드를 뽑는 능력을 → 공격 중이거나, 상대가 생명을 잃었거나, 둘 이상으로 공격한 턴에만 쓸 수 있다
- 누워 있는 동안만 이어지는 효과 (유물·생물, Vedalken Shackles·Kill Switch·Immovable Rod) · 눕혀 발동하면 → 다시 세우지 않는 한 강화, 강탈, 봉쇄, 보호가 계속된다. 다음에 다시 쓸지 유지할지 고르게 된다
- 생명 절반으로 제거 (지속, Murderous Betrayal) · 생명의 절반을 낼 때마다 → 생물 하나를 파괴한다. 생명이 낮아질수록 값이 싸진다
- 음식 넷을 모아 총공격 (생물, Pippin, Warden of Isengard·Night of the Sweets' Revenge) · 모아 둔 음식을 넷 바치거나 많이 갖고 있으면 → 아군 전체가 크게 강해진다
- 손패가 정확히 일곱일 때 (생물, Magus of the Library) · 손이 정확히 일곱 장이면 → 한 장을 뽑을 수 있다. 장수를 맞춰 쓰게 된다
- 나중에 또 타는 불 (주문, Quenchable Fire) · 피해를 주고 → 다음 내 턴까지 상대가 정해진 색 자원을 내지 않으면 같은 피해가 한 번 더 온다

## 16. 자원을 내는 대지에 조건을 건다

검색어: 대지, 자원 생산, 늦게 들어옴, 후공 보정

- 짝이 있으면 대지 추가 (생물, Thranduil's Company) · 같은 종족의 다른 아군이 있으면 → 매 턴 대지를 하나 더 놓을 수 있다
- 손을 보여 주고 빨리 쓰는 대지 (대지, Fortified Beachhead·Temple of the Dragon Queen) · 정해진 종족 카드를 손에서 보여 주거나 전장에 두고 있으면 → 바로 쓸 수 있는 상태로 들어온다. 아니면 누운 채 들어온다
- 나와 같거나 많으면 놓는 만큼 희생 (지속, Land Equilibrium) · 대지가 나만큼 이상인 상대는 → 대지를 놓을 때마다 하나를 희생한다
- 같은 대지는 하나만 (대지, Sheltered Valley) · 들어올 때 → 내 전장의 같은 이름을 모두 희생한다
- 상대가 놓지 않고 얻은 대지에 반응 (생물, Deep Gnome Terramancer) · 상대가 정상 놓기 말고 다른 방법으로 대지를 얻으면 → 나도 덱에서 대지를 가져온다. 턴마다 한 번이다
- 큰 생명으로 대지 전부 다시 세우기 (생물, Beledros Witherbloom) · 생명 10을 내면 → 내 대지를 모두 다시 쓸 수 있게 된다. 턴마다 한 번이다
- 조건이 맞으면 바로 쓰는 대지 (대지, Starting Town·Turbulent Wilderness·Bleeding Woods) · 게임 초반이거나, 정해진 대지를 두었거나, 상대들의 대지가 많거나, 누군가의 생명이 낮으면 → 선 채로 들어온다. 아니면 한 턴 늦다
- 후공 보정 대지 (대지, Forsaken Crossroads) · 들어올 때 덱 위를 보되 → 먼저 시작한 사람이 아니면 대신 바로 쓸 수 있게 세운다
- 상대가 앞서야 쓰는 대지 (대지, Tectonic Edge) · 상대의 대지가 넷 이상이면 → 자신을 희생해 상대의 특수 대지 하나를 파괴한다
- 이름이 같은 대지 셋 (유물·대지, Endless Atlas·Phyrexian Scrapyard) · 같은 이름의 대지를 셋 이상 두면 뽑을 수 있거나 → 셋을 바쳐 거대한 생물을 만든다
- 이른 턴에만 빠른 대지, 늦은 턴에만 빠른 대지 (대지, Blooming Marsh·Overgrown Farmland·Bountiful Promenade) · 다른 대지가 둘 이하거나, 반대로 둘 이상이거나, 상대가 둘 이상이면 → 바로 쓸 수 있게 들어온다. 언제 놓을지가 달라진다

## 17. 지금 이득을 얻고 나중에 갚는다

검색어: 빚, 턴 포기, 드로우 포기, 턴 끝 파괴, 추가 턴

- 대지를 다시 세우고 침묵 (생물, Innocuous Researcher) · 턴 끝에 내 대지를 모두 다시 쓸 수 있게 하면 → 다음 내 턴까지 주문을 쓸 수 없다. 능력에만 자원을 쓸 수 있다
- 대지를 찾고 드로우 포기 (지속, Elfhame Sanctuary) · 턴 시작에 덱에서 기본 대지를 가져오면 → 그 턴 드로우를 건너뛴다. 무작위 한 장을 확실한 대지와 바꾼다
- 많이 뽑고 다음 턴 포기 (주문, Meditate) · 카드 네 장을 뽑는 대신 → 내 다음 턴을 통째로 건너뛴다
- 드로우를 포기해 회복이나 방어 (지속, Fasting·Island Sanctuary) · 드로우를 건너뛰면 → 생명을 얻거나, 다음 턴까지 나는 생물 말고는 나를 공격하지 못하게 한다
- 턴을 저축하기 (유물, Time Vault) · 누워 있는 동안 내 턴 하나를 건너뛰면 → 다시 세울 수 있다
- 드로우 단계를 버리는 카드 (지속, Infernal Sovereign) · 놓여 있는 동안 → 매 턴 정해진 드로우를 건너뛴다. 다른 방법으로 뽑아야 한다
- 추가 턴 뒤 패배 (주문, Alchemist's Gambit) · 피해를 막을 수 없는 추가 턴을 얻고 → 그 턴이 끝날 때 진다. 그 안에 끝내야 한다. 패배 문구는 괄호로 묶여 있다
- 자원 없는 추가 턴 (주문, Savor the Moment) · 턴을 하나 더 얻되 → 눕힌 카드를 다시 세우지 못한 채 시작한다. 일부러 자원을 남겨 두게 된다
- 이번 턴 무적, 턴 끝에 파괴 (주문, Glyph of Destruction) · 막고 있는 내 벽이 크게 강해지고 다치지 않지만 → 턴이 끝날 때 파괴된다
- 추가 비용을 내면 모두, 아니면 나만 망함 (생물, Desolation Angel·Desolation Giant) · 들어올 때 내 대지나 생물을 모두 파괴하고 → 더 냈으면 모두의 것을 파괴한다. 급할 때 싸게 내면 나만 손해다
- 큰 효과의 대가로 다음 턴 포기 (생물, Eater of Days·Wormfang Manta·Waterspout Elemental) · 싸고 큰 몸이나 전체 되돌리기를 얻고 → 내 다음 한두 턴을 건너뛴다
- 다음 턴을 판 돈으로 (생물, Chronatog·Chronatog Avatar·Avizoa) · 공짜로 큰 힘이나 카드 세 장을 얻고 → 다음 턴이나 다시 세우는 단계를 건너뛴다. 턴마다 한 번이다
- 반드시 통과하고 턴 끝에 사라짐 (생물, Varchild's Crusader) · 공짜로 이번 턴 거의 막히지 않게 하고 → 턴이 끝날 때 희생한다
- 크게 키우고 턴 끝에 파괴 (생물, Crazed Armodon·Goblin Sappers) · 이번 턴 생물을 강하게 하거나 막히지 않게 하고 → 전투나 턴이 끝나면 그 생물을 파괴한다. 자원을 더 내면 발동한 쪽은 살아남는 것도 있다
- 막아 주되 다음 턴 못 움직임 (생물, Samite Alchemist) · 내 생물이 받을 피해를 크게 줄이는 대신 → 그 생물이 눕고 다음 턴에 다시 서지 못한다

## 18. 자동으로 터지는 효과의 횟수를 바꾼다

검색어: 발동 횟수, 두 번 발동, 턴당 한 번, 반응

- 두 번째부터 보상이 바뀜 (생물, Rumor Gatherer·Sizzling Soloist) · 한 턴에 내 생물이 들어올 때마다 작은 효과가 나고 → 그 턴의 두 번째 발동은 더 큰 효과로 바뀐다. 한 턴에 정확히 두 번 맞추게 한다
- 발동을 한 번 더 (지속, Bifur, Melodic Rider·Cloud, Midgar Mercenary) · 정해진 종족이나 장비의 자동 능력이 발동하면 → 같은 능력이 한 번 더 발동한다
- 노려질 때마다 이득 (생물, Nadu, Winged Wisdom) · 내 생물이 주문이나 능력의 대상이 되면 → 덱 맨 위 카드가 대지면 전장에, 아니면 손에 온다. 생물마다 턴에 두 번까지다. 상대는 건드리기를 꺼리고 나는 일부러 내 것을 겨눈다
- 하는 행동에 덤 붙이기 (생물, Topography Tracker·Leader, Super-Genius·Twists and Turns) · 정해진 행동(탐험 등)을 할 때 → 한 번 더 하거나 드로우나 덱 확인이 먼저 붙는다
- 나쁜 선택을 한 번 더 (생물, The Valeyard) · 상대가 둘 다 나쁜 선택지 중 하나를 고르게 되면 → 같은 선택을 한 번 더 한다
- 턴에 한 번만 드로우 (생물, Mary Jane Watson·Morbid Opportunist·Basim Ibn Ishaq) · 정해진 종류가 들어오거나 죽거나 쓰일 때 카드를 뽑되 → 턴마다 한 번만 된다. 매 턴 하나씩 나눠 내게 된다
- 범죄를 저지르면 발동 (생물, Raven of Fell Omens·Freestrider Lookout) · 정해진 행동인 "범죄"를 저지르면 → 회복, 대지, 덱 확인 등이 턴마다 한 번 일어난다
- 고른 생물의 발동을 한 번 더 (생물, Lwaxana Troi, Charming Guest) · 다른 생물 하나를 골라 이것이 누워 있는 동안 → 그 생물의 자동 능력이 두 번씩 발동한다

## 19. 카드를 복사하거나 바꾸거나 빼앗는다

검색어: 복사, 변신, 강탈, 교환, 조종권, 영구 변경

- 종족 전체가 능력을 공유 (생물, Cautery Sliver·Sedge Sliver·Ward Sliver) · 이 개체가 있는 동안 → 같은 종족 모두가 이 개체의 능력을 갖는다. 상대 쪽 같은 종족도 포함되는 경우가 있다. 한 마리만 더해도 전체가 바뀐다
- 지금 전장의 능력을 따라 갖기 (생물, Escaped Shapeshifter) · 상대가 비행, 선제공격 같은 특성을 가진 생물을 두고 있으면 → 이 생물도 같은 특성을 갖는다
- 덱 맨 위 카드의 능력 빌리기 (생물, Skill Borrower·Conspicuous Snoop) · 덱 맨 위가 정해진 종류면 → 그 카드의 능력을 자기 것처럼 쓴다
- 전장 밖에서만 생물 (생물 아닌 카드, Grist, the Hunger Tide) · 전장이 아닌 곳에서는 → 생물로도 취급된다. 생물을 찾거나 되살리는 효과로 가져올 수 있다
- 막은 생물을 빼앗음 (생물, The Wretched) · 전투가 끝날 때 이 생물을 막고 있던 생물 전부를 → 이 생물을 갖고 있는 동안 내 것으로 만든다. 상대는 막기를 꺼리게 된다
- 턴마다 상대에게 빌려주는 생물 (생물, Slicer, Hired Muscle) · 상대 턴 시작에 조종권을 넘기면 → 그 턴 반드시 (가능하면 나 아닌 쪽을) 공격해야 하고 희생할 수 없다. 상대끼리 때리게 만든다
- 아군 특성 나눠 갖기 (지속, Concerted Effort) · 턴 시작에 내 생물 하나가 가진 특성은 → 그 턴 내 생물 모두가 갖는다
- 카드 글자 바꾸기 (주문, Artificial Evolution) · 주문이나 카드에 적힌 종족 이름 하나를 → 모두 다른 종족으로 바꾼다. 종족에 의존하는 카드의 대상이 달라진다
- 하나를 겨눈 주문을 모두에게 (주문·생물, Radiate·Radiant Performer) · 대상이 하나뿐인 주문을 고르면 → 노릴 수 있는 다른 모든 대상마다 복사본이 생긴다. 강화도 파괴도 전체 효과가 된다
- 빼앗은 생물 강화 (생물, Garland, Royal Kidnapper) · 내가 부리지만 원래 주인이 남인 생물은 → 강해지고 희생할 수 없다
- 생물을 상대에게 맡겨 도발 (생물, Vislor Turlough) · 들어올 때 상대에게 넘기면 → 상대가 갖고 있는 동안 계속 공격해야 하고 가능하면 나 아닌 쪽을 친다
- 다른 생물로 바꿔치기 (주문·유물, Polymorph·Proteus Staff) · 생물을 파괴하고 그 주인은 덱을 위에서부터 공개해 → 처음 나온 생물을 전장에 놓는다. 하찮은 생물을 큰 생물로 바꾸거나 상대 것을 운에 맡긴다
- 군대를 빌리되 그 주인은 못 침 (주문, Call for Aid) · 상대의 모든 생물을 이번 턴 가져오지만 → 그 상대는 공격할 수 없고 빌린 것을 희생할 수도 없다. 제삼자를 치게 된다
- 주문을 가로채 무작위로 돌리기 (주문, Chef's Kiss) · 대상 하나인 주문을 빼앗아 복사하고 → 나와 내 카드를 뺀 무작위 대상으로 다시 겨눈다
- 이것이 있는 동안만 빼앗기 (생물·지속, Sower of Temptation·Mind Flayer·The Akroan War) · 상대 생물이나 유물을 가져오되 → 이 카드가 사라지면 되돌아간다. 상대는 생물 대신 이 카드를 노린다
- 들어오는 생물 가로채기 (주문, Gather Specimens) · 이번 턴 상대 쪽에 들어올 생물은 → 모두 내 쪽으로 들어온다
- 복사할 때 하나 더 (유물, Twinning Staff) · 주문을 복사할 때마다 → 복사본이 하나 더 생기고 새 대상을 정할 수 있다
- 대지를 놓을 때마다 빼앗기 (생물, Roil Elemental) · 대지가 들어올 때마다 → 생물 하나를 가져온다. 이 생물이 사라지면 모두 돌아간다
- 같은 색으로 번지는 효과 (주문, Bathe in Light·Incite Hysteria·Wojek Apothecary) · 생물 하나를 고르면 → 그와 색이 겹치는 모든 생물이 같은 효과를 받는다. 상대 생물까지 휩쓸릴 수 있다
- 다치면 배신 (생물, Khârn the Betrayer) · 피해를 받을 상황이면 피해가 막히고 → 내가 고른 상대에게 넘어간다. 계속 주인이 바뀐다
- 특별한 주문 첫 장 복사 (생물, The Sixth Doctor) · 정해진 부류의 주문을 쓰면 → 턴마다 한 번 복사본이 생기고 복사본은 전설이 아니어서 함께 둘 수 있다
- 빼앗되 가두기만 함 (탈것, Possession Engine) · 상대 생물을 가져오지만 이것이 있는 동안 그 생물은 → 공격도 막기도 못한다
- 두 생물의 능력 맞바꾸기 (지속, Exchange of Words) · 두 생물을 고르면 이것이 있는 동안 → 서로의 규칙 글이 뒤바뀐다
- 생물 맞교환 (생물, Gilded Drake) · 이 생물을 상대에게 주고 → 상대 생물 하나를 영구히 받는다. 바꿀 것이 없으면 희생된다
- 눕힌 생물 크기만큼 빼앗기 (생물, Nihiloor) · 상대마다 내 생물 하나를 눕히면 → 그보다 약하거나 같은 상대 생물을 이것이 있는 동안 가져온다
- 덱 위에서 특성 흡수 (생물, Priest of Possibility) · 들어올 때 덱 위 일곱 장을 보고 → 그 카드들이 가진 특성을 영구히 얻는다
- 이것이 있는 동안 물건이 생물로 (생물, Skilled Animator·Awakener Druid·Quicksmith Rebel) · 들어올 때 고른 유물이나 대지가 → 이 생물이 남아 있는 동안 큰 생물이 되거나 새 능력을 얻는다. 둘이 함께 묶여 위험하다
- 노리기만 하면 내 것 (생물, Willbreaker) · 내 주문이나 능력이 상대 생물을 대상으로 삼으면 → 이 생물이 있는 동안 그 생물이 내 것이 된다. 약한 효과도 강탈이 된다
- 남이 쓴 단일 주문을 나도 (생물, Ivy, Gleeful Spellthief) · 누가 다른 생물 하나만 겨눈 주문을 쓰면 → 복사본이 이 생물에게도 걸린다. 상대의 강화도 얻는다
- 하나를 겨누면 모두에게 번짐 (생물, Precursor Golem·Zada, Hedron Grinder·Ink-Treader Nephilim) · 정해진 생물 하나만 겨눈 주문은 → 다른 생물마다 복사된다. 강화는 모두에게, 제거도 모두에게 돌아간다
- 때린 생물을 내 것으로 (부착, Charisma) · 붙은 생물이 다른 생물에게 피해를 주면 → 이 부착물이 있는 동안 맞은 생물을 가져온다
- 때리면 물건을 잠시 압수 (생물, Stilt-Man, Towering Terror) · 정해진 종족이 상대를 때리면 → 그 상대의 물건을 다음 내 턴 끝까지 빌리고, 빌린 것은 희생할 수 없다
- 쓴 생물의 변형본을 손에 (생물, Ace Flockbringer) · 비행이 없는 생물을 쓰면 → 비행이 영구히 붙은 복제가 손에 생긴다. 턴마다 한 번이다
- 턴마다 주문 하나 복사 (생물·지속, Jin-Gitaxias, Progress Tyrant·Cosmic Crucible·Tomb of Horrors Adventurer) · 정해진 종류의 첫 주문이나 턴의 두 번째 주문을 쓰면 → 복사된다. 한 턴에 한 번이라 가장 좋은 주문에 맞춘다
- 손 밖에서 쓴 주문 복사 (지속, Spider-Verse) · 손이 아닌 곳에서 쓴 주문은 → 턴마다 한 번 복사할 수 있다
- 겨눈 생물을 한 턴 빼앗음 (생물, Loki, God of Lies) · 생물 하나만 겨눈 내 주문은 → 그 생물을 이번 턴 내 것으로 만든다. 강화 주문도 강탈이 된다
- 다른 상대에게도 같은 주문 (생물, Exterminator Magmarch·Zevlor, Elturel Exile) · 한 상대의 카드 하나만 겨눈 주문은 → 다른 상대의 카드 하나에도 복사된다
- 장비한 동안 다른 생물로 변신 (장비, Blade of Shared Souls) · 장비가 붙으면 → 붙어 있는 동안 그 생물이 내 다른 생물의 복사본이 된다
- 베낀 원본을 재움 (생물, Wall of Stolen Identity) · 전장의 생물을 베껴 들어오면 → 원본은 눕고 이 생물이 있는 동안 다시 서지 못한다
- 왕관을 떠넘기기 (유물, Crown of Doom) · 내 턴에 자원을 내면 → 이 물건을 원래 주인이 아닌 다른 플레이어에게 넘긴다
- 세 조각을 모으면 완성 (유물, Crown of Empires) · 혼자서는 생물을 눕히기만 하고 → 정해진 두 유물을 함께 두면 그 생물을 빼앗는다
- 자기 자신과 교환 (지속, Eyes Everywhere) · 자원을 내면 → 이 카드와 다른 카드의 주인을 맞바꾼다. 하찮은 것으로 좋은 것을 얻는다
- 생물이었다가 부착물로 (생물, Flanking Licid) · 자원을 내면 → 생물에서 다른 생물에 붙는 부착물로 바뀐다. 다시 자원을 내면 돌아온다
- 카드에 영구히 비용과 능력 덧붙이기 (유물·생물, Inspiring Easel·Lurking Spinecrawler) · 손의 카드 하나에 비용을 늘리는 대신 → '쓰면 복사' 같은 능력을 영구히 붙인다. 이후 그 카드는 계속 그 상태다
- 뽑고 이 생물을 넘김 (생물, Humble Defector) · 카드 두 장을 뽑으면 → 이 생물이 상대에게 넘어간다. 상대도 뽑고 다시 넘기게 된다
- 남의 생물끼리 맞바꾸기 (생물, Djinn of Infinite Deceits) · 전설이 아닌 두 생물의 → 주인을 맞바꾼다. 전투 중에는 쓸 수 없다
- 조건이 유지되는 동안만 강탈 (생물, Old Man of the Sea·Rootwater Matriarch·Preacher) · 대상의 공격력이 이 생물 이하이거나, 부착물이 붙어 있거나, 이 생물이 누워 있는 동안만 → 내 것이다. 강화하거나 부착물을 떼면 되찾는다
- 모두가 한 생물의 복사본으로 (생물, Loki, Lord of Misrule) · 내 생물 하나를 고르면 → 다른 내 생물이 모두 이번 턴 그것의 복사본이 된다. 작은 무리가 큰 생물 떼가 된다
- 능력을 여러 번 복사 (생물, Gogo, Master of Mimicry·Scientist Supreme of A.I.M.) · 자원이나 생명을 내면 → 내 다른 능력을 그만큼 복사한다. Gogo의 능력 자체는 복사할 수 없다

## 20. 덱과 드로우를 조작한다

검색어: 드로우, 덱 맨 위, 버리기, 드로우 대체, 찾기

- 뒤처질 때 덱 위에서 대지 놓기 (생물, Verge Rangers) · 상대의 대지가 더 많은 동안 → 덱 맨 위의 대지를 바로 놓을 수 있다
- 덱 맨 위 카드가 켜는 강화 (지속, Vampire Nocturnus·Mul Daya Channelers·Crown of Convergence) · 덱 맨 위 카드가 정해진 색이나 종류면 → 아군이 강해진다. 덱 맨 위를 관리하는 일이 전투력이 된다
- 덱 맨 위에서 바로 쓰기 (지속, Oura, the Imitator·Summoning Materia) · 덱 맨 위 카드가 정해진 종류면 → 손에 없어도 비용을 내고 쓸 수 있다. 자기 자신이 맨 위일 때만 쓸 수 있는 카드도 있다(Pearl Lake Warden)
- 손이 비면 더 뽑음 (생물, Quantum Riddler) · 손이 한 장 이하일 때 카드를 뽑으면 → 매번 한 장을 더 뽑는다
- 조건을 못 채우면 버림 (생물, Oblivious Bookworm·Seven of Nine, Unassimilated) · 매 턴 한 장 뽑고 → 이번 턴 조건을 채우지 못했으면 한 장 버린다
- 회복한 만큼 뽑기 (생물, Shanna, Purifying Blade) · 턴 끝에 이번 턴 얻은 생명을 한도로 자원을 내면 → 낸 만큼 뽑는다
- 뽑고 버리되 정해진 카드면 덜 버림 (주문, Thirst for Knowledge·Practical Research·Chart a Course) · 여러 장 뽑고 두 장을 버리되 → 정해진 종류를 버리면 한 장이면 된다. 이번 턴 공격했으면 버리지 않는 판본도 있다
- 뽑은 생물은 값을 내야 가짐 (지속, Breathstealer's Crypt) · 모두 뽑은 카드를 공개하고 → 생물이면 생명을 내지 않는 한 버린다
- 버리게 하면 덱 위로 (지속, Nephalia Academy) · 상대 때문에 카드를 버리면 → 버려지는 대신 덱 맨 위에 둘 수 있다
- 상대의 추가 드로우 훔치기 (생물, Notion Thief·Alms Collector) · 상대가 매 턴 첫 장 말고 더 뽑으면 → 내가 대신 뽑는다. Alms Collector는 두 장 이상 뽑을 때 둘이 한 장씩 나눈다
- 드로우 두 배 (생물, Mr. Spock, Science Officer·Bard, King of Dale) · 카드를 뽑을 때마다 → 두 장을 뽑는다. 매 턴의 첫 장은 빼는 판본도 있다
- 빈손이면 두 장 (생물·유물, Blood Scrivener·Phial of Galadriel) · 손이 빈 채 뽑으면 → 두 장을 뽑는다. Phial은 생명이 5 이하일 때 회복도 두 배다
- 빈 덱의 드로우 무시 (생물, Living Conundrum) · 덱이 비었을 때 뽑게 되면 → 그 드로우를 건너뛴다
- 드로우를 고르기로 바꿈 (생물, Tomorrow, Azami's Familiar·Sages of the Anima) · 뽑을 때마다 덱 위 세 장을 보고 → 한 장을 고르거나 그중 생물 전부를 갖는다. 나머지는 덱 아래로 간다
- 대지냐 아니냐를 부르고 뽑기 (지속, Abundance·Pavel Chekov, First Posting) · 뽑는 대신 대지나 대지 아닌 것을 정하고 → 그 종류가 나올 때까지 덱을 넘겨 갖는다. 자원 부족과 과잉이 사라진다
- 덱 보기가 드로우로 (생물, Eligeth, Crossroads Augur) · 덱 위를 보고 정리하는 효과가 나면 → 그 장수만큼 그냥 뽑는다
- 정해진 카드 한 장이면 덜 버림 (주문, Wrench Mind·Compulsive Research) · 두 장을 버려야 하지만 → 유물이나 대지를 버리면 한 장으로 끝난다
- 턴의 첫 추가 드로우가 네 장 (생물, Reed Richards, Smartest Man) · 매 턴 정해진 드로우 말고 처음 뽑을 때 → 네 장을 뽑는다. 매 턴 한 번 추가 드로우를 만들게 된다
- 상대 드로우 가로채기 (주문, Plagiarize) · 이번 턴 고른 사람이 뽑을 때마다 → 그 사람은 건너뛰고 내가 뽑는다
- 덱에서 나왔으면 두 장 (생물, Fblthp, the Lost) · 들어올 때 한 장을 뽑되 → 덱에서 바로 나왔거나 덱에서 쓴 것이면 두 장을 뽑는다
- 연작 끝나면 다음 연작 (생물, Tom Bombadil) · 단계별로 진행되는 카드의 마지막 단계가 끝나면 → 덱에서 다음 연작 카드가 나올 때까지 넘겨 전장에 놓는다
- 버린 것과 같은 종류 찾기 (생물, Diviner of Fates) · 카드를 버리면 → 버린 것과 종류가 같은 카드를 덱에서 하나 가져온다. 턴마다 한 번이다
- 덱을 아래에서부터 뽑음 (유물, Lantern of Undersight) · 카드를 뽑을 때 → 맨 위가 아니라 맨 아래에서 뽑는다. 아래로 보낸 카드가 곧 돌아온다
- 덱 안에 있을 때만 쓰는 능력 (생물, 1996 World Champion) · 이 카드가 덱 속에 있을 때 손을 모두 버리면 → 덱에서 찾아 맨 위에 놓는다
- 드로우를 다른 효과로 바꾸기 (지속, Words of War·Words of Waste·Words of Worship) · 자원을 내면 다음 드로우 대신 → 피해, 회복, 상대 버리기, 모두 되돌리기 중 정해진 일이 일어난다. 카드 한 장의 값을 다른 것으로 바꿔 쓴다
- 버리기와 덱 위로 올리기 중 선택 (생물, Tainted Specter) · 상대는 카드를 버리거나 손에서 한 장을 덱 맨 위에 올려야 하고 → 버리면 모두가 1 피해를 받는다
- 상대 대지가 많을 때 (대지, Isolated Watchtower) · 상대의 대지가 나보다 둘 이상 많으면 → 덱 맨 위를 확인해 기본 대지면 전장에 놓을 수 있다
- 덱을 섞어 맨 위 바꾸기 (대지, Madblind Mountain) · 붉은 카드를 둘 이상 두면 → 덱을 섞을 수 있다. 맨 위가 마음에 들지 않을 때 쓴다
- 다음 드로우를 골라 뽑기 (유물, Aladdin's Lamp) · 자원을 X만큼 내면 다음 드로우에서 → 덱 위 X장 중 하나를 골라 뽑고 나머지는 아래로 보낸다
- 이번 턴 행동했으면 덱 맨 위 쓰기 (지속·탈것, Fortune Teller's Talent·The Lunar Whale) · 이번 턴 주문을 하나 썼거나 이것이 공격했으면 → 덱 맨 위 카드를 바로 쓸 수 있다

## 21. 운과 추측으로 결과가 갈린다

검색어: 주사위, 동전, 무작위, 이름 맞히기, 거짓말

- 주사위 눈 1 조정 (생물, Night Shift of the Living Dead) · 주사위를 굴린 뒤 생명 1을 내면 → 결과를 1 올리거나 내린다. 턴마다 한 번이다
- 이름 맞히고 버리게 하기 (생물, Dementia Sliver) · 카드 이름을 부르고 상대 손에서 무작위로 한 장을 공개시켜 → 맞으면 버리게 한다
- 무작위 색 보호 (생물, Rainbow Knights) · 들어올 때 → 임의로 정해진 색의 영향을 받지 않는다
- 주사위로 공격 상대 제한 (생물, Chaos Dragon) · 전투마다 모두 주사위를 굴려 → 가장 높게 나온 상대는 이번에 공격하지 못한다
- 이름을 못 맞히면 드로우 (주문, Brain Pry) · 카드 이름을 부르고 상대 손을 공개시켜 → 있으면 버리게 하고 없으면 내가 한 장 뽑는다. 빗나가도 손해가 작다
- 동전으로 두 배 또는 무효 (주문, Desperate Gambit) · 피해를 줄 내 카드를 고르고 동전을 던져 → 이기면 다음 피해가 두 배, 지면 그 피해가 막힌다
- 덱 맨 위 겨루기 (주문, Whirlpool Whelm) · 기본 효과를 내기 전 상대와 겨뤄 → 이기면 더 강한 효과로 바꿀 수 있다
- 색이 엇갈리면 실패 (주문, Dead Ringers) · 두 생물을 겨누되 → 한쪽에만 있는 색이 있으면 둘 다 살아남는다
- 막은 생물마다 동전 (주문, Fighting Chance) · 막고 있는 생물마다 동전을 던져 → 이긴 만큼 그 생물의 전투 피해를 막는다
- 주사위 하나 더, 가장 낮은 것 버림 (생물, Pixie Guide) · 주사위를 굴릴 때마다 → 하나를 더 굴리고 가장 낮은 눈을 무시한다
- 동전 둘 던져 하나 버림 (유물, Krark's Thumb) · 동전을 던질 때마다 → 둘을 던지고 하나를 무시한다
- 주사위 눈과 능력치 맞바꾸기 (생물, Vedalken Squirrel-Whacker) · 육면체 주사위를 굴린 뒤 → 눈 하나를 이 생물의 공격력이나 방어력과 바꿀 수 있다. 나쁜 눈을 몸에 저장해 두게 된다
- 막기를 무작위로 배정 (주문, Camouflage) · 막는 쪽이 생물을 공격자 수만큼 무리로 나누면 → 어느 무리가 어느 공격자를 막을지 무작위로 정해진다. 서로 결과를 모른 채 싸운다
- 공격마다 동전 (지속, Impulsive Maneuvers) · 생물이 공격할 때마다 동전을 던져 → 이기면 그 피해가 두 배, 지면 사라진다
- 지역이 바뀔 때까지 규칙 변경 (지역 카드, Eloren Wilds·Celestine Reef·Agyrem) · 특수 주사위가 혼돈을 내면 다음 지역으로 옮길 때까지 → 한 사람이 주문을 못 쓰거나, 승패가 나지 않거나, 나를 공격할 수 없다
- 동전에 지면 자기를 때림 (생물, Goblin Psychopath) · 공격이나 막기를 할 때 동전을 던져 → 지면 다음 전투 피해를 내가 받는다
- 덱 맨 위 맞히기 (생물, Gollum, Scheming Guide) · 덱 위 두 장을 정리하고 대지인지 아닌지 부르면 상대가 진위를 추측해 → 맞히면 이 생물이 전투에서 빠지고, 틀리면 내가 뽑고 막히지 않는다. 거짓말과 심리전이 된다
- 무작위 하나, 조건이면 선택 (생물, Typhoid Mary, Fractured) · 공격할 때 효과 하나가 무작위로 정해지고 → 이번 턴 카드를 버렸으면 직접 고른다
- 막다가 동전에 지면 빠짐 (생물, Ydwen Efreet) · 막을 때 동전을 던져 → 지면 전투에서 빠지고 공격이 그대로 통과한다
- 거짓말 도전 (생물, Xyru Specter) · 상대를 때리면 카드를 버리게 하되 상대가 도전할 수 있고 → 내가 손에서 검은 카드 두 장을 보여 주면 두 장을 버린다. 손패로 허세를 부린다
- 1이면 다음 턴 상실 (플레인즈워커, Dungeon Master) · 이십면체 주사위를 굴려 1이면 다음 턴을 건너뛰고 → 12 이상이면 카드를 뽑는다
- 동전 수만큼 턴 상실 (플레인즈워커, Ral Zarek, Guest Lecturer) · 동전 다섯을 던져 → 앞면 수만큼 상대가 다음 턴들을 건너뛴다
- 덱 맨 위 카드 이름 맞히기 (유물, Diviner's Lockbox) · 이름을 부르고 덱 맨 위를 공개해 → 맞으면 이것을 희생하고 세 장을 뽑는다. 덱 위를 미리 알면 확실해진다
- 남의 주사위 하나 지우기 (생물, Bamboozling Beeble) · 고른 사람이 다음에 주사위를 굴릴 때 → 하나를 더 굴리게 하고 내가 하나를 골라 무시시킨다. 내게도 상대에게도 쓸 수 있다
- 덱 맨 위가 대지면 강해짐 (생물, Feral Deceiver·Cruel Deceiver) · 자원을 내고 덱 맨 위를 공개해 → 대지면 이번 턴 강해진다. 턴마다 한 번이다
- 덱을 넘겨 쏘기 (유물, Goblin Charbelcher) · 덱을 대지가 나올 때까지 공개해 → 그 전에 나온 장수만큼 피해를 준다. 멈춘 대지가 산이면 두 배다. 대지를 거의 넣지 않을수록 세진다
- 이길 때까지 다시 던지기 (유물, Crooked Scales) · 동전을 던져 이기면 상대 생물을 파괴하고 → 지면 내 생물이 파괴되거나 자원을 내고 다시 던진다
- 막는 양이 무작위 (생물, Tornellan Protector) · 이번 턴 고른 대상이 피해를 받을 때마다 → 1에서 3 사이의 무작위 양이 막힌다. 매번 새로 정해진다
- 상대 손에서 이름 맞히기 (생물, Nebuchadnezzar) · 이름을 부르고 자원을 낸 만큼 상대 손을 무작위로 공개시켜 → 그 이름을 모두 버리게 한다
- 피해량 무작위 (카드, Jaya Ballard Avatar) · 자원을 X만큼 내면 → 0에서 X 사이의 무작위 피해를 준다

## 22. 상대나 모두가 결과를 고르게 한다

검색어: 선택, 협상, 몸값, 투표, 공용 능력, 선물, 다인전

- 누군가 대신 맞으면 무효 (주문, Breaking Point) · 누구든 큰 피해를 스스로 받겠다고 하면 멈추고 → 아무도 나서지 않으면 모든 생물이 파괴된다. 서로 떠넘기는 눈치 싸움이 된다
- 상대가 값을 치르지 않으면 내 이득 (생물, Indulgent Tormentor) · 매 턴 상대가 생물을 바치거나 생명을 내면 넘어가고 → 거절하면 내가 카드를 뽑는다
- 세 단계 몸값 (주문, Winter's Chill) · 공격한 생물마다 주인이 안 내면 전투 뒤 파괴, 조금 내면 피해를 주고받지 않음, → 다 내면 무사하다. 얼마를 낼지 상대가 고른다
- 누구를 버릴지 상대가 고름 (주문, Trial of Agony) · 같은 상대의 생물 둘을 고르면 상대가 하나를 정해 → 그것은 피해를 받고 나머지는 이번 턴 막지 못한다
- 누구든 값을 내면 약해지는 효과 (주문, Rhystic Shield·Wild Might) · 내 생물을 강화하되 → 아무 플레이어나 자원을 내면 추가분이 사라진다
- 값을 내면 피할 수 있는 파괴 (주문, Essence Vortex·Lava Blister·Stench of Evil) · 대상의 주인이 생명이나 자원을 내거나 피해를 받으면 → 파괴나 추가 피해를 피한다. 내기 싫은 쪽을 상대가 고른다
- 상대가 맞고 말릴 수 있는 강화 (생물, Barbarian Bully) · 손에서 무작위로 버리면 강해지되 → 누군가 피해를 받겠다고 하면 강해지지 않는다
- 하나만 남기고 모두 희생 (주문, Single Combat·Mythos of Snapdax) · 각자 남길 카드를 골라 나머지를 희생한다. Mythos of Snapdax는 정해진 색 자원을 냈으면 → 남길 것을 내가 모두 고른다
- 종족을 하나씩 살림 (주문, Harsh Mercy) · 각자 종족 하나를 부르고 → 불리지 않은 종족의 생물은 모두 파괴된다
- 하나하나 값을 매기는 청소 (주문, Killing Wave·Fade Away·Cut the Tethers) · 생물마다 주인이 자원이나 생명을 내지 않으면 → 희생하거나 손으로 돌린다. 어느 것을 살릴지 각자 고른다
- 누구든 대신 살려 주기 (주문, Cleansing) · 대지마다 아무 플레이어나 생명 1을 내지 않으면 → 파괴된다
- 돌려보내거나 내게 드로우를 주거나 (주문, Decoy Gambit) · 상대마다 생물 하나를 고르면 → 주인은 손으로 돌리거나 나에게 카드를 뽑게 해야 한다
- 받아먹으면 나를 못 침 (생물, The Second Doctor·Willie Lumpkin, Postman) · 정해진 때 누구나 한 장 뽑을 수 있지만 → 뽑은 상대는 다음 자기 턴에 나를 공격할 수 없다. 뇌물로 평화를 산다
- 누구든 값을 내고 치울 수 있는 규칙 (지속, Aether Storm·Volrath's Dungeon·Leonin Arbiter) · 모두를 묶는 제약이되 → 아무 플레이어나 생명을 내고 파괴하거나 자원을 내고 한 턴 무시할 수 있다
- 상대가 이어받을 수 있는 주문 (주문, Chain of Silence) · 대상 생물의 피해를 막고 → 그 주인은 대지를 희생하면 이 주문을 복사해 다른 생물에게 쓸 수 있다
- 몰래 정한 상대 (생물, Emissary of Grudges·Guardian Archon) · 상대 한 명을 미리 비밀로 정해 두고 → 나중에 한 번 공개하면 그 상대의 주문을 돌리거나 그 상대에게서 보호받는다. 모두가 자신일까 조심한다
- 두 무리 중 하나만 살림 (주문, Do or Die) · 내가 상대 생물을 두 무리로 나누면 상대가 고른 무리가 → 모두 파괴된다
- 막을 하나만 남기게 고르기 (주문, Goblin War Cry) · 상대가 자기 생물 하나를 고르면 → 나머지는 이번 턴 막지 못한다
- 버릴지 맞을지 상대가 선택 (주문, Tyrannize·Skullscorch·Remorseless Punishment) · 상대는 손패를 버리거나 → 큰 생명이나 피해를 치르거나 둘 중 하나를 고른다. 늘 덜 아픈 쪽이 골라진다
- 누구든 돈을 내면 실패 (주문, Rhystic Tutor·Rhystic Syphon) · 덱에서 원하는 카드를 찾거나 생명을 빼앗되 → 상대가 자원을 내면 아무 일도 없다. 상대에게 여유 자원이 없을 때 쓴다
- 버릴 것이 없으면 내가 이득 (생물, Refurbished Familiar·Aclazotz, Deepest Betrayal) · 상대마다 카드를 버리게 하고 → 손이 빈 상대마다 내가 뽑거나 회복한다. 손이 비어도 효과가 헛되지 않는다
- 상대에게 턴을 선물 (생물, Eon Frolicker) · 상대에게 추가 턴을 주는 대신 → 다음 내 턴까지 그 사람에게서 보호받는다. 다른 상대를 치도록 협상한다
- 지위를 상대에게 줌 (생물, Jared Carthalion, True Heir·Garland, Royal Kidnapper) · 들어올 때 상대를 군주로 만든다. Garland는 → 상대가 군주가 되면 그 사람의 생물을 그동안 가져온다
- 방어하는 쪽이 돈을 내면 멈춤 (생물, Shrouded Serpent·Mtenda Lion·Ogre Marauder) · 공격할 때 상대가 자원을 내거나 생물을 바치지 않으면 → 막히지 않는다. 반대로 내면 피해가 사라지는 것도 있다
- 파괴냐 피해냐 상대가 고름 (생물, Combustion Man) · 공격할 때 고른 카드의 주인이 → 이 생물의 공격력만큼 피해를 받지 않으면 그 카드가 파괴된다
- 투표로 보호 색 정하기 (생물, Council Guardian) · 들어올 때 모두가 색에 투표해 → 표가 가장 많은 색들에게서 보호받는다. 상대들은 표를 한 색에 몰려 한다
- 누구든 다음 턴을 포기하고 치움 (지속, Lethal Vapors) · 아무 플레이어나 → 다음 자기 턴을 건너뛰면 이것을 파괴할 수 있다
- 값을 내면 막히는 되돌리기 (유물, Erratic Portal) · 생물을 손으로 돌리되 → 주인이 자원을 내면 남는다. 매 턴 상대의 자원을 묶는다
- 누구나 쓰는 능력 (생물·지속, Wishmonger·Scandalmonger·Well of Knowledge·Task Mage Assembly) · 자원을 내면 → 아무 플레이어나 이 카드의 능력을 쓸 수 있다. 자원이 많은 쪽이 이득을 보고 정치 도구가 된다
- 상대가 끄는 보호 (생물, Glittering Lynx·Knight of the Holy Nimbus·Mercenaries) · 피해를 받지 않거나 재생하는 생물이지만 → 상대도 자원을 내면 그 보호를 한 턴 끌 수 있다
- 뽑고 물건을 남에게 (대지, Stardew Valley) · 내 카드 하나를 고르고 카드를 뽑으면 → 다른 플레이어가 그 카드를 가져갈 수 있다
- 상대만 부술 수 있는 구속 (부착, Detention Vortex) · 자원을 내면 이 카드를 파괴할 수 있되 → 상대만, 느린 시점에만 할 수 있다
- 모두 생물을 하나씩 공짜로 (지속, Braids, Conjurer Adept Avatar) · 자원을 내면 → 모두가 손의 생물 하나를 전장에 놓을 수 있다. 내 손에 가장 큰 것이 있을 때 쓴다
- 내가 하나, 상대가 하나 (생물, Diaochan, Artful Beauty·Rakdos Augermage) · 내가 고른 생물 하나를 파괴하면 → 이어서 상대가 고른 생물 하나도 파괴된다. 손패를 서로 골라 버리는 판본도 있다
- 맞고 지킬 수 있음 (생물, Dwarven Driller·Vectis Dominator) · 대지를 파괴하거나 생물을 눕히되 → 주인이 피해나 생명을 치르면 막을 수 있다
- 이득의 일부를 상대에게 (생물, Questing Phelddagrif·Soldevi Heretic) · 보호나 피해 막기를 쓰면 → 상대가 회복하거나 카드를 뽑는다. 누구에게 줄지로 협상한다
- 맞을 곳을 상대가 바꿈 (주문, Flaming Gambit·Blazing Salvo) · 자기에게 올 피해를 자기 생물로 돌리거나, 생물 대신 자기가 더 크게 맞는 등 → 상대가 어느 쪽을 다치게 할지 고른다
- 파괴하고 상대에게 드로우 (주문, Fatal Lore) · 두 효과 중 이쪽이면 상대 생물 둘까지 파괴하고 → 그 상대가 세 장까지 뽑는다

## 23. 이기고 지는 규칙을 바꾼다

검색어: 승리 조건, 패배 방지, 생명 0, 덱 고갈

- 생명이 0이어도 버팀 (지속, Phyrexian Unlife) · 생명이 0 이하인 동안 받는 피해가 → 생명 감소가 아니라 독처럼 쌓이는 다른 패배 수단으로 바뀐다. 생명을 다 쓴 뒤 새 체력줄이 생긴다
- 생명 0이어도 지지 않음 (장비, Pact Weapon) · 생물에 붙어 있는 동안 → 생명이 0 이하여도 패배하지 않는다. 장비나 생물이 떨어지는 순간 진다
- 지지도 이기지도 못함 (장비, Cloudsteel Kirin) · 장비한 생물이 있는 동안 → 나는 패배하지 않고 상대는 승리하지 못한다. 이 생물이 표적이 된다
- 네 종류를 다 갖추면 패배 없음 (지속, Platinum Angel Avatar) · 유물, 생물, 부착·지속, 대지를 하나씩 두고 있으면 → 나는 지지 않고 상대는 이기지 못한다
- 덱이 비면 승리 (플레인즈워커, Jace, Wielder of Mysteries) · 덱이 빈 상태에서 카드를 뽑아야 하면 → 지는 대신 이긴다. 자기 덱을 일부러 비우게 된다
- 죽을 순간 한 번 버팀 (생물, Enduring Angel) · 생명이 0이 될 상황이면 → 이 생물이 뒤집히며 생명이 3이 된다. 뒤집히지 못하면 그대로 진다
- 게임 속 게임 (지속, The Countdown Is at One) · 각자 자기 덱을 들고 생명 1로 작은 판을 벌여 → 이기지 못한 사람은 본 게임 내내 두 배 피해를 받는다
- 이번 턴 아무도 이기거나 지지 않음 (주문, Everybody Lives!) · 이번 턴에는 → 누구도 생명을 잃지 않고 승패가 나지 않는다
- 질 순간 생명 1로 부활 (주문, Stunning Reversal) · 이번 턴 다음에 질 상황이 오면 → 지는 대신 일곱 장을 뽑고 생명이 1이 된다
- 질 순간 버티기 (생물, Nira, Hellkite Duelist·Angel of Grace) · 들어온 턴에는 질 상황이 → 카드 세 장과 생명 5로 바뀌거나, 피해로는 1 아래로 떨어지지 않는다
- 이 카드가 있으면 이기지 못함 (생물, Abyssal Persecutor) · 싸고 센 생물이지만 있는 동안 → 나는 이기지 못하고 상대는 지지 않는다. 마지막에 스스로 치워야 한다
- 승패가 멈춤 (생물·주문, Herald of Eternal Dawn·Lich's Mastery·Angel's Grace) · 이것이 있는 동안이나 이번 턴에는 → 나는 지지 않고 상대는 이기지 못한다
- 이름이 같은 카드가 있으면 지지 않음 (플레인즈워커, Gideon of the Trials) · 표식을 얻은 뒤 → 같은 계열의 플레인즈워커를 두고 있는 동안 지지 않는다

## 24. 게임의 구조나 여러 명 사이의 관계를 바꾼다

검색어: 차례, 방향, 군주, 계략, 덱 구성, 게임 전, 다인전

- 도시의 축복에 따른 편향 (주문, Golden Demise) · 특정 달성 상태를 얻었으면 → 모두에게 가던 약화가 상대에게만 간다
- 차례 순서 뒤집기 (지속, Topsy Turvy) · 셋 이상이 하는 게임이면 → 차례가 도는 방향이 반대가 된다
- 게임 전 정한 이름 강화 (생물, Noble Banneret) · 미리 적어 둔 이름의 생물이 있으면 → 자신과 그 생물들이 강해진다
- 왕관 상태의 보호 (지속, Queen Mother Ramonda·Archon of Coronation·Dawnglade Regent) · 한 명만 가질 수 있는 지위인 군주인 동안 → 작은 생물에게 공격받지 않거나, 피해를 받아도 생명을 잃지 않거나, 내 카드가 상대에게 지정되지 않는다. 지위를 지키는 일이 방어가 된다
- 카드 고르기 단계에 작동 (생물, Archdemon of Paliano) · 게임 전 카드를 돌려 고르는 동안 공개해 두면 → 세 장을 고를 때까지 내용을 보지 못하고 무작위로 골라야 한다. 강한 카드의 대가를 덱 만들 때 치른다
- 여러 사람에게 나눠 주기 (생물, Shadrix Silverquill) · 두 효과를 고르되 → 서로 다른 플레이어에게 줘야 한다. 남에게도 이득을 줄지 고르게 된다
- 군주면 두 배 (지속, Court of Ambition·Court of Ire·Court of Bounty) · 매 턴 정해진 효과가 나고 → 내가 군주 지위를 가진 동안은 훨씬 큰 효과로 바뀐다. 지위를 빼앗기면 작은 효과로 돌아간다
- 도시의 축복이면 나만 (지속, Kumena's Awakening) · 매 턴 모두가 뽑다가 → 내가 달성 상태를 얻으면 나만 뽑는다
- 덱에 한 장 제한 (주문, Once More with Feeling) · 이 이름의 카드는 → 덱에 한 장만 넣을 수 있다고 카드에 적혀 있다
- 공격할 수 있는 방향 고정 (생물·지속, Pramikon, Sky Rampart·Mystic Barrier) · 왼쪽이나 오른쪽을 정하면 → 모두 그 방향의 가장 가까운 상대만 공격할 수 있다. 양옆 관계가 고정된다
- 카드 뭉치를 통째로 가져가기 (생물, Agent of Acquisitions) · 카드를 돌려 고르는 단계에서 → 한 팩을 모두 가져가고 그 라운드 나머지는 고르지 못한다
- 밤이 오지 않음 (생물, Angel of Eternal Dawn) · 이 생물이 있는 동안 → 게임의 낮과 밤 상태가 밤으로 바뀌지 않는다
- 모두 한 색으로 통일되면 강화 (지속, Common Cause) · 유물이 아닌 전장의 모든 생물이 같은 색을 공유하는 동안 → 모두 강해진다
- 두 턴의 평화 회담 (주문, Peace Talks) · 이번 턴과 다음 턴 동안 → 아무도 공격할 수 없고 무엇도 대상으로 지정할 수 없다
- 악당의 계략 카드 (계략, All in Good Time·You Are Unworthy of Mercy·Fear My Authority) · 따로 진행되는 계략이 펼쳐지면 → 추가 턴이나 전원 희생 같은 큰 효과가 난다. 대지가 여섯 이상이면 커지고, 유지하려면 값을 내야 하는 것도 있다
- 두 사람만의 결투 (계략, Choose Your Champion) · 상대가 한 명을 고르면 다음 내 턴까지 → 나와 그 사람만 주문을 쓰고 공격할 수 있다
- 상대마다 다른 금지 나눠 주기 (계략, Know Evil) · 공격 금지, 생물 금지, 생물 아닌 주문 금지를 → 서로 다른 상대에게 하나씩 준다
- 다음 계략 셋 한꺼번에 (계략, Plots That Span Centuries) · 다음에 계략을 펼칠 때 → 하나가 아니라 셋을 펼친다
- 여럿 중 나만 맞을 때 보호 (생물, Suppressor Skyguard) · 누가 나를 공격했는데 공격받지 않은 다른 상대가 있으면 → 그 전투에서 내가 받을 피해가 막힌다. 공격을 나누게 한다
- 선 정하기 (카드, Power Play) · 게임을 시작할 때 → 이 카드를 가진 사람이 먼저 한다. 여럿이면 무작위로 정한다
- 덱 구성에 조건 (게임 전 카드, Sovereign's Realm) · 덱에 기본 대지를 넣을 수 없고 → 첫 손패가 다섯 장으로 줄어든다. 게임 시작 전부터 규칙을 바꾼다
- 끝까지 남는 규칙 표식 (플레인즈워커, Dovin Baan·Narset Transcendent·Ajani Steadfast) · 큰 비용의 능력을 쓰면 카드가 아닌 표식을 얻어 → 상대는 매 턴 둘만 다시 세우거나 생물만 쓸 수 있다. 치울 방법이 없는 규칙이 된다
- 턴을 바로 끝내기 (유물, Sundial of the Infinite) · 내 턴에 자원을 내면 → 그 순간 턴이 끝난다. 뒤에 남은 일을 건너뛰게 된다
- 게임에 한 번뿐인 전멸 (지속, Ashling, the Extinguisher Avatar) · 게임에 한 번 자원을 내면 → 대지 아닌 카드를 모두 파괴한다
- 모두의 생명을 최저로 맞춤 (유물, The Darkhold) · 자원을 내면 → 모든 사람의 생명이 가장 낮은 사람의 생명과 같아진다. 내가 낮을수록 유리하다
- 둘만 남기고 모두 파괴 (대지, Mount Doom) · 이 대지와 전설 유물을 희생하면 → 생물 둘까지 고르고 나머지를 모두 파괴한다
- 생명 맞바꾸기 (유물, Mirror Universe) · 내 턴 시작에 희생하면 → 상대와 생명 수를 맞바꾼다. 일부러 생명을 바닥까지 낮춘 뒤 쓴다
- 판돈을 걸거나 목숨을 걸거나 (유물, Amulet of Quoz) · 상대가 덱 맨 위 카드를 판돈으로 걸지 않으면 동전을 던져 → 이기면 상대가, 지면 내가 게임에서 진다
