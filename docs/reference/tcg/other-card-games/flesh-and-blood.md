# Flesh and Blood

다른 게임의 사례를 찾아보기 위한 자료다. 이 게임(KCUPDH)의 규칙이 아니다.

**출처**
GitHub 저장소 the-fab-cube/flesh-and-blood-cards의 영문 카드 데이터(json/english/card.json, 열쇳말은 keyword.json). 2026-12-28에 읽음. 문장은 새로 썼다.

**다루는 범위**
데이터의 카드 4,965건을 색과 숫자만 다른 것끼리 합쳐, 남은 약 2,950줄을 이름순으로 처음부터 끝까지 읽고 404개 항목으로 정리했다. 다인 놀이용 사건 카드, 농담 카드, 토큰도 들어 있다.

**빠진 것**
"다음 공격 +3, 이어 행동"처럼 되풀이되는 강화 카드, 단순 피해와 단순 뽑기는 계열마다 한 줄로 줄였다. 열쇳말만 적힌 카드도 뺐다. 규칙서는 읽지 않았다. keyword.json에 설명이 비어 있는 열쇳말(Rune Gate, Scrap, Suspense, Starfall 등)은 카드 글로 짐작한 만큼만 풀었다.

**읽는 법**
`이름 (종류, 대표 카드) · 조건 → 효과`. 한글 이름은 이 자료에서 붙인 것이다. 이름에 //가 있는 카드는 한 장에 두 주문이 적힌 카드다.

**기본 규칙**
규칙서를 읽지 않아, 카드 글로 확인되는 것에 널리 알려진 진행을 짧게 덧붙였다. 영웅 한 명씩 골라 무기와 부위별 방어구(머리, 가슴, 팔, 다리)를 갖추고, 상대의 생명을 0으로 만들면 이긴다. 손패 한 장은 네 가지로 쓸 수 있다. 내거나, 자원으로 태우거나, 상대 공격을 막거나, 한 장 묻어 두거나. 한 턴에 행동은 보통 한 번이고, "이어 행동"이 붙은 카드를 써야 계속 이어 간다. 턴 끝에 손패를 영웅의 지능 수치만큼 다시 채운다. 그래서 막는 데 쓴 카드는 다음 내 턴의 공격이 줄어드는 값이 된다.

**용어**
- 태움(pitch): 카드를 자원으로 바꿔 치워 두는 것. 붉은 카드는 1, 노란 카드는 2, 파란 카드는 3을 준다. 같은 카드가 색마다 있고, 붉은 쪽이 효과가 세다. 태운 카드는 턴 끝에 덱 밑으로 간다.
- 묻음(arsenal): 턴 끝에 손패 한 장을 따로 엎어 두는 자리. 나중 턴에 거기서 낸다.
- 연쇄(combat chain): 한 턴에 이어진 공격들의 줄. 공격 하나하나가 고리다.
- 이어 행동(go again): 쓰고 나서 행동점을 하나 돌려받는 성질. 막기 어려움(dominate): 상대가 손패 한 장까지만 막는 데 쓸 수 있음.
- 반응: 공격이 진행되는 중에 끼어들어 쓰는 카드. 공격 반응과 방어 반응이 따로 있다. 즉시: 아무 때나 쓰는 카드.
- 오라, 물건: 놀이판에 남아 있는 카드. 토큰: 카드 효과로 생기는 표시물.
- 추방: 게임에서 치워 두는 구역. 여기서 다시 낼 수 있는 카드도 많다. 영혼: 빛 영웅이 카드를 쌓아 두는 자리.
- 표식(mark): 상대 영웅에게 찍는 상태. 다음에 맞으면 지워진다.

---

## 1. 자원으로 태운 카드가 조건이 된다

검색어: 자원, 태우기, 색, 비용으로 쓴 카드, 유지비

- 함께 태운 카드의 색과 종류가 조건 (공격·물건, Aether Slash·Annals of Sutcliffe·Cryptic Crossing·Arc Bending) · 이 카드의 값을 낼 때 어떤 카드를 태웠는지를 보고 → 공격이 아닌 카드였으면 마법 피해, 두 종류를 섞었으면 추가 효과가 붙는다. 자원 카드를 고르는 일이 곧 조건 맞추기가 된다
- 태운 자리에 무거운 카드가 쌓여 있으면 강해짐 (무기·공격, Anothos·Buckwild·Bear Hug) · 이번 턴 자원으로 태운 구역에 비용 3 이상 둘, 또는 공격력 6 이상 카드가 있으면 → 무기가 강해지거나 이어 행동하거나 비로소 낼 수 있다
- 파란 카드 둘이 만조 (공격, Battalion Barque·Conqueror of the High Seas) · 태운 구역에 파란 카드가 둘 이상이면 → 공격력이 오르고 이어 행동한다
- 태우는 순간 효과가 나는 보석 (자원, Arknight Shard·Authority of Ataya·Blood of the Dracai) · 내는 대신 자원으로 태우면 → 토큰을 만들거나, 상대의 방어 반응을 비싸게 하거나, 다음 세 장을 싸게 한다. 자원으로 쓰기 위해 존재하는 카드다
- 태운 특별 자원 수로 계단식 (공격, Cosmic Awakening) · 특별한 자원을 하나, 둘, 셋 태웠는지에 따라 → 공격력이 10, 15, 20으로 정해진다
- 태운 카드를 바쳐 유지하는 오라 (오라, Channel Lake Frigid·Channel Mount Heroic·Channel Thunder Steppe 등) · 턴 끝마다 흐름 표식이 하나씩 늘고 → 그 수만큼 같은 원소 카드를 태운 구역에서 덱 밑으로 보내지 않으면 부서진다. 강한 지속 효과를 언제까지 먹여 살릴지 정한다
- 태우는 카드를 모조리 추방하는 영웅 (영웅, Baalghor, Omen of the End) · 자원으로 태운 카드는 덱으로 돌아가지 않고 추방되며 → 추방 구역에서 낸 공격이 3 강해진다
- 색을 못 태우게 함 (화살, Barbed Undertow) · 조준된 채 맞히면 색 하나를 골라 → 상대는 다음 내 턴까지 그 색 카드를 자원으로 못 쓴다
- 이번 턴 태운 파란 카드 수만큼 고름 (공격, Levels of Enlightenment) · 파란 카드 한 장마다 → 뽑기, 공격력, 이어 행동 가운데 하나를 고른다
- 태운 자리의 비용이 제각각이면 셈 (공격, Mutated Mass) · 태운 구역에 있는 서로 다른 비용의 가짓수의 두 배가 → 공격력과 방어력이 된다
- 이번 턴 태우고, 내고, 막는 데 모두 썼으면 (명소, Mistcloak Gully) · 파란 카드를 세 방식으로 다 썼으면 초월하고 → 하나도 안 썼으면 부서진다
- 태운 카드를 덱 위로 되돌림 (물건, Potion of Déjà Vu) · 부수면 → 이번 턴 태운 카드들을 원하는 순서로 덱 위에 올린다. 보통은 덱 밑으로 가서 한참 뒤에 다시 만난다
- 색마다 다르게 강해짐 (행동, Prismatic Leyline) · 다음 붉은, 노란, 파란 공격이 → 저마다 1, 2, 3씩 강해진다. 세 색을 고루 갖춰야 다 받는다

## 2. 비용을 다른 것으로 치르거나 깎는다

검색어: 비용, 추가 비용, 할인, 버리기, 손패, 묘지, 강화

- 비용 대신 다른 것을 치름 (여러 종류, 10,000 Year Reunion·Cash In·Bluff Catcher) · 자원 대신 오라의 강화 표식 셋이나 금은동 토큰을 내고 → 카드를 쓴다
- 피해를 준 만큼, 토큰 수만큼 싸짐 (공격, Amplify the Arknight·Bleed Out·Blood Drop·Bolting Blade) · 룬 토큰 수, 이번 연쇄에서 단검으로 준 피해, 용의 고리 수, 이번 턴 영혼에 넣은 횟수만큼 → 비용이 줄어 공짜에 가까워진다
- 무작위로 버려야 쓰는 강타 (공격, Alpha Rampage·Bloodrush Bellow·Breakneck Battery) · 손에서 무작위 한 장을 버려야 낼 수 있고 → 버린 카드의 공격력이 6 이상이면 추가로 뽑거나 이어 행동한다. 덱을 무거운 카드로 채우게 된다
- 뽑고 무작위로 버리기 (공격·장비, Bare Fangs·Buzzard Helm) · 한 장 뽑고 무작위 한 장을 버려 → 공격력 6 이상이 버려지면 공격이나 방어가 세진다
- 강화하려면 덱 맨 위를 태움 (열쇳말 Boost, Big Bertha·Achilles Accelerator·Big Shot·Bios Update) · 기계공은 공격을 낼 때 덱 맨 위를 추방해 이어 행동을 얻을 수 있고 → 이번 턴에 몇 번 했는지가 다른 카드의 조건이 된다. 추방되는 순간 좋은 일이 생기는 카드도 있다
- 손을 통째로 바침 (행동, Blood Dripping Frenzy) · 손패를 전부 추방하고 → 그중 피의 빚 카드 수만큼 뽑고, 무거운 카드 수만큼 이번 턴 공격이 강해진다
- 못 맞히면 지는 올인 (행동, All In) · 다음 칼 공격이 금을 모두 부숴 하나당 2씩 강해지고 → 그 공격이 맞지 않으면 게임에서 진다
- 상대보다 적게 가졌을 때 좋아짐 (공격, Gold Hunter Ketch·Down But Not Out) · 금이나 생명, 장비, 토큰이 상대보다 적으면 → 비용이나 공격력이 유리해진다
- 손패를 바치면 종류대로 강해짐 (공격, Elemental Strike·Enlightened Strike) · 손패 한 장을 추방하거나 덱 밑에 두고 → 원소에 따라, 또는 내가 고른 대로 공격력, 이어 행동, 막기 어려움이 붙는다
- 보여 주기만 하면 되는 값 (공격, Demolition Crew·Flock of the Feather Walkers) · 정해진 비용의 카드를 손에서 공개하면 → 카드를 낼 수 있다. 정보만 내준다
- 덱에서 걷어 낸 카드만큼 약해지는 공격 (공격, Dabble in Darkness·Gore Belching) · 공격하면서 덱 위 카드를 추방하고 → 그 카드의 값이나 공격력만큼 약해진다. 덱 구성이 위력을 정한다
- 덱이 비었을 때의 마지막 힘 (공격, Last Ditch Effort) · 덱에 카드가 한 장도 없으면 → 공격력 4와 이어 행동을 얻는다
- 묘지의 짝 카드를 추방해 강화 (공격, Nimble Strike·Jack Be Quick·Regurgitating Slog) · 묘지에 정해진 이름의 카드가 있으면 추방하고 → 공격력, 이어 행동, 막기 어려움을 얻는다
- 손패를 덱 위에 올려 공짜로 (공격·방어, Moon Wish·Rise Above) · 자원 대신 손패 한 장을 덱 맨 위에 두면 → 카드를 낸다. 다음 턴 뽑기를 미리 정하는 셈이다
- 물약을 부수면 전부, 아니면 무작위 하나 (공격, Life of the Party) · 정해진 물약을 바치면 세 효과를 모두 → 아니면 무작위로 하나만 얻는다
- 보여 준 공격력 합이 13 이상 (공격, Rouse the Ancients) · 손의 공격 카드들을 공개해 공격력 합이 13을 넘으면 → 7이 오르고 이어 행동한다
- 동전 세 종류의 환율 (행동, Knick Knack Bric-a-brac) · 구리 넷, 은 둘, 금 하나를 같은 값으로 쳐서 부수고 → 그만큼 되풀이해 물건을 덱에서 꺼낸다

## 3. 앞선 공격에 이어 치면 세진다

검색어: 연계, 콤보, 연쇄, 이름, 이어 치기, 순서

