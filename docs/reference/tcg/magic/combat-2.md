# Magic: The Gathering — 전투와 피해 모음 2

다른 게임의 사례를 찾아보기 위한 자료다. 이 게임(KCUPDH)의 규칙이 아니다.

**출처**
GitHub 저장소 Card-Forge/forge의 cardsfolder(카드 규칙 데이터). 2026-12-27에 읽음. 문장은 새로 썼다.

**다루는 범위**
카드 문구 가운데 공격, 막기, 전투 피해, 주문과 능력의 피해를 다루는 줄을 모은 묶음(combat)의 둘째 부분이다. 묶음 12개, 2,258줄을 모두 읽었다. 대략 "공격할 때마다", "막힐 때마다", "맞힐 때마다", "주문을 쓸 때마다"로 시작하는 줄과 피해를 주는 줄이다. 숫자나 색만 다른 카드는 읽기 전에 이미 한 줄로 합쳐져 있었다. 카드 한 장의 글이 여러 줄로 나뉘어 있어, 여기 적힌 것이 그 카드의 전부가 아닐 수 있다.

**빠진 것**
단순 능력치 강화, 평범한 피해와 드로우, 특성만 나열한 줄은 계열마다 한 줄로 줄였다. 규칙을 풀어 주는 안내문도 뺐다. "하나를 고른다"에서 선택지가 다른 줄에 있던 카드는 고르는 구조만 적었다. 같은 게임의 다른 부분은 이 폴더의 다른 파일에 있다.

**읽는 법**
`이름 (종류, 대표 카드) · 조건 → 효과`. 이름은 이 자료에서 붙인 것이다. 종류는 카드 글로 짐작한 것이라 실제 분류와 다를 수 있다. "지속"은 전장에 남아 계속 작용하는 카드, "주문"은 한 번 쓰고 끝나는 카드, "부착"은 다른 카드나 사람에게 붙는 카드, "장비"는 생물 사이를 옮겨 다니는 물건이다.

**기본 규칙**
두 명 이상이 각자 덱을 들고, 상대의 생명(보통 20)을 0으로 만들면 이긴다. 대지를 눕혀(가로로 돌려) 자원을 얻어 카드를 쓴다. 눕힌 카드는 다음 내 턴 시작에 다시 선다. 생물은 공격력/방어력을 가지며(3/2처럼 적는다) 받은 피해가 방어력에 이르면 죽는다. 전투에서는 공격하는 쪽이 먼저 공격자를 정하고, 그 생물들은 눕는다. 막는 쪽은 서 있는 생물로 막을지 정한다. 막히지 않은 생물은 상대 본체를 때린다. "맞힌다"는 여기서 상대 본체에 전투 피해를 주는 것을 뜻한다. "도발"된 생물은 자기 턴에 공격해야 하고 되도록 도발한 사람이 아닌 쪽을 쳐야 한다. 플레인즈워커는 충성도라는 수치를 올리거나 내려 능력을 쓰는 조력자 카드이고, 공격받을 수 있다. "턴 끝까지"는 그 턴에만 가는 효과다.

---

## 1. 누가 공격하고 막을 수 있는지를 바꾼다

검색어: 공격 강제, 방어 강제, 도발, 막기 지정, 전투에서 빼기, 공격 제한

