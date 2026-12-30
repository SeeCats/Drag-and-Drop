# Magic: The Gathering — 손패와 덱 모음 1

다른 게임의 사례를 찾아보기 위한 자료다. 이 게임(KCUPDH)의 규칙이 아니다.

**출처**
GitHub 저장소 Card-Forge/forge의 cardsfolder(카드 규칙 데이터). 2026-12-27에 읽음. 문장은 새로 썼다.

**다루는 범위**
카드 문구 가운데 뽑기, 버리기, 손패, 덱에서 찾기, 덱 위 보기, 손으로 되돌리기에 관한 줄을 모은 묶음(cards-library)의 첫째 부분이다. 묶음 18개, 3,463줄을 모두 읽고 960개 항목으로 정리했다. 숫자나 색만 다른 카드는 읽기 전에 이미 한 줄로 합쳐져 있었다. 카드 한 장의 글이 여러 줄로 나뉘어 있어, 여기 적힌 것이 그 카드의 전부가 아닐 수 있다.

**빠진 것**
단순히 한두 장 뽑기, 기본 대지 찾기, 하나를 손으로 돌리기, 한두 장 버리게 하기처럼 되풀이되는 문구는 계열마다 한 줄로 줄였다. 규칙을 풀어 주는 안내문도 뺐다. 선택지가 본문에 없는 카드("하나를 고른다"에서 끝나는 줄)는 따로 넣지 않았다. 같은 게임의 다른 부분은 이 폴더의 다른 파일에 있다.

**읽는 법**
`이름 (종류, 대표 카드) · 조건 → 효과`. 이름은 이 자료에서 붙인 것이다. 종류는 카드 글로 짐작한 것이라 실제 분류와 다를 수 있다. "지속"은 전장에 남아 계속 작용하는 카드, "주문"은 한 번 쓰고 끝나는 카드, "부착"은 다른 카드나 사람에게 붙는 카드, "이야기"는 턴마다 한 장(章)씩 진행되고 끝나면 사라지는 카드다. 뒤에 붙은 문장은 그 때문에 플레이어가 하게 되는 행동이다. 같은 규칙은 가장 관련 깊은 묶음에 한 번만 넣었다.

**기본 규칙**
두 명 이상이 각자 덱을 들고, 상대의 생명(보통 20)을 0으로 만들면 이긴다. 일곱 장으로 시작해 내 턴마다 한 장을 뽑고, 턴이 끝날 때 손패가 일곱 장을 넘으면 넘친 만큼 버린다. 덱이 비었는데 뽑아야 하면 진다. 한 턴에 대지를 하나 놓을 수 있고, 대지를 눕혀 자원을 얻어 카드를 쓴다. 눕힌 카드는 다음 내 턴 시작에 다시 선다. 생물은 공격하면 눕고, 나온 턴에는 보통 공격하지 못한다.

**용어**
- 전장용 카드: 생물, 대지, 유물, 부여마법, 플레인즈워커처럼 전장에 남는 카드. 순간마법(아무 때나)과 집중마법(내 턴에만)은 한 번 쓰고 묘지로 간다.
- 묘지: 쓰거나 죽거나 버린 카드가 쌓이는 개인 더미. 추방: 게임에서 치워 두는 구역.
- 희생: 내 카드를 스스로 묘지로 보내는 것. 토큰: 카드 없이 생긴 말로, 전장을 떠나면 사라진다.
- 덱 위 보기: 맨 위 몇 장을 보고 그대로 둘지 밑이나 묘지로 보낼지 정하는 것.
- 덱 위로 겨루기: 서로 덱 맨 위를 공개해 값이 큰 쪽이 이기는 것.
- 순환: 값을 내고 손의 카드를 버린 뒤 한 장 뽑는 것. 광기: 버려질 때 다른 값으로 쓸 수 있는 성질.
- 뒷면 생물: 정체를 숨기고 2/2로 놓은 카드. 생물 카드라면 값을 내고 앞면으로 뒤집는다.
- 단서: 값을 내고 희생하면 한 장 뽑는 토큰. 음식: 값을 내고 희생하면 회복하는 토큰. 에너지: 플레이어에게 쌓이는 별도 자원.
- 새로 만들기, 영구히: 디지털판에만 있는 규칙. 없던 카드를 만들어 내거나, 카드가 손, 덱, 묘지 어디로 가도 바뀐 채로 남는다.
- 플레인즈워커: 내 턴마다 능력 하나를 골라 충성도를 올리거나 쓰는 동료 카드. 지휘관: 덱 밖 대기 구역에서 부르는 대표 생물.
- 속도: 1에서 4까지 오르는 플레이어 수치. 범죄: 상대나 상대의 것을 겨누는 행동. 반지의 유혹: 내 생물 하나를 운반자로 골라 단계마다 강하게 하는 것.
- 차원, 계략, 음모, 아바타: 덱과 따로 두고 판 전체에 규칙을 거는 특별한 놀이 방식의 카드.

---

## 1. 특정 행동을 하면 대가가 따른다

검색어: 행동 벌칙, 대가, 유지비, 반응, 매 턴 손해, 주문 벌칙