- 앞선 공격의 이름이 조건 (열쇳말 Combo, Back Heel Kick·Blackout Kick·Break Tide·Crane Dance) · 이번 연쇄에서 바로 앞에 쓴 공격이 정해진 이름이면 → 공격력, 이어 행동, 방어 제한이 붙는다. 정해진 순서로 세 장을 잇는 것이 목표가 된다
- 이름을 갈아입어 연계를 이음 (공격, Be Like Water·Become the Bottle) · 맞히고 자원을 내거나 공격할 때 → 다른 공격의 이름을 얻어 다음 연계의 앞자리를 채운다
- 색을 갈아입음 (공격, Become the Cup·Aspect of Tiger: Body) · 쓰면서 원하는 색이 되고 → 직전 공격의 색을 보는 연계가 이어진다
- 연쇄가 길수록 열림 (공격·장비, Breaking Point·Blazen Yoroi) · 이번 연쇄의 네 번째 고리 이후에 쓰면 → 맞혔을 때 상대가 묻어 둔 카드를 모두 부수거나 방어구가 4 단단해진다
- 용의 고리를 세는 공격 (공격·반응, Burning Blade Dance·Brothers of Flame·Bubble to the Surface) · 내 연쇄에 용 속성 공격이 둘 이상이거나 그 수만큼 → 이어 행동하거나 강해지거나 싸진다. 용 속성을 다음 공격에 물들이는 카드(Brand with Cinderclaw)가 이를 돕는다
- 몇 번째 공격인지가 조건 (행동·반응, Blade Rush·Chart a Course·Back for Seconds) · 이번 턴의 첫째, 둘째, 셋째 공격 가운데 정해진 것만 → 강해진다
- 손에 넣지 않고 잠깐 쥐는 공격 (공격, Aspect of Tiger: Mind·Biting Breeze·Breed Anger·Crouching Tiger) · 조건을 채우면 이번 턴에만 낼 수 있는 공짜 공격이 추방 구역에 생기고 → 쓰고 나면 사라진다
- 이미 막은 카드를 뒤늦게 치움 (공격, Cyclone Roundhouse) · 정해진 연계로 이으면 → 지난 고리까지 포함해 고리마다 막은 카드를 무작위로 하나씩 추방한다
- 셋을 다 늘어놓으면 영구히 능력을 잃게 함 (공격, Dishonor) · 정해진 세 이름의 공격이 연쇄에 모두 있고 이것이 맞으면 → 상대 영웅은 남은 게임 동안 능력을 잃는다
- 맞은 공격 수만큼 자라는 마무리 (공격, Fluster Fist·Hundred Winds) · 이번 연쇄에서 맞은 공격 수, 또는 연쇄에 있는 같은 이름 수만큼 → 공격력이 오른다
- 연쇄의 모든 공격을 합친 공격 (공격, Fractal Replication·Horrors of the Past) · 연쇄에 있는 환영 공격들의 기본 능력을 다 갖고 공격력과 방어력은 그중 최고값을 따르거나 → 직전 잠행 공격의 능력을 베낀다
- 다른 공격은 모두 약해짐 (공격, Gentle Breeze) · 이 공격이 연쇄에 있으면 → 내 다른 공격의 기본 공격력이 1이 된다. 이어 행동의 값이다
- 이름을 말해 그 이름만 키움 (공격, Head Leads the Tail) · 다른 카드 이름을 부르면 → 이번 연쇄 동안 그 이름의 공격이 1씩 강해진다
- 맞히면 공격이 손으로 돌아옴 (공격·화살, Hurricane Technique·Endless Arrow) · 이 공격이 맞으면 → 손으로 되돌아와 다시 쓴다
- 이미 이어 행동이면 더 좋아짐 (열쇳말 Quickstrike, Destructive Fleetfoot·Dashing Flashfoot·Ion Charged) · 이 공격이 이어 행동을 가진 상태면 → 공격력과 추가 피해가 붙는다
- 이번 고리에서 즉시 카드를 썼으면 (공격·방어, Flittering Charge·Flowstate Embodiment·Gone in a Flash) · 공격 중에 즉시 카드를 쓸 때마다 → 토큰을 만들거나 이 공격을 손으로 되돌린다
- 용의 고리마다 하나씩 고름 (반응, Long Whisker Loyalty·Phoenix Form) · 용 고리 수나 특정 이름 수만큼 → 단검 강화, 추가 공격, 표식 가운데 고르거나 단계별로 효과가 쌓인다
- 용의 고리보다 싼 카드를 이어 냄 (공격, Mounting Anger·Rising Resentment) · 맞히면 손에서 용 고리 수보다 비용이 낮은 공격을 추방해 → 바로 이어서 낸다
- 맞은 공격 수만큼 손을 갈아 끼움 (공격, Rushing River) · 연계로 이어 맞히면 이번 연쇄에서 맞은 수만큼 뽑고 → 같은 수를 덱 위에 올린다
- 피해를 두 배로 (공격, Pounding Gale) · 정해진 연계의 끝에 쓰면 → 줄 피해가 두 배가 된다
- 연쇄의 세 번째부터 맞으면 뽑기 (장비, Mask of Momentum·Mask of Three Tails) · 연달아 세 번째 이상 고리에서 맞으면 → 한 장을 뽑는다
- 이름을 계속 바꾸는 호랑이 (공격·행동, Shapeless Form·Shifting Winds of the Mystic Beast·Tiger Swipe) · 잠깐 생긴 호랑이 공격을 낼 때마다 이름을 지어 주어 → 어떤 연계든 앞자리를 채운다. 호랑이 수만큼 새 호랑이를 낳는 공격도 있다
- 연쇄를 되감아 덱으로 (공격, Winds of Eternity·Lord of Wind) · 연계의 끝에서 맞히면 → 연쇄나 묘지의 같은 계열 공격을 덱에 섞어 넣어 다시 뽑을 수 있게 한다
- 단검이 맞은 수만큼 출혈 (공격, Stab Wound·Wrath of Retribution) · 이번 연쇄에서 단검이 맞은 횟수만큼 → 상대가 생명을 잃는다
- 바로 앞이 맞았으면 (공격, Push the Point·Second Strike·Salt the Wound) · 직전 공격이나 이번 턴 공격이 이미 피해를 줬으면 → 공격력과 이어 행동이 붙는다
- 기본 공격력이 낮아야 받는 힘 (공격, Spreading Flames·Spring Tidings·Stubby Hammerers) · 기본 공격력이 용 고리 수보다 낮거나 2 이하인 공격만 → 강해지거나 그 수만큼 뽑는다

## 4. 맞혔을 때, 얼마나 아프게 맞혔을 때 효과가 난다

검색어: 적중, 피해량 조건, 계약, 압박, 공격력 문턱