- 나를 막으라고 지목 (장비, Grappling Hook) · 붙은 생물이 공격하면 → 고른 상대 생물이 가능하면 반드시 이 생물을 막아야 한다. 약한 생물을 끌어내 잡는다
- 공격하며 상대 생물을 도발 (생물, Seifer, Balamb Rival·Karazikar, the Eye Tyrant) · 누군가를 공격할 때마다 → 그 상대의 생물 하나를 도발해 다음 자기 턴에 공격하러 나가게 한다. 눕히는 판본은 지금 막는 것도 봉한다
- 주문을 쓰면 벽이 공격수가 됨 (생물, Nivix Cyclops) · 원래 공격할 수 없는 생물이 순간·집중 마법을 쓴 턴에는 → 크게 강해지고 공격도 할 수 있다
- 어떻게 막을지 내가 정함 (생물, Odric, Master Tactician) · 이 생물과 셋 이상이 함께 공격하면 → 상대 생물이 누가 누구를 막을지 내가 고른다. 막지 못하게도, 불리하게 막게도 한다
- 상대마다 하나씩 눕히고 도발 (생물, Reverend Mother Jessica·Hammers of Moradin) · 공격하면 → 상대마다 생물 하나를 눕힌다. 나보다 약한 것만 눕히고 도발까지 거는 판본도 있다
- 막아 준 사람에게 카드를 줌 (생물, Nessian Boar) · 막은 생물마다 → 그 주인이 한 장 뽑는다. 막을 마음이 들게 하는 보상이다
- 맞은 상대를 계속 공격하게 함 (생물, Silver Surfer, Galactus's Herald) · 본체를 맞히면 → 고른 생물 하나가 내 다음 턴 끝까지 전투마다 그 상대를 공격해야 한다. 남의 생물도 고를 수 있다
- 맞힐 때마다 아무 카드나 눕히거나 세움 (생물, Derevi, Empyrial Tactician) · 내 생물이 본체를 맞히면 → 카드 하나를 눕히거나 세운다. 여럿이 맞히면 여러 번이다
- 이번 턴의 공격과 수비를 내가 지휘 (주문, Master Warcraft·Melee) · 쓰면 → 어떤 생물이 공격하고 누가 누구를 막을지 내가 정한다. 상대 턴에 써서 불리한 공격을 시키거나 모두 못 막게 한다
- 공격자를 강제로 막힌 상태로 (주문, Choking Vines) · 낸 자원만큼의 공격자가 → 막는 생물이 없어도 막힌 것이 되고 피해 1을 받는다
- 다음 턴 누군가를 공격하게 함 (플레인즈워커, Nahiri, the Unforgiving·Rowan Kenrith) · 능력을 쓰면 → 고른 생물이나 한 사람의 생물 전부가 다음 턴에 가능하면 공격해야 한다. 수비가 비면 되받아친다
- 나를 때리라고 도발하는 조력자 (플레인즈워커, Gideon Jura·Kytheon, Hero of Akros) · 능력을 쓰면 → 상대 생물이 다음 턴에 본체 대신 이 카드를 공격해야 한다. 충성도로 맞아 주는 방패가 된다
- 공격했다가 빼냄 (지속·생물, Reconnaissance·Oracle) · 비용 없이 → 공격 중인 내 생물을 전투에서 빼고 다시 세운다. 막는 것을 보고 불리한 것만 물린다
- 돈을 내면 지목한 생물이 나를 막음 (생물·유물, Auriok Siege Sled·Bullwhip) · 자원을 내면 → 고른 유물 생물이 이번 턴 이 생물을 막아야 하거나, 채찍을 맞은 생물이 공격해야 한다
- 상대 생물 전부를 공격하게 함 (생물·유물, Bident of Thassa·Instigator·Shipwreck Singer) · 자원을 내면 → 상대 생물이 이번 턴 가능하면 공격해야 한다. 공격자를 깎는 능력과 함께 가진 카드는 끌어내 잡는다
- 벽에게 공격을 허락 (생물, Wakestone Gargoyle·Wall of One Thousand Cuts) · 자원을 내면 → 공격할 수 없던 내 수비 전용 생물이 이번 턴 공격할 수 있다
- 막을 수 있는 생물이 모두 나를 막음 (생물, Mortipede·Nacatl Hunt-Pride·Burning-Tree Bloodscale) · 자원을 내면 → 막을 수 있는 생물 전부(또는 고른 하나)가 이 생물을 막아야 한다. 나머지 공격자는 그대로 뚫는다
- 누가 누구를 막을지 짝지음 (생물, Rimehorn Aurochs·Lineprancers) · 자원을 내면 → 고른 생물이 고른 다른 생물을 막아야 한다
- 모두 막게 하고 짝도 내가 정함 (생물, Brutal Hordechief) · 자원을 내면 → 상대 생물이 가능하면 막아야 하고 누구를 막을지 내가 고른다. 한 마리에 몰아 막게 하고 나머지로 뚫는다
- 전투에서 빼 버리는 땅 (대지, Labyrinth of Skophos) · 자원을 내면 → 공격하거나 막는 생물 하나가 전투에서 빠진다. 공격을 지우거나 막은 생물을 치운다
- 상대가 고른 종족을 공격 보냄 (생물, Walking Desecration·Goblin Diplomats·Basandra, Battle Seraph) · 눕히면 → 고른 종족, 고른 생물, 또는 모든 생물이 이번 턴 공격해야 한다
- 막은 생물끼리 상대를 바꿈 (대지, Sorrow's Path) · 눕히면 → 상대가 막은 두 생물의 막는 상대를 서로 바꾼다. 서로 바꿔 막을 수 있어야 한다
- 나를 공격하러 오게 유혹 (생물, Alluring Siren·Dulcet Sirens) · 눕히면 → 고른 상대 생물이 이번 턴 나나 정해진 사람을 공격해야 한다. 준비된 수비로 불러들인다
- 상대 공격자를 되돌려 보냄 (유물, Thaumatic Compass) · 눕히면 → 나를 치는 생물 하나가 다시 서며 전투에서 빠진다
- 매 전투 반드시 공격 (생물, Barricade Breaker·Iron Golem·Watchdog) · 가능하면 → 전투마다 공격하거나 막아야 한다. 값싼 힘의 대가로 뜻대로 아끼지 못한다
- 여럿을 한꺼번에 막음 (생물, Ironfist Crusher·Trueheart Duelist·Kemba's Legion·Watcher in the Web) · 이 생물은 → 하나를 더, 붙은 장비 수만큼 더, 또는 몇이든 막을 수 있다. 하나로 여러 공격을 붙든다
- 정해진 적만 예외로 막음 (생물, Dragon Hunter) · 날지 못하지만 → 비행하는 용은 막을 수 있다
- 긁고 나서 공격하게 함 (주문, Aggravate) · 상대 생물마다 피해 1을 주고 → 맞은 생물은 이번 턴 공격해야 한다
- 모두 막아야 하는 턴 (주문, You've Been Caught Stealing·You Look Upon the Tarrasque) · 이번 턴 → 모든 생물이 가능하면 막아야 한다. 강화되고 파괴되지 않는 한 생물에 상대 전부가 달려들게 하는 판본도 있다

## 2. 공격하는 것만으로 효과가 난다

검색어: 공격 선언, 공격 시, 눕히기, 파괴, 강화, 막히지 않음

- 맞히는 대신 다른 일을 함 (부착, Farrel's Mantle·Cloak of Confusion·Laccolith Rig) · 공격이 막히지 않거나 막혔을 때 → 이번 턴의 전투 피해를 포기하고 다른 생물을 때리거나 상대 손패를 무작위로 버리게 한다. 직접 피해와 부가 효과 중 하나를 고른다
- 공격할 때마다 소소한 이득 (부착·장비, Luminous Wake·Aqueous Form·Coercive Impetus·Tricorder·Plasma Caster·Delver's Torch) · 붙은 생물이 공격하면 → 생명, 드로우, 덱 위 정리, 에너지, 던전 전진 중 정해진 것을 얻는다. 맞히지 못해도 공격 선언만으로 받는다
- 공격 선언만으로 파괴 (장비, Argentum Armor·Ultima Weapon·Karlov's Crossbow) · 붙은 생물이 공격하면 → 아무 카드나 상대 생물을 하나 파괴한다. 파괴하고 장비 자신이 사라지는 판본도 있다
- 공격할 때 제 공격력을 두 배로 (장비, Two-Handed Axe) · 붙은 생물이 공격하면 → 그 턴 동안 공격력이 두 배가 된다. 이미 강한 생물에 들려 준다
- 부딪치기 전에 먼저 때림 (장비, Lothlórien Blade·Mage Slayer) · 붙은 생물이 공격하면 → 제 공격력만큼 상대 생물이나 공격받은 본체에 먼저 피해를 준다. 막혀도 본체 피해는 들어간다
- 공격하며 수비수를 눕힘 (장비, Thunder Lasso·Baseball Bat) · 붙은 생물이 공격하면 → 상대 생물 하나를 눕혀 그 전투에서 못 막게 한다
- 공격하면 동료 하나나 전체를 강화 (생물, Eel-Hounds·Helitrooper·Wandering Musicians·Triceraton Commander) · 이 생물이 공격하면 → 다른 생물 하나 또는 정해진 종족 전체가 그 턴 동안 강해지거나 날거나 넘치는 피해를 준다
- 한 마리에게 큰 피해를 주며 돌진 (생물, Mage-Ring Responder·Dawnsire, Sunstar Dreadnought) · 공격하면 → 상대 생물 하나에 아주 큰 피해를 먼저 준다
- 공격하면 생물이나 유물을 눕히거나 세움 (생물, Bola Slinger·Cat-Owl·Triceraton Regenta) · 공격하면 → 상대 것 하나를 눕혀 못 막게 하거나 내 것 하나를 다시 세워 수비로 남긴다
- 공격하면 제 살을 깎아 성장 (생물, Sinkhole Surveyor·Shadow Urchin·Blighted Blackthorn) · 공격할 때마다 → 생명을 잃거나 내 생물에 약화 표식을 놓는 대신 강해지거나 카드를 뽑는다
- 공격마다 아무 생물 공격력 두 배 (생물, Mr. Orfeo, the Boulder) · 내가 공격할 때마다 → 고른 생물 하나의 공격력이 그 턴 동안 두 배가 된다
- 공격할 때 한 마리에게 살상 능력 (생물, Rilsa Rael, Kingpin·Ticket Booth·Stensian Sanguinist) · 공격하면 → 한 마리가 닿기만 해도 죽이는 능력이나 두 번 때리는 능력을 얻는다. 던전을 끝냈다면 더 강해지는 판본도 있다
- 공격한 뒤 누굴 세워 둘지 다시 정함 (생물, Plargg, Dean of Chaos) · 공격하면 → 내 생물을 모두 세운 다음 원하는 만큼 다시 눕힌다. 공격하고도 수비할 수 있고, 누울 때 터지는 효과를 일부러 쓸 수도 있다
- 차례가 오면 켜지는 기구 (기구, Goblin Slingshot·Buzz Buggy·Targeting Rocket·Deadly Poison Sampler) · 따로 둔 기구 더미의 차례가 돌아와 이것을 작동시키면 → 전체 강화, 강제로 막게 하기, 맞히면 파괴하는 능력 등이 그 턴 동안 생긴다
- 안 막히면 피해 대신 약탈 (생물, Ophidian·Kukemssa Pirates·Dwarven Vigilantes·Keeper of Tresserhorn) · 막히지 않으면 전투 피해를 포기하고 → 드로우, 유물 뺏기, 유물 파괴, 생물 때리기 중 정해진 것을 한다. 피해와 이득 중 무엇이 급한지 매번 고른다
- 안 막히면 그대로 이득 (생물, Eternal of Harsh Truths·Abyssal Nightstalker·Murk Dwellers·Coral Fighters) · 막히지 않으면 → 피해에 더해 드로우, 버리기, 강화, 상대 덱 맨 위 치우기 중 하나가 일어난다
- 색마다 다른 강화 (생물, Agrus Kos, Wojek Veteran·Tori D'Avenant, Fury Rider) · 공격하면 → 빨간 공격자는 공격력, 흰 공격자는 방어력이나 되세우기처럼 색에 따라 다른 도움을 받는다. 두 색을 다 가지면 둘 다 받는다
- 공격하면 상대가 희생 (생물, Thraximundar·Witch-king, Bringer of Ruin·Kibo, Uktabi Prince) · 공격하면 → 공격받은 쪽이 생물이나 유물을 희생한다. 보통은 약한 것을 내놓고, 가장 약한 것을 바치라고 못 박은 판본도 있다
- 공격할 때마다 판을 비움 (생물, Novablast Wurm) · 공격하면 → 이 생물 말고 모든 생물이 파괴된다. 내 편도 함께 죽는다
- 공격할 때마다 내 생명이 두 배 (생물, Enduring Angel) · 공격하면 → 내 생명이 두 배가 된다
- 한 번에 여러 곳을 때림 (생물, Drakuseth, Maw of Flames·Volatile Arsonist·Lord of Shatterskull Pass) · 공격하면 → 대상 셋에 나눠서, 또는 상대 생물 전부에 큰 피해를 준다
- 공격하면 작은 피해 (생물, Ballista Charger·Scorch Spitter·Infectious Horror) · 공격할 때마다 → 고른 대상, 막는 쪽 생물, 본체에 작은 피해를 주거나 생명을 잃게 한다. 막혀도 피해는 들어간다
- 공격하며 격투를 걺 (생물, The Tarrasque) · 공격하면 → 상대 생물 하나와 서로 공격력만큼 때린다. 막으러 나오지 않은 것도 잡는다
- 공격하면 자기만 강해짐 (생물, Benalish Veteran·Renegade Freighter) · 공격할 때마다 → 그 턴 동안 조금 강해진다. 막을 때는 약하다
- 공격하면 수비수를 전부 눕힘 (생물, Torrent Elemental·Roaring Slagwurm) · 공격하면 → 공격받는 쪽의 생물이 모두 눕거나, 모두의 유물이 눕는다. 막을 사람이 없어진다
- 공격하며 상대 생물 공격력 깎기 (생물, Binding Geist·Escaped Experiment·Spring Splasher) · 공격하면 → 상대 생물 하나의 공격력이 정해진 만큼, 또는 내 유물 수만큼 줄어든다. 막아도 맞받아치지 못한다
- 공격하며 내 것을 다시 세움 (생물, Copperhorn Scout·Tenth District Veteran·Jorn, God of Winter·Preston Garvey, Minuteman) · 공격하면 → 내 다른 생물이나 정해진 종류(눈 덮인 것, 부착물이 붙은 것)를 다시 세운다. 눕혀 쓰는 능력을 공격 전에 한 번, 뒤에 한 번 쓴다
- 공격하며 일대일로 맞때림 (생물, Cyclops Gladiator) · 공격하면 → 상대 생물 하나를 제 공격력만큼 때리고 그 생물도 이 생물을 때린다. 안 싸우기로 할 수도 있다
- 공격하며 작은 상대를 손으로 돌려보냄 (생물, Skymark Roc·Sage-Eye Avengers·Nimbus Champion) · 공격하면 → 방어력 2 이하, 이 생물보다 약한 것, 내 전사 수 이하처럼 기준에 드는 생물을 손으로 되돌린다. 나를 키우면 대상이 넓어진다
- 공격하며 모두를 1씩 긁음 (생물, Stalwart Speartail·Ronin Cliffrider) · 공격하면 → 모든 생물이나 상대 생물 전부에 피해 1을 준다. 토큰 무리를 쓸어낸다
- 공격 중인 동족에게만 돈으로 능력 (생물, Unraveling Mummy·Accursed Horde·Totentanz, Swarm Piper) · 자원 둘마다 → 공격 중인 좀비나 쥐 하나에게 회복, 죽이는 손길, 파괴 면역을 준다. 막는 것을 본 뒤 필요한 곳에 쓴다
- 싸움터 주문의 흔한 강화 (주문, Hearth Charm·Invigorated Rampage·Outflank) · 전투 중 쓰면 → 공격자나 고른 생물의 공격력을 올리고 막혀도 넘친 피해가 본체로 가게 한다

## 3. 막히거나 맞붙으면 효과가 난다

검색어: 막힘, 막은 생물, 맞붙음, 방어 벌칙

- 막히면 상대 대지를 눕힘 (부착, Pretender's Claim) · 붙은 생물이 막히면 → 막은 쪽의 대지를 모두 눕힌다. 막는 대가로 자원을 잃어 그 턴에 반응하지 못한다
- 막히면 오히려 강해짐 (부착·장비, Bestial Fury·Gift of the Woods·Hedron Blade) · 붙은 생물이 막히면 → 그 턴 동안 공격력이 크게 오르거나 닿기만 해도 죽이는 능력이 생긴다. 상대가 막기를 망설인다
- 맞붙은 상대를 죽임 (부착·장비, Venom·Venomous Fangs·Dead-Iron Sledge) · 붙은 생물과 맞붙은 생물은 → 피해량과 상관없이 파괴된다. 둘 다 파괴되는 장비도 있어 약한 생물에 들려 센 것과 맞바꾼다
- 막히면 카드를 뽑음 (장비, Infiltration Lens) · 붙은 생물이 막히면 → 막은 생물마다 카드를 두 장 뽑는다. 막아도 손해, 안 막아도 손해다
- 막히면 막은 쪽이 피해 (장비, Tormentor's Helm·Trailblazer's Torch) · 붙은 생물이 막히면 → 막은 생물마다, 또는 막은 쪽 본체에 피해를 준다
- 막은 상대를 다음 턴까지 묶음 (장비, Shield of the Righteous) · 붙은 생물이 어떤 생물을 막으면 → 그 공격자는 다음 턴에 다시 서지 못한다
- 막은 생물 전체 약화 (생물, Hezrou) · 내 생물이 막히면 → 막은 생물이 모두 그 턴 동안 약해진다. 약한 생물로 막으면 싸우기도 전에 죽는다
- 막히거나 일대일로 싸우면 드로우 (생물, Neyith of the Dire Hunt) · 내 생물이 막히거나 다른 생물과 "격투"하면 → 카드를 뽑는다. 상대가 막는 것이 반갑다
- 비행하는 것을 막을 때만 세짐 (생물, Skystinger) · 비행하는 생물을 막으면 → 공격력이 크게 오른다. 평소엔 약하지만 대공으로 쓴다
- 막은 생물을 빼앗음 (생물, Tolarian Entrancer) · 이 생물을 막은 생물은 → 전투가 끝나면 내 것이 된다. 상대는 좋은 생물로 막지 못한다
- 막은 생물을 덱 맨 위로 (생물, Elven Warhounds) · 막은 생물은 → 주인의 덱 맨 위로 올라간다. 다음 드로우 한 번까지 빼앗는다
- 막은 생물에게 불이익 (생물, Evil Eye of Urborg·Infernal Medusa·Order of the Mirror·Acolyte of the Inferno·Catacomb Dragon) · 막은 생물마다 → 파괴, 약화, 피해, 공격력 절반 감소 중 정해진 것을 준다. 벽은 예외인 판본도 있다
- 특정 종류만 부수는 돌격 (생물, Battering Ram·Ogre Leadfoot·Tel-Jilad Wolf) · 벽이나 유물 생물이 막으면 → 그것을 파괴하거나 크게 강해진다
- 막히면 상대 본체가 손해 (생물, Vedalken Ghoul·Corrupt Official·Thresher Beast·Rust Scarab·Robber Fly) · 막히면 → 상대가 생명, 손패, 대지, 유물을 잃거나 손을 통째로 갈아야 한다. 막아도 막지 않아도 아프다
- 막히면 드로우나 회복 (생물, Saprazzan Heir·Slith Strider·Sacred Prey) · 막히면 → 내가 카드를 최대 세 장 뽑거나 생명을 얻는다
- 막은 수가 많을수록 강해짐 (생물, Gang of Elk) · 막은 생물 하나당 → 커진다. 여럿이 달려들어 잡기 어렵다
- 여럿이 막으면 약해짐 (생물, Jungle Wurm) · 둘째 막는 생물부터 하나당 → 작아진다. 떼로 막는 것이 공략법이다
- 막히면 싸움터 전체에 피해 (생물, Goblin Swine-Rider) · 막히면 → 모든 공격자와 막은 생물이 피해 2를 받는다
- 막히면 대지나 자신을 다시 세움 (생물, Azusa's Many Journeys·Silkenfist Fighter) · 막히면 → 대지 셋까지, 또는 자신을 다시 세운다
- 막히면 싸움을 물러남 (생물, Gustcloak Skirmisher) · 막혔을 때 원하면 → 다시 서서 전투에서 빠진다. 불리하면 물러나 손해 없이 찔러 본다
- 맞붙은 상대의 크기를 그대로 베낌 (생물, Shape Stealer) · 맞붙은 생물의 공격력과 방어력이 → 그대로 내 것이 된다. 늘 비기게 된다
- 맞붙은 상대를 먹고 회복 (생물, Engulfing Slagwurm) · 맞붙은 생물을 파괴하고 → 그 방어력만큼 생명을 얻는다. 피해를 주고받기 전에 끝난다
- 맞붙은 둘이 함께 사라졌다 돌아옴 (생물, Dream Fighter) · 맞붙으면 → 둘 다 전장에 없는 것처럼 잠시 사라진다. 피해 없이 그 싸움이 지워진다
- 맞붙으면 전투 피해와 별개로 피해 (생물, Inferno Elemental·Assembled Alphas·Sawtooth Ogre) · 맞붙은 생물에게 → 전투 피해와 따로 피해를 준다. 주인까지 같이 때리는 판본도 있다
- 맞붙은 상대의 장비를 부숨 (생물, Corrosive Ooze) · 장비를 든 생물과 맞붙으면 → 전투 뒤 그 장비가 모두 파괴된다
- 막은 생물을 눕혀 버림 (생물, Master of Arms) · 자원을 내면 → 이 생물을 막은 생물을 눕힌다
- 막은 생물을 자기와 함께 치움 (생물, Urborg Panther·Wall of Corpses·Knight of Dusk·Dauthi Jackal) · 작은 자원과 희생으로 → 이 생물을 막은 것이나 이 생물이 막은 공격자를 파괴한다. 막히는 순간 맞교환을 고른다

## 4. 상대를 때려 맞히면 보상을 얻는다

검색어: 전투 피해, 본체 공격, 맞히면, 버리기, 드로우, 희생

- 맞히면 생명을 두 배로 (부착, Celestial Mantle) · 붙은 생물이 상대 본체에 전투 피해를 주면 → 그 주인의 생명이 두 배가 된다
- 맞히면 상대 것이 줄어듦 (부착·장비, Destructive Urge·Elder Mastery·Specter's Shroud·Hammer of Ruin) · 상대 본체를 맞히면 → 상대가 대지를 희생하거나 카드를 버리거나 장비를 잃는다
- 맞힌 뒤 스스로 터뜨려 파괴 (부착, Flamespeaker's Will·Mortal Obstinacy) · 상대 본체를 맞혔을 때 이 부착물을 희생하면 → 유물이나 부착물 하나를 파괴한다. 계속 때릴지 지금 바꿀지 고른다
- 맞히면 대지를 찾아옴 (부착, One with Nature) · 상대 본체를 맞히면 → 덱에서 기본 대지를 꺼내 바로 놓는다. 일찍 때릴수록 자원이 앞선다
- 맞히면 카드를 뽑음 (부착·장비·생물, Sleeper's Robe·Ophidian Eye·Bottomless Pool·Invasion Tactics) · 상대 본체에 피해를 주면 → 카드를 뽑는다. 정해진 종족이나 종류의 생물이 맞혀야 하는 판본이 많고, 여럿이 맞혀도 한 번만 뽑는다
- 맞히면 상대 생물을 손으로 돌림 (부착, Sigil of Sleep) · 상대 본체에 피해를 주면 → 그 상대의 생물 하나를 손으로 돌려보낸다. 막을 생물이 줄어 다음 공격도 쉬워진다
- 준 피해만큼 회복 (부착, Vampiric Link) · 붙은 생물이 피해를 주면 → 내가 그만큼 생명을 얻는다. 상대 생물에 붙이면 그 공격이 나에게는 상쇄된다
- 맞히면 이 무기 빼고 전부 파괴 (장비, Worldslayer) · 상대 본체를 맞히면 → 이 장비를 뺀 전장의 모든 것이 파괴된다. 무기만 남아 다음 생물에게 넘어간다
- 맞히면 서로 다른 보상을 둘씩 (장비, Sword of Feast and Famine·Sword of Fire and Ice·Sword of War and Peace·Sword of Sinew and Steel) · 상대 본체를 맞히면 → 상대가 버리고 내 대지가 다시 서거나, 피해와 드로우를 함께 하는 식으로 두 가지가 동시에 일어난다. 대지가 다시 서면 전투 뒤에 자원을 한 번 더 쓴다
- 준 피해만큼 카드를 뽑음 (장비, Robe of the Archmagi·Mask of the Schemer) · 상대 본체를 맞히면 → 피해량만큼 카드를 뽑거나 뽑고 버린다. 공격력이 곧 드로우가 된다
- 맞힌 뒤 때린 생물을 바쳐 드로우 (장비, Foot Chopper) · 상대 본체를 맞혔을 때 그 생물을 희생하면 → 그 공격력만큼 카드를 뽑는다
- 맞힌 뒤 때린 생물을 손으로 거둠 (생물, Zurgo and Ojutai) · 내 용이 본체를 맞히면 → 덱 위에서 한 장을 고르고, 때린 용 하나를 손으로 되돌릴 수 있다. 상대 턴의 반격에서 생물을 지킨다
- 맞히면 상대 대지는 눕고 내 대지는 섬 (지속, Nature's Will) · 내 생물이 상대 본체를 맞히면 → 상대의 대지를 모두 눕히고 내 대지를 모두 세운다. 전투 뒤에 상대는 못 끼어들고 나는 한 턴 분량을 더 쓴다
- 맞힌 생물을 같은 종족으로 바꿔치기 (지속, Descendants' Fury) · 본체를 맞힌 생물을 희생하면 → 같은 종족 생물이 나올 때까지 덱을 넘겨 그것을 공짜로 놓는다. 작은 것으로 때려 큰 것으로 바꾼다
- 원래보다 세진 생물이 맞혀야 드로우 (생물, Kutzil, Malamet Exemplar) · 공격력이 제 원래 수치보다 높아진 내 생물이 본체를 맞히면 → 카드를 뽑는다. 무엇으로든 조금이라도 강화해 두게 된다
- 맞힌 생물을 손으로 거두고 그 공격력만큼 드로우 (지속, Circus of the Sun) · 비행하는 내 생물이 본체를 맞혔을 때 그것을 손으로 되돌리면 → 그 공격력만큼 뽑는다
- 뒷면으로 놓인 생물이 맞히면 드로우 (생물, Yarus, Roar of the Old Gods) · 정체를 숨긴 채 뒤집혀 놓인 생물이 본체를 맞히면 → 카드를 뽑는다. 정체를 밝히지 않을 이유가 생긴다
- 맞히면 덱 맨 위를 공짜로 놓음 (탈것, N'Yami-Class Mother Ship) · 본체를 맞히면 → 덱 맨 위 카드가 전장에 남는 종류면 비용 없이 놓고, 아니면 손에 넣는다
- 준 피해만큼 덱 위를 살핌 (생물, Doomskar Warrior) · 맞히면 → 피해량만큼 덱 위를 보고 생물이나 대지 하나를 가져온다
- 맞히면 준 만큼 다른 자원을 얻음 (생물, Peema Trailblazer) · 맞힌 피해량만큼 → 쌓아 두는 에너지를 얻는다
- 맞히면 같은 이름을 하나 더 (생물, Tempest Hawk) · 맞히면 → 덱에서 이 카드와 이름이 같은 카드를 찾아온다. 한 마리가 떼가 된다
- 한 번에 많이 때리면 대지 파괴 (생물, Deus of Calamity) · 상대에게 한 번에 피해 6 이상을 주면 → 그 상대의 대지 하나를 파괴한다. 강화 상태로 맞혀야 한다
- 맞은 생물이 이 생물로 바뀜 (생물, Permeating Mass) · 생물에게 전투 피해를 주면 → 그 생물이 이 카드의 복사본이 된다. 작고 약한 몸이 전염된다
- 때린 생물에게 이 능력이 옮음 (생물, Snarlfang Vermin) · 때린 생물이 살아 있으면 → 용의자 딱지를 받고 똑같은 옮기는 능력을 영구히 갖는다. 싸울 때마다 번진다
- 때린 생물을 눕혀 묶음 (생물, Matsu-Tribe Birdstalker·Queen of Ice) · 생물에게 전투 피해를 주면 → 그 생물이 눕고 다음 턴에 서지 못한다
- 때린 생물을 죽이거나 동전으로 죽임 (생물, Ohran Viper·Voracious Cobra·Creepy Doll) · 생물에게 전투 피해를 주면 → 양과 상관없이 파괴된다. 동전에서 이겨야만 죽이는 판본도 있다
- 준 피해만큼 상대 생물 전체를 때림 (생물, Balefire Dragon·Shockmaw Dragon) · 본체를 맞히면 → 같은 양이나 1만큼 그 상대의 생물 모두에게 피해를 준다
- 맞히면 손을 보고 골라 버림 (생물, Doomsday Specter·Hollow Specter) · 본체를 맞히면 → 상대 손을 보고 버릴 카드를 내가 고른다. 낸 자원만큼 후보를 보는 판본도 있다
- 맞힐 때 상대가 버리는 방식들 (생물, Blazing Specter·Needle Specter·Rakdos Ringleader·Dimir Cutpurse) · 본체를 맞히면 → 상대가 골라서, 무작위로, 또는 준 피해만큼 버린다. 내가 뽑는 것까지 붙은 판본도 있다
- 준 피해 수만큼 상대 것을 손으로 (생물, Cephalid Constable) · 본체를 맞히면 → 피해량까지 상대 카드를 손으로 되돌린다. 작은 생물에 강화를 얹으면 판이 비워진다
- 맞히면 상대가 희생 (생물, Cabal Executioner·Greater Harvester·Akki Underminer) · 본체를 맞히면 → 상대가 생물이나 카드 하나, 둘을 골라 희생한다
- 맞히면 상대 대지를 얼림 (생물, Mana Skimmer) · 본체를 맞히면 → 상대 대지 하나가 눕고 다음 턴에도 서지 못한다
- 맞히면 손의 동족을 공짜로 (생물, Goblin Lackey·Warren Instigator) · 본체를 맞히면 → 손의 고블린 하나를 비용 없이 놓는다. 첫 턴에 막지 못하면 크게 벌어진다
- 맞히면 손 전부 버리기 (생물, Nicol Bolas) · 본체에 피해를 주면 → 상대가 손을 전부 버린다

## 5. 함께한 수나 가진 수만큼 효과가 커진다

검색어: 공격자 수, 동족, 비례, 단독 공격, 손패 수, 대지 수

- 혼자 공격할 때의 보상 (장비, Sigil of Valor·S.H.I.E.L.D. Spy Kit·Bilbo's Ring·Reaper's Talisman) · 붙은 생물이 홀로 공격하면 → 남아 있는 내 생물 수만큼 강해지거나, 다시 서거나, 카드를 뽑거나, 생명을 빼앗는다. 나머지는 수비로 남기게 된다
- 동료와 함께 공격해야 보상 (장비, Glimmer Lens·Stormbeacon Blade) · 붙은 생물 말고도 공격자가 더 있거나 셋 이상이 공격하면 → 카드를 뽑는다
- 공격자 수만큼 뽑고 하나를 공짜로 놓음 (생물, The Ur-Dragon) · 내 용들이 공격하면 → 공격한 용의 수만큼 뽑고 손의 카드 하나를 비용 없이 놓는다
- 맞힌 사람 수만큼 이득 (생물, Hordewing Skaab) · 내 좀비들이 여러 상대를 맞히면 → 맞은 사람 수만큼 뽑고 그만큼 버린다. 한 명에게 몰기보다 나눠 때리게 된다
- 눕혀진 유물 수만큼 피해 (생물, Alibou, Ancient Witness) · 내 유물 생물이 공격하면 → 눕혀진 내 유물 수만큼 피해를 주고 덱 위를 정리한다. 공격 때문에 누운 것도 센다
- 공격자가 많을수록 서로 다침 (지속, Lightmine Field) · 생물들이 공격하면 → 공격자마다 공격자 수만큼 피해를 받는다. 떼로 몰려가면 스스로 전멸한다
- 공격자 수만큼 회복 (지속, Path of Bravery·Ancestor Dragon) · 내 생물들이 공격하면 → 공격한 수만큼 생명을 얻는다
- 강한 공격자 수만큼 대지를 꺼냄 (생물, The Earth King) · 공격력 4 이상인 생물들이 공격하면 → 그 수까지 기본 대지를 덱에서 꺼내 놓는다
- 손패 수만큼 공격자를 키움 (부착, Party Dude) · 내 상대가 공격받으면 → 공격 생물 하나가 내 손패 수만큼 커진다. 남의 공격도 도울 수 있다
- 함께 가는 수나 보유 수만큼 자기가 커짐 (생물, Rampaging Classmate·Eagle of the Great Shelf·Herald of Amity) · 공격하면 → 함께 공격하는 생물, 내 생물, 내 부착물의 수만큼 그 턴 동안 강해진다
- 약하거나 센 공격자가 있어야 드로우 (생물·지속, Rigo, Streetwise Mentor·Bitter Work) · 공격력 1 이하, 또는 4 이상인 생물로 누군가를 공격하면 → 카드를 뽑는다. 작은 생물을 위험에 내보낼 이유가 생긴다
- 공격력 합계가 문턱 (생물, Worf, Honor-Bound Warrior·Una Chin-Riley, Number One·Ugin's Mastery) · 내 생물의 공격력 합이 6이나 8 이상일 때 공격하면 → 공격력이 두 배가 되거나 뒷면 생물을 뒤집는 등 효과가 켜진다
- 공격자 수만큼 뽑고 버리고 회복 (생물, Varina, Lich Queen·Lulu, Forgetful Hollyphant) · 좀비나 비행 생물로 공격하면 → 그 수만큼 카드를 갈거나 생명을 주고받는다. 무리가 클수록 커진다
- 셋(둘) 이상으로 공격하면 켜짐 (생물·지속, Karlov Watchdog·Overwhelming Instinct·Military Intelligence·Meddling Youths) · 정해진 수 이상으로 공격하면 → 전체 강화, 드로우, 조사(뒤에 자원으로 바꿔 뽑는 단서) 중 하나를 얻는다. 수비를 비우고 다 보내게 된다
- 정해진 짝이 함께 공격해야 (생물, Merry, Esquire of Rohan·Fearless Swashbuckler) · 이 생물과 전설 생물이, 또는 해적과 탈것이 함께 공격하면 → 카드를 뽑는다
- 공격자 수만큼 한 마리를 키움 (생물, Raffine, Scheming Seer·Marshal of the Lost·Paladin Class) · 공격하면 → 고른 생물이 함께 공격한 수만큼 강해지거나 카드를 갈며 자란다
- 이번 턴 쓴 주문 수만큼 매번 커지는 피해 (지속, Sorcerer Class) · 순간·집중 마법을 쓰면 → 이번 턴에 쓴 그런 주문 수만큼 상대 전원에게 피해를 준다. 한 턴에 몰아 쓸수록 급격히 커진다
- 정확히 둘일 때만 두 번 때림 (판 카드, Valor's Reach) · 내 편이 딱 두 마리로만 공격하면 → 둘 다 두 번 때리는 능력을 얻는다. 더 보내면 받지 못한다
- 홀로 공격하면 상대가 생물을 바침 (생물, Nefarox, Overlord of Grixis·Grunn, the Lonely King) · 혼자 공격하면 → 공격받은 쪽이 생물을 희생하거나, 이 생물의 크기가 두 배가 된다
- 가장 큰 동료만큼 커짐 (생물, Freelance Muscle) · 공격하거나 막으면 → 내 다른 생물의 능력치 중 가장 높은 수만큼 커진다. 큰 생물 하나가 둘이 된다
- 지휘관을 낸 횟수만큼 강화 (생물, Captain Vargus Wrath) · 공격하면 → 이번 게임에 지휘관을 전용 칸에서 낸 횟수만큼 내 해적이 커진다. 지휘관이 자주 죽은 불리한 판일수록 세다
- 가장 센 생물만큼 전원 강화 (생물, Pathbreaker Ibex·Wild Beastmaster) · 공격하면 → 내 생물 모두가 가장 높은 공격력이나 이 생물의 공격력만큼 커진다. 큰 것 하나와 작은 것 여럿을 함께 둔다
- 특정 능력 보유 수만큼 전원 강화 (생물, Tsagan, Raider Warlord) · 공격하면 → 먼저 때리거나 두 번 때리는 내 생물의 수만큼 전체가 강해진다
- 붙은 장비, 유물, 여러 색 카드 수만큼 드로우 (생물, Wyleth, Soul of Steel·Memnarch, the Warden·Infinite Guideline Station) · 공격하면 → 정해진 것의 수만큼 카드를 뽑는다
- 상대 생물이 많을수록 강해짐 (생물, Holga, Relentless Rager) · 공격하면 → 그 상대가 가진 생물 수만큼 그를 치는 내 생물의 공격력이 오른다. 수비가 두꺼운 쪽을 뚫는다
- 상대 것이 많을수록 세짐 (생물, Killmonger, Ruthless Usurper·Sardian Avenger·Coastline Marauders·Terra Ravager·Generous Plunderer) · 공격하면 → 상대의 유물이나 대지 수만큼 강해지거나 그만큼 피해를 준다. 앞서 나간 상대일수록 아프다
- 약한 생물 수만큼 피해 (생물, Arabella, Abandoned Doll) · 공격하면 → 공격력 2 이하인 내 생물 수만큼 상대 모두를 때리고 회복한다. 작은 채로 두는 것이 이득이다
- 장비나 유물, 이번 턴 뽑은 수만큼 피해 (생물, Eivor, Battle-Ready·Barret Wallace·Fathom Fleet Swordjack·Thundering Djinn) · 공격하면 → 내 장비, 장비를 든 생물, 유물, 이번 턴 뽑은 카드의 수만큼 피해를 준다
- 남겨 둔 생물 수만큼 강해짐 (생물, Knotvine Paladin) · 공격하면 → 서 있는 내 생물 수만큼 커진다. 나머지를 수비로 남길수록 세다
- 동족 공격자 수만큼 강해짐 (생물, Goblin Piledriver·Aurochs·Shaleskin Bruiser·Cenn's Heir) · 공격하면 → 함께 공격하는 같은 종족 하나당 커진다. 한 마리당 2나 3씩 오르는 판본도 있다
- 눕혀진 상대 생물 중 가장 센 것만큼 (생물, Impetuous Protege) · 공격하면 → 상대의 눕혀진 생물 중 가장 높은 공격력만큼 세진다. 상대가 공격한 다음 턴에 되갚는다
- 공격자가 많을수록 곱으로 강화 (생물, Márton Stromgald) · 공격하면 → 다른 공격자마다 공격자 수만큼 커진다. 수가 늘면 전체 화력이 제곱으로 는다
- 이번 턴 얻은 생명만큼 전원 강화 (생물, Blossoming Bogbeast) · 공격하면 생명을 얻고 → 이번 턴 얻은 생명 전부만큼 내 생물이 모두 커진다. 전투 전에 회복을 몰아 한다
- 손을 다 버리고 수를 세어 드로우 (생물, Smellerbee, Rebel Fighter·Amber Gristle O'Maul·Astonishing Spider-Man·Ambergris, Citadel Agent) · 공격할 때 손을 전부 버리면 → 공격자 수, 공격받는 사람 수, 이번 턴 버린 수만큼 새로 뽑는다. 버린 수만큼 피해를 주는 판본도 있다
- 모두의 기본 크기를 나와 같게 (생물, Tanazir Quandrix·Unruly Krasis·Exuberant Wolfbear) · 공격하면 → 내 다른 생물의 기본 공격력과 방어력이 이 생물과 같아진다. 이 하나를 키우면 전부가 큰다
- 준 피해만큼 덱에서 공짜로 꺼냄 (생물, Gishath, Sun's Avatar·Ojer Kaslem, Deepest Growth·Scalesoul Gnome) · 본체를 맞히면 → 피해량만큼 덱을 넘겨 공룡 전부나 생물과 대지를 공짜로 놓는다. 넘치도록 때릴수록 많이 본다
- 가진 색 수나 색 짝의 수만큼 이득 (생물, Mondo Gecko·Niv-Mizzet, Guildpact) · 맞히면 → 내 카드가 가진 색의 수, 또는 딱 두 색짜리 카드의 색 짝 수만큼 피해와 드로우를 얻는다
- 동료가 없어야 켜짐 (생물, Lone Revenant) · 맞혔을 때 다른 생물이 없으면 → 덱 위 네 장에서 하나를 고른다. 혼자 싸우는 덱을 만든다
- 문을 아홉 개 모으면 전부 손에 (생물, Nine-Fingers Keene) · 맞히면 덱 위 아홉 장에서 "문" 하나를 놓고 → 문이 아홉 이상이면 나머지도 모두 손에 넣는다
- 상대 유물 수만큼 손해 (생물, Emissary of Despair·Emissary of Hope) · 본체를 맞히면 → 그 상대의 유물 수만큼 생명을 잃게 하거나 내가 얻는다
- 공격력이 서로 다른 생물만 고름 (생물, Sigarda's Vanguard) · 들어오거나 공격하면 공격력이 겹치지 않는 생물을 원하는 만큼 골라 → 두 번 때리는 능력을 준다. 크기를 일부러 어긋나게 만든다
- 버린 카드 종류 수만큼 드로우 (생물, Kefka, Court Mage) · 들어오거나 공격하면 모두 한 장씩 버리고 → 버려진 카드의 서로 다른 종류 수만큼 내가 뽑는다
- 에너지를 얻고 가진 총량만큼 강해짐 (장비 생물, Razorfield Ripper·Aetherwind Basker) · 공격하면 에너지를 얻고 → 쌓아 둔 양만큼 커지거나 생물 수만큼 에너지를 얻는다. 쓰지 않고 모을수록 세다
- 동족이 들어올 때마다 동족 수만큼 피해 (생물, Scourge of Valkas·Murasa Pyromancer·Hawkeye, Trick Shot) · 정해진 종족이 들어올 때마다 → 내 동족 수만큼 피해를 준다. 하나씩 늘 때마다 다음 피해가 커진다
- 내 유물 수만큼 피해와 회복 (플레인즈워커, Tezzeret, Master of the Bridge) · 충성도를 올리면서 → 유물 수만큼 상대 모두를 때리고 그만큼 회복한다
- 이번 턴 뽑은 수나 얻은 생명만큼 피해 (플레인즈워커, Niko Aris·Sorin of House Markov) · 충성도 1로 → 이번 턴 뽑은 카드 수나 얻은 생명만큼 피해가 커진다. 그 턴의 다른 일을 먼저 해 둔다
- 찍어 둔 생물을 공격자 수만큼 때림 (플레인즈워커, Jaya, Fiery Negotiator) · 상대 생물 하나를 찍어 두면 → 이번 턴 공격할 때 공격자 수만큼 그 생물에 피해를 준다. 안 막히려는 공격이 제거를 겸한다
- 내 것의 수만큼 때리는 큰 한 방 (플레인즈워커, Koth, Fire of Resistance·Nahiri, Heir of the Ancients·Commodore Guff·Lukka, Bound to Ruin) · 충성도를 내면 → 산, 장비, 플레인즈워커의 수나 가장 센 생물의 공격력만큼 피해를 준다
- 끝낸 던전 종류만큼 전원 강화 (플레인즈워커, Ellywick Tumblestrum) · 표식을 얻으면 → 이름이 서로 다른 던전을 끝낸 수마다 내 생물이 커진다. 같은 던전을 되풀이하면 늘지 않는다
- 모두 한 크기로 (플레인즈워커, Oko, the Trickster·Greensleeves) · 충성도를 크게 쓰면 → 턴 끝까지 내 생물의 기본 크기가 전부 10/10이나 8/8이 되고 넘치는 피해를 준다. 가장 작은 토큰이 가장 크게 는다
- 뽑고 나서 손패 수만큼 피해 (플레인즈워커, The Royal Scions·Tibalt, the Fiend-Blooded) · 네 장 뽑은 뒤 내 손패 수만큼, 또는 상대 손패 수만큼 → 피해를 준다
- 이번 턴 희생한 수만큼 피해 (생물, Pyre-Sledge Arsonist) · 눕혀서 → 이번 턴 내가 희생한 카드 수만큼 피해를 준다. 희생을 한 턴에 몰아 하고 마지막에 쏜다
- 수비 전용 생물 수만큼 본체 피해 (생물, Vent Sentinel) · 눕히면 → 공격 못 하는 내 벽의 수만큼 상대 본체를 때린다. 벽만 쌓아도 이길 길이 생긴다
- 같은 능력을 되풀이할수록 커짐 (장비, Bronze Cudgels) · 자원 둘을 낼 때마다 → 이번 턴 이 능력을 쓴 횟수만큼 강해진다. 세 번 쓰면 1, 2, 3이 더해진다
- 공격자 수만큼 공격자 전원 강화 (생물, Jazal Goldmane·Rabble-Rouser) · 자원을 내면 → 공격자 수나 이 생물의 공격력만큼 공격자가 모두 커진다. 눕히지 않아도 되는 판본은 자원만큼 여러 번 겹친다
- 이번 턴 들어온 동족 수만큼 피해 (생물, Hobgoblin Bandit Lord) · 눕히면 → 이번 턴 들어온 고블린 수만큼 피해를 준다. 한 턴에 쏟아 내고 쏜다
- 두 동족을 각각 셈 (생물, Rin and Seri, Inseparable) · 눕히면 → 개의 수만큼 피해를 주고 고양이의 수만큼 회복한다
- 무리가 함께 물고 함께 맞음 (생물, Master of the Wild Hunt) · 눕히면 → 내 늑대가 모두 누우며 제 공격력만큼 한 생물을 때리고, 그 생물도 공격력을 늑대들에게 나눠 때린다
- 합체한 횟수만큼 피해 (생물, Porcuparrot) · 눕히면 → 이 생물에 다른 생물을 겹쳐 변이시킨 횟수만큼 피해를 준다
- 안 쓴 땅 수만큼 공격자를 때림 (생물, Ben-Ben, Akki Hermit) · 눕히면 → 서 있는 내 산의 수만큼 공격자에게 피해를 준다. 자원을 안 쓰고 넘길수록 세다
- 같은 이름 다섯이 함께 공격해야 (생물, Templar Knight) · 공격 중인 이 이름의 생물 다섯을 눕히면 → 덱에서 전설 유물을 찾아 놓는다. 같은 카드로 덱을 채운다
- 붙은 부착물 수만큼 맞음 (주문, Baki's Curse) · 모든 생물이 → 제 몸에 붙은 부착물 하나당 피해 2를 받는다. 한 마리에 몰아 붙인 쪽이 크게 당한다
- 같은 종족을 함께 때림 (주문, Coward) · 생물 하나와 → 그것과 종족이 같은 다른 생물 모두에게 피해를 준다
- 이번 턴 가장 큰 피해를 본떠 나눔 (주문, Impact Resonance) · 이번 턴 하나가 한 번에 준 가장 큰 피해만큼 → 여러 생물에 나눠 준다. 큰 한 방 뒤에 쓴다
- 이번 턴 쓴 주문 수만큼 피해 (주문, Volcanic Torrent·Thunder Salvo) · 쓰면 → 이번 턴 쓴 주문 수만큼 피해가 커진다. 싼 것을 먼저 쏟고 마지막에 쓴다
- 전장의 수가 곧 피해 (주문, Chain Reaction·Volcanic Wind·Thunder of Hooves·Gates Ablaze) · 쓰면 → 전장의 생물, 짐승, 내 "문" 대지의 수만큼 피해를 준다. 붐빌수록 세게 쓸린다
- 내 땅·생물·유물·손패 수만큼 피해 (주문, Ground Assault·Corrupt·Outnumber·Welding Sparks·Spiraling Embers·Skred) · 쓰면 → 정해진 것의 수만큼 피해를 준다. 한 종류로 몰아 채운 덱일수록 같은 값에 세다
- 상대가 가진 것이 상대를 때림 (주문, Price of Progress·Acidic Soil·Treacherous Terrain·Wing Storm·Weight of Spires·Chaotic Backlash) · 쓰면 → 각자 가진 특수 대지, 대지, 비행 생물, 정해진 색 카드의 수에 비례해 피해를 받는다. 내 쪽을 가볍게 해 두면 상대만 아프다
- 게임이 길수록 센 피해 (주문, Sarkhan's Scorn) · 쓰면 → 지금까지 내가 시작한 턴 수만큼 피해를 준다
- 상대보다 많은 만큼만 피해 (주문, Superior Numbers) · 내 생물이 상대보다 많은 수만큼 → 생물 하나에 피해를 준다. 앞서지 못하면 0이다
- 미리 적어 둔 숫자를 씀 (주문, Garbage Fire) · 이 이름의 카드에 미리 기록해 둔 수 중 가장 큰 것만큼 → 피해를 준다. 전투 밖에서 정해진 수가 능력치가 된다
- 공격자 수만큼 공격자나 본체를 때림 (주문, Divine Retribution·Dogpile·Armed Response) · 공격자 수나 내 장비 수만큼 → 공격자 하나나 고른 대상에 피해를 준다. 떼 공격일수록 되갚음이 크다
- 양쪽 공격자 수만큼 맞붙을 때 강함 (생물, Fumiko the Lowblood) · 막거나 막히면 → 공격 중인 생물 수만큼 강해진다

## 6. 전투나 턴을 한 번 더 한다

검색어: 추가 전투, 추가 턴, 추가 단계, 되세우기

- 혼돈이 전투를 한 번 더 부름 (판 카드, Sokenzan·Valor's Reach) · 놀이판에서 "혼돈"이 일어나면 → 이번 턴 공격한 생물을 다시 세우고, 이 단계 뒤에 전투와 주요 단계가 하나씩 더 생긴다
- 첫 전투에만 한 번 더 싸움 (장비, Hexplate Wallbreaker·Genji Glove) · 붙은 생물이 그 턴의 첫 전투에서 공격하면 → 공격자를 다시 세우고 전투를 한 번 더 한다. 첫 전투라는 조건이 끝없는 반복을 막는다
- 아주 센 생물이 맞히면 전원 재기립 (생물, Tifa, Martial Artist) · 공격력 7 이상인 생물이 본체를 맞히면 → 내 생물이 모두 다시 선다. 첫 전투였다면 전투도 한 번 더 한다
- 공격력 합계를 채우면 전투 한 번 더 (생물, Desert Were-Worm) · 한 턴에 처음으로 합계 12 이상으로 공격하면 → 공격자를 다시 세우고 전투를 한 번 더 한다
- 첫 전투 뒤에 전투 한 번 더 (생물, Karlach, Fury of Avernus) · 그 턴의 첫 전투에서 공격하면 → 공격자가 다시 서고 먼저 때리는 능력을 얻은 뒤 전투를 한 번 더 한다
- 공격할 때마다 첫 전투에 한해 재공격 (생물, Raph & Leo, Sibling Rivals·Aurelia, the Warleader·Godo, Bandit Warlord) · 그 턴 처음 공격할 때 → 내 생물 일부나 전부를 다시 세우고 전투를 한 번 더 한다
- 가장 앞선 사람을 칠 때만 한 번 더 (생물, Scourge of the Throne) · 생명이 가장 많은 상대를 그 턴 처음 공격하면 → 공격자를 모두 세우고 전투를 한 번 더 한다. 선두를 노리게 만든다
- 쌓아 둔 자원을 내면 전투 한 번 더 (생물, Lightning Runner·Hellkite Charger) · 공격할 때 쌓은 에너지 여덟이나 자원 일곱을 내면 → 생물을 다시 세우고 전투를 한 번 더 한다. 자원만 있으면 몇 번이고 되풀이할 수 있다
- 막히면 전투가 한 번 더 (생물, Anzrag, the Quake-Mole) · 막힐 때마다 → 내 생물이 모두 다시 서고 전투가 하나 더 생긴다. 막을수록 전투가 이어져 상대는 그냥 맞게 된다
- 맞히면 전투 한 번 더 (생물, Raphael, Tag Team Tough·Port Razer·Bloodthirster) · 본체를 맞히면 → 공격자나 자신이 다시 서고 전투가 하나 더 생긴다. 계속 뚫리는 한 되풀이된다
- 맞히면 턴 시작 단계가 또 생김 (생물, Cyclonus, the Saboteur·Obeka, Splitter of Seconds) · 본체를 맞히면 → 이 단계 뒤에 턴 시작 처리가 한 번, 또는 준 피해만큼 더 온다. 턴 시작마다 이득을 주는 카드를 여러 번 돌린다
- 정해진 짝이 있으면 게임당 한 번 추가 턴 (탈것, H.M.S. Bounty, Unlikely Timeship) · 맞혔을 때 고래를 가졌고 이번 게임에 추가 턴이 없었으면 → 한 턴을 더 받는다
- 맞히면 추가 턴 (생물, Medomai the Ageless·Wanderwine Prophets) · 본체를 맞히면 → 내 턴을 한 번 더 한다. 동족 하나를 희생해야 하는 판본은 제물이 이어지는 만큼 계속된다
- 매 턴 전투가 하나 더 (플레인즈워커, Zariel, Archduke of Avernus) · 표식을 얻으면 → 내 턴 첫 전투가 끝날 때마다 생물 하나가 서고 전투가 한 번 더 온다
- 생물을 전부 세우고 전투 한 번 더 (주문, Savage Beating) · 쓰면 → 내 생물이 모두 다시 서고 전투가 하나 더 생긴다

## 7. 공격받을 때 막고 버틴다

검색어: 수비, 방어, 막으면, 공격자 약화, 회복

- 공격받는 순간 수비가 준비됨 (생물, Reveille Squad) · 나를 공격할 때 이 생물이 서 있으면 → 내 생물을 모두 다시 세운다. 전부 공격에 내보내고도 막을 수 있다
- 공격받으면 공격자 전체 약화나 회복 (생물·지속, Sabotage Strategist·Orim's Prayer) · 생물들이 나를 공격하면 → 모두 공격력이 줄거나, 공격자 수만큼 생명을 얻는다. 작은 생물을 여럿 보내는 공격이 약해진다
- 맞으면 일어남 (생물, Deep-Slumber Titan) · 피해를 받으면 → 다시 선다. 제 편이 일부러 건드려 깨운다
- 막은 공격자를 전투 뒤 손으로 (생물, Wall of Tears) · 막은 생물은 → 전투가 끝나면 주인 손으로 돌아간다. 다시 내는 비용을 물린다
- 막으면 공격자가 한 턴 얼어붙음 (생물, Wall of Frost·Vertigo Spawn) · 막은 공격자는 → 다음 턴에 다시 서지 못한다. 두 턴에 한 번만 공격하게 된다
- 막은 자리에 다른 생물을 바꿔 넣음 (생물, Aetherplasm) · 막은 뒤 손으로 돌아가면 → 손의 다른 생물을 그 자리에 공짜로 놓아 대신 막게 한다. 공격이 정해진 뒤 큰 생물이 나타난다
- 막으면 공격한 본체를 때림 (생물, Meglonoth) · 막으면 → 제 공격력만큼 그 공격자의 주인에게 피해를 준다. 수비가 곧 공격이다
- 벽끼리만 막을 때 협력 (생물, Wall of Caltrops) · 같은 공격자를 다른 벽과 함께, 벽만으로 막으면 → 피해를 어떻게 나눠 받을지 내가 정한다
- 비행을 막을 때 단단해짐 (생물, Woolly Spider·Crimson Roc) · 비행하는(또는 날지 않는) 생물을 막으면 → 그 턴 동안 강해진다
- 막는 수가 늘수록 커짐 (생물, Guardian of the Gateless·Lairwatch Giant·Márton Stromgald) · 여러 공격자를 막으면 막은 수만큼 커지거나 → 다른 막는 생물끼리 수만큼 서로 강해진다
- 막으면 공격력을 맞바꿈 (생물, Serene Master) · 막으면 → 그 공격자와 공격력을 바꾼다. 센 공격자일수록 스스로에게 당한다
- 막을 때만 거대함 (생물, Jareth, Leonine Titan·Root Spider) · 막으면 → 그 턴 동안 크게 강해진다. 공격할 때는 평범해 수비에 세워 둔다
- 막으면 이득 (생물, Pride Guardian·Psychic Membrane·Shielded Aether Thief·Goldenglow Moth) · 막을 때마다 → 생명, 카드, 에너지 중 하나를 얻는다. 막다 죽어도 남는다
- 공격자 수나 받은 피해만큼 회복 (주문, Blessed Reversal·Reverse Polarity) · 나를 공격하는 생물마다 3씩, 또는 이번 턴 유물에게 받은 피해의 두 배만큼 → 생명을 얻는다. 크게 몰려올수록 이득이다
- 다음 턴까지 공격자를 약화 (플레인즈워커, Jace, Architect of Thought·Jace, Reality Sculptor·Tamiyo, Inquisitive Student) · 능력을 쓰면 다음 내 턴까지 → 나를 공격하는 생물마다 공격력이 준다. 작은 생물 여럿에게 특히 세다
- 막은 것과 함께 덱으로 돌아감 (생물, Gomazoa·Vortex Elemental) · 눕히거나 자원을 내면 → 자신과 자신이 맞붙은 생물이 모두 주인의 덱으로 들어가 섞인다
- 공격자의 힘을 0으로 (생물, Singing Tree) · 눕히면 → 공격 중인 생물의 기본 공격력이 턴 끝까지 0이 된다. 강화는 그대로 더해진다
- 공격자나 막은 것을 덱 맨 위로 (주문, Azorius Charm) · 전투 중인 생물 하나를 → 주인의 덱 맨 위로 보낸다. 없애는 동시에 다음 드로우를 묶는다
- 공격자를 제거하고 회복 (주문, Exile) · 흰색이 아닌 공격자를 전장에서 완전히 치우고 → 그 방어력만큼 생명을 얻는다

## 8. 피해가 계산되는 방식과 닿는 대상을 바꾼다

검색어: 피해 규칙, 넘친 피해, 전체 피해, 절반, 방어력으로 공격, 피해 나누기

- 맞을 때마다 남은 생명의 절반 (부착·장비, Grievous Wound·Quietus Spike) · 피해를 받으면(장비 판본은 본체를 맞히면) → 생명의 절반을 올림해 더 잃는다. 생명이 많을수록 크게 깎이고 마무리는 따로 필요하다
- 미리 고른 숫자와 맞으면 피해 (생물, Squall, Gunblade Duelist) · 내 상대를 공격하는 생물 중 공격력이나 방어력이 고른 숫자와 같은 것이 있으면 → 이 생물의 공격력만큼 공격받은 본체에 피해를 준다
- 방어력으로 때림 (지속, The Kingpin of Crime) · 공격할 때 생명 2를 내면 → 방어력이 공격력보다 큰 내 생물은 그 턴에 방어력만큼 피해를 준다. 벽이 무기가 된다
- 막히지 않으면 생명이 1이 됨 (생물, Master of Cruelties) · 공격이 막히지 않으면 → 그 상대의 생명이 곧장 1이 되고 전투 피해는 주지 않는다. 다른 피해 1로 끝낼 수 있어 상대는 무엇으로든 막아야 한다
- 공격할 때 공격력과 방어력이 뒤바뀜 (생물, Valakut Fireboar) · 공격하면 → 그 턴 동안 두 수치가 맞바뀐다. 평소에는 두꺼운 수비수, 공격할 때는 유리 대포다
- 넘친 피해가 자원이 됨 (생물, Overclocked Electromancer) · 생물을 죽이고도 남는 피해를 주면 → 넘친 만큼 에너지를 얻는다. 약한 생물이 막으면 오히려 좋다
- 맞히면 생명 절반 (생물, Virtus the Veiled·Raving Dead·Unstoppable Slasher) · 본체를 맞히면 → 상대 생명의 절반이 날아간다. 올림이냐 내림이냐로 마지막 1이 남는지 갈린다
- 막혀도 본체를 때림 (주문·생물, Outmaneuver·Predatory Focus·Wolverine, Claws Out) · 막혔어도 → 막히지 않은 것처럼 전투 피해를 본체에 줄 수 있다. 막는 생물을 칠지 본체를 칠지 공격 쪽이 고른다
- 전투 피해를 마음대로 나눔 (생물, Butcher Orgg) · 막혔든 아니든 → 상대 본체와 그 생물들에게 피해를 원하는 대로 나눠 준다
- 음수 공격력으로도 때림 (생물, Zimone the Calculating) · 공격력이 0보다 작아도 → 전투 피해는 양수인 것처럼 준다. 깎을수록 세진다
- 모은 충성도로 전장을 쓸어버림 (플레인즈워커, Angrath, Minotaur Pirate·Chandra, Bold Pyromancer·Nicol Bolas, Planeswalker·Ral, Caller of Storms) · 충성도를 아주 많이 내면 → 상대 본체와 그 생물 전부에 큰 피해를 주거나, 생물을 모두 없애고 그 공격력 합만큼 때린다. 매 턴 조금씩 쌓아 터뜨리는 구조다
- 눕혀진 생물만 때림 (플레인즈워커, Rowan Kenrith·Nahiri, Storm of Stone·Niko Aris) · 충성도를 내면 → 눕혀진 생물만 골라 피해를 준다. 공격하고 온 생물이 벌을 받는다
- 맞힌 턴의 손실을 최소 여덟로 채움 (플레인즈워커, Lolth, Spider Queen) · 표식을 얻으면 내 생물이 상대를 맞힐 때 → 그가 이번 턴 잃은 생명이 8보다 적으면 모자란 만큼 더 잃는다. 1만 닿아도 8이 된다
- 상대에 맞춰 크기를 조절 (생물, Sentinel·Sworn Defender) · 자원을 거의 내지 않고 → 맞붙은 상대의 공격력보다 방어력을 하나 높게, 또는 공격력까지 맞춰 바꾼다. 늘 한 끗 차이로 산다
- 공격 중이거나 막는 생물만 때림 (생물·대지, Balduvian Trading Post·Nahiri's Machinations·Venomspout Brackus / 주문, Burning Oil·Knockout Blow) · 자원을 내면 → 전투 중인 생물에만 피해를 준다. 싸움에 나서지 않으면 안전하다
- 눕혀진 생물 전부와 모두를 때림 (생물, Blockbuster) · 이 생물을 희생하면 → 눕혀진 모든 생물과 모든 플레이어가 피해 3을 받는다. 공격을 마친 쪽이 크게 당한다
- 방어력만큼 맞붙은 상대를 때림 (생물, Steadfast Armasaur) · 눕히면 → 맞붙은 생물에게 제 방어력만큼 피해를 준다
- 이번 턴 피해를 준·받은 생물만 파괴 (유물·생물, Spear of Heliod·Witch's Mist) · 자원과 눕히기로 → 이번 턴 나를 때린 생물, 또는 이번 턴 피해를 받은 생물 하나를 파괴한다. 살짝 긁은 것으로 거물을 잡는다
- 제 힘에 제가 맞음 (생물, Kiku, Night's Flower) · 자원과 눕히기로 → 고른 생물이 자기 공격력만큼 자기에게 피해를 준다. 공격력이 방어력 이상이면 스스로 죽는다
- 이미 다친 생물만 파괴 (생물, Ogre Siegebreaker) · 자원을 내면 → 이번 턴 피해를 받은 생물 하나를 파괴한다. 1이라도 긁어 둔다
- 벽이 몸을 뒤집어 공격 (생물, Wall of Wonder·Krotiq Nestguard·Roving Keep) · 자원을 내면 → 공격 못 하던 벽이 방어력을 공격력으로 바꾸거나 커져서 공격할 수 있다
- 정해진 종족이 맞히면 생명 절반 (생물, Aphelia, Viper Whisperer) · 자원을 내면 이번 턴 → 뱀이나 고르곤이 본체를 맞힐 때 그 상대가 생명의 절반을 잃는다
- 이미 맞힌 상대만 더 깎음 (생물, Wicked Akuba) · 이번 턴 이 생물에게 맞은 사람을 → 자원 하나마다 생명 1씩 더 잃게 한다. 맞힌 뒤 남은 자원을 전부 붓는다
- 눕혀서 1씩 쏘는 생물 (생물, Brimstone Mage·Witch Hunter·Scattershot Archer·Matsu-Tribe Sniper) · 매 턴 눕히면 → 아무 대상, 본체, 또는 비행 생물에 피해 1을 준다. 한 번에는 작아도 매 턴 쌓이고 약한 생물을 못 나오게 한다
- 같은 이름을 함께 때림 (생물·주문, Izzet Staticaster·Homing Lightning) · 고른 생물에 피해를 주고 → 이름이 같은 다른 생물도 모두 같은 피해를 받는다. 똑같은 토큰 떼가 한 번에 쓰러진다
- 이미 받은 피해만큼 또 줌 (생물, Whipkeeper) · 눕히면 → 고른 생물이 이번 턴 받은 피해만큼 더 준다. 먼저 크게 때린 뒤 두 배로 만든다
- 모두가 제 생명의 절반을 잃음 (생물, Heartless Hidetsugu) · 눕히면 → 각자 남은 생명의 절반만큼(내림) 피해를 받는다. 피해를 두 배로 만드는 것과 만나면 끝난다
- 한 턴 방어력으로 때림 (생물, Plagon, Lord of the Beach) · 자원 하나로 → 고른 내 생물이 공격력 대신 방어력만큼 전투 피해를 준다
- 이미 맞은 대상만 추가로 때림 (주문·생물, Needle Drop·Inflame·Initiate of Blood·Swift Demise) · 이번 턴 피해를 받은 대상에게만 → 싸게 피해를 더 주거나 그런 상대 생물을 모두 파괴한다. 다른 피해가 앞서야 한다
- 서로 다른 세 대상에 1, 2, 3 (주문, Cone of Flame·Boulder Dash) · 대상마다 → 다른 양의 피해가 간다. 누구에게 큰 것을 줄지 맞춘다
- 색이나 종류에 따라 더 아프거나 빗나감 (주문, Kaervek's Hex·Disorder·Breath Weapon·Whipflare·Evaporate) · 전체 피해가 → 정해진 색이나 종족만 맞히거나 피해 간다. 내 덱을 그쪽으로 채워 나만 산다
- 판 전체를 쓸거나 나눠 때리는 피해 (주문, Blasphemous Act·Tremor·Boulderfall·Twin Bolt·Magic Missile) · 쓰면 → 생물 전부, 날지 않는 것 전부, 상대 쪽 전부에 같은 피해를 주거나 총량을 여러 대상에 마음대로 나눈다
- 평범한 피해 주문 (주문, Brimstone Volley·Boulder Salvo·Integrity·Wrath of the Bloodmane) · 쓰면 → 정해진 피해를 한 대상에 주고, 회복, 덱 위 살피기, 드로우 같은 작은 덤이 붙기도 한다
- 공격한 쪽과 막은 쪽 중 하나를 고름 (주문, Lava Storm·Hail Storm·Warpath) · 공격자 전부나 막은 생물 전부 가운데 한쪽을 골라 → 피해를 준다. 맞붙은 생물 모두를 때리는 판본도 있다
- 넘친 피해를 다시 씀 (주문, Molten Impact·Razor Rings·Mephit's Enthusiasm) · 생물을 죽이고 남는 피해만큼 → 생명을 얻거나, 다음 주문을 쓸 때 다른 생물에 쏘거나, 다음 생물의 공격력을 영구히 올린다. 작은 생물에 써도 아깝지 않다
- 한 조건에 걸린 생물만 맞음 (주문, Sizzling Barrage·Deadly Riposte·Rending Volley·Tears of Valakut) · 이번 턴 막았거나, 눕혀졌거나, 정해진 색이거나, 비행 생물에게만 → 값에 비해 큰 피해를 준다
- 때리고 장비까지 부숨 (주문, Blastfire Bolt·Light of Judgment) · 생물에 큰 피해를 주고 → 붙어 있던 장비를 전부, 또는 하나 파괴한다
- 넘친 피해만큼 내 편 전체 강화 (주문, Overwhelming Victory·Violent Echoes·Torch the Witness) · 생물을 죽이고 남은 피해만큼 → 내 생물 모두의 공격력이 오르거나 다른 이득이 따라온다. 약한 생물을 골라 쏘고 전투로 끝낸다
- 서 있는 생물만 전부 때림 (주문, Calamity of Cinders) · 눕지 않은 생물 모두가 → 피해 6을 받는다. 내 생물은 먼저 공격시켜 눕혀 두면 산다
- 고르게 나누면 나머지가 버려짐 (주문, Fireball·Dwarven Catapult) · 낸 만큼의 피해를 대상들에 똑같이 나누고 → 나누어 떨어지지 않는 몫은 사라진다. 대상 수에 맞춰 자원을 낸다
- 뽑아낸 만큼만 회복 (주문, Drain Life·Soul Burn) · 준 피해만큼 생명을 얻되 → 맞은 쪽이 원래 가진 생명이나 방어력까지만 인정한다. 작은 생물에 크게 써도 많이 얻지 못한다
- 이번 턴 들어온 것은 빼고 때림 (주문, Let the Galaxy Burn) · 이번 턴 들어오지 않은 생물 모두에게 → 피해를 준다. 먼저 내 새 생물을 낸 뒤에 쓴다
- 한 자원이 대상 수와 피해를 함께 키움 (주문, Crackle with Power·Meteor Blast) · 자원을 정해 내면 → 그 수만큼의 대상에 저마다 큰 피해를 준다. 자원이 늘면 제곱으로 커진다
- 모든 생물이 제 주인을 때림 (주문, Rakdos Charm) · 쓰면 → 생물 하나하나가 자기 주인에게 피해 1을 준다. 토큰을 잔뜩 깐 상대에게 치명적이다
- 이번 턴은 스치기만 해도 죽음 (주문, Shriveling Rot) · 턴 끝까지 → 어떤 생물이든 피해를 받으면 파괴된다. 전체 피해 1과 짝을 이룬다

## 9. 받은 피해나 준 피해가 다른 곳으로 이어진다

검색어: 반사, 되돌림, 피해 연동, 격투, 흡혈

- 두 사람의 생명을 묶음 (생물, Sower of Discord) · 고른 두 플레이어 중 하나가 피해를 받으면 → 다른 하나도 그만큼 생명을 잃는다. 한쪽을 때려 둘을 깎는다
- 나를 때린 만큼 주인도 맞음 (부착, Backfire) · 붙은 생물이 나에게 피해를 주면 → 그 주인도 같은 피해를 받는다
- 맞은 만큼 밖으로 퍼뜨림 (부착·장비, Pain for All·Blazing Sunsteel·Spiteful Shadows·Binding Agony·Soul Link) · 붙은 생물이 피해를 받으면 → 같은 양을 상대들, 원하는 대상, 또는 그 주인에게 준다. 생명으로 돌려받는 판본도 있다. 제 생물을 일부러 때리는 수가 생긴다
- 막은 놈을 때린 만큼 나머지도 맞음 (장비, Kusari-Gama) · 붙은 생물이 막은 생물에게 준 피해만큼 → 그 상대의 다른 생물 모두에게도 피해를 준다
- 맞으면 제 공격력으로 되갚음 (장비, Fiendlash) · 붙은 생물이 피해를 받으면 → 받은 양과 상관없이 제 공격력만큼 상대 본체를 때린다. 조금씩 여러 번 맞는 것이 이득이다
- 맞은 만큼 대지를 꺼냄 (생물, Hexhaven Invigorator) · 이 생물이 피해를 받으면 → 그 양만큼 대지를 덱에서 꺼내 놓는다. 큰 피해를 버틸수록 자원이 늘어난다
- 내 턴에 잃은 생명을 상대에게 (생물, Shadowheart, Sharran Cleric) · 내 턴에 내가 생명을 잃으면 → 상대 모두가 그만큼 피해를 받는다. 생명을 비용으로 내는 카드가 공격이 된다
- 나도 맞으면서 상대를 때림 (생물, Ian the Reckless) · 장비나 표식으로 손본 상태로 공격하면 → 제 공격력만큼 나와 고른 대상 둘 다에 피해를 줄 수 있다
- 막은 생물들까지 덤으로 맞음 (생물, Electryte) · 본체를 맞히면 → 이 전투에서 막고 있는 생물마다 이 생물의 공격력만큼 피해를 준다. 다른 공격자가 막힌 싸움도 도와준다
- 때리면 양쪽 주인이 다 다침 (생물, Bellowing Fiend) · 생물에게 피해를 주면 → 그 주인과 내가 모두 피해 3을 받는다
- 맞은 만큼 상대에게 돌려줌 (생물, Boros Reckoner·Brash Taunter·Mogg Maniac·Wall of Souls·Barbed Servitor) · 이 생물이 받은 피해만큼 → 고른 대상이나 상대를 때린다. 상대는 이 생물을 때리기 꺼리고, 나는 스스로 때려 쓰기도 한다
- 정해 둔 한 사람에게만 되돌림 (유물 생물, Stuffy Doll) · 들어올 때 고른 플레이어에게 → 이 인형이 받은 피해가 그대로 간다. 인형을 찌를수록 그 사람이 다친다
- 맞은 만큼 양쪽이나 나에게 (생물, Jackal Pup·Coalhauler Swine·Thrashing Mudspawn) · 이 생물이 받은 피해만큼 → 내가, 또는 모두가 피해를 받는다. 싸고 센 생물의 단점이다
- 맞은 만큼 회복하고 공격자가 잃음 (생물, Souls of the Faultless·Wall of Hope) · 받은 피해만큼 → 내가 생명을 얻고, 판본에 따라 공격한 사람이 그만큼 잃는다
- 맞은 만큼 손을 뽑거나 버림 (생물, Body of Knowledge·Jagged Poppet·Phyrexian Harvester) · 받은 피해만큼 → 카드를 뽑거나 버린다. 뽑은 것을 다음 턴 끝에 버리는 판본도 있다
- 맞으면 파괴로 갚음 (생물, High Priest of Penance) · 피해를 받을 때마다 → 대지 아닌 카드 하나를 파괴할 수 있다. 약한 몸이지만 아무도 건드리지 않는다
- 이번 턴 받은 피해를 내 생물에게 떠넘김 (주문, Simulacrum) · 이번 턴 받은 피해만큼 생명을 얻고 → 내 생물 하나가 그만큼 피해를 받는다
- 충성도로 맞아 가며 격투 (플레인즈워커, Garruk Relentless) · 생물에게 피해 3을 주고 → 그 생물의 공격력만큼 이 카드가 피해를 받는다
- 안 막힌 피해를 회복으로 바꿈 (유물, Delif's Cone) · 희생하면 이번 턴 고른 생물이 막히지 않았을 때 → 전투 피해 대신 그 공격력만큼 생명을 얻을 수 있다
- 스스로 찔러 되돌림 능력을 켬 (유물 생물, Stuffy Doll) · 눕히면 → 자신에게 피해 1을 준다. 받은 피해를 정해 둔 사람에게 돌리는 능력과 맞물려 매 턴 1씩 때린다
- 전장의 동족 수만큼 상대도 나도 (생물, Sparksmith) · 눕히면 → 전장의 고블린 수만큼 생물에 피해를 주고 나도 그만큼 받는다. 많을수록 세지만 나도 위험하다
- 여럿과 한꺼번에 격투 (생물, Living Inferno·Karplusan Yeti·Gargantuan Gorilla·Tahngarth, Talruum Hero) · 눕히면 → 제 공격력만큼 피해를 주고(나눠 줄 수도 있다) 맞은 생물들도 제 공격력만큼 되때린다
- 낸 만큼 반은 상대, 반은 나 (생물, Banshee) · 자원을 정해 내면 → 그 절반(내림)은 대상에, 절반(올림)은 나에게 피해가 간다
- 때린 만큼 상대에게 카드를 줌 (생물, Nin, the Pain Artist) · 자원을 낸 만큼 생물에 피해를 주고 → 그 주인이 같은 수의 카드를 뽑는다. 내 생물을 때려 내가 뽑기도 한다
- 크게 때리고 다른 상대는 회복 (주문, Fiery Justice) · 피해 5를 마음대로 나누는 대신 → 상대 하나가 생명 5를 얻는다. 여럿이 하는 판에서는 동맹에게 준다
- 준 피해의 절반을 나도 받음 (주문, Eternal Flame) · 내 산의 수만큼 상대를 때리고 → 그 절반을 올림해 내가 받는다
- 이번 턴 모두의 피해가 회복이 됨 (주문, Stir the Pride) · 턴 끝까지 내 생물이 피해를 줄 때마다 → 그만큼 생명을 얻는다
- 때린 생물이 영구히 강해짐 (생물, Chaos Balor) · 한 사람의 생물 모두에 피해 2를 주고 → 살아남은 생물은 공격력이 영구히 2 오른다

## 10. 정해진 일이 일어날 때마다 자동으로 터진다

검색어: 자동 피해, 반복 피해, 주문 반응, 버리기 반응, 드로우 반응, 표식

- 혼돈마다 터지는 피해 (판 카드, Tarnation·Astral Arena·Kilnspire District·Kharasha Foothills) · 놀이판에서 "혼돈"이 일어나면 → 정해진 피해가 나간다. 자원을 내거나 생물을 희생한 만큼 피해를 키우는 판도 있다
- 낮밤이 바뀔 때마다 피해 (생물, Brimstone Vandal) · 낮이 밤이 되거나 밤이 낮이 되면 → 모든 상대에게 피해를 준다
- 눕기만 해도 피해 (장비, Hawkeye's Bow) · 붙은 생물이 누울 때마다 → 상대 모두에게 피해를 준다. 공격이 아닌 이유로 눕혀도 된다
- 공격하면 자원이 나옴 (생물, Fangorn, Tree Shepherd) · 내 나무 정령들이 공격하면 → 공격자 수의 두 배만큼 자원을 얻는다
- 물건이 들어올 때 수만큼 피해 (생물, Ingenious Artillerist) · 내 유물이 한꺼번에 들어오면 → 들어온 수만큼 상대 모두에게 피해를 준다
- 다른 카드의 능력을 쓸 때마다 덤 피해 (생물, Keral Keep Disciples·Sarkhan's Whelp) · 특정 인물의 플레인즈워커(생명처럼 쓰는 충성도를 가진 조력자 카드) 능력을 쓰면 → 피해를 준다
- 가장 센 공격자만큼 대지를 다시 세움 (생물, Shriekwood Devourer) · 공격하면 → 공격자 중 가장 높은 공격력만큼 대지를 다시 세운다. 전투 전에 자원을 다 쓰고도 뒤에 또 쓴다
- 유물 수만큼 생명을 깎음 (판 카드, City of the Daleks) · 공격하면 → 내 유물 수만큼 상대 하나가 생명을 잃는다
- 정해진 주문을 쓸 때마다 피해 (생물·지속, Soul of Magma·Molten Nursery·Furious Assault·Gev, Scaled Scorch) · 정해진 종류, 색, 종족의 주문을 쓰면 → 피해를 준다. 싼 것을 많이 쓰는 쪽이 유리하다
- 쓴 생물의 크기에 따라 다른 폭격 (지속, Sarkhan's Unsealing) · 공격력 4~6인 생물 주문을 쓰면 한 대상에, 7 이상이면 → 상대 본체와 그 생물 모두에 피해를 준다
- 추가 비용을 낸 횟수만큼 피해 (지속, Rumbling Aftershocks) · 추가 비용을 더 내고 쓴 주문이면 → 추가로 낸 횟수만큼 피해를 준다. 같은 추가 비용을 여러 번 내는 카드가 폭발한다
- 주문의 색 수만큼 피해 (지속·생물, Mana Cannons·Pyroconvergence·Crystal, Inhuman Princess) · 주문을 쓰면 → 그 주문이 가진 색의 수만큼 피해를 준다. 둘 이상의 색을 가진 것만 세는 판본도 있다
- 생물 아닌 주문마다 상대 전원 피해 (생물, Black Waltz No. 3·Coruscation Mage·Gandalf, Goblins' Bane·Fiery Inscription) · 생물이 아닌 주문, 또는 순간·집중 마법을 쓰면 → 모든 상대에게 작은 피해를 준다. 싼 주문을 이어 쓰는 덱의 마무리 수단이다
- 손 밖에서 쓴 주문에만 반응 (생물, Nico Minoru, Runaway) · 버린 더미나 덱 위처럼 손이 아닌 곳에서 주문을 쓰면 → 상대 전원에게 피해를 준다
- 내 편을 겨누면 일회용 발사대가 됨 (생물, Iron Fist, Living Weapon) · 내 생물을 대상으로 주문을 쓰면 → 그 턴 동안 눕혀서 제 공격력만큼 다른 대상을 때리는 능력을 얻는다
- 남의 생물을 겨누면 활을 쏨 (생물, Legolas, Master Archer) · 내 것이 아닌 생물을 대상으로 주문을 쓰면 → 이 생물의 공격력만큼 생물 하나에 피해를 준다
- 주문마다 자원 하나 내면 피해 (지속·생물, Leyline of Lightning·Embersmith) · 주문을 쓸 때 자원 하나를 더 내면 → 피해 1을 준다. 남는 자원이 조금씩 피해로 바뀐다
- 상대 턴의 첫 주문에만 반응 (생물, Dreamstalker Manticore·Mischievous Chimera) · 상대 턴마다 처음 주문을 쓰면 → 피해를 준다. 상대 턴에 하나씩 쓰도록 자원을 남긴다
- 한 턴의 두 번째 행동에서 터짐 (생물·지속, Pyromancer's Assault·Irencrag Pyromancer·Iron-Fist Pulverizer) · 한 턴에 두 번째로 주문을 쓰거나 카드를 뽑으면 → 피해를 준다. 하나로 끝내지 않고 둘을 채우게 된다
- 버릴 때마다 피해 (생물·지속, Glint-Horn Buccaneer·Feast of Sanity·Magmakin Artillerist·Drannith Stinger) · 내가 카드를 버리거나 갈아 버리면 → 상대에게 장당 피해를 준다. 손해여야 할 버리기가 공격이 된다
- 덱을 들여다볼 때마다 피해 (생물·지속, Val, Marooned Surveyor·Knowledge and Power·Whispering Snitch) · 덱 위를 살피거나 찾거나 조사하면 → 상대에게 피해를 준다. 턴마다 첫 번만 세거나 자원을 요구하는 판본도 있다
- 뽑을 때마다 피해 (생물, Niv-Mizzet, Parun·Human Torch, Johnny Storm) · 카드를 뽑을 때마다 → 피해 1을 준다. 드로우 덱 전체가 곧 공격이 된다
- 한 턴에 자원 넷을 쓴 순간 (생물, Roughshod Duo·Teapot Slinger) · 그 턴에 쓴 자원 합이 네 번째에 이르면 → 상대에게 피해를 주거나 생물을 강화한다. 그 턴에 무엇을 썼는지는 상관없다
- 회복하거나 에너지를 얻을 때 피해 (지속, Searing Meditation·Aether Revolt) · 생명을 얻을 때 자원을 내면, 또는 에너지를 얻으면 → 피해를 준다. 에너지는 얻은 만큼이다
- 희생할 때마다 피해 (생물·지속, Havoc Jester·Furnace Celebration·Biotech Specialist) · 내 카드를 희생하면 → 피해를 준다. 희생으로 얻는 이득에 하나가 더 붙는다
- 누울 때마다 작은 피해 (생물, Goblin Medics·Spireside Infiltrator) · 이 생물이 누우면 → 대상이나 상대 모두에게 피해 1을 준다. 공격 말고 다른 비용으로 눕혀도 된다
- 들어올 때와 공격할 때 두 번 터짐 (생물, Inferno Titan·Archon of Cruelty·Primeval Titan·Skysovereign, Consul Flagship) · 전장에 들어올 때, 그리고 공격할 때마다 → 피해, 희생, 대지 찾기 같은 효과가 난다. 바로 제거돼도 한 번은 남는다
- 들어오거나 뒤집히며 제 공격력만큼 피해 (생물, Pyrogoyf·Pyrotechnic Performer) · 정해진 생물이 들어오거나 뒷면에서 앞면으로 뒤집히면 → 그 공격력만큼 피해를 준다
- 남은 게임 내내 가는 포격 표식 (플레인즈워커, Chandra, Torch of Defiance·Koth, Fire of Resistance·Mila, Crafty Companion·Inzerva, Master of Insights) · 충성도를 크게 써서 표식을 얻으면 → 주문을 쓰거나 산, 생물, 유물이 들어오거나 상대가 뽑을 때마다 피해가 나간다
- 내 땅이나 생물이 대포가 됨 (플레인즈워커, Koth of the Hammer·Arlinn Kord·Karn, Living Legacy) · 표식을 얻으면 → 내 산, 생물, 유물을 눕혀 피해를 줄 수 있다. 있던 것들이 모두 무기가 된다
- 다음 턴까지 주문마다 피해 (주문, Season of the Bold) · 점수 셋을 쓰는 선택지를 고르면 → 다음 내 턴 끝까지 주문을 쓸 때마다 생물에 피해 2를 준다
- 공격이 일으키는 효과가 두 번 (지속, Windcrag Siege) · 생물의 공격 때문에 터지는 내 효과가 → 한 번 더 터진다

## 11. 특정 행동을 하거나 가지고 있으면 대가가 따른다

검색어: 벌칙, 카운터, 반격, 저주, 단점

- 공격하거나 막으면 주인이 생명을 잃음 (부착, Nettling Curse·Parasitic Impetus) · 붙은 생물이 공격하거나 막을 때마다 → 그 생물의 주인이 생명을 잃는다. 상대 생물에 붙여 움직일 때마다 값을 치르게 한다
- 누울 때마다 주인이 다침 (부착, Insolence·Psychic Venom) · 붙은 생물이나 대지가 누우면 → 그 주인이 피해를 받는다. 공격이나 자원 뽑기가 벌칙이 된다
- 피해를 줄수록 제 살을 깎음 (부착, Visions of Brutality·Guilty Conscience) · 붙은 생물이 피해를 주면 → 그만큼 주인이 생명을 잃거나 그 생물 자신이 맞는다. 공격력이 높을수록 때리기 어렵다
- 턴의 첫 주문 뒤부터 벌칙 (부착, Curse of Shaken Faith) · 붙은 사람이 한 턴에 두 번째 주문부터 쓰거나 주문을 복사하면 → 그때마다 피해를 받는다
- 나를 때린 생물 중 하나를 바치게 함 (생물, Witch-king of Angmar) · 생물이 나에게 전투 피해를 주면 → 상대마다 이번 턴 나를 때린 생물 하나를 희생해야 한다. 여럿이면 약한 것을 내줄 수 있다
- 나를 노리면 피해 (지속, Leyline of Combustion) · 상대의 주문이나 능력이 나나 내 것을 대상으로 삼으면 → 그 상대가 피해를 받는다
- 대지를 더 놓을 때마다 피해 (지속, Fastbond) · 한 턴에 두 번째 대지부터 놓을 때마다 → 내가 피해 1을 받는다
- 주인이 악마를 안 가졌으면 벌 (생물, Takenuma Bleeder) · 공격하거나 막을 때 악마가 없으면 → 내가 생명을 잃는다
- 겨누거나 싸우면 전원 피해 (생물, Giggling Skitterspike) · 공격하거나 막거나 주문의 대상이 되면 → 제 공격력만큼 모든 상대에게 피해를 준다. 제거 주문을 써도 맞는다
- 이득이지만 상대도 받음 (생물, Goblin Guide·Harbor Guardian) · 공격할 때마다 → 상대가 카드를 뽑거나 덱 맨 위가 대지면 손에 넣는다. 싸고 강한 공격수의 대가다
- 대지가 가장 많은 사람이 둘을 바침 (생물, Tectonic Hellion) · 공격하면 → 대지를 가장 많이 가진 사람이 둘을 희생한다. 동률이면 모두다
- 공격하면 상대 생물이 모두 섬 (생물, Jangling Automaton) · 공격하면 → 공격받는 쪽의 생물이 모두 다시 선다. 막을 사람을 늘려 주는 단점이다
- 눕힐 때마다 나도 다치는 대지 (대지, City of Brass·Sorrow's Path) · 이 대지를 눕히면 → 나나 내 생물까지 피해를 받는다. 좋은 자원의 대가다
- 겨누면 쏜 사람이 피해 (생물, Bonecrusher Giant·Retromancer) · 주문이나 능력의 대상이 되면 → 그것을 쓴 사람이 피해를 받는다. 내가 내 것을 겨눠도 맞는다
- 약한 상대와 붙으면 스스로 죽음 (생물, Arrogant Bloodlord) · 공격력 1 이하인 생물과 맞붙으면 → 전투 뒤 자신이 파괴된다. 상대의 가장 약한 토큰이 최고의 방패가 된다
- 맞붙으면 상대가 이로워지는 단점 (생물, Witherscale Wurm·Flailing Drake·Goblin Elite Infantry) · 맞붙으면 → 상대 생물이 강해지거나 이 생물이 약해진다. 싼 값에 큰 몸을 받은 대가다
- 막으면 내가 다침 (생물, Horde Ambusher) · 막으면 → 내가 피해 1을 받는다. 공격에 쓰라는 신호다
- 맞히면 상대에게 나쁜 약속을 심음 (생물, Valiant Batrider) · 본체를 맞히면 → 상대가 다음에 생물 아닌 주문을 쓸 때 자원 하나를 내지 않으면 내가 카드를 뽑게 된다. 한 번 쓰면 사라진다
- 때릴 때마다 내 것을 바쳐야 함 (생물, Drinker of Sorrow·Ruinous Minotaur·Emberwilde Caliph·Flesh Reaver) · 전투 피해를 주면 → 내 카드나 대지를 희생하거나, 준 만큼 내가 생명을 잃는다. 빨리 끝내야 이득이다
- 맞은 만큼 내 판이 무너짐 (생물, Phyrexian Negator·Phyrexian Totem·Volatile Rig) · 받은 피해 수만큼 → 내 카드를 희생한다. 동전에 지면 자신이 사라지는 판본도 있다. 아주 센 몸의 대가라 상대는 작은 피해로 노린다
- 맞으면 상대가 회복 (생물, Grollub) · 받은 피해만큼 → 상대들이 생명을 얻는다
- 나부터 대지 넷을 부수고 상대도 (주문, Burning of Xinye) · 내가 내 대지 넷을 파괴하면 → 상대도 자기 대지 넷을 파괴하고 모든 생물이 피해 4를 받는다
- 이 카드를 때린 생물은 죽음 (플레인즈워커, Vraska the Unseen) · 능력을 쓰면 다음 내 턴까지 → 이 조력자에게 전투 피해를 준 생물이 파괴된다
- 상대에게 영원히 남는 벌칙 표식 (플레인즈워커, Chandra, Awakened Inferno·Chandra, Fire of Kaladesh·Garruk, Apex Predator) · 능력을 쓰면 상대가 카드가 아닌 표식을 받아 → 남은 게임 내내 턴마다 피해를 받거나, 그를 치는 생물이 크게 강해진다. 쌓일수록 매 턴 피해가 는다
- 강해지거나 쏘려면 나도 다침 (생물, Firedrinker Satyr·Brothers of Fire) · 자원을 내어 강해지거나 피해를 주면 → 그때마다 나도 피해 1을 받는다
- 누구나 부술 수 있는 벽 (생물, Wall of Vipers·Vintara Elephant) · 자원 셋을 내면 상대도 → 이 벽과 막힌 공격자를 함께 파괴하거나, 이 생물의 장점을 끌 수 있다
- 턴당 횟수가 내 땅 수로 묶임 (부착물, Withering Wisps) · 자원 하나로 모두에게 피해 1을 주되 → 한 턴에 눈 덮인 늪 수만큼만 쓸 수 있다
- 세게 때리고 나도 다침 (주문, Orcish Cannonade·Sarkhan's Rage·Redcap Melee·Flame Rift) · 값에 비해 큰 피해를 주는 대신 → 나도 피해를 받거나, 용이 없으면, 또는 맞은 것이 빨간색이 아니면 대지를 희생하는 벌을 받는다
- 나를 공격한 사람만 맞음 (주문, Fire and Brimstone·Suffocation) · 이번 턴 공격한 사람, 또는 나를 빨간 주문으로 때린 사람에게 → 피해 4를 준다. 나도 같이 다치는 판본이 있다
- 상대가 공격자 중 하나를 고름 (주문, Blessed Alliance) · 상대가 → 자기 공격자 하나를 희생한다. 혼자 공격한 큰 생물에게 확실하다
- 강해지지만 맞은 만큼 바쳐야 함 (생물, Subversive Acolyte) · 모습을 바꾸면 크게 강해지지만 → 이후 받은 피해 수만큼 내 카드를 희생한다

## 12. 무언가를 바치거나 더 내면 효과를 얻는다

검색어: 희생, 버리기, 추가 비용, 에너지, 충성도, 생물 던지기

- 공격할 때 무언가를 바치면 강화 (장비, Slab Hammer·Spiked Ripsaw·Saw·Throwing Knife) · 붙은 생물이 공격할 때 대지를 손에 되돌리거나, 숲이나 다른 카드, 이 장비를 희생하면 → 강화, 드로우, 피해 중 정해진 것을 얻는다. 대지를 되돌리면 다음에 다시 놓을 거리가 된다
- 공격할 때 버리거나 희생하면 보상 (생물, Contract Hero·Automated Warfare System·Null Group Biological Assets·Riddle Gate Gargoyle) · 공격할 때 카드, 유물, 생물, 자원 중 하나를 내면 → 강화, 드로우, 회복 능력 중 정해진 것을 얻는다. 내지 않아도 된다
- 음식을 바친 수만큼 공격자를 키움 (지속, Campsite Cuisine) · 공격할 때 음식 토큰을 원하는 만큼 희생하면 → 그 수만큼의 공격자가 크게 강해지고 파괴되지 않는다
- 안 막히면 몸을 바쳐 큰 효과 (생물, Mindstab Thrull·Goblin Grenadiers·Thalakos Deceiver) · 막히지 않았을 때 희생하면 → 손패 셋 버리기, 생물과 대지 동시 파괴, 생물 빼앗기 중 하나를 한다. 작은 생물을 그냥 보내 주기 어렵게 만든다
- 공격하며 쌓은 에너지로 분할 포격 (생물, Blaster Hulk) · 공격하면 에너지 둘을 얻고 여덟을 내면 → 피해 8을 여덟 대상까지 나눠 준다
- 공격할 때 자원을 내면 덤 (생물, Icewrought Sentry·Eddytrail Hawk·Flameblast Dragon·Elenda and Azor) · 공격할 때 자원이나 에너지를 내면 → 눕히기, 비행, 강화가 되고, 낸 만큼 피해나 드로우가 커지는 판본도 있다. 전투 전에 자원을 남겨 둔다
- 여덟을 내고 여덟을 봉쇄 (생물, Lorthos, the Tidemaker) · 공격할 때 자원 여덟을 내면 → 카드 여덟까지 눕히고 다음 턴에도 못 서게 한다
- 공격할 때 음식이나 벌레를 바침 (생물, Provisions Merchant·The Goose Mother·Celestine Cave Witch) · 공격할 때 정해진 토큰을 희생하면 → 전원 강화, 드로우, 상대에게 저주 걸기 중 하나를 한다
- 바친 생물의 공격력만큼 뽑고 방어력만큼 잃음 (생물, Greven, Predator Captain) · 공격할 때 다른 생물을 희생하면 → 그 공격력만큼 카드를 뽑고 방어력만큼 생명을 잃는다. 공격력만 높고 약한 생물이 최고의 제물이다
- 공격할 때 동료를 바쳐 강화나 파괴 (생물, Ragefire Hellkite·Terror Ballista·Sephiroth, Fabled SOLDIER·Kill-Zone Acrobat) · 공격할 때 다른 생물을 희생하면 → 두 번 때리기, 비행, 상대 생물 파괴, 바친 수만큼 드로우 중 정해진 것을 얻는다
- 공격 안 가는 동료를 눕혀 힘을 보탬 (생물, Myr Battlesphere·Orphans of the Wheat·Minas Tirith Garrison·Caparocti Sunborn) · 공격할 때 서 있는 동료를 원하는 만큼 눕히면 → 그 수만큼 피해, 강화, 드로우를 얻는다. 갓 나와 공격 못 하는 생물도 일한다
- 돈을 안 내면 상대가 유리해짐 (생물, Spitting Slug) · 맞붙을 때 자원을 내면 내가 먼저 때리고 → 안 내면 상대가 먼저 때린다. 자원을 남겨 두어야 한다
- 맞힌 뒤 묘지를 갈아 폭격 (생물, Incinerator of the Guilty) · 본체를 맞히고 버린 더미의 카드를 비용 합계만큼 치우면 → 그 수만큼 상대 생물 모두에게 피해를 준다
- 맞힌 뒤 손의 생물을 버려 파괴 (생물, Dokuchi Silencer) · 본체를 맞히고 생물 카드를 버리면 → 그 상대의 생물 하나를 파괴한다
- 맞힌 뒤 돈 내고 색 하나를 부름 (생물, Crosis, the Purger·Dromar, the Banisher·Treva, the Renewer·Darigaaz, the Igniter) · 본체를 맞히고 자원을 내어 색을 부르면 → 그 색 카드를 모두 버리게 하거나, 그 색 생물을 모두 손으로 돌리거나, 그 색 수만큼 피해나 회복을 준다. 상대 색을 읽어 고른다
- 태운 자를 바쳐 뽑고 대지를 놓음 (탈짐승, The Gitrog, Ravenous Ride) · 본체를 맞히고 이번 턴 올라탄 생물을 희생하면 → 그 공격력만큼 뽑고 그 수까지 대지를 놓는다
- 맞힌 뒤 자신을 바쳐 빼앗거나 버리게 함 (생물, Riptide Entrancer·Haunted Cadaver·Blind Zealot·Impaler Shrike) · 본체를 맞혔을 때 희생하면 → 상대 생물을 가져오거나 파괴하거나, 세 장을 버리게 하거나, 세 장을 뽑는다. 계속 때릴지 지금 바꿀지 고른다
- 버린 대지 두 배로 피해 (생물, Borborygmos and Fblthp) · 들어오거나 공격하면 뽑은 뒤 대지를 원하는 만큼 버려 → 버린 수의 두 배 피해를 준다. 쓸모없는 대지가 탄환이 된다
- 손 전부를 걸고 진영에 따라 다른 효과 (생물, Ambergris, Citadel Agent) · 공격할 때 손을 버리고 새로 뽑으면 → 앞서 고른 진영에 따라 이번 턴 버린 수만큼 상대 전원 피해, 상대 생물 약화, 내 생물 강화가 된다
- 공격과 막음이 모두 있을 때 빠르게 씀 (주문, Fated Clash·Scarring Memories) · 누가 공격하고 누가 막는 중이거나 내 전설 생물이 공격 중이면 → 원래 느린 주문을 그 순간에 쓸 수 있다
- 충성도를 올리며 작은 효과 (플레인즈워커, Saheeli Rai·Chandra Ablaze·Arlinn Kord) · 충성도(이 카드의 생명이자 자원)를 1 올리면서 → 작은 피해나 전원 강화를 한다. 버린 카드의 색에 따라 피해가 나오는 판본도 있다
- 동족을 바쳐 충성도를 올리며 피해 (플레인즈워커, Sorin, Imperious Bloodlord·Minsc & Boo, Timeless Heroes) · 흡혈귀나 다른 생물을 희생하면 → 정해진 만큼, 또는 그 공격력만큼 피해를 준다. 햄스터를 바치면 카드도 뽑는다
- 내 생물의 힘으로 때림 (플레인즈워커·주문, Vivien, Arkbow Ranger·Huatli, Dinosaur Knight·Garruk, Savage Herald·Sarkhan the Mad) · 내 생물 하나를 골라 → 그 공격력만큼 상대 생물에게 피해를 준다. 이 생물은 되맞지 않는다. 용 전부가 본체를 쏘는 판본도 있다
- 낼 충성도를 정하는 피해 (플레인즈워커, Chandra Nalaar·Jeska, Thrice Reborn·Chandra, Flamecaller) · 원하는 만큼 충성도를 내면 → 그 수만큼 한 생물, 여러 대상, 생물 전부에 피해를 준다. 많이 내면 이 카드가 사라진다
- 몸을 깎아 능력을 고름 (생물, Urza's Avenger) · 비용 없이 1/1씩 작아지며 → 비행, 먼저 때리기 등에서 하나를 얻는다. 여러 번 쓰면 몸이 버티지 못한다
- 무엇이든 바쳐 1씩 쏘는 대포 (지속·생물, Makeshift Munitions·Magmaw·Blazing Hellhound·Reckless Assault) · 자원 하나와 생물, 유물, 또는 생명을 바칠 때마다 → 피해 1을 준다. 죽을 생물을 미리 탄환으로 쓴다
- 자신을 던져 제 공격력만큼 피해 (생물, Voldaren Thrillseeker·Stadium Headliner) · 자원 하나와 이 생물을 희생하면 → 제 공격력이나 내 생물 수만큼 피해를 준다. 죽기 직전에 쓴다
- 제 공격력만큼 쏘는 포수 (생물, Spikeshot Elder) · 자원을 내면 → 제 공격력만큼 피해를 준다. 장비를 들리면 포가 커진다
- 손에 든 색 카드를 보여 준 만큼 피해 (생물, Martyr of Ashes) · 이 생물을 희생하고 손의 빨간 카드를 보여 주면 → 그 수만큼 날지 않는 생물 모두가 피해를 받는다. 카드는 버리지 않지만 손이 들통난다
- 바친 것의 색에 따라 효과가 다름 (생물, Lyzolda, the Blood Witch) · 생물을 희생하면 → 빨간색이면 피해, 검은색이면 드로우. 두 색을 다 가진 생물이면 둘 다 받는다
- 손의 카드를 내지 않고 던져 씀 (생물·장비, Trumpeting Carnosaur·Mjölnir, Hammer of Thor·Team Avatar) · 자원을 내고 손에서 이 카드를 버리면 → 피해를 준다. 비싼 카드가 초반에도 쓸모를 갖는다
- 눕혀진 상태를 값으로 씀 (생물, Hateflayer) · 자원을 내고 누워 있던 자신을 다시 세우는 것을 비용으로 → 제 공격력만큼 피해를 준다. 공격하고 누운 뒤에 쏠 수 있다
- 손의 같은 색 카드를 보여 준 만큼 (생물, Cinder Seer) · 손의 빨간 카드를 원하는 만큼 보여 주면 → 그 수만큼 피해를 준다. 잃는 것은 정보뿐이다
- 동료를 눕혀 그 힘으로 쏨 (유물, Unerring Sling) · 서 있는 생물을 눕히면 → 그 공격력만큼 전투 중인 비행 생물에 피해를 준다. 희생하지 않고 힘만 빌린다
- 카드를 버려 막힘을 무시 (생물, Gurzigost) · 자원과 카드 한 장을 내면 → 막혔어도 본체를 때린다
- 남는 대지를 버려 피해 (지속, Molten Vortex·Magma Vein) · 자원 하나와 손의 대지 버리기, 또는 놓인 대지 희생으로 → 피해를 준다. 후반에 뽑힌 대지가 쓸모를 얻는다
- 바친 생물의 공격력만큼 피해 (생물, Brion Stoutarm·Bloodshot Cyclops·Barrage Tyrant·Bloodfire Infusion·Freyalise Supplicant) · 다른 생물을 희생하면 → 그 공격력(또는 그 절반)만큼 본체, 대상, 또는 모든 생물에 피해를 준다. 상대에게 빌린 생물을 바치면 이득이 크다
- 벽을 부수고 주인까지 (생물, Grotag Siege-Runner) · 희생하면 → 공격 못 하는 수비 전용 생물을 파괴하고 그 주인에게 피해를 준다
- 자신을 터뜨려 전체 피해 (생물, Bloodfire Colossus·Bloodfire Kavu·Heartfire Immolator) · 자원 하나와 희생으로 → 모든 생물, 모든 사람, 또는 한 생물에 피해를 준다. 언제 터질지 몰라 상대가 조심한다
- 생물이나 유물을 바쳐 쏘는 발사대 (유물·생물, Blasting Station·Barrage Ogre·Tar Pitcher·Embraal Gear-Smasher·Lucas, the Sharpshooter) · 눕히고 정해진 종류를 희생하면 → 피해를 준다. 맞은 생물을 도발까지 하는 판본도 있다
- 자신을 바쳐 공격자를 파괴 (생물·대지, Mine Bearer·Sandstone Deadfall·Skyshooter·Quicksand·Expendable Troops) · 눕히고 희생하면 → 공격 중이거나 비행 생물을 파괴하거나 약하게 한다. 서 있기만 해도 상대가 공격을 꺼린다
- 낸 자원의 색에 따라 효과가 바뀜 (주문, Firespout·Ribbons of Night) · 빨강을 냈으면 땅의 생물, 초록을 냈으면 비행 생물이 맞고 → 둘 다 냈으면 모두 맞는다. 특정 색을 섞어 내면 드로우가 붙는 판본도 있다
- 손의 생물을 보여 주고 그 힘만큼 때림 (주문, Monstrous Emergence·Close Encounter·Charge of the Forever-Beast) · 내 생물을 고르거나 손의 생물 카드를 공개하면 → 그 공격력만큼 피해를 준다. 아직 못 내는 거물도 쓸모가 있다
- 바친 생물 힘만큼 던지는 주문 (주문, Thud·Soulblast·Rite of Consumption·Final Strike·Pyrrhic Blast) · 생물을 희생하면(전부 바치는 판본도 있다) → 공격력 합만큼 피해를 준다. 막혀서 죽을 생물이나 빌린 생물을 던진다
- 눕힌 생물 수의 세 배 피해 (주문, Burn at the Stake) · 쓸 때 내 생물을 원하는 만큼 눕히면 → 그 수의 세 배만큼 피해를 준다. 작은 토큰이 많을수록 끝내기 쉽다
- 단계별로 값을 더 내는 마법 (주문, Fire Magic·Thunder Magic) · 추가로 0, 중간, 많은 자원 가운데 골라 내면 → 피해가 단계별로 커진다. 초반에도 후반에도 쓴다
- 조력자의 충성도를 화력으로 (주문, Compel Brutality) · 내 플레인즈워커를 골라 → 그 충성도만큼 상대 생물에 피해를 준다.

## 13. 조건이 되면 강해지거나 모습이 바뀐다

검색어: 조건부, 변신, 이번 턴에 한 일, 뒤처졌을 때, 특정 종족, 성장

- 맞히면 물건이 다른 모습으로 뒤집힘 (장비, Dowsing Dagger) · 상대 본체를 맞히면 → 장비가 뒷면의 다른 카드로 바뀐다
- 주인이 맞으면 변신 (생물, Starscream, Power Hungry) · 내가 전투 피해를 받으면 → 이 카드가 뒷면 모습으로 바뀐다
- 전투가 아닌 피해가 전투를 돕는다 (생물, Master of Barbs) · 상대가 전투 밖의 피해를 받으면 → 내 생물이 모두 그 턴 동안 강해진다. 먼저 작은 피해를 주고 공격한다
- 누군가 올라타 있어야 터지는 공격 (생물, Dracosaur Auxiliary·Unswerving Sloth·Gloryheath Lynx) · 다른 내 생물을 눕혀 태운 상태로 공격하면 → 피해, 파괴 면역과 전원 재기립, 대지 찾기 같은 효과가 난다. 한 명의 공격을 포기해 다른 하나를 키운다
- 센 동료가 있어야 강해짐 (생물, Courageous Goblin) · 공격력 4 이상인 생물을 가진 채 공격하면 → 강해지고 둘 이상으로만 막을 수 있게 된다
- 대지가 여덟 장이면 켜짐 (생물, Kyoshi Warrior Exemplars·Emeritus of Abundance) · 대지가 여덟 장 이상일 때 공격하면 → 전체 강화나 준비 상태가 생긴다. 오래 끈 판에서 진가를 낸다
- 변신하는 순간 피해 (생물, Huntmaster of the Fells) · 이 모습으로 뒤집힐 때마다 → 상대 본체와 그 생물 하나에 피해를 준다. 앞뒤를 여러 번 오가게 만들려 한다
- 두 마리의 특정 능력이 모여야 뒤집힘 (지속, Path of Mettle) · 먼저 때리기나 바로 공격하기 같은 정해진 능력을 가진 생물 둘 이상으로 공격하면 → 뒷면으로 변한다
- 주문을 쓰면 생물이 커짐 (생물·유물, Kodama of the South Tree·Rhonas's Monument·Ant-Man, Reformed Rogue) · 정해진 주문을 쓰면 → 내 생물 하나나 전체가 그 턴 동안 강해진다. 전투 전에 주문을 쓰게 된다
- 카드를 갈아 버리면 물건이 생물로 (지속, Reptilian Reflection) · 카드를 내고 버려 새 카드로 바꾸면 → 이 부착물이 턴 끝까지 5/4 공룡이 되어 바로 공격할 수 있다
- 한 턴 두 번째 드로우에 거대해짐 (생물, Moon Girl and Devil Dinosaur) · 그 턴 두 번째 카드를 뽑으면 → 기본 크기가 6/6이 되고 넘치는 피해를 준다
- 안 막히면 돈 내고 변신 (생물, Elusive Tormentor) · 막히지 않았을 때 자원을 내면 → 다른 모습으로 뒤집힌다
- 선두일 때 이득 (생물, Preacher of the Schism) · 생명이 가장 많거나 공동 1위일 때 공격하면 → 카드를 뽑고 생명 1을 잃는다
- 큰 동료나 유물이 있으면 더 세게 (생물, Picnic Ruiner·Ruby, Daring Tracker·Brazen Blademaster·Burning Sun Cavalry) · 공격력 4 이상인 생물, 공룡, 유물 둘 등 조건을 갖추고 공격하면 → 두 번 때리거나 강해진다
- 먹을 것을 마련한 턴에 더 강함 (생물, Motivated Pony) · 공격하면 공격자가 모두 강해지고, 이번 턴 음식 토큰이 들어왔으면 → 다시 서고 한 번 더 강해진다
- 상대가 특정 종족을 안 가졌을 때 벌 (생물, Thornbow Archer) · 공격하면 → 엘프가 없는 상대만 생명을 잃는다
- 이번 턴 한 일이 있어야 보상 (생물·탈것, Iron Man, Master of Machines·Waterspout Warden·Adrestia) · 이번 턴에 유물이나 생물이 들어왔거나 암살자가 탈것을 몰았으면 → 공격할 때 드로우나 비행을 얻는다. 전투 전에 먼저 카드를 낸다
- 뒤처졌을 때만 대지를 꺼냄 (생물, Aerial Surveyor) · 공격받는 상대가 나보다 대지가 많으면 → 덱에서 기본 대지를 꺼내 놓는다
- 상대에게 무엇이 없으면 켜지는 공격 (생물, Fear of the Dark·Siege Dragon·Reaper of Night) · 상대에게 특정 종족이나 벽이 없거나 손패가 두 장 이하면 → 공격할 때 강한 능력이나 피해가 생긴다
- 상대에게 무엇이 있어야 손해가 없음 (생물, Spectral Force) · 공격할 때 상대에게 검은색 카드가 없으면 → 다음 턴에 다시 서지 못한다. 상대에 따라 값이 달라진다
- 중독된 상대에게 강함 (생물, Septic Rats) · 공격받는 상대에게 독 표식이 있으면 → 강해진다
- 이미 가진 능력을 한 단계 올림 (생물, Momentum Rumbler) · 먼저 때리는 능력을 가진 채 공격하면 → 두 번 때리는 능력으로 바뀐다. 첫 단계는 다른 것으로 채워야 한다
- 자원을 다 써야 강해짐 (생물, Keldon Berserker) · 서 있는 대지가 하나도 없을 때 공격하면 → 공격력이 크게 오른다. 전투 전에 다 쓰게 되어 끼어들 여력이 없어진다
- 특정 인물 카드가 있으면 켜짐 (생물, Karplusan Hound·Ral's Staticaster·Historian of Zhalfir) · 정해진 이름의 플레인즈워커를 가진 채 공격하면 → 피해, 손패 수만큼의 공격력, 드로우를 얻는다
- 동족이 셋이면 자기도 그 종족이 됨 (생물, Nogi, Draco-Zealot) · 용이 셋 이상일 때 공격하면 → 턴 끝까지 이 생물도 비행하는 5/5 용이 된다
- 선도권을 쥐면 방어력 두 배 (생물, Rasaad yn Bashir) · 던전을 나아가게 하는 "선도권"을 가진 채 공격하면 → 내 생물 모두의 방어력이 두 배가 된다
- 칠 때마다 영구히 세지는 피해 (생물, Bellowsbreath Ogre) · 공격하면 이 카드에 적힌 "강도"만큼 피해를 주고 → 강도가 영구히 1 오른다. 손이나 덱으로 돌아가도 남는다
- 동료의 능력을 따라 얻음 (생물, Thunderous Orator) · 공격하면 → 내 생물 중 누군가가 가진 비행, 먼저 때리기, 회복 같은 능력을 하나씩 모두 따라 얻는다
- 태운 자가 영구 능력을 얻음 (탈것, Smogbelcher Chariot·Leisure Bicycle) · 탈것이 공격하면 → 이번 턴 이것을 몬 생물 하나가 능력을 영구히 얻거나 탐험을 한다. 누구를 태울지가 중요해진다
- 공격한 턴의 다음 주문이 특별해짐 (생물·탈것, Smoldering Stagecoach·Flockchaser Phantom·Don & Raph, Hard Science·TARDIS) · 공격하면 이번 턴의 다음 주문에 → 더 싼 카드를 공짜로 잇달아 쓰거나, 생물을 눕혀 값을 내거나, 유물 수만큼 싸지는 능력이 붙는다. 전투를 먼저 하고 큰 주문을 쓴다
- 이미 다친 상대와 맞붙으면 세짐 (생물, Giant Shark) · 이번 턴 피해를 받은 생물과 맞붙으면 → 강해지고 넘치는 피해를 준다. 피 냄새를 맡는 연출이 규칙이 된다
- 천적과 맞붙을 때만 강함 (생물, Amphibious Kavu·Dwarven Soldier·Serra Inquisitors·Abomination) · 정해진 색이나 종족과 맞붙으면 → 강해지거나 상대를 파괴한다
- 맞붙으면 공격과 방어가 엇갈려 변함 (생물, Raging Gorilla·Brushwagg·Jukai Trainee) · 맞붙으면 → 공격력이 오르고 방어력이 내리거나 그 반대가 된다
- 맞힌 턴에는 모든 주문에 덤이 붙음 (생물, Yidris, Maelstrom Wielder) · 본체를 맞히면 → 이번 턴 손에서 쓰는 주문마다 더 싼 카드가 공짜로 따라 나온다. 주문을 모두 전투 뒤로 미룬다
- 맞히면 변신 (생물, Blitzwing, Cruel Tormentor·Slicer, Hired Muscle·Optimus Prime, Hero) · 본체를 맞히면 → 다른 모습으로 뒤집힌다
- 이번 턴 상대를 건드렸다면 보상 (생물, Servant of the Stinger) · 이번 턴 상대나 상대 것을 대상으로 삼은 적이 있으면 맞혔을 때 희생해 → 덱에서 아무 카드나 찾아온다
- 천적에게만 치명적 (생물, Vampire Slayer·Dinosaur Hunter·East-Mark Cavalier·Spider-Slayer, Hatred Honed) · 정해진 종족의 생물에게 피해를 주면 → 양과 상관없이 파괴한다
- 손이 일곱 장이면 회복 (생물, Kiyomaro, First to Stand) · 피해를 줬을 때 손이 일곱 장 이상이면 → 생명 7을 얻는다
- 손이 비었을 때만 피해 (생물, Bloodhall Priest) · 들어오거나 공격할 때 손이 비었으면 → 피해 2를 준다
- 조력자가 생물이 되어 직접 싸움 (플레인즈워커, Arlinn, the Pack's Hope) · 충성도 변화 없이 → 턴 끝까지 5/5 늑대인간 생물이 되어 공격한다. 상대 턴에는 다시 생물이 아니다
- 큰 생물만 도와주는 능력 (생물, Mosstodon) · 자원 하나로 → 공격력 5 이상인 생물에게만 넘치는 피해를 주게 한다
- 땅이 돈을 받고 한 턴 생물이 됨 (대지, Treetop Village) · 자원을 내면 → 턴 끝까지 3/3 생물이 되어 싸우고, 여전히 대지라서 상대 턴에는 생물 제거를 피한다
- 한 능력을 버리고 다른 것을 얻음 (생물, Canopy Dragon) · 자원을 내면 → 날게 되는 대신 넘치는 피해를 잃는다. 상대 수비에 맞춰 바꾼다
- 손을 버리고 작은 생물 무리를 강하게 (생물, Subira, Tulzidi Caravanner) · 손을 전부 버리면 → 이번 턴 공격력 2 이하인 내 생물이 맞힐 때마다 카드를 뽑는다
- 속도를 최고로 못 올린 사람만 맞음 (지속, Outpace Oblivion) · 희생하면 → 아직 "최고 속도"에 이르지 못한 플레이어마다 피해 2를 받는다. 나도 준비돼 있어야 한다
- 장비가 스스로 생물이 됨 (장비, Iron Man Armor) · 자원 둘로 → 턴 끝까지 내 유물 수만큼 큰 비행 생물이 된다
- 막히지 않은 생물만 바꿈 (생물, Inkfathom Witch) · 자원을 내면 → 막히지 않은 생물이 모두 턴 끝까지 4/1이 된다. 작은 생물 떼가 갑자기 네 배로 때린다
- 특정 종족이면 양과 상관없이 파괴 (유물, Silver Bolt) · 희생하면 피해 3을 주고 → 맞은 것이 늑대인간이면 그대로 파괴한다
- 부착물 수만큼 큰 땅 생물 (생물, Destiny Spinner) · 자원을 내면 → 내 대지가 부착물 수만큼 큰 생물이 되어 바로 공격한다
- 혼자 공격하는 생물만 도움 (생물, Viper, Cruel Conspirator) · 자원 하나로 → 홀로 공격하는 생물에게 죽이는 손길, 회복, 강화를 준다
- 나보다 생명이 많은 상대만 쏨 (생물, Keeper of the Flame) · 쓸 때 나보다 생명이 많은 상대에게만 → 피해 2를 준다. 앞서면 쓸 수 없다
- 정확히 스물이 되는 순간 폭발 (생물, Inferno of the Star Mounts) · 자원 하나마다 공격력이 1 오르다가 이 방법으로 20이 되면 → 피해 20을 준다. 자원을 모으는 뚜렷한 목표가 된다
- 쌓은 에너지로 약한 것과 센 것을 고름 (생물, Aethertorch Renegade·Consulate Turret·Synth Eradicator) · 에너지 둘이면 작은 피해, 여덟이면 큰 피해를 → 준다. 지금 쓸지 모을지 고른다
- 공격 중인 뒷면 생물을 공짜로 뒤집음 (생물, Kaust, Eyes of the Glade) · 눕히면 → 공격 중인 뒷면 생물의 정체를 드러낸다. 막을지 정한 뒤 크기가 바뀐다
- 생물이 스스로 장비가 됨 (생물, Domesticated Watercourse) · 자원을 내면 → 턴 끝까지 장비가 되어 다른 생물에 붙는다
- 조건이 맞으면 주인도 맞음 (주문, Draconic Roar·Kami's Flare·Misthios's Fury·Burn the Impure·Starfall) · 생물에 피해를 줄 때 용, 장비, 손본 생물을 가졌거나 맞은 생물이 정해진 종류면 → 그 주인도 피해를 받는다
- 뒤진 동안 손으로 돌아오는 피해 (주문, Pulse of the Forge) · 피해 4를 준 뒤 그 상대의 생명이 여전히 나보다 많으면 → 손으로 돌아온다. 따라잡을 때까지 매번 다시 쓴다
- 쓸수록 같은 이름이 모두 세짐 (주문, Static Discharge) · 피해를 준 뒤 → 내가 가진 같은 이름의 카드 전부가 영구히 1씩 세진다. 같은 카드를 여러 장 넣는다
- 이번 게임 공격한 횟수만큼 큼 (생물, Rampaging Ursaguana) · 이 생물이 지금까지 공격한 횟수마다 → 2/2씩 커진다. 살아서 나갈수록 무섭다
- 피해를 주기 전까지 보호됨 (생물, Oyaminartok, Polar Werebear) · 아직 피해를 준 적이 없으면 → 상대가 대상으로 삼을 수 없다. 한 번 때리면 보호가 풀린다
- 들어올 때 먹이를 먹었으면 능력을 얻음 (생물, Hellkite Hatchling) · 들어올 때 다른 생물을 잡아먹었으면 → 날고 넘치는 피해를 준다

## 14. 지금 이득을 얻고 나중에 갚는다

검색어: 탈진, 다음 턴, 되돌아감, 희생, 일시적

- 공격하면 다음 턴에 못 일어남 (장비, Stitcher's Graft) · 붙은 생물이 공격하면 → 주인의 다음 턴에 다시 서지 못한다. 두 턴에 한 번만 때리게 된다
- 몰고 나간 탈것을 터뜨림 (생물, Goblin Crash Pilot) · 이 생물이 탈것을 몰면 → 탈것이 바로 공격할 수 있지만 턴 끝에 희생되고, 그 공격력만큼 피해를 준다. 탈것을 미사일로 쓴다
- 싸울 때마다 제물을 바침 (생물, Daemogoth Titan·Lesser Gargadon·Morkrut Necropod) · 공격하거나 막을 때마다 → 내 생물이나 대지를 하나 희생해야 한다. 싸게 큰 몸을 얻는 대신 싸울수록 터전이 준다
- 공격력을 얻고 방어력을 잃음 (생물, Flowstone Charger) · 공격하면 → 공격력이 오른 만큼 방어력이 떨어진다. 막히면 쉽게 죽는다
- 공격할 때마다 내 것을 손으로 거둠 (생물, Salvage Scuttler·Havengul Skaab) · 공격하면 → 내 유물이나 다른 생물 하나를 반드시 손으로 되돌린다. 들어올 때 이득을 주는 카드를 되쓴다
- 공격할 때마다 제 살림의 절반을 바침 (생물, Rakdos the Defiler·Thalia and The Gitrog Monster) · 공격하면 → 악마 아닌 내 카드 절반을 희생하거나, 생물이나 대지 하나를 바치고 카드를 뽑는다
- 얻은 카드를 턴 끝에 버려야 함 (생물, Arius, Flyby Trawler) · 공격하면 → 덱에서 무작위 카드 하나가 손에 오지만 턴 끝에 버린다. 그 턴에 못 쓰면 사라진다
- 밀어 준 동료가 전투 뒤 손으로 돌아감 (생물, Scrappy Bruiser·Ilharg, the Raze-Boar) · 공격하면 공격자 하나를 강화하거나 손의 생물을 공짜로 내보내지만 → 전투나 턴이 끝나면 손으로 돌아온다. 큰 생물을 매 턴 공짜로 던진다
- 공격할 때마다 제 생명 절반을 잃음 (생물, Ebonblade Reaper) · 공격하면 → 내 생명의 절반을 올림해 잃는다. 상대를 먼저 끝낼 자신이 있을 때만 쓴다
- 맞히면 자신이나 대지가 손으로 (생물, Alrund, God of the Cosmos·Wayward Guide-Beast) · 본체를 맞히면 → 이 생물이나 내 대지 하나가 손으로 돌아온다
- 들어올 때와 공격할 때 다른 것을 바침 (생물, Korvold, Fae-Cursed King) · 그때마다 → 내 다른 카드 하나를 꼭 희생해야 한다
- 잠깐 빌린 뒤 떨어뜨려 피해 (생물, Swooping Pteranodon) · 비행 공룡이 들어오면 상대 생물을 턴 끝까지 빌려 공격시키고 → 턴이 끝날 때 대지에 떨어진 것처럼 그 생물이 피해 3을 받는다
- 무리하면 다음 턴에 못 일어남 (생물, Glorybringer·Ahn-Crop Champion·Champion of Rhonas·Watchful Naga) · 공격할 때 "무리"를 고르면 피해, 전원 되세우기, 드로우, 손의 생물 공짜로 놓기 등을 얻는 대신 → 다음 턴에 다시 서지 못한다. 매 공격마다 지금이냐 다음이냐를 고른다
- 쏘고 나면 다음 턴 쉼 (생물, Arbalest Elite) · 전투 중인 생물에 피해 3을 주지만 → 다음 턴에 다시 서지 못한다
- 날아가 터지는 고블린 (생물, Dropkick Bomber) · 자원 하나로 → 다른 고블린이 날게 되지만 맞히면 희생된다
- 쏘면 자신이 상함 (생물, Psionic Entity·Reveka, Wizard Savant) · 눕혀 피해 2를 주고 → 자신이 피해 3을 받거나 다음 턴에 다시 서지 못한다
- 썼다가 손으로 돌아오고 하나를 버림 (주문, Hanabi Blast) · 피해를 준 뒤 손으로 돌아오고 → 손에서 무작위로 한 장 버린다. 이것이 버려질 수도 있어 계속 쓰려면 운이 필요하다
- 공격했으면 다음 턴에 못 일어남 (생물, Goblin Rock Sled) · 지난 내 턴에 공격했다면 → 다시 서는 단계에 서지 못한다

## 15. 다른 카드에 붙거나 크기를 바꿔 준다

검색어: 장비, 부착, 장착, 크기 변경, 동료 강화

- 장비를 한꺼번에 옮겨 입음 (부착, Super-Soldier Serum) · 붙은 생물이 공격하거나 막으면 → 내 장비를 몇 개든 그 생물에게 옮겨 붙인다. 장착 비용을 건너뛴다
- 싸우는 상대가 먼저 때리게 됨 (부착, Mammoth Harness) · 붙은 생물이 막거나 막히면 → 맞붙은 상대 생물이 먼저 피해를 주는 능력을 얻는다. 적에게 붙이는 약화다
- 때리면 손의 부착물을 공짜로 입힘 (장비, Holy Avenger) · 붙은 생물이 전투 피해를 주면 → 손에 있는 부착 카드를 비용 없이 그 생물에게 붙인다
- 맞으면 바로 죽는 장비 (장비, Hot Soup) · 붙은 생물이 피해를 조금이라도 받으면 → 파괴된다. 큰 이점을 가진 대신 유리처럼 깨진다
- 내 힘만큼 동료를 키움 (생물, Ashroot Animist) · 공격하면 → 다른 내 생물 하나가 이 생물의 공격력만큼 커지고 막혀도 넘치는 피해가 본체로 간다. 이 생물을 먼저 키우면 두 배로 이득이다
- 태우거나 몰면 탄 쪽이 강해짐 (생물, Reckless Velocitaur) · 이 생물이 내 주요 단계에 탈것이나 탈짐승에 오르면 → 그것이 강해지고 넘치는 피해를 준다
- 버린 수만큼 키우고 맞히면 드로우 (생물, Captain Howler, Sea Scourge) · 카드를 버리면 → 생물 하나가 버린 장수만큼 강해지고, 그 생물이 이번 턴 본체를 맞히면 한 장 뽑는다
- 무리해서 공격하면 장비가 날아와 붙음 (생물, Rohirrim Chargers·Resolute Survivors) · 생물을 "무리"시키면(다음 턴에 다시 서지 못하는 대신 이득을 받는 선택) → 덱에서 장비를 찾아 그 생물에 바로 붙이거나, 상대가 생명을 잃는다
- 공격하며 장비를 공짜로 끌어옴 (생물, Amy Rose·Shagrat, Loot Bearer·Raubahn, Bull of Ala Mhigo) · 공격하면 → 장비를 장착 비용 없이 옮겨 붙이고, 그 공격력이나 장비 수만큼 동료나 군대를 키운다
- 동료 크기를 나와 같게 (생물, Galion, Elvenking's Butler·Creepy Puppeteer) · 공격하면 → 고른 생물의 기본 크기가 이 생물과 같아지거나 정해진 4/3이 된다. 아주 작은 토큰에 쓸 때 이득이 크다
- 아무 생물이나 정해진 크기로 (생물, Voice of the Vermin·Gnottvold Hermit·Taranika, Akroan Veteran) · 공격하면 → 고른 생물의 기본 크기가 4/4나 5/5가 된다. 작은 토큰이 가장 크게 득을 본다
- 정확히 둘이 몰아야 보상 (탈것, Mighty Servant of Leuk-o) · 그 턴 처음 탈것에 탈 때 딱 두 생물로 몰았으면 → 맞힐 때 두 장 뽑는 능력을 얻는다
- 동족이 들어오면 장비가 자동으로 붙음 (생물·유물, Sokka and Suki·Kemba, Kha Enduring·Hammer of Nazahn) · 정해진 종족이나 장비가 들어오면 → 장착 비용 없이 붙는다
- 생물이자 장비·부착물인 카드 (생물, Komainu Battle Armor·Thassa's Emissary·Simian Sling·Acquisition Octopus) · 스스로 싸우거나 다른 생물에 붙거나 어느 쪽이든 → 공격하거나 맞혔을 때 같은 효과(드로우, 눕히기, 상대 생물 전부 도발 등)가 난다
- 아무 때나 장비를 옮김 (생물·지속, Leonin Shikari·Sigarda's Aid) · 있는 동안 → 장비를 끼우거나 장비, 부착물을 내는 일을 상대 턴이나 전투 중에도 할 수 있다. 막는 생물이 정해진 뒤 무장시킨다
- 다음 내 턴까지 둘을 지목해 맞히면 드로우 (플레인즈워커, Tamiyo, Field Researcher) · 생물 둘을 고르면 → 다음 내 턴까지 그것이 전투 피해를 줄 때마다 내가 뽑는다. 상대 생물을 골라도 된다
- 벽의 방어력을 공격력으로 바꾸고 공격 허용 (플레인즈워커, Teyo, Aegis Adept) · 고른 생물의 기본 공격력이 영구히 방어력과 같아지고 → 원래 공격 못 하던 벽도 공격할 수 있다
- 장비를 한꺼번에 내 몸에 (생물, Balan, Wandering Knight·Stonehewer Giant·Stoneforge Mystic) · 자원 둘로 내 장비를 모두 몸에 붙이거나 → 덱이나 손의 장비를 공짜로 놓고 붙인다. 비싼 장비일수록 이득이다
- 표를 모아 붙이는 스티커 능력 (스티커, Vampire Champion Fury·Unhinged Beast Hunt·Unique Charmed Pants) · 표를 정해진 만큼 내고 카드에 스티커를 붙이면 → 그 카드가 적힌 능력을 얻는다. 크기가 같은 상대 생물을 모두 눕히거나, 적힌 종류의 수만큼 공격력이 오르는 것도 있다
- 붙은 것이 많을수록 큼 (생물, Champion of the Flame·Myr Adapter·Militant Inquisitor) · 몸에 붙은(또는 내가 가진) 장비와 부착물 하나마다 → 강해진다. 하나에 몰아 입히는 대신 제거 한 번에 다 잃는다

## 16. 카드의 능력이나 성질을 망가뜨린다

검색어: 능력 상실, 색 변경, 종족 변경, 정지, 비행 제거

- 맞붙으면 능력을 잃음 (장비, Barrow-Blade) · 붙은 생물과 맞붙은 생물은 → 그 턴 동안 모든 능력을 잃는다
- 공격하면 상대를 겁쟁이로 만듦 (생물, Gornog, the Red Reaper) · 내 전사들이 공격하면 → 그 상대의 생물 하나가 "겁쟁이" 종족이 된다. 종족표를 바꿔 다른 효과의 대상이 되게 한다
- 상대 카드 둘을 다음 턴까지 정지 (생물, Archon of the Triumvirate) · 공격하면 → 상대의 대지 아닌 카드 둘이 내 다음 턴까지 공격도 막기도 능력도 못 쓴다
- 공격하며 상대 생물을 무력하게 (생물, Warkite Marauder·Azure Beastbinder·Fear of Falling) · 공격하면 → 상대 생물 하나가 능력을 모두 잃고 아주 작은 기본 크기가 된다. 다음 내 턴까지 이어지는 판본도 있다
- 맞붙은 상대의 부착물을 벗김 (생물, Treefolk Mystic) · 맞붙은 생물에 붙은 부착물이 → 모두 파괴된다
- 맞붙은 상대의 색이 바뀜 (생물, Aisling Leprechaun) · 맞붙은 생물은 → 초록색이 된다. 색을 따지는 다른 효과의 대상이 되거나 피하게 한다
- 맞붙은 상대의 선제공격을 없앰 (생물, Talruum Champion) · 맞붙은 생물은 → 그 턴 동안 먼저 때리는 능력을 잃는다
- 맞히면 상대 손의 카드를 저주함 (생물, Wagon Wrecker) · 본체를 맞히면 → 상대 손의 무작위 카드가 "쓰면 생명 2를 잃는다"를 영구히 얻는다. 손을 버리게 하지 않고 비싸게 만든다
- 날던 것을 맞혀 떨어뜨림 (생물, Burning Palm Efreet) · 자원을 내면 → 비행 생물에 피해를 주고 턴 끝까지 비행을 빼앗는다
- 한 생물의 능력을 다른 생물로 옮김 (유물, Phyrexian Splicer) · 비행, 먼저 때리기 등 하나를 고르면 → 그 능력을 가진 생물이 턴 끝까지 잃고 다른 생물이 얻는다
- 피해와 함께 보호를 벗김 (주문, Soul Sear·Vertigo) · 피해를 주고 → 파괴되지 않는 능력이나 비행을 턴 끝까지 빼앗는다

## 17. 카드를 복사하거나 빼앗거나 주고받는다

검색어: 복제, 훔치기, 교환, 빌리기, 손으로 되돌리기

- 못 막으면 보물이 넘어감 (유물, Coveted Jewel) · 상대 생물이 나를 공격해 막히지 않으면 → 그 상대가 카드 세 장을 뽑고 이 유물을 가져간다. 피해가 아니라 물건을 두고 공격이 오간다
- 모두가 오른쪽 사람 것을 가져감 (생물, Inniaz, the Gale Force) · 비행 생물 셋 이상으로 공격하면 → 각자 오른쪽 사람의 카드 하나를 받는다. 무엇이 갈지는 내가 고른다
- 훔친 생물로 원주인을 때림 (생물, Nihiloor) · 상대 소유의 생물로 공격하면 → 그 원주인이 생명을 잃고 내가 얻는다
- 공격하는 동안 쓴 주문이 복사됨 (생물, Fire Lord Azula) · 이 생물이 공격 중일 때 주문을 쓰면 → 그 주문이 하나 더 생기고 대상을 새로 정할 수 있다. 주문을 전투 중까지 아끼게 된다
- 공격했다면 주문이 다음 턴에 한 번 더 (생물, Taigam, Ojutai Master) · 이번 턴 이 생물이 공격했으면 손에서 쓴 순간·집중 마법이 → 다음 내 턴에 공짜로 다시 나간다. 전투를 먼저 하고 주문을 쓴다
- 나를 때린 사람이 공을 가져감 (유물, Contested Game Ball) · 내가 전투 피해를 받으면 → 공격한 사람이 이 유물을 가져가고 바로 쓸 수 있게 세운다. 공을 뺏고 뺏기는 놀이가 된다
- 공격하며 거물을 공짜로 데려옴 (생물, Kaalia of the Vast) · 상대를 공격하면 → 손의 천사, 악마, 용 하나를 비용 없이 공격 중인 상태로 놓는다. 비싼 카드를 내는 우회로다
- 태운 사람을 손으로 돌려보냄 (탈것·탈짐승, Getaway Car·Rambling Possum) · 공격하거나 막으면 → 이번 턴 이것을 몬 생물을 손으로 되돌릴 수 있다. 들어올 때 효과가 있는 생물을 다시 쓴다
- 상대 덱의 생물로 변신해 싸움 (생물, Nascent Metamorph) · 공격하거나 막으면 → 상대 덱에서 처음 나온 생물의 복사본이 턴 끝까지 된다. 상대 덱이 강할수록 강하다
- 덱에 없던 카드를 섞어 넣음 (생물, Toralf's Disciple) · 공격하면 → 정해진 이름의 피해 주문 네 장이 새로 만들어져 내 덱에 섞인다
- 상대 장비를 빌려 입고 공격 (생물, Ogre Geargrabber) · 공격하면 → 상대의 장비 하나를 그 턴 동안 가져와 제 몸에 붙인다
- 남에게 준 내 물건을 되찾음 (생물, Coveted Falcon) · 공격하면 → 내 것인데 남이 쓰고 있는 카드 하나를 가져온다. 일부러 넘겨주고 되찾는 식으로 쓴다
- 상대 덱에서 훔쳐 옴 (생물, Polterheist) · 공격하면 → 상대 덱의 카드를 빼돌려 내가 쓸 수 있게 한다
- 함께 가는 생물로 둔갑 (생물, Tilonalli's Skinshifter) · 공격하면 → 전설이 아닌 다른 공격자의 복사본이 턴 끝까지 된다
- 상대 손의 생물을 빌려 공격 (생물, Zara, Renegade Recruiter) · 공격하면 → 상대 손을 보고 생물 하나를 내 편으로 공격 중인 상태로 놓고, 턴이 끝나면 주인 손으로 돌려준다
- 공격하며 동족으로 둔갑하고 능력은 남김 (생물, Sunfrill Imitator) · 공격하면 → 다른 내 공룡의 복사본이 되지만 이름과 이 능력은 유지해 다음에 또 바꿀 수 있다
- 공격하며 돈을 내면 다음 주문 복사 (생물, Najal, the Storm Runner) · 공격할 때 자원 둘을 내면 → 이번 턴 다음에 쓸 순간·집중 마법이 복사된다
- 맞붙으면 상대에게 넘어감 (생물, Goblin Cadets) · 막거나 막히면 → 상대가 이 생물을 가져간다. 막히지 않는 상황에서만 보낸다
- 맞히면 능력을 복사 (생물, Jaya's Phoenix·Leori, Sparktouched Hunter) · 맞히면 → 이번 턴 쓰는 플레인즈워커(충성도를 가진 조력자 카드)의 능력이 복사된다. 전투 뒤에 쓰도록 순서를 바꾼다
- 맞히면 물건과 땅을 빼앗음 (생물, Hellkite Tyrant·Kevin, Questing Dragon) · 본체를 맞히면 → 그 상대의 유물 전부, 또는 대지 하나를 가져온다
- 맞히면 상대 덱을 내 병사로 (탈것, Cybership) · 본체를 맞히면 → 그 상대 덱 맨 위 두 장이 뒷면 2/2 병사로 내 편에 놓인다
- 맞히면 내 물건을 떠넘김 (생물, Blim, Comedic Genius) · 본체를 맞히면 내 카드 하나를 그 상대에게 주고 → 모두 남의 소유물을 가진 수만큼 생명과 손패를 잃는다. 해로운 카드를 선물하게 된다
- 맞히면 내 물건을 줘야 함 (생물, Clambassadors) · 본체를 맞히면 → 내 유물, 생물, 대지 중 하나를 골라 그 상대에게 넘긴다. 쓸모없는 것을 준비해 둔다
- 게임 밖의 카드를 밑에 깜 (생물, Mountain Mover) · 들어오거나 공격하면 → 게임 밖에서 가져온 산 카드를 이 생물 밑에 놓는다. 옮겨 다니는 산이라는 말장난을 규칙으로 만든 것이다
- 맞히면 두 플레이어의 생물을 맞바꿈 (생물, Kitsune, Dragon's Daughter) · 들어오거나 본체를 맞히면 → 주인이 다른 두 생물의 주인을 바꾼다. 내 약한 것과 상대 센 것을 바꾸거나 상대끼리 바꾼다
- 장비 하나만 빼앗음 (부착, Carry Away) · 장비에 붙이면 → 그 장비를 내가 부린다
- 들어오며 다른 것을 베끼고 능력을 덧붙임 (생물·유물, Masterwork of Ingenuity·Copycrook·Pirated Copy) · 들어올 때 전장의 장비나 생물의 복사본이 되고 → 원본에 없는 공격 보상 능력이 더 붙는다. 이름이 같은 원본이 맞혀도 뽑는 판본이 있다
- 안 막힌 공격자와 자리 바꾸기 (생물, Zareth San, the Trickster) · 막히지 않은 내 도적을 손으로 되돌리면 → 손의 이 생물이 공격 중인 상태로 대신 들어온다. 막을지 결정이 끝난 뒤 큰 것이 나타난다
- 쓰고 나면 덱으로 돌아감 (주문, Beacon of Destruction) · 피해 5를 준 뒤 → 버려지지 않고 주인의 덱에 섞여 다시 뽑을 수 있다
- 던지고 버리는 기술 (주문, Special Move·Grab the Reins) · 내 생물 하나를 희생하는 대신 → 그 공격력만큼 다른 대상을 때린다

## 18. 덱과 드로우를 조작한다

검색어: 덱 뒤지기, 드로우, 공짜로 놓기, 손 갈기

- 공격하면 부착물을 덱에서 캐냄 (부착, Songbirds' Blessing) · 붙은 생물이 공격하면 → 부착 카드가 나올 때까지 덱을 넘겨 그것을 바로 놓거나 손에 넣는다
- 공격하며 덱 위를 살펴 맞는 것만 챙김 (장비, Explorer's Scope·Conjurer's Mantle·Adaptive Omnitool) · 붙은 생물이 공격하면 → 덱 위 한 장에서 여섯 장을 보고 대지, 유물, 그 생물과 같은 종족처럼 조건에 맞는 한 장을 가진다
- 공격하면 대지를 꺼냄 (장비, Bitterthorn, Nissa's Animus) · 붙은 생물이 공격하면 → 덱에서 기본 대지를 꺼내 놓는다
- 공격하며 다른 종족을 불러냄 (생물, A-Winota, Joiner of Forces) · 인간이 아닌 생물로 공격하면 → 덱 위 여섯 장에서 인간 하나를 찾아 공격 중인 상태로 공짜로 놓는다. 덱을 두 무리로 나눠 짜게 된다
- 공격하며 손의 생물을 공짜로 내림 (탈것, Sledge-Class Seedship) · 이 우주선이 공격하면 → 손의 생물 하나를 비용 없이 놓는다
- 덱 속 카드를 영구히 바꿔 놓음 (생물, Hydroponics Architect·Support Skyforge·Kithkin Brinefarer) · 공격하면 → 덱이나 손의 카드가 영구히 바뀐다. 무작위 대지에 드로우가 붙거나, 손의 특정 종족이 커지거나, 새로 얻은 카드가 유물 생물이 된다. 바뀐 내용은 어디로 옮겨도 남는다
- 직업별로 한 장씩 (생물, Harper Recruiter) · 공격하면 덱 위 네 장에서 → 성직자, 도적, 전사, 마법사를 종류마다 하나씩 가져온다. 파티를 고루 섞어 짜게 된다
- 공격하며 덱 맨 위 생물을 전투에 던져 넣음 (유물, Doors of Durin) · 공격하면 덱 위를 정리한 뒤 맨 위가 생물이면 → 공격 중인 상태로 공짜로 놓는다. 드워프나 엘프를 가졌으면 보너스 능력도 붙는다
- 공격에 잠깐 불러냈다가 거둠 (생물, Arthur, Marigold Knight·Kari Zev, Crew of Two) · 공격하면 덱 위의 생물 하나나 정해진 새 카드를 → 공격 중인 상태로 놓고 전투나 턴이 끝나면 손으로 되돌린다. 나중에 제값으로 다시 낼 수 있다
- 공격하며 생물이 나올 때까지 덱을 넘김 (생물, Raph & Mikey, Troublemakers) · 공격하면 → 처음 나온 생물을 공격 중인 상태로 공짜로 놓는다. 무엇이 나올지는 모른다
- 공격할 때마다 손을 갈아 치움 (생물, Anje's Ravager·Green Goblin, Revenant) · 공격하면 → 손을 전부 버리고 세 장을 뽑거나, 한 장 버리고 이번 턴에 버린 수만큼 뽑는다. 손을 비우고 공격하는 편이 낫다
- 상대 손패와 맞춰 뽑음 (생물, Mr. Foxglove) · 공격하면 상대 손패가 나보다 많은 만큼 뽑고 → 한 장도 못 뽑았으면 손의 생물을 공짜로 놓을 수 있다. 손이 많든 적든 쓸모가 있다
- 공격하며 덱 위에서 정해진 종류를 찾음 (생물, Armored Skyhunter·Master Piandao·Kolaghan Warmonger·The Regalia) · 공격하면 → 덱 위 몇 장에서 장비, 부착물, 특정 종족, 대지를 찾아 손에 넣거나 바로 놓는다
- 뽑은 생물의 몸값만큼 회복과 손실 (생물, Sapling of Colfenor) · 공격하면 덱 맨 위가 생물일 때 → 방어력만큼 생명을 얻고 공격력만큼 잃은 뒤 손에 넣는다. 방어력이 높은 생물로 덱을 채운다
- 공격력이 음수인 생물 수만큼 드로우 (생물, Wasp, Shrinking Savior) · 공격하며 생물 하나의 공격력을 3 깎고 → 전장에 공격력이 0보다 작은 생물 수만큼 뽑는다
- 공격력만큼 뽑고 그만큼 버림 (생물, Horrid Shadowspinner) · 공격하면 → 공격력만큼 뽑은 뒤 같은 수를 버릴 수 있다. 세게 만들수록 고를 폭이 넓다
- 공격하며 손의 생물을 전투에 투입 (생물, Preeminent Captain·Shadowfax, Lord of Horses·Ultra Magnus, Tactician) · 공격하면 → 손의 특정 종족, 유물 생물, 또는 이것보다 약한 생물 하나를 공격 중인 상태로 공짜로 놓는다. 소환 직후 못 움직이는 제한도 건너뛴다
- 대지를 놓거나 못 하면 드로우 (생물, Hakbal of the Surging Soul·Braulios of Pheres Band) · 공격하면 → 손의 대지를 추가로 놓고, 놓지 않으면 카드를 뽑는다. 먼저 뽑고 대지도 놓는 판본도 있다
- 아직 없는 종류의 대지만 찾음 (생물, Hiveheart Shaman) · 공격하면 → 내가 가진 대지와 종류가 겹치지 않는 기본 대지만 꺼내 놓는다. 여러 색 덱일수록 오래 쓴다
- 맞히면 손을 세 장까지 채움 (생물, Iymrith, Desert Doom) · 한 장 뽑은 뒤 손이 세 장보다 적으면 → 셋이 되도록 더 뽑는다. 손을 비우고 때리는 편이 이득이다
- 맞히면 모두 손을 갈아엎음 (생물, Dragon Mage·Neheb, the Worthy·Xyris, the Writhing Storm) · 본체를 맞히면 → 모두 손을 버리고 일곱 장을 뽑거나, 모두 한 장씩 버리거나, 맞은 사람과 내가 같은 수를 뽑는다
- 맞힌 뒤 손을 통째로 바꿈 (생물, Book Devourer·Jackdaw) · 본체를 맞히고 손을 모두 버리면 → 같은 수나 내 유물 수만큼 다시 뽑는다
- 맞히면 손의 생물과 대지를 공짜로 (생물, Michelangelo, Improviser) · 본체를 맞히면 → 손의 생물 하나와 대지 하나를 비용 없이 놓는다
- 덱 맨 위에서 장비를 꺼내 바로 장착 (생물, Galea, Kindler of Hope) · 덱 맨 위의 장비와 부착물을 쓸 수 있고 → 그렇게 낸 장비는 들어오며 저절로 붙는다
- 맞히면 덱에서 생물을 꺼냄 (플레인즈워커, Kaito Shizuki) · 표식을 얻으면 → 내 생물이 본체를 맞힐 때마다 덱에서 특정 색 생물을 공짜로 놓는다
- 공격자 수만큼 드로우 (주문, Collective Override) · 공격이 벌어진 때에 쓰면 → 공격 중인 생물마다 한 장씩 뽑는다

## 19. 운과 추측으로 결과가 갈린다

검색어: 동전, 주사위, 무작위, 이름 맞히기, 가위바위보

- 동전으로 폭발하는 유물 (판 카드, Kerblam! Warehouse) · 혼돈이 일어나면 다음 내 턴까지 → 생물이 아닌 내 유물마다 눕히고 희생해 동전을 던져 이기면 피해를 주는 능력이 생긴다
- 주문 쓸 때마다 주사위를 맞고 옮겨 감 (부착, Maddening Hex) · 붙은 사람이 생물 아닌 주문을 쓰면 → 주사위 눈만큼 피해를 받고, 이 저주는 무작위 다른 상대에게 옮겨 붙는다
- 공격하며 주사위로 강해짐 (장비, Strength-Testing Hammer) · 붙은 생물이 공격하면 → 주사위 눈만큼 공격력이 오르고, 그 결과 전장에서 가장 세면 카드도 뽑는다
- 동전 하나로 막은 쪽이나 막힌 쪽이 전멸 (지속, Tide of War) · 누군가 막으면 동전을 던져 → 이기면 막은 생물 전부, 지면 막힌 생물 전부가 희생된다. 막는 일 자체가 도박이 된다
- 이름 스티커의 첫 글자로 강해짐 (탈것, _____ _____ Rocketship) · 공격할 때 글자 하나를 고르면 → 이 카드에 붙은 이름 스티커 중 그 글자로 시작하는 수만큼 커진다. 물리적으로 붙인 스티커가 능력치가 된다
- 무작위로 버리고 두 장 뽑음 (생물, Gallia of the Endless Dance) · 셋 이상으로 공격했을 때 손에서 무작위로 한 장 버리면 → 두 장을 뽑는다. 버릴 것을 고르지 못한다
- 두 주사위의 차이가 피해 (기구, Thud-for-Duds·Boomflinger) · 돌아가며 작동하는 기구가 켜지면 주사위 둘을 굴려 → 두 눈의 차이만큼 피해를 준다. 같은 눈이면 0이다
- 동전에서 지면 상대가 표적을 고름 (생물, Karplusan Minotaur) · 동전 던지기에서 이기면 내가 고른 대상에, 지면 → 상대가 고른 대상에 피해 1을 준다. 던질수록 양쪽이 서로 깎인다
- 스티커 이름의 글자 수로 피해 (지속, _____ Balls of Fire) · 이 카드에 스티커를 붙이면 → 붙은 이름 스티커에 든 알파벳 o의 수만큼 피해를 준다
- 주사위를 굴릴 때마다 효과 (생물, Brazen Dwarf·Vrondiss, Rage of Ancients·Ground Pounder) · 주사위를 굴리면 → 눈과 상관없이 피해를 주거나, 제 몸에 피해를 1 주어 맞을 때 터지는 능력을 켜거나, 5 이상일 때 강해진다
- 싸울 때마다 배신할 수 있음 (생물, Fickle Efreet) · 공격하거나 막은 전투가 끝나면 동전을 던져 → 지면 상대에게 넘어간다. 값에 비해 센 대신 언제 적이 될지 모른다
- 싸울 때 주사위로 공격력 (생물, Velukan Dragon) · 공격하거나 막으면 → 주사위 눈에서 1을 뺀 만큼 공격력이 오른다
- 공격할 때 효과가 무작위 (생물, Cult of Skaro) · 공격하면 → 여러 효과 중 하나가 무작위로 일어난다
- 공격하며 스무 면 주사위 (생물, Delina, Wild Mage·Iron Mastiff·Hoarding Ogre) · 공격하면 → 20면 주사위를 굴려 결과가 갈린다. 공격받는 사람 수만큼 굴려 가장 높은 눈을 쓰는 판본도 있다
- 덱 맨 위 비용을 겨룸 (생물, Springjack Knight·Marvo, Deep Operative) · 공격하면 상대와 덱 맨 위 카드를 까서 견주고 → 이기면 생물 하나가 두 번 때리는 등 이득을 본다
- 모두가 덱 맨 위 이름을 맞힘 (생물, Conundrum Sphinx) · 공격하면 모두 카드 이름을 부르고 맨 위를 공개해 → 맞히면 손에 넣고 틀리면 맨 아래로 보낸다. 덱 위를 아는 사람이 유리하다
- 공격할 때 동전에 지면 주저앉음 (생물, Mijae Djinn·Two-Headed Giant·Skyclaw Thrash) · 공격하면 동전을 던져 → 지면 전투에서 빠져 눕거나, 이기면 강해진다. 두 개를 던져 둘 다 앞이냐 뒤냐로 다른 능력을 얻는 판본도 있다
- 모두 하나씩 바치고 덱 맨 위로 교체 (생물, Vaevictis Asmadi, the Dire) · 공격하면 플레이어마다 카드 하나를 골라 희생시키고 → 각자 덱 맨 위를 공개해 전장에 남는 종류면 공짜로 놓는다. 좋은 것이 무엇으로 바뀔지 모른다
- 불러낸 생물과 먼저 싸움 (생물, Hans Eriksson) · 공격하면 덱 맨 위가 생물일 때 공격 중으로 놓지만 → 그 생물이 이 생물과 격투한다. 큰 것이 나오면 불러낸 자가 죽을 수 있다
- 상대 손의 카드 이름을 맞힘 (생물, Isperia the Inscrutable) · 본체를 맞히고 카드 이름을 불러 → 상대 손에 있으면 덱에서 비행 생물을 찾아온다
- 맞히면 스무 면 주사위만큼 드로우 (생물, Ancient Silver Dragon) · 본체를 맞히면 → 주사위 눈만큼 뽑고, 남은 게임 동안 손패 제한이 없어진다
- 상대 덱에서 고르고 상대가 이름을 맞힘 (생물, Sphinx Ambassador) · 본체를 맞히면 상대 덱에서 생물을 고르고 상대가 이름을 불러 → 틀리면 그 생물이 내 것이 된다. 상대는 무엇을 뺏길지 짐작해 부른다
- 동전이 모두 앞면이 될 때까지 피해 (주문, Mana Clash) · 나와 상대가 동전을 던져 뒷면인 사람이 피해 1을 받고 → 둘이 동시에 앞면이 나올 때까지 되풀이한다
- 가위바위보로 피해 (주문, Face to Face) · 상대와 삼판이승 가위바위보를 해 → 이기면 피해 5를 준다
- 쏠 때마다 넘어갈 수 있는 대포 (지속, Goblin Festival) · 자원 둘로 피해 1을 주고 동전을 던져 → 지면 상대 하나가 이 카드를 가져간다
- 공격한 생물 중 무작위로 파괴 (지속, Path of Mettle) · 자원과 눕히기로 → 이번 턴 공격한 생물 중 무작위 하나를 파괴한다. 혼자 공격한 생물은 피할 수 없다
- 손에서 뽑힐 카드 이름을 맞혀야 (유물·생물, Cursed Scroll·Magus of the Scroll) · 이름을 부르고 내 손에서 무작위로 한 장 공개해 → 맞으면 피해 2를 준다. 손이 한 장이면 언제나 맞는다
- 유물이 나올 때까지 넘긴 만큼 나도 다침 (생물, Audacious Reshapers) · 유물을 희생하면 덱에서 다음 유물을 공짜로 놓고 → 그때까지 넘긴 장수만큼 내가 피해를 받는다. 유물이 많은 덱일수록 안전하다
- 동전에 지면 자기가 맞음 (생물, Goblin Bangchuckers) · 눕혀 동전을 던져 → 이기면 대상에, 지면 자신에게 피해 2를 준다
- 어디로 갈지 모르는 포격 (생물, Goblin Test Pilot) · 눕히면 → 무작위로 뽑힌 대상에 피해 2를 준다. 나나 내 생물이 맞을 수도 있다
- 열 이상을 내면 새 카드 묶음을 엶 (주문, Planequake) · 전체 피해에 10 이상을 부으면 → 정해진 이름의 카드 묶음을 뜯는다. 게임 밖 물건이 보상이다

## 20. 플레이어가 결과를 고른다

검색어: 선택, 상대 선택, 여러 효과, 모드 고르기

- 이번 턴에 안 고른 것만 고를 수 있음 (생물, Parapet Thrasher) · 용이 맞힐 때마다 → 여러 효과 중 이번 턴에 아직 고르지 않은 것을 고른다. 여러 상대를 때려 하나씩 챙기게 된다
- 공격할 때마다 효과를 골라 씀 (생물, Warren Warleader·Caesar, Legion's Emperor) · 공격하면 → 여러 효과 중 하나나 둘을 고른다. 다른 생물을 희생해야 고를 수 있는 판본도 있다
- 공격하거나 겨눠지면 효과를 고름 (생물, Tectonic Giant·Elder Gargaroth) · 공격하거나(판본에 따라 막거나 상대 주문의 대상이 되면) → 여러 효과 중 하나를 고른다. 겨누는 것만으로도 이득을 준다
- 지난 전투에 고른 것은 못 고름 (생물, Yotian Courier) · 공격하면 → 효과를 고르되 직전 전투에서 고른 것은 뺀다. 번갈아 쓰게 된다
- 바치거나 맞거나 (생물, Star Athlete) · 공격하면 카드 하나를 골라 → 그 주인이 그것을 희생하든지 피해 5를 받든지 고른다
- 상대가 어느 생물로 막을지 골라야 함 (생물, Crashing Boars) · 공격하면 → 상대가 서 있는 생물 하나를 골라 그것으로 막아야 한다
- 상대가 카드를 주면 공격이 멈춤 (생물, Shakedown Heavy) · 공격하면 → 상대가 내게 한 장 뽑게 하고 이 생물을 전투에서 빼는 것을 고를 수 있다. 맞을지 카드를 줄지 상대가 정한다
- 맞히면 원하는 효과를 몇 개든 고름 (생물, Rankle, Master of Pranks·Rankle and Torbran) · 본체를 맞히면 → 목록에서 하나, 여럿, 또는 전부를 고른다. 필요 없는 것은 켜지 않아도 된다
- 한 번씩만 고를 수 있는 목록 (생물, Silent Hallcreeper) · 본체를 맞힐 때마다 → 아직 한 번도 고르지 않은 효과를 고른다. 전부 고르고 나면 끝난다
- 맞히면 상대가 파괴할 것을 고름 (생물, Bladegriff Prototype) · 본체를 맞히면 맞은 사람이 → 내 상대들이 가진 카드 중 하나를 골라 파괴시킨다. 맞은 사람은 남의 것을 가리킬 수 있다
- 버릴 카드 종류로 벌을 피함 (생물, Kroxa, Titan of Death's Hunger) · 들어오거나 공격하면 상대가 한 장 버리고 → 대지가 아닌 카드를 버리지 않은 사람은 생명 3을 잃는다. 대지를 버리면 아프다
- 내가 하나, 상대가 하나를 고름 (생물, Cuombajj Witches) · 눕히면 → 내가 고른 대상에 1, 상대가 고른 대상에 1씩 피해를 준다. 상대는 내 약한 생물을 고른다
- 공격한 쪽이 값을 내야 불리함을 피함 (지속, Tidal Flats) · 자원을 내면 날지 않는 공격자마다 → 그 주인이 1을 내지 않으면 그것을 막은 내 생물이 먼저 때린다
- 가장 센 생물을 바치게 함 (주문, Crackling Doom) · 상대마다 피해 2를 받고 → 자기 생물 중 공격력이 가장 높은 것을 희생한다. 대상을 고르지 않아 보호를 뚫는다
- 맞은 사람이 값을 내고 되쏨 (주문, Chain Lightning·Chain of Plasma) · 피해를 준 뒤 맞은 쪽이 자원을 내거나 카드를 버리면 → 이 주문을 복사해 다른 대상을 정한다. 서로 낼 수 있는 한 주고받는다
- 두 번째 표적은 상대가 고름 (주문, Volcanic Offering) · 내가 고른 상대 생물과 → 한 상대가 고른(내 것이 아닌) 생물에 각각 피해 7을 준다. 여럿이 하는 판에서 거래거리가 된다
- 피해를 생물과 주인에게 나눠 정함 (주문, Liquid Fire) · 0부터 5 사이 수를 골라 → 그만큼은 생물이, 나머지는 그 주인이 피해를 받는다. 죽일 만큼만 주고 남은 것을 본체로 보낸다
- 한 카드에 여러 쓰임이 있어 골라 씀 (주문, Savage Alliance·Kemba's Outfitter·Ruthless Instincts·Compel Brutality) · 쓸 때 목록에서 고르면 → 강화, 피해, 장비 파괴처럼 다른 일을 한다. 상황마다 맞는 쪽을 쓴다

## 21. 여러 명 사이의 관계를 바꾼다

검색어: 다인전, 군주, 부추기기, 모두에게, 선물

- 나 말고 남을 때리면 도와줌 (부착, Martial Impetus·Frontier Warmonger·Frenzied Gorespawn·Roar of Resistance) · 누군가의 생물이 내 상대를 공격하면 → 그 생물들이 강해지거나 둘 이상으로만 막을 수 있게 된다. 여럿이 하는 판에서 나를 피해 때리도록 이끈다
- 한 명을 때리면 모두가 맞음 (부착, Super State) · 상대 하나에게 준 전투 피해만큼 → 다른 상대 모두에게도 피해를 준다
- 저 사람을 때리면 같이 이득 (부착, Curse of Bounty·Curse of Verbosity·Curse of Vitality) · 저주가 붙은 사람이 공격받으면 → 나와 그를 공격한 내 상대가 모두 카드, 생명, 되세우기를 받는다. 다른 사람까지 한 명을 노리게 만든다
- 왕좌를 가진 사람을 때리면 파괴 (장비, The Spear of Bashenga) · 붙은 생물이 "군주" 지위를 가진 사람을 공격하면 → 그 사람의 눕혀진 카드 하나를 파괴한다
- 같이 뽑고 같이 버리는 공격 (생물, Zurzoth, Chaos Rider) · 내 악마들이 여러 사람을 공격하면 → 나와 공격받은 사람들이 모두 한 장 뽑고 무작위로 한 장 버린다
- 상대 생물을 도발해 남을 때리게 함 (생물, Firkraag, Cunning Instigator·Alela, Cunning Conqueror) · 정해진 종족이 공격하거나 맞히면 → 그 상대의 생물 하나를 "도발"한다. 도발된 생물은 싸우러 나가야 하고 되도록 나를 피해야 한다
- 남끼리 때리면 둘 다 카드 (생물, Nelly Borca, Impulsive Accuser) · 상대의 생물이 나 아닌 다른 상대를 맞히면 → 나와 때린 사람이 한 장씩 뽑는다. 서로 싸우게 부추긴다
- 맞히면 군주가 됨 (주문, Forth Eorlingas!) · 이번 턴 내 생물이 누군가를 맞히면 → 내가 군주 지위를 얻는다. 전투로 오가는 하나뿐인 자리다
- 한 사람을 숙적으로 지목 (부착, Archnemesis) · 저주가 붙은 상대를 내가 공격하면 → 그는 생명을 잃고 나는 카드와 생명을 얻는다. 공격 방향이 정해진다
- 여러 사람을 나눠 때릴수록 이득 (생물·지속, Dimir Strandcatcher·Within Range) · 공격하면 → 공격받는 상대 수만큼 덱 위를 고르거나, 상대마다 자기에게 온 공격자 수만큼 생명을 잃는다
- 나보다 생명 많은 쪽을 치면 강화 (생물, Namor, Atlantean King) · 나보다 생명이 많은 상대를 공격하면 → 같은 상대를 치는 내 다른 생물이 강해진다
- 싸울 때마다 모두가 카드를 뽑음 (생물, Howling Golem) · 공격하거나 막으면 → 모든 플레이어가 한 장씩 뽑는다
- 의심스러운 자로 만들어 도발 (생물, Nelly Borca, Impulsive Accuser·Rubblebelt Braggart) · 공격하면 생물 하나에 "용의자" 딱지를 붙이고 → 용의자 전부를 도발한다. 남의 센 생물이 다른 사람을 치러 가게 된다
- 네 가지 색을 내면 모두에게 번짐 (생물, Human Torch) · 공격할 때 네 색 자원을 모두 내면 → 이 생물이 상대에게 준 전투 피해가 다른 상대 전부에게도 들어간다
- 주인 없는 왕좌를 상대에게 줌 (생물, Starscream, Power Hungry) · 맞혔을 때 군주가 없으면 → 맞은 상대가 군주가 된다. 줬다가 다시 뺏으러 간다
- 한 명을 때린 만큼 나머지 모두에게 (생물, Hydra Omnivore·Gargantos, the Endbringer·Questing Beast) · 상대 하나에 전투 피해를 주면 → 다른 상대 모두에게, 또는 그 상대의 플레인즈워커에게 같은 피해를 준다
- 다음 턴까지 남을 치는 생물을 키움 (플레인즈워커, Garruk, Curse Breaker) · 능력을 쓰면 다음 내 턴까지 → 내 상대를 공격하는 생물이 누구 것이든 강해진다. 서로 치게 만든다
- 아무나 쓸 수 있는 전체 피해 (생물, Warmonger) · 누구든 자원 둘을 내면 → 날지 않는 생물 모두와 모든 플레이어가 피해 1을 받는다. 생명이 앞선 사람이 이용한다
- 도발한 생물이 남을 치면 드로우 (생물, Maeve, Insidious Singer) · 자원을 내어 생물을 도발하고 → 그 생물이 이번 턴 내 상대를 공격할 때마다 내가 한 장 뽑는다
- 몸을 바쳐 왕을 세움 (생물, Denethor, Stone Seer) · 희생하면 피해를 주고 → 고른 사람이 군주가 된다
- 아무나 자원을 내고 쏘는 생물 (생물, Ifh-Bíff Efreet) · 누구든 초록 자원 하나로 → 비행 생물 모두와 모든 플레이어에게 피해 1을 준다. 자기 생물이지만 상대도 죽일 수 있다
- 모두의 생물을 강하게 (생물, Kenrith, the Returned King) · 자원 하나로 → 모든 사람의 생물이 바로 공격하고 넘치는 피해를 준다
- 상대에게 선물을 주면 더 세짐 (주문, Blooming Blast) · 쓸 때 상대에게 선물을 약속하면 → 생물뿐 아니라 그 주인에게도 피해가 간다

## 22. 이기고 지는 규칙을 바꾼다

검색어: 즉시 승리, 즉시 패배, 승리 조건

- 한 턴에 열을 맞히면 바로 승리 (생물, Hidetsugu Consumes All) · 한 턴 동안 이 생물이 한 사람에게 준 피해가 10 이상이면 → 생명과 상관없이 그 사람이 진다
- 한 턴 동안 닿기만 하면 즉시 패배 (플레인즈워커, Vraska, Scheming Gorgon·Vraska, Golgari Queen) · 충성도를 크게 써서 → 내 생물이 상대 본체를 맞히면 그 사람이 곧바로 진다. 한 턴만 가는 판본과 남은 게임 내내 가는 판본이 있다
- 맞히면 바로 이기는 능력을 사는 장비 (장비, Vorpal Sword) · 아주 많은 자원을 내면 그 턴 동안 → 장비한 생물이 본체를 맞히면 상대가 진다. 한 대만 들어가면 된다
- 유혹을 네 번 받은 뒤 맞히면 승리 (생물, Frodo, Sauron's Bane) · 단계를 밟아 변신한 뒤 본체를 맞혔을 때 → 이번 게임에 "반지의 유혹"을 네 번 이상 받았으면 상대가 지고, 아니면 유혹이 한 번 쌓인다