- 더 뽑게 하고 턴 끝에 손을 비움 (부착, Curse of Obsession) · 붙은 사람은 → 매 턴 두 장을 더 뽑지만 턴 끝에 손을 모두 버린다
- 무작위로 버리면 일어나는 생물 (부착, Apathy) · 붙은 생물의 주인은 턴 시작에 무작위로 한 장을 버려야 → 그 생물을 세울 수 있다
- 뽑은 뒤 손패 수만큼 생명을 잃음 (생물·지속, Vislor Turlough·Demonic Lore) · 턴 끝에 → 손패 장수에 비례해 생명을 잃는다. 손을 털어야 안전하다
- 계속 받는 대신 매 턴 대가를 치름 (지속, Greed's Gambit·Psychic Vortex) · 턴 끝마다 → 카드, 생명, 생물이나 대지를 바쳐야 한다
- 강한 대신 매 턴 손패를 먹음 (생물, Rotting Regisaur·Gutwrencher Oni) · 턴 시작에 → 한 장을 버린다. Gutwrencher Oni는 짝이 되는 종족이 있으면 면제된다
- 매 턴 내 것 하나를 손으로 돌려야 하는 생물 (생물, Trusted Advisor·Cache Raiders·Esperzoa·Riptide Chimera) · 턴 시작에 → 내 생물, 유물, 부여마법 하나를 손으로 돌린다. 들어올 때 효과가 있는 싼 카드와 짝지으면 벌칙이 이득이 된다
- 손패 하나를 무작위로 들킴 (생물, Goblin Secret Agent) · 턴 시작마다 → 내 손에서 무작위 한 장을 모두에게 공개한다
- 버리지 않으면 자기를 희생하고 한 장 (생물, Lim-Dûl's Paladin) · 턴 시작에 한 장을 버리지 않으면 → 이 생물을 희생하고 한 장 뽑는다
- 유지비가 매 턴 늘어남 (생물·지속, Vexing Sphinx·Psychic Vortex) · 턴 시작마다 나이 표식이 하나 늘고 → 그 수만큼 버리거나 뽑아야 유지된다. Vexing Sphinx는 갈수록 손이 바닥나고 Psychic Vortex는 갈수록 많이 뽑는다
- 크게 뽑고 나중에 갚음 (주문, Ideas Unbound·Infernal Contract·Inspired Idea) · 세네 장을 뽑고 → 턴 끝에 세 장을 버리거나, 생명 절반을 잃거나, 남은 게임 동안 손패 상한이 셋 줄어든다
- 뽑고 내 것 하나를 희생 (주문, Perilous Research) · 두 장 뽑고 → 전장의 내 것 하나를 바친다. 곧 잃을 것을 바치면 손해가 없다
- 다음 턴에 손패로 한 번 더 값을 냄 (생물, Rakdos Headliner) · 나온 다음 내 턴 시작에 한 장을 버리지 않으면 → 희생된다. 빨리 때리고 버릴지 유지할지 고른다
- 이번 턴에 그 이름을 쓴 상대를 벌함 (주문, Grim Reminder) · 덱에서 카드 하나를 공개해 → 이번 턴에 같은 이름의 주문을 쓴 상대는 생명 여섯을 잃는다. 상대가 쓸 법한 카드를 내 덱에 넣어 둔다
- 나를 겨누려면 손패 한 장 (생물, Westgate Regent·Alpharael, Stonechosen·Saruman of Many Colors) · 상대가 이 생물을 주문이나 능력으로 겨누면 → 한 장을 버려야 하고 아니면 막힌다. 무작위로 버리게 하거나 특정 종류만 받는 것도 있다
- 던전을 끝낼 때까지 손으로 돌아오는 생물 (생물, Acererak the Archlich) · 정해진 던전을 아직 끝내지 않았으면 → 들어오자마자 손으로 돌아가며 던전을 한 칸 나아간다. 되풀이해 써서 진행한다
- 먼저 주문을 쓰는 사람이 손해 (지속, Standstill) · 누가 주문을 쓰면 이것이 희생되고 → 그 사람의 상대들이 세 장씩 뽑는다. 아무도 움직이지 않는 대치가 생기고, 이미 전장에서 앞선 쪽이 웃는다
- 주문을 쓰면 손으로 돌아가는 생물 (생물, Jackalope Herd) · 내가 주문을 쓰면 → 이 생물이 손으로 돌아온다. 내놓은 뒤에는 주문을 아끼게 된다
- 한 장이라도 뽑으면 사라지는 지속물 (지속, Fasting) · 내가 카드를 뽑으면 → 이것이 부서진다. 뽑기를 건너뛰며 유지한다
- 지금 세 장, 다음 턴에 무작위로 세 장 버림 (생물, Casey Jones, Vigilante) · 들어올 때 세 장을 뽑지만 → 다음 내 턴 시작에 무작위로 세 장을 버린다. 받은 것을 바로 쓰게 된다
- 들어올 때 내 것을 손이나 덱 위로 돌려야 함 (생물·대지, Marsh Crocodile·Kor Skyfisher·Boros Garrison·Nulltread Gargantuan·Dust Elemental) · 값에 비해 센 대신 들어오면 → 내 생물, 대지, 카드를 하나 이상 되돌린다. 자기 자신을 돌릴 수 있는 것도 있고, 등장 효과가 있는 것을 돌리면 벌칙이 이득이 된다
- 강한 대신 상대가 이득을 보고 내 것을 희생함 (생물, Lord of Tresserhorn) · 들어올 때 → 생명 둘과 생물 둘을 잃고 상대는 두 장을 뽑는다
- 한 턴에 대지를 둘째 놓으면 하나를 되돌려야 함 (지속, Confounding Conundrum) · 상대가 한 턴에 대지를 두 번 들이면 → 대지 하나를 손으로 돌린다. 대지를 몰아 놓는 전략을 막는다
- 손으로 돌아올 때마다 한 장 버림 (지속, Warped Devotion) · 카드가 손으로 돌아가면 → 그 사람이 한 장을 버린다. 되돌리기가 전부 제거가 된다
- 주문을 쓰면 버리거나 대지를 되돌림 (지속, Oppression·Putrefaction·Mana Breach) · 누구든 주문을 쓸 때마다 → 한 장을 버리거나 대지 하나를 손으로 돌린다. 한 턴에 여러 장 쓰는 사람이 가장 아프다
- 덱을 섞으면 손패 하나를 덱 위에 올려야 함 (지속, Widespread Panic) · 효과로 자기 덱을 섞게 되면 → 손에서 한 장을 덱 맨 위에 둔다. 덱에서 찾는 카드의 이득이 지워진다
- 말해 둔 이름을 쓰면 벌 (생물·부착, Silverquill Silencer·Curse of Silence) · 미리 정한 이름의 주문을 쓰면 → 생명 셋을 잃거나 내가 뽑는다. 상대 덱의 핵심 카드를 맞혀야 한다
- 덱을 뒤지면 벌 (생물, Ob Nixilis, Unshackled·Archivist of Oghma) · 상대가 자기 덱을 찾아보면 → 생물 하나와 생명 열을 잃거나, 내가 뽑고 회복한다. 흔한 대지 찾기까지 겁내게 한다
- 상대가 덱을 찾을 때 내가 대신 조종함 (생물, Opposition Agent) · 상대가 자기 덱을 찾아보는 동안 → 그 사람의 결정을 내가 내린다. 덱에서 찾는 카드가 모두 위험해진다
- 손패 수만큼 아픈 뽑기 (대지, Castle Locthwain) · 값을 내고 눕히면 한 장 뽑고 → 손패 장수만큼 생명을 잃는다. 손이 비었을 때 쓰는 대지다
- 손에서 놓으면 누운 채, 다른 데서 놓으면 바로 (대지, Fetching Garden) · 손에서 놓았으면 → 누운 채 들어온다. 덱이나 다른 곳에서 놓을 방법이 있으면 손해가 없다

## 2. 손패를 통째로 갈거나 손패 상한을 바꾼다

검색어: 손패 교체, 버리고 뽑기, 손 버리기, 손패 상한, 덱과 손 맞바꾸기

- 모두 손을 버리고 일곱 장씩 새로 (주문, Strategy, Schmategy·Wheel and Deal) · 쓰면 → 정해진 사람들이 손패를 다 버리고 일곱 장을 뽑는다. 내 손을 먼저 비운 뒤 쓰게 된다
- 들어오면 내 손을 버림 (지속, Heightened Awareness) · 들어올 때 → 내 손패를 모두 버린다. 손을 비운 뒤에 내려놓게 된다
- 턴 끝마다 손을 모두 버림 (지속·생물, Pyromancer's Swath·Sire of Insanity·Grafted Skullcap) · 턴이 끝날 때 → 나 또는 모두가 손패를 다 버린다. 받은 카드를 그 턴에 다 써야 한다
- 상대 턴마다 한 장 갈아 치움 (생물, Lorehold, the Historian) · 상대 턴 시작에 한 장을 버리면 → 한 장 뽑는다. 안 쓰는 카드를 턴마다 바꿔 나간다
- 모두 한 장 더 뽑고 한 장 버림 (유물, Anvil of Bogardan) · 뽑기 단계마다 → 한 장을 더 뽑은 뒤 한 장을 버린다
- 손 전체를 덱 밑과 바꿈 (유물·차원, Teferi's Puzzle Box·Pools of Becoming) · 매 턴 → 손패를 모두 덱 밑에 넣고 같은 수만큼 새로 뽑는다. 카드를 다음 턴까지 아껴 둘 수 없다
- 손패가 적은 사람만 손을 새로 바꿈 (지속, Oath of Scholars) · 턴 시작에 상대 손패가 나보다 많으면 → 내 손을 버리고 세 장을 뽑을 수 있다
- 더 뽑고 손에서 도로 넣음 (생물·지속, Starke·Sylvan Library) · 뽑기 단계에 더 뽑고 → 손의 카드를 덱에 돌려놓는다. Sylvan Library는 장당 생명 넷을 내면 돌려놓지 않아도 된다
- 이번 턴에 쓴 주문 수만큼 손을 갈아 치움 (생물, Narset, Jeskai Waymaster) · 턴 끝에 손을 모두 버리면 → 이번 턴에 쓴 주문 수만큼 뽑는다
- 턴마다 손을 통째로 갈아 치움 (생물, Forgotten Creation) · 턴 시작에 손을 모두 버리면 → 그 수만큼 새로 뽑는다
- 버리고 뽑아 손을 다듬음 (주문·생물, Faithless Salvaging·Insolent Neonate·Tolarian Winds·Leave) · 한 장, 원하는 만큼, 또는 손 전부를 버리고 → 비슷한 수를 뽑는다. 버린 카드가 묘지에서 쓸모가 있을수록 좋다
- 손을 갈고 남은 손패만큼 회복 (주문, Heartwarming Redemption·Union of the Third Path) · 손을 새로 뽑은 뒤 → 손패 장수만큼 생명을 얻는다
- 손을 다 버리는 것이 전부인 카드 (주문, One with Nothing) · 쓰면 → 내 손패를 모두 버린다. 버린 카드나 빈손이 이득이 되는 덱에서만 뜻이 있다
- 덱 전부를 뽑음 (주문, Enter the Infinite) · 쓰면 → 덱을 모두 손에 넣고 한 장만 덱 위에 둔다. 다음에 뽑을 한 장을 남겨 지지 않게 하고 그 턴에 끝내야 한다
- 많이 뽑고 일부를 버리거나 덱에 되돌림 (주문, Brainstorm·Thoughtflare·Breakthrough·Dream Cache·Control of the Court) · 셋에서 넷을 뽑고 → 한 장 이상을 고르거나 무작위로 버리거나 덱 위에 돌려놓는다. 덱 위에 둔 카드는 덱을 섞어 없애는 것이 요령이다
- 상대의 손패 상한을 줄임 (생물, Gnat Miser·Locust Miser·Jin-Gitaxias, Core Augur) · 있는 동안 → 상대가 쥘 수 있는 장수가 하나, 둘, 또는 일곱 줄어든다. 일곱이 줄면 턴 끝마다 손이 빈다
- 모두 손을 버리고 가장 많이 버린 만큼 뽑음 (주문, Windfall·Dark Deal·Flux·Winds of Change) · 모두가 손을 버리거나 덱에 섞고 → 같은 수, 하나 적은 수, 가장 많이 버린 수를 뽑는다. 손패가 적은 사람이 가장 이득이다
- 손을 버리고 나중에 채워 주는 이야기 카드 (이야기, The Flame of Keld·Behold the Unspeakable) · 첫 장에서 손을 버리고 둘째 장에서 두 장을 뽑거나, 둘째 장에서 손이 한 장 이하면 네 장을 뽑는다 → 두 턴에 걸쳐 손을 비우는 계획을 세운다
- 손패 상한이 없어짐 (생물·지속, The Second Doctor·Mine, Mine, Mine!) · 있는 동안 → 턴 끝에 넘친 손을 버리지 않는다. Mine, Mine, Mine!은 빈 덱에서 뽑아도 지지 않게 한다
- 원하는 만큼 덱 밑에 넣고 하나 더 뽑음 (주문, Valakut Awakening) · 손에서 몇 장이든 덱 밑에 넣고 → 그 수보다 하나 많이 뽑는다
- 자기를 돌려 손을 갈아 치움 (지속, Attunement) · 이것을 손으로 돌리면 → 세 장 뽑고 네 장을 버린다. 묘지를 빠르게 채우는 데 쓴다
- 뽑고 그만큼 도로 버리게 함 (주문, Laquatus's Creativity·Wistful Thinking) · 한 사람이 손패만큼 뽑고 버리거나, 둘 뽑고 넷 버린다 → 상대에게 쓰면 손을 줄이는 공격이 된다
- 한 사람의 손패 상한을 넷으로 (유물, Cursed Rack) · 정한 플레이어는 → 턴 끝에 네 장까지만 남길 수 있다
- 들어올 때 뽑고 버리거나 덱 위로 돌림 (생물·유물·지속, Uthros Scanship·Hidetsugu and Kairi·Icewind Elemental·Racers' Scoreboard) · 들어오면 한두 장 뽑고 → 한 장 이상을 버리거나 덱 위에 돌려놓는다
- 손을 비우고 새로 채우는 등장 효과 (생물·지속, Bedlam Reveler·Carnage Interpreter·Brass's Tunnel-Grinder·Cavalier of Flame) · 들어올 때 손의 전부나 원하는 만큼을 버리고 → 비슷하거나 조금 더 많은 카드, 또는 단서를 얻는다. 손을 거의 비운 뒤에 내면 순이득이다
- 모두가 덱 전부를 손에 넣음 (지속, Mine, Mine, Mine!) · 들어올 때 → 각자 자기 덱을 통째로 손에 든다. 있는 동안은 빈 덱에서 뽑아도 지지 않고 손패 상한도 없지만, 이것이 사라지면 모두 위태롭다
- 손을 덱에 섞고 새로 뽑음 (생물, Whirlpool Warrior) · 들어올 때 손을 덱에 섞고 → 같은 수만큼 뽑는다
- 주문을 쓸 때마다 손 전체가 바뀜 (지속, Mindmoil) · 주문을 쓰면 → 남은 손패를 모두 덱 밑에 넣고 같은 수만큼 새로 뽑는다. 계획을 세울 수 없고 매번 새 손으로 이어 간다
- 주문의 색 수만큼 손을 새로 채움 (생물, Moonveil Regent) · 주문을 쓰고 손을 모두 버리면 → 그 주문의 색 수만큼 뽑는다. 손이 빌 때일수록 이득이다
- 손패 상한이 다른 숫자로 바뀜 (생물·지속·유물, Necrodominance·Null Profusion·Thought Devourer·Eleven, the Mage·Twenty-Toed Toad) · 있는 동안 → 턴 끝에 남길 수 있는 장수가 정한 수로 바뀌거나 늘고 준다. 강한 카드의 대가로 줄이거나, 많이 쥐는 덱을 돕는다
- 손과 덱을 통째로 맞바꿈 (플레인즈워커, Mordenkainen) · 마지막 능력으로 → 손과 덱을 바꾸고 섞으며 손패 상한이 없어진다
- 매 턴 두 장 더 뽑고 턴 끝에 다 버리는 문장 (플레인즈워커, Sarkhan, the Dragonspeaker) · 마지막 능력 뒤로는 게임 내내 → 매 턴 두 장을 더 뽑고 턴 끝에 손을 버린다. 받은 것을 그 턴에 다 써야 한다
- 손의 싫은 카드만 섞어 바꿈 (유물, Credit Voucher) · 희생하면 → 손에서 고른 카드를 덱에 섞고 같은 수를 뽑는다
- 눕혀서 뽑고 버리는 생물 (생물·대지, Bonded Fetch·Cephalid Looter·Bazaar of Baghdad·Vohar, Vodalian Desecrator) · 매 턴 → 뽑고 버려 손의 질을 높인다. Bazaar of Baghdad는 둘 뽑고 셋 버려 손이 줄지만 묘지를 빠르게 채운다. 이 계열이 수십 장이다
- 매 턴 모두 손을 갈아 치우는 생물 (생물, Jace's Archivist·Magus of the Wheel) · 눕히거나 희생하면 → 모두 손을 버리고 가장 많이 버린 수나 일곱 장을 뽑는다
- 상대 손패 수만큼 내 손을 새로 채움 (주문, Borrowed Knowledge) · 손을 버리고 → 버린 수나 고른 상대의 손패 수만큼 뽑는다. 큰 쪽을 고른다
- 손과 덱을 갈고 붙은 저주를 남에게 (플레인즈워커, The Unluckiest Planeswalker) · 손을 버리고 내 부착물 수의 두 배만큼 뽑고 → 내게 붙은 부착물을 모두 상대들에게 옮긴다. 불운을 모을수록 이득이다

## 3. 상대의 손패를 버리게 하거나 빼앗는다

검색어: 버리기, 핸드 디스, 손패 공격, 손 공개, 덱 위로 되돌리기

- 손패의 절반을 버리게 함 (주문, Rush of Dread) · 쓰면 → 상대가 손패의 절반을 올림해서 버린다. 손이 가득할 때 가장 아프다
- 모두 매 턴 한 장씩 버림 (지속·생물, Bottomless Pit·Necrogoyf·Gibbering Descent) · 각자 턴 시작에 → 한 장을 버린다. Bottomless Pit은 무작위로 버리게 한다
- 이름을 외치고 그 카드를 모두 버리게 함 (생물·주문, Cabal Therapist·Cabal Therapy) · 카드 이름을 하나 말하면 → 상대는 손을 공개하고 그 이름의 카드를 모두 버린다. 상대 덱을 알수록 세다
- 모두 버리고 나와 같은 종류를 버린 사람은 다침 (지속, Creeping Dread) · 턴 시작에 모두 한 장을 버려 → 나와 종류가 겹친 상대는 생명을 잃는다. 서로 무엇을 버릴지 읽는다
- 색이나 종류를 정해 손에서 골라냄 (주문, Persecute·Addle) · 색 하나를 말하고 손을 보게 해 → 그 색 카드를 모두 또는 하나 버리게 한다
- 부수면서 손패도 하나 버리게 함 (주문, Assassin's Strike·Desecrated Earth·Gloomlance) · 생물이나 대지를 부수고 → 그 주인이 한 장을 버린다. Gloomlance는 대상이 특정 색일 때만 그렇다
- 상대마다 두 장씩 버리게 함 (주문, Tasigur's Cruelty·Arterial Flow·Delirium Skeins) · 쓰면 → 상대 또는 모두가 두세 장을 버린다
- 생물을 버리지 않으면 다침 (주문, Strongarm Tactics) · 모두 한 장을 버리고 → 생물 카드를 버리지 않은 사람은 생명 넷을 잃는다
- 색마다 한 장만 남기고 버림 (주문, Noxious Vapors) · 모두 손을 공개해 → 색마다 한 장씩만 남기고 대지 아닌 나머지를 버린다. 한 색 덱이 가장 많이 잃는다
- 상대는 손을 다 버리고 나는 일곱 장 (이야기, The Battle of Dragon Brothers) · 첫 장에 → 상대마다 손을 모두 버리고 나는 일곱 장을 뽑는다
- 버리지 않으면 생명을 잃음 (이야기, The Death of Gwen Stacy) · 각자 한 장을 버릴 수 있고 → 버리지 않으면 생명 셋을 잃는다
- 상대 손을 보고 골라 덱 위로 돌려놓음 (주문, Painful Memories) · 손에서 한 장을 골라 → 덱 맨 위에 둔다. 버리게 하는 대신 다음 뽑기를 빼앗는다
- 낸 값만큼 상대 손에서 골라 버리게 함 (주문, Abandon Hope) · 상대 손을 보고 → 정한 수만큼 골라 버리게 한다
- 한 장 더 버리지 않으면 내가 그 덱의 복제를 얻음 (주문, Undercity Plunder) · 상대가 한 장 버린 뒤 → 한 장 더 버리지 않으면 그 덱의 무작위 카드를 복제해 내 손에 넣는다
- 못 버린 만큼 내가 뽑음 (주문, Skull Raid) · 두 장을 버리게 하고 → 손이 모자라 못 버린 수만큼 내가 뽑는다. 상대 손이 비어도 헛일이 되지 않는다
- 상대 손을 내가 고른 카드로 바꿔치기 (주문, Head Games) · 상대 손을 덱 위로 보내고 → 그 덱에서 같은 수를 내가 골라 손에 넣어 준다. 쓸모없는 카드로만 채울 수 있다
- 상대 손을 보고 한 장을 골라 버리게 함 (주문, Duress·Despise·Toll of the Invasion·Brainbite) · 상대가 손을 공개하면 → 정한 종류 안에서 내가 골라 버리게 한다. 싼 만큼 고를 수 있는 종류가 좁다. 상대 계획을 미리 보는 정보도 얻는다
- 손을 보고 골라 덱에 섞음 (주문, Perish the Thought) · 고른 카드를 → 버리게 하지 않고 덱에 섞는다. 묘지를 쓰는 상대에게 좋다
- 맞는 카드가 없을 때 다른 보상 (주문, Mind Spike·Traumatic Revelation·Nightsnare) · 손을 보고 고를 것이 없거나 고르지 않으면 → 한 장 뽑거나, 생물 알을 만들거나, 상대가 스스로 두 장을 버린다
- 손을 거의 통째로 비우게 함 (주문, Monomania·Wit's End·Stunted Growth) · 한 장만 남기고 버리거나, 모두 버리거나, 세 장을 덱 위에 올린다 → 마지막 것은 앞으로 세 턴의 뽑기까지 빼앗는다
- 버릴 장수를 무언가로 셈 (주문, Mind Sludge·Enthrall·Tormented Thoughts·Mind Shatter) · 내 늪 수, 이번 턴에 쓴 주문 수, 희생한 생물의 공격력, 낸 값만큼 → 상대가 버린다
- 한두 장 버리게 하는 기본 주문 (주문, Mire's Malice·Mental Vapors·Hymn to Tourach·Stupor) · 대상이 한 장에서 세 장을 버린다 → 고르는 쪽은 버리는 사람이고, 무작위로 버리게 하는 것은 더 세다. 생명 잃기나 덱 위 보기가 붙은 변형이 많다
- 버린 대지를 내가 가지거나 회복 (주문, Mind Roots·Gerrard's Verdict) · 두 장을 버리게 하고 → 버린 대지 하나를 내 전장에 놓거나 대지마다 생명을 얻는다
- 희생한 생물의 색을 모두 버리게 함 (주문, Mind Extraction) · 생물 하나를 바치고 → 상대는 그 생물과 색이 같은 카드를 전부 버린다. 여러 색 생물을 바칠수록 세다
- 대지 말고 전부 버리게 함 (주문, Amnesia) · 손을 공개하게 해 → 대지가 아닌 카드를 모두 버리게 한다
- 손에 같은 이름이 겹치면 버리게 함 (주문, Hint of Insanity) · 손을 공개해 → 대지가 아니면서 같은 이름이 두 장 이상인 카드는 모두 버린다
- 손과 덱 맨 위에서 하나를 골라 덱 밑으로 (주문, Psychotic Episode·Lost Hours) · 손을 보고 한 장을 골라 → 덱 밑이나 위에서 셋째로 보낸다
- 상대가 먼저 몇 장만 보여 줌 (주문, Blackmail·Noggin Whack·Mire's Toll) · 상대가 손에서 고른 세 장 정도만 공개하고 → 그 가운데 내가 골라 버리게 한다. 손이 적을수록 숨길 수 없다
- 상대 손의 한 장을 다른 카드로 바꾸게 함 (생물, Oildeep Gearhulk) · 들어올 때 손을 보고 한 장을 골라 버리게 하면 → 그 사람은 대신 한 장 뽑는다. 내 손에 써도 된다
- 들어올 때 상대가 버리게 함 (생물·탈것, Hecteyes·Dirty Rat·Ripclaw Wrangler·Arbiter of Woe) · 들어오면 → 상대가 한 장 버린다. 생물을 내놓으면서 상대 손을 줄인다
- 내 생물을 약하게 하면 상대가 버림 (생물, Dream Seizer) · 들어올 때 내 생물에 약화 표식을 하나 얹으면 → 상대마다 한 장을 버린다
- 뒤집히는 순간 상대 손을 골라 바꿈 (생물, Concealing Curtains) · 다른 면이 되면 상대 손을 보고 한 장을 버리게 하고 → 그 상대는 대신 한 장 뽑는다
- 이번 턴에 다친 상대면 내가 골라 버림 (생물, Thought-Stalker Warlock) · 들어올 때 상대가 이번 턴 생명을 잃었으면 내가 손에서 고르고 → 아니면 상대가 고른다. 공격한 뒤에 내게 된다
- 모두 한 장 버리고 나는 채움 (생물, Miasmic Mummy·Fanatic of the Harrowing) · 들어올 때 모두 한 장을 버리고 → Fanatic of the Harrowing은 내가 버렸으면 한 장 뽑아 메운다. 손이 비었을 때 내면 상대만 잃는다
- 손에서 하나를 덱 밑으로 보내고 한 장 뽑게 함 (생물, Vendilion Clique) · 들어올 때 손을 보고 하나를 골라 → 덱 밑으로 보내면 그 사람은 한 장 뽑는다. 내 손을 다듬는 데도 쓴다
- 손패 하나를 덱 위로 돌리게 함 (생물·주문, Chittering Rats·Prying Questions) · 들어올 때 상대가 손에서 한 장을 덱 맨 위에 놓는다 → 다음 뽑기가 이미 아는 카드가 된다. 되풀이하면 새 카드를 못 본다
- 상대 손의 절반을 버리게 함 (생물, Lord Xander, the Collector) · 들어올 때 → 상대가 손패 절반을 내림해서 버린다
- 상대 카드를 인질로 잡음 (생물, Frogkin Kidnapper) · 들어올 때 상대 손에서 하나를 골라 → 몸값을 내야 돌려받게 한다
- 종족 수나 색 기호 수만큼 보여 주고 고름 (생물, Thieving Sprite·Disciple of Phenax·Acquisitions Expert) · 들어올 때 상대가 손에서 그 수만큼 골라 공개하면 → 그 가운데 내가 하나를 버리게 한다. 내 편이 많을수록 숨길 수 없다
- 버리게 하는 양이 다른 수에 달림 (생물, Bloodhusk Ritualist·Tar Fiend) · 들어올 때 더 낸 값의 횟수나 잡아먹은 생물 수만큼 → 상대가 버린다
- 다시 설 때마다 버리게 함 (생물, Hollowsage) · 이 생물이 다시 설 때마다 → 한 사람이 한 장을 버린다
- 동료가 들어올 때마다 손을 뒤짐 (생물, Bala Ged Thief) · 동맹이 들어올 때마다 상대는 내 동맹 수만큼 손을 공개하고 → 내가 하나를 버리게 한다
- 대지를 버린 상대만큼 내가 뽑음 (플레인즈워커, Garruk, Veiled Butcher) · 상대마다 두 장을 버리고 → 대지 아닌 것 둘을 버리지 않은 상대마다 내가 한 장 뽑는다
- 버리거나 다치기를 일곱 번 (플레인즈워커, Professor Onyx) · 상대마다 한 장을 버리지 않으면 생명 셋을 잃는 일을 → 모두 일곱 번 되풀이한다. 손이 먼저 마르고 생명이 뒤따른다
- 손을 비우면 뒤집히는 생물 (생물, Nezumi Shortfang) · 눕혀서 상대가 버리게 하고 → 그 손이 비면 다른 면으로 뒤집혀 빈손을 벌한다
- 색에 따라 손을 통째로 털어 냄 (주문, Shatter Assumptions) · 여러 색 카드 전부나 무색 카드 전부를 골라 → 상대 손에서 모두 버리게 한다

## 4. 카드가 버려질 때 반응한다

검색어: 버림 반응, 버려서 이득, 순환, 광기

- 상대가 버리게 하면 되갚는 카드 (생물·주문, Quagnoth·Psychic Purge) · 상대 효과 때문에 버려지면 → 손으로 돌아오거나 그 상대가 생명 다섯을 잃는다
- 버려서 뽑을 때 덤 효과 (주문·생물, Resounding Wave·Resounding Scream·Krosan Tusker·Shefet Monitor) · 값을 내고 버려 한 장 뽑을 때 → 되돌리기, 무작위로 버리게 하기, 대지 찾기가 함께 난다. 직접 쓰지 않고 버리는 쪽이 본래 용도일 때도 많다
- 버려지면 이득인 카드 (생물, Titanbones, Towering Heart·Calim, Djinn Emperor) · 손에서 버리면 → 생명을 얻거나, 같은 카드를 새로 만들어 덱 위 일곱째에 넣는다
- 누가 버리든 이득 (생물·지속, Confessor·Telekinetic Bonds·Rankle, Pitiless Trickster) · 누군가 카드를 버릴 때마다 → 회복하거나, 값을 내고 무엇이든 눕히고 세우거나, 영원히 커진다
- 상대가 버리게 하면 회복하고 뽑음 (지속, Spiritual Focus) · 상대 효과로 버리게 되면 → 생명 둘을 얻고 한 장 뽑는다
- 상대가 버릴 때마다 이득 (생물·지속·유물, Waste Not·Geth's Grimoire·Fell Specter·Sangromancer·Abyssal Nocturnus) · 상대가 한 장 버릴 때마다 → 뽑거나, 상대가 다치거나, 내가 회복하거나, 생물이 강해진다. 버리게 하는 카드와 짝을 지어 덱 하나가 된다
- 버리거나 순환할 때마다 덤 (생물·지속, Curator of Mysteries·Faith of the Devoted·Hekma Sentinels·Ominous Sphinx·Zenith Seeker) · 내가 버릴 때마다 → 덱 위 보기, 생명 빼앗기, 크기, 비행 같은 작은 이득이 난다. 버리는 비용이 전부 이득이 된다
- 버리면 다시 일어나 또 버릴 수 있음 (생물, Anje Falkenrath) · 버려질 때 쓸 수 있는 '광기' 카드를 버리면 → 이 생물이 다시 선다. 광기 카드가 이어지는 한 손을 계속 바꾼다
- 버린 카드 종류마다 다른 보상 (생물, Bone Miser·Surly Badgersaur·Doctor Doom, King of Latveria) · 생물도 대지도 아닌 것을 버리면 뽑거나 싸우고, 대지를 버리면 상대가 다친다 → 무엇을 버릴지로 효과를 고른다
- 그 턴 처음 버린 만큼 뽑음 (생물, Rielle, the Everwise) · 한 턴에 처음으로 버릴 때 → 버린 장수만큼 뽑는다. 한꺼번에 많이 버리는 비용을 고른다
- 언제든 스스로 버릴 수 있는 카드 (생물, Circling Vultures) · 손에 있으면 → 값 없이 언제든 버릴 수 있다. 묘지를 채우거나 버림 반응을 켜는 데 쓴다

## 5. 카드를 뽑는 일 자체에 반응하거나 뽑는 규칙을 바꾼다

검색어: 드로우 반응, 두 번째 뽑기, 첫 뽑기, 상대 드로우 벌칙, 덱 밑에서 뽑기

- 그 턴 처음 뽑은 카드를 헐값에 쓰게 함 (생물, Lorehold, the Historian) · 손의 순간마법과 집중마법이 → 그 턴에 처음 뽑았을 때 싼 값으로 쓸 수 있게 된다
- 뽑기로 켜지는 내 능력이 한 번 더 (생물, Krang, the All-Powerful) · 누가 뽑아서 내 카드의 능력이 일어나면 → 그 능력이 한 번 더 일어난다
- 덱 밑에서 뽑음 (생물, River Song) · 있는 동안 → 내 뽑기는 모두 덱 맨 밑에서 이루어진다. 덱 위로 돌려놓는 벌칙이 사라지고, 밑으로 보낸 카드가 다음에 뽑힌다
- 손의 카드가 전부 기적이 됨 (생물, Molecule Man) · 대지가 아닌 손의 카드가 → 그 턴에 처음 뽑은 것이면 공짜로 쓸 수 있다. 덱 맨 위를 정리하는 일이 가장 중요해진다
- 그 턴 처음 뽑은 카드를 공개해 맞으면 한 장 더 (지속, Rowen·Primitive Etchings) · 매 턴 첫 뽑기를 보여 주고 → 기본 대지나 생물이면 한 장을 더 뽑는다
- 한 턴에 두 번째로 뽑으면 터지는 능력 (생물, Tom Paris, Risk-Taker·Data, Exploring Humanity·Dr. Pulaski, Cynical Clinician) · 그 턴의 두 번째 카드를 뽑으면 → 내 생물 전부가 강해지거나, 덱의 싼 주문을 공짜로 쓰거나, 생명을 얻는다. 상대 턴에도 두 장을 뽑으려고 뽑기 주문을 나눠 쓴다
- 한 사람이 뽑는 카드를 모두 공개하게 함 (유물, Booby Trap) · 정한 플레이어는 → 뽑는 카드마다 보여 주어야 한다. 말해 둔 카드를 기다리는 덫이다
- 한 턴에 세 번째로 뽑으면 군대 (지속, Mindless Conscription) · 그 턴의 세 번째 카드를 뽑으면 → 좀비 군대가 커진다
- 뽑은 카드가 대지인지에 따라 회복하거나 다침 (차원, Sea of Sand) · 누구든 뽑은 카드가 대지면 생명 셋을 얻고 → 아니면 셋을 잃는다
- 누가 두 번째로 뽑으면 나도 뽑음 (생물, King T'Challa·Faerie Mastermind·The Unagi of Kyoshi Island) · 다른 사람이 한 턴에 두 번째 카드를 뽑으면 → 내가 한두 장을 뽑는다. 상대의 뽑기 주문이 내 뽑기도 된다
- 상대가 두 번째로 뽑으면 다침 (생물, Princess Irulan Corrino) · 상대가 한 턴에 두 번째 카드를 뽑으면 → 생명 둘을 잃는다
- 상대가 뽑을 때마다 다침 (생물, Sheoldred, the Apocalypse·Scrawling Crawler) · 상대가 한 장 뽑을 때마다 → 생명을 잃는다. 매 턴의 기본 뽑기까지 아프고, 모두가 뽑는 카드가 무기로 바뀐다
- 상대가 뽑을 때마다 나는 더 뽑음 (생물·유물, Consecrated Sphinx·Mind's Eye) · 상대가 한 장 뽑을 때마다 → 두 장을 뽑거나, 값 하나를 내고 한 장을 뽑는다. 사람이 많을수록 손이 넘친다
- 같은 이름을 가진 사람끼리 함께 뽑음 (유물, Wedding Ring) · 같은 이름의 유물을 가진 상대가 자기 턴에 뽑으면 → 나도 한 장 뽑는다. 두 사람이 이득으로 묶인다
- 붙은 상대가 뽑으면 나도 뽑거나 생명을 훔침 (부착, Psychic Possession·Curse of Fool's Wisdom) · 붙은 사람이 뽑을 때마다 → 내가 한 장 뽑거나, 그 사람의 생명 둘이 나에게 온다
- 주문을 쓰면 일곱 장을 억지로 뽑게 함 (지속, Forced Fruition) · 상대가 주문을 쓸 때마다 → 일곱 장을 뽑는다. 선물처럼 보이지만 몇 번이면 덱이 말라 진다
- 뽑을 때마다 이득 (생물, Psychosis Crawler·Queza, Augur of Agonies·Horizon Chimera·Burlfist Oak·Tolarian Kraken) · 내가 한 장 뽑을 때마다 → 상대가 다치거나, 내가 회복하거나, 생물이 커지거나 눕는다. 큰 뽑기 한 번이 그대로 공격이 된다
- 한 턴 두 번째 뽑기에 켜지는 생물 (생물·부착, Tiger-Seal·Jaded Analyst·Mantle of Tides·On the Trail·Steelgaze Griffin) · 그 턴의 둘째 장을 뽑으면 → 다시 서거나, 커지거나, 막기만 하던 생물이 공격할 수 있거나, 부착물이 공짜로 붙거나, 대지를 더 놓는다
- 한 턴 다섯 번째 뽑기에 크게 터짐 (생물, Alandra, Sky Dreamer) · 그 턴의 다섯째 장을 뽑으면 → 이 생물과 내 드레이크들이 손패 수만큼 커진다
- 사라졌다 나타날 때마다 버리고 뽑음 (생물, Teferi's Imp) · 이 생물이 한 턴씩 사라졌다 돌아오며 → 사라질 때 한 장 버리고 나타날 때 한 장 뽑는다
- 상대가 뽑게 만들어 덱을 말리거나 다치게 함 (플레인즈워커, Jace, Memory Adept·Ob Nixilis Reignited) · 마지막 능력으로 → 여럿에게 스무 장씩 뽑게 하거나, 누가 뽑을 때마다 그 상대가 생명 둘을 잃는 문장을 준다

## 6. 손패 장수가 힘이나 조건이 된다

검색어: 손패 수, 빈손, 손이 가득, 비례, 공격력, 손패 차이

- 내 손패 수만큼 모든 생물의 공격력이 깎임 (지속, Meishin, the Mind Cage) · 있는 동안 → 모든 생물의 공격력이 내 손패 장수만큼 줄어든다. 카드를 쓰지 않고 쥐고 있는 것이 방어가 된다
- 상대 손이 비면 벌 (생물·지속, Hollowborn Barghest·Bandit's Talent·Nezumi Shortfang) · 상대 턴 시작에 손패가 없거나 기준보다 적으면 → 생명을 잃는다. Nezumi Shortfang은 모자란 장수만큼 깎는다. 손을 털어 놓고 계속 비워 두게 된다
- 손패 차이만큼 피해 (지속, Dark Suspicions) · 상대 턴 시작에 → 상대 손패가 내 손패보다 많은 만큼 생명을 잃는다
- 손패가 가장 많은 사람에게 넘어가는 생물 (생물, Sokenzan Renegade) · 턴 시작에 손패가 홀로 가장 많은 사람이 있으면 → 그 사람이 이 생물을 가져간다
- 내 손이 비면 상대 손을 통째로 버리게 함 (지속, Brink of Madness) · 턴 시작에 내 손이 비어 있으면 → 이것을 희생하고 상대의 손을 모두 버리게 한다
- 손이 가득하면 회복 (유물, Ivory Crane Netsuke·Ivory Tower·Venser's Journal) · 턴 시작에 손패가 일곱 장 이상이거나 손패 장수에 비례해 → 생명을 얻는다. 카드를 쥐고 버티는 쪽을 밀어 준다
- 나보다 손이 많은 상대마다 단서 (생물, Wojek Investigator) · 턴 시작에 → 손패가 나보다 많은 상대 수만큼 나중에 카드로 바꿀 토큰을 받는다
- 손패 수나 이번 턴 뽑은 수만큼 모두 강해짐 (생물·지속, Multani·Knowledge Is Power) · 있는 동안 → 내 생물 전부가 손패 장수나 이번 턴에 뽑은 장수만큼 커진다. Multani는 공격력만 올린다. 뽑기가 곧 공격력이 된다
- 대지 종류 수만큼 커지는 효과 (주문·생물, Worldly Counsel·Allied Strategies·Voices from the Void·Skywriter Djinn) · 내 대지 가운데 기본 종류가 몇 가지인지 세어 → 뽑기, 버리게 하기, 덱 위 보기의 크기가 정해진다. 색을 많이 섞을수록 세다
- 손패를 두 배로 (주문, Sea Gate Restoration·Live Long and Prosper·Ancient Excavation) · 쓰면 → 지금 손패 수만큼 뽑고, 앞의 둘은 손패 상한도 없앤다. 손이 많을 때 아껴 두었다가 쓴다
- 상대 손패 수만큼 뽑음 (주문, Recurring Insight) · 쓰면 → 상대 손에 있는 만큼 뽑는다. 카드를 쥐고만 있는 상대를 벌한다
- 손패가 뒤지면 되돌아오는 뽑기 (주문, Pulse of the Grid) · 뽑고 버린 뒤 상대 손패가 나보다 많으면 → 이 주문이 손으로 돌아온다
- 손패 수만 한 군대 (주문, Commence the Endgame) · 두 장 뽑고 → 손패 장수 크기의 좀비 군대를 만든다
- 내 손패 수만큼 모두 대지를 희생 (주문, Thoughts of Ruin) · 쓰면 → 모두가 내 손패 장수만큼 대지를 바친다. 손이 가득할 때 쓴다
- 손패가 가장 많은 사람을 따라잡음 (주문, Tales of the Ancestors·Balance of Power) · 가장 많은 손패와의 차이만큼 → 모자란 사람이 뽑는다
- 손패 장수만큼 커지는 부착물 (부착, Empyrial Armor·Righteous Authority·Kagemaro's Clutch) · 붙은 생물은 → 손패 장수만큼 커지거나 작아진다. Righteous Authority는 그 생물 주인의 손을 센다
- 내 편 종족의 가짓수만큼 덱 위를 봄 (생물, Hoshi Sato, Exolinguist) · 들어올 때 내 생물의 종족 가짓수만큼 덱 위를 보고 → 한 장을 가진다. 종족을 다양하게 섞게 된다
- 내 손이 비면 상대가 매 턴 버림 (아바타, Lyzolda, the Blood Witch Avatar) · 턴 끝에 내 손이 비어 있으면 → 상대마다 한 장을 버린다
- 내가 가진 수만큼 덱 위를 봄 (주문, Machinate·Seismic Sense·Pillage the Bog·Skyclave Plunder) · 유물, 대지, 파티 인원의 수만큼 덱 위를 보고 → 한 장에서 세 장을 가진다
- 손에서 보여 준 같은 색 장수만큼 효과 (주문, Scent of Nightshade·Scent of Ivy·Scent of Jasmine) · 정한 색의 손패를 원하는 만큼 공개하면 → 그 장수만큼 생물이 커지거나 줄거나 생명을 얻는다. 카드는 줄지 않지만 손을 들킨다
- 손에 대지 일곱이면 뒤집히는 생물 (생물, Sasaya, Orochi Ascendant) · 손을 공개해 대지가 일곱 이상이면 → 다른 면으로 뒤집힌다. 대지를 놓지 않고 모으게 된다
- 무언가를 센 만큼 대지를 찾음 (주문, Boundless Realms·Traverse the Outlands·Celebrate the Harvest·Harvest Season) · 내 대지 수, 가장 센 공격력, 서로 다른 공격력의 가짓수, 누운 생물 수만큼 → 기본 대지를 찾아 놓는다
- 이름이 다른 대지 수만큼 뽑거나 놓음 (주문, Deep Space Scan·Branching Timeline) · 이름이 서로 다른 내 대지를 세어 → 그만큼 뽑거나, 덱 위 그만큼을 펴서 전장용 카드를 모두 놓는다. 대지를 한 장씩 다르게 넣게 된다
- 손패 장수만큼 한 생물을 키우거나 줄임 (주문·아바타, Inner Calm, Outer Strength·Nightmarish End·Warped Physique·Maro Avatar) · 내 손패 수만큼 → 생물 하나가 커지거나 작아진다
- 상대 손이 비어 있을수록 센 약화 (주문, Flunk) · 생물이 7에서 그 주인의 손패 수를 뺀 만큼 → 작아진다. 손을 다 쓴 상대에게 가장 세다
- 손이 나보다 많으면 되돌아오는 버리기 (주문, Pulse of the Dross) · 버리게 한 뒤에도 상대 손이 더 많으면 → 이 주문이 손으로 돌아온다
- 덱에 남은 생물 수만큼 약한 생물 (생물, Avoided Stairwurm) · 덱에 생물이 남은 만큼 → 작아진다. 덱을 비우거나 생물을 적게 넣어야 커진다
- 손이 비면 풀리는 과제 (지속, Case of the Crimson Pulse) · 손패가 하나도 없으면 사건이 해결되고 → 그 뒤로 매 턴 손을 버리고 두 장을 뽑는다. 손을 빨리 쏟아 낸다
- 내 카드의 색 가짓수만큼 커지는 등장 효과 (생물·지속, Shinestriker·Aurora Awakener·Prismatic Undercurrents) · 전장의 내 카드에 있는 색을 세어 → 그만큼 뽑거나, 덱에서 카드를 놓거나, 대지를 찾는다
- 누군가의 손이 비면 생물이 됨 (지속, Veiled Crocodile) · 어느 플레이어든 손패가 없으면 → 이 부여마법이 생물로 바뀐다
- 상대 손패가 다섯을 넘으면 깎음 (계략 카드, Your Nightmares Are Delicious) · 상대마다 다섯 장이 넘는 만큼 버리고 → 버린 수가 적으면 내가 세 장 뽑는다
- 상대 손패를 따라잡음 (유물 생물, Sandstone Oracle) · 들어올 때 고른 상대가 손이 더 많으면 → 차이만큼 뽑는다. 손을 먼저 쏟아 놓고 낸다
- 버린 손패 수만큼 상대가 희생 (생물, Malfegor) · 들어올 때 손을 모두 버리고 → 버린 장수만큼 상대마다 생물을 희생한다. 손을 아껴 모을수록 세다
- 내 숲 수만큼 덱 위를 봄 (생물, Nessian Game Warden) · 들어올 때 → 숲의 수만큼 덱 위를 보고 생물 하나를 가진다
- 내 색 기호 수만큼 손을 새로 채움 (생물, Clive, Ifrit's Dominant) · 들어올 때 손을 버리면 → 전장의 내 붉은 기호 수만큼 뽑는다
- 손에서 보여 준 검은 카드만큼 약하게 함 (생물, Nightshade Assassin) · 들어올 때 손의 검은 카드를 공개한 수만큼 → 생물 하나를 작게 만든다
- 손이 비었으면 뽑고 아니면 버림 (생물, Flubs, the Fool) · 대지를 놓거나 주문을 쓸 때 손이 비어 있으면 뽑고 → 남아 있으면 버린다. 손을 0장으로 두고 한 장씩 이어 가게 된다
- 손패 수만큼 회복 (주문, Presence of the Wise·Thought Rattle) · 쓰면 → 손패나 손의 쥐 카드마다 생명을 얻는다
- 손에서 보여 준 색 카드 수만큼 효과를 내는 희생 (생물, Martyr of Spores·Martyr of Sands) · 정한 색의 손패를 보여 주고 희생하면 → 장수만큼 생물이 커지거나 그 세 배만큼 회복한다. 손이 가득할 때 쓴다
- 손패 수만큼 덱 위를 정리하거나 버팀 (생물, Descendant of Soramaro·Kitsune Loreweaver) · 값을 내면 → 손패 장수만큼 덱 위 순서를 바꾸거나 체력이 오른다
- 손이 가득하거나 텅 비어야 뽑는 버튼 (유물·지속, Scroll of Origins·Idle Thoughts) · 값을 내면 손패가 일곱 이상이거나, 반대로 하나도 없을 때만 → 한 장 뽑는다
- 손에서 보여 준 색 카드만큼 되풀이하는 효과 (생물, Nightshade Seer·Ivy Seer·Jasmine Seer) · 눕히고 정한 색 손패를 공개한 장수만큼 → 약화, 강화, 회복을 한다. 매 턴 쓸 수 있어 손을 쥐고 있게 된다
- 손패가 많으면 뒤집혀 더 뽑음 (생물, Jushi Apprentice) · 한 장 뽑은 뒤 손이 아홉 장 이상이면 뒤집혀 → 그때부터 손패 수만큼 뽑게 한다
- 속도만큼 대지를 찾음 (지속, Point the Way) · 희생하면 → 전투를 이어 가며 오른 속도 수치만큼 기본 대지를 찾아 놓는다
- 손패 수만 한 크기로 바뀜 (생물, Jolrael, Mwonvuli Recluse·Leonardo da Vinci·Euroakus) · 값을 내면 이번 턴 내 생물들의 크기가 → 손패 장수만큼 되거나 커진다. 작은 생물 여럿과 가득한 손이 한 방이 된다
- 손이 빈 상대에게 생명 열 (생물, Tinybones, Trinket Thief) · 큰 값을 내면 → 손패가 없는 상대마다 생명 열을 잃는다. 버리게 하는 덱의 마무리다
- 희생하면 손패 수만큼 모두 약해짐 (생물, Kagemaro, First to Suffer) · 적은 값과 희생으로 → 모든 생물이 내 손패 장수만큼 작아진다. 손을 쥐고 위협하는 폭탄이다
- 마법사 수만큼 덱 위를 봄 (생물, Information Dealer) · 눕히면 → 전장의 마법사 수만큼 위를 보고 순서를 바꾼다
- 나보다 손이 둘 이상 많은 상대가 있어야 뽑음 (생물, Keeper of the Mind) · 쓸 때 그런 상대를 골라야 → 한 장 뽑는다. 뒤질 때만 돕는다
- 상대 손패 수만큼 값이 드는 뽑기 (유물, Bargaining Table) · 어느 상대의 손패 수만큼 값을 내면 → 한 장 뽑는다. 상대 손이 빌수록 싸다
- 손패 장수가 곧 크기인 생물 (생물, Body of Knowledge·Masumaro, First to Live·Multani, Maro-Sorcerer·Behold the Unspeakable) · 내 손패, 그 두 배, 또는 모두의 손패 합이 → 공격력과 체력이 된다. 카드를 쓰면 작아지므로 쥐고 버틴다
- 상대 손패 장수가 크기인 생물 (생물, Entropic Specter·Adamaro, First to Desire) · 고른 상대나 손이 가장 많은 상대의 손패 수가 → 크기가 된다. 카드를 쥔 상대에게 세고 빈손에는 죽는다
- 손패가 많을수록 작아지는 생물 (생물, Nyxathid·Grim Strider·Enemy of Enlightenment) · 상대나 내 손패 하나마다 → 1씩 작아진다. 그 손을 비워 놓고 때린다
- 이번 턴 뽑은 수가 공격력 (생물, Duelist of the Mind) · 이번 턴 뽑은 장수가 → 공격력이 된다. 뽑기 주문을 공격 턴에 몰아 쓴다
- 이번 턴에 버린 장수만큼 커지는 생물들 (유물, Bicycle Rack) · 혼돈 눈이 나온 턴 동안 → 내 생물마다 이번 턴에 버린 장수만큼 커진다

## 7. 턴이 시작되거나 끝날 때 조건을 확인해 카드를 준다

검색어: 턴 시작, 턴 끝, 매 턴 드로우, 조건부 보상, 손패 채우기

- 이번 턴의 일을 턴 끝에 확인해 뽑기 (생물·지속, Y'shtola, Night's Blessed·Tinybones, Trinket Thief·The Gaffer·Twinblade Assassins·Tippy-Toe, Terrific Partner) · 이번 턴에 누가 생명을 크게 잃었거나, 상대가 버렸거나, 내가 생명을 얻었거나, 생물이 죽었으면 → 턴 끝에 한 장 뽑는다. 매 턴 조건 하나를 반드시 만들게 된다
- 손이 비면 여러 장 채움 (유물·생물, Ghirapur Orrery·Asylum Visitor·Academy at Tolaria West) · 턴 시작이나 끝에 손패가 없으면 → 한 장에서 일곱 장까지 뽑는다. 손을 일부러 다 쓰게 된다
- 저주를 붙인 수만큼 다른 사람들이 뽑음 (부착, Curse of Surveillance) · 붙은 사람의 턴 시작마다 → 그 사람을 뺀 나머지가 붙은 저주 수만큼 뽑는다
- 이번 턴에 쓴 종류 수만큼 뽑음 (생물, April O'Neil, Hacktivist·Hurkyl, Master Wizard) · 턴 끝에 → 이번 턴에 쓴 주문의 종류마다 한 장을 얻는다. Hurkyl은 덱 위 다섯 장에서 같은 종류를 골라 온다. 한 턴에 여러 종류를 섞어 쓰게 된다
- 가장 센 생물이 내 것이면 뽑음 (지속, High Score·Thickest in the Thicket) · 턴 끝에 전장에서 공격력이 가장 높은 생물을 내가 가졌으면 → 한두 장 뽑는다
- 시작 생명보다 높으면 뽑고 아니면 회복 (유물, Cosmos Elixir) · 턴 끝에 생명이 시작값보다 많으면 → 한 장 뽑고, 아니면 생명을 얻는다. 모자란 쪽을 알아서 채운다
- 악마가 있으면 이득, 없으면 손해 (지속, Unholy Annex) · 턴 끝에 한 장 뽑고 → 악마가 있으면 상대가, 없으면 내가 생명을 잃는다
- 생물의 체력 합이 단계를 넘을 때마다 보상이 늘어남 (생물, Betor, Kin to All) · 턴 끝에 내 생물의 체력 합이 10이면 뽑고, 20이면 모두 다시 서고 → 40이면 상대의 생명이 절반이 된다
- 서 있는 대지가 없으면 뽑음 (유물, Well of Discovery) · 턴 끝에 세워 둔 대지가 하나도 없으면 → 한 장 뽑는다. 자원을 남김없이 쓰게 한다
- 남의 카드를 셋 이상 가지면 세 장 뽑음 (생물, Agent of Treachery) · 턴 끝에 내가 다스리는 것 가운데 남의 카드가 셋 이상이면 → 세 장 뽑는다
- 이번 턴에 어떤 일을 하지 않았으면 보상 (생물·유물, Mercadian Atlas·Jem Lightfoote, Sky Explorer·Emergent Haunting) · 이번 턴에 대지를 놓지 않았거나 손에서 주문을 쓰지 않았으면 → 턴 끝에 뽑거나 스스로 생물이 된다. 상대 턴에 쓰는 카드로 덱을 짜게 된다
- 손을 기준 장수까지 채움 (생물·유물, Doctor Octopus, Master Planner·The Ten Rings) · 턴 끝에 손패가 여덟이나 열보다 적으면 → 모자란 만큼 뽑는다. 많이 쓸수록 많이 채운다
- 속도만큼 뽑고 잃음 (생물, The Speed Demon) · 턴 끝에 → 전투를 이어 갈수록 오르는 '속도' 수치만큼 뽑고 같은 만큼 생명을 잃는다
- 원하는 만큼 생명을 내고 그만큼 뽑음 (지속, Necrodominance) · 턴 끝에 → 낸 생명만큼 카드를 뽑는다. 생명이 곧 손패가 된다
- 특정 부류의 수만큼 매 턴 뽑음 (지속·생물, Honden of Seeing Winds·Sanctum of Calm Waters·Graveborn Muse) · 턴 시작에 → 내 신전이나 좀비 수만큼 뽑는다. Graveborn Muse는 같은 만큼 생명도 잃어 많아질수록 위험해진다
- 지난번에 적은 생명보다 줄지 않았으면 뽑음 (지속, Sigarda's Splendor) · 턴 시작에 생명이 지난번 기록 이상이면 → 한 장 뽑고 새로 기록한다. 한 바퀴 동안 맞지 않는 것이 과제가 된다
- 생명이 낮을 때만 돕는 카드 (지속, Convalescent Care) · 턴 시작에 생명이 다섯 이하면 → 생명을 얻고 한 장 뽑는다
- 손을 매 턴 일곱 장까지 채움 (생물, Damia, Sage of Stone) · 턴 시작에 → 일곱에서 모자란 만큼 뽑는다
- 생명을 내고 매 턴 한 장 더 (지속·생물, Phyrexian Arena·Bloodgift Demon) · 턴 시작에 → 한 장 뽑고 생명 하나를 잃는다. 이 계열이 아주 많다
- 남에게 준 내 카드 수만큼 뽑음 (생물, Zedruu the Greathearted) · 턴 시작에 상대가 다스리는 내 카드 수만큼 → 생명을 얻고 뽑는다. 쓸모없거나 해로운 카드를 상대에게 떠넘기게 된다
- 매 턴 두 배로 커지는 거래 (주변 카드, The Keeper of Dark Pacts) · 턴 시작에 생명을 잃고 뽑으며 → 잃는 양과 뽑는 양이 매번 두 배가 된다. 언제 게임을 끝낼지 재게 된다
- 내게 붙은 저주를 상대에게 옮기고 뽑음 (생물, Lynde, Cheerful Tormentor) · 턴 시작에 내게 붙은 저주 하나를 상대에게 옮기면 → 두 장 뽑는다
- 에너지를 모아 매 턴 카드로 바꿈 (생물, Glint-Sleeve Siphoner) · 턴 시작에 '에너지'(플레이어에게 쌓이는 별도 자원) 둘을 내면 → 한 장 뽑고 생명 하나를 잃는다
- 내 것이 전장을 떠난 턴에 뽑음 (생물, West Wind Avatar) · 이번 턴에 내 전장용 카드가 떠났으면 → 턴 끝에 한 장 뽑는다. 희생이나 되돌리기를 매 턴 하나씩 끼운다
- 모든 상대의 뽑기 때 나도 뽑음 (플레인즈워커, Teferi, Who Slows the Sunset) · 마지막 능력 뒤로는 → 상대 턴마다 내 카드가 모두 서고 한 장씩 뽑는다. 남의 턴도 내 턴처럼 된다

## 8. 특정한 일이 일어날 때마다 뽑는다

검색어: 드로우 엔진, 발동 조건, 주문을 쓸 때마다, 들어올 때마다, 희생할 때마다

- 부여마법이 들어올 때마다 뽑거나 버리게 함 (생물, Eidolon of Blossoms·Thoughtrender Lamia·Nessian Wanderer) · 내 부여마법이 들어올 때마다 → 뽑기, 상대 버리기, 덱 위에서 대지 고르기가 일어난다
- 내 생물을 겨누는 주문마다 뽑음 (생물, Triton Fortune Hunter·Ms. Marvel, Kamala Khan·Ashiok's Adept·Chorus of the Tides) · 내가 쓴 주문이 이 생물이나 내 생물을 겨누면 → 뽑기, 상대 버리기, 덱 위 보기가 일어난다. 싼 강화 주문이 전부 카드 바꾸기가 된다
- 한 턴에 두 번째 주문을 쓰면 뽑음 (생물, Alphinaud Leveilleur·Shiko and Narset, Unified) · 이번 턴의 두 번째 주문에 → 한 장 뽑는다. Shiko and Narset은 대상을 겨눈 주문이면 대신 베낀다. 싼 주문을 두 장씩 묶어 쓰게 된다
- 미리 말한 이름의 주문을 쓰면 두 장 (이야기, Medomai's Prophecy) · 앞 장에서 이름을 정해 두고 이번 턴 처음 그 주문을 쓰면 → 두 장 뽑는다. 마지막 장에서는 모두의 덱 맨 위를 본다
- 다시 서면 뽑음 (생물, Sphinx's Disciple) · 누웠다가 다시 설 때마다 → 한 장 뽑는다. 살려서 공격을 마치거나 다른 방법으로 눕히게 된다
- 대지를 놓을 때마다 뽑음 (생물·유물, Tatyova, Benthic Druid·Aesi, Tyrant of Gyre Strait·Seer's Sundial·Rydia, Summoner of Mist) · 내 대지가 들어올 때마다 → 뽑거나, 값을 내고 뽑거나, 한 장을 바꾼다. 대지가 더는 꽝이 아니게 된다
- 주문을 쓰거나 베낄 때마다 뽑음 (생물, Archmage Emeritus·Quandrix Apprentice) · 순간마법이나 집중마법을 쓰거나 복사할 때마다 → 뽑거나 덱 위 세 장에서 대지를 고른다. 값싼 주문을 이어 쓰면 손이 줄지 않는다
- 손이 아닌 곳에서 쓴 주문마다 뽑음 (주문·생물, Surge of Brilliance·Osgood, Operation Double) · 묘지, 추방, 덱에서 쓴 주문마다 → 한 장이나 단서를 얻는다
- 그 턴 처음 내 효과의 대상이 되면 손을 바꿈 (생물, Whiskerquill Scribe·Veteran Guardmouse) · 매 턴 처음 내 주문이나 능력이 겨누면 → 한 장을 버리고 뽑거나 덱 위를 본다
- 생물이 들어올 때마다 뽑음 (생물·지속, Mentor of the Meek·Garruk's Packleader·Kavu Lair·Woodland Liege·Temur Ascendancy) · 정한 크기나 종족의 생물이 들어올 때마다 → 뽑거나 값을 내고 뽑는다. 작은 것만 세는 카드와 큰 것만 세는 카드가 있어 덱의 크기를 한쪽으로 몬다
- 이번 턴 들어오는 생물마다 뽑음 (주문, Beck·Rite of Harmony) · 쓴 턴 동안 → 생물이 들어올 때마다 한 장 뽑는다. 토큰을 쏟아 내기 직전에 쓴다
- 상대가 내 것을 겨눌 때마다 뽑음 (지속·생물, Shapers' Sanctuary·Surrak, Elusive Hunter·Battle Mammoth·Reparations) · 상대가 내 생물이나 카드를 대상으로 하면 → 한 장 뽑는다. 제거를 당해도 손해가 아니게 된다
- 공격력과 체력이 같은 생물마다 뽑음 (유물, Symmetry Matrix) · 그런 생물이 들어올 때 값 하나를 내면 → 한 장 뽑는다
- 손으로 돌아올 때마다 값을 내고 뽑음 (생물, Azorius Aethermage) · 내 카드가 손으로 돌아오고 값 하나를 내면 → 한 장 뽑는다
- 누가 주문을 쓰든 내가 뽑음 (생물·계략 카드, Niv-Mizzet, Parun·Mine Is the Only Truth) · 모든 사람의 주문마다 → 내가 한 장 뽑는다. 상대가 막으려고 쓰는 주문도 내 손이 된다
- 유물이나 부여마법이 들어올 때마다 뽑거나 다듬음 (지속·생물, Fateful Discovery·Tanglespan Lookout·Skyswimmer Koi·Contraband Kingpin) · 내 유물이나 부착물이 들어올 때마다 → 뽑거나, 뽑고 버리거나, 덱 위를 본다
- 상대가 특정 색 주문을 쓰면 뽑음 (지속, Insight·Freyalise's Charm·Leshrac's Sigil) · 상대가 정한 색 주문을 쓸 때마다 → 뽑거나, 값을 내고 뽑거나, 값을 내고 그 손에서 골라 버리게 한다. 상대 덱에 따라 전혀 다른 힘을 낸다
- 상대 주문에 반응해 뽑음 (생물, Nezahal, Primal Tide·Hermit of the Natterknolls·Mangara, the Diplomat·Ghostly Pilferer) · 상대가 생물 아닌 주문, 내 턴의 주문, 한 턴의 두 번째 주문, 손이 아닌 곳의 주문을 쓰면 → 한 장 뽑는다. 상대가 정상적으로 놀기를 망설인다
- 내 턴에 상대가 잃은 생명만큼 뽑음 (생물, Kefka, Court Mage) · 내 턴에 상대가 생명을 잃을 때마다 → 그 수만큼 뽑는다. 공격 한 번이 큰 손이 된다
- 가장 센 생물이 들어오면 그 주인이 뽑음 (생물, Selvala, Heart of the Wilds) · 다른 어떤 생물보다 센 생물이 들어오면 → 그 주인이 한 장 뽑는다. 상대도 받을 수 있다
- 같은 이름이 들어올 때마다 뽑음 (생물, Gladewalker Ritualist) · 같은 이름의 생물이 또 들어오면 → 한 장 뽑는다. 네 장을 다 넣게 된다
- 낮과 밤이 바뀔 때마다 (생물·유물, Obsessive Astronomer·Firmament Sage·The Celestus) · 판 전체의 낮과 밤이 서로 바뀌면 → 뽑거나 손을 다듬는다
- 붙은 생물이 누우면 뽑음 (부착, Betrayal) · 붙은 생물이 누울 때마다 → 내가 한 장 뽑는다. 상대 생물에 붙이면 공격하기를 망설인다
- 죽지 않고 떠나면 뽑음 (생물, Dour Port-Mage) · 내 다른 생물이 죽지 않고 전장을 떠나면 → 한 장 뽑는다. 손으로 되돌리기나 추방이 이득이 된다
- 반지가 유혹할 때마다 뽑거나 손을 바꿈 (생물, Gandalf, Friend of the Shire·Sauron, the Dark Lord·Call of the Ring) · '반지의 유혹'으로 운반자를 고르면 → 뽑거나, 손을 버리고 네 장을 새로 뽑는다. 앞의 카드는 다른 생물을 골라야 듣는다
- 누울 때마다 뽑거나 손을 바꿈 (생물, Fallowsage·Mechan Navigator·Hangar Scrounger·Wylie Duke, Atiin Hero) · 이 생물이 누우면 → 한 장 뽑거나 뽑고 버린다. 공격 말고 다른 비용으로 눕혀도 된다
- 나를 겨누면 상대가 손해인 생물 (생물, Tenured Concocter·Altanak, the Thrice-Called) · 상대가 이 생물을 대상으로 하면 → 내가 한 장 뽑는다
- 생물에 겹쳐 합칠 때마다 효과 (생물, Dreamtail Heron·Cavern Whisperer·Migratory Greathorn·Pouncing Shoreshark) · 다른 생물 위나 아래에 겹쳐 하나로 합치면 → 뽑기, 버리게 하기, 대지 찾기가 난다.
- 한 턴에 두 번째로 일어나면 뽑음 (생물, South Pole Voyager) · 동맹이 들어올 때마다 회복하고 → 그 턴 두 번째면 한 장 뽑는다. 두 명씩 묶어 내게 된다
- 한 번뿐인 능력을 쓸 때마다 뽑음 (탈것·생물, Rangers' Refueler·Vizier of the Anointed) · 게임에 한 번 쓰는 능력이나 묘지에서 되살리는 능력을 쓰면 → 한 장 뽑는다
- 정한 부류의 주문을 쓸 때마다 뽑음 (생물·지속·유물, Beast Whisperer·Enchantress's Presence·Vedalken Archmage·Vanquisher's Banner·Reki, the History of Kamigawa) · 생물, 부여마법, 유물, 전설, 고른 종족의 주문을 쓰면 → 한 장 뽑는다. 덱을 그 부류로만 채우면 손이 줄지 않는다. 이 계열이 아주 많다
- 덱과 종족이 겹치지 않으면 뽑음 (생물, Menagerie Curator) · 덱에 같은 종족이 남아 있지 않은 생물을 쓰면 → 한 장 뽑는다. 종족이 하나씩만 겹치지 않게 덱을 짠다
- 이번 턴 쓰는 생물마다 뽑음 (주문, Glimpse of Nature) · 쓴 턴 동안 → 생물 주문마다 한 장 뽑는다. 값이 거의 없는 생물을 한 턴에 쏟아 낸다
- 대상을 겨눈 수만큼 뽑음 (생물, Voracious Bibliophile) · 대상이 있는 주문을 쓰면 → 그 대상의 수만큼 뽑는다. 여럿을 겨누는 주문이 큰 뽑기가 된다
- 상대 턴에 주문을 쓰면 뽑음 (생물, Voracious Tome-Skimmer·Wavebreak Hippocamp·Gustha Ebbasdotter) · 남의 턴에 주문을 쓰면 → 뽑거나, 뽑고 덱 위에 돌려놓는다. 내 턴에는 아무것도 안 하고 기다리게 된다
- 주문을 쓸 때마다 한두 장 (지속, Song of Creation·Moderation·The Endstone) · 주문을 쓸 때마다 → 뽑는다. The Endstone은 대지를 놓아도 뽑는다
- 생물 둘을 눕혀 뽑음 (생물, Raff, Weatherlight Stalwart) · 주문을 쓸 때 서 있는 생물 둘을 눕히면 → 한 장 뽑는다
- 그 턴 몇 번째 주문인지로 뽑음 (생물·지속, Jori En, Ruin Diver·Tuvasa the Sunlit·Discreet Retreat) · 한 턴의 첫 부여마법이나 무법자 주문, 또는 둘째 주문이면 → 한 장 뽑는다. 여러 턴에 나눠 쓰거나 둘씩 묶어 쓴다
- 한 턴에 자원 넷째를 쓰면 손을 바꿈 (생물, Byway Barterer) · 그 턴에 쓴 자원이 모두 넷이 되면 → 손을 버리고 두 장을 뽑을 수 있다
- 생명을 얻을 때마다 뽑음 (생물·유물·지속, Drogskol Reaver·Marina Vendrell's Grimoire·Well of Lost Dreams·Niv-Mizzet, Ghost Counsel) · 생명을 얻을 때마다 → 한 장, 또는 얻은 만큼 뽑는다. 값이나 얻은 생명을 도로 내야 하는 것도 있다
- 생명을 잃을 때마다 뽑음 (생물, Vilis, Broker of Blood·Shadowheart, Sharran Cleric) · 내가 생명을 잃으면 → 잃은 만큼, 또는 내 턴에 한 장 뽑는다. 생명을 내는 비용이 전부 뽑기가 된다
- 카드를 쓸 때마다 한 장 (지속, Null Profusion) · 카드를 한 장 쓸 때마다 → 한 장 뽑는다.
- 희생할 때마다 뽑음 (지속·생물, Dragon Appeasement·Kels, Fight Fixer·Narci, Fable Singer·Tecton, Malignant Ruin) · 내가 생물, 부여마법 등을 바칠 때마다 → 뽑거나 값을 내고 뽑는다
- 네 가지 원소 행동을 할 때마다 뽑고 다 하면 변신 (생물, Avatar Aang) · 물, 땅, 불, 바람을 다룰 때마다 한 장 뽑고 → 한 턴에 넷을 모두 했으면 뒤집힌다
- 지휘관이 돌아올 때마다 뽑음 (지속, Myth Unbound) · 대표 카드가 어디서든 대기 구역으로 돌아가면 → 한 장 뽑는다
- 내가 겨눠 주면 뽑는 생물 (생물, Stormchaser Drake·Fugitive Druid) · 내 주문이나 부착물이 이 생물을 겨누면 → 한 장 뽑는다

## 9. 무언가를 센 만큼 뽑는다

검색어: 비례 드로우, 개수 세기, 생물 수, 공격력만큼, 버린 만큼

- 한 종족의 수만큼 뽑음 (주문, Harmonized Crescendo·Pact of the Serpent) · 종족을 하나 고르고 → 전장에 있는 그 수만큼 뽑는다. Pact of the Serpent는 같은 만큼 생명을 잃어 상대를 끝내는 데도 쓴다
- 생명을 맞바꾸고 잃은 만큼 뽑음 (생물, Mister Negative) · 들어올 때 상대와 생명을 바꿀 수 있고 → 그 때문에 잃은 만큼 뽑는다. 내 생명이 높아도 낮아도 쓸모가 있다
- 부순 수만큼 뽑는 싹쓸이 (주문, Death Begets Life·Overwhelming Forces·Dregs of Sorrow) · 생물을 한꺼번에 부수고 → 부순 수만큼 뽑는다
- 이번 턴에 죽은 생물 수만큼 뽑는 제거 (주문, Deadly Embrace·Chain Assassination·Body Count) · 이번 턴에 죽은 생물마다 → 한 장씩 뽑는다. 전투가 끝난 뒤에 쓰게 된다
- 이번 턴에 버린 만큼 뽑거나 회복 (주문, Change of Fortune·Dihada's Ploy·Dream Salvage) · 이번 턴에 나나 상대가 버린 장수만큼 → 뽑거나 생명을 얻는다. 먼저 버리는 카드들을 몰아 쓴 뒤 마무리로 쓴다
- 무언가를 세어 그 수만큼 뽑음 (주문, Airborne Aid·Flow of Ideas·Collective Unconscious·Golden Ratio·Borrowing 100,000 Arrows) · 내 종족, 대지, 생물, 서로 다른 공격력, 상대의 누운 생물을 세어 → 그만큼 뽑는다. 상대가 공격한 뒤처럼 수가 가장 클 때를 고른다
- 이번 턴에 쓴 주문만큼 뽑음 (주문, Lock and Load) · 한 장 뽑고 → 이번 턴에 쓴 다른 순간마법과 집중마법마다 한 장을 더 뽑는다
- 가장 센 생물의 크기만큼 뽑음 (주문, Rishkar's Expertise·Last March of the Ents·Soul's Majesty·Life's Legacy) · 내 생물 하나의 공격력이나 체력만큼 → 뽑는다. Life's Legacy는 그 생물을 희생한다. 응답으로 생물이 죽으면 헛일이 된다
- 상대가 받은 수만큼 나도 받음 (주문, Cut a Deal·Syphon Mind) · 상대가 한 장씩 뽑거나 버린 뒤 → 그 사람 수만큼 내가 뽑는다. 사람이 많을수록 좋다
- 빼앗은 생물 수만큼 뽑음 (이야기, The Horus Heresy) · 내가 다스리지만 주인이 아닌 생물마다 → 한 장 뽑는다
- 거듭제곱으로 뽑음 (주문, Mathemagics) · 값을 하나 올릴 때마다 → 뽑는 수가 두 배로 뛴다. 상대 덱을 한 번에 말릴 수도 있다
- 쓴 뒤 덱에 섞이는 큰 뽑기 (주문, Blue Sun's Zenith·Beacon of Tomorrows) · 낸 값만큼 뽑거나 턴을 한 번 더 얻고 → 묘지 대신 덱에 섞인다. 긴 게임에서 되풀이해 쓴다
- 지휘관을 여러 번 불러냈으면 더 뽑음 (주문, Commander's Insight) · 이번 게임에 정해진 대표 카드를 쓴 횟수만큼 → 더 뽑는다
- 희생시킨 생물의 공격력만큼 뽑음 (주문, Twisted Justice) · 상대가 생물 하나를 바치면 → 그 공격력만큼 뽑는다
- 고른 종족이나 센 것만큼 뽑는 등장 효과 (생물, Pol Jamaar, Illusionist·Regal Force·Edgar, King of Figaro·Karn, Gilded Guardian) · 들어올 때 → 내 생물, 유물, 신전, 부착물, 색 가짓수처럼 정한 것을 세어 그만큼 뽑는다. 다 깔아 놓고 마지막에 낸다
- 이번 턴에 죽은 내 생물 수만큼 뽑음 (생물, Liliana's Standard Bearer) · 들어올 때 → 이번 턴에 내 쪽에서 죽은 생물마다 한 장 뽑는다. 싹쓸이를 당한 직후에 낸다
- 상대를 세는 등장 뽑기 (생물, Voice of Many·Inspired Sphinx·Pygmy Kavu) · 나보다 생물이 적은 상대, 상대의 수, 상대의 검은 생물을 세어 → 그만큼 뽑는다. 사람이 많거나 특정 상대일 때 크다
- 손을 네 장까지 채우는 등장 효과 (생물, Krang, Master Mind) · 들어올 때 손패가 넷보다 적으면 → 모자란 만큼 뽑는다
- 덱 위에 남긴 만큼 뽑고 생명을 잃음 (생물, Starving Revenant) · 들어올 때 위 두 장을 보고 묘지로 보내지 않은 카드마다 → 한 장 뽑고 생명 셋을 잃는다. 카드와 생명을 그 자리에서 저울질한다
- 종족이나 유물 수만큼 뽑고 생명을 잃음 (생물, Champion of Dusk·Imskir Iron-Eater·Be'lakor, the Dark Master) · 들어올 때 → 흡혈귀나 악마, 유물의 절반을 센 만큼 뽑고 같은 만큼 생명을 잃는다. 무리가 커지면 목숨을 건 뽑기가 된다
- 생물이나 색의 수만큼 뽑고 잃거나 얻음 (주문, Minions' Murmurs·Sanguimancy·Camaraderie·First Family) · 내 생물, 색 기호, 이번 턴에 쓴 주문의 색을 세어 → 그만큼 뽑고 생명을 잃거나 얻는다
- 희생한 생물의 크기로 뽑고 회복 (주문, Momentous Fall) · 생물 하나를 바쳐 → 공격력만큼 뽑고 체력만큼 생명을 얻는다. 죽을 생물에 맞춰 쓴다
- 이번 턴에 다친 상대 수만큼 뽑음 (플레인즈워커, Kaito, Bane of Nightmares) · 충성도를 쓰지 않고 → 이번 턴에 생명을 잃은 상대마다 한 장 뽑는다. 공격한 뒤에 쓴다
- 체력만큼 뽑고 공격력만큼 버림 (생물, Felothar the Steadfast) · 다른 생물을 바치면 → 체력만큼 뽑고 공격력만큼 버린다. 체력만 높은 벽 생물이 가장 좋다
- 색이나 이름 가짓수만큼 뽑는 버튼 (유물·생물, Chromatic Orrery·Soul of Ravnica·All-Fates Scroll·Intelligence Bobblehead) · 큰 값을 내면 → 내 카드의 색, 이름이 다른 대지, 같은 부류의 유물 수만큼 뽑는다
- 내 편을 세어 매 턴 뽑는 버튼 (생물·유물, Sea Gate Loremaster·Riptide Director·Staff of Eden, Vault's Key) · 눕히면 → 동맹이나 마법사의 수, 또는 내가 가진 남의 카드 수만큼 뽑는다

## 10. 조건을 갖추거나 값을 더 내면 뽑기나 덤이 붙는다

검색어: 조건부 드로우, 추가 비용, 등장 효과, 선택지, 기본 드로우, 버튼

- 내 주요 단계에 쓰면 덤 (주문, Arrester's Admonition) · 상대 턴에도 쓸 수 있지만 내 주요 단계에 쓰면 → 한 장을 더 뽑는다. 기습과 이득 가운데 하나를 고르게 된다
- 공격력이 서로 다른 생물 셋이면 뽑음 (주문, Might of the Old Ways) · 생물의 공격력이 세 가지 이상이면 → 한 장 뽑는다. 크기를 겹치지 않게 늘어놓게 된다
- 조건이 맞으면 한 장이 덤으로 붙는 주문 (주문, Surge of Thoughtweft·Ambitious Assault·Nissa's Defeat·Filigree Fracture·Dismantling Blow) · 강화하거나 부순 뒤 특정 종족이 있거나, 대상이 특정 색이거나, 값을 더 냈으면 → 한두 장을 더 뽑는다
- 버린 카드와 종류가 다른 카드를 무작위로 얻음 (주문, Anguished Recollection) · 한 장을 버리면 → 그것과 종류가 겹치지 않는 카드 두 장이 덱에서 무작위로 손에 온다. 무엇을 버리는지로 무엇을 받을지를 정한다
- 다음 턴에 늦게 뽑음 (주문, Balduvian Rage) · 다른 효과를 내고 → 다음 턴 시작에 한 장을 뽑는다. 같은 구조의 작은 주문이 수십 장 있다
- 한 장 뽑기에 작은 덤 (주문, Blindblast·Deduce·Serum Visions·Tune the Narrative·Growth Spiral) · 한 장 뽑고 → 덱 위 보기, 단서, 에너지, 손의 대지 놓기 같은 덤이 붙는다. 본 효과 끝에 한 장 뽑는 문구를 가진 카드가 수백 장이다
- 뽑으면서 자원도 돌려받음 (주문, Frantic Search·Pore Over the Pages·Urban Evolution·Eureka Moment) · 뽑은 뒤 → 대지를 다시 세우거나 대지를 하나 더 놓는다. 사실상 값이 줄어든다
- 짝이 되는 것이 없으면 도로 버림 (주문, Tezzeret's Ambition·Artificer's Epiphany) · 뽑은 뒤 유물이 하나도 없으면 → 한 장을 버린다
- 생명이 다섯 이하면 덤 (주문, Spell Snuff) · 생명이 위태로우면 → 본 효과에 한 장이 더 붙는다
- 장마다 효과가 바뀌며 뽑아 주는 이야기 카드 (이야기, The Modern Age·Song of Eärendil·The Bath Song·Summon: Anima) · 매 턴 한 장(章)씩 넘어가며 → 뽑고 버리기, 덱 위 보기, 생명 내고 뽑기를 차례로 한다. 다음 턴에 무엇이 올지 서로 안다
- 버린 장수의 두 배로 단서 (이야기, Tamiyo Meets the Story Circle) · 원하는 만큼 버리면 → 버린 장마다 단서 둘을 얻는다. 손패를 나중에 쓸 카드로 바꿔 둔다
- 손에 대지가 없으면 대지를 끼워 줌 (주문, Bounty of the Deep) · 손에 대지가 없으면 대지와 다른 카드를 하나씩 → 있으면 대지 아닌 카드 둘을 무작위로 얻는다. 모자란 것을 알아서 채운다
- 어떤 색 자원으로 냈는지에 따라 다른 효과 (주문, River's Grasp) · 파랑을 냈으면 생물을 되돌리고 검정을 냈으면 손에서 골라 버리게 하고 → 둘 다 냈으면 둘 다 한다
- 생물이 가장 많으면 한 장 더 가짐 (주문, Advice from the Fae) · 위 다섯 장을 보고 → 누구보다 생물이 많으면 둘을, 아니면 하나를 가진다
- 최고 속도에 이르러야 켜지는 능력 (대지·생물·유물, Avishkar Raceway·Gas Guzzler·Starting Column) · 상대 생명을 깎으며 턴마다 오르는 속도가 최대가 되면 → 버리거나 희생해 뽑는 능력이 열린다
- 덱 위 X장을 펴서 한 종류를 모두 가짐 (주문, Enshrined Memories·Animist's Awakening·Lair Delve) · 낸 값만큼 공개해 → 생물은 전부 손으로, 또는 대지는 전부 전장으로 간다. 값이 클수록 한 번에 많이 얻는다
- 내 것이 떠난 턴에 덱 위를 뒤집어 놓음 (지속·생물, Aid from the Cowl·Silkweaver Elite) · 이번 턴에 내 전장 카드가 떠났으면 → 덱 맨 위 전장용 카드를 놓거나 한 장 뽑는다
- 덱 위를 정리한 뒤 맨 위가 맞으면 뽑음 (주문, Track Down·Elven Farsight·Nissa's Revelation) · 위 몇 장을 정리하고 맨 위를 공개해 → 생물이나 대지면 뽑는다. Nissa's Revelation은 나온 생물의 공격력만큼 뽑고 체력만큼 회복한다
- 덱 위를 정리한 뒤 뽑는 기본 주문 (주문, Introduction to Prophecy·Behold the Multiverse·Read the Bones) · 덱 위 두 장을 보고 싫은 것은 밑으로 보낸 다음 → 한두 장 뽑는다
- 무작위로 받은 둘이 싫으면 한 번 더 (주문, Choice of Fortunes·Seek New Knowledge) · 덱에서 무작위 두 장을 받고 → 싫으면 덱에 섞고 다시 두 장을 받거나, 손에서 한 장을 덱 밑으로 보낸다
- 누운 채 살아남으면 보상 (생물, Kona, Rescue Beastie·House Cartographer·Rip, Spawn Hunter) · 공격한 뒤 둘째 주요 단계에 누워 있으면 → 손의 카드를 공짜로 놓거나, 대지를 찾거나, 덱 위에서 여러 생물을 가진다. 살아남을 공격만 골라 하게 된다
- 강화 주문에 붙은 조건부 한 장 (주문, Thoughtweft Charge·Compleat Devotion·Peppersmoke·Chilling Trap) · 생물을 키우거나 줄이고 → 특정 종족이 있거나 이번 턴에 생물이 들어왔으면 한 장 뽑는다. 조건이 없는 변형은 덱 위 한 장을 본다
- 내 생물이 싸움에서 이기면 뽑음 (주문, Skyshroud Ambush) · 내 생물과 상대 생물을 싸우게 해 → 내 쪽이 이기면 한 장 뽑는다
- 아무에게나 뽑게 하되 생명을 함께 깎음 (주문, Blood Pact·Damnable Pact·Monumental Corruption·Peer into the Abyss) · 한 사람이 뽑은 만큼 생명을 잃는다 → 나에게 쓰면 뽑기, 생명이 적은 상대에게 쓰면 마무리가 된다. Peer into the Abyss는 덱의 절반을 뽑고 생명 절반을 잃게 한다
- 무언가 전장을 떠난 턴에 켜지는 보상 (생물·주문, Voidforged Titan·Axavar, Fate Thief·Hymn of the Faller) · 이번 턴에 대지 아닌 카드가 떠났거나 '워프'로 주문을 썼으면 → 뽑거나, 상대 덱의 카드를 훔친다. 누구의 것이 떠나도 된다
- 들어올 때 한 장 뽑는 카드 (생물·유물·탈것·부착, Quantum Riddler·Instant Ramen·Hulldrifter·Lofty Dreams) · 전장에 놓으면 → 한 장 이상 뽑는다. 내놓아도 손이 줄지 않는다. 이 계열이 아주 많다
- 단계가 오르면 뽑거나 찾는 직업 카드 (지속, Wizard Class·Monk Class·Artificer Class·Cool but Rude) · 값을 내 다음 단계로 올리면 → 뽑기, 되돌리기, 유물 찾기, 아무 카드 찾기가 난다
- 낸 색에 따라 등장 효과가 켜짐 (생물, Deceit·Vibrance·Wistfulness) · 쓸 때 정한 색 자원을 둘 냈으면 → 색마다 다른 효과가 난다. 두 색을 다 넣으면 둘 다 터진다
- 제물을 바쳐야 뽑는 등장 효과 (생물, Buzzard-Wasp Colony·K'un-Lun Warrior) · 들어올 때 유물, 생물, 손패 하나를 바치면 → 한 장 뽑는다
- 무작위 셋 가운데 하나 (생물, Klement, Novice Acolyte) · 다른 모습으로 특화하면 → 덱에서 무작위로 온 전장용 카드 셋 가운데 하나를 갖는다
- 손에서 썼고 짝이 있으면 복사됨 (주문, Banish into Fable) · 손에서 썼을 때 유물이 있으면 한 번, 부여마법이 있으면 또 한 번 → 복사해 대상을 새로 고른다
- 쓰는 순간 뽑는 거대 생물 (생물, Kozilek, Butcher of Truth·Nulldrifter·Wretched Gryff·Hydroid Krasis·Kozilek, the Great Distortion) · 쓴 순간 이미 → 두 장이나 네 장을 뽑거나 손을 일곱 장까지 채운다. 생물이 막혀도 카드는 남는다
- 시련을 마치고 희생되면 보상 (부착·생물, Ordeal of Thassa·Ordeal of Erebos·Daemogoth Woe-Eater) · 희생되는 순간 → 뽑거나 대지를 찾거나 상대가 버린다. 일부러 희생할 기회를 찾는다
- 방의 문을 열면 효과 (지속, Meat Locker·Derelict Attic·Bottomless Pool·Central Elevator) · 두 칸으로 나뉜 방 카드의 문을 값을 내고 열면 → 뽑기, 되돌리기, 다른 이름의 방 찾기가 한 번 난다. 한 카드를 두 번에 나눠 산다
- 죽은 생물이 없으면 모두 희생 (생물, Gravelighter) · 들어올 때 이번 턴에 죽은 생물이 있으면 한 장 뽑고 → 없으면 모두 생물 하나를 희생한다
- 추가 값을 안 내면 도로 버림 (생물, Sphinx of Lost Truths) · 들어올 때 세 장 뽑고 → 쓸 때 값을 더 내지 않았으면 세 장 버린다
- 낸 색 두 개마다 효과가 되풀이됨 (생물, Bladecoil Serpent) · 쓸 때 낸 검정 둘마다 상대가 버리고 파랑 둘마다 내가 뽑는다 → 값을 크게 낼수록 여러 번 난다
- 상대가 특정 색 주문을 쓴 턴에 내면 이득 (생물, Sandstalker Moloch) · 이번 턴 상대가 파랑이나 검정 주문을 썼으면 → 덱 위 네 장에서 하나를 가진다. 한 상대만 노리고 넣는 카드다
- 가장 센 생물에 붙이면 뽑음 (부착, Historian's Wisdom) · 붙인 생물의 공격력이 전장에서 가장 높으면 → 한 장 뽑는다
- 더 낸 값마다 다른 등장 효과 (생물, Thunderscape Battlemage·Sunscape Battlemage·Ana Battlemage·Citanul Woodreaders·Tourach, Dread Cantor) · 쓸 때 정한 추가 값을 냈으면 → 버리게 하기, 뽑기, 되돌리기가 붙는다. 초반에는 작은 생물로, 나중에는 이득을 붙여 쓴다
- 손에서 직접 써야만 터지는 대형 효과 (생물, Dread Cacodemon·Wakening Sun's Avatar·Deathbringer Regent·Cyclone Summoner·Iname as One) · 손에서 제값으로 썼을 때만 → 상대 생물 전멸, 다른 종족 전멸, 전부 되돌리기, 덱에서 꺼내기가 난다. 묘지나 덱에서 공짜로 내보내는 편법을 막는다
- 정한 것을 갖추면 켜지는 등장 효과 (생물, Rhox Meditant·Beastbond Outcaster·Kami of Terrible Secrets·Resistance Squad·Loan Shark) · 들어올 때 특정 색, 큰 생물, 유물과 부여마법, 같은 종족을 가졌거나 이번 턴 주문을 둘 이상 썼으면 → 한 장 뽑는다
- 같은 이름이 이미 있으면 뽑음 (생물, Faerie Miscreant) · 들어올 때 같은 이름의 다른 생물을 가졌으면 → 한 장 뽑는다
- 대지를 다 쓰지 않아야 뽑음 (생물, Nantuko Shaman) · 들어올 때 내 대지가 하나도 누워 있지 않으면 → 한 장 뽑는다. 다른 때에 미리 값을 치러 둔 카드라 가능하다
- 용을 보여 주면 뽑음 (생물, Orator of Ojutai) · 쓸 때 손의 용을 보여 주거나 용이 있었으면 → 한 장 뽑는다
- 손을 다듬으면 이어서 되돌림 (생물, Psychic Pickpocket·Obscura Interceptor) · 들어올 때 한 장 뽑고 버리는 '모의'를 하고 → 이어서 카드나 쓰는 중인 주문 하나를 손으로 돌린다
- 생물을 바쳐 그 크기만큼 회복하고 뽑음 (생물, Disciple of Bolas·Disciple of Freyalise) · 들어올 때 다른 생물을 희생하면 → 그 공격력만큼 생명을 얻고 뽑는다
- 덱에서 가장 흔한 종족을 하나 끌어옴 (생물·유물, Faceless Agent·Adherent's Heirloom) · 들어올 때 → 내 덱에 가장 많은 종족의 생물이 무작위로 하나 손에 온다. 한 종족으로 짜면 원하는 것이 온다
- 생물을 바쳐 아무나 두 장 뽑고 다치게 함 (생물, Unscrupulous Contractor) · 들어올 때 생물 하나를 바치면 → 고른 사람이 두 장 뽑고 생명 둘을 잃는다
- 상대보다 생명이 많으면 한 장 더 (주문, Survival Cache) · 회복한 뒤 어느 상대보다 생명이 많으면 → 한 장 뽑는다
- 쓰고 나면 덱 밑으로 가는 회복 (주문, Sanguine Sacrament) · 낸 값의 두 배만큼 회복하고 → 묘지가 아니라 덱 밑으로 간다
- 한 번짜리 약속을 받아 둠 (주문, Illuminating Lash) · 쓰면 다음에 생물 아닌 주문을 쓸 때 한 장 뽑는 약속이 플레이어에게 남고 → 한 번 쓰이면 사라진다
- 턴마다 한 번 뽑는 동료 카드 (플레인즈워커, Jace, Arcane Strategist·Teferi, Hero of Dominaria·Ob Nixilis Reignited·Liliana Vess) · 내 턴마다 능력 하나를 골라 → 충성도를 올리며 작게 뽑거나 버리게 하고, 충성도를 써서 큰 효과를 낸다. 공격받으면 충성도가 줄어 지켜야 한다
- 범죄를 저질렀으면 덜 버림 (플레인즈워커, Oko, the Ringleader) · 두 장 뽑고 두 장 버리되 → 이번 턴 상대를 겨눴으면 한 장만 버린다
- 없앨 수 없는 규칙을 남기는 마지막 능력 (플레인즈워커, Nissa, Vital Force·Chandra, Chill of Compliance·Tezzeret, Betrayer of Flesh·Huatli, Radiant Champion·Tyvar Kell) · 충성도를 많이 쓰면 게임 끝까지 남는 문장을 받아 → 대지, 주문, 생물, 유물 등 정한 일마다 한 장씩 뽑는다
- 유물과 부여마법을 다 가지면 두 장 (대지, Roadside Reliquary) · 희생하면 유물이 있을 때 한 장, 부여마법이 있을 때 한 장 → 둘 다 있으면 두 장 뽑는다
- 대표 카드의 색 수만큼 생명을 내고 뽑음 (대지, War Room) · 눕히고 지휘관의 색 수만큼 생명을 내면 → 한 장 뽑는다. 색이 적은 덱에 유리하다
- 자신을 덱에 섞고 세 장 뽑음 (생물, Gandalf, Wandering Wizard) · 값을 내면 → 주인이 이 생물을 덱에 섞고 세 장 뽑는다. 나중에 다시 만난다
- 값을 내고 한 장 뽑는 버튼 (생물·유물·대지, Benalish Heralds·Bloodfire Mentor·Botanical Plaza·Trackhand Trainer·Tower of Fortunes) · 눕히거나 값을 내면 → 한 장 이상 뽑거나, 뽑고 버리거나, 덱 위를 본다. 할 일이 없는 턴을 카드로 바꾼다. 값만 다른 카드가 백 장이 넘는다
- 뽑아서 대지면 갖고 아니면 버림 (생물, Fa'adiyah Seer) · 눕히면 한 장 뽑아 공개하고 → 대지가 아니면 버린다
- 몇 가지 가운데 골라 쓰는 카드 (주문·생물, Mystic Confluence·Izzet Charm·Primal Command·Kolaghan's Command·Rankle, Master of Pranks) · 쓸 때 뽑기, 되돌리기, 버리게 하기, 덱에서 찾기 같은 선택지 가운데 정한 수를 골라 → 고른 것만 난다. 한 장이 여러 상황의 답이 된다
- 다음 턴 시작에 늦게 받는 세 장 (주문, Library of Lat-Nam) · 두 선택지 가운데 하나로 → 다음 턴 시작에 세 장을 뽑거나 지금 원하는 카드를 찾는다

## 11. 덱 위를 들여다보고 고르거나 순서를 바꾼다

검색어: 덱 조작, 예언, 덱 위 보기, 순서 바꾸기, 덱 밑으로 보내기, 섞기

- 종류를 외치고 덱 위에서 그 종류를 모두 가짐 (생물, Alrund, God of the Cosmos) · 턴 끝에 카드 종류를 하나 말하고 덱 위 두세 장을 공개해 → 그 종류는 모두 손으로, 나머지는 덱 밑으로 간다
- 매 턴 덱 맨 위를 보고 맞으면 가짐 (유물·지속, Herald's Horn·Cabaretti Ascendancy·Into the Wilds·Mayael the Anima Avatar) · 턴 시작에 덱 맨 위가 정한 종족, 생물, 대지이면 → 손이나 전장으로 온다. 아니면 그대로 두거나 밑으로 보낸다. 덱 구성을 한쪽으로 몰게 된다
- 덱 위 둘을 정리하다 희생해서 가져옴 (지속, Preferred Selection) · 턴 시작마다 덱 위 두 장을 보고 하나를 밑으로 보내거나 → 값을 내고 이것을 희생해 하나를 가진다
- 덱에서 나온 생물의 두 배 크기가 됨 (생물, Amplifire) · 턴 시작에 덱을 뒤져 처음 나온 생물의 → 공격력과 체력의 두 배가 다음 턴까지 자기 크기가 된다
- 상대의 다음 카드를 보고 밑으로 보냄 (지속, Precognition) · 턴 시작에 상대 덱 맨 위를 보고 → 싫으면 덱 밑으로 보낸다. 상대의 좋은 뽑기를 막는다
- 매 턴 덱 위 세 장의 순서를 바꿈 (지속, Mirri's Guile) · 턴 시작에 → 위 세 장을 원하는 순서로 놓는다
- 덱 위에서 한 종족을 모두 가짐 (주문, For the Ancestors) · 종족을 고르고 위 여섯 장을 봐서 → 그 종족은 몇 장이든 손에 넣는다
- 대지냐 아니냐를 골라 다음 것을 가짐 (주문, Abundant Harvest) · 대지와 대지 아닌 것 가운데 하나를 말하고 덱을 뒤져 → 처음 나온 그 종류를 가진다. 모자란 쪽을 반드시 채운다
- 다른 효과 끝에 덱 위를 살짝 봄 (주문·지속, Expose to Daylight·Drown in Sorrow·Mystic Redaction·Oath of Jace) · 본 효과를 마치거나 턴이 시작되면 → 덱 위 한두 장을 보고 그대로 두거나 밑으로 보낸다. 되풀이해 나오는 덤 문구다
- 덱 맨 위가 같은 종족이면 덤 (생물, Sensation Gorger·Squeaking Pie Grubfellows·Nightshade Schemers) · 턴 시작에 덱 맨 위가 이 생물과 같은 종족이면 → 상대 버리기, 피해, 회복, 모두 손 갈기가 일어난다. 종족을 몰아 넣을수록 자주 터진다
- 덱 위 몇 장에서 하나를 고르고 나머지는 밑으로 (주문, Impulse·Dig Through Time·Stock Up·Drawn from Dreams) · 위에서 셋에서 일곱 장을 보고 → 한두 장을 손에, 나머지는 덱 밑으로 보낸다. 뽑기보다 질이 좋은 대신 나머지는 멀어진다
- 덱 위에서 정한 종류만 가질 수 있음 (주문, Commune with Nature·Ancient Stirrings·Peer Through Depths·Forging the Anchor·Lead the Stampede) · 위 몇 장 가운데 → 생물, 대지, 무색, 유물, 주문처럼 정한 종류만 공개하고 가진다. 덱을 한 종류로 몰수록 헛손질이 없다. 뒤의 둘은 맞는 카드를 몇 장이든 가진다
- 상대 덱 위를 주무름 (주문, Ransack·Visions·Portent·Tahngarth's Glare) · 상대 덱 위 몇 장을 보고 → 순서를 바꾸거나 밑으로 보내거나 섞게 한다. Tahngarth's Glare는 상대도 내 덱에 같은 일을 한다
- 생명을 내며 마음에 들 때까지 다시 봄 (주문, Lim-Dûl's Vault) · 위 다섯 장이 싫으면 생명 하나를 내고 밑으로 보낸 뒤 다음 다섯 장을 본다 → 마음에 드는 다섯 장을 덱 위에 원하는 순서로 둔다
- 같은 이름을 모두 가짐 (주문, Stroke of Luck) · 위 네 장에서 하나를 골라 → 이름이 같은 것을 다 가지고 장수만큼 생명을 잃는다
- 대지는 전장에, 아니면 다른 카드를 손에 (주문, Planar Genesis·Zimone's Experiment) · 위 몇 장에서 → 대지면 바로 놓고, 생물이나 다른 카드면 손에 넣는다. 자원과 카드 가운데 모자란 쪽을 고른다
- 싫으면 밑으로 보내고 다시 쓰는 뽑기 (주문, Petals of Insight) · 위 세 장을 보고 → 그대로 뽑거나, 밑으로 보내고 이 주문을 손으로 돌려받는다. 자원만 있으면 원하는 것이 나올 때까지 되풀이한다
- 동료가 들어올 때마다 다음 뽑기를 동료로 채움 (생물, Munda, Ambush Leader) · '동맹'이 들어올 때마다 위 네 장을 보고 → 동맹은 덱 위에, 나머지는 밑에 둔다
- 원하는 것이 나올 때까지 덱을 뒤집음 (주문, Treasure Hunt·Open the Way·Recross the Paths·Genesis Storm·Fathom Trawl) · 정한 종류가 나올 때까지 공개해 → 그것을 놓거나 가진다. Treasure Hunt는 대지가 아닌 것이 나올 때까지 나온 전부를 손에 넣어 대지를 잔뜩 넣은 덱에서 한 번에 큰 손을 만든다
- 들어올 때 덱 위에서 정한 종류를 가짐 (생물·유물·지속, Growing Rites of Itlimoc·Eclipsed Flamekin·Dragonologist·Thundertrap Trainer) · 들어오면 위 네다섯 장을 보고 → 생물, 정한 종족, 주문 같은 정한 종류 하나를 가진다
- 함께 온 종족만 덱 위에서 가짐 (생물, Tajuru Paragon) · 추가 값을 냈으면 위 여섯 장에서 → 이 생물과 종족이 겹치는 카드 하나를 가진다. 이 생물은 온갖 종족을 겸한다
- 들어올 때 덱 위 순서를 짬 (생물·대지, Inkfathom Divers·Halimar Depths·Pondering Mage·Architects of Will) · 들어오면 → 위 서너 장을 원하는 순서로 놓는다. Architects of Will은 상대 덱에도 쓸 수 있다
- 한 종족은 몇 장이든 가짐 (생물, Karumonix, the Rat King·Kaalia, Zenith Seeker) · 들어올 때 덱 위 몇 장에서 → 쥐를 모두 가지거나, 천사와 악마와 용을 하나씩 가진다
- 덱 위 네 장에서 같은 종족을 모두 가짐 (생물, Goblin Ringleader·Sylvan Messenger·Brass Herald·Enlistment Officer) · 들어올 때 위 네 장을 공개해 → 정한 종족은 모두 손으로, 나머지는 밑으로 간다. 한 종족으로 덱을 채울수록 한 장이 서너 장 몫을 한다
- 종류나 색 짝마다 한 장씩 가짐 (생물, Atraxa, Grand Unifier·Niv-Mizzet Reborn) · 들어올 때 위 열 장을 공개해 → 카드 종류마다, 또는 두 색의 짝마다 하나씩 손에 넣는다. 덱에 여러 종류를 고루 넣게 된다
- 한 종류를 몽땅 가짐 (생물, Marina Vendrell·Torsten, Founder of Benalia) · 들어올 때 위 일곱 장에서 → 부여마법이나 생물과 대지를 전부 손에 넣는다
- 들어올 때 덱 위를 정리함 (생물·지속, Biolume Egg·Cryptic Annelid·Omen of the Sea·Llanowar Empath) · 들어오면 위 한두 장 이상을 보고 싫은 것을 밑으로 보낸다 → 맨 위가 생물이면 갖거나 이어서 뽑는 변형이 있다. 이 문구를 가진 카드가 수십 장이다
- 원하는 카드를 다음 뽑기로 올려 둠 (대지·유물·생물, Fertile Thicket·Planar Atlas·Silhana Wayfinder) · 들어올 때 위 네다섯 장에서 대지나 생물 하나를 → 덱 맨 위에 두고 나머지는 밑으로 보낸다. 손이 아니라 다음 뽑기를 정한다
- 들어온 생물의 크기만큼 덱 위를 정리 (지속, Cream of the Crop) · 내 생물이 들어올 때마다 공격력만큼 덱 위를 보고 → 하나만 위에 두고 나머지는 밑으로 보낸다. 다음 뽑기를 늘 고른다
- 들어온 것과 종류가 같으면 덱 위를 가짐 (생물, Amareth, the Lustrous) · 내 카드가 들어올 때 덱 맨 위를 봐서 → 종류가 겹치면 손에 넣는다
- 덱 위를 볼 때마다 이득 (생물, Matoya, Archon Elder·Celeborn the Wise·Elvish Mariner·Flamespeaker Adept) · 덱 위를 보고 정리할 때마다 → 뽑거나, 본 장수만큼 커지거나 눕힌다. 덤이던 문구가 주력이 된다
- 덱 위를 정리하고 맨 위가 대지면 놓음 (생물, Galadriel of Lothlórien) · 덱 위를 정리한 뒤 맨 위를 공개해 → 대지면 전장에 놓는다. 대지를 위에 남겨 두면 거의 확실하다
- 눕히며 낸 값만큼 덱 위에서 한 부류를 모두 가짐 (생물, Depala, Pilot Exemplar) · 누울 때 원하는 만큼 값을 내면 → 그 수만큼 공개해 난쟁이와 탈것을 전부 손에 넣는다
- 덱 위를 훑는 장수가 늘어남 (지속, Enhanced Surveillance) · 덱 위를 보고 묘지로 거르는 효과마다 → 두 장을 더 본다
- 상대의 다음 뽑기를 매 턴 심사함 (플레인즈워커, Jace, the Mind Sculptor) · 턴마다 한 사람의 덱 맨 위를 보고 → 밑으로 보낼 수 있다. 상대가 좋은 카드를 뽑지 못하게 가둔다
- 값 하나로 덱 위 세 장을 늘 다시 짬 (유물, Sensei's Divining Top) · 값 하나마다 → 위 세 장의 순서를 바꾼다. 덱을 섞는 수단이 있으면 매번 새 세 장을 본다
- 눈 표시 카드면 매 턴 가짐 (대지, Scrying Sheets) · 눕히면 덱 맨 위를 봐서 → 눈 카드면 손에 넣는다. 대지까지 눈 카드로 바꾸게 된다
- 덱을 섞는 것이 전부인 능력 (유물 생물·지속, Myr Mindservant·Soothsaying) · 값을 내면 → 덱을 섞는다. 덱 위에 싫은 카드가 보일 때 털어 낸다
- 덱 맨 위를 밑으로 치우는 버튼 (유물, Crown of Convergence) · 값을 낼 때마다 → 맨 위 카드를 밑으로 보낸다. 다음에 뽑을 카드가 바뀐다
- 아무의 덱이나 섞게 하는 버튼 (생물, Soldier of Fortune·Boggart Forager) · 값을 내면 → 한 사람의 덱을 섞는다. 상대가 덱 위에 올려 둔 카드를 날린다
- 뽑고 스스로 덱 위로 올라감 (유물, Sensei's Divining Top) · 눕히면 한 장 뽑고 → 자신은 덱 맨 위로 간다. 부서지려 할 때 피하고 다음에 다시 뽑는다

## 12. 덱에서 원하는 카드를 찾는다

검색어: 검색, 서치, 튜터, 같은 이름, 종족 찾기, 덱에서 전장으로

- 뽑기 대신 원하는 카드를 찾게 함 (지속·생물, Mornsong Aria·Maralen of the Mornsong Avatar) · 뽑기 단계마다 생명을 잃고 → 덱에서 원하는 카드를 손에 넣는다. Maralen은 낸 생명만큼 덱 위를 보고 한 장을 고른다
- 매 턴 생명을 내고 다음 카드를 정함 (생물, Bringer of the Black Dawn) · 턴 시작에 생명 둘을 내면 → 덱에서 원하는 카드를 찾아 맨 위에 둔다
- 자기를 바쳐 정해진 종족을 찾음 (생물, Blood Speaker·Ratcatcher) · 턴 시작에 → 이것을 희생하거나 그냥 덱에서 악마나 쥐를 찾아 손에 넣는다
- 다른 이름의 저주를 매 턴 이어 붙임 (부착, Curse of Misfortunes) · 턴 시작마다 덱에서 아직 붙지 않은 이름의 저주를 찾아 → 같은 사람에게 붙인다. 종류를 다양하게 넣게 된다
- 공격하면 덱에서 찾는 '과시' (생물, Varragoth, Bloodsky Sire·Horizon Seeker) · 이번 턴에 공격한 생물이 값을 내면 → 카드를 찾아 덱 맨 위에 두거나 대지를 손에 넣는다. 위험한 공격을 하게 만든다
- 전장에 있는 것과 같은 이름을 덱에서 다섯까지 (주문, Clarion Ultimatum) · 내 카드 다섯을 골라 → 저마다 같은 이름을 덱에서 찾아 놓는다
- 상대 덱에서 같은 이름을 빼앗아 놓음 (주문, Mimeofacture) · 상대의 전장 카드 하나를 골라 → 그 상대의 덱에서 같은 이름을 찾아 내 것으로 놓는다
- 손을 다 버리고 원하는 세 장을 찾음 (주문, Behold the Beyond) · 손을 모두 버리고 → 덱에서 아무 카드 셋을 골라 가진다. 손을 비운 뒤 쓰면 벌칙이 없다
- 부여마법을 찾아 덱 맨 위에 (생물, Moon-Blessed Cleric) · 들어올 때 → 부여마법 하나를 찾아 다음에 뽑을 자리에 둔다
- 모두가 덱에서 같은 수만큼 찾음 (주문, New Frontiers·Weird Harvest·Incoming!) · 각자 → 대지나 생물을 정한 수만큼 찾는다. Incoming!은 덱의 전장용 카드를 원하는 만큼 전부 놓는다. 준비한 쪽만 크게 쓴다
- 내 생물마다 같은 이름을 하나씩 더 (주문, Doubling Chant) · 전장의 생물마다 → 같은 이름의 카드를 덱에서 찾아 놓는다. 같은 카드를 겹쳐 넣게 된다
- 상대의 누운 카드와 같은 이름을 그 덱에서 빼앗음 (주문, Dichotomancy) · 상대의 누운 카드마다 → 그 상대 덱에서 같은 이름을 찾아 내 것으로 놓는다
- 이야기 도중에 필요한 카드를 찾아 줌 (이야기, War of the Last Alliance·The Cruelty of Gix·Binding the Old Gods·The Huntsman's Redemption) · 정한 장에 이르면 → 전설 생물, 아무 카드, 대지 등을 덱에서 찾는다. The Huntsman's Redemption은 생물 하나를 희생해야 한다
- 정해진 주문 둘을 쓴 턴에 짝을 불러냄 (주문, Sift Through Sands) · 이번 턴에 이름이 정해진 두 주문을 먼저 썼으면 → 이름이 정해진 거대한 생물을 덱에서 꺼내 놓는다. 세 장짜리 암호가 된다
- 생명과 생물을 바쳐 무엇이든 찾음 (생물, Razaketh, the Foulblooded) · 생명 둘과 다른 생물 하나를 바칠 때마다 → 원하는 카드를 손에 넣는다. 횟수 제한이 없다
- 손의 카드와 같은 이름을 찾음 (주문, Infernal Tutor) · 손에서 한 장을 공개하고 → 덱에서 이름이 같은 카드를 찾아 가진다
- 이름이 정해진 동료를 바쳐 큰 생물을 부름 (생물, Urborg Panther·Kyscu Drake) · 이름이 정해진 생물들과 자신을 희생하면 → 덱에서 이름이 정해진 큰 생물을 꺼내 놓는다. 조각을 다 모으는 합체다
- 상대 덱에서 가져와 내 전장에 (주문, Bribery·Acquire·Eternal Dominion) · 상대 덱을 뒤져 → 생물, 유물 등 하나를 내 것으로 놓는다. 상대의 가장 센 카드가 내 카드가 된다
- 덱 위 3분의 1에서만 찾음 (주문, Assemble the Team) · 덱 전체가 아니라 위에서 3분의 1만 보고 → 원하는 카드를 가진다
- 찾은 카드를 덱 위에 쌓아 둠 (주문, Insidious Dreams·Imperial Seal·Worldly Tutor·Long-Term Plans) · 원하는 카드를 찾아 → 손이 아니라 덱 맨 위나 셋째에 둔다. 싼 대신 뽑을 때까지 기다리거나 다른 뽑기와 이어야 한다. Insidious Dreams는 여러 장을 순서까지 정한다
- 아무 카드나 찾음 (주문, Illicit Shipment·Grim Tutor·Gamble) · 덱에서 원하는 카드를 손에 넣는다 → 값이 싸면 생명을 잃거나 무작위로 한 장을 버린다. Gamble은 방금 찾은 카드가 버려질 수도 있다
- 정한 종류만 찾음 (주문, Demonic Counsel·Sarkhan's Triumph·Merchant Scroll·Eladamri's Call·Trapmaker's Snare·Knowing) · 종족, 색, 생물, 함정, 여러 색처럼 정한 조건에 맞는 카드를 → 손에 넣는다. 조건이 좁을수록 싸다
- 덱의 생물을 바로 전장에 (주문, Natural Order·Savage Order·Dragonstorm) · 정한 색이나 종족의 생물을 → 찾아서 값 없이 놓는다. 가장 비싼 생물 한두 장만 덱에 넣어 두게 된다
- 색마다 한 장씩 다섯 장 (주문, Conflux) · 다섯 색의 카드를 하나씩 → 덱에서 모두 찾아 손에 넣는다
- 낸 값만큼 아무 카드나 (주문, Diabolic Revelation·Fervent Mastery) · 값을 낸 수만큼, 또는 셋까지 → 원하는 카드를 찾는다. Fervent Mastery는 그 뒤 무작위로 세 장을 버린다
- 전장의 생물과 같은 이름을 셋까지 찾음 (주문, Pack Hunt) · 생물 하나를 골라 → 같은 이름의 카드를 덱에서 셋까지 손에 넣는다
- 여러 장을 한꺼번에 찾되 이름은 달라야 함 (주문, Three Dreams·Shared Summons·Reach the Horizon) · 부착물, 생물, 대지를 → 이름이 서로 다른 것으로만 두세 장 찾는다
- 생물 셋을 골라 앞으로 뽑을 순서를 정함 (주문, Congregation at Dawn) · 생물 셋을 찾아 → 덱 맨 위에 원하는 순서로 놓는다
- 내 전설 생물과 색이 같은 카드를 찾음 (주문, Ringsight) · '반지의 유혹'(내 생물 하나를 점점 강하게 하는 단계)을 진행하고 → 전설 생물과 색을 공유하는 카드를 찾는다
- 들어올 때 대지나 카드를 찾음 (생물·유물·탈것, Wild Crocodile·Jeskai Monument·Marshals' Pathcruiser·Curse-Marred Demon) · 들어오면 → 기본 대지를 손에 넣거나, 아무 카드나 찾고 무작위로 한 장 버린다
- 한 장을 버려야 생물이나 부여마법을 찾음 (생물, Formidable Speaker·Pia, Aether Ascetic) · 들어올 때 한 장을 버리면 → 원하는 생물이나 부여마법을 찾는다. 남는 카드를 딱 맞는 카드로 바꾼다
- 자기와 같은 이름을 몇 장이든 찾음 (생물, Andromedan Automatons) · 들어올 때 → 같은 이름의 카드를 덱에서 원하는 만큼 손에 넣는다. 한 장이 여러 장이 된다
- 작은 생물 둘을 찾음 (생물, Calmwater Mentor) · 들어올 때 → 공격력이 작은 생물 둘까지 손에 넣는다. 작아도 쓸모 있는 생물을 골라 넣어 둔다
- 같은 이름을 덱에서 하나 더 불러냄 (부착, Gigantiform) · 추가 값을 냈으면 → 같은 이름을 덱에서 찾아 바로 놓는다
- 이름이 다른 용 다섯을 찾음 (생물, Tiamat) · 직접 썼으면 → 이름이 서로 다른 용을 다섯까지 손에 넣는다
- 종족 무리를 덱 위에 줄 세움 (생물, Goblin Recruiter·Dwarven Recruiter) · 들어올 때 같은 종족을 몇 장이든 찾아 → 덱 맨 위에 원하는 순서로 쌓는다. 앞으로의 뽑기를 모두 정해 놓고 한 번에 뽑는 카드와 엮는다
- 작은 생물만 찾아 줌 (생물, Imperial Recruiter) · 들어올 때 → 공격력 둘 이하의 생물을 손에 넣는다. 작지만 핵심인 생물을 불러온다
- 붙일 부착물을 찾아 바로 붙임 (생물, Auratouched Mage) · 들어올 때 이 생물에 붙을 수 있는 부착물을 찾아 → 값 없이 붙인 채 놓는다. 그 사이 죽었으면 대신 손에 온다
- 들어올 때 무엇이든, 또는 정한 종류를 찾음 (생물, Rune-Scarred Demon·Goblin Matron·Faerie Harbinger·Forerunner of the Legion·Myr Kinsmith) · 들어오면 → 아무 카드나 정한 종족을 찾아 손에 넣거나 덱 맨 위에 둔다. 덱 위에 두는 쪽은 뽑을 때까지 한 턴을 기다린다
- 값을 내면 같은 이름을 줄줄이 불러옴 (생물, Llanowar Sentinel) · 들어올 때 값을 내면 → 같은 이름을 덱에서 찾아 놓는다. 그것이 들어올 때 또 부른다
- 이름이 정해진 짝을 찾아옴 (생물, Alpine Houndmaster·Silver Surfer, Galactus's Herald·Asmoranomardicadaistinaculdacar) · 들어올 때 → 이름이 딱 정해진 다른 카드를 손에 넣는다. 두 장이 한 벌이 된다
- 적어 둔 이름이나 전장의 이름을 찾음 (생물, Smuggler Captain·Pattern Matcher·Embermage Goblin) · 들어올 때 → 드래프트에서 적어 둔 이름, 내 다른 생물과 같은 이름, 또는 자기와 같은 이름을 찾는다
- 약한 생물이나 막기만 하는 생물을 찾음 (생물, Recruiter of the Guard·Shield-Wall Sentinel) · 들어올 때 → 체력 둘 이하이거나 공격 못 하는 생물을 손에 넣는다
- 조건이 맞으면 손으로, 아니면 덱 위로 (생물, Loyal Inventor) · 들어올 때 유물을 찾아 → 암살자가 있으면 손에, 없으면 덱 맨 위에 둔다
- 말해 둔 이름이 들어오면 나머지도 찾음 (음모 카드, Secret Summoning) · 게임 전에 정한 이름의 생물이 들어오면 → 같은 이름을 덱에서 몇 장이든 손에 넣는다
- 주문을 쓸 때마다 덱에서 찾음 (생물, Tallowisp·Karametra, God of Harvests·Momir Vig, Simic Visionary) · 정한 주문이나 생물을 쓰면 → 부착물, 대지, 다음에 뽑을 생물을 찾는다
- 미리 정한 두 이름이 서로를 부름 (음모 카드, Summoner's Bond) · 정한 두 이름 가운데 한 생물을 쓰면 → 다른 이름의 생물을 덱에서 찾는다
- 덱을 뒤지는 동안 덱에서 바로 쓸 수 있음 (생물, Panglacial Wurm) · 내가 덱을 찾아보는 중이면 → 이 생물을 덱에서 직접 쓸 수 있다. 덱에 있을 때만 듣는 드문 카드다
- 플레인즈워커를 바쳐 다른 하나를 꺼냄 (주문, Entrust the Spark) · 하나를 희생하면 → 덱에서 다른 플레인즈워커를 바로 놓는다. 거의 다 쓴 것을 새것으로 바꾼다
- 턴마다 정해진 카드를 찾음 (플레인즈워커, Nissa Revane·Liliana of the Dark Realms·Koth, Fire of Resistance) · 턴마다 → 이름이 정해진 생물을 덱에서 놓거나 정한 대지를 손에 넣는다
- 한 종족을 덱에서 전부 놓음 (플레인즈워커, Nissa Revane·Sarkhan, Dragonsoul) · 마지막 능력으로 → 엘프나 용을 덱에 있는 만큼 모두 전장에 놓는다
- 이름난 무리를 한꺼번에 불러냄 (유물, Realmbreaker, the Invasion Tree) · 큰 값을 내고 희생하면 → 덱의 정한 종족을 모두 전장에 놓는다
- 희생해 부여마법이나 정한 종족을 찾음 (지속, Sterling Grove·From Beyond) · 스스로 희생하면 → 부여마법을 덱 맨 위에 두거나 정한 종족을 손에 넣는다
- 같은 이름을 덱에서 하나씩 꺼냄 (생물, Whisper Squad) · 값을 내면 → 같은 이름의 카드를 덱에서 전장으로 놓는다. 네 장이 한 장처럼 이어진다
- 찾고 무작위로 하나 버리는 버튼 (지속, Wild Research) · 값을 내면 순간마법이나 부여마법을 찾아 손에 넣고 → 무작위로 한 장을 버린다. 방금 찾은 것이 버려질 수 있어 손을 두껍게 하고 쓴다
- 희생한 생물과 같은 이름을 다시 찾음 (아바타, Viridian Zealot Avatar) · 생물을 바쳐 유물이나 부여마법을 부수고 → 같은 이름의 카드를 덱에서 손에 넣는다. 네 번까지 끊기지 않는다
- 이름난 짝을 덱에서 꺼내는 버튼 (생물, Bogbrew Witch·Dragonstorm Forecaster) · 눕히면 → 이름이 정해진 두 카드 가운데 하나를 찾아 놓거나 가진다. 셋이 모여야 제 몫을 하는 조합이다
- 세 가지 색 생물을 바쳐 거대한 하나를 부름 (생물, Demon's Herald·Dragon's Herald·Angel's Herald) · 정한 세 색의 생물을 하나씩 희생하면 → 이름이 정해진 거대 생물을 덱에서 꺼낸다
- 종족을 매 턴 덱에서 꺼내는 생물 (생물, Moggcatcher·Seahunter·Skyshroud Poacher·Sliver Overlord) · 값을 내고 눕히면 → 정한 종족의 전장용 카드를 덱에서 바로 놓거나 손에 넣는다. 덱 전체가 손처럼 된다
- 손의 생물과 같은 이름을 찾음 (대지, Assembly Hall) · 손의 생물을 공개하면 → 같은 이름의 카드를 덱에서 손에 넣는다
- 같은 이름 여섯을 바쳐 악마를 부름 (생물, Shadowborn Apostle) · 같은 이름의 생물 여섯을 희생하면 → 덱의 악마를 바로 놓는다. 같은 카드를 여섯 넘게 넣는 덱이 된다
- 큰 값을 내고 무엇이든 매 턴 찾음 (유물·대지, Planar Portal·Planar Bridge·Eye of Ugin) · 값을 많이 내고 눕히면 → 아무 카드나 손에 넣거나 전장용 카드를 바로 놓는다. 늦은 때에 매 턴 답을 꺼낸다
- 둘을 바쳐 덱의 생물을 놓음 (생물, Magus of the Order) · 자신과 다른 녹색 생물을 희생하면 → 덱의 녹색 생물을 바로 놓는다
- 셋을 바쳐 덱에서 꺼냄 (유물·생물, Tamiyo's Journal·Kuldotha Forgemaster·Lifespinner) · 단서, 유물, 정령 셋을 희생하면 → 아무 카드나 찾거나, 유물이나 전설 정령을 바로 놓는다. 잡동사니 셋을 핵심 하나로 바꾼다
- 대기 구역의 대표 카드를 손으로 (대지·주문, Command Beacon·Road of Return) · 희생하거나 쓰면 → 지휘관을 대기 구역에서 손에 넣는다
- 무리 다섯을 눕혀 덱에서 하나 꺼냄 (유물, Myr Turbine) · 같은 종족 다섯을 눕히면 → 덱에서 그 종족을 바로 놓는다
- 매 턴 전설 카드를 찾음 (생물, Captain Sisay) · 눕히면 → 전설 카드 아무거나 손에 넣는다
- 유물 생물을 바치게 하고 유물을 꺼내 줌 (생물, Arcum Dagsson) · 유물 생물 하나의 주인이 그것을 희생하고 → 덱에서 생물 아닌 유물을 찾아 놓는다. 내 싼 토큰에 쓴다
- 신을 덱에 있는 대로 모두 놓음 (대지, The World Tree) · 다섯 색을 모두 둘씩 내고 희생하면 → 신 카드를 몇 장이든 덱에서 놓는다

## 13. 덱에서 대지를 찾아 자원을 늘리거나 채운다

검색어: 대지, 자원 가속, 따라잡기, 기본 대지, 대지 파괴

- 상대보다 대지가 적으면 턴마다 대지를 찾음 (생물·지속, Keeper of the Accord·Oath of Lieges) · 상대가 나보다 대지가 많으면 → 덱에서 기본 대지를 찾아 놓는다. Oath of Lieges는 모두에게 똑같이 적용된다
- 상대 대지가 더 많으면 대지 세 장을 찾음 (지속, Land Tax) · 턴 시작에 상대가 나보다 대지가 많으면 → 기본 대지를 셋까지 찾아 손에 넣는다. 일부러 대지를 늦게 놓게 된다
- 특수 대지를 부수고 기본 대지로 갈아 줌 (주문, From the Ashes·Price of Freedom) · 기본이 아닌 대지를 부수고 → 주인은 부서진 수만큼 기본 대지를 덱에서 찾는다. 기본 대지를 넣지 않은 사람만 크게 다친다
- 부순 대신 주인에게 대지를 줌 (주문, Assassin's Trophy·Erode·Cleansing Wildfire) · 상대 것을 부수면 → 그 주인이 덱에서 기본 대지를 찾아 놓는다. 싸고 확실한 제거의 대가다. 일부러 내 대지를 겨누어 자원을 불리기도 한다
- 부수면서 내 대지를 늘림 (주문, Deathsprout·Frenzied Tilling·Mwonvuli Acid-Moss) · 생물이나 대지를 부수고 → 내 덱에서 대지 하나를 놓는다. 대지를 부수면 격차가 두 배로 난다
- 뒤지고 있을 때만 대지를 채워 줌 (주문, Gift of Estates·Edge of Autumn·Scouting Hawk) · 상대 대지가 더 많거나 내 대지가 넷 이하면 → 덱에서 대지를 찾는다. 후공에게 힘이 된다
- 모든 대지가 기본 대지로 취급됨 (생물, Rootpath Purifier) · 전장과 덱의 내 대지가 → 기본 대지로 여겨진다. 기본 대지만 찾던 카드들이 아무 대지나 찾게 된다
- 대지를 바쳐 대지를 더 많이 찾음 (주문, Scapeshift·Planar Engineering·Cycle of Renewal·Crop Rotation·Nahiri's Lithoforming) · 내 대지를 희생하면 → 같은 수나 그 이상의 대지를 덱에서 놓거나 뽑는다. Scapeshift는 원하는 대지로 전부 갈아 끼워 대지가 들어올 때의 효과를 한꺼번에 터뜨린다
- 기본 대지를 찾는 기본 주문 (주문, Beneath the Sands·Farseek·Brave the Wilds·Rampaging Growth·Attune with Aether) · 대지 하나를 덱에서 → 전장에 놓거나 손에 넣는다. 회복, 에너지, 단서, 대지를 생물로 만들기 같은 덤이 붙은 변형이 많다
- 종류마다 하나씩 대지를 모두 찾음 (주문, Gaea's Balance·Shard Convergence) · 기본 대지 종류마다 하나씩 → 한꺼번에 놓거나 가진다. 모든 색을 쓸 길이 열린다
- 대지를 원하는 만큼 덱 위에 쌓음 (주문, Scouting Trek) · 기본 대지를 몇 장이든 찾아 → 섞은 덱 맨 위에 둔다. 덱에서 대지를 걷어 내 한꺼번에 처리하는 데도 쓴다
- 대지 둘을 찾아 하나는 놓고 하나는 손에 (주문, Kodama's Reach·Migration Path·Nissa's Renewal·Reshape the Earth) · 대지를 둘에서 열까지 찾아 → 전장에 놓거나 손과 나눈다. 앞선 자원으로 큰 카드를 일찍 쓴다
- 부수고 그 수만큼 대지를 찾음 (생물, Shai-Hulud·Sylvan Primordial) · 들어올 때 상대 카드들을 부수고 → 부순 수나 당한 사람 수만큼 대지를 찾아 놓는다. 여럿이 할수록 크다
- 대지가 적은 사람만 채워 줌 (생물, Scholarship Sponsor) · 들어올 때 → 가장 많은 사람과의 차이만큼 각자 기본 대지를 찾아 놓는다
- 상대보다 대지가 적으면 대지를 찾는 생물 (생물, Knight of the White Orchid·Loyal Warhound·Claim Jumper) · 들어올 때 상대 대지가 더 많으면 → 대지 하나를 찾아 놓는다. 후공이거나 뒤처졌을 때 따라잡는다
- 들어오자마자 희생되어 대지를 찾는 대지 (대지, Brokers Hideout) · 들어오면 스스로 희생되고 → 정한 종류의 기본 대지를 찾아 놓고 생명 하나를 얻는다. 세 색 가운데 필요한 쪽을 고른다
- 앞선 사람 수만큼 대지를 찾음 (생물, Oreskos Explorer) · 들어올 때 나보다 대지가 많은 사람 수만큼 → 평원을 찾아 손에 넣는다
- 들어올 때 대지를 찾아 놓는 생물 (생물, Wood Elves·Quirion Trailblazer·Topiary Stomper·Springbloom Druid) · 들어오면 → 덱에서 대지를 전장에 놓는다. 몸이 남는 대지 찾기다. Springbloom Druid는 대지 하나를 바치고 둘을 얻는다
- 남의 편에 대지를 놓아 줄 수 있음 (생물, Yavimaya Dryad) · 들어올 때 숲을 찾아 → 고른 사람의 전장에 놓는다. 보통은 나에게 놓지만 남에게도 줄 수 있다
- 부수고 모두 기본 대지를 찾는 대지 (대지, Field of Ruin·Demolition Field) · 희생해 상대의 특수 대지를 부수고 → 각자 기본 대지를 찾아 놓는다. 내 쪽도 메워져 대지 수가 줄지 않는다
- 대지를 바쳐 원하는 대지로 바꿈 (생물, Elvish Reclaimer) · 대지 하나를 희생하면 → 아무 대지나 찾아 놓는다. 특별한 대지 하나를 매 판 쓸 수 있다
- 생명 하나를 내고 대지를 찾아 바꿔 놓는 대지 (대지, Bloodstained Mire·Polluted Delta·Prismatic Vista·Terramorphic Expanse·Fabled Passage) · 희생하면 → 정한 대지를 덱에서 놓는다. 색을 맞추고 덱을 섞고 덱에서 대지를 덜어 낸다. 생명을 안 내는 것은 대지가 누운 채 들어온다. Fabled Passage는 대지가 넷 이상이면 세워 준다
- 대지를 부수고 주인이 기본 대지를 찾음 (대지, Ghost Quarter) · 희생해 대지 하나를 부수면 → 그 주인은 기본 대지를 찾을 수 있다. 덱에 기본 대지가 없으면 그냥 잃는다

## 14. 손이나 덱의 카드를 값 없이 바로 전장에 놓는다

검색어: 공짜로 내기, 비용 무시, 덱에서 바로, 한 턴 빌리기, 대지 추가

- 단서를 많이 쓰면 생물을 공짜로 내려놓음 (생물, Briarbridge Patrol) · 이번 턴에 단서를 셋 이상 희생했으면 → 턴 끝에 손의 생물 하나를 전장에 놓는다
- 턴마다 손에서 한 장을 공짜로 놓음 (생물·유물, Braids, Conjurer Adept·Gate to the Aether) · 각자 턴 시작에 → 손의 유물, 생물, 대지 하나를 값 없이 전장에 놓는다. Gate to the Aether는 덱 맨 위 카드를 쓴다. 비싼 카드일수록 이득이고 상대도 쓴다
- 제물을 바치고 덱에서 처음 나오는 전장용 카드를 놓음 (생물, Dreamshaper Shaman) · 턴 끝에 값과 대지 아닌 카드 하나를 바치면 → 덱을 위에서 뒤져 처음 나온 전장용 카드를 놓는다. 싼 것을 비싼 것으로 바꾸는 도박이다
- 손의 대지를 한꺼번에 놓고 나머지는 버림 (지속, Manabond) · 턴 끝에 손을 공개하면 → 대지는 모두 전장에 놓고 나머지 손패는 버린다
- 모두의 덱 맨 위가 생물이면 다 같이 나옴 (지속, Game Preserve) · 턴 시작에 각자 덱 맨 위를 공개해 → 전부 생물일 때만 모두 전장에 놓인다
- 상대 생물이 많으면 터지는 지속물 (지속, Defense of the Heart) · 턴 시작에 상대 생물이 셋 이상이면 → 이것을 희생하고 덱의 생물 둘을 바로 전장에 놓는다. 상대는 생물 수를 둘로 묶게 된다
- 매 턴 덱에서 처음 나오는 생물을 놓음 (지속, Esika, God of the Tree) · 턴 시작에 덱을 위에서 뒤져 → 생물이나 플레인즈워커가 나오면 공짜로 전장에 놓는다
- 덱 위 생물을 한 턴만 빌려 씀 (지속, Killer Instinct) · 턴 시작에 덱 맨 위가 생물이면 → 바로 공격할 수 있게 놓고 턴 끝에 희생한다
- 붙은 생물과 같은 종족을 덱 위에서 꺼냄 (부착, Call to the Kindred) · 턴 시작에 덱 위 다섯 장 가운데 → 붙은 생물과 종족이 같은 생물 하나를 전장에 놓는다
- 매 턴 손의 카드 하나를 공짜로 놓음 (전장, Invasion of Shandalar) · 턴 시작에 → 손의 전장용 카드 하나를 값 없이 놓는다
- 가진 수만큼 같은 종족을 덱에서 꺼냄 (주문, Kindred Summons) · 고른 종족이 전장에 있는 수만큼 → 덱을 뒤져 같은 종족을 그 수만큼 놓는다. 한 번에 두 배가 된다
- 모두가 손에서 하나씩 공짜로 놓음 (주문, Show and Tell) · 각자 → 손의 유물, 생물, 부여마법, 대지 하나를 값 없이 놓는다. 가장 비싼 카드를 든 사람이 이긴다
- 대지를 놓을 때마다 손의 생물을 한 턴 빌려 씀 (탈것, U.S.S. Farragut, Bold Explorer) · 대지가 들어오면 손의 생물 하나를 공짜로 놓아 바로 공격하고 → 턴 끝에 덱 밑으로 보내며 한 장 뽑는다
- 대지를 놓으면 뽑고 그 턴 처음엔 생물까지 (플레인즈워커, Nissa, Leyline Tamer) · 대지가 들어올 때마다 뽑고 → 그 턴 첫 번이면 덱에서 처음 나온 생물도 놓는다
- 덱 위에서 바로 전장으로 (주문, Summoning Trap·Deploy the Gatewatch·Cartographer's Survey·Reason) · 위 몇 장에서 → 생물, 플레인즈워커, 대지를 값 없이 놓는다. 비싼 카드를 싸게 내보내는 길이 된다
- 이미 나와 있는 이름만 덱에서 놓음 (주문, Mitotic Manipulation) · 위 일곱 장 가운데 → 누구의 것이든 전장에 같은 이름이 있는 카드 하나를 놓는다
- 덱 위 스무 장을 훑어 놓음 (주문, Through the Forest Gate·Thunderous Debut) · 위 스무 장에서 → 대지를 전부 놓거나 생물 둘을 고른다. Thunderous Debut은 쓸 때 제물을 바쳤으면 손 대신 전장에 놓는다
- 내 카드를 덱에 넣고 같은 종류로 바꿈 (주문, Reality Scramble) · 내 것 하나를 덱 밑에 두고 → 덱을 뒤져 같은 종류가 처음 나온 것을 전장에 놓는다. 싼 것을 비싼 것으로 바꾸려고 덱에 그 종류를 하나만 넣기도 한다
- 전장에 같은 이름이 있으면 공짜로 놓음 (주문, Retraced Image) · 손의 카드 하나를 공개해 → 이름이 같은 것이 전장에 있으면 값 없이 놓는다
- 덱의 생물을 한 턴 빌려 손으로 챙김 (주문, Aethermage's Touch) · 위 네 장에서 생물 하나를 바로 놓고 → 내 턴 끝에 손으로 돌아온다. 상대 턴에 쓰면 한 번 공격하고 손패가 된다
- 바친 수만큼 같은 종족을 덱에서 꺼냄 (주문, Empty the Laboratory) · 좀비를 희생하고 → 덱을 뒤져 그 수만큼 좀비를 놓는다. 싼 토큰을 비싼 생물로 바꾼다
- 대지를 바친 수만큼 덱 위를 펴서 유물과 대지를 놓음 (주문, Hew the Entwood) · 희생한 대지 수만큼 공개해 → 유물과 대지를 고르는 대로 놓는다
- 유물을 찾아 바로 전장에 (주문, Tinker·Enduring Ideal) · 덱에서 유물이나 부여마법 하나를 → 값 없이 놓는다. 아주 비싼 것 하나를 노리고 덱을 짠다
- 이름이 다른 같은 종족을 넷까지 덱에서 놓음 (주문, Deathbellow War Cry·Begin the Invasion) · 이름이 겹치지 않게 → 여러 장을 한꺼번에 전장에 놓는다. 한 장씩 여러 종류를 넣게 된다
- 아무도 놓지 않을 때까지 모두 공짜로 놓음 (주문, Eureka·Hypergenesis) · 나부터 돌아가며 손의 전장용 카드를 하나씩 놓고 → 모두가 그만둘 때까지 되풀이한다. 큰 카드로 손을 채운 사람이 압도한다
- 눕힌 생물과 종족이 같은 것을 손에서 놓음 (유물, Cryptic Gateway) · 내 생물 둘을 눕히면 → 두 생물 모두와 종족을 공유하는 손의 생물 하나를 값 없이 놓는다
- 상대 손의 생물을 빌려 때림 (주문, Treacherous Urge) · 상대 손에서 생물 하나를 내 편으로 놓아 바로 공격하고 → 턴 끝에 희생한다. 상대는 카드를 잃고 맞기까지 한다
- 희생시키고 덱에서 같은 종류로 바꿈 (주문, Reweave) · 카드의 주인이 그것을 희생하면 → 자기 덱에서 처음 나온 같은 종류의 카드를 놓는다
- 유물을 덱에서 나온 다른 유물로 바꿈 (주문, Shape Anew) · 유물 하나를 주인이 희생하고 → 덱에서 처음 나온 유물을 대신 놓는다. 싼 토큰을 거대한 유물로 바꾸는 데 쓴다
- 자기 공격력만큼 덱 위를 보고 대지를 모두 놓음 (생물, Famished Worldsire) · 들어올 때 → 공격력만큼 덱 위를 보고 거기 있는 대지를 전부 놓는다
- 상대가 가진 종류마다 손에서 하나씩 놓음 (계략 카드, Only I Know What Awaits) · 상대 전장에 있는 카드 종류마다 → 같은 종류를 손에서 공짜로 놓는다
- 들어올 때 덱에서 처음 나온 생물도 놓음 (생물, Thicket Elemental) · 추가 값을 냈으면 덱을 뒤져 → 처음 나온 생물을 공짜로 놓는다
- 손의 생물을 전부 쏟아 놓음 (생물, Ghalta, Stampede Tyrant) · 들어올 때 → 손의 생물 카드를 몇 장이든 값 없이 전장에 놓는다. 비싼 생물을 손에 모아 두고 기다린다
- 덱 맨 위가 대지면 놓고 아니면 손에 (생물, Coiling Oracle) · 들어올 때 덱 맨 위를 공개해 → 대지면 전장에, 아니면 손에 넣는다. 꽝이 없다
- 손의 대지를 놓을 때마다 뽑고 되풀이함 (생물, Cultivator Colossus) · 들어올 때 손의 대지 하나를 놓으면 한 장 뽑고 → 놓을 대지가 있는 한 되풀이한다. 대지를 아껴 두었다가 한 번에 쏟는다
- 손의 부착물을 공짜로 붙임 (생물, Academy Researchers) · 들어올 때 → 손의 부착물 하나를 값 없이 이 생물에 붙인다
- 뒤집히며 손의 생물을 놓음 (생물, Root Elemental·Dermoplasm) · 앞면이 되면 → 손의 생물을 값 없이 놓는다. Dermoplasm은 뒷면으로 쓸 수 있는 생물만 놓고 자신은 손으로 돌아온다
- 크기 합이 같은 생물을 덱에서 데려옴 (지속, Wild Pair) · 손에서 쓴 생물이 들어오면 → 공격력과 체력의 합이 같은 생물을 덱에서 찾아 놓는다. 합을 맞춘 생물들로 덱을 짠다
- 상대가 주문을 쓸 때마다 덱 위 생물이 튀어나옴 (지속, Lurking Predators) · 상대가 주문을 쓰면 덱 맨 위를 공개해 → 생물이면 공짜로 놓고 아니면 밑으로 보낼 수 있다
- 상대가 대지를 놓으면 나도 놓음 (지속, Burgeoning·Archaeomancer's Map) · 상대가 대지를 놓을 때마다 → 손의 대지 하나를 추가로 놓는다. Archaeomancer's Map은 그 상대가 나보다 대지가 많을 때만이다. 손에 대지를 쥐고 있어야 한다
- 생물을 쓰면 뽑고 대지도 놓음 (생물, Chulane, Teller of Tales) · 생물 주문을 쓸 때마다 → 한 장 뽑고 손의 대지 하나를 놓는다
- 대지를 하나 빌려 놓고 턴 끝에 하나 거둠 (생물, Erica Ortegas, Plucky Pilot) · 누울 때 손의 대지를 놓을 수 있고 → 그러면 턴 끝에 대지 하나를 손으로 돌린다. 들어올 때 효과를 되풀이한다
- 종족이 들어올 때마다 덱 맨 위가 대지면 놓고 아니면 손에 (생물, Risen Reef·Fecund Greenshell) · 정령이나 체력이 더 높은 생물이 들어올 때마다 → 덱 맨 위 카드를 어느 쪽으로든 얻는다. 종족 전체가 자원과 카드를 낳는다
- 손의 생물을 한 턴 공짜로 내보냄 (주문, Through the Breach·Cauldron Dance·Surprise Deployment·Lure of Prey) · 손의 생물을 값 없이 놓아 바로 공격하고 → 턴 끝에 희생하거나 손으로 돌린다. 가장 큰 생물로 한 방을 노린다
- 손의 대지를 한꺼번에 놓음 (주문, Jadzi, Oracle of Arcavios) · 손의 대지를 몇 장이든 놓고 → 대지가 여덟 이상이면 한 장을 버려 이 주문을 손으로 돌린다
- 일곱 장 뽑고 일곱 장까지 놓음 (플레인즈워커, Ugin, the Spirit Dragon·Nissa, Genesis Mage) · 마지막 능력으로 → 크게 뽑고 손이나 덱 위의 카드를 여러 장 공짜로 놓는다
- 매 턴 덱에서 원하는 것을 놓는 문장 (플레인즈워커, Tezzeret, Artifice Master·Garruk, Unleashed·Garruk, Caller of Beasts) · 마지막 능력 뒤로는 → 내 턴 끝이나 생물을 쓸 때마다 덱에서 카드를 찾아 공짜로 놓는다
- 손의 생물을 한 턴 빌려주는 버튼 (생물·지속, Incandescent Soulstoke·Meek Attack) · 싼 값으로 손의 정령이나 작은 생물을 놓아 바로 공격하고 → 턴 끝에 희생한다. 등장과 죽음 효과를 함께 챙긴다
- 손의 카드를 공짜로 놓는 물건 (유물·생물, Quicksilver Amulet·Dragon Arch·Belbe's Portal·Didgeridoo·Terrain Generator) · 값을 내고 눕히면 → 손의 생물, 정한 종족, 여러 색 생물, 대지를 원래 값 대신 이 값으로 놓는다. 비쌀수록 이득이다
- 생물을 바치고 덱에서 무작위 생물로 바꿈 (생물, Jalira, Master Polymorphist·Riptide Shapeshifter) · 희생하면 덱을 뒤져 → 처음 나온 전설 아닌 생물이나 정한 종족을 놓는다. 싼 토큰을 큰 생물로 바꾼다
- 값 하나로 손의 거인을 한 턴 내보냄 (지속·생물, Sneak Attack·Planebound Accomplice) · 자원 하나마다 손의 생물이나 플레인즈워커를 공짜로 놓고 → 턴 끝에 희생한다. 원래 값은 전혀 상관없다
- 대지를 하나 더 놓는 버튼 (생물·유물, Walking Atlas·Budoka Gardener·Goblin Wizard·Willow Priestess) · 눕히면 → 손의 대지나 정한 종족을 공짜로 놓는다. Budoka Gardener는 대지가 열이면 뒤집힌다
- 손의 생물 둘을 놓거나 덱에서 둘을 찾거나 (주문, Tooth and Nail) · 선택지가 둘 있어 → 덱에서 생물 둘을 손에 넣거나, 손의 생물 둘을 공짜로 놓는다

## 15. 전장의 카드를 손이나 덱으로 되돌린다

검색어: 되돌리기, 바운스, 덱으로 보내기, 도망치기, 싹쓸이

- 동료가 없으면 손으로 돌아감 (생물, Dust Stalker) · 턴 끝에 다른 무색 생물이 없으면 → 스스로 손으로 돌아온다
- 손패보다 센 생물은 손으로 돌아감 (지속, Noetic Scales) · 각자 턴 시작에 → 공격력이 자기 손패 장수보다 큰 생물을 모두 손으로 돌려보낸다. 손을 채워 두어야 큰 생물을 지킨다
- 턴마다 자기 생물을 하나 되돌림 (지속, Sunken Hope) · 각자 턴 시작에 → 자기 생물 하나를 손으로 되돌린다. 들어올 때 효과가 있는 생물을 되풀이해 쓰게 된다
- 턴 끝마다 손으로 돌아오는 카드 (부착·생물, Mark of Fury·Reinforced Ronin·Fleeting Effigy) · 턴 끝에 → 스스로 손으로 돌아온다. 매 턴 값을 다시 내는 대신 상대 턴의 제거를 피한다
- 쓴 뒤 덱에 섞여 들어가는 생물 (생물, Blitz Hellion) · 턴 끝에 → 주인의 덱에 섞인다
- 다음 턴 끝에 손으로 돌아감 (생물, Cactuar) · 이번 턴에 들어온 것이 아니면 → 턴 끝에 손으로 돌아간다. 한 번은 공격할 수 있다
- 내 것이 많거나 손패가 있으면 돌아가는 생물 (생물·지속, Complex Automaton·Imaginary Pet) · 턴 시작에 내 전장이 일곱 이상이거나 손패가 남아 있으면 → 손으로 돌아온다. 값에 비해 센 대신 가난하게 놀아야 한다
- 붙은 생물과 부착물을 매 턴 손으로 (부착, Mark of Eviction) · 내 턴 시작에 → 붙은 생물과 거기 붙은 것 모두가 손으로 돌아간다. 이것도 돌아오므로 매 턴 되풀이한다
- 한 종족만 남기고 모두 손으로 (주문, Raise the Palisade) · 종족을 하나 고르면 → 나머지 생물은 전부 손으로 돌아간다
- 생물의 절반을 손으로 (주문, Split the Party) · 쓰면 → 한 사람의 생물 절반이 손으로 돌아간다
- 덱 맨 위나 밑으로 보내는 제거 (주문, Aether Gust·Unravel the Aether) · 주문이나 전장의 카드를 → 주인이 덱 위나 밑에 두거나 덱에 섞는다. 죽지 않으므로 묘지에서 돌아오지 못하고, 위에 두면 다음 뽑기 한 번을 잡아먹는다
- 양쪽 생물을 하나씩 되돌림 (주문, Run Away Together) · 주인이 다른 생물 둘을 → 함께 손으로 돌린다. 내 쪽은 들어올 때 효과를 다시 쓴다
- 둘 중 하나는 희생, 하나는 손으로 (주문, Barrin's Spite) · 같은 사람의 생물 둘을 고르면 → 주인이 하나를 골라 희생하고 다른 하나는 손으로 돌아간다
- 상대 주문을 베끼고 원본은 손으로 돌림 (주문, Narset's Reversal) · 쓰는 중인 주문을 복사해 내가 대상을 고르고 → 원본은 주인 손으로 돌아간다. 막으면서 빼앗아 쓴다
- 종류마다 하나씩 대지를 되돌림 (주문, Planar Overlay) · 각자 기본 대지 종류마다 하나씩 골라 → 손으로 돌린다. 여러 색을 쓰는 사람이 크게 물러난다
- 각자 하나만 남기고 전부 손으로 (주문, Consuming Tide) · 대지 아닌 것 하나씩만 남기고 모두 돌려보낸 뒤 → 손패가 나보다 많은 상대마다 한 장 뽑는다
- 각자 자기 생물 하나를 되돌림 (주문, Curfew) · 쓰면 → 모두 생물 하나를 골라 손으로 돌린다. 지목할 수 없는 생물도 홀로 있으면 돌아간다
- 상대 카드를 단서로 바꿔 버림 (부착, In Too Deep) · 붙은 것은 → 능력을 모두 잃고 값을 내고 희생해 뽑는 물건이 된다. 상대는 한 장으로 바꿔 갈 수 있다
- 바다 종족만 남기고 모두 손으로 (이야기, Summon: Leviathan·Jin-Gitaxias) · 정한 종족이 아닌 생물은 → 모두 손으로 돌아간다. 같은 종족으로 덱을 맞추면 나만 남는다
- 생물을 덱에 섞고 주인에게 카드나 단서를 줌 (이야기, Unification·Blink) · 생물 하나를 주인 덱에 섞는 대신 → 그 주인이 두 장을 뽑거나 단서를 받는다
- 유물 셋이면 하나를 되돌림 (생물, Lumengrid Drake) · 들어올 때 내 유물이 셋 이상이면 → 생물 하나를 손으로 돌린다
- 덱의 정해진 깊이에 꽂는 제거 (주문, Oust·Lost to Legend·Unexpectedly Absent·Commit·Banishment Decree) · 전장의 카드를 → 덱 맨 위, 둘째, 넷째, 밑, 또는 정한 깊이에 넣는다. 얕게 꽂으면 뽑기 한 번을 빼앗고 깊게 꽂으면 오래 못 본다. 상대가 덱을 섞으면 어긋난다
- 덱 위에 올린 뒤 상대 덱 위를 정리해 묻음 (주문, Spin into Myth) · 생물을 주인의 덱 위에 두고 → 곧바로 그 덱 위 두 장을 보고 밑으로 보낼 수 있다
- 상대 것을 덱에 올리는 대신 손에서 하나 놓게 함 (주문, Metamorphose) · 상대 카드 하나를 덱 위로 보내면 → 그 상대는 손의 전장용 카드 하나를 공짜로 놓을 수 있다
- 내 생물 하나를 피신시키고 싹쓸이 (주문, Time Wipe) · 내 생물 하나를 손으로 돌린 뒤 → 모든 생물을 부순다
- 전장 전체를 손으로 돌려보냄 (주문, Upheaval·Coastal Breach·Whelming Wave·Hibernation·Sunder·Wash Out) · 모든 카드, 한 종류, 한 색, 또는 정한 종족을 뺀 전부가 → 손으로 돌아간다. 먼저 자원을 뽑아 두고 돌린 뒤 남은 자원으로 혼자 다시 깔기 시작한다
- 모두 돌려보내고 턴을 바로 끝냄 (주문, Hurkyl's Final Meditation) · 대지 아닌 것을 모두 손으로 돌리고 → 그 자리에서 턴이 끝난다
- 하나를 손으로 돌리는 기본 주문 (주문, Just the Wind·Hoodwink·Force Away·Temporal Machinations·Boing!) · 생물이나 다른 카드 하나를 → 주인 손으로 돌린다. 뽑기, 회복, 덱 위 보기 같은 작은 덤이 붙은 변형이 아주 많다. 상대가 쓴 시간과 자원을 무르는 효과이고 토큰은 아예 사라진다
- 내 섬 수보다 약한 상대 생물만 되돌림 (주문, Spectral Deluge) · 내 섬 수 이하의 체력을 가진 상대 생물이 → 모두 손으로 돌아간다
- 내 것을 거둬들이는 주문 (주문, Scapegoat·Leave·Part the Veil·Retract) · 내 생물이나 카드를 원하는 만큼 → 손으로 되돌린다. 싹쓸이를 피하거나 등장 효과를 한꺼번에 다시 쓴다
- 붙은 것까지 함께 되돌림 (주문, Hubris·Word of Undoing) · 생물과 거기 붙은 부착물을 → 주인들의 손으로 돌린다
- 되돌림을 당한 사람이 값을 내고 이어받음 (주문, Chain of Vapor·String of Disappearances) · 카드를 손으로 돌리면 → 그 주인이 대지를 희생하거나 값을 내고 이 주문을 베껴 다른 것을 겨눌 수 있다. 되갚기가 꼬리를 문다
- 같은 이름을 모두 되돌림 (주문, Echoing Truth) · 하나를 겨누면 → 이름이 같은 다른 것도 전부 손으로 간다. 같은 토큰 무리를 한 번에 지운다
- 되돌리고 손에서 버리게 함 (주문, Recoil·Compelling Deterrence) · 전장의 카드를 손으로 돌린 뒤 → 그 주인이 한 장을 버린다. 손이 비어 있으면 돌아온 바로 그 카드가 버려져 확실한 제거가 된다
- 쓰는 중인 주문을 손으로 돌림 (주문, Failure·Unsubstantiate·Sink into Stupor) · 아직 처리되지 않은 주문을 → 주인 손으로 돌린다. 막는 것은 아니지만 들인 자원은 날아가고, 막을 수 없는 주문에도 통한다
- 가장 흔한 색이어야 듣는 되돌리기 (주문, Barrin's Unmaking) · 전장에서 가장 많은 색을 가진 카드여야 → 손으로 돌아간다
- 되돌린 생물의 모습을 내 변신족이 흉내 냄 (주문, Absorb Identity) · 생물을 손으로 돌리고 → 내 변신족 생물들이 턴 끝까지 그 생물의 복사본이 될 수 있다
- 동료를 눕혀 되돌림 (생물, Galecaster Colossus) · 서 있는 마법사 하나를 눕힐 때마다 → 상대 카드 하나를 손으로 돌린다
- 주인이 위나 밑을 고르는 제거 (주문, Misleading Motes·Trip Up·Unlucky Drop) · 카드를 주인의 덱으로 보내되 → 맨 위에 둘지 밑에 둘지는 주인이 정한다. 다시 뽑느라 한 턴을 버릴지 아예 잃을지를 고르게 한다
- 덱에 섞고 주인에게 보상을 줌 (주문, Oblation·Chaos Warp) · 카드를 덱에 섞고 → 주인은 두 장을 뽑거나 덱 맨 위 전장용 카드를 대신 놓는다. 무엇이 나올지 모르는 제거다. 내 것에 써서 카드를 얻기도 한다
- 짝이 들어오면 손으로 돌아오는 지속물 (지속, Trial of Ambition·Breaching Dragonstorm) · 정해진 부착물이나 용이 내 쪽에 들어오면 → 이것이 손으로 돌아온다. 등장 효과를 되풀이해 쓴다
- 다른 생물이 들어오면 도망치는 생물 (생물, Timid Drake) · 다른 생물이 하나라도 들어오면 → 손으로 돌아간다. 상대도 쫓아낼 수 있다
- 상대마다 하나씩 덱 셋째 자리에 묻음 (생물, Riptide Gearhulk) · 들어올 때 상대마다 카드 하나를 → 그 덱 위에서 셋째에 꽂는다
- 들어올 때 되돌리는 생물 (생물, Matterbending Mage·Marang River Regent·Repulsor Bots·Exosuit Savior) · 들어오면 → 다른 생물이나 카드 하나둘을 손으로 돌린다. 내 것을 돌리면 등장 효과를 다시 쓴다
- 제값을 내고 쓰면 다른 종족을 모두 되돌림 (생물, Sunderflock·Stonehide Ancient) · 들어올 때 → 정령이나 용이 아닌 생물이 전부 손으로 돌아간다. Sunderflock은 정식으로 썼을 때만 듣는다
- 봉인이 풀리면 공포 종족 말고 모두 손으로 (생물, Thing in the Ice) · 다른 면으로 바뀌는 순간 → 공포가 아닌 생물이 전부 손으로 돌아간다
- 지목되면 도망치는 생물 (생물, Mirozel·Fblthp, the Lost) · 주문이나 능력이 겨누면 → 손으로 돌아가거나 덱에 섞인다. 내 강화도 받지 못한다
- 상대마다 하나씩 되돌림 (생물, Enigma Thief) · 들어올 때 → 상대 한 사람마다 카드 하나씩을 손으로 돌린다
- 추가 값을 내면 바다 종족 말고 모두 되돌림 (생물, Slinn Voda, the Rising Deep) · 들어올 때 추가 값을 냈으면 → 정한 바다 종족이 아닌 생물이 모두 손으로 돌아간다
- 들어온 턴의 것만 모두 되돌림 (생물, Renet, Temporal Apprentice) · 들어올 때 → 이번 턴에 들어온 다른 카드가 모두 손으로 돌아간다. 상대가 한 턴에 쏟아 낸 것을 무른다
- 내 평원 수만큼 깊이 묻음 (생물, Quarry Colossus) · 들어올 때 생물 하나를 → 내 평원 수만큼 아래에 꽂는다
- 들어올 때 되돌리고 버리게 함 (생물, Dinrova Horror) · 들어오면 아무 카드 하나를 손으로 돌리고 → 그 주인이 한 장을 버린다
- 자기 빼고 전부 되돌리는 생물 (생물, Kederekt Leviathan) · 들어올 때 → 다른 대지 아닌 카드가 모두 손으로 돌아간다. 전장에 혼자 남는다
- 겨누기만 해도 손으로 돌아감 (지속, Cowardice) · 생물이 주문이나 능력의 대상이 되면 → 주인 손으로 돌아간다. 아무 효과나 되돌리기가 되고 강화는 헛일이 된다
- 생물이 들어올 때마다 손으로 거두는 부착물 (부착, Ephara's Enlightenment) · 내 생물이 들어오면 → 이 부착물을 손으로 돌려 다시 쓸 수 있다
- 들어올 때마다 같은 종류를 되돌릴 수 있음 (유물, Cloudstone Curio) · 유물이 아닌 내 카드가 들어올 때마다 → 종류가 같은 다른 내 카드를 손으로 돌린다. 싼 생물 두 장이 서로를 돌리며 끝없이 들어온다
- 누가 버려서 뽑으면 도망치는 생물 (생물, Fleeting Aven) · 누구든 '순환'(버리고 뽑기)을 하면 → 이 생물이 손으로 돌아간다
- 대지를 놓을 때마다 손으로 돌아가는 생물 (생물, Pangosaur) · 누구든 대지를 놓으면 → 손으로 돌아간다. 아무도 대지를 안 놓는 늦은 때에야 남아 있다
- 상대가 겨누면 손으로 피함 (지속, Cloud Cover) · 상대가 내 다른 카드를 대상으로 하면 → 그것을 손으로 돌릴 수 있다
- 생물을 쓸 때마다 되돌리기를 삼 (지속, Equilibrium) · 생물 주문을 쓰고 값 하나를 더 내면 → 생물 하나를 손으로 돌린다
- 주문을 쓸 때마다 무엇이든 되돌림 (생물, Tidespout Tyrant) · 주문마다 → 아무 카드 하나를 손으로 돌린다
- 범죄를 저지르면 손으로 거둬 다시 씀 (지속, Intimidation Campaign) · 상대나 상대 것을 겨눌 때마다 → 이것을 손으로 돌려 등장 효과를 또 쓴다
- 남을 흉내 내고 손으로 도망칠 수 있는 생물 (생물, Mercurial Pretender·Sakashima the Impostor) · 들어올 때 생물 하나의 복사본이 되되 → 값을 내면 손으로 돌아가는 능력을 따로 갖는다. 다시 내며 다른 것을 흉내 낸다
- 상대가 하나만 건지고 나머지는 덱에 섞음 (플레인즈워커, Teferi, Temporal Pilgrim) · 마지막 능력으로 상대는 하나를 골라 손에 넣고 → 나머지 대지 아닌 카드는 모두 덱에 섞는다
- 매 턴 대지를 찾고 손으로 돌아옴 (대지, Thawing Glaciers) · 눕혀서 기본 대지를 놓으면 → 턴이 끝날 때 손으로 돌아온다. 대지를 놓을 기회 하나를 계속 대지 하나로 바꾼다
- 손으로 돌아가며 내 주문을 복사 (생물, Rootha, Mercurial Artist) · 값을 내고 자신을 손으로 돌리면 → 내 주문 하나를 베낀다. 다시 내놓고 되풀이한다
- 매 턴 무엇이든 되돌리는 생물 (생물, Time Elemental) · 눕혀서 → 부착물이 붙지 않은 카드 하나를 손으로 돌린다
- 효과를 준 뒤 턴 끝에 손으로 돌림 (유물·생물, Dragon Mask·Barbarian Guides·Cyclopean Titan) · 내 생물을 키우거나 막기 어렵게 하고 → 턴 끝에 손으로 돌린다. 등장 효과가 있으면 더 좋다
- 많이 뽑고 스스로 덱 셋째 자리로 (유물, Braided Net) · 눕혀 내 유물 수만큼 뽑고 → 자신은 덱 위에서 셋째로 들어간다. 몇 턴 뒤 다시 뽑힌다
- 아무나 값을 내고 돌려보낼 수 있는 벽 (생물, Quicksilver Wall) · 누구든 값 넷을 내면 → 이 생물이 손으로 돌아간다
- 무리를 눕혀 매 턴 되돌림 (생물, Tradewind Rider·Keeper of the Nine Gales) · 자신과 다른 생물 둘을 함께 눕히면 → 아무 카드 하나를 손으로 돌린다. 상대는 매 턴 하나씩 되감긴다
- 전설 생물만 되돌리는 대지 (대지, Karakas) · 눕히면 → 전설 생물 하나를 손으로 돌린다. 내 전설은 지키고 상대 전설은 쫓는다
- 상대가 쓰는 주문을 손으로 무름 (생물, Hullbreaker Horror) · 정한 일이 있을 때마다 골라 → 남의 주문이나 카드를 손으로 돌린다
- 버리게 하거나 되돌리게 함 (생물, Blizzard Specter) · 고르면 상대가 → 한 장을 버리거나 자기 카드 하나를 손으로 돌린다. 어느 것을 돌릴지는 상대가 정한다

## 16. 손패, 생물, 생명을 비용으로 바친다

검색어: 비용 대체, 희생, 버리는 비용, 눕히기, 생명 지불, 에너지

- 추가 값으로 효과를 골라 붙이는 주문 (주문, Three Steps Ahead·Insatiable Avarice·Metamorphic Blast) · 선택지마다 따로 값이 매겨져 있고 → 값을 낸 만큼 효과가 여러 개 붙는다. 급할 때는 하나만, 여유 있을 때는 전부 쓴다
- 종족 전체에 능력을 나눠 주는 생물 (생물, Hibernation Sliver·Dormant Sliver·Mnemonic Sliver·Mindlash Sliver) · 같은 종족이면 누구 편이든 → 생명을 내고 손으로 돌아가기, 들어올 때 뽑기, 희생해 뽑기, 희생해 모두 버리게 하기 같은 능력을 전부 갖는다. 상대도 같은 종족이면 함께 이득을 본다
- 내 유물이 모두 단서가 됨 (생물, Senator Peacock) · 내 유물은 → 저마다 '값을 내고 희생하면 한 장 뽑기'를 갖는다. 쓸모를 다한 유물이 카드로 바뀐다
- 손패를 버려 다시 세우는 무기 (유물, Elaborate Firecannon) · 턴 시작에 한 장을 버리면 → 눕혀 쓴 유물이 다시 선다
- 버려서 쓰는 두 번째 용도 (생물·대지·유물, Colossal Skyturtle·Bamboo Grove Archer·Moonsnare Prototype·Greater Tanuki) · 싼 값을 내고 손에서 버리면 → 되돌리기, 강화, 제거, 대지 찾기 같은 작은 효과가 난다. 큰 카드가 초반에는 작은 주문 노릇을 하고, 주문이 아니라서 막기 어렵다
- 동료를 함께 눕혀 능력을 씀 (생물, Akoum Flameseeker·Malakir Soothsayer) · 자기와 다른 '동맹' 하나를 눕히면 → 카드를 바꾸거나 뽑는다. 공격할 생물을 자원으로 돌린다
- 손패를 버려 생물이 힘을 얻음 (생물, Wild Mongrel·Tireless Tribe·Aquamoeba·Seasoned Hallowblade·Olivia's Dragoon) · 자원 없이 한 장을 버리면 → 그 턴 동안 크기, 비행, 파괴 불가 같은 능력을 얻는다. 몇 번이고 쓸 수 있어 손패 수가 곧 위협이 된다. 버려야 이득인 카드를 쏟아 내는 통로로도 쓴다
- 특정 종류를 버려야 듣는 능력 (생물, Vampire Hounds·Simian Brawler·Sanctum Spirit·Fleshgrafter) · 생물, 대지, 유물처럼 정한 종류를 버릴 때만 → 강해지거나 살아남는다. 남는 대지에 쓸모가 생긴다
- 한 장을 버려 아무것이나 눕히고 세움 (지속, Mind Over Matter) · 한 장을 버릴 때마다 → 유물, 생물, 대지 하나를 눕히거나 세운다. 카드를 뽑는 물건을 다시 세우면 고리가 돈다
- 원하는 만큼 버리고 그만큼 효과 (주문, Rites of Initiation·Sacred Rites·Rites of Spring·Last Rites) · 버린 장수만큼 → 생물이 강해지거나, 대지를 찾거나, 상대 손에서 그만큼 골라 버리게 한다. 손 전체를 한 번에 거는 선택이 된다
- 같은 이름 두 장을 버리고 넉 장 (생물, Sphinx of the Chimes) · 이름이 같은 카드 둘을 버리면 → 네 장 뽑는다. 똑같은 카드를 여러 장 넣게 된다
- 생물이나 대지에 뽑는 버튼을 달아 줌 (부착, Ocular Halo·Underworld Connections·Hard Cover·Oracle's Insight) · 붙은 것을 눕히면 → 한 장 뽑거나 뽑고 버린다. 공격할지 뽑을지를 매 턴 고른다
- 손패를 버려 붙은 것을 다시 세우거나 남의 생물을 빌림 (부착, Immobilizing Ink·Psychic Overload·Chamber of Manipulation) · 붙은 것의 주인이 손패를 버리면 → 묶인 것을 세우거나, 한 턴 동안 생물 하나를 빼앗는다. 앞의 둘은 묶어 두는 대신 풀 길을 비싸게 열어 준다
- 손패를 버려 주문의 선택지를 늘림 (주문, Collective Brutality) · 선택지를 하나 더 고를 때마다 → 손패 한 장을 버린다. 남는 카드가 추가 효과가 된다
- 게임에 한 번뿐인 큰 능력 (생물, Loot, the Pathfinder·Redshift, Rocketeer Chief) · 값을 내면 → 세 장 뽑기, 손의 전장용 카드를 몇 장이든 놓기가 일어나지만 그 능력은 한 번만 쓸 수 있다
- 같은 이름을 하나 더 버리면 큰 능력 (생물, Korlash, Heir to Blackblade·Page, Loose Leaf·Linessa, Zephyr Mage) · 전장에 있는 자신과 같은 이름의 카드를 손에서 버리면 → 대지 둘, 주문 한 장, 종류마다 되돌리기 같은 큰 효과가 난다. 겹쳐서 쓸모없던 전설 카드에 쓸모가 생긴다
- 생물을 눕힌 수만큼 덱 위를 봄 (생물, Belisarius Cawl) · 내 생물을 원하는 만큼 눕히면 → 그 수만큼 덱 위를 보고 유물 하나를 가진다
- 생물이 모두 일회용 카드 교환권이 됨 (생물, The Bloodbile Swarm·Unctus, Grand Metatect) · 다른 생물들이 → 버리고 자신을 희생해 뽑거나, 누울 때마다 뽑고 버리는 능력을 갖는다
- 생명을 카드로 바꾸는 버튼 (지속·생물, Yawgmoth's Bargain·Griselbrand) · 생명 하나에 한 장, 또는 생명 일곱에 일곱 장을 → 횟수 제한 없이 뽑는다. 생명이 남는 만큼 한 턴에 몰아 뽑는다
- 생물을 바쳐 뽑거나 덱 위를 봄 (생물·지속, Greater Good·Viscera Seer·Jerren, Corrupted Bishop·Woe Strider) · 생물 하나를 희생할 때마다 → 공격력만큼 뽑고 셋 버리기, 한 장 뽑기, 덱 위 한 장 보기가 난다. 죽을 생물을 미리 바쳐 이득을 챙긴다
- 내 것을 바쳐 그 수만큼 뽑음 (주문, Reprocess·Pitiless Carnage) · 유물, 생물, 대지를 몇 개든 희생하고 → 그만큼 뽑는다. 전장을 통째로 손패로 바꾼다
- 아무것이나 바쳐 생물을 되돌림 (생물, Barrin) · 내 전장 카드 하나를 희생하면 → 생물 하나를 손으로 돌린다
- 모아 둔 토큰을 바쳐 뽑음 (생물·지속, Peregrin Took·Savvy Hunter·Fungal Plots) · 음식이나 작은 생물 토큰을 두셋 희생하면 → 한 장 뽑는다. 토큰을 만드는 카드가 뽑기 엔진이 된다
- 자기를 바쳐 작은 효과 (생물·유물·지속, Commander's Sphere·Sakura-Tribe Elder·Seal of Removal·Hapless Researcher) · 언제든 희생해 → 뽑기, 대지 찾기, 되돌리기를 한다. 막고 나서 죽기 직전에 바치거나, 전장에 놓아둔 채 상대를 망설이게 한다
- 손의 대지를 바로 놓게 하는 희생 (생물, Krosan Wayfarer) · 이것을 희생하면 → 손의 대지 하나를 추가로 놓는다
- 버린 수만큼 복제되어 나오는 생물 (생물, Thrill-Kill Disciple) · 쓸 때 자원 하나와 손패 하나를 더 낼 때마다 → 복사본이 하나씩 더 나온다
- 동료를 눕혀 뽑음 (생물, Azami, Lady of Scrolls·Kumena, Tyrant of Orazca·Cryptbreaker·Shimmer Dragon) · 서 있는 같은 종족이나 유물을 하나에서 셋 눕히면 → 한 장 뽑는다. 방금 나온 생물도 쓸 수 있어 무리가 커질수록 손이 찬다
- 끼운 부품을 떼어 뽑음 (생물, Socketed Sprocketer) · 끼워 둔 주사위 6을 떼어 내면 → 한 장 뽑는다
- 생물과 유물을 눕혀 값을 대신 내는 능력 (생물·부착, Katara, Bending Prodigy·Watery Grasp·Geyser Leaper) · '물 다루기' 값은 → 내 생물과 유물을 눕혀서도 낼 수 있고, 뽑기나 덱에 섞기를 한다
- 들어올 때 원하는 만큼 바치고 그만큼 뽑음 (생물, God-Eternal Bontu·Khan, Vengeful Heart·Excavating Anurid) · 다른 내 카드를 희생하면 → 바친 수나 정한 수만큼 뽑는다
- 들어올 때 손패를 버려 효과를 삼 (생물·지속, Miasma Demon·Resonance Technician·Anthropede·Champion of Wits) · 들어오면 원하는 만큼 버리고 → 그 수만큼 생물을 약하게 하거나, 단서를 얻거나, 카드를 바꾼다
- 대지를 눕힌 수만큼 뽑음 (지속, Guild Summit) · 들어올 때 서 있는 관문 대지를 원하는 만큼 눕히면 → 그 수만큼 뽑고, 그 뒤 관문이 들어올 때마다 한 장 뽑는다
- 동료를 잡아먹으면 터지는 생물 (생물, Sidisi, Undead Vizier·Profaner of the Dead·Vulturous Aven·Diver Skaab) · 들어올 때 생물 하나를 희생하면 → 아무 카드 찾기, 두 장 뽑기, 되돌리기가 난다. 자기 자신을 바칠 수도 있다
- 음식을 바칠 때마다 덱 위에서 골라 옴 (지속·생물, Trail of Crumbs·Unlucky Cabbage Merchant) · 음식을 희생하면 → 덱 위 두 장에서 하나를 가지거나 대지를 찾는다. 뒤의 생물은 그 대가로 덱 밑으로 간다
- 한 장을 버려 다른 모습으로 바뀜 (생물·유물, Elusive Tormentor·Tarrian's Journal) · 값과 손패 하나, 또는 손 전부를 버리면 → 뒷면의 다른 카드로 뒤집힌다
- 남는 것을 다른 것으로 바꾸는 교환소 (유물, Trading Post·Ingenuity Engine·Medicine Bag) · 한 장을 버리면 회복하고 유물을 바치면 뽑는 식으로 → 손패, 생명, 유물을 서로 바꾼다
- 겹친 전설 카드를 버려 뽑음 (유물·생물, Key to the Side-Door·Solitary Cell·Niambi, Esteemed Speaker) · 전장의 전설과 같은 이름이거나 전설인 손패를 버리면 → 한두 장 뽑는다. 둘째 장부터 쓸모없던 전설이 카드가 된다
- 유물을 버리면 다시 서서 또 씀 (유물 생물, Lumengrid Augur) · 한 사람이 뽑고 버리는데 → 유물을 버렸으면 이 생물이 다시 선다
- 이름이 다른 셋을 버려 다섯 장 (생물, Ormos, Archive Keeper) · 이름이 서로 다른 손패 셋을 버리면 → 다섯 장 뽑는다
- 방금 뽑은 카드를 버리고 다시 뽑음 (유물, Jandor's Ring) · 이번 턴 마지막에 뽑은 카드를 버려야만 → 새로 한 장 뽑는다. 뽑은 것이 마음에 안 들 때만 쓴다
- 버린 만큼 늘어나는 뽑기 (생물, Misty Knight, Hero for Hire) · 한 장을 버리고 눕히면 → 이번 턴에 버린 장수만큼 뽑는다. 다른 버리기를 먼저 해 둔다
- 자신을 바쳐 대지나 카드로 바뀌는 물건 (유물·대지·생물, Brass Secretary·Wayfarer's Bauble·Expedition Map·Krosan Verge·Brainstone) · 값을 내고 희생하면 → 한 장 뽑거나 대지를 찾는다. 이 문구를 가진 카드가 수십 장이다
- 손을 다 버리고 생물 수만큼 뽑음 (유물, Slate of Ancestry) · 값을 내고 손을 모두 버리면 → 내 생물 수만큼 뽑는다
- 생물을 버려 원하는 생물로 바꿈 (지속·생물, Survival of the Fittest·Fauna Shaman) · 손의 생물 하나를 버리면 → 덱에서 원하는 생물을 찾는다. 손의 생물이 모두 필요한 생물이 되고, 버린 것은 묘지에서 쓸 수 있다
- 생물을 바치면 덱에서 다음 생물이 손에 (지속, Evolutionary Leap) · 생물 하나를 희생하면 → 덱을 뒤져 처음 나온 생물을 손에 넣는다. 전장에 남는 생물이 끊기지 않는다
- 점수를 나눠 효과를 사는 주문 (주문, Season of Weaving·Season of Loss·Season of Gathering) · 선택지마다 점수가 매겨져 있고 → 낸 점수만큼 효과를 얻는다. 한 장 뽑기가 1점, 죽은 생물 수만큼 뽑기가 2점, 가장 센 공격력만큼 뽑기가 3점이다
- 버린 카드의 색이나 종류로 뽑는 양이 달라짐 (생물, Krovikan Sorcerer·Moria Scavenger·Civilized Scholar) · 눕혀 한 장을 버리면 → 검은색이면 둘을 뽑아 하나를 버리고, 생물이면 군대가 생기거나 뒤집힌다
- 모아 둔 에너지로 뽑음 (생물·유물, Roil Cartographer·Aether Theorist·Tempest Harvester·Sphinx of the Revelation) · 눕히고 에너지를 내면 → 낸 만큼 뽑거나 덱 위를 본다. 에너지는 턴이 지나도 남아 몰아 쓸 수 있다
- 종류가 다른 셋을 바치면 크게 터짐 (생물, Baba Lysaga, Night Witch) · 내 것을 셋까지 희생해 그 안의 종류가 셋 이상이면 → 상대가 다치고 회복하고 세 장 뽑는다. 두 종류를 겸한 카드가 귀해진다
- 누운 생물을 세우는 것이 값 (생물·유물, Crackleburr·Halo Fountain) · 내 누운 생물 둘을 세우면서 → 되돌리기나 뽑기를 한다. 공격을 마친 생물이 값이 되고 다시 막을 수도 있다
- 손패를 버리면 켜지는 작은 버튼 모음 (생물·지속, Waterfront Bouncer·Trickster Mage·Peace of Mind·Jaya Ballard, Task Mage·Stern Constable) · 값과 손패 하나로 → 되돌리기, 눕히기, 회복, 특정 색 파괴 같은 일을 매 턴 한다. 늦은 때에 남는 카드가 모두 주문이 된다
- 값을 크게 낼수록 깊이 보거나 많이 뽑음 (유물·생물·지속, The Mana Rig·Heroes' Podium·Alquist Proft, Master Sleuth·Soothsaying) · 낸 값만큼 → 덱 위를 보고 고르거나, 단서를 바쳐 뽑고 회복한다. 자원이 남는 늦은 때에 세진다
- 선택지마다 추가 값이 다른 주문 (주문, Ice Magic) · 같은 카드로 값을 덜 내면 손으로, 더 내면 덱 위나 밑으로, 가장 많이 내면 덱에 섞는다 → 자원에 맞춰 제거의 확실함을 고른다

## 17. 손이나 덱 위의 카드를 특별한 방식으로 쓴다

검색어: 덱 위에서 쓰기, 손에서 공개, 손의 카드에 능력 주기, 할인

- 손의 특정 카드를 임시로 싸게 쓰게 함 (생물, Tannuk, Steadfast Second) · 손의 유물과 붉은 생물은 → 싼 값으로 먼저 나왔다가 턴 끝에 추방되고 나중에 다시 쓸 수 있는 '워프' 능력을 갖는다
- 손패에 있는 색만 고를 수 있는 대지 (대지, Desert Cenote) · 들어올 때 → 손에 있는 카드의 색 가운데 둘까지 골라 둔다
- 손의 카드를 보여 주면 서서 들어오는 대지 (대지, Secluded Glen·Vineglimmer Snarl·Ancient Amphitheater) · 들어올 때 정해진 종족이나 대지 카드를 손에서 공개하면 → 바로 쓸 수 있고, 못 하면 누운 채 들어온다. 쓰지 않고 보여 주기만 하면 된다
- 손의 종족 카드를 보여 주고 회복 (생물, Priest of the Wakening Sun) · 턴 시작에 손의 공룡을 공개하면 → 생명을 얻는다. 카드를 쓰지 않고도 이득을 낸다
- 손의 모든 카드가 버려서 바꿀 수 있게 됨 (유물, Bicycle Rack) · 모두의 손패가 → 값을 내고 버리면 한 장 뽑는 능력을 갖는다
- 손의 한 부류 전체가 새 능력을 가짐 (생물·지속, Homing Sliver·Rhet-Tomb Mystic·Tectonic Reformation·Satoru Umezawa) · 손의 생물이나 대지가 → 값을 내고 버려 뽑기나 같은 종족 찾기, 공격 중에 바꿔치기해 나오기 같은 능력을 얻는다. 아주 비싼 생물도 싸게 내보낼 길이 생긴다
- 손의 특정 카드가 '들어와서 효과만 내고 희생'으로 싸짐 (생물, Ashling, the Limitless) · 손의 정령족 카드는 → 정한 값만 내고 내서 등장 효과만 쓰고 희생할 수 있다
- 손에서 보여 주기만 해도 듣는 능력 (생물·주문, Sky Hussar·Skyscribing·Piercing Rays·Plumes of Peace) · 내 턴 시작에 값을 내고 손의 이 카드를 공개하면 → 뽑기, 눕히기, 강화가 일어나고 카드는 손에 남는다. 쓰지 않고 쥐고 있는 것이 매 턴 이득이 된다
- 손에서 쓰는 주문이 덱의 싼 주문을 덤으로 씀 (생물, Quandrix, the Proof·Wildsear, Scouring Maw) · 손에서 쓴 순간마법, 집중마법, 부여마법은 → 덱을 뒤져 더 싼 카드 하나를 공짜로 함께 쓰게 된다
- 한 턴에 한 번 덱 맨 위를 바로 씀 (생물·지속, Johann, Apprentice Sorcerer·Assemble the Players·Zefram Cochrane, Warp Pioneer) · 한 턴에 한 번 → 덱 맨 위 카드가 주문, 작은 생물, 유물이면 손에 넣지 않고 바로 쓴다. 손이 하나 더 있는 셈이다
- 덱 맨 위를 손처럼 씀 (지속·생물, Case of the Lost Witness·Case of the Locked Hothouse) · 조건을 풀고 나면 → 덱 맨 위를 언제든 보고 거기서 대지를 놓거나 주문을 쓴다. 뽑지 않고도 카드가 이어진다
- 주문을 손으로 내보내며 다른 주문에 덧붙임 (주문, Veil of Secrecy) · 비의 주문을 쓸 때 손의 이 카드를 보여 주고 내 푸른 생물을 되돌리면 → 이 카드의 효과가 그 주문에 붙고 카드는 손에 남는다
- 용을 보여 주면 덤 (주문, Foul-Tongue Invocation) · 쓸 때 손의 용을 보여 주거나 용을 가졌으면 → 상대 희생에 더해 생명을 얻는다
- 덱 맨 위에서 정한 부류를 계속 쓸 수 있음 (생물·유물·지속, Realmwalker·Mystic Forge·Melek, Izzet Paragon·Oracle of Mul Daya·Magus of the Future) · 있는 동안 → 덱 맨 위 카드가 정한 종족, 유물, 주문, 대지면 거기서 바로 쓴다. 손패를 쓰지 않고 이어 가며, 못 쓰는 카드가 위에 오면 막힌다
- 아무 플레이어의 덱 위에서나 쓸 수 있음 (차원, Windriddle Palaces) · 있는 동안 → 모두가 모두의 덱 맨 위 카드를 쓸 수 있다
- 덱 위에서 쓴 카드가 더 빨라짐 (생물, Thundermane Dragon·Elsha of the Infinite) · 덱 맨 위에서 쓰면 → 큰 생물이 바로 공격하거나, 주문을 상대 턴에도 쓸 수 있다
- 덱 맨 위를 미리 사 두고 나중에 공짜로 씀 (생물, Fblthp, Lost on the Range) · 덱 맨 위의 대지 아닌 카드를 → 값을 내고 앞면으로 빼 두었다가 다른 턴에 공짜로 쓴다
- 색이 같은 두 장을 보여 주면 뽑음 (유물, Illuminated Folio) · 손에서 색이 겹치는 두 장을 공개하면 → 한 장 뽑는다. 카드는 손에 남는다
- 손에서 값을 내고 바로 놓는 대지 (대지, Talon Gates of Madara) · 손에서 값 넷을 내면 → 대지를 놓을 기회를 쓰지 않고 전장에 놓는다
- 손의 생물을 상대 턴에도 낼 수 있게 됨 (차원, Preston's Stage) · 혼돈 눈이 나오면 → 다음 내 턴까지 손의 생물 카드를 아무 때나 쓸 수 있다

## 18. 손으로 되돌리며 되풀이해 쓴다

검색어: 재사용, 되돌리는 비용, 돌아오는 주문, 도망, 등장 효과 반복

- 손패를 버려 주문을 되풀이해 씀 (주문, Forbid·Flowstone Flood) · 추가로 손패 두 장이나 생명과 무작위 한 장을 내면 → 쓴 주문이 묘지 대신 손으로 돌아온다. 남는 카드가 전부 같은 주문이 된다
- 한 장을 버려 스스로 손으로 도망침 (생물·부착, Jadzi, Oracle of Arcavios·Neurok Prodigy·Ghostly Wings) · 한 장을 버리면 → 자기나 붙은 생물이 손으로 돌아간다. 제거를 피하는 값이 손패 한 장이다
- 내 카드를 손으로 돌려 값을 치름 (주문·생물, Escape Detection·Arctic Merfolk·Chocobo Kick) · 내 생물이나 대지 하나를 손으로 되돌리면 → 싸게 쓰거나 추가 효과가 붙는다. 등장 효과가 있는 것을 되돌리면 값이 아니라 이득이다
- 생명이나 에너지를 내고 손으로 도망침 (생물, Cavern Harpy·Aethertide Whale) · 생명 하나나 에너지 넷을 내면 → 스스로 손으로 돌아간다. 잡히지 않고 등장 효과를 되풀이한다
- 손패를 덱 위에 두고 손으로 도망침 (유물 생물, Leashling) · 손에서 한 장을 덱 맨 위에 올리면 → 스스로 손으로 돌아온다. 덱 위에 원하는 카드를 놓는 수단도 된다
- 대지를 손으로 돌려 다시 섬 (생물, Trench Behemoth) · 내 대지 하나를 손으로 돌리면 → 이 생물이 다시 서고 그 턴 동안 상대가 지목하지 못한다
- 대지 셋을 돌려 스스로 도망침 (생물, Pearl Lake Ancient·Icebreaker Kraken) · 내 대지 셋을 손으로 돌리면 → 이 생물이 손으로 돌아간다. 언제든 살릴 수 있지만 자원이 크게 물러난다
- 스스로 손으로 돌려 되풀이하는 지속물 (부착·지속, Broken Fall) · 이것을 손으로 돌리면 → 생물 하나가 부서지지 않게 막는다. 값을 다시 내면 또 쓸 수 있다
- 대지를 손으로 거둔 수만큼 효과 (주문, Charge Across the Araba·Sink into Takenuma) · 내 대지를 원하는 만큼 손으로 돌리고 → 그 수만큼 생물을 키우거나 상대가 버리게 한다. 마지막 한 방에 자원을 모두 건다
- 조건이 맞으면 돌아오는 싼 주문 (주문, View from Above·Psychic Miasma) · 특정 색 카드를 가졌거나 상대가 대지를 버렸으면 → 쓴 주문이 손으로 돌아온다
- 생물에게 되돌리는 버튼을 한 턴 빌려줌 (주문, Banishing Knack) · 이번 턴 그 생물을 눕힐 때마다 → 대지 아닌 카드 하나를 손으로 돌린다. 그 생물을 다시 세우는 수단과 엮으면 전장을 비운다
- 주문을 쓰면 손으로 돌아와 되풀이하는 생물 (생물, Kiri-Onna·Voidmage Husher) · 정한 주문을 쓸 때마다 → 이 생물을 손으로 돌릴 수 있다. 등장 효과나 뒤집기 효과를 다시 쓴다
- 생명이 뒤지면 되돌아오는 회복 (주문, Pulse of the Fields) · 생명을 얻은 뒤에도 상대가 더 많으면 → 이 주문이 손으로 돌아온다
- 값을 내면 언제든 손으로 돌아오는 카드 (생물·부착, Blinking Spirit·Kogla, the Titan Ape·Temur Sabertooth) · 적은 값이나 공짜로 → 자신이나 내 다른 생물을 손으로 돌린다. 막고 나서 돌아오면 다치지 않고, 뒤의 둘은 그러면서 파괴되지 않게 된다
- 손의 대지만 골라 바꾸거나 거둠 (지속, Trade Routes) · 값 하나로 손의 대지를 버려 뽑거나 → 전장의 대지를 손으로 돌린다. 남는 대지가 모두 카드가 된다
- 대지를 손으로 거두며 쓰는 능력 (생물, Soratami Cloudskater·Oboro Envoy·Uyo, Silent Prophet·Floodbringer) · 대지를 하나둘 손으로 돌리면 → 뽑고 버리기, 약화, 주문 복사, 대지 눕히기가 난다. 자원을 줄이는 대신 손이 늘고 같은 대지를 다시 놓는다
- 대지를 손으로 거두며 뽑거나 손을 새로 바꿈 (생물, Soramaro, First to Dream·Soratami Seer·Soratami Mirror-Mage) · 대지를 하나에서 셋 되돌리면 → 뽑거나, 손을 새로 갈거나, 생물을 되돌린다
- 유물을 거두고 손의 유물을 놓음 (유물 생물, Master Transmuter) · 내 유물 하나를 손으로 돌리면 → 손의 유물 하나를 공짜로 놓는다. 등장 효과를 되풀이하고 비싼 유물을 싸게 내고 상대의 파괴도 피한다
- 값을 내면 덱으로 돌아가는 생물 (생물, Wayward Soul·Cerulean Sphinx·Borborygmos and Fblthp) · 적은 값으로 → 스스로 덱 맨 위, 셋째, 또는 섞여 들어간다. 제거를 피하되 다음 뽑기를 쓰게 된다

## 19. 카드를 새로 만들거나 영구히 고친다

검색어: 카드 생성, 복제, 영구 강화, 카드에 능력 새기기, 덱에 섞기, 상대 덱 훔치기

- 손의 카드에 영구히 벌칙이 붙음 (생물, Consuming Oni) · 내 턴 끝마다 → 손의 무작위 카드 하나가 '쓰면 생명을 잃는다'는 글을 영원히 얻는다
- 정해진 목록에서 무작위 카드를 만들어 손에 (유물, Goblin Influx Array) · 턴 끝마다 → 이 카드에 딸린 목록에서 한 장을 새로 만들어 손에 넣는다. 덱에 없던 카드가 생긴다
- 매 턴 새 카드를 만들어 손에 (생물·지속, Emporium Thopterist·Change the Narrative) · 턴 시작에 → 정해진 카드나 무작위 플레인즈워커를 만들어 손에 넣는다. 무작위로 받은 것은 어떤 색 자원으로도 쓸 수 있게 된다
- 손의 카드 하나를 영구히 고침 (주문, Argivian Welcome) · 손의 카드를 골라 → 언제든 쓸 수 있는 성질을 영원히 붙인다. 카드가 어디로 가든 남는다
- 손이 일곱 장이 될 때까지 카드를 만듦 (주문, Suntail Squadron) · 작은 새 생물 카드를 하나 만들고 → 손이 일곱 장보다 적으면 되풀이한다. 빈손일수록 이득이다
- 전장을 비우고 손의 생물을 영구히 키움 (주문, Begin Anew) · 모든 생물을 부수고 → 내 손의 생물 카드가 영원히 커진다. 손에 생물을 남겨 두고 쓰게 된다
- 쓸수록 세지는 주문 (주문, Hymn to the Ages) · 이 카드에 붙은 '강도' 수치만큼 → 뽑는다. 강도는 게임 중에 오르는 값이다
- 상대 덱에서 나온 생물 하나를 내 것으로 동화 (주변 카드, Gift of Perfection) · 상대마다 덱을 뒤져 처음 나온 생물을 공개하고 → 그 가운데 하나를 내 편으로 삼는다
- 남의 덱 카드를 복제한 손으로 갈아 치움 (주문, Juggle the Performance) · 모두 손을 버리고 → 오른쪽 사람 덱의 무작위 일곱 장을 복제해 손에 넣는다. 어떤 자원으로도 쓸 수 있다
- 부여마법이 들어오면 자기 복제를 손에 (생물, Mothlight Processionist) · 부여마법이 들어오거나 방이 다 열리면 → 같은 카드를 만들어 손에 넣고 턴 끝에 버린다
- 이름이 다른 동료를 만들어 하나는 바로 놓음 (주문, Swine Rebellion) · 이름이 다른 멧돼지가 둘 이하면 → 정해진 세 장 가운데 둘을 만들어 손에 넣고 하나를 전장에 놓는다
- 덱 속 대지에 영구히 뽑기 능력을 심음 (생물, Ambassador of Evendo) · 대지가 들어올 때마다 → 덱의 무작위 대지가 '누우면 한 장 뽑기'를 영원히 얻는다. 미리 심어 두고 뽑히기를 기다린다
- 자기와 손의 생물이 함께 영구히 자람 (생물, Longtusk Stalker) · 에너지 둘을 내면 → 이 생물과 손의 생물 하나가 영원히 커진다
- 생물을 겨눌 때마다 같은 주문을 만듦 (주변 카드, Glorifying Verse) · 생물을 겨누는 주문을 쓸 때마다 → 정해진 주문 한 장을 새로 만들어 손에 넣는다
- 찾은 대지가 영구히 단서를 겸함 (주문, Woodland Investigation) · 기본 대지를 찾아 손에 넣고 → 그 대지는 영원히 '값을 내고 희생하면 한 장 뽑기'를 갖는다. 늦게는 대지를 카드로 바꾼다
- 손의 생물 전부가 영구히 자람 (주문, Grow Old Together) · 덱 위 열 장에서 생물 둘을 무작위로 얻고 → 손의 모든 생물이 영원히 커진다
- 종족마다 정해진 카드를 덱 위 가까이에 심음 (생물, Sliver Weftwinder) · 같은 종족이 들어올 때마다 → 정해진 목록의 무작위 카드가 덱 위 다섯 장 안에 섞여 들고 한 장 뽑는다
- 덱 속 다음 생물까지 영구히 고침 (생물, Improvising Aerialist) · 누운 채 살아남으면 → 자기와 덱에서 가장 위의 날지 못하는 생물이 영원히 비행을 얻는다
- 덱에서 손으로 온 생물이 영구히 자람 (지속, Volatile Rift) · 생물이 덱에서 손에 들어올 때마다 → 내 색 가짓수만큼 공격력이 영원히 는다
- 내 덱에 카드를 만들어 섞음 (지속·생물·유물, Case of the Lost Witness·Nylea's Oracle·Dragonweave Tapestry) · 들어올 때 정해진 카드를 여러 장 만들어 → 덱에 섞는다. Nylea's Oracle은 덱이 처음보다 커졌으면 내 생물 전부를 키운다
- 상대 덱의 생물을 복제해 내 손에 (생물, Lae'zel, Githyanki Warrior·Clone Crafter) · 들어올 때 → 상대 덱의 무작위 생물을 복제해 손에 넣고, 어떤 색 자원으로도 쓸 수 있다
- 손과 덱의 대지가 영구히 생물이 됨 (생물, Wildgrove Summoner) · 들어올 때 → 손과 덱의 숲 카드가 모두 3/4 생물을 겸한다
- 골라서 새 카드를 만듦 (생물·유물, Paradigm Shifter·Motivated Muralist·Preponderant Pearl) · 들어올 때 → 정해진 목록에서 고른 카드나 이름이 정해진 카드를 만들어 손에 넣는다
- 다음 주문의 복제를 손에 (주문, Spellchain Scatter) · 이번 턴 다음에 쓰는 주문을 → 복제해 손에 넣는다. 값을 더 내지 않았으면 다음 내 턴 끝에 버린다
- 문을 열면 같은 카드를 또 만듦 (지속, Solitary Study) · 이 문을 열면 → 같은 카드의 복제가 손에 들어와 끝없이 이어진다
- 상대 덱에서 훔쳐 쓰기를 되풀이함 (생물, Grenzo, Crooked Jailer·Impetuous Lootmonger) · 들어올 때나 턴 시작마다 → 상대 덱의 무작위 몇 장 가운데 하나를 골라 두고 내가 쓸 수 있다
- 덱 위쪽에 새 카드를 끼워 넣음 (생물, Jessie Zane, Fangbringer·Sandcloud Harbinger) · 들어오거나 정한 종족을 쓸 때 → 정해진 카드를 만들어 덱 위 몇 장 안에 섞는다. Sandcloud Harbinger는 모두의 덱에 넣는다
- 쓸 때마다 같은 이름이 모두 강해짐 (생물, Chittering Skullspeaker) · 들어올 때 내 같은 이름 카드의 '강도'가 하나 오르고 → 그만큼 뽑고 생명을 잃는다. 두 번째부터 점점 커진다
- 손의 카드 한 장에 영구한 능력을 새김 (생물, Mentor of Evos Isle·Leonin Sanctifier·Veteran Charger·Spelldrain Assassin) · 들어올 때 손의 생물이나 주문을 골라 → 비행, 생명 흡수, 크기, 복사 같은 성질을 영원히 준다. 가장 오래 쓸 카드를 고른다
- 들어올 때 이름난 카드를 만들어 손에 (생물, Darksteel Hydra·Quicksilver Lapidary·Thayan Evokers·Sigardian Evangel) · 들어오면 → 정해진 싼 카드를 새로 만들어 손에 넣는다. Sigardian Evangel은 자기 복제를 주고 턴 끝에 버리게 한다
- 쓰는 중인 주문을 복제해 가짐 (생물, Futurist Spellthief) · 들어올 때 지금 쓰이고 있는 주문을 골라 → 복제해 손에 넣고 어떤 색 자원으로도 쓸 수 있다
- 아주 센 카드들을 덱에 섞음 (생물, Oracle of the Alpha·Urza's Construction Drone·Indris, the Hydrostatic Surge·Jewel Mine Overseer) · 들어올 때 이름이 정해진 카드 여러 장을 만들어 → 덱에 섞는다. 그 뒤로 뽑기 하나하나가 비싸진다
- 정해진 목록에서 셋 중 하나를 고름 (유물·생물, Key to the Archive·Ominous Traveler) · 들어올 때 목록에서 나온 카드들 가운데 하나를 골라 → 손에 넣는다. Ominous Traveler로 얻은 카드를 쓰면 이 생물이 손으로 돌아온다
- 전장과 손의 같은 종족이 영구히 보호받음 (생물, Rimewall Protector) · 들어올 때 → 전장과 손의 거인과 마법사가 영원히 '겨누려면 값을 더 내야 함'을 얻는다
- 상대 덱을 두 번 턺 (지속, Triumphant Getaway) · 들어올 때 상대 덱의 무작위 카드 가운데 하나를 골라 두기를 두 번 → 내 것처럼 쓸 수 있다
- 되돌린 생물이 영구히 천사가 됨 (생물, Skyline Savior) · 들어올 때 내 것 하나를 손으로 돌려 → 생물이면 영원히 커지고 비행하는 천사가 된다
- 손과 전장의 고른 종족이 영구히 자람 (유물 생물, Coalition Construct) · 들어올 때 정해 둔 종족의 다른 생물과 손의 카드가 → 영원히 커진다
- 상대 손의 카드에 영구한 벌칙을 새김 (생물, Boareskyr Tollkeeper·Wingbright Thief) · 들어올 때 상대 손에서 하나를 골라 → '누운 채 들어온다'나 '쓰면 상대들이 뽑고 회복한다'를 영원히 붙인다. 빼앗지 않고 쓰기 싫게 만든다
- 손의 생물에 값과 크기를 영구히 얹음 (생물, Guildpact Greenwalker) · 들어올 때 손의 생물 하나에 → 값을 더 얹는 대신 크기를 넷씩 영원히 키운다
- 손의 생물이 모두 영구히 자람 (생물, Klement, Novice Acolyte) · 들어올 때 → 손의 생물 카드 전부가 영원히 커진다. 손을 채운 채 내야 좋다
- 덱에서 온 같은 종족을 복제함 (생물, Kithkin Brinefarer) · 덱에서 손으로 같은 종족이 들어올 때마다 → 그 카드의 복제를 하나 더 손에 넣는다. 뽑기가 두 배가 된다
- 들어온 대지가 영구히 카드 교환권이 됨 (생물, Gitrog, Horror of Zhava) · 내 대지가 들어올 때마다 → '값을 내고 희생하면 한 장 뽑기'를 영원히 얻는다
- 버린 카드의 복제를 남이 가짐 (생물, Gutmorn, Pactbound Servant) · 내 턴에 누가 버리면 그 사람이 다른 사람을 골라 → 고른 사람이 버린 카드의 복제를 갖고 어떤 색으로든 쓸 수 있다
- 상대가 주문을 쓸 때마다 덱의 생물이 자람 (생물, Bramblearmor Brawler) · 상대가 생물 아닌 주문을 쓰면 → 내 덱의 모든 생물 카드가 영원히 커진다. 뽑힐 때쯤 큰 생물이 되어 있다
- 덱에서 쓴 생물이 작은 새가 됨 (생물, Wickerwing Effigy) · 덱에서 생물 주문을 쓰면 → 그 생물은 1/1 비행 새가 된다. 큰 능력이 있는 생물은 크기가 작아도 괜찮다
- 첫 주문의 복제가 생물로 잠깐 나옴 (생물, Dragonsoul Prodigy) · 매 턴 처음 쓴 '징조' 주문을 → 복제해 전장에 놓아 바로 공격하고, 턴 끝에 덱에 섞는다
- 뽑은 용이 영구히 자람 (생물, Darigaaz's Whelp) · 용 카드를 뽑을 때마다 → 그 카드가 영원히 커진다
- 얻은 생명만큼 손의 생물이 영구히 자람 (생물, Golden Sidekick) · 생명을 얻으면 → 손의 무작위 생물이 그만큼 영원히 커진다
- 희생할 때마다 덱이나 손의 생물이 자람 (생물·지속, Dalkovan Outrider·Scour the Scene) · 희생할 때마다 → 덱에서 가장 위의 생물이나 손의 생물이 영원히 커진다
- 무작위로 얻은 카드가 뒷면 생물로도 나옴 (생물, Lurker in the Deep) · 내 턴에 무작위로 카드를 찾아오면 → 그 복제를 만들어 뒷면 생물로 놓는다
- 직업 무리가 들어올 때마다 손의 생물이 자람 (생물, Angel of Unity) · 이 생물이 들어오거나 파티 직업의 주문을 쓰면 → 손의 그런 생물 하나가 영원히 커진다
- 손의 카드가 영구히 다른 몸이 되어 나옴 (주문, Kavaron Consumed) · 손의 유물이나 생물을 놓아 → 영원히 4/4 유물 생물이 되게 하고 턴 끝에 희생한다
- 전장과 손의 같은 종족을 함께 영구히 키움 (플레인즈워커, Freyalise, Skyshroud Partisan) · 엘프 하나를 세우면 → 그 엘프와 손의 무작위 엘프가 영원히 커진다
- 버리면 같은 카드가 또 생김 (유물, Phyrexian Scrapyard) · 한 장을 버리면 → 이 카드와 같은 새 카드를 만들어 손에 넣는다
- 손에서 보여 주면 영구히 용이 됨 (생물, Heir to Dragonfire) · 값을 내고 손의 이 카드를 공개할 때마다 → 영원히 커지고 비행하는 용이 된다. 턴이 남으면 손에서 키운 뒤 내보낸다
- 매 턴 손의 생물을 재빠르게 (생물, Kobold Warcaller) · 눕히면 손의 생물 하나가 → 영원히 나오자마자 공격할 수 있게 된다
- 매 턴 이름난 주문을 만들어 가짐 (유물·생물, Tome of the Infinite·Experimental Pilot) · 눕히거나 손패 둘을 버리면 → 정해진 목록의 카드를 무작위로, 또는 셋 중 골라 손에 넣는다
- 손의 카드가 모두 유물이나 부여마법을 겸함 (생물, Kami of Transmutation) · 고르면 손의 전장용 카드 전부가 → 영원히 유물이나 부여마법을 겸한다. 그 종류를 세거나 찾는 카드들이 전부 켜진다

## 20. 카드를 뒷면으로 놓거나 뒤집는다

검색어: 뒷면, 변신, 정체 숨기기, 뒤집기, 가짜 생물

- 상대 덱 위 카드를 내 뒷면 생물로 (생물, Thieving Amalgam) · 상대 턴 시작마다 → 그 덱 맨 위 카드를 뒷면 2/2 생물로 내 쪽에 놓는다
- 덱 위 카드를 매 턴 뒷면 생물로 (생물·지속, Whisperwood Elemental·Primordial Mist) · 내 턴 끝마다 → 덱 맨 위 카드를 뒷면 2/2 생물로 놓는다. 진짜 생물 카드였으면 나중에 값을 내고 뒤집는다
- 덱 맨 위가 주문이면 변신 (생물, Delver of Secrets) · 턴 시작에 덱 맨 위를 봐서 순간마법이나 집중마법을 공개하면 → 더 센 뒷면으로 바뀐다
- 덱 위 카드를 보호가 달린 뒷면 생물로 (지속, Veiled Ascension) · 턴 시작에 → 덱 맨 위 카드를 지목하면 값을 더 내야 하는 뒷면 생물로 놓을 수 있다
- 덱 위 다섯 중 둘을 뒷면 생물로 (주문, Hide in Plain Sight·Write into Being·Ethereal Ambush) · 덱 위 카드를 골라 → 뒷면 2/2 생물로 놓는다. 상대는 그것이 무엇인지 모른다
- 뒤집는 값이 자원이 아님 (생물, Gathan Raiders·Fathom Seer·Raven Guild Initiate·Watcher of the Roost) · 뒷면으로 놓은 생물을 → 손패를 버리거나, 대지를 손으로 돌리거나, 특정 색 카드를 보여 주기만 해도 앞면으로 뒤집는다. 자원이 없어 보일 때도 상대를 속일 수 있다
- 손패를 뒷면 생물로 놓고 그만큼 뽑음 (생물, Kozilek, the Broken Reality) · 쓰는 순간 둘까지 저마다 손의 카드 두 장을 뒷면 생물로 놓고 → 놓인 장수만큼 내가 뽑는다. 쓸모없는 손패가 몸이 된다
- 덱 위 카드를 뒷면으로 놓고 스스로 붙음 (부착, Cryptic Coat) · 들어올 때 덱 맨 위 카드를 뒷면 생물로 놓고 → 그 생물에 붙는다. 붙일 생물이 없어도 된다
- 뒷면 카드가 없으면 손으로 돌아가며 하나 만듦 (생물, Glitch Interpreter) · 들어올 때 내 뒷면 카드가 없으면 → 이것은 손으로 돌아가고 덱 위에서 뒷면 생물을 하나 만든다
- 덱 위 카드를 뒷면으로 놓고 부착물이 됨 (지속, Cloudform) · 들어올 때 덱 맨 위를 뒷면 생물로 놓고 → 이것이 부착물이 되어 거기 붙는다
- 뒤집히는 순간 터지는 효과 (생물, Fathom Seer·Thousand Winds·Imperial Hellkite·Fugitive Codebreaker·Echo Tracer) · 뒷면으로 놓았다가 앞면으로 뒤집으면 → 뽑기, 누운 생물 모두 되돌리기, 종족 찾기, 손 갈아 치우기가 난다. 상대는 뒷면 생물마다 이런 일을 걱정한다
- 뒷면 카드가 들어오거나 뒤집힐 때마다 이득 (지속·생물, They Came from the Pipes·Trail of Mystery·Secret Plans·Aphetto Runecaster) · 뒷면 생물이 들어오거나 앞면이 되면 → 뽑거나 대지를 찾는다. 뒷면 카드로만 덱을 짜게 된다
- 손에서 주문을 쓸 때마다 뒷면 생물 (지속, Cryptic Pursuit·Ugin's Mastery) · 손에서 순간마법이나 집중마법, 또는 무색 생물을 쓰면 → 덱 맨 위 카드를 뒷면 생물로 놓는다
- 손패를 전부 뒷면 5/5로 놓음 (플레인즈워커, Tezzeret, Cruel Machinist) · 마지막 능력으로 → 손의 카드를 몇 장이든 뒷면 유물 생물로 전장에 놓는다. 무슨 카드든 전력이 된다
- 뒷면 카드를 까 봄 (생물, Hauntwoods Shrieker·Smoke Teller) · 값을 내고 뒷면 카드를 보거나 공개해 → 생물이면 그 자리에서 뒤집어 준다. 원래 값을 아낀다
- 손의 카드를 뒷면 생물로 놓음 (유물·생물, Scroll of Fate·Vannifar, Evolved Enigma) · 손의 카드 한 장을 → 뒷면 2/2 생물로 전장에 놓는다. 쓸 수 없는 카드도 몸이 되고 생물이면 나중에 값을 내고 뒤집을 수 있다
- 손 전체를 뒷면 생물로 깔고 일곱 장 (이야기, The Battle of Dragon Brothers) · 정한 장에 → 손을 전부 뒷면 생물로 놓고 일곱 장 뽑거나, 덱 위 셋을 뒷면으로 놓는다

## 21. 감춘 정보를 보거나 맞히거나 몰래 고른다

검색어: 정보, 손 공개, 맞히기, 허세, 비밀 선택, 입찰, 눈치싸움

- 상대 덱에서 가장 흔한 종족을 적어 둠 (생물·지속, Banescale Serpent·Favored Enemy) · 들어올 때 → 상대 덱에 가장 많은 종족을 기록해 두고 다른 능력이 그 기록을 쓴다
- 상대 손을 보고 이름이나 종류를 지목 (생물·유물, Sorcerous Spyglass·Alhammarret, High Arbiter·Arachne, Psionic Weaver) · 들어올 때 상대 손을 보고 → 카드 이름이나 종류 하나를 고른다. 고른 것은 이 카드의 다른 효과가 막거나 노리는 대상이 된다
- 둘이 몰래 골라 맞춰 보는 카드 (유물, Buzzing Whack-a-Doodle) · 나와 상대가 두 단어 가운데 하나를 몰래 골라 → 같으면 그 능력을, 다르면 셋째 능력을 갖는다
- 숫자 맞히기 (지속, The Toymaker's Trap) · 턴 시작에 1에서 5 가운데 아직 안 고른 수를 몰래 정하고 상대가 맞힌다 → 틀리면 상대는 말한 수만큼 생명을 잃고 나는 뽑는다. 맞히면 이 카드가 사라진다. 고를 수가 줄어 갈수록 맞히기 쉬워진다
- 물건을 몰래 숨겼다가 한꺼번에 공개 (주문, Goblin Game) · 각자 물건을 하나 이상 숨겨 동시에 보이고 → 보인 수만큼 생명을 잃고, 가장 적게 낸 사람은 남은 생명의 절반을 더 잃는다. 눈치싸움이 된다
- 생명으로 입찰해 카드를 삼 (주문, Pain's Reward) · 돌아가며 생명을 더 높이 부르고 → 가장 높게 부른 사람이 그만큼 잃고 네 장을 뽑는다
- 각자 몰래 지목한 생물이 모두 죽음 (주문, Call to the Void) · 자기 생물 하나와 남의 생물 하나를 몰래 고르고 → 공개해 고른 생물을 전부 부순다
- 손을 훔쳐보는 주문 (주문, Peek·Sorcerous Sight·Spy Network) · 상대의 손, 덱 맨 위, 뒷면 생물을 보고 → 한 장 뽑거나 내 덱 위를 정리한다
- 덱 맨 위나 손이 늘 공개됨 (지속·생물, Benjamin Sisko, Besieged·Wizened Snitches·Wandering Eye·Enduring Renewal) · 있는 동안 → 내 덱 맨 위나 모두의 손을 펼쳐 놓고 논다. 서로 다음 수를 계산할 수 있다
- 뽑는 카드를 모두 공개 (차원, Sea of Sand) · 있는 동안 → 모두 뽑은 카드를 보여 주어야 한다
- 상대 덱 맨 위를 확인하고 섞음 (주문, Prophecy) · 상대 덱 맨 위를 공개해 대지면 생명을 얻고 → 그 덱을 섞는다
- 상대 손의 특정 색을 세어 뽑음 (주문, Baleful Stare) · 손을 공개하게 해 → 붉은 카드와 산마다 한 장씩 뽑는다
- 상대 손패 수만큼 회복하며 훔쳐봄 (주문, Search Warrant) · 손을 공개하게 하고 → 그 장수만큼 생명을 얻는다
- 들어올 때 손이나 덱 위를 훔쳐봄 (생물, Wu Scout·Ingenious Thief·Merfolk Observer) · 들어오면 → 상대의 손 전체나 덱 맨 위를 본다
- 둘이 몰래 상대의 생물 하나씩 지목 (생물, Negan, the Cold-Blooded) · 들어올 때 나와 상대가 그 상대의 생물을 하나씩 몰래 고르고 → 공개해 고른 것을 모두 희생한다. 서로 다르게 고르면 둘, 같으면 하나를 잃는다
- 뒷면 카드와 덱 위를 늘 볼 수 있음 (유물·생물, Lens of Clarity·Keeper of the Lens·Bolas's Citadel) · 있는 동안 → 상대의 뒷면 카드나 내 덱 맨 위를 언제든 본다. 덱 위를 보는 문구는 거기서 쓰게 해 주는 능력과 짝을 이룬다
- 손에 그 카드가 있는지 맞히게 함 (유물, Liar's Pendulum) · 카드 이름을 말하고 상대가 내 손에 있는지 없는지 맞힌다 → 틀렸고 내가 손을 보여 주면 한 장 뽑는다. 허세와 진짜를 섞는다
- 상대 손의 색과 장수를 맞히면 뽑음 (유물, Scrying Glass) · 숫자와 색을 말하고 상대가 손을 공개해 → 그 색이 꼭 그 장수면 한 장 뽑는다
- 때리면서 손패 한 장을 까 보게 함 (생물, Hired Torturer) · 눕히면 상대가 생명 둘을 잃고 → 손에서 무작위 한 장을 공개한다
- 훔쳐보고 다음 턴에 뽑는 공짜 유물 (유물, Urza's Bauble·Mishra's Bauble) · 희생하면 상대 손의 무작위 카드나 덱 맨 위를 보고 → 다음 턴 시작에 한 장 뽑는다. 덱의 장수를 사실상 줄여 준다

## 22. 결과가 무작위로 정해진다

검색어: 주사위, 동전, 무작위, 확률, 덱 뒤집기

- 주사위 눈에 따라 뽑는 질이 달라짐 (주문·생물, Contact Other Plane·Nothic·Treasure Chest) · 이십면체 주사위를 굴려 → 낮으면 한 장, 중간이면 여러 장, 최고 눈이면 훨씬 큰 보상이 나온다. Nothic은 많이 뽑을수록 생명도 더 잃는다
- 주사위로 찾은 카드의 자리가 정해짐 (생물, Druid of the Emerald Grove) · 카드를 찾은 뒤 주사위를 굴려 → 낮으면 전부 손으로, 높으면 한 장은 바로 전장에 놓인다
- 주사위로 자기 자신을 돌려받음 (생물, Loathsome Troll) · 주사위를 굴려 → 낮은 눈이면 덱 맨 위로, 중간 눈이면 손으로 돌아온다
- 덱 맨 위가 대지면 죽고 아니면 강해짐 (부착, Paroxysm) · 턴 시작마다 덱 맨 위를 공개해 → 대지면 그 생물이 부서지고, 아니면 크게 강해진다
- 동전에서 지면 손으로 돌아가는 생물 (생물, Scoria Wurm) · 턴 시작마다 동전을 던져 → 지면 손으로 돌아간다
- 이름을 맞히면 세 장 (주문, Mise) · 이름을 말하고 덱 맨 위를 공개해 → 맞으면 세 장 뽑는다. 미리 덱 위를 봐 두게 된다
- 몇 번 던질지 스스로 정하는 동전 (주문, Squee's Revenge) · 횟수를 정하고 그만큼 동전을 던져 → 전부 이기면 횟수의 두 배를 뽑고 한 번이라도 지면 아무것도 없다
- 덱 맨 위 값으로 겨뤄 더 버리게 함 (주문, Pulling Teeth) · 서로 덱 맨 위를 공개해 견주고 → 이기면 두 장, 지면 한 장을 버리게 한다
- 주사위를 굴릴 때마다 강해지고 눈이 높으면 뽑음 (생물, Farideh, Devil's Chosen) · 주사위를 굴리면 → 하늘을 날고, 10 이상이 있으면 한 장 뽑는다
- 부순 자리를 무작위로 같은 종류가 채움 (주문, Wild Magic Surge) · 상대 것을 부수면 → 그 덱을 뒤져 같은 종류의 카드가 처음 나온 것을 대신 놓는다. 더 센 것이 나올 수도 있다
- 덱 위로 겨뤄 이기면 다시 쓰는 뽑기 (주문, Research the Deep) · 한 장 뽑고 서로 덱 맨 위 카드의 값을 견줘 → 이기면 이 주문이 손으로 돌아온다
- 모두 뽑고 무작위로 버림 (주문, Burning Inquiry) · 모두 세 장을 뽑고 → 무작위로 세 장을 버린다. 상대가 짜 둔 손을 헝클어뜨린다
- 전장을 통째로 섞고 같은 수를 다시 뽑아 놓음 (주문, Warp World) · 모두 자기 전장 카드를 덱에 섞고 → 그 수만큼 덱 위를 공개해 전장용 카드를 놓는다. 토큰처럼 싼 것을 많이 가진 쪽이 이득이다
- 매 턴 다른 생물로 바뀌는 부착물 (부착, Shifting Shadow) · 내 턴 시작에 붙은 생물이 부서지고 → 덱에서 처음 나온 생물이 대신 놓이며 이것이 옮겨 붙는다
- 주사위 눈만큼 덱 위를 봄 (지속, Netherese Puzzle-Ward) · 턴 시작에 사면체 주사위를 굴려 → 그 수만큼 덱 위를 정리한다
- 주사위 최고 눈이면 뽑음 (지속, Netherese Puzzle-Ward) · 어떤 주사위든 가장 높은 눈이 나오면 → 한 장 뽑는다
- 주사위에 손패 수를 더함 (주문, Diviner's Portent) · 이십면체 눈에 손패 장수를 더해 → 기준을 넘으면 덱 위를 정리한 뒤 뽑고, 아니면 그냥 뽑는다. 손이 많을수록 잘 터진다
- 주사위 눈이 찾는 종류를 정함 (주문, Goblin Tutor) · 육면체를 굴려 → 1이면 꽝이고 나머지는 눈마다 정해진 종류의 카드를 찾는다
- 주사위 눈만큼 깊이 덱에 묻음 (주문, Time Out) · 전장의 카드를 → 육면체 눈만큼 아래에 꽂는다
- 셋을 고르면 무작위로 하나만 옴 (주문, Signal the Clans) · 이름이 다른 생물 셋을 보여 주고 → 무작위로 하나만 손에 온다. 셋 다 비슷하게 쓸모 있어야 한다
- 주사위로 찾아가는 놀이기구 (놀이기구, Information Booth·Bounce Chamber·Fortune Teller) · 턴마다 주사위를 굴려 켜진 불에 해당하면 → 뽑기, 상대의 가장 약한 생물 되돌리기, 덱 위 보기를 한다
- 나올 때 동전에서 지면 손으로 (생물, Wild Wurm) · 들어올 때 동전을 던져 → 지면 손으로 돌아온다. 값만 날리는 셈이다
- 동전에서 이긴 사람이 나올 때마다 뽑음 (생물, Zndrsplt, Eye of Wisdom) · 누구든 동전 던지기에서 이기면 → 내가 한 장 뽑는다
- 주문을 쓸 때마다 동전으로 되돌아오거나 복사됨 (생물, Krark, the Thumbless) · 순간마법이나 집중마법을 쓸 때 동전을 던져 → 지면 주문이 손으로 돌아오고 이기면 복사된다. 싼 주문이면 져도 다시 던지면 된다
- 상대 생물을 부수고 덱에서 나온 다른 생물로 바꿈 (차원, Jalira's Show) · 이동하거나 혼돈 눈이 나오면 생물 하나를 부수고 → 주인은 덱에서 처음 나온 생물을 놓는다
- 이길 때까지 이어지는 뽑기 (주문, Hoarder's Greed) · 두 장 뽑고 생명 둘을 잃은 뒤 덱 위로 겨뤄 → 이기면 처음부터 되풀이한다. 멈출 수 없어 죽을 수도 있다
- 동전에서 이길 때까지 돌리는 상자 (유물, Sorcerer's Strongbox) · 값을 내고 동전을 던져 → 이기면 희생하고 세 장 뽑는다. 지면 다음에 다시 던진다
- 주사위에서 손패 수를 뺀 눈 (유물, The Deck of Many Things) · 이십면체 눈에서 손패 장수를 빼 → 0 이하면 손을 모두 버리고, 높으면 두 장을 뽑거나 더 큰 일이 난다. 손을 비우고 굴려야 안전하다
- 손으로 돌아갈지 죽을지 동전에 맡김 (생물, Viashino Sandswimmer) · 값을 내고 동전을 던져 → 이기면 손으로 돌아오고 지면 희생된다. 어차피 죽을 때 쓴다

## 23. 상대와 이득을 나누거나 상대에게 고르게 한다

검색어: 다인전, 거래, 투표, 선택, 모두에게 적용, 따라잡기, 선물

- 주사위로 나만 뽑을지 모두 뽑을지 갈림 (생물, Simon, Wild Magic Sorcerer) · 주사위를 굴려 → 낮으면 모두가, 중간 눈이면 나만 뽑는다
- 모두가 더 뽑는 물건 (유물·생물, Howling Mine·Kami of the Crescent Moon·Font of Mythos) · 각자 뽑기 단계마다 → 한두 장을 더 뽑는다. Howling Mine은 눕혀 두면 멈추므로 상대 차례에만 꺼 놓을 수 있다
- 모두 생명을 잃고 더 뽑음 (생물, Seizan, Perverter of Truth) · 각자 턴 시작에 → 생명 둘을 잃고 두 장을 뽑는다
- 상대에게 붙이고 함께 뽑음 (부착, Tenuous Truce) · 붙은 상대의 턴 끝마다 → 나와 그 상대가 한 장씩 뽑는다. 서로 공격하지 않을 까닭이 생긴다
- 모두에게 대지를 놓을 기회를 주고 못 하면 뽑게 함 (생물, Kynaios and Tiro of Meletis) · 턴 끝에 나는 뽑고 모두 손의 대지를 하나 놓을 수 있는데 → 놓지 않은 상대는 대신 한 장 뽑는다
- 버리거나 내가 공짜로 내려놓거나 (생물, Dr. Eggman) · 턴 끝에 상대마다 골라야 한다 → 한 장을 버리거나, 내가 손의 기계 하나를 공짜로 놓는 것을 허락한다
- 같은 종류를 바치지 않으면 내가 뽑음 (생물, Braids, Arisen Nightmare) · 턴 끝에 내 카드 하나를 희생하면 → 상대도 같은 종류를 희생해야 하고, 안 하는 상대마다 생명을 잃고 내가 한 장 뽑는다
- 강한 대신 상대가 매 턴 뽑음 (생물, Master of the Feast) · 내 턴 시작마다 → 상대가 한 장씩 뽑는다. 빨리 끝내야 하는 생물이다
- 상대 하나를 골라 함께 이득 (주문, Intellectual Offering·Infernal Offering) · 상대 한 명을 골라 → 둘이 같이 뽑거나, 생물을 하나씩 바치고 두 장씩 뽑는다. 여럿이 할 때 편을 만든다
- 나와 한 명이 함께 원하는 카드를 찾음 (주문, Scheming Symmetry) · 두 사람을 골라 → 각자 원하는 카드를 찾아 덱 맨 위에 둔다. 상대가 뽑기 전에 이기거나 그 덱을 섞게 만든다
- 투표로 희생과 버리기 수를 정함 (주문, Capital Punishment·Selvala's Stampede) · 돌아가며 둘 중 하나에 표를 던지면 → 표마다 다른 효과가 한 번씩 난다. 어느 쪽에 던져도 내게 이득이다
- 누구나 값을 내고 약하게 만드는 생물 (생물, Oona's Prowler) · 아무 플레이어나 한 장을 버리면 → 이 생물의 공격력이 그 턴 동안 줄어든다. 상대에게 맞을지 버릴지를 고르게 한다
- 희생하면 상대에게 넘어가는 생물 (생물, Plague Reaver) · 두 장을 버리고 희생하면 → 다음 상대 턴에 그 상대의 전장에 나타난다. 해로운 능력을 가진 생물을 떠넘긴다
- 아무나 값을 내면 도로 버리게 되는 뽑기 (주문, Rhystic Scrying) · 세 장 뽑은 뒤 → 누구든 자원 둘을 내면 내가 세 장을 버린다. 상대의 자원이 바닥난 때에 쓴다
- 가장 적은 사람에게 모두 맞춤 (주문, Balance·Restore Balance·Balancing Act) · 대지, 생물, 손패를 → 가장 적게 가진 사람의 수에 맞춰 모두 줄인다. 내가 먼저 비워 두고 쓰면 상대만 잃는다
- 모두 함께 뽑는 주문 (주문, Prosperity·Vision Skeins·Variable Chaser) · 쓰면 → 모두가 같은 수를 뽑는다. 상대 덱을 말려 끝내는 데도 쓴다
- 모두가 생명, 손패, 생물, 대지를 함께 잃음 (주문, Smallpox·Pox·Death Cloud·Fraying Omnipotence) · 쓰면 → 각 자원에서 하나, 3분의 1, 절반, 또는 정한 수를 모두가 잃는다. 비율로 깎는 카드는 많이 가진 쪽이 더 잃는다
- 덜 뽑은 만큼 회복 (주문, Temporary Truce) · 모두 두 장까지 뽑을 수 있고 → 안 뽑은 장수마다 생명 둘을 얻는다
- 손해 볼 사람에게 먼저 한 장 주는 싹쓸이 (주문, Shatter the Sky·Depopulate) · 큰 생물이나 여러 색 생물을 가진 사람은 한 장 뽑고 → 모든 생물이 부서진다. 내가 그 조건을 맞춰 두면 함께 뽑는다
- 모두의 대지를 다섯으로 맞춤 (주문, Natural Balance) · 여섯 이상은 다섯만 남기고 희생하고 → 넷 이하는 모자란 만큼 덱에서 찾는다
- 남의 생물끼리 바꾸거나 뽑음 (주문, Modify Memory) · 주인이 다른 두 생물의 주인을 맞바꾸고 → 둘 다 내 것이 아니었으면 세 장 뽑는다
- 사람마다 친구인지 적인지 정함 (주문, Pir's Whim) · 플레이어마다 하나를 골라 → 친구는 대지를 찾고 적은 유물이나 부여마법을 희생한다
- 상대에게 세 장을 주고 나도 세 장 (이야기, The Legend of Yangchen·Armor Wars) · 상대가 뽑게 하면 → 나도 뽑는다. Armor Wars는 내가 내 유물 수만큼 뽑고 상대는 한 장씩 뽑는다
- 투표로 죽일 생물을 정하고 아무 표도 없으면 모두 뽑음 (이야기, Vault 11: Voter's Dilemma) · 각자 생물 하나에 몰래 표를 던지거나 비워 → 표가 가장 많은 생물이 부서지고, 아무도 안 찍었으면 모두 한 장 뽑는다. 서로 믿으면 이득인 구조다
- 상대가 내 덱에서 골라 주는 찾기 (주문, Guided Passage·Manifold Insights·Turtles Forever) · 덱 전체나 위 열 장, 또는 내가 고른 넷을 공개하고 → 상대가 고른 카드를 내가 손에 넣는다. 무엇을 줘도 아픈 카드만 남겨 두게 된다
- 두 더미로 나누고 상대가 고름 (주문, Truth or Tale) · 위 다섯 장을 내가 두 더미로 나누면 상대가 한 더미를 고르고 → 거기서 한 장만 갖는다. 원하는 카드를 어느 쪽에 숨길지 겨룬다
- 서로 번갈아 하나씩 골라 감 (주문, Memories Returning) · 위 다섯 장을 펴고 → 내가 하나 가지면 상대가 하나를 밑으로 보내기를 되풀이해 셋을 얻는다
- 넷을 고르면 상대가 둘을 빼앗음 (주문, Threats Undetected) · 공격력이 서로 다른 생물 넷까지 보여 주고 → 상대가 둘을 덱에 돌려보내고 남은 것을 내가 갖는다
- 남에게 넘어가면 두 장 뽑는 생물 (생물, Khârn the Betrayer) · 이 생물이 내 손을 떠나 남의 것이 되면 → 두 장 뽑는다
- 생명을 잃을지 생물을 하나 더 잃을지 고르게 함 (주문, This Is How It Ends) · 생물을 덱에 섞게 한 뒤 → 주인은 생명 다섯을 잃거나 생물 하나를 더 섞는다
- 상대가 원하는 만큼 되풀이하는 함께 뽑기 (주문, Trade Secrets) · 상대가 두 장, 내가 네 장까지 뽑고 → 상대는 원하는 만큼 이 과정을 되풀이할 수 있다. 여럿이 할 때 둘이 짜면 끝없이 뽑는다
- 당한 사람이 이어서 쓸 수 있는 버리기 (주문, Chain of Smog) · 두 장을 버린 사람은 → 이 주문을 베껴 다른 사람을 겨눌 수 있다. 나를 겨누어 스스로 끝없이 되풀이할 수도 있다
- 상대에게도 권하고 받아들일 때마다 내가 더 얻음 (주문, Tempt with Discovery) · 나는 대지를 찾고 상대마다 같은 것을 할지 묻는다 → 한 사람이 받아들일 때마다 나는 하나씩 더 찾는다. 모두 거절하는 것이 답이지만 혼자 거절하면 손해다
- 손 밖에서 쓴 첫 주문을 상대와 함께 베낌 (생물, The Twelfth Doctor) · 매 턴 손이 아닌 곳에서 처음 쓴 주문은 → 복사할 수 있고, 그러면 고른 상대도 복사본을 갖는다
- 뽑게 해 주거나 생명을 잃거나 (지속, Tell Me What You See) · 들어올 때 상대가 내게 한 장을 뽑게 해 주지 않으면 → 생명 넷을 잃는다. 상대가 덜 아픈 쪽을 고른다
- 무색 자원으로 안 내면 상대가 이득 (생물, Wumpus Aberration) · 쓸 때 정한 자원을 쓰지 않았으면 → 상대가 손의 생물 하나를 공짜로 놓는다. 자원 구성을 맞추라는 벌칙이다
- 대지가 뒤처진 사람을 채워 줌 (차원, Enigma Ridges) · 이 차원에 오면 → 가장 많은 사람과의 차이만큼 각자 기본 대지를 찾는다
- 나를 바칠지 동료를 바칠지 고르게 함 (계략 카드, Surrender Your Thoughts) · 상대 하나가 자기와 남들 가운데 고르면 → 자기는 네 장, 남들은 두 장씩 버린다. 편 사이를 시험한다
- 앞면 더미와 뒷면 더미로 나눔 (계략 카드, Choose Your Demise) · 위 네 장을 앞면과 뒷면 더미로 나누고 상대가 고르면 → 그 더미가 내 손에 온다. 숨긴 쪽을 미끼로 쓴다
- 누구든 대지를 바치면 물러가는 생물 (생물, Shivan Wumpus) · 들어올 때 아무나 대지 하나를 희생하면 → 이 생물은 덱 맨 위로 간다
- 강한 대신 상대가 손에서 공짜로 놓음 (생물, Iwamori of the Open Fist·Tempting Wurm·Hunted Wumpus·Charmed Griffin) · 값에 비해 큰 생물이 들어오면 → 상대가 손의 전설, 생물, 유물 등을 값 없이 놓을 수 있다. 상대 손이 빈 때를 노린다
- 강한 대신 상대가 덱에서 찾음 (생물, Old-Growth Dryads·Boldwyr Heavyweights·Hired Giant·Indentured Djinn) · 들어오면 → 상대가 대지나 생물을 찾아 놓거나 세 장까지 뽑는다
- 상대가 찾은 대지에서 하나씩 나누어 받음 (생물, Rootweaver Druid) · 상대마다 기본 대지를 셋까지 찾을 수 있고 → 그중 하나는 내 쪽에, 나머지는 자기 쪽에 놓는다. 주는 것보다 여러 사람에게서 받는 것이 많다
- 들어올 때 모두가 함께 뽑거나 대지를 찾음 (생물·지속, Soaring Show-Off·Noggle Ransacker·Jungle Wayfinder·Avatar of Growth·Borderland Explorer) · 들어오면 → 모두가 한두 장 뽑거나 기본 대지를 찾는다. 받은 것을 먼저 쓰는 쪽이 이득이다
- 우리 편만 손을 바꿈 (생물, Azra Bladeseeker) · 들어올 때 같은 편 모두가 한 장을 버리면 → 버린 사람은 한 장 뽑는다. 팀으로 할 때의 카드다
- 덱의 생물을 상대들에게 나눠 주고 서로 싸우게 함 (생물, Dack Fayden, Helping Hand) · 들어올 때 덱에서 상대 수만큼 생물을 꺼내 하나씩 나눠 주고 → 그 생물들은 게임 내내 나 말고 다른 사람을 공격해야 한다
- 나는 두 장, 상대도 한 장 정리 (유물 생물, Myr Custodian·Eager Construct) · 들어올 때 → 나와 상대가 함께 덱 위를 다듬는다. 양보가 붙은 만큼 싸다
- 상대에게 한 장 주고 나는 세 장 (생물, Sphinx of Enlightenment·Farsight Adept·Tataru Taru) · 들어올 때 → 상대도 조금 뽑고 나는 같거나 더 뽑는다
- 내 것을 상대에게 넘긴 수만큼 뽑음 (생물, Coveted Falcon) · 앞면으로 뒤집힐 때 내 카드를 원하는 만큼 상대에게 주면 → 준 수만큼 뽑는다. 토큰이나 해로운 카드를 떠넘긴다
- 누구든 주문을 쓰면 뽑음 (지속·차원, Unifying Theory·Horn of Plenty·Minamo·Coal Hill School·Glademuse) · 주문을 쓴 사람은 → 뽑거나 값을 내고 뽑는다. Glademuse는 남의 턴에 쓴 주문에만 보상을 준다
- 생물 아닌 주문을 쓰면 상대들이 뽑음 (생물, Heartwood Storyteller) · 누구든 생물이 아닌 주문을 쓰면 → 그 사람의 상대들이 한 장씩 뽑는다. 생물 위주인 내가 덕을 본다
- 여러 색 주문을 처음 쓰면 남들이 뽑음 (생물, Zenith Chronicler) · 각자 매 턴 첫 여러 색 주문을 쓰면 → 다른 모두가 한 장씩 뽑는다
- 범죄를 저지르면 뽑음 (차원, Tarnation) · 상대나 상대 것을 겨누는 행동을 하면 → 그 사람은 한 장 뽑을 수 있다. 서로 건드리게 만든다
- 대지를 놓은 사람이 뽑음 (유물, Horn of Greed) · 누구든 대지를 놓을 때마다 → 그 사람이 한 장 뽑는다
- 나와 같은 표를 던진 사람도 이득 (유물, Model of Unity) · 투표가 끝나면 → 나와 내가 찍은 쪽에 표를 던진 상대가 함께 덱 위 두 장을 정리한다. 표를 나에게 맞출 까닭을 준다
- 상대에게 한 장 주고 내 주문을 복사함 (생물, Alania, Divergent Storm) · 그 턴 처음 쓴 순간마법, 집중마법, 수달이면 → 상대가 한 장 뽑게 하고 내 주문을 베낄 수 있다
- 표결로 큰 효과 하나를 정함 (유물·주문, Coercive Portal·Bite of the Black Rose·Plea for Power) · 모두 둘 중 하나에 표를 던져 → 많은 쪽 효과만 난다. 비기면 정해진 쪽이 이긴다. 상대는 덜 아픈 쪽으로 뭉친다
- 내가 두 장, 남들은 한 장씩 (주문, Words of Wisdom·Secret Rendezvous) · 쓰면 → 나와 상대가 같거나 적게 뽑는다. 싸게 많이 뽑는 대가다
- 나도 상대도 뽑으며 충성도를 올림 (플레인즈워커, Jace Beleren·Teyo, Geometric Tactician) · 모두 뽑게 하면 충성도가 많이 오르고 → 나만 뽑으면 준다. 언제 욕심낼지를 고른다
- 더미를 상대가 나누고 내가 고름 (플레인즈워커, Jace, Architect of Thought) · 덱 위 세 장을 상대가 두 더미로 나누면 → 내가 한 더미를 가진다. 좋은 카드 하나와 나머지 둘 사이를 고른다
- 부수고 상대에게 두 장을 줌 (플레인즈워커, Ob Nixilis, the Hate-Twisted) · 생물 하나를 부수면 → 그 주인은 두 장을 뽑는다
- 누구나 쓸 수 있는 버튼 (지속, Excavation) · 아무 플레이어나 값 하나를 내고 자기 대지를 바치면 → 한 장 뽑는다
- 살리려면 상대에게 뽑게 해야 함 (유물 생물, Soldevi Sentry) · 부서지지 않게 막아 쓸 때마다 → 고른 상대가 한 장 뽑을 수 있다
- 주인과 쓰는 사람이 함께 이득 (유물, Pendant of Prosperity) · 쓴 사람과 원래 주인이 → 둘 다 한 장 뽑고 대지를 놓는다. 남에게 준 채로도 내가 이득을 본다
- 쓰면 옆 사람에게 넘어가는 뽑기 (유물, Hithlain Rope·Stiltzkin, Moogle Merchant) · Hithlain Rope는 한 장 뽑거나 대지를 찾으면 오른쪽 사람의 것이 되고 → Stiltzkin은 내 다른 카드를 상대에게 주어야 뽑는다
- 모두가 뽑게 하는 대지 (대지, Mikokoro, Center of the Sea·Geier Reach Sanitarium) · 눕히면 → 모두 한 장 뽑거나 뽑고 버린다
- 모두가 손의 대지나 유물을 놓게 하는 버튼 (아바타, Braids, Conjurer Adept Avatar) · 값을 내면 → 모두가 손의 대지나 유물 하나를 놓을 수 있다
- 남들이 돈을 내고 나를 때리고 뽑음 (생물, Xantcha, Sleeper Agent) · 아무나 값을 내면 → 이 생물을 다스리는 사람이 생명 둘을 잃고 낸 사람이 한 장 뽑는다. 상대 편에 놓아 두는 생물이다
- 같은 이름을 가진 사람은 모두 뽑음 (유물, Bonder's Ornament) · 눕히면 → 이 이름의 카드를 가진 모든 사람이 한 장씩 뽑는다
- 버튼 하나로 모두를 가장 적은 사람에 맞춤 (생물, Magus of the Balance) · 희생하면 → 대지, 생물, 손패를 가장 적은 사람 수에 모두 맞춘다
- 죽으면서 남들에게 뽑게 함 (생물, Deadpool, Trading Card) · 값을 내고 희생하면 → 다른 모든 사람이 한 장씩 뽑는다
- 모두가 뽑는 버튼 (유물·생물, Temple Bell·Lore Broker·Kwain, Itinerant Meddler·Folio of Fancies) · 눕히면 → 모두 한 장 이상 뽑는다. 회복이 붙거나, 뽑고 버리거나, 낸 값만큼 뽑는 변형이 있다
- 상대 하나와 함께 뽑는 버튼 (생물, Loran of the Third Path·Commander William Riker·Princess Irulan Corrino) · 눕히면 → 나와 고른 상대가 같은 수를 뽑는다. Princess Irulan Corrino는 상대가 둘째 장을 뽑으면 다치게 하므로 이 뽑기가 무기가 된다
- 쓸 때마다 상대가 뽑는 능력 (생물, Phelddagrif·Questing Phelddagrif) · 손으로 도망치거나 날 때마다 → 고른 상대가 한 장 뽑을 수 있다. 누구에게 선물할지로 흥정한다
- 생명이나 카드로 흥정하는 두 갈래 (주문, Test of Conviction·Rules of Acquisition·Your Temple Is Under Attack) · 상대도 뽑게 하고 나는 더 뽑거나, 상대 것을 빼앗고 세 장을 주거나, 내 것을 주고 세 장을 뽑는다 → 주고받는 거래를 골라 쓴다
- 상대가 세 장 뽑고 무작위로 세 장 버림 (생물, Balor) · 고르면 → 상대 손이 뒤섞인다. 상대가 아껴 둔 카드가 날아갈 수 있다

## 24. 뽑기, 덱, 손패로 이기거나 진다

검색어: 승리 조건, 패배 조건, 특수 승리, 추가 턴, 생명 규칙

- 손도 전장도 비우면 이김 (지속, Barren Glory) · 턴 시작에 손패가 없고 전장에 이것만 남아 있으면 → 게임에서 이긴다
- 덱이 200장 넘게 남아 있으면 이김 (지속, Battle of Wits) · 턴 시작에 덱에 200장 이상 있으면 → 이긴다. 덱을 엄청나게 크게 짜야 한다
- 손패가 정확히 13장이면 이김 (생물, Triskaidekaphile) · 턴 시작에 손이 꼭 열세 장이면 → 이긴다. 넘쳐도 모자라도 안 된다
- 박사 열셋을 모으면 이김 (지속, Gallifrey Stands) · 턴 시작마다 손의 박사 생물을 공짜로 놓을 수 있고 → 열셋 이상이면 이긴다
- 남은 덱 장수가 곧 생명이 됨 (주문, Invincible Hymn) · 쓰면 → 내 생명이 덱에 남은 장수로 바뀐다. 두꺼운 덱일수록 좋다
- 제거에 넉 장 뽑기, 한 턴 더까지 (주문, Rise of the Eldrazi) · 쓰면 → 하나를 부수고 네 장을 뽑고 턴을 한 번 더 갖는다
- 생명을 두 배로 늘리고 덱에 다시 섞임 (주문, Beacon of Immortality) · 한 사람의 생명을 두 배로 하고 → 묘지 대신 덱에 섞인다. 나중에 또 뽑을 수 있다
- 같은 주문을 두 번째로 쓰면 이김 (주문, Approach of the Second Sun) · 손에서 썼고 이번 게임에 이 이름을 이미 한 번 썼으면 → 이긴다. 처음에는 덱 위에서 일곱째에 꽂히고 생명을 얻는다. 다시 뽑아 올 때까지 뽑기를 서두른다
- 손도 전장도 비우면 즉시 이김 (지속, The Cheese Stands Alone) · 이것 말고 전장에 아무것도 없고 손도 비면 → 턴을 기다리지 않고 바로 이긴다
- 손에서 쓰지 않으면 내가 짐 (생물, Phage the Untouchable) · 손에서 직접 쓰지 않고 들어오면 → 그 자리에서 게임에 진다. 상대에게 억지로 들어오게 하면 무기가 된다
- 덱이 거의 비면 이김 (생물, Thassa's Oracle) · 들어올 때 내 푸른 색 기호 수만큼 덱 위를 보는데 → 그 수가 남은 덱 장수 이상이면 이긴다. 덱을 스스로 비우는 덱의 마무리다
- 생명 대신 손패로 버티고 손이 비면 짐 (유물, Marina Vendrell's Grimoire) · 생명을 얻으면 그만큼 뽑고 잃으면 그만큼 버리며 → 버린 뒤 손이 비면 진다. 손패가 곧 생명이 된다
- 덱이 비면 이기는 뽑기 (플레인즈워커, Jace, Wielder of Mysteries) · 마지막 능력으로 일곱 장을 뽑고 → 덱에 남은 카드가 없으면 이긴다
- 이름이 다른 관문 열이면 이김 (대지, Maze's End) · 스스로 손으로 돌아오며 매번 관문 대지를 하나씩 찾아 놓고 → 이름이 다른 관문이 열 개면 이긴다. 열 종류를 넣고 버티는 덱이 된다
- 뽑은 뒤 덱이 비면 이김 (생물, Doctor Doom, Unrivaled) · 눕혀 한 장 뽑고 생명 하나를 잃은 뒤 → 덱에 카드가 없으면 이긴다

## 25. 판이 시작되기 전이나 게임 밖의 것을 쓴다

검색어: 시작 손패, 드래프트, 게임 밖 카드, 차원, 계략, 판돈, 아바타

- 드래프트하면서 이름을 적어 두는 카드 (생물, Smuggler Captain·Noble Banneret·Paliano Vanguard) · 게임 전에 카드를 돌려 고르는 동안 뽑은 카드를 공개하면 → 그 이름이나 종족을 적어 두고 본 게임에서 쓴다. 덱을 짜는 과정이 카드의 성능을 정한다
- 시작할 때 상대 손에서 한 장을 버리게 하는 아바타 (아바타, Ink-Eyes, Servant of Oni Avatar) · 게임 시작에 → 상대 손을 보고 대지가 아닌 카드 하나를 버리게 한다
- 게임 밖의 무작위 카드를 손에 넣음 (주변 카드, The Rebellious Intelligence) · 턴 시작마다 → 게임 밖에서 무작위 카드 한 장이 손에 들어온다
- 덱의 무작위 대지를 매 턴 놓음 (아바타, Hermit Druid Avatar) · 턴 시작마다 → 덱의 대지 하나가 저절로 전장에 놓인다
- 시작 손패를 뽑기 전에 숫자를 정하는 음모 (게임 전 카드, Emissary's Ploy) · 첫 손을 뽑기 전에 1, 2, 3 가운데 하나를 골라 → 그 수가 이 카드의 효과를 정한다
- 카드를 실제로 거는 내기 (주문, Contract from Below·Demonic Attorney·Rebirth) · 덱 맨 위 카드를 판돈으로 걸고 → 일곱 장을 뽑거나 생명을 되찾는다. 건 카드는 이긴 사람이 가진다는 옛 규칙이다
- 시작 손을 두 벌 받아 고름 (게임 전 카드, Backup Plan) · 시작할 때 일곱 장짜리 손을 한 벌 더 받고 → 하나만 남기고 덱에 섞는다. 손을 바꾸는 규칙을 쓰기 전에 고른다
- 드래프트 중에 남의 카드를 엿봄 (유물 생물, Whispergear Sneak·Illusionary Informant) · 카드를 고르는 단계에서 → 아직 안 뜯은 묶음이나 다른 사람이 고를 카드를 몰래 본다
- 시작 손패 수와 생명을 바꾸는 아바타 (아바타, Barrin·Tahngarth·Mirri the Cursed Avatar) · 게임 시작 전에 아바타를 고르면 → 손패 장수와 시작 생명이 달라진다. 손이 적은 대신 생명이 많은 식으로 맞바꾼다
- 게임 밖 카드를 덱 맨 위에 (이야기, The Raven's Warning) · 마지막 장에 → 따로 가져온 카드 한 장을 덱 맨 위에 둔다
- 시작 손에 있으면 전장에서 시작함 (지속·유물, Leyline of Mutation·Leyline Axe·Quicksilver, Brash Blur) · 첫 손패에 이 카드가 있으면 → 값 없이 전장에 놓고 게임을 시작한다. 늦게 뽑으면 비싸기만 하므로 여러 장 넣고 첫 손을 바꿔 가며 노린다
- 시작 손에 있으면 선공을 빼앗음 (생물, Impatient Iguana) · 내가 후공인데 첫 손에 이 카드가 있으면 → 공개하고 선공이 된다
- 드래프트가 끝난 뒤 카드 맞교환 (유물 생물, Deal Broker) · 고르기가 끝난 직후 내 카드 하나를 내보이면 → 다른 사람들이 바꿀 카드를 하나씩 제안하고 그중 하나를 받을 수 있다
- 새 카드 묶음을 뜯어 한 장을 가짐 (주문, Booster Tutor) · 봉해 둔 카드 팩을 실제로 뜯어 → 한 장을 손에 넣는다
- 게임 속에서 작은 게임을 한 판 (주문, Enter the Dungeon) · 쓰면 → 남은 덱으로 생명 다섯짜리 새 판을 따로 벌이고, 이긴 사람이 원하는 카드 둘을 가진다
- 드래프트에서 고르는 순간이 카드에 기록됨 (생물·대지·주문, Cogwork Tracker·Pyretic Hunter·Paliano, the High City·Regicide·Aether Searcher·Spire Phantasm) · 뽑을 때 공개하고 → 넘겨준 사람, 몇 번째로 골랐는지, 양옆 사람이 고른 색, 다음에 고른 이름, 남이 고를 카드 맞히기를 적어 둔다. 본 게임의 성능이 그 기록으로 정해진다
- 드래프트에 묶음을 하나 더 끼움 (유물 생물, Lore Seeker) · 고른 직후 → 새 카드 묶음을 드래프트에 더 넣을 수 있다
- 게임 밖 카드를 덱에 섞어 넣음 (주문, Research) · 따로 가져온 카드를 넷까지 → 덱에 섞는다. 상대를 본 뒤 필요한 카드를 넣는다
- 정식으로 쓰면 게임 밖 카드를 손에 (생물, North Wind Avatar) · 이 생물을 직접 썼다면 → 따로 가져온 카드 한 장을 손에 넣는다
- 스티커에 적힌 이름의 모음 수를 셈 (생물, Wizards of the _____) · 들어올 때 이름 스티커를 붙이고 → 스티커에 있는 서로 다른 모음 수만큼 덱 위를 보고 한 장을 가진다. 스티커의 글자가 곧 성능이다
- 차원으로 옮겨 가면 모두에게 규칙이 걸림 (차원, Grove of the Dreampods·Furnace Layer·The Maelstrom·The Aether Flues·Panopticon) · 판에 하나 펼쳐 둔 차원 카드로 이동하거나 턴이 시작되면 → 덱에서 처음 나온 생물 놓기, 무작위 사람 버리기, 덱 맨 위 놓기, 생물 바꾸기, 뽑기가 난다
- 혼자 여럿을 상대할 때 턴마다 뒤집는 계략 (계략 카드, Your Plans Mean Nothing·Your Puny Minds Cannot Fathom·I Call on the Ancient Magics·Every Hope Shall Vanish) · 여럿과 맞서는 한 사람이 따로 가진 묶음을 턴마다 한 장 뒤집으면 → 큰 뽑기, 모두의 손 갈아 치우기, 모든 상대의 손 고르기 같은 효과가 난다
- 게임 밖에서 같은 이름을 하나씩 가져옴 (생물, Legion Angel) · 들어올 때 → 따로 둔 같은 이름의 카드를 손에 넣는다. 네 장을 덱 안팎에 나눠 두면 줄줄이 이어진다
- 손의 카드를 게임 밖 카드와 바꿈 (생물, Wizened Arbiter) · 들어올 때 게임 밖의 흰 카드를 보여 주면 → 손의 카드 하나와 맞바꾼다
- 혼돈 눈이 나오면 차원의 효과가 남 (차원, Tazeem·Skybreen·Prahv·The Dark Barony·Horizon Boughs·Asmoranomardicadaistinaculdacar's Kitchen) · 자원을 내고 차원 주사위를 굴려 혼돈 눈이 나오면 → 대지 수만큼 뽑기, 손패 수만큼 다치거나 회복하기, 버리게 하기, 대지 찾기 등 그 차원에 적힌 일이 난다
- 차원에서 다른 차원의 효과를 불러옴 (차원, Pools of Becoming·Norn's Seedcore·The Fertile Lands of Saulvinia) · 혼돈 눈이 나오면 차원 더미를 넘겨 → 다른 차원의 혼돈 효과를 일으키거나 두 차원에 동시에 머문다
- 돌림판을 돌려 차례로 켜지는 장치 (장치 카드, Record Store·Insufferable Syphon) · 장치에 달린 손잡이를 돌릴 차례가 되면 → 유물 수만큼 덱 위 보기나 버리게 하기가 난다
- 게임 중에 대표 카드를 더 만듦 (주문, Champions of Archery) · 손의 전설 생물을 → 언제든 부를 수 있는 대기 구역에 넣어 내 지휘관으로 삼는다
- 게임 밖 카드를 가져오는 주문 (주문, Fae of Wishes·Extrapolate the Impossible) · 따로 둔 카드를 하나 가져오거나 → 둘을 보여 주고 상대가 하나를 골라 준다. 상황마다 맞는 카드 한 장씩을 준비해 둔다
- 첫 손에서 보여 주면 시작 효과 (생물·주문, Chancellor of the Dross·Providence·Sphinx of Foresight) · 첫 손패에 이 카드를 보여 주면 → 첫 턴에 상대 생명을 빼앗거나, 내 생명이 26이 되거나, 덱 위를 정리한다
- 판돈으로 건 카드를 바꿔침 (주문, Darkpact) · 걸린 카드 하나를 내 것으로 하고 → 내 덱 맨 위 카드와 맞바꾼다
- 테두리 색으로 놓을 카드를 고름 (유물, Spatula of the Ages) · 희생하면 → 은색 테두리로 인쇄된 카드를 손에서 공짜로 놓는다. 실물 카드의 생김새가 조건이다
- 스티커로 능력을 붙임 (스티커, Carnival Elephant Meteor·Playable Delusionary Hydra·Snazzy Aether Homunculus) · 표 토큰을 모아 내면 → 카드에 능력 스티커를 붙여 뽑는 능력을 새로 준다
- 게임 밖이나 덱에서 원하는 것을 (주문, Mastermind's Acquisition) · 덱에서 아무 카드를 찾거나 → 따로 가져온 카드 하나를 손에 넣는다