- 맞으면 터지는 효과 (공격, Command and Conquer·Consuming Volition·Censor·Amnesia) · 피해가 들어가면 → 묻어 둔 카드 파괴, 손패 버리기, 이름 하나 금지, 카드의 이름 잃기 같은 일이 생긴다. 상대는 피해량보다 이 효과를 막으려고 카드를 쓴다
- 피해 4 이상이면 으깸 (열쇳말 Crush, Boulder Drop·Cartilage Crush·Cranial Crush·Crippling Crush) · 한 번에 피해 4 이상을 주면 → 손패를 덱에 올리기, 다음 행동 비용 증가, 다음 턴 뽑기 금지, 두 장 버리기가 일어난다. 상대는 피해를 3까지만 허용하려고 방어량을 맞춘다
- 같은 직업을 만났을 때만 세지는 공격 (공격, Annexation of the Forge·Annexation of Grandeur·Blinding of the Old Ones·Challenge the Alpha) · 상대가 특정 직업이면 → 장비나 오라를 빼앗거나 능력을 지운다
- 공격력이 13을 넘으면 거탑 (열쇳말 Tower, Cut a Long Story Short·Colossal Bearing·Cut the Small Talk) · 다른 카드로 키워 공격력 13 이상을 만들면 → 손패 전부 버리기, 장비 파괴, 오라 전부 파괴가 붙는다
- 본래 공격력보다 커졌는지가 조건 (공격·장비·함정, Concuss·Command Respect·Bolt'n' Shot·Boulder Trap) · 공격력이 인쇄된 값보다 높으면 → 맞혔을 때 덤이 생긴다. 반대로 그런 공격을 막을 때 터지는 함정도 있다
- 계약을 달성하면 은화 (열쇳말 Contract, Already Dead·Annihilate the Armed) · "상대의 공격 카드를 추방하라"처럼 정해진 일을 이 카드로 해낼 때마다 → 은화를 받는다
- 추방한 카드의 색을 맞힘 (공격, Art of Desire: Body·Bonds of Attraction) · 상대 덱 위를 추방해 정해진 색이거나 이미 추방한 것과 같은 색, 같은 이름이면 → 뽑거나 회복한다
- 한 장을 골라 같은 이름을 모두 추방 (공격, Bonds of Agony) · 한 고리에서 공격 반응을 셋 이상 썼으면 맞혔을 때 상대 손에서 한 장을 골라 → 손, 덱, 묘지의 같은 이름을 셋까지 추방한다
- 단검을 던져 맞힘 (공격, Bite·Blood Runs Deep) · 공격하면서 들고 있는 단검이 피해 1을 주고 부서지며 → 이 피해도 단검이 "맞힌" 것으로 쳐서 관련 효과가 켜진다
- 맞으면 색이 사라짐 (공격, Blanch) · 맞은 상대의 카드는 다음 턴까지 → 색이 없는 것으로 취급되어 색 조건이 모두 꺼진다
- 다 막지 않으면 세지는 압박 (공격, Barraging Brawnhide·Barraging Beatdown·Barraging Big Horn) · 장비가 아닌 카드 둘 이상으로 막지 않으면 → 공격력이 오르거나 이어 행동한다
- 여러 영웅을 한꺼번에 침 (공격, Barbed Barrage·Apocalypse Automaton·Cleave) · 자원을 더 내거나 갖춘 장비 수만큼 → 대상을 늘린다. 도끼는 준 피해를 다른 동료에게도 나눠 준다
- 막은 카드 종류에 따라 이득 (무기·반응, Cintari Saber·Agile Engagement·Cut the Deck·Commanding Performance) · 상대가 공격 카드로 막으면 → 공격력이 오르거나, 토큰을 얻거나, 한 장을 바꾸거나, 묻어 둔 카드를 부순다. 상대는 막을 카드의 종류를 가린다
- 다음 턴의 첫 공격을 약하게 함 (공격·화살, Debilitate·Entangle·Fatigue Shot·Hamstring Shot) · 맞은 상대의 다음 턴 첫 공격은 → 2 약해지거나 공격력이 반이 되거나 비싸진다
- 특정 인물을 사냥하는 계약 (공격, Defang the Dragon·Extinguish the Flames·Hunt to the Ends of Rathe) · 표식이 찍힌 정해진 영웅을 맞히면 → 카드를 뽑는다. 이야기 속 원수 관계가 규칙이 된다
- 서로 토큰을 나눠 갖는 술자리 (공격, Drinking Buddy) · 공격하며 모두가 덱에서 물약을 찾아 놓을 수 있고 → 둘 이상이 놓으면 이어 행동한다
- 모두의 묻은 카드를 갈아엎음 (공격·행동, Fault Line·Dissolve Reality·Felling of the Crown) · → 모든 영웅의 묻어 둔 카드나 손패 하나를 덱 밑으로 보낸다. 나는 비워 두고 쓴다
- 맞히면 영혼으로 들어가는 전령 (공격, Herald of Erudition·Herald of Protection·Engulfing Light·Illuminate) · 이 공격이 맞으면 → 자신이 영혼에 쌓이고 뽑기나 토큰을 준다
- 상대 덱 위 카드를 훔쳐 씀 (공격, Infiltrate) · 맞히면 상대 덱 맨 위를 추방하고 → 다음 내 턴이 끝날 때까지 내가 쓸 수 있다
- 아무것도 안 맞히면 상대에게 이득 (공격·사건, Give 'Em a Piece of Your Mind·Ire of the Crowd) · 공격이 막히면 → 상대가 토큰을 얻거나 내가 생명을 잃는다

## 5. 공격력이 판의 사정에 따라 달라진다

검색어: 공격력, 비례, 열세, 환영, 생명

- 생명이 뒤질 때 강해짐 (공격·즉시, Adrenaline Rush·Blow for a Blow·Awakening) · 상대보다 생명이 적으면 → 공격력이나 이어 행동을 얻고, Awakening은 차이만큼 토큰을 만든다
- 마법에 맞았을 때 더 회복 (즉시, Arcane Polarity) · 이번 턴 마법 피해를 받았으면 → 1 대신 4를 회복한다
- 손패 수, 쓴 카드 수로 세지는 공격 (공격, Browbeat·Blaze Headlong·Big Blue Sky) · 손에 남은 카드 수만큼, 다른 붉은 카드를 썼으면, 태운 파란 카드 수만큼 → 공격이나 방어가 오른다
- 모든 구역에서 힘이 더 붙음 (공격, Amplifying Arrow·Back Heel Kick) · 이 카드가 공격력을 얻을 때마다 → 1을 더 얻는다. 작은 강화 여러 번이 유리하다
- 내면 돈을 더 내야 제값 (공격, Bluster Buff) · 공격할 때 자원 하나를 안 내면 → 공격력이 1 줄어든다
- 환영은 센 카드로 막히면 사라짐 (열쇳말 Phantasm, Coalescence Mirage·Ash·Billowing Mirage) · 값에 비해 강하지만 상대가 공격력 6 이상 카드로 막으면 → 공격이 통째로 부서진다
- 센 카드로 막으면 그 카드가 됨 (열쇳말 Mirage, Lunar Mirage·Mind Meets Might·Power of Make Believe) · 공격력 6 이상 카드로 막히면 → 그 카드로 변하거나 막은 만큼 강해지거나 손을 갈아엎는다. 보통 환영의 약점을 뒤집은 것이다

## 6. 손패와 장비로 막는다

검색어: 방어, 막기, 반격, 방어구 마모, 강제 방어, 피해 예방

- 손패가 곧 방패 (공통 규칙, Test of Strength·Crash and Bash) · 손패를 내어 막으면 → 그만큼 다음 내 턴에 쓸 카드가 준다. 막을 때만 쓰는 카드도 있다
- 손패로 막으면 재갈 (열쇳말 Reprise, Biting Blade) · 상대가 이 고리에서 손패로 막았으면 → 공격 반응 카드에 덤이 붙는다
- 방어를 걸고 막은 뒤 낡아 감 (열쇳말 Battleworn·Temper·Blade Break·Guardwell) · 장비로 막으면 → 방어력이 1씩 줄거나, 0이 되면 부서지거나, 막자마자 부서진다. 언제 쓰고 버릴지가 자원 관리가 된다
- 함께 막으면 덤 (방패·행동, Bastion of Unity·Anthem of Spring·Chorus of Ironsong) · 손패와 이 카드를 같이 내어 막으면 → 방어력이 오르거나 원하는 영웅들에게 토큰을 준다
- 혼자 막으면 이득 (공격, Battlefront Bastion) · 이 카드 하나로만 막으면 → 피해 1을 더 막는다
- 다친 만큼 덜어 주는 방어구 (장비, Bruised Leather·Bloodied Oval·Arcanite Skullcap) · 이미 다쳤거나, 나보다 생명이 많은 상대가 있으면 그 수만큼 → 더 막는다. 뒤진 쪽을 돕는다
- 막을 카드를 뒤에서 꺼냄 (장비, Bunker Beard·Base of the Mountain·Clip Flexor) · 장비를 부수거나 추방해 → 묻어 둔 카드나 손패를 방어에 추가하고, 추가한 수만큼 단단해지기도 한다
- 벌어들인 만큼 막는 물건 (물건, Absorption Dome) · 이번 턴 강화한 횟수만큼 증기 표식을 얹고 나와 → 표식 하나당 피해 하나를 막는다
- 주사위만큼 막음 (즉시, Bone Head Barrier) · 육면체를 굴려 → 나온 수만큼 이번 턴 피해를 막는다
- 피해량이 정확히 작을 때만 막는 카드 (즉시, Brush Off·Calming Breeze) · 피해가 3 이하 또는 1일 때만 통째로 막거나, 세 번까지 1씩 막는다 → 작은 공격을 여러 번 하는 덱을 겨냥한다
- 건드리면 사라지는 보호막 (오라·열쇳말 Ward, Aegis, Archangel of Protection·Celestial Kimono·Circular Flowtide) · 피해를 받을 때 적힌 만큼 막고 → 부서진다. 부서질 때 효과가 나는 것도 있어 막히는 일을 이용한다
- 내가 막은 뒤 상대가 고르는 되찾기 (공격, Call for Backup) · 막으면서 묘지의 서로 다른 공격 둘을 고르면 → 상대가 하나를 추방하고 남은 하나가 덱 위로 온다
- 방어구를 스스로 닳게 하는 낡은 장비 (장비, Frontline Gauntlets) · 막지 않아도 턴마다 방어력이 1씩 줄어 → 일찍 써야 한다
- 추가로 내면 단단해짐 (장비·공격, Ironhide Gauntlet·Heavy Industry Ram Stop·Brothers in Arms) · 막을 때 자원을 내면 → 방어력이 오른다. 막은 뒤 부서지는 것도 있다
- 덱 맨 위를 방패로 끌어옴 (장비, Helm of Safe Haven·Hornet's Sting) · 막을 때 덱 맨 위를 공개해 → 공격 카드면 방어에 더하고 손패를 버리거나, 화살이면 공격자에게 피해를 준다
- 정확한 양의 피해만 무효 (물건, Dissolution Sphere) · 정확히 1인 피해는 → 모두 막는다
- 죽은 척 (즉시, Feign Death) · 이번 턴 이미 피해를 받았을 때만 → 다음 피해를 통째로 막는다
- 부위마다 따로 노리는 공격 (공격, Headbutt) · 머리 방어구가 아니면 장비로 막지 못하고 → 상대가 그 부위를 비워 두면 더 세다
- 이름을 불러 상대 카드를 뿌리째 뽑음 (방어, Hunter or Hunted?) · 막으면서 이름을 말하고 상대 덱 맨 위가 맞으면 → 손, 덱, 묻은 카드에서 같은 이름 셋까지 추방한다
- 엉뚱한 카드를 방어에 끼워 넣음 (반응, Intimate Inducement) · 상대 덱 위 네 장 중 하나를 골라 억지로 막는 카드로 쓰게 하고 → 파란 카드면 방어력이 0이 된다. 상대 덱의 카드를 소모시킨다
- 막은 카드를 골라 치움 (반응, Into the Muck·Fortitude of Anvilheim·Gorgon's Gaze) · 이미 막으려고 낸 카드를 → 추방하거나 주인 손으로 돌려 공격을 통과시킨다
- 태연하게 버틸수록 잘 막는 신발 (장비, Olde Leather Boots) · 이번 턴 두 번 이상 공격받았으면 → 방어력이 2 오른다
- 상대 반응에 맞춰 튀어나오는 방어구 (장비, Leap Frog Leggings·Red Alert Boots·Quickdodge Flexors) · 상대가 공격 반응을 쓰는 순간 이미 방어가 끝난 뒤라도 → 이 장비를 방어에 더한다
- 손패를 버려 방어를 키움 (공격, Rally the Rearguard) · 막는 동안 손패 한 장을 버리면 → 방어력이 3 오른다
- 막은 뒤 다음 턴에 쏘는 화살 (방어, Return Fire) · 막을 때 화살을 추방해 두면 → 다음 내 턴 시작에 3 강해진 채 묻힌다
- 무거운 카드를 잠깐 내보여 막음 (즉시, No Fear) · 공격력 6 이상 손패를 추방해 두고 그 수에 2를 더한 만큼 막은 뒤 → 턴이 끝나면 손으로 돌려받는다
- 손 두 장보다 약한 공격만 막음 (방어, Put in Context) · 기본 공격력 3 이하의 공격만 → 막을 수 있다
- 억지로 막게 만들기 (공격·행동·반응, Meganetic Shockwave·Meganetic Protocol·Pulsewave Harpoon·Provoke) · 상대는 정해진 수의 장비로 반드시 막아야 하거나, 내가 상대 손에서 고른 카드로 막게 된다 → 아끼던 방어구와 카드를 소모시킨다
- 묘지에서 막는 카드에 힘을 보탬 (방어, Never Give Up) · 생명이 뒤지고 환호를 받은 턴에 묘지에서 덱 밑으로 보내면 → 막고 있는 카드의 방어력이 3 오른다
- 약한 공격에는 방어구가 닳지 않게 (오라, Nerves of Steel) · 공격력 2 이하를 막을 때는 → 방어구가 닳지 않는다. 피해를 받으면 부서진다
- 방패로 맞받아침 (방어, Shield Bash·Shield Wall·Withstand) · 손에 든 방패가 함께 막고 있으면 → 피해를 주거나 방어력이 크게 오른다
- 막는 카드 수에 반응 (공격, Tenacity·Surging Militia·Yinti Yanti·Unwavering Resolve) · 상대가 많이 막을수록 → 공격력이 오르거나 이어 행동한다. 적게 막아도 많이 막아도 곤란하게 만든다
- 주인이 상대 손을 써서 막게 함 (반응, Siren's Call) · 상대 손에서 파란 카드를 골라 막는 카드로 쓰게 하고 → 나는 한 장 뽑는다
- 같은 이름이 묘지에 쌓인 만큼 피해 (함정, Spike Pit Trap) · 상대 덱 맨 위를 묘지로 보내고 → 그 이름이 묘지에 있는 장수만큼 생명을 잃게 한다
- 추방 구역에서 다시 나오는 연계 방어 (방어, Shimmering Mirage) · 막고 난 뒤 추방되어 → 이번 연쇄에서 공격으로 낼 수 있다

## 7. 숨겨 두었다가 조건이 맞으면 터진다

검색어: 함정, 뒷면, 병, 상태 이상, 숨김

- 정해진 공격을 막을 때 터지는 함정 (함정, Bloodrot Trap·Buzzsaw Trap·Collapsing Trap·Chain Reaction) · 상대 공격이 이어 행동을 가졌거나, 공격력이 올랐거나, 반응을 썼을 때 이 카드로 막으면 → 병을 주거나 공격력을 묶거나 손패를 갈아 버린다
- 엎어 둔 채 입는 방어구 (장비, Concealed Nerve Gas·Aqua Laps·Aqua Seeing Shell) · 뒤집힌 채로 장착해 두었다가 → 조건에 맞는 공격을 맞으면 저절로 터지거나, 값을 내고 앞면으로 돌려 한 번 쓴다. 상대는 무엇인지 모른다
- 병으로 뒤덮음 (토큰, Bloodrot Pox·Codex of Bloodrot·Anaphylactic Shock) · 병 토큰을 받은 사람은 턴 끝에 → 자원 셋을 내지 않으면 피해 2를 받는다
- 갇히면 한 번은 나를 치는 미끼 (토큰, Bait) · 이 토큰이 있으면 자기 카드를 쓰지 못하고 → 토큰으로 공격해 부수어야 벗어난다
- 생명이 정확히 1일 때 깨어나는 유산 (장비, Heirloom of Rabbit Hide·Heirloom of Snake Hide) · 뒤집힌 채 입고 있다가 턴 시작에 생명이 딱 1이면 → 앞면이 되어 큰 보호막이나 방어력을 준다
- 세 가지 병을 옮김 (토큰·공격, Inertia·Frailty·Infectious Host·Eviscerate the Enervated) · 무력은 턴 끝에 손과 묻은 카드를 덱 밑으로 보내고, 허약은 공격력을 깎고, 피병은 돈이나 피를 뺏는다 → 병에 걸린 상대에게 더 강한 카드가 있다
- 병을 고쳐 주고 돈을 받는 의사 (영웅, Dr. Mortimer) · 상대의 병을 하나 치료하면 은화를 얻고 → 은화 둘로 공격에 이어 행동을 붙인다
- 세 병 중 하나만 피하게 함 (행동·자원, Pick Your Poison·Plague Hive) · 상대가 병 하나를 고르면 → 고르지 않은 나머지 둘에 걸린다
- 돈으로 피하는 함정 (함정, Pitfall Trap·Rockslide Trap) · 묻어 둔 자리에서만 쓰는 함정으로 → 공격자가 자원 하나를 내지 않으면 피해나 약화를 받는다
- 세 가지 강점을 다 가진 공격만 잡는 함정 (함정, Rainbow Goo Trap) · 공격력이 올랐고, 막기 어려우며, 이어 행동까지 있는 공격을 막으면 → 2 약해지고 능력을 모두 잃는다
- 묘지의 함정 셋을 섞어 하나를 묻음 (화살, Murky Water) · 맞히면 묘지의 함정 셋을 엎어 섞고 → 무작위 하나를 묻는다. 상대는 셋 중 무엇인지 모른다
- 상대가 센 공격 셋을 늘어놓았을 때 (함정, Tiger Trap·Spellbane Trap·Rune Snare) · 상대 연쇄에 강화된 공격이 셋 이상이거나, 오라를 둘 이상 놓았거나, 마법 피해를 줬으면 → 공격력 상승을 막거나 오라를 부수거나 방벽을 얻는다
- 손에서는 못 쓰는 카드 (공격, Virulent Touch·Death Touch) · 묻어 둔 자리에서만 낼 수 있고 → 상대가 손패로 막으면 병을 옮긴다
- 막는 카드 수만큼 병 (반응, Spreading Plague·Vipox) · 상대가 막은 카드 수만큼 병 토큰을 주거나 → 상대 손패 수만큼 생명을 잃게 한다

## 8. 상대가 할 수 있는 일을 막는다

검색어: 금지, 봉인, 이름 부르기, 얼리기, 서리, 제한, 무효

- 이름을 불러 봉인 (오라·공격, Chains of Eminence·Censor·Blessing of Themis) · 카드 이름 하나를 말하면 → 정해진 동안 태우지도, 내지도, 막지도 못한다
- 방어 반응을 못 씀 (공격, Back Stab·Command and Conquer·Burdens of the Past) · 이 고리에서 상대는 → 방어 반응 카드를 낼 수 없다. 묘지에 이미 있는 이름만 금하는 것도 있다
- 손패로는 한 장만 막음 (열쇳말 Dominate, Bravo·Buckle·Consuming Aftermath) · 상대는 손패 한 장까지만 내어 이 공격을 막을 수 있다 → 큰 한 방을 통과시킨다. 공격 카드 한 장으로만 막게 하는 Overpower도 있다
- 약한 공격은 손패로 못 막음 (영웅, Benji, the Piercing Wind) · 공격력 2 이하의 공격 카드는 → 상대가 손패로 막을 수 없다
- 찾기, 공개, 뽑기를 모두 막음 (오라, Channel the Bleak Expanse·By the Book) · 있는 동안 영웅들은 → 덱을 찾거나 공개하거나 효과로 뽑지 못한다
- 얼려서 못 쓰게 함 (행동·오라, Channel Galcia's Cradle·Cold Snap·Channel Iceloch Glaze·Conquer the Icy Terrain) · 장비, 동료, 묻어 둔 카드를 얼리면 → 쓰거나 켤 수 없다. 상대가 자원을 내면 피하는 것이 많고, 언 카드를 부수는 후속타가 있다
- 서리 토큰으로 비용을 올림 (행동·장비, Arctic Incarceration·Channel Mount Isen·Coat of Frost·Chill to the Bone) · 상대에게 서리 토큰을 얹어 → 자원을 낭비하게 하고 토큰 수만큼 생명을 깎기도 한다
- 돈을 안 내면 버림 (여러 종류, Amulet of Ice·Aether Icevein·Biting Gale·Coronet Peak) · 상대가 자원 한둘을 내지 않으면 → 손패 한 장을 버린다. 어느 쪽이든 상대 턴이 얇아진다
- 눕혀서 묶음 (물건, Clap 'Em in Irons) · 해적 영웅이나 동료를 눕히고 → 이 물건이 있는 동안 다시 서지 못하게 한다
- 종류마다 한 장씩만 (화살, Immobilizing Shot) · 조준된 채 맞히면 → 상대는 다음 턴에 공격 카드 하나와 공격이 아닌 카드 하나까지만 낸다
- 공짜 카드를 막음 (화살, Frost Lock) · 맞히면 상대는 다음 턴까지 → 기본 비용이 0인 카드를 태우거나 낼 수 없다
- 카드의 직업과 능력을 지움 (공격, Erase Face·Humble) · 맞은 상대는 다음 턴이 끝날 때까지 → 카드가 직업과 재능을 잃거나 영웅이 능력을 잃는다
- 약한 공격이면 상대 반응을 봉함 (공격, Exude Confidence) · 같거나 큰 공격력의 카드로 막지 않으면 → 상대는 즉시와 방어 반응을 쓸 수 없다
- 함께 비싸짐 (공격, Hyper Inflation) · 이번 턴 모두의 카드가 → 1씩 비싸진다. 이미 쓸 만큼 쓴 뒤에 낸다
- 회복을 막음 (공격·무기, Deny Redemption·Dread Scythe) · 맞히거나 버리면 → 정해진 동안 생명을 얻지 못한다
- 둘 중 하나로만 막게 함 (공격, Heron's Flight) · 이으면서 고른 대로 → 상대는 공격 카드로만, 또는 공격이 아닌 카드로만 막을 수 있다
- 병을 못 옮기게 하거나 회복을 뒤집음 (즉시·장비, Poison the Well·Plague Mask·Ripple Away) · 다음 회복이 손실로 바뀌거나 → 병 토큰이 생기지 않거나 생기는 토큰 수가 하나 준다
- 행동을 하나로 묶음 (화살, Red in the Ledger·Remorseless) · 맞은 상대는 다음 턴에 → 행동을 하나만 하거나, 행동 카드를 낼 때마다 생명을 잃는다
- 손과 묻은 카드를 다음 턴 끝까지 다 쓰게 함 (행동, Plan for the Worst) · 상대 손과 묻은 카드를 보고 → 상대의 다음 턴이 끝날 때 남은 것을 모두 잃게 한다
- 무기와 공격만 허용 (장비, Proclamation of Combat·Proclamation of Production) · 다음 내 턴까지 모두가 무기와 공격만 쓸 수 있게 하거나 → 물건을 못 꺼낸 사람이 손패를 버리게 한다
- 바꿀 수 없는 카드 (공격, Numbskull) · 비용, 공격력, 방어력이 → 어떤 효과로도 바뀌지 않는다
- 무효로 하고 행동점을 돌려줌 (즉시, Rewind·Null // Shock) · 상대의 공격이 아닌 카드를 무효로 하고 손으로 돌려주며 → 행동점 하나를 준다. 준 마법 피해보다 싼 즉시를 막는 것도 있다
- 전쟁과 평화를 고르게 함 (행동, Warmonger's Diplomacy) · 모든 영웅이 차례로 전쟁이나 평화를 고르고 → 다음 턴에 공격만, 또는 공격이 아닌 행동만 할 수 있다
- 정확한 수를 채우면 부서지며 보상 (물건, Talisman of Featherfoot·Talisman of Warfare·Talisman of Recompense) · 공격력이 정확히 1 오르거나, 피해가 정확히 2이거나, 자원이 정확히 1일 때 → 저절로 부서지며 이어 행동, 묻은 카드 전부 파괴, 자원 셋을 준다
- 행동 단계에 뽑는 것을 줄임 (물건, Talisman of Tithes) · 상대가 내 행동 단계에 뽑으려 하면 → 저절로 부서지며 한 장 덜 뽑게 한다
- 상대 장비를 하나 봉함 (물건, Stasis Cell·Signal Jammer) · 고른 장비의 능력이나 방어를 한동안 못 쓰게 하거나 → 모두 턴마다 공격이 아닌 카드를 하나만 내게 한다
- 맞은 만큼보다 센 공격만 허용 (공격, Star Struck·Crush the Weak) · 으깨면 상대는 다음 턴에 → 준 피해보다 기본 공격력이 큰 공격만 할 수 있거나, 기본 공격력 3 이하의 공격 카드를 못 낸다
- 다음 턴 상대 카드를 반쪽으로 (공격, Walk in My Shoes·Spinal Crush) · 으깨면 다음 턴이 끝날 때까지 → 상대 공격 카드의 공격력과 방어력이 반(올림)이 되거나 이어 행동을 못 얻는다
- 맞아도 효과가 안 나게 함 (오라·함정, Stamp Authority·Tarpit Trap·Tripwire Trap) · → 공격이 맞아도 "맞으면" 효과가 일어나지 않는다. 함정은 공격자가 돈을 내면 풀린다
- 즉시 카드를 막고 뚫음 (공격, Step Between) · 이 공격이 진행되는 동안 → 상대는 즉시 카드를 쓰지 못한다

## 9. 행동 횟수를 늘리고 다시 쓴다

검색어: 행동, 추가 행동, 이어 행동, 다시 세우기, 상대 턴

- 이어 행동 (열쇳말 Go again, Agility·Blink·Beaten Trackers·Achilles Accelerator) · 보통 한 턴에 행동은 한 번뿐이라 → 쓰고 나서 행동점이 돌아오는 카드나 행동점을 따로 주는 물건이 턴의 길이를 정한다
- 이어 행동을 빼앗음 (즉시, Blizzard) · 공격 하나가 이어 행동을 잃고 → 주인이 자원 둘을 내야 유지된다
- 내 턴 밖에서도 쓰는 행동 (마법, Cindering Foresight·Chain Lightning·Blaze, Firemind·Aether Wildfire) · 상대 턴에 행동 카드를 즉시처럼 쓰게 하거나 → 상대 턴에 쓰면 더 강해진다
- 같은 무기로 두 번 침 (반응·행동, Backside of the Blade·Blood on Her Hands·And Again...·Beckon Steel) · 조건을 채운 무기로 → 이번 턴에 한 번 더 공격한다
- 행동점을 놓고 한 장씩 셈 (공격, Back Alley Breakline) · 이 카드가 어떤 효과로 덱에서 앞면으로 옮겨지면 → 행동점을 얻는다. 보통 쓰는 길이 아닌 곳에서 값을 한다
- 무언가가 태워질 때마다 행동점 (행동, High Octane·Hit the Gas·Heavy Industry Gear Shift) · 이번 턴 강화할 때마다, 또는 추방된 엔진을 뒤집은 수만큼 → 행동점을 얻어 턴이 길어진다
- 무기를 다시 세워 또 씀 (행동, Draw Back the Hammer·Fire in the Hole) · 눕힌 총이나 활을 → 다시 세운다
- 영웅을 눕혀 이득을 얻음 (주문·장비, Enion Surge·Havoc Wrap·Goldkiss Rum) · 영웅이나 장비를 눕히는 대신 → 지금 이득을 얻고 다시 서지 않거나 다음 턴에 부서진다

## 10. 한 장을 묻어 두고 다음에 쓴다

검색어: 묻어 두기, 예약, 화살, 스승, 저장

- 다음을 위해 한 장 묻어 둠 (공통 규칙, Burgeoning·Craterhoof) · 손패 한 장을 묻어 두면 다음 턴에 쓸 수 있고 → 거기서 낸 카드를 더 좋게 하는 카드들이 있다
- 화살은 묻어 둔 곳에서만 쏨 (활·영웅, Barbed Castaway·Azalea·Call in the Big Guns·Bull's Eye Bracers) · 활이나 능력으로 화살을 앞면으로 묻어 놓고 → 그 자리에서 쏜다. 조준 표식을 얹으면 더 강해진다
- 묻어 둔 채 가르치는 스승 (스승, Chief Ruk'utan) · 앞면으로 묻어 두고 무거운 카드를 낼 때마다 가르침 표식이 쌓여 → 둘이 되면 추방되며 정해진 큰 공격을 덱에서 꺼내 묻는다
- 상대가 묻어 둔 카드를 노림 (여러 종류, Annexation of All Things Known·Break Open the Chests!·Below the Belt·Codex of Inertia) · 상대가 묻은 카드를 부수거나, 앞면으로 까거나, 내가 대신 쓰거나, 쓸데없는 카드로 채워 버린다 → 아껴 둔 계획이 무너진다
- 묻힌 순간의 보너스 (화살, Dry Powder Shot·Head Shot·Entangling Shot) · 앞면으로 묻히는 그 턴에 → 공격력이 오르거나 상대 영웅을 눕힌다. 놓고 바로 쏘게 만든다
- 묻어 둔 채로 막을 수 있는 카드 (공격, Down and Dirty) · 손이 아니라 묻어 둔 자리에서도 → 방어에 쓸 수 있다
- 묻은 카드를 모두 되찾아 바꿔 묻음 (장비, Honing Hood·Driftwood Quiver) · 장비를 부수면 → 묻은 카드를 손으로 돌리고 다른 카드를 묻거나 덱 밑으로 보낸다
- 묻는 자리가 하나 더 (장비, New Horizon) · 앞면으로 묻은 카드가 있으면 묻는 칸이 하나 늘고 → 이 장비가 부서지면 묻은 카드가 전부 부서진다
- 스승의 가르침 (스승, Lady Barthimont·Minerva Themis·Lord Sutcliffe·Hala Goldenhelm) · 앞면으로 묻어 두면 덤을 주며 가르침이 쌓이고 → 둘이나 셋이 되면 떠나며 전용 카드를 덱에서 묻어 준다

## 11. 무기를 키우고 거듭 휘두른다

검색어: 무기, 칼 갈기, 표식, 추가 공격, 단검, 조건부 무기

- 칼을 갈아 표식을 쌓음 (열쇳말 Sharpen, Brimming Blade·Cut n' Carve·And Again...·Beckon Steel) · 칼에 공격력 표식을 하나씩 얹고 → 표식이 정해진 수를 넘으면 다시 공격하거나 방어가 제한된다. 상대 쪽에는 표식을 떼어 내는 카드가 있다 (Blunt Retort)
- 표식 수만큼 선택지가 늘어남 (반응, Beat of the Ironsong) · 전용 검에 얹힌 표식 수에 1을 더한 만큼 → 네 가지 효과 가운데 고른다
- 표식을 떼어 다른 이득으로 (반응·장비, Carve Up·Anticipating Gaze) · 칼이 맞았을 때 쌓아 둔 표식 하나를 떼면 → 상대가 묻어 둔 카드를 부수거나 한 장을 뽑는다
- 용병은 주인이 싸워야 싸움 (토큰, Cintari Sellsword) · 이번 턴 내가 무기로 공격했을 때만 → 공격한다
- 두 번째로 맞아야 자라는 검 (무기, Dawnblade·Duskblade) · 한 턴에 두 번째로 맞거나, 두 종류의 카드를 다 쓴 턴에 공격하면 표식이 쌓이고 → 조건을 못 채운 턴이 끝나면 표식이 모두 사라진다. 매 턴 이어 가야 한다
- 맞으면 그 무기로 또 침 (영웅·행동, Dorinthea·Dusk Path Pilgrimage) · 턴의 첫 무기 공격이 맞으면 → 같은 무기로 한 번 더 공격할 수 있다. 상대는 첫 공격을 꼭 막으려 한다
- 두 도끼를 번갈아 씀 (무기, Hatchet of Body·Hatchet of Mind) · 바로 앞 공격이 짝이 되는 도끼였으면 → 공격력이 1 오른다
- 방어 카드의 방어력을 깎음 (무기·행동, Decimator Great Axe·Durendal·Fletch a Blue Tail) · 막은 카드 하나의 방어력을 반으로 하거나 → 반응 카드나 정해진 색 카드의 방어력을 1 깎는다
- 강화를 세 번 해야 장전되는 총 (무기, Hanabi Blaster) · 한 턴에 강화 카드를 세 번째로 쓸 때 증기 하나가 차고 → 둘을 빼야 한 번 쏜다
- 생명으로 켜는 무기 (무기, Flail of Agony·Hexagore, the Death Hydra) · 자원 대신 생명을 내고 공격하거나 → 추방된 빚 카드가 여섯에 모자란 만큼 휘두를 때마다 내가 다친다
- 무덤에서 은화로 다시 드는 무기 (무기·장비, Graven Call·Graven Cowl·Graven Gaslight) · 부서져 묘지에 있을 때 은화 둘을 부수면 → 다시 장착한다
- 상대가 먼저 움직이면 무거워지는 망치 (무기, Gavel of Natural Order) · 상대가 자기 턴이 아닐 때 무언가를 쓰면 → 표식이 붙고 턴이 끝나면 없어진다
- 부수고 다시 드는 검 (장비, Okana Scar Wraps) · 전용 검을 추방해 공격을 키우고 → 정해진 계열의 공격이 맞으면 다시 든다
- 방어한 수의 두 배로 커짐 (반응, Overwhelming Swing) · 막는 카드가 많을수록 비용이 늘지만 → 공격력이 그 두 배 더하기 1만큼 오른다. 과하게 막은 상대를 벌한다
- 주사위에서 6이 나와야 드는 무기 (무기, Rugged Roller) · 이번 턴 육면체에서 6을 굴렸을 때만 → 공격할 수 있다
- 맨손이 된 뒤에야 휘두르는 바위 (무기, Rok) · 손패가 하나도 없을 때만 쓰고 → 피해를 막을 수 없다
- 표식을 떼며 여러 선택 (반응, Polished Blade·Olé·Quicksilver Dance) · 공격 중인 검의 표식을 떼어 낸 수에 1을 더한 만큼 → 이어 행동, 추가 공격, 할인을 고르거나 토큰과 카드로 바꾼다
- 강화 횟수가 공격력인 총 (무기·공격, Plasma Barrel Shot·Overblast) · 이번 연쇄에서 강화한 횟수만큼 → 공격력이 오른다
- 종류에 따라 다른 선택지 (반응, Pummel·Razor Reflex) · 망치 무기면 공격력만, 비싼 공격 카드면 거기에 손패 버리기까지 → 고른다
- 쓸수록 녹슬어 부서지는 검 (무기, Talishar, the Lost Prince) · 휘두를 때마다 녹 표식이 쌓이고 → 셋이 되면 턴 끝에 부서진다
- 상대의 장비나 막는 카드에 따라 다른 단검 (무기, Spider's Bite·Scale Peeler·Nerve Scalpel·Orbitoclast) · 맞히면 이번 턴 다음에 막는 카드 가운데 정해진 종류(공격, 장비, 반응, 그 밖)의 방어력을 → 1 깎는다
- 방어구를 대신 부수기로 바꿈 (반응, Shatter) · 양손 무기가 줄 피해보다 방어력이 낮은 방어구가 막고 있으면 → 피해 대신 그 장비를 부순다
- 두 번째 휘두르기부터 셈 (반응·행동, Point of Escalation·Slice and Dice·Second Swing) · 이번 턴 그 칼로 공격한 횟수만큼 → 공격력이 오른다
- 금으로 창고를 여는 행동 (행동, Visit the Golden Anvil·Raise an Army) · 금을 원하는 만큼 부숴 → 그 수만큼 보관함의 무기와 장비를 갖추거나 용병을 부른다

## 12. 장비를 부수고 갈아 끼우고 합친다

검색어: 장비, 부위, 변신, 합체, 재장착, 일회용

- 어느 부위든 옮겨 다는 갑옷 (장비, Adaptive Plating·Adaptive Dissolver) · 행동으로 → 빈 다른 부위로 옮겨 단다
- 부품을 합쳐 로봇이 됨 (장비·행동, Annihilator Engine·Blast Rig·Construct Nitro Mechanoid·Arcbane Grasp) · 기본 부품 위에 진화 부품을 끼우고 → 진화한 수만큼 공격이 단계별로 강해진다. 머리, 가슴, 팔, 다리, 무기와 엔진 셋을 모두 모으면 하나의 거대 기계로 합체한다
- 한 번 부수어 쓰는 장비 (장비, Blossom of Spring·Blood Scent·Breeze Rider Boots·Balance of Justice) · 장비를 부수면 → 자원이나 이어 행동, 뽑기를 한 번 얻는다. 방어로 닳기 전에 언제 터뜨릴지 정한다
- 상대가 어겼을 때만 켜지는 장비 (장비, Balance of Justice·Confront Adversity) · 상대가 이번 턴 두 장 이상 뽑았거나 정해진 토큰을 부쉈을 때만 → 쓸 수 있다
- 막으면 다른 사람을 돕는 갑옷 (장비, Civic Peak·Civic Duty·Civic Steps) · 이 장비로 막을 때마다 → 다른 영웅이 한 장을 뽑거나 토큰을 얻는다. 여럿이 겨루는 판의 거래 수단이다
- 한 턴에 용만 쓰는 대가 (장비, Coat of Allegiance) · 부수어 자원을 얻되 → 그 턴에는 용 속성 카드만 낼 수 있다
- 핏자국이 셋 차면 부서짐 (장비, Blood Splattered Vest) · 단검이 맞을 때마다 자원 하나를 얻고 얼룩을 쌓아 → 셋이 되면 부서진다
- 무덤에서 되사는 신발 (장비, Blacktek Whisperers) · 부서져 묘지에 있을 때 은화 둘을 부수면 → 다시 신는다
- 아무것도 끼지 않아 강함 (영웅, Bolfar, Bear Hands) · 무기를 들 수 없는 대신 → 자원 셋으로 다음 공격이 영웅 둘을 동시에 친다
- 진화 부품을 겹쳐 두고 뜯어 씀 (장비, Evo Atom Breaker·Evo Data Mine·Evo Steel Soul Tower) · 기본 부품과 엔진을 밑에 깔고 갈아 끼운 뒤 → 밑에 깔린 카드를 하나씩 부수며 효과를 쓴다. 다른 이름의 진화로 갈아탈 때마다 보상이 나오는 부품도 있다
- 기운을 모으는 옷 (장비, Fyendal's Spring Tunic) · 턴마다 기운 표식을 하나씩 셋까지 쌓고 → 셋을 빼 자원 하나로 쓴다. 게임이 길수록 이득이다
- 상대 토큰이 사라졌을 때만 막는 장비 (장비, Embrace Adversity·Face Adversity) · 공격자가 이번 턴 정해진 토큰을 부수거나 카드를 뽑았을 때만 → 방어에 쓸 수 있다
- 묘지의 장비를 이어 붙임 (영웅, Frankie, Make Ends Meat) · 부서진 장비는 추방되고 → 자원 셋으로 어느 묘지에서든 장비를 가져다 입는다
- 주사위를 다시 굴리게 하는 장갑 (장비, Gambler's Gloves) · 누군가의 육면체 결과가 나올 때 장갑을 부수면 → 그 효과의 주사위를 모두 다시 굴린다
- 환영이 깨진 만큼 유령이 됨 (장비, Ghostly Touch) · 내 환영 공격이 부서질 때마다 표식이 쌓이고 → 표식 수만큼의 공격력과 생명을 가진 동료로 잠시 변한다
- 갖춘 부품 수가 네 단계의 효과를 엶 (무기·공격, Teklo Leveler·Terminator Tank·War Machine) · 진화 부품이 하나면 효과, 둘이면 할인, 셋이면 막기 어려움, 넷이면 공격력 → 앞 단계에 계속 더해진다
- 닳은 채로 나오는 큰 방패 (장비, Seasoned Saviour) · 처음부터 방어력을 깎는 표식 둘을 달고 나와 → 표식을 떼는 카드가 있어야 제값을 한다

## 13. 판에 남는 오라와 토큰이 때를 맞춰 작용한다

검색어: 오라, 토큰, 예약, 표식, 지속, 부서질 때

- 다음 턴을 준비하는 오라 (오라, Blessing of Steel·Crash Down·Agility Stance·Bigger Than Big) · 이번 턴에 놓으면 다음 내 턴 시작에 부서지며 → 그 턴의 공격이 크게 강해지거나 토큰이 생긴다. 상대에게 미리 보인다
- 한 번 쓰는 기세 토큰 (토큰, Agility·Courage·Confidence·Blade Dance) · 다음 공격이나 다음 턴에 저절로 부서지며 → 이어 행동, 공격력 1, 방어 카드 수 제한 같은 작은 힘을 준다
- 가진 것만 다시 만듦 (행동, Beat the Same Drum) · 이번 턴에 가졌던 기세 토큰 종류마다 → 같은 것을 하나씩 다시 만든다
- 다치면 깨지는 공격적 오라 (오라, Bloodspill Invocation·Arcane Cussing) · 내가 피해를 받으면 그냥 부서지고 → 내 공격이 맞거나 내 턴에 떠나면 룬 토큰을 준다
- 유령을 노려 공격할 수 있음 (열쇳말 Spectra, Arc Light Sentinel) · 상대는 영웅 대신 이 오라를 공격 대상으로 고를 수 있고 → 그러면 공격은 사라지고 오라만 부서진다. Arc Light Sentinel은 반드시 자신을 고르게 한다
- 턴이 갈수록 값이 커지는 불 (오라, Burn Them All) · 턴 끝마다 표식이 늘고 → 그 수만큼 묘지의 붉은 카드를 추방해야 유지된다
- 오라가 곧 무기 (무기, Cosmo, Scroll of Ancestral Tapestry) · 내 턴 동안 보호막 오라가 → 보호 수치만큼의 공격력을 가진 무기가 되어 각자 공격한다
- 사라졌다 돌아오면 강해짐 (행동·즉시, Blink of an Eye·Blur Reality·Auric Shards) · 번개 오라를 잠깐 추방했다가 표식을 얹어 되돌리면 → 들어올 때 효과가 다시, 더 크게 일어난다
- 뽑기를 훔쳐보는 추방으로 바꿈 (오라, Chains of Mephetis) · 행동 단계에 카드를 뽑으려 하면 → 대신 덱 맨 위를 추방하고 이번 턴에만 쓸 수 있다
- 파멸 표식이 늘수록 모두의 오라를 부숨 (오라, Doomsaying·Haboob) · 턴 끝마다 표식이 하나 늘고 → 각 영웅은 그 수만큼 자기 오라를 부수거나, 내가 재 토큰을 그만큼 바쳐야 유지된다
- 긴장이 풀릴 때 터짐 (열쇳말 Suspense, Dramatic Pause·Hungry for More·In the Palm of Your Hand) · 표식을 얹은 오라로 두었다가 → 들어올 때나 떠날 때 뽑기, 회복, 방어력 같은 효과가 난다. 오라 수를 세는 공격도 있다
- 잠깐 유지되는 보강 (오라, Emerging Power·Embolden·Harvest Season·Forged for War) · 다음 내 행동 단계가 시작되면 부서지며 → 공격 강화나 회복을 준다. 그 사이에는 방어구가 단단해지는 식의 덤도 있다
- 다른 색 피해를 한 번 막는 유품 (오라, Essence of Ancestry: Body) · 떠날 때 내게 다른 환영 오라가 없으면 → 정해진 색의 공격에서 받을 피해를 한 번 막는다
- 뽑으면 서로 피를 흘림 (오라, Escalate Bloodshed) · 행동 단계에 뽑을 때마다 생명 1을 잃고 턴마다 모두 한 장을 뽑으며 → 무기 공격이 없는 턴이 끝나면 사라진다
- 다른 이에게 선물을 권하고 따라 받음 (오라, Good Deeds Don't Go Unnoticed) · 다른 영웅은 자기 턴에 카드, 자원, 회복, 공격력 중 하나를 골라 받고 → 내 턴에 나는 남이 고른 것을 모두 받는다
- 토큰을 하나씩 더 (영웅, Florian) · 추방된 대지 카드가 정해진 수를 넘으면 → 오라 토큰을 만들 때마다 하나 더 만든다. 묘지를 거름으로 쓰는 카드가 준비 과정이 된다
- 충성은 매 턴 증명해야 함 (토큰, Fealty·Dynastic Diadem) · 부수면 다음 카드가 용 속성이 되고 → 그 턴에 용 카드를 쓰거나 새로 만들지 않으면 저절로 사라진다. 세 개를 모으면 켜지는 카드도 있다
- 상대가 깨뜨려도 토큰이 남음 (오라, Runechant of Greed·Runechant of Wrath) · 룬처럼 쓰이는 오라로 공격이 이것을 흡수하면 → 각자 다른 덤(뽑기, 막기 어려움 등)을 주고 부서지며 보통 룬을 남긴다
- 룬을 다 파멸 표식으로 바꿈 (오라, Looming Doom·Runeblood Barrier) · 가진 룬을 모두 부수어 표식으로 바꾸고 → 턴마다 하나씩 줄며 마법 피해 2를 준다. 룬을 부수어 피해를 막는 오라도 있다
- 돈을 못 벌면 갚아야 하는 대출 (오라, Loan Shark) · 금 둘을 먼저 받고 → 턴 끝에 새 금을 얻지 못했으면 부서지며 손패나 생명 2로 갚는다
- 네 번 공격하면 뽑고, 게으르면 사라짐 (오라, Prowess of Agility) · 한 턴 네 번째 공격에 부수면 한 장 뽑고 → 세 번 못 채운 턴이 끝나면 부서진다
- 오라 이름의 가짓수로 세짐 (공격, Overcrowded) · 놀이판에 있는 토큰 오라의 서로 다른 이름 수만큼 → 공격력과 방어력이 오른다
- 마법 피해를 줄 때마다 저절로 (오라, Merciful Retribution·Ode to Wrath) · 내 오라나 공격이 부서질 때마다, 또는 피해를 줄 때마다 → 추가로 마법 피해나 생명 손실이 난다
- 턴 끝에 가진 오라만큼 모두가 다침 (오라, Riddle with Regret) · 각 영웅은 자기 턴 끝에 가진 오라 수만큼 생명을 잃고 → 셋 이상이었으면 이 오라가 부서진다
- 떠날 때 값을 하는 문양 (오라, Sigil of Aether·Sigil of Brilliance·Sigil of Cycles·Sigil of the Arknight) · 다음 내 행동 단계에 저절로 부서지며 → 그때 피해, 뽑기, 덱 확인 같은 효과가 난다. 부수는 카드로 앞당길 수도 있다
- 혼자일 때 가장 강한 오라 (오라, Single Minded Determination·Solitary Companion·Sigil of Solitude·Rage Specter) · 놓을 때 다른 환영 오라가 없으면 → 표식이나 토큰을 얻고, 둘이 되면 부서지는 것도 있다
- 박자를 맞춰 하나씩 줄어드는 평정 (오라, Zen State·Preach Modesty) · 균형 표식이 다하면 사라지고 → 그동안 받는 피해가 1씩 줄거나 영웅 능력으로 카드를 만들지 못한다
- 공격당하면 깨지는 휴전 (오라, Truce) · 상대 하나를 골라 그 상대의 턴이 무사히 끝나면 둘 다 생명 3을 얻고 → 상대가 나를 공격하면 부서지며 내가 한 장 뽑는다
- 모두가 원하는 만큼 손을 바꿈 (오라, Surface Shaking) · 다음 턴 시작에 토큰 수만큼까지 손패를 덱 밑에 두고 → 같은 수를 새로 뽑는다

## 14. 물건과 금과 기계를 쌓아 쓴다

검색어: 물건, 금, 토큰, 증기, 톱니, 폭탄, 보물

- 증기가 떨어지면 부서지는 기계 (물건, Assembly Module·Cerebellum Processor·Clamp Press·Boom Grenade) · 증기 표식을 얹고 나와 턴마다 하나씩 줄고 → 없으면 부서진다. 덤을 위해 표식을 더 쓰거나 채우며 수명을 조절한다
- 맞으면 떨어지는 폭탄 (물건, Boom Grenade) · 깔아 두었다가 내 공격이 맞으면 → 부서지며 피해 4를 준다
- 톱니를 돌려 공격을 고침 (물건·공격, Cloud Skiff·Cogwerx Dovetail·Backspin Thrust·Cogwerx Blunderbuss) · 깔아 둔 톱니를 눕힐 때마다 → 공격력 1이나 이어 행동 가운데 골라 붙인다
- 부적 하나로 때를 노림 (물건, Amulet of Lightning·Amulet of Ignition·Amulet of Intervention·Amulet of Oblation) · 미리 놓아 두고 정해진 상황이 왔을 때만 부수어 → 그 순간의 효과를 얻는다. 조건이 까다로운 대신 거의 공짜다
- 동전으로 사는 카드 (토큰, Copper·Cash Out·Benefactor of Bloodworth Goldmane) · 구리는 자원 넷을 내고 부수면 한 장을 뽑게 하고 → 장비와 무기를 부수어 은화로 바꾸거나, 금의 수만큼 공격을 키운다
- 물건을 부수어 방어를 높임 (열쇳말 Galvanize, Adaptive Plating·Cognition Field) · 막을 때 내 물건 하나를 부수면 → 방어력이 2 오른다
- 엔진이 강화할 때마다 자원을 줌 (물건, Hyper Driver·Hadron Collider·Heavy Industry Power Plant) · 강화할 때 증기 하나를 빼고 자원을 얻거나 → 남은 증기 전부를 공격력으로 바꾸고 부서진다. 일찍 쓸수록 크다
- 표식이 닳는 방패 (물건, Dissipation Shield·Dissolving Shield) · 턴마다 표식이 줄고 → 부술 때 남은 수만큼 피해를 막는다. 기다릴수록 약해진다
- 황제만 제대로 쓰는 물건 (물건, Imperial Edict·Imperial Seal of Command·Imperial Warhorn·Imperial Ledger) · 누구나 쓰지만 영웅이 왕족이면 → 이름 금지, 묻은 카드 파괴, 영구물 파괴가 훨씬 강해진다
- 금으로 치는 장비 (장비, Golden Gait·Golden Skull) · 이 장비 자체가 금 토큰으로 계산되어 → 금을 부수라는 값으로 바칠 수도 있다
- 경품이 섞인 술 (토큰, Goldkiss Rum) · 부수면 다음 행동이 이어 행동을 얻고 → 해적이 아니면 영웅이 다시 서지 못한다
- 안에 깔린 카드가 탄약 (장비, Nitro Mechanoid) · 합체한 기계는 밑에 깔린 카드를 하나씩 추방해 → 공격한다. 다 쓰면 못 움직인다
- 시간을 저장한 부속 (물건, Plasma Mainline·Pour the Mold·Quantum Processor) · 새로 들어온 물건에 증기를 옮겨 주거나 → 싼 물건을 손에서 바로 놓는다
- 금이 많은 상대를 골라 훔침 (행동·공격, Mutiny on the Swiftwater·Money or Your Life?·Pay Up) · 나보다 금이 많은 영웅마다 하나씩 훔치거나 → 금을 내놓지 않으면 피해를 준다
- 바칠 때마다 되갚는 해적선 (공격·행동, Jolly Bludger·Expedition to Azuro Keys·Divvy Up) · 함께 쓰는 보물섬에 금 표식을 올려 두고 → 나중에 절반을 꺼내 간다. 도둑이면 전부 가져간다
- 때려야 줍는 공동 금고 (명소, Treasure Island) · 턴에 처음 영웅이 공격받을 때마다 금 표식이 쌓이고 → 상대를 맞힌 사람이 피해량만큼 가져가 금 토큰으로 바꾼다. 때려야 줍는 공동 금고다
- 기계를 묘지에서 주워 연료로 (열쇳말 Scrap, Scrap Compactor·Scrap Hopper·Speed Demon·Scrap Trader) · 공격하며 묘지의 물건이나 장비를 고철로 처리했으면 → 자원, 이어 행동, 증기 같은 덤이 붙는다. 데이터에 처리 절차는 적혀 있지 않다
- 내 물건이 부서진 턴에 힘이 남 (공격, Steel Street Hoons·Torque Tuned·Ratchet Up) · 이번 턴 내 물건이 부서졌으면 → 공격력, 막기 어려움, 이어 행동을 얻는다. 막을 때 스스로 부수는 능력과 이어진다
- 시한폭탄 (물건, Tick Tock Clock) · 증기가 떨어지면 내가 피해를 받고 → 공격이 맞으면 다른 물건 둘까지 함께 부수어 부순 수만큼 피해를 준다
- 강화한 횟수만큼 꺼냄 (공격·행동, Urgent Delivery·Teklovossen's Workshop·Zoom In) · 이번 연쇄에 강화한 횟수 이하 비용의 물건을 손에서 놓거나 → 그 수만큼 덱 위를 훑는다

## 15. 막는 법이 다른 마법 피해를 다룬다

검색어: 마법 피해, 주문, 초과 피해, 증폭, 방벽

- 막는 규칙이 다른 마법 피해 (공통 규칙, Aether Dart·Arcanite Fortress·Alluvion Constellas) · 마법 피해는 손패로 막지 못하고 → 비전 방벽이 있는 장비로 자원을 내어 줄인다. 일회용으로 막아 주는 Spellvoid도 있다
- 직전 피해가 다음 피해를 키움 (마법, Aether Flare·Aether Wildfire·Absorb in Aether·Blazing Aether) · 이 주문이 실제로 준 피해만큼 다음 주문이 세지거나 → 이번 턴 준 피해의 합을 다시 준다. 첫 발을 막는 것이 중요해진다
- 적힌 것보다 많이 주면 터짐 (열쇳말 Surge, Aether Quickening) · 강화를 받아 인쇄된 값보다 큰 피해를 주면 → 이어 행동 같은 덤이 생긴다
- 훑은 만큼 충전하는 영웅 (영웅, Blaze, Firemind) · 덱 위를 볼 때마다 본 수만큼 기운이 쌓이고 → 그 기운을 써서 같은 피해량의 주문을 상대 턴에도 쓴다
- 주문을 버려 강화 (행동, Arcane Twining·Chorus of the Amphitheater·Burn Bare) · 손에서 버리면 → 이번 턴 다음 마법 피해가 1 오르거나 환영 공격을 부순다. 낼지 버릴지 고르는 두 쓰임새다
- 이번 턴의 첫 주문이 상대 턴이면 강함 (주문, Emeritus Scolding) · 상대 턴에 쓰면 → 마법 피해가 4에서 6이 된다
- 표식 오라의 수만큼 갈라지는 주문 (주문, Glyph Destruction Nodes·Glyph Overlay) · 내가 놓은 문양 오라 수만큼 → 대상 수나 피해가 늘고, 초과 피해를 주면 문양을 덱으로 되돌리며 회복한다
- 초과하면 다시 쓰는 주문 (주문, Eternal Inferno) · 인쇄된 값보다 큰 피해를 주면 추방되어 → 이번 턴에 또 쓸 수 있다
- 덱 맨 위 카드의 값이 낮을수록 잘 막음 (즉시, Eirina's Prayer) · 덱 맨 위를 공개해 6에서 그 카드의 태울 때 값을 뺀 만큼 → 마법 피해를 막는다
- 이번 턴 회복한 만큼 강해지는 주문 (즉시, Rampant Growth // Life·Heartbeat of Candlehold) · 이번 턴 얻은 생명의 합만큼 → 다음 마법 피해가 늘어난다. 1씩 여러 번 회복하는 카드가 이를 돕는다
- 준 피해만큼 뽑음 (무기·주문, Kraken's Aethervein·Lesson in Lava·Reverberate) · 마법 피해가 들어간 만큼 → 카드를 뽑거나, 그 이하 비용의 주문을 찾거나 이어 쓴다. 막히면 아무것도 없다

## 16. 원소를 드러내거나 갖춰 덤을 켠다

검색어: 원소, 합치기, 번개, 대지, 얼음, 초월

- 두 원소를 드러내 합침 (열쇳말 Fusion, Blizzard Bolt·Biting Gale·Blossoming Spellblade·Awakening) · 손에서 정해진 원소의 카드를 보여 주면 → 카드에 적힌 추가 효과가 켜진다. 카드를 쓰지 않고 가지고 있기만 하면 된다
- 한 장에 두 주문 (행동·즉시, Arcane Seeds // Life·Burn Up // Shock·Consign to Cosmos // Shock) · 한쪽만 쓰거나 값을 내고 둘을 함께 써 → 상황에 맞춘다
- 묘지를 거름으로 씀 (열쇳말 Decompose, Blossoming Decay·Chorus of Rotwood·Cadaverous Tilling) · 묘지의 대지 카드 둘과 행동 카드 하나를 추방하면 → 추가 효과가 붙는다
- 즉시 카드가 묘지로 갔으면 별이 떨어짐 (열쇳말 Starfall, Astral Bridge·Comet Collision·Constella Waves) · 이번 턴 내 묘지에 즉시 카드가 들어갔으면 → 마법 피해가 추가된다
- 번개 토큰을 터뜨림 (여러 종류, Arc Ramp·Astral Strike·Aurora, Emissary of Lightning) · 모아 둔 번개 흐름 토큰을 부수면 → 이어 행동, 공격력, 뽑기 가운데 고른다
- 파란 카드를 이어 쓰면 초월 (즉시, A Drop in the Ocean) · 이번 턴에 다른 파란 카드를 썼으면 → 이 카드가 다른 면으로 변한다
- 드러낼 때마다 모두 이득인 장소 (명소, Korshem, Crossroad of Elements) · 누구든 카드를 공개하면 자원, 회복, 공격력, 방어력 중 하나를 고르고 → 아무도 이득을 못 본 턴이 끝나면 부서진다
- 합쳐 넣으면 더 센 다음 공격 (행동, Weave Earth·Weave Ice·Weave Lightning) · 다음 원소 공격이 강해지고 → 그 공격이 원소를 드러내 합쳤으면 덤이 더 붙는다
- 한 카드에 파란 카드 조건 셋 (즉시, Sacred Art: Jade Tiger Domain·Sacred Art: Immortal Lunar Shrine) · 보통은 셋 중 하나를 고르지만 → 이번 턴 다른 파란 카드를 썼으면 셋을 모두 얻는다
- 초월한 턴에 강해짐 (공격·반응, Second Tenet of Chi: Tide·Tide Chakra·Wind Chakra) · 이번 턴 어떤 카드를 초월시켰으면 → 공격력, 뽑기, 이어 행동이 더 커진다
- 묘지에서 서리를 녹임 (공격, Thaw·Smoldering Scales) · 묘지에 있을 때 턴 시작에 추방하면 → 서리 토큰을 부수거나 언 것을 녹인다. 서리가 생길 때 대신 부서지는 갑옷도 있다

## 17. 영혼에 카드를 쌓아 두고 태운다

검색어: 영혼, 저장, 충전, 노란 카드

- 손패를 영혼에 넣음 (열쇳말 Charge, Bolt of Courage·Banneret of Courage·Beaming Bravado·Boltyn) · 공격을 내며 손패 한 장을 영웅의 영혼에 쌓으면 → 이번 턴 공격들이 강해지고, 넣는 순간 덤을 주는 카드도 있다
- 영혼을 써서 힘을 냄 (여러 종류, Aegis, Archangel of Protection·Beacon of Victory·Battlefield Beacon·Celestial Cataclysm) · 영혼에 쌓은 카드를 추방하면 → 보호막, 공격력, 덱 찾기, 이어 행동을 얻는다. 그림자 쪽은 상대의 영혼을 추방해 먹는다
- 노란 카드를 넣었는지가 조건 (공격·장비, Duty Bound Blitz·Glaring Impact·Helm of Halo's Grace) · 이번에 영혼에 넣은 카드가 노란색이면 → 막기 어려움, 뽑기, 토큰이 붙는다
- 원하는 순간에 무기로 표식을 나눔 (즉시, Glisten) · 표식 여럿을 무기들에 마음대로 나눠 얹고 → 턴이 끝나면 모두 없앤다
- 손패를 통째로 영혼으로 (행동·공격, Soul Food·V of the Vanguard) · 손패 전부, 또는 원하는 만큼을 영혼에 넣어 → 넣은 빛 카드 수만큼 이번 연쇄의 공격이 강해진다
- 상대 영혼을 통째로 추방해 생명을 깎음 (공격, Soul Harvest·Soul Reaping·Soul Butcher) · 상대에게 영혼이 쌓여 있으면 공격이 강해지고 → 맞히면 영혼을 모두 추방해 그 수만큼 생명을 잃게 한다

## 18. 추방된 카드를 쓰고 그 값을 피로 낸다

검색어: 추방, 피의 빚, 생명 지불, 악마, 룬

- 추방 구역에서 쓰고 매 턴 피를 냄 (열쇳말 Blood Debt, Battlefield Breaker·Bounding Demigon·Carrion Husk·Cull) · 추방된 뒤에도 거기서 낼 수 있는 대신 → 턴 끝마다 추방 구역의 피의 빚 카드 한 장당 생명 1을 잃는다
- 빚에 눌리면 악마가 됨 (변신, Blasmophet, Levia Consumed) · 피의 빚으로 생명이 13까지 떨어지면 변신할 수 있고 → 이후 빚은 생명 대신 덱 맨 위를 깎는다
- 묘지를 무작위로 추방하는 값 (공격·행동, Boneyard Marauder·Convulsions from the Bellows of Hell) · 묘지에서 무작위 세 장을 추방해야 쓰고 → 그중 무거운 카드가 있으면 다음 공격이 커진다
- 족쇄를 만들고 이어 행동 (영웅, Chane) · 턴마다 자신에게 족쇄 토큰을 하나 붙이면 → 다음 행동 뒤 이어 행동한다. 힘을 쓸수록 짐이 쌓인다
- 덱을 파며 무거운 카드를 찾는 괴물 (공격, Beast Within) · 이 카드가 묘지로 가면 덱 맨 위를 추방하고 생명 1을 잃는 일을 → 공격력 6 이상이 나올 때까지 되풀이하고 그것을 손에 넣는다
- 추방한 무거운 카드가 열쇠 (공격, Deep Rooted Evil·Diabolic Offering·Graveling Growl) · 이번 턴 공격력 6 이상 카드가 추방됐으면 → 추방 구역에서 낼 수 있거나 공격력이 0에서 6으로 바뀐다
- 룬이 문을 열어 공짜로 나옴 (열쇳말 Rune Gate, Deathly Delight·Deathly Wail·Eloquent Eulogy) · 룬 토큰이 충분하면 추방 구역에서 비용 없이 나오고 → 이번 턴 생명을 잃은 영웅 수만큼 회복이나 토큰을 준다. 데이터에 정확한 조건 문장은 없다
- 빚을 여섯 모으면 악마 강림 (즉시, Doomsday·Eclipse) · 피의 빚 카드가 추방 구역에 여섯 이상이거나 이번 턴 여섯 장을 썼을 때만 → 전용 악마를 불러낸다
- 버릴 카드를 다음 턴에 씀 (방어, Expendable Limbs) · 막는 값으로 무작위 손패를 추방하고 → 무거운 카드였으면 다음 행동 단계에 추방 구역에서 낸다
- 룬 여섯을 채우면 악마 (즉시, Oblivion) · 룬 토큰이 정확히 여섯일 때만 → 전용 악마를 불러낸다
- 턴마다 덱 위를 태우는 족쇄 (토큰, Soul Shackle) · 이 토큰이 있으면 턴마다 → 덱 맨 위가 추방된다. 추방 구역에서 카드를 내는 덱에는 오히려 뽑기가 된다
- 추방한 무거운 카드 수로 단계별 (공격, Shadowrealm Horror) · 묘지에서 무작위 세 장을 추방해 공격력 6 이상이 한 장, 두 장, 세 장인지에 따라 → 공격력, 이어 행동, 추방한 카드 쓰기가 차례로 붙는다
- 빚이 모자라면 나를 침 (공격, Shaden Death Hydra) · 공격할 때 추방된 빚 카드가 열셋에 모자란 만큼 → 내가 피해를 받는다

## 19. 손패를 버리고 가두고 들여다본다

검색어: 손패, 버리기, 위협, 무작위, 빈손

- 위협으로 손패를 가둠 (열쇳말 Intimidate, Awakening Bellow·Beast Mode·Bully Tactics·Battered, Beaten, and Broken) · 상대 손패를 무작위로 한 장 턴 끝까지 치워 → 막을 카드를 없앤다. 치워 둔 카드를 아예 부수는 후속 공격도 있다
- 가슴을 두드려 무거운 카드를 버림 (열쇳말 Beat Chest, Alpha Instinct·Assault and Battery·Bare Swing·Bonebreaker Bellow) · 공격력 6 이상 카드를 버리며 내면 → 토큰이나 공격력 덤이 켜진다. 가슴 방어구를 입지 않았을 때 더 강해지는 공격도 있다
- 버리면 효과가 나는 카드 (행동·공격, Agile Windup·Bam Bam·Cosmic Duality) · 내는 대신 즉시 버리면 → 작은 효과를 얻는다
- 손을 털게 한 사람의 손패를 셈 (물건, Amulet of Assertiveness·Amulet of Havencall·Amulet of Echoes) · 내 손패가 넷 이상이거나 하나도 없을 때, 상대가 같은 이름을 두 번 썼을 때처럼 → 특정 순간에만 켜지는 일회용 물건이다
- 손을 보고 색이나 종류로 가져감 (공격, Blue Fin Harpoon·Bingo·Battering Bolt·Alluring Inducement) · 맞히면 상대가 손패를 보이고 → 파란색이면 버리게 하고 금을 얻거나, 행동 카드가 아닌 것을 모두 버리게 한다. Alluring Inducement는 상대 손의 공격 카드로 변한다
- 낚시는 상대가 고르고, 대포가 있으면 내가 고름 (화살, Blue Fin Harpoon·Catch of the Day) · 상대가 스스로 한 장을 골라 보이면 조건에 맞을 때만 이득이고 → 이번 턴 대포를 썼으면 내가 손을 보고 고른다
- 손이 비면 빛나는 장비와 공격 (장비·공격, Unyielding Grip·Threadbare Tunic·Spring Load) · 손패가 하나도 없을 때 → 방어력 3, 자원, 공격력 3을 얻는다
- 손패를 엎어 숨겼다 다음 턴에 돌려줌 (화살, Stone Rain) · 조준된 채 맞히면 상대는 손패 하나를 엎어 추방하고 → 다음 자기 턴이 끝날 때 돌려받는다
- 비교해서 못 이기면 버림 (공격, Strongest Survive) · 맞으면 상대는 준 피해보다 공격력이 큰 카드를 보여 주지 못할 때 → 한 장을 버린다

## 20. 덱과 묘지에서 원하는 카드를 꺼낸다

검색어: 덱, 찾기, 덱 맨 위, 묘지, 덱 구성, 되돌리기

- 덱 맨 위 카드로 결과가 갈림 (공격·장비, Attune with Cosmic Vibrations·Bracers of Belief·Bone Vizier·Crash Down the Gates) · 덱 맨 위를 공개해 → 색, 태울 때 값, 공격력에 따라 보너스가 정해진다
- 덱에서 파내 바로 쓰기 (여러 종류, Ancestral Harmony·Bubble to the Surface·Amulet of Assertiveness) · 덱 맨 위를 추방해 → 조건에 맞으면 이번 턴에만 쓸 수 있다
- 버린 종류와 반대 종류를 찾음 (행동, Become the Arknight) · 공격 카드를 버리면 공격이 아닌 카드를, 공격이 아닌 카드를 버리면 공격 카드를 → 덱에서 찾는다
- 보여 준 카드를 새끼로 바꿈 (공격, Belittle) · 공격력 3 이하 카드를 손에서 보여 주면 → 정해진 카드를 덱에서 찾아 손에 넣고 이어 행동한다
- 같은 이름이 묘지에 쌓일수록 강함 (즉시, Count Your Blessings) · 묘지에 있는 같은 카드 수만큼 → 회복량이 늘어난다
- 몇 장이든 넣을 수 있는 카드 (물건·영웅, Copper Cog·Brevant, Civic Protector) · 덱의 매수 제한을 → 무시한다
- 덱에 든 카드가 물에 잠겨 대기 (열쇳말 Watery Grave, Chart the High Seas·Barnacle·Compass of Sunken Depths·Burly Bones) · 묘지로 간 동료를 거기서 다시 부를 수 있어서 → 일부러 덱을 묘지에 버리거나 손에서 버려 힘을 얻는다. 다시 부르기 전에 뒤집혀 버리면 못 쓴다
- 시작부터 갖춰 놓는 영웅 (영웅, Dash·Fai) · 게임을 시작할 때 → 싼 물건 하나를 놓거나 정해진 카드를 묘지에 둔다
- 덱 맨 위를 늘 보고 거기서 냄 (영웅, Dash I/O·Data Doll MKII) · 덱 맨 위를 언제든 보며 → 턴마다 싼 물건을 즉시처럼 꺼내 쓰거나, 덱에서 추방된 물건을 그대로 놓는다
- 한 색만 넣는 덱 (영웅, Emperor, Dracai of Aesir) · 덱에 붉은 카드만 넣을 수 있는 대신 → 자원 셋으로 정해진 강한 공격을 덱에서 꺼내 바로 공격한다
- 덱의 다섯 번째에 끼워 넣음 (오라, Distant Rumbling) · 한 장 뽑고 손패 하나를 덱 위에서 다섯째 자리에 넣어 → 언제 돌아올지 알게 된다
- 묘지로 가지 않고 덱 밑으로 (공격, Drone of Brutality·Evergreen) · 묘지로 갈 상황이면 → 덱 밑으로 돌아가 영영 줄지 않는다
- 묘지의 같은 이름을 추방해 자원 (즉시, Draco Fire·Four Feathers One Crown) · 묘지에 같은 이름이 둘 있으면 추방해 자원을 얻거나 → 묘지에 있는 계열 카드 수만큼 강해진다
- 다른 영웅이 되기 (즉시, Embody Greatness) · 은퇴한 영웅의 이름을 말하면 → 다음 내 턴까지 생명만 그대로 두고 그 영웅이 된다
- 진짜 카드 묶음을 뜯음 (즉시, Go Bananas) · 이름을 말하고 실제 부스터 봉지를 뜯어 → 그 이름의 카드를 손에 넣는다. 놀이판 밖을 건드리는 농담 카드다
- 이름을 말해 뽑아 맞히면 은화 (행동, Pick a Card, Any Card) · 상대 손을 보고 이름을 정한 뒤 무작위로 한 장을 여러 번 공개해 → 맞을 때마다 은화를 얻는다
- 다시 뽑은 수가 하나 적음 (주문·함정, Mind Warp·Potion of Luck) · 초과 피해를 주면 상대가 손을 덱에 섞고 → 하나 적게 다시 뽑는다
- 덱 맨 위를 조건으로 태움 (공격, Saltwater Swell·Murderous Rabble) · 공격하며 덱 맨 위를 공개해 → 파란 카드면 자원으로 태우고, 또는 태울 때 값만큼 공격력이 오른다
- 상대가 버리게 하면 오히려 이득 (공격, Kick the Hornet's Nest·Nasty Surprise) · 상대 효과로 이 카드가 묘지에 가면 → 기세 토큰을 여럿 얻는다
- 지갑 밖에서 가져옴 (공격·행동, Outside Interference·Proclamation of Combat) · 버리면 덱 밖 보관함에서 정해진 종류의 카드를 손에 넣는다 → 덱에 없는 해답을 꺼낸다
- 셋을 뽑고 묻은 카드만 냄 (행동, Three of a Kind) · 세 장을 뽑는 대신 → 이번 턴에는 묻어 둔 카드만 낼 수 있다
- 공개한 두 종류를 짝지어 가져옴 (행동, Tome of the Arknight·Sonata Arcanix) · 덱 위를 공개해 공격과 공격이 아닌 카드가 짝을 이룬 만큼 → 손에 넣는다. 덱의 비율을 반반으로 맞추게 된다
- 모두의 덱 위를 이번 턴 내가 씀 (행동, Tome of Pandemonium) · 각 영웅의 덱 맨 위를 추방하고 → 이번 턴 내가 모두 쓸 수 있다
- 덱을 거꾸로 (장비, Topsy Turvy) · 이번 턴 덱 위에 놓일 카드는 → 덱 밑으로 간다. 공들인 덱 정리를 뒤엎는다

## 21. 주사위를 굴려 결과를 정한다

검색어: 주사위, 육면체, 도박, 다시 굴리기

- 육면체를 굴려 결과가 정해짐 (행동·장비·물건, Bad Beats·Argh... Smash!·Barkbone Strapping·Crazy Brew) · 굴린 수가 기준 이상이면 다음 공격이 5 세지거나, 절반(내림)만큼 자원을 얻거나 물건을 부순다 → Crazy Brew는 두 수씩 세 구간으로 나눠 손해, 회복, 큰 이득이 갈린다
- 결과 하나로 턴 전체가 바뀜 (장비·행동, Knucklehead·Reckless Charge·Reckless Arithmetic·Rolling Thunder) · 육면체 값이 → 그 턴 손패 상한, 행동점(절반), 공격력이 된다
- 하나 더 굴리고 낮은 것을 버림 (행동, Ready to Roll) · 이번 턴 주사위를 굴릴 때마다 → 하나 더 굴려 가장 낮은 값을 무시한다
- 굴린 값의 반만큼 행동 (장비, Scabskin Leathers) · 턴마다 공짜로 육면체를 굴려 → 절반(내림)만큼 행동점을 얻는다. 1이 나오면 행동 하나를 날린다
- 높은 눈이면 강해지고 1이면 부서짐 (장비, Skull Crushers) · 주사위에서 5나 6이 나올 때마다 공격이 1 강해지고 → 1이 나오면 장비가 부서진다
- 서로 몰래 고른 숫자 경매 (행동, Spur Locked) · 모두 1에서 6 사이 수를 몰래 정해 공개하고 → 가장 높은 사람이 그만큼 생명을 잃고 그 이하 비용의 카드를 덱에서 찾는다

## 22. 덱 맨 위를 겨루거나 내기를 건다

검색어: 겨루기, 내기, 판돈, 추측, 거짓말

- 덱 맨 위로 겨룸 (열쇳말 Clash, Clash of Might·Clash of Heads·Big Hits, Big Applause·Boast) · 막을 때 서로 덱 맨 위를 공개해 센 쪽이 이겨 → 토큰을 얻거나 진 쪽의 해당 부위 방어구가 닳는다. 이긴 횟수로 방어력이 오르기도 한다
- 비기면 심판이 정함 (영웅, Brutus, Summa Rudis) · 겨루기에서 아무도 못 이길 상황이면 → 내가 승자를 고른다
- 맞히는지를 두고 내기 (열쇳말 Wager, Bet Big·Big Slick·Belly Buster·Bluff Catcher) · 공격하며 상대와 토큰이나 뽑기를 걸고 → 맞으면 내가, 막히면 상대가 상을 갖는다. 다 막게 하는 유인이 된다
- 진 내기를 뒤집음 (행동, Cheating Scoundrel) · 내기에서 지려 할 때 손패 한 장을 버리면 → 이긴 것으로 친다
- 막는 카드마다 겨룸 (공격, Pec Perfect·Reckless Stampede·Fix the Match) · 상대가 카드로 막을 때마다 덱 맨 위로 겨루어 → 이긴 쪽이 피해를 주거나 토큰을 얻는다. 공격하면서 덱 맨 위를 미리 정해 두기도 한다
- 졌어도 공개된 카드가 뒤집음 (공격, Overturn the Results·Rapturous Applause) · 겨루기에서 이 카드가 공개되면 → 지는 대신 이기고 야유를 받거나, 이겼을 때 환호를 받는다
- 이기면 원하는 카드를 덱 위로 (행동·영웅, Odds on Favorite·Rake Back·Olympia) · 칼 공격에 내기를 걸고 → 이긴 쪽이 덱에서 한 장을 골라 위에 두거나, 묘지의 장비를 다시 입는다
- 칼의 힘을 겨루며 닳는 망치 (무기, Miller's Grindstone) · 맞힐 때마다 겨루어 이기면 상대 덱을 갈고 → 지면 무기의 공격력이 1씩 깎인다
- 덱 위 카드 색으로 거짓말 맞히기 (방어, Truth or Trickery) · 막으면서 덱 맨 위를 보고 색을 말하면 상대가 참인지 맞히고 → 틀리면 손패 한 장을 버린다
- 건 만큼 세짐 (반응, Up the Ante·Money Where Ya Mouth Is) · 여러 내기를 한 공격에 겹쳐 걸고 → 건 횟수만큼 공격력이 오른다
- 두 번 겨뤄 다 이겨야 큰 상 (방어, Trounce·The Old Switcheroo) · 겨룬 카드를 덱 밑에 넣고 한 번 더 겨루어 둘 다 이기면 → 토큰 셋을 얻는다. 서로 상대의 덱 위를 공개하게 바꾸는 카드도 있다
- 덱 위 카드를 상대가 이기게 만들고 돈을 챙김 (영웅, Victor Goldmane, Match Fixer) · 상대가 다음 겨루기에 공개할 카드를 강하게 해 주고 → 상대가 이기면 내가 금을 얻는다
- 준 피해를 예고 (행동, Talk a Big Game·Even Bigger Than That!) · 수를 말해 두고 그 이상 피해를 주면 → 그 수만큼 토큰을 얻는다

## 23. 관중의 환호와 야유가 힘이 된다

검색어: 관중, 환호, 야유, 진영, 추가 턴

- 관중의 환호와 야유 (공격·오라, Comeback Kid·Big Bully·Cheers!·Booze!·Clench the Upper Hand) · 생명이 상대보다 적을 때 공격하면 환호를, 많을 때 공격하면 야유를 받아 → 그 턴의 카드가 켜진다. 뒤진 영웅과 앞선 악당이 서로 다른 조건으로 논다
- 야유를 받아야 즉시 쓰는 비겁한 수 (행동, Cheap Shot·Cheater's Charm) · 이번 턴 야유를 받았으면 → 상대 턴에도 쓸 수 있다
- 동점을 앞선 것으로 침 (장비, Line Crossers) · 생명이 같은 영웅에 대해서는 → 내가 더 많고 상대가 더 적은 것으로 계산한다
- 영웅이면 환호, 악당이면 야유 (행동, Prime the Crowd·Renounce Violence·Not So Mighty) · 한 카드가 진영에 따라 다른 반응을 부르거나 → 상대편 기세 토큰을 부수어 내 편 토큰으로 바꾼다
- 추가 턴 (공격, Standing Ovation) · 이번 턴 긴장 오라가 셋 이상 사라졌고 이 공격이 맞으면 → 턴을 한 번 더 한다
- 환호와 야유를 때리는 상대로 삼음 (공격, Turn the Crowd Grateful·Tear Down the Idols·Tame the Beastly Behavior) · 상대가 반대 진영의 영웅이면 → 공격이 강해지고 맞히면 관중 반응이나 손패 손실이 붙는다
- 한 카드에 토큰 둘이 맞물림 (공격·장비, Spew Obscenities·Tough Leather Boots·Strong Stomach for Adversity) · 정해진 기세 토큰 둘을 가지고 있으면 방어력이 2 오르거나 → 맞힐 때 그 두 토큰을 새로 얻는다

## 24. 영웅이 규칙을 바꾸거나 변신한다

검색어: 영웅, 변신, 고유 능력, 바꿔치기, 소환

- 턴마다 다른 거미로 변하는 암살자 (영웅, Arakni, Marionette·Arakni, Black Widow·Arakni, Trap-Door·Arakni, Tarantula) · 상대가 표식된 채 턴이 끝나면 무작위 형태로 변해 → 다음 턴 동안 손패를 버려 쓰는 그 형태만의 힘을 얻고 다시 돌아온다
- 상대에게 표식을 찍음 (공통 규칙·행동, Cut from the Same Cloth·Cindra·Arakni, Marionette) · 표식이 찍힌 영웅을 공격하면 → 공격력, 이어 행동, 토큰 같은 덤이 생긴다
- 묻은 카드를 버리고 덱 위를 묻음 (영웅, Azalea) · 턴마다 묻어 둔 카드를 덱 밑으로 보내면 덱 맨 위가 앞면으로 묻히고 → 화살이면 막기 어려운 성질을 얻는다
- 두 종류를 다 써야 켜짐 (장비·무기, Aether Ironweave·Bloodsheath Skeleta·Crown of Dichotomy) · 이번 턴 공격 카드와 공격이 아닌 행동 카드를 모두 썼으면 → 자원을 얻거나 둘 다 싸진다
- 손패가 넘칠 때 이득 (장비, Diamond Hands) · 턴이 끝날 때 손패가 네 장 이상이면 → 보석 토큰을 얻는다
- 재를 바쳐 용으로 바꿈 (행동, Invoke Azvolai·Invoke Dracona Optimai·Dromai) · 붉은 카드를 태워 만든 재 토큰을 → 저마다 능력이 다른 용 동료로 바꾼다. 재 아래 깔린 카드가 용에게 약점(센 카드에 막히면 사라짐)을 옮기기도 한다
- 천사가 될 형상 (즉시, Figment of War·Figment of Protection·Angelic Attendant) · 작은 효과를 내며 놓이고 → 다른 카드로 깨우면 천사가 된다
- 덱 맨 위를 상대 턴에 써 버리는 마법사 (영웅, Kano) · 자원 셋마다 덱 맨 위를 보고 공격이 아닌 카드면 추방해 → 이번 턴 즉시처럼 쓴다. 상대 턴에도 할 수 있어 언제 터질지 모른다
- 공격력을 주사위로 반이나 두 배 (영웅, Kayo, Berserker Runt) · 기본 공격력 6 이상 공격을 낼 때 육면체를 굴려 → 1~4면 절반, 5~6이면 두 배가 된다
- 모든 카드가 반쪽인 영웅 (영웅, Lyath Goldmane) · 내 카드의 기본 공격력과 방어력이 절반(올림)이 되는 대신 → 야유를 받을 때마다 토큰을 얻고 막는 카드를 키운다
- 손패의 0 비용 카드로 다음 연계를 찾음 (영웅, Katsu) · 턴의 첫 공격이 맞으면 비용 0 카드를 버려 → 덱에서 연계 공격을 찾아 바로 낸다
- 생명을 저울질해 돈을 버는 상인 (영웅, Kavdaen, Trader of Skins) · 가장 건강한 영웅에게서 생명 1을 받고 구리를 주고 → 가장 약한 영웅에게 1을 준다
- 빚을 다 갚고 되살아난 형태 (변신, Levia, Redeemed) · 추방 구역에 빚 카드가 열셋 이상이면 모두 뒤집어 → 빚이 사라진 다른 영웅으로 변한다
- 버리면 위협하는 영웅 (영웅, Rhinar·Massacre) · 공격력 6 이상 카드를 버릴 때마다 → 상대 손패를 하나 가둔다. 버리는 값이 곧 공격이 된다
- 덫이 터질 때마다 덤 피해 (영웅, Riptide) · 손에서 카드를 낼 때마다 다른 카드를 엎어 묻고 → 함정이 발동하면 피해 1을 더 준다
- 즉사와 자멸을 함께 건 암살 (공격, Regicide) · 왕족 영웅을 맞히면 → 상대가 그대로 진다. 연쇄가 끝날 때까지 못 끝내면 내가 진다
- 공격하는 카드를 도중에 바꿔치기 (영웅, Uzuri) · 잠행 공격이 막히는 도중 손패 한 장을 엎어 추방했다가 비용 2 이하 공격이면 → 지금 공격 중인 카드와 자리를 바꾼다. 상대는 싼 공격에도 방어를 아낄 수 없다
- 모두의 덱을 섞어 하나로 (영웅, Yorick, Weaver of Tales·Tales of Adventure) · 시작할 때 모든 영웅의 덱을 섞어 → 같은 덱과 묘지를 함께 쓴다
- 턴마다 상대 영웅으로 변함 (영웅, Shiyana, Diamond Gemini) · 내 행동 단계가 시작되면 고른 영웅의 복제가 되고 → 덱에 어느 영웅의 전용 카드든 넣을 수 있다
- 턴마다 장비를 갈아입음 (영웅, Taylor) · 턴 시작에 장비 하나를 추방하면 → 보관함에서 같은 부위의 다른 장비를 입는다
- 졌을 때 금으로 다시 겨룸 (영웅, Victor Goldmane) · 턴에 처음 겨루기에서 지면 금 하나를 부수고 공개 카드를 덱 밑에 넣어 → 다시 겨룬다
- 남 대신 맞아 주는 수호자 (영웅, Yoji, Royal Protector) · 자원 셋으로 다른 영웅이 받을 피해를 → 내가 1 줄여서 대신 받는다
- 상대가 뽑을수록 힘이 쌓임 (영웅, Valda Brightaxe) · 상대가 행동 단계에 카드를 뽑은 수만큼 토큰을 얻고 → 셋 이상으로 턴을 시작하면 으깨는 공격이 막기 어려워진다
- 치명타의 대상을 돌림 (영웅, Taipanis, Dracai of Judgement) · 다른 영웅이 죽을 피해의 대상이 되면 붉은 카드를 버려 → 새 대상을 고른다. 여럿이 겨루는 판의 심판 역할이다
- 남의 것을 부순 사람을 벌함 (영웅, Theryon, Magister of Justice) · 다른 영웅이 자기 것이 아닌 카드를 부수면 자원 둘로 → 그 영웅도 자기 것 하나를 부수게 한다
- 영웅과 무기와 장비를 합쳐 최종형 (행동, Singularity) · 영웅, 무기, 진화 부품 넷을 함께 변신시켜 → 하나의 거대한 존재가 되고 생명은 이어받는다

## 25. 여럿이 함께 할 때 살아나는 규칙이다

검색어: 다인, 호위, 거래, 선물, 공용

- 여러 명이 할 때 쓰는 사건 (사건, Code of Conduct: Kill or Be Killed·Arena Medic·Crowd Roars Fight!·Bloodied Helm) · 다인 놀이에서 펼쳐지는 사건이 → 누구든 공격하게 하거나, 마지막 일격에 추가 턴을 주거나, 다 쓰면 부서지는 장비를 나눠 준다
- 모두에게 주되 나도 받음 (공격, Coax a Commotion·Clear Conscience·Concoct Disorder) · 맞히면 고른 만큼 모든 영웅이 → 토큰, 카드, 회복을 똑같이 얻는다
- 호위와 외교 (열쇳말 Protect, Gesture of Goodwill·Brevant, Civic Protector·Hostile Encroachment) · 다른 영웅이 공격받을 때 대신 막아 주면 → 그 영웅이 토큰을 건네거나 내가 토큰을 얻는다
- 모두 거래에 참여하면 상인이 번다 (영웅, Genis Wotchuneed) · 다른 영웅들이 손패를 바꾸면 그만큼 은화를 얻고 → 아무도 안 하면 내가 한 장 뽑는다
- 누구나 손댈 수 있는 장소 (명소, Great Library of Solana·Deathmatch Arena) · 모두에게 적용되는 장소가 놓이고 → 노란 카드 둘을 버리면 누구든 부술 수 있다. 마지막 일격을 가한 사람에게 상금을 주는 장소도 있다
- 서로를 병들게 하는 공격 (공격, Mutually Assured Destruction·Languid Pace) · 한 고리에서 각자 첫 반응을 쓸 때마다 → 모두에게 병이 생기고 덱 위가 추방된다
- 상대가 써도 좋은 선물을 판다 (사건·무기, Let Me Buy You a Drink·Jinglewood, Smash Hit·Melody, Sing-along) · 다른 영웅이 토큰이나 카드를 얻게 하면 → 나는 구리를 얻거나 다음 턴까지 덜 아프게 맞는다
- 노래로 남에게 베풂 (행동, Song of Sweet Nectar·Song of the Wandering Mind·Song of Yesteryears) · 다른 영웅 모두에게 뽑기, 토큰, 회복을 주고 → 음유시인은 노래할 때마다 듣는 사람 수만큼 구리를 번다
- 서로 골라 준 사람에게 선물 (행동, Spirit of Christmas) · 각자 다른 영웅 하나를 고르면 → 골라진 영웅이 토큰을 얻는다
