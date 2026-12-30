# Magic: The Gathering — 비용과 마나 1

다른 게임의 사례를 찾아보기 위한 자료다. 이 게임(KCUPDH)의 규칙이 아니다.

**출처**
Card-Forge/forge GitHub 저장소의 카드 데이터(cardsfolder)에서 뽑은 카드 규칙 문장. 2026-12-27에 읽음. 문장은 새로 썼다.

**이 파일이 다루는 범위**
전체 카드 중 비용과 마나에 관한 규칙 문장 묶음의 첫 번째 부분이다. 13개 조각, 1,999줄을 모두 읽고 865개 항목으로 정리했다. 한 줄은 카드의 규칙 문장 하나이고, 숫자나 색만 다른 줄은 미리 합쳐져 있었다. 비용과 마나의 나머지는 cost-mana-2에 있다.

**넣은 기준**
카드 한 장이라도 규칙이나 조건이 있으면 넣었다. 수치는 기믹을 이해하는 데 필요할 때만 적었다. 카드 이름은 검색할 수 있게 영문 그대로 두고 빗금(/)으로 나눴다.

**빠진 것**
단순 능력치 강화, 조건 없는 드로우와 피해, 기본 마나 능력, 종족 이름만 다른 할인은 묶음마다 한 줄로 줄였다. 규칙을 다시 설명하는 괄호 문장은 뺐다. 카드의 다른 문장은 이 묶음에 없을 수 있어, 항목은 카드 전체가 아니라 읽은 문장만 설명한다. 이름만 적힌 키워드 능력의 뜻은 게임의 일반 규칙에 따라 풀어 썼다.

**읽는 법**
`이름 (종류, 카드 영문 이름) · 조건 → 효과`. 같은 기믹은 가장 관련 깊은 묶음에 한 번만 넣었다.

**기본 규칙**
각자 덱에서 카드를 뽑고 생명 20 안팎으로 시작해 상대 생명을 0으로 만들면 이긴다. 대지(땅)를 한 턴에 하나씩 놓고, 대지를 눕혀(탭) 마나를 얻어 카드 비용을 낸다. 탭한 카드는 다음 내 턴 시작에 일어난다. 마나는 다섯 색과 무색이 있고, 쓰지 않은 마나는 단계가 끝나면 사라진다. 카드의 비용은 "아무 마나 몇 개"와 "정해진 색 기호"로 이루어지며, 그 합계 숫자를 이 파일에서는 그냥 비용이라고 부른다. 할인받거나 공짜로 써도 이 숫자는 변하지 않는다. X가 든 비용은 쓰는 사람이 X를 정한다.

**용어**
- 주문: 손에서 쓰는 카드. 상대가 끼어들어 무효로 할 수 있다. 일회성 주문은 쓰고 나면 무덤(버린 카드 더미)으로 간다
- 생물, 마법물체, 마법진, 플레인즈워커: 전장에 남는 카드. 마법물체는 물건, 마법진은 지속 마법이나 다른 카드에 붙는 마법, 플레인즈워커는 충성도를 올리고 내리며 능력을 쓰는 동료다
- 능력: 전장의 카드가 비용을 내고 쓰는 효과. 마나 능력은 마나를 만드는 능력이다
- 추방: 게임에서 치워 두는 곳. 어떤 카드는 여기서도 쓸 수 있다
- 토큰: 카드가 아닌 말. 보물은 희생하면 마나 하나를 주는 토큰이고, 희생은 내 카드를 스스로 무덤에 보내는 것이다
- 카운터: 카드 위에 놓는 표식. 성장 카운터는 공격력과 방어력을 1씩 올린다
- 지휘관: 여러 명이 하는 방식에서 덱 밖에서 언제든 낼 수 있는 대표 생물
- 전설: 이름이 같은 것을 둘 가질 수 없는 특별한 카드

---

## 1. 플레이어의 행동 수나 종류를 제한한다

검색어: 행동 제한, 사용 금지, 봉인, 능력 금지, 이름 지정, 마나 능력만 허용

- 마나 능력만 허용 (카드, Damping Matrix / Sharkey, Tyrant of the Shire) · 있는 동안 → 정해진 카드들의 능력은 마나를 만드는 것 말고는 쓸 수 없다
- 이름을 불러 봉인 (카드, Pithing Needle) · 카드 이름을 정하면 → 그 이름의 능력은 마나 능력이 아니면 쓸 수 없다. 상대 덱을 알수록 정확하다
- 땅의 능력 지우기 (카드, Blood Sun) · 모든 대지는 → 마나 만드는 능력만 남기고 나머지 능력을 잃는다
- 전투 중에는 손대지 못한다 (카드, Hand to Hand / Yuriko, Blade of the Mighty) · 전투 동안 → 누구도 주문이나 마나 외의 능력을 쓸 수 없다. 공격 선언 전에 다 정해야 한다
- 능력 있는 땅은 한 번만 (카드, Tsabo's Web) · 마나 외의 능력을 가진 대지는 → 한 번 쓰면 다시 일어나지 않는다
- 땅 수보다 비싼 주문 금지 (카드, Lavinia, Azorius Renegade) · 상대는 자기 대지 수보다 비싼 생물 아닌 주문을 → 쓸 수 없다. 마나 가속과 할인이 무의미해진다
- 공격, 방어, 능력까지 묶기 (카드, Serra Bestiary / Katabatic Winds) · 대상 생물은 → 싸우지 못하고 탭해서 쓰는 능력도 못 쓴다
- 위협을 마나원으로 바꿔 무력화 (카드, Honest Work / Imprisoned in the Moon / Minimus Containment) · 상대 카드의 능력을 모두 지우고 → 마나만 내는 시민, 대지, 보물로 만든다. 제거하는 대신 상대에게 작은 마나를 준다
- 싸움과 능력을 함께 봉인 (카드, Faith's Fetters / Bound in Gold) · 붙은 카드는 → 공격, 방어, 마나 외의 능력을 쓸 수 없다
- 플레이어의 능력 봉인 (카드, Overwhelming Splendor) · 붙은 플레이어는 → 마나와 플레인즈워커의 능력 말고는 어떤 능력도 못 쓴다
- 이름 부른 땅을 평범하게 (카드, Alpine Moon) · 상대의 정해진 이름 대지는 → 종류와 능력을 잃고 아무 색 마나 하나만 낸다
- 비싼 주문과 X 주문 금지 (카드, Gaddock Teeg) · 비용 4 이상이거나 비용에 X가 든 생물 아닌 주문은 → 아무도 쓸 수 없다
- 숫자 하나를 금지 (카드, Sanctum Prelate) · 들어올 때 숫자를 정하면 → 그 비용의 생물 아닌 주문은 쓸 수 없다. 상대의 핵심 카드 비용을 맞힌다
- 생명을 비용으로 쓰지 못하게 (카드, Karn's Sylex) · 있는 동안 → 누구도 주문이나 마나 외 능력의 비용으로 생명을 낼 수 없다
- 한 턴 주문과 능력 침묵 (카드, Abeyance) · 이번 턴 대상 플레이어는 → 일회성 주문과 마나 외의 능력을 쓸 수 없다
- 힘만큼 싸지는 상대 턴 조종 (카드, The Dominion Bracelet) · 마나 15를 내면 상대의 다음 턴을 내가 조종하는데 → 끼운 생물의 공격력만큼 싸진다
- 상대 손에서 한 장 골라 대신 쓰게 하기 (카드, Word of Command) · 상대 손을 보고 한 장을 골라 → 그 순간 상대를 조종해 그 카드를 상대 마나로 쓰게 한다. 마나를 낭비시킬 수는 없게 제한이 있다

## 2. 비용을 올려 상대를 늦춘다

검색어: 세금, 할증, 비용 증가, 표적 비용, 상대 턴 할증

- 내 편을 노리면 비싸진다 (카드, Kopala, Warden of Waves) · 상대가 능력으로 내 특정 종족 생물을 지정하면 → 마나 2를 더 내야 한다
- 능력 사용세 (카드, Suppression Field) · 마나를 만드는 능력이 아닌 모든 능력은 → 마나 2를 더 내야 쓸 수 있다
- 능력값을 올리는 저주 (카드, Oppressive Rays / Gloom) · 붙은 생물이나 특정 색 카드의 능력은 → 마나 3을 더 내야 한다
- 검은 비용마다 늪을 바친다 (카드, Drought) · 능력 비용에 든 검은 마나 기호 하나마다 → 늪을 하나씩 희생해야 한다. 색을 많이 요구하는 효과일수록 비싸다
- 능력을 쓸 때마다 땅을 바친다 (카드, Brutal Suppression) · 특정 종족의 능력을 쓰려면 → 대지 하나를 추가로 희생해야 한다
- 이름을 불러 세금 매기기 (카드, Anointed Peacekeeper / Skyseer's Chariot) · 카드 이름 하나를 정해 두면 → 그 이름을 가진 카드의 능력은 마나 2가 더 든다
- 변신 비용 인상 (카드, Exiled Doomsayer) · 뒷면으로 놓은 카드를 뒤집는 비용이 → 모두 2씩 오른다
- 상대 주문 종류별 세금 (카드, Aura of Silence / Dovin, Hand of Control) · 상대가 정해진 종류의 주문을 쓰면 → 마나를 더 낸다
- 상대 턴에 쓰면 할증 (카드, Hurkyl's Final Meditation) · 내 턴이 아닐 때 쓰려면 → 마나 3을 더 낸다
- 대상으로 삼으면 비싸지는 주문 (카드, Kaervek's Torch) · 이 주문이 처리되기를 기다리는 동안 → 이것을 노리는 주문은 2 비싸다. 취소하기 어렵게 만든다
- 모든 주문 최저가 3 (카드, Trinisphere) · 비용이 3보다 싼 주문도 → 전부 3을 내야 한다. 싼 카드와 할인, 공짜 시전을 모두 막는다
- 한 장 더 뽑으면 그 턴 비싸진다 (카드, Academy Loremaster) · 각자 추가 드로우를 받을 수 있지만 → 받으면 그 턴 주문이 2씩 비싸다
- 내 카드도 비싸지는 단점 생물 (카드, Andradite Leech / Sapphire Leech) · 있는 동안 → 같은 색 내 주문에 그 색 마나 하나가 더 든다. 싸고 강한 대신 뒤를 늦춘다
- 모든 생물이 비싸진다 (카드, Feroz's Ban) · 있는 동안 → 누구의 생물 주문이든 2 더 비싸다
- 내 생물도 비싸지는 단점 (카드, Geist-Fueled Scarecrow) · 있는 동안 → 내 생물 주문이 1 더 비싸다
- 내 카드를 노리면 할증 (카드, Callaphe, Beloved of the Sea / Jubilant Skybonder) · 상대 주문이 내 생물이나 마법진을 대상으로 하면 → 1~2를 더 내야 한다
- 내 턴에는 상대가 비싸다 (카드, Tithe Taker / Defense Grid) · 자기 턴이 아닐 때 주문이나 능력을 쓰려면 → 1~3 더 내야 한다. 방해하기 어렵게 만든다
- 많이 가질수록 비싸진다 (카드, Hum of the Radix) · 마법물체 주문은 → 쓰는 사람이 이미 가진 마법물체마다 1 비싸다. 쌓는 쪽만 느려진다
- 한 턴에 여러 번 쓸수록 비싸다 (카드, Damping Sphere) · 그 턴 이미 쓴 주문 하나마다 → 다음 주문이 1 비싸다. 긴 콤보를 막는다
- 내 무덤 재사용은 싸게, 상대는 비싸게 (카드, Catalyst Stone) · 무덤에서 주문을 다시 쓰는 비용이 → 나는 2 싸고 상대는 2 비싸다
- 특정 색 조합에 세금 (카드, Irini Sengir) · 누구든 정해진 색의 마법진 주문을 쓰면 → 2를 더 낸다
- 플레인즈워커 능력에 세금 (카드, Eidolon of Obstruction) · 상대가 마나 없이 쓰던 플레인즈워커의 능력에 → 마나 1을 내게 한다
- 플레인즈워커 능력마다 충성도 +1 (카드, Carth the Lion) · 내 플레인즈워커가 능력을 쓸 때마다 → 충성도가 1 더 오른다. 이름은 추가 비용이지만 실제로는 이득이다
- 비생물이나 비도구 주문에 세금 (카드, Thorn of Amethyst / Lodestone Golem) · 모두의 정해진 종류 밖 주문이 → 1 더 비싸다. 자신은 그 종류로 덱을 짜서 피한다
- 비싼 주문에만 세금 (카드, Reidane, God of the Worthy) · 상대의 비용 4 이상 비생물 주문은 → 2 더 비싸다
- 한 종류의 주문 전체에 큰 세금 (카드, Squeeze / Chill / High Seas) · 모두의 정해진 종류나 색 주문이 → 1~3 비싸다. 그 색 상대만 괴롭다
- 이번 턴 뽑은 카드는 나는 싸게 상대는 비싸게 (카드, Captain Eberhart) · 그 턴에 뽑은 카드를 쓰면 → 나는 1 싸고 상대는 1 비싸다. 손에 쥔 카드와 새로 온 카드가 다르게 취급된다
- 검은 기호마다 늪 희생 (카드, Drought) · 주문 비용의 검은 마나 기호 하나마다 → 늪을 하나 희생해야 쓸 수 있다
- 이름을 정해 세금 (카드, Disruptor Flute / Curse of Silence) · 카드 이름 하나를 정하면 → 그 이름의 주문이 2~3 비싸다. 상대의 핵심 카드를 한두 턴 늦춘다
- 표적 수만큼 나는 할인, 상대는 할증 (카드, Hinata, Dawn-Crowned) · 주문이 지정한 대상 하나마다 → 내 주문은 1 싸고 상대 주문은 1 비싸다
- 손 아닌 곳에서 쓰면 세금 (카드, Aven Interrupter) · 상대가 무덤이나 추방 영역에서 쓰는 주문은 → 2 비싸다
- 노리기 싸다는 약점 (카드, Accursed Witch) · 상대가 이 생물을 지정하는 주문은 1 싸고 → 죽으면 상대에게 붙는 저주가 되어 이번에는 그 상대를 노리는 내 주문이 1 싸다
- 상대의 매 턴 첫 주문만 할증 (카드, Heartwood Storyteller Avatar) · 상대마다 매 턴 처음 쓰는 비생물 주문이 → 1 비싸다
- 특정 대상이면 비싸다 (카드, Dragon's Prey / Vanish into Eternity) · 용이나 생물을 대상으로 하면 → 2~3 비싸다. 쓸 수는 있지만 주 용도에서 벗어난다
- 건드리려면 비용 1 이상을 바쳐라 (카드, Ulamog's Dreadsire) · 상대가 이 생물을 노리면 비용이 1 이상인 카드를 희생해야 하고 → 못 하면 무효다. 땅이나 토큰으로는 낼 수 없다
- 손패 한 장을 비싸게 만들어 돌려준다 (카드, Lightstall Inquisitor) · 상대마다 손의 카드 하나를 추방하게 하고 → 계속 쓸 수는 있지만 1 비싸거나 땅이면 눕혀 나온다

## 3. 매 턴 값을 치르지 않으면 잃는다

검색어: 유지비, 유지 비용, 매 턴 지불, 희생, 벌칙

- 특정 색이면 매 턴 제값 (카드, Essence Leak) · 붙은 카드가 정해진 색이면 → 매 턴 그 카드의 비용을 다시 내야 하고 못 내면 희생한다
- 마나를 낸 만큼 피해를 막는다 (카드, Errant Minion / Power Leak) · 붙은 카드의 주인은 매 턴 피해 2를 받는데 → 마나를 원하는 만큼 내 그만큼 막는다. 매 턴 마나나 생명을 새게 한다
- 비용만큼 내지 않으면 희생 (카드, Soul Tithe) · 붙은 카드의 주인은 매 턴 → 그 카드의 비용만큼 마나를 내야 하고 아니면 희생한다. 비싼 카드일수록 유지가 힘들다
- 매 턴 둘을 눕혀 집세 내기 (카드, Rent Is Due) · 턴 끝에 생물이나 보물 둘을 탭하면 한 장 뽑고 → 못 내면 이 카드가 희생된다
- 비용을 내야 그물에서 풀린다 (카드, Merseine) · 붙은 생물의 주인이 그 생물 비용만큼 낼 때마다 → 그물 카운터가 하나씩 떨어진다. 비싼 생물일수록 풀기 어렵다
- 마나를 쓰면 땅을 잃는다 (카드, Desolation) · 이번 턴 대지에서 마나를 뽑은 플레이어는 → 턴 끝에 대지 하나를 희생한다
- 보물을 쥐고 있으면 다친다 (카드, Black Market Tycoon) · 매 턴 → 안 쓴 보물 하나마다 피해 2를 받는다. 모아 두지 못하게 한다

## 4. 비용을 계속 깎아 주는 카드가 있다

검색어: 할인, 비용 감소, 지속 효과, 첫 주문, 종족 할인, 능력 할인

- 능력 비용 할인, 하한 1 (카드, Zirda, the Dawnwaker / Heartstone / Biomancer's Familiar) · 내가 능력을 쓸 때 → 드는 마나가 줄지만 1 밑으로는 안 내려간다. 무한 반복을 막는 안전장치다
- 특정 물건의 능력만 할인 (카드, Sam, Loyal Attendant / Embalmer's Tools / Blossoming Tortoise) · 음식 토큰, 무덤 속 생물, 대지처럼 정해진 대상의 능력을 쓸 때 → 마나 1이 덜 든다
- 힘만큼 능력 할인 (카드, Agatha of the Vile Cauldron) · 내 생물의 능력을 쓸 때 → 이 카드의 공격력만큼 싸진다. 공격력을 올리는 카드가 할인 카드가 된다
- 이 생물에 장비 끼우기 할인 (카드, Bladegraft Aspirant) · 장비의 능력이 이 생물을 대상으로 하면 → 마나 1이 덜 든다
- 성장할수록 큰 할인 (카드, Herald of War) · 이 카드에 쌓인 성장 카운터 하나마다 → 정해진 종족 주문이 1씩 싸진다
- 종류별 할인 담당 (카드, Starnheim Aspirant / Type-03 Borg Vessel / Long-Forgotten Gohei) · 있는 동안 → 정해진 종족이나 종류의 주문이 1~2 싸진다
- 상대 턴에만 할인 (카드, Naiad of Hidden Coves) · 내 턴이 아닌 동안 → 내 주문이 1 싸진다
- 눕혀 있는 동안 할인 (카드, Centaur Omenreader) · 이 생물이 탭되어 있는 동안 → 내 생물 주문이 2 싸다. 먼저 공격하고 나서 카드를 내게 만든다
- 힘만큼 장비 할인 (카드, Golden-Tail Trainer) · 이 생물의 공격력만큼 → 마법진과 장비 주문이 싸진다
- 이 생물에 걸면 할인 (카드, Strong Back) · 붙은 생물을 대상으로 하는 마법진은 → 3 싸다. 한 생물에 몰아 붙이게 된다
- 지휘관을 낸 횟수만큼 할인 (카드, Henzie "Toolbox" Torre) · 이 게임에서 지휘관을 낸 횟수만큼 → 생물의 돌격 비용이 싸진다. 죽을수록 이득이 쌓인다
- 종족 수만큼 능력 할인 (카드, Dragonkin Berserker) · 공격한 턴에 쓰는 자랑 능력이 → 내 용 하나마다 1 싸다
- 재사용 비용 할인 (카드, Memory Crystal) · 주문을 쓰고 손으로 되돌리려고 얹는 비용이 → 2 싸진다
- 땅을 버려 쓰는 능력, 전설마다 할인 (카드, Boseiju, Who Endures / Otawara, Soaring City) · 대지를 손에서 버려 제거나 회수 효과를 내고 → 내 전설 생물 하나마다 1 싸다. 땅이 넘칠 때 주문으로 쓴다
- 색 마나만 깎는 할인 (카드, Edgewalker / Nekrataal Avatar) · 정해진 주문의 비용 중 → 색이 정해진 부분만 줄고 나머지는 그대로다
- 시전할 종족을 정하는 할인 (카드, Urza's Incubator / Herald's Horn) · 들어올 때 종족 하나를 정하면 → 그 종족 주문이 1~2 싸진다
- 때린 만큼 생물 할인 (카드, Rakdos, Lord of Riots) · 이번 턴 상대들이 잃은 생명 1마다 → 내 생물 주문이 1 싸진다. 공격을 먼저 하게 만든다
- 회복한 만큼 생물 할인 (카드, Ezzaroot Channeler) · 이번 턴 얻은 생명만큼 → 생물 주문이 싸진다
- 성장한 생물 수만큼 할인 (카드, Hamza, Guardian of Arashin) · 성장 카운터가 있는 내 생물마다 → 생물 주문이 1 싸진다
- 큰 생물만 할인 (카드, Goreclaw, Terror of Qal Sisma / Krosan Drover / It That Heralds the End) · 공격력 4 이상이나 비용 6 이상처럼 기준을 넘은 주문만 → 싸진다
- 이 생물의 종족과 같으면 할인 (카드, Mistform Warchief) · 이 카드와 생물 종류가 겹치는 주문이 → 1 싸진다. 이 카드의 종족을 바꾸면 할인 대상도 바뀐다
- 버리고 뽑기 능력 할인 (카드, Fluctuator) · 카드를 버리고 새로 뽑는 능력의 비용이 → 2 싸진다. 대부분 공짜가 된다
- 뒤집는 비용이 무덤만큼 싸진다 (카드, Fugitive Codebreaker) · 뒷면으로 낸 이 생물을 뒤집는 비용이 → 무덤의 일회성 주문 한 장마다 1 줄어든다
- 땅 종류가 다양할수록 할인 (카드, Leyline Binding / Jodah's Codex / Draco) · 내 대지에 있는 기본 땅 종류(최대 다섯) 하나마다 → 주문, 능력, 유지비가 1~2 싸진다
- 큰 생물 수만큼 내 턴 할인 (카드, Temur Battlecrier) · 내 턴에 공격력 4 이상 생물 하나마다 → 주문이 1 싸진다
- 내 턴에 쓰면 싼 대응 주문 (카드, Discontinuity) · 언제든 쓸 수 있는 주문이 → 내 턴에 쓰면 4 싸진다
- 방어력이 더 높으면 할인 (카드, Doran, Besieged by Time) · 방어력이 공격력보다 큰 생물 주문은 → 1 싸다
- 노린 생물 수만큼 할인 (카드, Battlefield Thaumaturge) · 주문이 지정한 생물 하나마다 → 1 싸다. 여럿을 노리는 주문이 강해진다
- 색이 맞는 만큼 할인 (카드, Seal of the Guildpact) · 정해 둔 색 중 주문이 가진 색마다 → 1 싸진다. 여러 색이 맞을수록 더 싸다
- 전장에 없어도 할인 (카드, The Ur-Dragon / The Ur-Sphinx) · 지휘관이 시작 구역에 대기 중이어도 → 같은 종족 주문이 1 싸다. 비싼 지휘관을 내지 않고도 이득을 본다
- 장비를 끼울 생물에 따라 할인 (카드, Belt of Giant Strength / Dragonfire Blade / Warrior's Blades) · 장비 비용이 → 끼울 생물의 공격력, 색 수, 카운터 수만큼 싸진다. 강한 생물에는 거의 공짜다
- 상황이 맞으면 장비가 싸다 (카드, Arm-Mounted Anchor / Plate Armor / Crown of Gondor) · 손패가 한 장 이하, 다른 장비가 많음, 군주 지위 같은 조건이면 → 끼우는 비용이 크게 준다
- 뒷면 카드 할인 (카드, Obscuring Aether) · 정체를 숨기고 뒷면으로 내는 생물이 → 1 싸진다
- 지휘관 비용만큼 재사용 할인 (카드, Visions of Ruin) · 무덤에서 한 번 더 쓰는 큰 비용이 → 내 지휘관 비용만큼 싸진다
- 미리 내기를 싸게, 상대 턴에도 (카드, Cosmos Charger) · 카드를 뒷면으로 미리 추방해 두는 비용이 1 싸지고 → 누구 턴에나 할 수 있다
- 불리하면 6 할인 (카드, Avatar of Might / Avatar of Fury / Avatar of Will / Avatar of Hope / Avatar of Woe) · 상대 생물이 넷 더 많거나, 땅이 일곱 이상, 손패가 없음, 내 생명 3 이하, 무덤에 생물 열 장이면 → 비싼 거대 생물이 6 싸다
- 후공이면 할인 (카드, Phantasmal Extraction) · 내가 먼저 시작한 쪽이 아니면 → 1 싸다. 후공의 불리함을 메운다
- 잃은 생명만큼 할인 (카드, Shadow of Mortality) · 시작 생명보다 줄어든 만큼 → 비용이 싸진다. 자해가 가속이 된다
- 쌓일수록 커지는 주문 할인 (카드, Mizzix of the Izmagnus / Mindsplice Apparatus / Font of Magic) · 경험 카운터, 기름 카운터, 지휘관을 낸 횟수만큼 → 일회성 주문이 싸진다
- 공격력만큼 주문 할인 (카드, Vadrik, Astral Archmage / Glamdring, Foe-hammer / The Scarlet Witch) · 이 생물이나 장비를 낀 생물의 공격력만큼 → 일회성 주문이 싸진다. 강화 카드가 마나 카드가 된다
- 추방해 둔 카드 수만큼 할인 (카드, The Kenriths' Royal Funeral) · 이 카드로 추방해 둔 카드 하나마다 → 전설 주문이 1 싸진다
- 모두가 싸거나 모두가 비싸다 (카드, Helm of Awakening / Sphere of Resistance) · 누구의 주문이든 → 전부 1 싸거나 1 비싸다. 여러 주문을 쏟는 덱만 크게 영향받는다
- 한 종족의 색 비용을 없앤다 (카드, Morophon, the Boundless / Bard Class) · 정한 종족이나 전설 주문은 → 색이 정해진 마나를 색마다 하나씩 덜 낸다. 여러 색 카드가 공짜가 되기도 한다
- 이 카드를 노리면 할인 (카드, Spellwild Ouphe / Elderwood Scion / Killian, Ink Duelist) · 이 생물이나 생물 하나를 대상으로 하는 주문이 → 2 싸다. Spellwild Ouphe는 상대에게도 싸다
- 남의 카드를 쓰면 할인 (카드, Gonti, Canny Acquisitor) · 내 것이 아닌 카드를 쓸 때 → 1 싸다
- 추방한 카드와 종류가 겹치면 할인 (카드, Cemetery Prowler / Semblance Anvil) · 추방해 둔 카드와 같은 종류인 주문은 → 겹친 종류마다 1, 또는 2 싸다. 무엇을 추방할지가 할인 품목을 정한다
- 무덤의 같은 이름마다 할인 (카드, Locket of Yesterdays) · 같은 이름 카드가 무덤에 있는 만큼 → 그 주문이 싸진다. 같은 카드를 여러 장 쓰게 한다
- 상대가 뽑은 만큼 할인 (카드, Heliod, the Radiant Dawn) · 이번 턴 상대들이 뽑은 카드마다 → 내 주문이 1 싸다. 모두에게 드로우를 주는 카드와 짝이 된다
- 손 아닌 곳에서 쓰면 할인 (카드, Bilbo, Thief in the Night / Doc Aurlock, Grizzled Genius / Patrician Geist) · 무덤이나 추방 영역에서 쓰는 주문이 → 1~2 싸다
- 비싼 주문은 싸고 막히지 않는다 (카드, Thryx, the Sudden Storm) · 비용 5 이상인 내 주문은 → 1 싸고 무효로 할 수 없다
- 이름이 다른 땅 수만큼 (카드, Cloak and Phaser / Warp Speed / Commander Spock) · 내 대지 중 서로 다른 이름 수만큼 → 주문이나 능력이 싸지거나 공짜 시전 상한이 오른다. 같은 땅만 까는 덱에는 약하다
- 매 턴 첫 주문만 할인 (카드, Melek, Reforged Researcher / Kadena, Slinking Sorcerer / Artificer Class / Radagast of Rhosgobel) · 매 턴 처음 쓰는 정해진 종류의 주문만 → 1~3 싸다. 상대 턴에도 하나씩 쓰면 이득이 는다
- 침수된 땅 수만큼 첫 주문 할인 (카드, Eluge, the Shoreless Sea / Zimone, Infinite Analyst) · 표식이 놓인 내 땅이나 이 생물의 카운터 수만큼 → 매 턴 첫 일회성 주문이나 X 주문이 싸진다
- 다음 하나만 싸게 (카드, Draconic Debut / Stonehide Ancient) · 다른 효과를 얻는 김에 → 다음에 쓰는 정해진 종족이나 종류 주문 하나가 싸진다. 한 턴 앞의 계획을 만든다
- 카운터를 지워 다음 주문 할인 (카드, Mutated Cultist) · 카드나 상대에게 놓인 카운터를 전부 없애고 → 없앤 수만큼 다음 주문이 싸진다. 해로운 카운터를 치우는 데도 쓴다

## 5. 조건을 맞추면 스스로 싸지는 카드

검색어: 조건부 할인, 자기 할인, 무덤 수, 공격 수, 대상 조건, 역전

- 이번 턴 상대가 잃거나 내가 얻은 생명만큼 (카드, Bloodsoaked Insight / Licia, Sanguine Tribune / Sproutback Trudge / Chandra's Incinerator) · 이번 턴의 피해나 회복 1마다 → 이 주문이 1 싸다. 순서를 뒤로 미루게 된다
- 무덤에 쌓인 만큼 (카드, Bedlam Reveler / Writhing Necromass / Ore-Scale Guardian) · 무덤에 있는 일회성 주문, 생물, 대지 같은 정해진 카드마다 → 1 싸다. 게임이 길어질수록 싼 거인이 된다
- 무덤의 종류나 비용이 다양한 만큼 (카드, Emrakul, the Promised End / Oskar, Rubbish Reclaimer / Eris, Roar of the Storm) · 무덤에 있는 카드 종류 수나 서로 다른 비용 수마다 → 1~2 싸다. 다양하게 버리게 된다
- 공격하는 생물 수만큼 (카드, Embercleave / Stone Idol Trap / Sentry Bot / Gnoll Hunting Party) · 내가 공격시킨, 또는 나를 공격하는 생물마다 → 1 싸다. 전투 도중에 써야 제값을 한다
- 전장의 생물 수만큼 (카드, Blasphemous Act / Wall Off) · 전장이나 상대의 생물마다 → 1 싸다. 판이 넘칠수록 싼 전체 제거다
- 이번 턴 죽거나 희생된 만큼 (카드, Blood for the Blood God! / The Balrog, Durin's Bane / Korvold, Gleeful Glutton) · 이번 턴 죽은 생물이나 희생된 카드 수, 또는 희생한 종류 수마다 → 1 싸다
- 이번 턴 뽑거나 버린 만큼 (카드, Inspired Fire / Hollow One / Gwaihir the Windlord) · 이번 턴 뽑은 카드마다 1, 버린 카드마다 2 싸거나 → 두 장 이상 뽑았으면 2 싸다
- 전장의 온갖 카운터 수만큼 (카드, Lumbering Megasloth / Cinderslash Ravager) · 플레이어와 카드에 놓인 모든 카운터, 또는 정해진 카운터가 있는 카드마다 → 1 싸다
- 덱에 남은 카드 수만큼 (카드, Ureni's Counsel) · 덱 안에 있는 용 카드마다 → 1 싸다. 초반일수록 싸고 뽑을수록 비싸진다
- 생물 종족 수나 직업 수만큼 (카드, Valiant Changeling / Journey to Oblivion) · 내 생물의 서로 다른 종족, 또는 네 직업이 모인 수마다 → 1 싸다. 최대치가 정해져 있기도 하다
- 상대 수나 때린 상대 수만큼 (카드, Avatar of Growth / Fast Forward / Gnoll War Band) · 상대가 많거나 이번 턴 여러 상대를 공격, 피해를 줬으면 → 한 명마다 1 싸다
- 상대가 쓴 주문 수만큼 (카드, Delightful Discovery / Ertai's Scorn / Even the Score / Into the Story) · 이번 턴 상대가 쓴 주문마다, 또는 상대가 네 장 이상 뽑았거나 무덤이 일곱 장 이상이면 → 싸진다. 상대가 달릴수록 따라간다
- 상대가 가진 것만큼 (카드, Cavern-Hoard Dragon / Obsidian Charmaw) · 상대의 마법물체 수나 특정 땅 수만큼 → 싸진다. 발전한 상대에게 강하다
- 이번 턴 쓴 에너지만큼 (카드, Blaster Hulk) · 이번 턴 내거나 잃은 에너지 카운터 하나마다 → 1 싸다
- 가장 센 생물만큼 (카드, Mitotic Ultimus / Ghalta the Immovable) · 내 생물 중 가장 높은 공격력이나 방어력만큼 → 싸진다. 큰 것이 더 큰 것을 부른다
- 전체 공격력이나 방어력 합만큼 (카드, Volcanic Salvo / The Pride of Hull Clade / The Lord of the Eagles) · 내 생물들의 수치 합만큼 → 싸진다. 비용 표시는 엄청나지만 실제로는 거의 공짜다
- 가진 것들의 비용 합만큼 (카드, Metalwork Colossus / Earthquake Dragon / Excalibur, Sword of Eden / Nyxborn Behemoth) · 내 정해진 종류 카드의 비용을 모두 더한 만큼 → 싸진다. 공짜로 놓은 비싼 카드도 다 센다
- 색 기호 수만큼 (카드, Marshmist Titan / Khalni Hydra) · 내 카드 비용에 든 특정 색 기호 수, 또는 그 색 생물마다 → 싸진다. 한 색으로 몰게 한다
- 노리는 대상에 따라 (카드, Banish from Edoras / Mystical Dispute / Savage Stomp / Bitter Downfall) · 탭된 생물, 공격 중인 생물, 특정 색이나 종족, 이번 턴 다친 생물을 대상으로 하면 → 1~3 싸다. 언제든 쓰되 때를 맞추면 싸다
- 내 것을 노리면 싸다 (카드, This Town Ain't Big Enough) · 대상에 내 카드가 들어 있으면 → 3 싸다. 손해를 섞으면 할인한다
- 큰 생물을 지킬 때만 거의 공짜 (카드, Not of This World) · 공격력 7 이상인 내 생물을 노리는 주문이나 능력을 대상으로 쓰면 → 7 싸다
- 정해진 동료가 있으면 (카드, Wizard's Lightning / Draconic Lore / Squash / Lookout's Dispersal) · 정해진 종족이나 물건을 하나라도 가지고 있으면 → 1~3 싸다. 그 종족 덱을 고르게 하는 작은 당근이다
- 서로 다른 둘이 있으면 (카드, Of One Mind / Geistlight Snare / Assassin's Ink) · 인간과 인간 아닌 생물, 혼령과 마법진처럼 → 두 조건을 갖춘 만큼 싸다
- 이번 턴 다른 주문을 썼으면 (카드, Stormwing Entity / Thrasta, Tempest's Roar / Focus the Mind / Gigastorm Titan) · 이번 턴 이미 주문을 썼으면 2~3, Thrasta는 누가 쓴 것이든 한 장마다 3 → 싸다
- 이번 턴 무슨 일이 있었으면 (카드, Bone Picker / Mortality Spear / Count Nefaria / Seize the Secrets) · 이번 턴 생물이 죽었거나 회복했거나 희생했거나 상대를 노리는 행동을 했으면 → 1~3 싸다
- 때를 맞추면 (카드, Closing Statement / Moonrager's Slash / Mental Modulation) · 내 턴, 내 턴 끝, 게임의 시간이 밤일 때 쓰면 → 1~2 싸다
- 불리할 때만 (카드, The End / Lashwhip Predator / Avenge / Heroic Return / Surgical Metamorph) · 내 생명이 5 이하, 상대 생물이 셋 이상, 지난 턴 공격받음, 지금 공격받는 중, 후공이면 → 1~2 싸다
- 상대가 위태로우면 (카드, Game Over) · 누군가의 생명이 시작의 절반 이하면 → 2 싸다. 끝내기용이다
- 손에 없어야 (카드, Forceful Cultivator / Saiba Syphoner / Mothrider Cavalry) · 손에 땅이나 일회성 주문, 다른 생물이 없으면 → 2 싸다. 손이 꼬였을 때 풀어 준다
- 무덤이 가득 차면 크게 (카드, Octavia, Living Thesis / Capricious Hellraiser) · 무덤에 주문 여덟 장이나 카드 아홉 장이 있으면 → 3~8 싸다. 문턱을 넘는 순간 한꺼번에 싸진다
- 전장이 복잡하면 (카드, Hour of Revelation / Orysa, Tide Choreographer) · 땅 아닌 카드가 전장에 열 장 이상, 또는 내 방어력 합이 10 이상이면 → 3 싸다

## 6. 조건을 맞추면 켜지거나 강해진다

검색어: 조건부 효과, 문턱, 순서, 직전 행동, 홀짝, 무덤 장수

- 내 메인 단계에 쓰면 덤 (카드, Emergency Powers) · 상대 턴에도 쓸 수 있는 카드를 굳이 내 메인 단계에 쓰면 → 비용 7 이하 카드 한 장을 손에서 바로 놓는다. 기습과 덤 중에 고른다
- 덱 맨 위가 땅일 때만 마나원 (카드, Mul Daya Channelers) · 덱 맨 위 카드가 대지인 동안 → 탭해서 마나 2를 낸다
- 성장해야 마나를 낸다 (카드, Orochi Merge-Keeper / Honored Hierarch) · 카운터나 장비가 붙었거나 공격에 성공해 명성을 얻은 뒤라야 → 마나를 만드는 능력이 켜진다
- 전장 카드 수의 홀짝 (카드, Chaos Moon) · 매 턴 전장의 카드 수를 세어 홀수면 빨간 생물과 산이 강해지고 → 짝수면 약해지고 산이 무색 마나만 낸다. 카드 한 장 차이로 뒤집힌다
- 비싼 생물을 공개해 변신 (카드, Runo Stromkirk) · 매 턴 덱 위를 보고 비용 6 이상 생물이면 공개해 → 이 카드가 다른 면으로 바뀐다
- 공격한 상대 수만큼 싸지거나 마나 (카드, Own the Day / The Beacon of Kahless) · 이번 턴 공격한 상대 한 명마다 → 주문이 1 싸지거나 마나 1을 더 얻는다. 여러 명을 건드리게 한다
- 상대가 독에 걸려 있으면 강화 (카드, Glistening Sphere / Distorted Curiosity / Ixhel, Scion of Atraxa / Wurmquake) · 상대에게 독 카운터가 셋 이상이면 → 마나 셋을 내거나, 비용이 줄거나, 상대 덱 위 카드를 쓸 수 있다
- 무덤 종류 넷이면 할인 (카드, Scour the Laboratory) · 무덤에 서로 다른 카드 종류가 넷 이상이면 → 2 싸진다
- 무덤이 차야 켜지는 마나 (카드, Abyssal Lotus) · 무덤에 여덟 장 이상 있을 때만 → 추방하며 같은 색 마나 셋을 얻는다
- 비용 다섯 종류면 버리지 않아도 된다 (카드, Tainted Indulgence) · 두 장 뽑고 한 장 버리는데 → 무덤의 비용이 다섯 종류 이상이면 버리지 않는다
- 턴 두 번째 주문 할인 (카드, Alisaie Leveilleur) · 매 턴 두 번째로 쓰는 주문이 → 2 싸다. 싼 것을 먼저 쓰게 된다
- 넘긴 카드마다 종류별 보상 (카드, Culmination of Studies) · 덱 위 X장을 추방해 땅은 보물, 파란 카드는 드로우, 빨간 카드는 피해로 바꾼다 → 덱 구성이 결과를 정한다
- 큰 생물이 있어야 켜지는 마나 (카드, Whisperer of the Wilds / Circle of Elders) · 공격력 4 이상 생물이 있거나 내 공격력 합이 8 이상일 때만 → 마나를 여럿 낸다
- 한 턴에 몇 번째인지에 따라 다른 보상 (카드, Omnath, Locus of Creation / Nissa, Resurgent Animist) · 대지가 이번 턴 첫째면 회복, 둘째면 마나 넷, 셋째면 피해처럼 → 순서마다 다른 보상을 준다. 한 턴에 몰아 놓게 된다
- 다섯 번 쌓이면 마나 (카드, Exploratory Mission) · 땅을 놓을 때마다 카운터를 얹고 덱 위 카드를 그 턴에 쓸 수 있게 하며 → 카운터가 다섯 이상이면 마나 둘도 준다
- 최고 속도에 도달해야 (카드, Racers' Scoreboard / Howlsquad Heavy / Samut, the Driving Force) · 상대를 매 턴 때려 속도를 끝까지 올리면 → 할인이나 많은 마나가 켜진다. Samut은 속도 수치만큼 할인한다
- 도구 셋이 있어야 (카드, Mox Opal / Stoic Rebuttal) · 마법물체가 셋 이상이면 → 마나를 내거나 주문이 1 싸진다
- 생물이 죽은 턴에 할인 (카드, Grim Reaper's Sprint) · 이번 턴 생물이 죽었으면 → 3 싸다
- 무덤에 정해진 종류 셋이면 할인 (카드, Gran-Gran) · 무덤에 같은 계열 카드가 셋 이상이면 → 비생물 주문이 1 싸다
- 이번 턴 공격했으면 (카드, Mardu Warshrieker / Siren Reaver / Admiral's Order / Alesha, Who Laughs at Fate) · 이번 턴 공격을 했으면 → 마나, 할인, 거의 공짜 시전, 싼 생물 부활을 받는다. 공격한 뒤 카드를 내게 만든다
- 네 종류가 나오면 하나 공짜 (카드, Portent of Calamity) · 덱 위 X장에서 종류마다 한 장씩 고르고 → 넷 이상 골랐으면 하나를 공짜로 쓰고 나머지는 손에 넣는다
- 내 것이 떠난 턴이면 (카드, Fatal Push / Hidden Herbalists / Renegade Rallier) · 이번 턴 내 카드가 전장을 떠났으면 → 제거 상한이 오르거나 마나, 부활을 얻는다. 일부러 하나 희생하고 쓴다
- 직업 넷이 모였으면 공짜 (카드, Coveted Prize) · 아무 카드나 찾고 네 직업 생물을 다 갖췄으면 → 손에서 비용 4 이하 주문을 공짜로 쓴다
- 상대가 싼 주문을 썼을 때만 (카드, Yuan-Ti Scaleshield) · 이번 턴 상대가 비용 3 이하 주문을 썼으면 → 생물 카드를 찾는다
- 무덤에 주문 둘이면 마나 셋 (카드, Dark Petition) · 무덤에 일회성 주문이 둘 이상이면 → 마나 셋을 얻는다. 비싼 주문의 값을 일부 돌려받는다
- 눕혀 두고 살아남으면 보상 (카드, Effie, Fast Learner / Savior of the Small) · 전투가 끝난 뒤에도 이 생물이 탭된 채 살아 있으면 → 성장, 카드 찾기, 싼 생물 회수를 얻는다
- 남이 비용을 도와주면 둘 다 드로우 (카드, Yume, Chronicler of Valor) · 매 턴 첫 주문의 비용을 다른 플레이어가 대신 내 줄 수 있고 → 도와줬으면 둘 다 카드를 뽑는다
- 무덤 비용 다섯 종류면 상대 턴에도 (카드, Graveyard Shift) · 무덤의 비용이 다섯 종류 이상이면 → 내 턴에만 쓰던 주문을 언제든 쓸 수 있다
- 무덤 일곱 장이면 강화 (카드, Cabal Ritual / Null Summoner / Shellfish Scholar) · 무덤이 일곱 장 이상이면 → 마나가 셋에서 다섯으로 늘거나 추방해 둔 카드를 쓸 수 있다
- 무언가 떠난 턴이면 (카드, Temporal Intervention / Roving Actuator) · 이번 턴 땅 아닌 카드가 전장을 떠났으면 → 2 싸지거나 무덤의 싼 주문을 복사해 공짜로 쓴다
- 땅 여섯이면 공짜 주문 셋 (계략 카드, Power Without Equal / No Secret Is Hidden from Me) · 카드를 뽑거나 덱 위를 공짜로 쓰고 → 내 대지가 여섯 이상이면 손에서 셋까지 공짜로 쓰거나 한 번 더 반복한다

## 7. 카드를 쓰려면 다른 것을 바친다

검색어: 추가 비용, 희생, 버리기, 무덤 추방, 탭, 되돌리기, 제물

- 내 생물에 약화 카운터 (카드, Bogslither's Embrace / Soul Immolation / Lethal Sting) · 내 생물에 -1/-1 카운터를 올리는 것을 → 주문의 비용으로 치른다. 어떤 카드는 마나로 대신할 수 있다
- 0~5 중 고르는 선언 비용 (카드, Liquid Fire) · 시전할 때 0에서 5 사이 숫자를 정해 → 그 숫자가 비용의 일부가 된다. 마나가 아니라 선택을 먼저 못 박게 한다
- 종류를 선언하는 비용 (카드, Caller of the Hunt) · 시전할 때 생물 종류 하나를 불러 → 이후 효과의 기준으로 삼는다
- 증거 모으기 (카드, Urgent Necropsy / Behind the Mask / Bite Down on Crime) · 비용 합이 기준 이상이 되도록 무덤 카드를 추방하면 → 시전할 수 있거나 추가 효과, 할인을 받는다. 무덤의 비싼 카드가 화폐가 된다
- 버리는 장수가 곧 위력 (카드, Insidious Dreams / Scorched Earth / Aether Tide) · 손패를 X장 버려 → X만큼의 효과를 낸다. 대지나 생물만 받는 것도 있다
- 무작위 버리기 비용 (카드, Devastating Dreams / Sonic Seizure) · 무엇이 버려질지 모른 채 손패를 버려야 → 쓸 수 있다. 손이 적을 때 쓰게 된다
- 한 장 버리기 비용 (카드, Big Score / Cathartic Reunion / Magmatic Insight) · 손패를 정해진 수나 종류로 버려야 → 쓸 수 있다
- 둘 중 싼 대가 고르기 (카드, Bitter Triumph / Final Payment / Dusk Mangler / Bone Shards) · 버리기, 생명, 희생 중에서 → 하나를 골라 치른다. 지금 남는 자원을 비용으로 쓴다
- 제물이 없으면 마나로 (카드, Bayou Groff / Annihilating Glare / Redirect Lightning) · 생물 희생이나 생명을 내거나 → 마나를 더 낸다. 늦은 턴에는 대가 없이 쓸 수 있다
- 무덤을 땔감으로 (카드, Harvest Pyre / Abhorrent Oculus / Skaab Ruinator) · 무덤의 카드를 정해진 수나 X장 추방해야 → 쓸 수 있다. 싸고 강하지만 초반에는 못 낸다
- 무덤 추방으로 스스로 할인 (카드, Gorex, the Tombshell) · 시전할 때 무덤의 생물을 원하는 만큼 추방해 → 한 장마다 마나 2가 줄어든다
- 무덤 세 장이나 음식 (카드, Feed the Cycle) · 무덤 세 장 추방 또는 음식 토큰 희생을 뜻하는 행동을 하거나 → 마나 하나를 더 낸다
- 추방된 상대 카드를 돌려준다 (카드, Processor Assault) · 추방된 상대 카드를 그 상대 무덤에 넣어야 → 쓸 수 있다. 먼저 상대 카드를 추방해 두어야 한다
- 내 것을 손으로 물리기 (카드, Familiar's Ruse / Deprive / Infernal Harvest) · 내 생물이나 대지를 손으로 되돌리는 것이 → 비용이다. 들어올 때 효과를 다시 쓰거나 한 턴 느려진다
- 생물 하나 희생이 비용 (카드, Blood for Bones / Natural Order / Improvised Club) · 정해진 종류의 내 카드를 희생해야 → 쓸 수 있다. 주문이 무효가 되면 제물도 날린다
- 조건 붙은 제물 (카드, Savage Order / Treacherous Greed / Ultimate Nullification) · 공격력 4 이상, 이번 턴 피해를 준 생물, 전설 생물처럼 → 자격이 있는 제물만 받는다
- 제물의 상태를 본다 (카드, Lethal Throwdown) · 그냥 생물도 되지만 강화된 생물을 바치면 → 추가 보상을 받는다
- 원하는 수만큼 희생 (카드, Vicious Betrayal / Immoral Bargain / Devastating Summons) · 생물이나 대지를 원하는 수만큼 바쳐 → 바친 수만큼 효과가 커진다
- 전부 바치기 (카드, Soulblast / Kaervek's Spite / Tectonic Split) · 내 생물 전부, 전장과 손패 전부, 대지의 절반을 바쳐야 → 쓸 수 있다. 끝낼 때만 쓰는 카드다
- 비용 X인 제물 (카드, Nahiri's Sacrifice) · 비용이 X인 카드를 희생해 → 그 X가 효과의 크기가 된다. 싸게 꺼낸 비싼 카드가 최고의 제물이다
- 생물을 눕혀 내는 비용 (카드, Swallow Whole / Burn at the Stake / Guardian of the Great Door) · 아직 쓰지 않은 생물, 도구, 대지를 정해진 수만큼 탭해야 → 쓸 수 있다. 공격과 방어를 포기한다
- 물 다루기 비용 (카드, Benevolent River Spirit / Ruinous Waterbending) · 추가 마나를 낼 때 → 마나 대신 내 생물이나 마법물체를 탭해서도 치를 수 있다
- 손패를 태워 할인 (카드, March of Burgeoning Life) · 시전할 때 같은 색 손패를 원하는 만큼 추방해 → 한 장마다 마나 2가 줄어든다. 카드 수를 속도로 바꾼다
- 희생으로 스스로 할인 (카드, Torgaar, Famine Incarnate / Rottenmouth Viper / Dargo, the Shipwrecker) · 시전할 때 내 카드를 원하는 만큼 희생해 → 하나마다 1~2 싸진다. Dargo는 그 턴에 미리 희생한 것까지 센다
- 생물을 눕혀 할인 (카드, Explosive Singularity) · 시전할 때 생물을 원하는 만큼 탭해 → 하나마다 1 싸진다
- 무덤 한 장을 치우며 마나나 피해 (카드, Klothys, God of Destiny) · 매 턴 무덤의 카드 하나를 추방해 땅이면 마나 하나를 얻고 → 아니면 회복하며 상대를 때린다
- 검은 기호 열다섯 개 모으기 (카드, Baron Helmut Zemo) · 무덤에서 검은 마나 기호 합이 15 이상이 되도록 카드를 추방하면 → 그중 셋까지 복사해 공짜로 쓴다. 숫자보다 기호가 많은 카드가 귀해진다
- 성장 카운터를 떼어 할인 (카드, Hierophant Bio-Titan) · 시전할 때 내 생물의 카운터를 원하는 만큼 떼면 → 하나마다 2 싸진다

## 8. 손이나 전장의 카드를 보여 주면 이득을 본다

검색어: 공개, 정보 비용, 종족 보여주기, 할증 면제

- 같은 종족을 보여주면 할증 면제 (카드, Silvergill Adept / Caustic Exhale / Daring Buccaneer) · 손이나 전장에 정해진 종족이 있음을 보이거나 → 아니면 마나를 더 낸다. 한 종족 덱에서만 제값이 된다
- 종족 하나를 맡겨 두기 (카드, Champion of the Weird / Champions of the Perfect) · 손이나 전장의 같은 종족 카드를 추방해야 → 낼 수 있다
- 보여주기만 하면 덤 (카드, Osseous Exhale / Hyperion's Atomic Vision / Celestial Reunion) · 선택으로 정해진 종족 카드를 보이면 → 추가 효과가 붙는다. 상대에게 손패 정보를 준다
- 손의 생물을 보여 위력 정하기 (카드, Induce Despair / Titan's Presence / Monstrous Emergence) · 손의 생물 카드를 공개하고 → 그 카드의 수치를 기준으로 효과를 낸다. 카드를 쓰지 않고 정보만 내준다

## 9. 더 내거나 다르게 내면 효과가 커진다

검색어: 선택 추가 비용, 강화 시전, 문턱 X, 대체 비용 보상, 복사

- 추가 비용을 냈으면 상황이 유리해진다 (카드, Ruinous Waterbending / Sandman's Quicksand) · 전체 약화 주문에 정해진 추가 비용이나 특별 비용을 치렀으면 → 죽은 생물마다 회복하거나, 약화가 상대 생물에게만 걸린다
- 마나를 얹은 만큼 큰 생물 (카드, Chorus of the Conclave) · 생물을 낼 때 마나를 원하는 만큼 더 내면 → 그 수만큼 성장 카운터를 달고 나온다
- 몇 번이고 더 내는 추가 비용 (카드, Taste of Paradise / Primitive Justice / Undergrowth) · 정해진 마나 묶음을 원하는 횟수만큼 더 내면 → 낸 횟수만큼 효과가 불어난다. 한 번만 받는 것도 있다
- 선택 희생으로 강화 (카드, Graven Archfiend / Voltage Surge / Devouring Rage) · 시전할 때 정해진 종류를 희생할지 고르고 → 바치면 효과가 커진다
- 희생한 수만큼 복사 (카드, Plumb the Forbidden) · 생물을 원하는 만큼 바치면 → 바친 수만큼 주문이 복사된다
- 추가 비용이면 비용 제한 해제 (카드, Too Evil to Stay Dead / Expel the Unworthy) · 그냥 쓰면 싼 생물만 고를 수 있고 → 추가 비용이나 협동을 치르면 아무 생물이나 고른다
- 추가 비용이면 둘 다 (카드, Pyrrhic Strike) · 두 효과 중 하나를 고르는 주문에 추가 비용을 냈으면 → 둘 다 받는다
- 특별한 비용으로 냈으면 추가 턴 (카드, Notorious Throng / The Last Ronin's Technique / From Under the Floorboards) · 공격 성공이나 버리기 때만 쓸 수 있는 다른 비용으로 냈으면 → 추가 턴, 공격 중 등장, X개 토큰처럼 결과가 커진다
- 더 내면 비용 상한이 오른다 (카드, Overload / Prohibit) · 싸게 쓰면 비용 2 이하만 → 추가 비용을 내면 4~5 이하까지 잡는다
- 추가 비용이면 손패 상한도 없앤다 (카드, Spirit Water Revival) · 추가 비용을 냈으면 두 장 대신 무덤을 덱에 섞고 일곱 장을 뽑으며 → 남은 게임 내내 손패 상한이 사라진다
- 제값을 또 내면 복사 (카드, Hatchery Sliver / Djinn Illuminatus) · 주문을 쓸 때 그 비용을 한 번 더 낼 때마다 → 주문이 하나씩 더 복사된다
- 무덤에서 쓰면 더 좋다 (카드, Ignite the Future) · 덱 위 세 장을 다음 턴까지 쓸 수 있게 하고 → 이 주문을 무덤에서 썼으면 그 카드들이 공짜다
- 추가 비용이면 더 많이 추방 (카드, Burning Curiosity / Monastery Raid / Crossover Collaboration) · 덱 위를 잠시 쓸 수 있게 꺼내는데 → 추가 비용이나 다른 비용을 치렀으면 장수가 늘거나 보물이 붙는다
- X가 5 이상이면 복제까지 (카드, Blue Sun's Twilight) · 비용 X 이하 생물을 빼앗고 → X를 5 이상 냈으면 그 복제도 얻는다
- 싸게 내면 상대에게 덤 (카드, Baleful Mastery / Ingenious Mastery / Devastating Mastery) · 원래보다 싼 다른 비용을 고르면 → 효과는 같은데 상대가 드로우, 보물, 카드 회수 같은 이득을 받는다. 급하면 빚을 진다
- 버린 카드 비용만큼 큰 몸 (카드, Dralnu's Pet) · 시전할 때 카드를 버리는 추가 비용을 냈으면 → 비행을 얻고 버린 카드의 비용만큼 커진다
- 이번 턴 다른 주문을 썼으면 덤 (카드, Crush of Tentacles) · 이번 턴 이미 주문을 쓴 뒤 쓸 수 있는 싼 비용으로 냈으면 → 모두를 손으로 돌리고 나만 8/8 생물을 얻는다
- X를 크게 내면 생물까지 (카드, Dance of the Manse / Finale of Devastation / Vision Quest) · X만큼 되살리거나 찾아 놓고 → X가 4, 6, 10 같은 문턱을 넘으면 생물화나 전체 강화가 더해진다
- 무덤에서 썼으면 한 번 더 (카드, Sevinne's Reclamation) · 비용 3 이하 카드를 되살리는 주문을 → 무덤에서 다시 쓰면 복사되어 둘을 되살린다
- 하나 희생했으면 찾은 카드를 바로 (카드, Beseech the Mirror / Back for Seconds) · 시전할 때 정해진 것을 희생했으면 → 찾거나 되찾은 비용 4 이하 카드를 손 대신 바로 쓰거나 놓는다
- 물린 생물 비용만큼 커져 나온다 (카드, Scarlet Spider, Ben Reilly) · 생물을 손으로 물리는 특별한 비용으로 내면 → 그 생물의 비용만큼 카운터를 달고 나온다
- 대상을 늘릴수록 비싸진다 (카드, Blinding Flare) · 첫 대상은 제값이고 → 하나 늘릴 때마다 정해진 마나를 더 낸다
- 크게 내면 제거에 부활까지 (카드, Black Sun's Twilight) · X만큼 생물을 약하게 하고 → X가 5 이상이면 비용 X 이하 생물도 되살린다
- 뒷문으로 내면 영구 추방 (카드, Turncoat Kunoichi) · 상대 생물을 이 생물이 있는 동안 가두는데 → 전투 중 특별한 비용으로 냈으면 영영 돌아오지 않는다
- X의 문턱마다 효과 추가 (카드, Kinetic Ooze) · 비용 X 이하 카드를 부수고 → X가 5 이상이면 드로우, 10 이상이면 카운터 두 배가 더해진다

## 10. 마나 대신 다른 방법으로 치르거나 다른 곳에서 쓴다

검색어: 대체 비용, 무덤 시전, 재사용, 손패 추방, 예약 시전

- 무덤의 주문을 제값에 다시 (카드, A-Lier, Disciple of the Drowned) · 내 턴 동안 무덤의 모든 일회성 주문을 → 원래 비용을 내고 한 번 더 쓸 수 있다
- 거인이 있으면 무덤에서 싸게 (카드, Glimpse the Cosmos) · 정해진 종족을 갖고 있으면 → 무덤에서 마나 1로 한 번 더 쓰고 추방한다
- 무덤 생물을 제값에 되살리기 (카드, Grixis) · 무덤의 특정 색 생물은 → 원래 비용을 내면 잠시 되살아난다
- 매 턴 무덤의 싼 카드 하나 (카드, Lurrus of the Dream-Den) · 내 턴마다 한 번 → 비용 2 이하 카드를 무덤에서 다시 낸다
- 내 턴에 무덤 전체가 두 번째 손패 (카드, Return the Past / Lier, Disciple of the Drowned / Past in Flames) · 무덤의 일회성 주문을 → 원래 비용을 내고 한 번씩 더 쓰고 추방한다
- 다른 카드 셋을 추방하며 무덤에서 시전 (카드, Underworld Breach / The Master of Keys) · 무덤의 카드를 제값에 더해 무덤 세 장을 추방하면 → 다시 쓸 수 있다. 무덤이 연료이자 손패다
- 카운터를 떼어 추방 카드 시전 (카드, Dawnhand Dissident) · 이 카드가 추방한 내 생물을 → 제값에 더해 내 생물들의 카운터 셋을 떼면 쓸 수 있다
- 무덤 생물마다 비용만큼 내고 상대 수만큼 복제 (카드, Sliver Gravemother / Wire Surgeons / Graywater's Fixer) · 무덤의 정해진 생물을 그 비용만큼 내고 추방하면 → 상대마다 하나씩 공격하는 복제가 한 턴 나온다
- 종족 전체가 버려질 때 시전 가능 (카드, Falkenrath Gorger) · 내 흡혈귀 카드가 버려지면 → 그 자리에서 제값을 내고 쓸 수 있다. 버리기 비용이 손해가 아니게 된다
- 희생물의 비용만큼 깎아 내기 (카드, Herigast, Erupting Nullkite) · 모든 생물 주문을 생물 하나를 희생하며 내면 → 희생한 것의 비용만큼 싸진다
- 비싼 생물을 돌격시키기 (카드, Henzie "Toolbox" Torre) · 비용 4 이상 생물을 제값의 돌격 비용으로 내면 → 바로 공격하고 턴 끝에 희생되며 카드를 준다
- 처음 뽑은 카드면 할인 시전 (카드, Aminatou, Veil Piercer) · 손의 마법진이 그 턴 처음 뽑은 카드일 때 → 비용을 4 깎아 바로 쓸 수 있다. 덱 위를 미리 맞추게 된다
- 때리면 무덤 주문 하나 되살림 (카드, Lost in Memories / Seifer Almasy) · 이 생물이 상대에게 전투 피해를 주면 → 무덤의 일회성 주문을 제값 또는 공짜로 다시 쓴다
- 치워 두지만 다시 낼 수 있다 (카드, Soul Partition / Release to the Wind) · 카드를 추방하고 주인이 다시 쓸 수 있게 하되 → 상대면 2 비싸거나, 누구든 공짜다. 내 카드를 구하는 데도 쓴다
- 손에 쥔 채 매 턴 쓰는 능력 (카드, Proclamation of Rebirth) · 카드를 쓰지 않고 마나를 내며 공개만 하면 → 비용 1 이하 생물을 매 턴 되살린다
- 버려진 턴에만 무덤에서 (카드, Norman Osborn) · 내 무덤의 카드는 → 그 턴에 버려진 것이면 제값을 내고 쓸 수 있다
- 버리고 뽑는 대신 공짜 시전 (카드, Unpredictable Cyclone) · 카드를 버려 한 장 뽑으려 하면 → 대신 덱에서 같은 종류의 카드가 나올 때까지 넘겨 공짜로 쓴다
- 상대 턴이면 손패로 지불 (카드, Force of Vigor) · 내 턴이 아닐 때 같은 색 손패 한 장을 추방하면 → 마나 없이 쓴다. 카드 두 장으로 급한 위협 하나를 막는다
- 내 턴이면 땅으로 지불 (카드, Mine Collapse) · 내 턴에는 산 하나를 희생해 → 마나 대신 치를 수 있다
- 상대에게 생명을 주고 공짜 (카드, Invigorate / Skyshroud Cutter) · 정해진 땅이 있으면 마나 대신 → 상대가 생명을 3~5 얻게 하고 쓴다. 빨리 이길 수 있으면 무의미한 대가다
- 정해진 땅이 있으면 다른 대가 (카드, Snuff Out / Orim's Cure / Mind Swords) · 정해진 땅이 있으면 마나 대신 → 생명 4, 생물 탭, 생물 희생으로 치른다. 마나가 없어 보여도 방해할 수 있다
- 땅이 없는 손을 보여 주면 공짜 (카드, Land Grant) · 손에 대지가 하나도 없으면 손을 공개하고 → 비용 없이 땅을 찾는다. 상대에게 모든 정보를 준다
- 모두의 무덤 주문을 한 번 더 (카드, Otaria) · 누구든 자기 무덤의 일회성 주문을 → 제값을 내고 다시 쓸 수 있다
- 매 턴 무덤에서 하나, 대가를 얹어 (카드, Kotis, Sibsig Champion / Exploration Broodship / Maestros Ascendancy) · 내 턴마다 한 번 무덤의 카드를 제값에 더해 → 무덤 세 장 추방, 대지 희생, 생물 희생 중 정해진 대가를 치르고 쓴다
- 무덤에서 다시 쓰고 나면 추방 (카드, Serra Paragon) · 매 턴 한 번 비용 3 이하 카드나 땅을 무덤에서 쓰고 → 그것이 다시 죽으면 추방되며 생명을 준다
- 같은 색 카드를 버리면 무엇이든 공짜 (카드, Dream Halls) · 누구든 주문과 색이 같은 손패 한 장을 버리면 → 마나 대신 치를 수 있다. 두 장으로 가장 비싼 카드를 낸다
- 무덤 생물 하나를 태워 되돌아온다 (카드, Helbrute) · 무덤의 다른 생물을 추방하고 제값을 내면 → 무덤에서 다시 나온다
- 덱 맨 위를 미리 결제 (카드, Fblthp, Lost on the Range) · 덱 맨 위 카드의 비용을 지금 내고 추방해 두면 → 나중 턴에 공짜로 쓴다. 손패를 쓰지 않는다

## 11. 특정 상황이면 거의 공짜로 쓰는 카드

검색어: 함정, 반응, 상황 조건, 공짜, 상대 행동

- 공격 상황이 맞으면 거의 공짜 (카드, Pitfall Trap / Arrow Volley Trap / Slingbow Trap / Lethargy Trap) · 공격한 생물이 딱 하나, 셋 이상, 넷 이상, 특정 색일 때 → 원래 비용 대신 마나 하나둘만 낸다. 상대는 공격 수를 신경 쓰게 된다
- 상대가 욕심내면 공짜 (카드, Mindbreak Trap / Archive Trap / Runeflare Trap / Lavaball Trap / Ravenous Trap) · 이번 턴 상대가 주문 셋, 덱 찾기, 세 장 드로우, 땅 둘, 무덤 세 장 같은 행동을 했으면 → 마나 없이 또는 아주 싸게 쓴다
- 당한 것을 되갚는 할인 (카드, Summoning Trap / Cobra Trap / Inferno Trap) · 이번 턴 내 생물 주문이 막혔거나 내 것이 파괴됐거나 두 생물에게 맞았으면 → 마나 0이나 하나로 쓴다
- 상대가 특정 행동을 했으면 싸다 (카드, Needlebite Trap / Permafrost Trap / Ricochet Trap / Whiplash Trap) · 이번 턴 상대가 회복했거나 특정 색 주문을 썼거나 생물을 냈으면 → 마나 하나로 쓴다
- 상대 땅 색이 맞으면 공짜 (카드, Massacre / Mogg Salvage / Saprazzan Legate) · 상대가 정해진 땅을, 내가 정해진 땅을 가지고 있으면 → 비용 없이 쓴다. 특정 색을 노린 저격이다
- 이 게임 첫 주문이면 공짜 (카드, Once Upon a Time) · 아직 아무 주문도 안 썼다면 → 비용 없이 쓴다. 첫 손에 있어야만 공짜다
- 지휘관이 있으면 공짜 (카드, Obscuring Haze) · 내 지휘관이 전장에 있으면 → 비용 없이 쓴다
- 같은 색을 먼저 썼으면 공짜 (카드, Patrician's Scorn) · 이번 턴 다른 흰색 주문을 썼으면 → 비용 없이 쓴다

## 12. 생명을 마나처럼 쓴다

검색어: 생명 지불, 자해, 체력 비용, 위험

- 생명 2로 색 마나 하나 대신 (카드, Defiler of Vigor) · 해당 색 카드를 낼 때 생명 2를 내면 → 그 색 마나 하나가 줄어든다
- 생명 X를 내고 X만큼 (카드, Bond of Agony) · 원하는 만큼 생명을 내고 → 그 수가 효과의 크기가 된다
- 마나 대신 비용만큼 생명 (카드, Valgavoth, Terror Eater / Xander's Pact) · 추방해 둔 카드를 → 마나 대신 비용만큼 생명을 내고 쓴다
- 생명 1을 얹어 무덤 주문 재사용 (카드, Festival of Embers) · 내 턴에 무덤의 주문을 → 제값과 생명 1을 내고 쓴다
- 상대 덱을 생명으로 산다 (카드, Inside Information) · 상대 덱 위 X장을 추방해 이번 턴 쓰되 → 마나 대신 비용만큼 생명을 낸다
- 색 마나 하나마다 생명 2 (카드, K'rrik, Son of Yawgmoth) · 비용에 검은 마나가 있을 때마다 → 마나 대신 생명 2로 낼 수 있다. 생명이 두 번째 지갑이 된다
- 공격하며 생명으로 도구 시전 (카드, Anrakyr the Traveller) · 공격할 때 손이나 무덤의 마법물체를 → 마나 대신 비용만큼 생명을 내고 쓴다
- 마나를 뽑으면 생명 1 (카드, Thran Portal / Forgotten Monument) · 대지에서 마나를 낼 수 있지만 → 마나를 뽑을 때마다 생명 1을 낸다
- 매 턴 하나는 생명으로 (카드, Cramped Vents / Demon of Fate's Design) · 내 턴마다 한 번 → 마나 대신 비용만큼 생명을 내고 쓴다
- 생명을 마나로 (카드, Treasonous Ogre / Kozilek's Translator / Lord of the Forsaken / Ronin, Shadow Stalker) · 생명 1~3을 내면 → 마나가 나온다. 횟수 제한이 없는 것은 한 턴에 생명을 통째로 태울 수 있다
- 노리려면 생명 3 (카드, Terror of the Peaks) · 상대가 이 생물을 주문으로 지정하려면 → 생명 3을 더 내야 한다
- 대상마다 생명 3 (카드, Phyrexian Purge) · 대상을 하나 늘릴 때마다 → 생명 3을 더 낸다. 마나는 그대로다
- 주문 비용만큼 생명을 내 큰 토큰 (카드, G'raha Tia, Scion Reborn) · 비생물 주문을 쓸 때 그 비용만큼 생명을 내면 → 그만큼 큰 토큰이 나온다. 매 턴 한 번이다
- 이번 턴 생명 전부가 마나 (카드, Channel) · 턴 끝까지 언제든 생명 1을 내면 → 마나 하나를 얻는다. 거대한 한 장에 모든 것을 건다
- 매 턴 생명 3을 잃고 보물 (장소 카드, Spectrox Mines) · 이 장소에 머무는 동안 매 턴 → 생명 3을 잃고 보물을 얻는다

## 13. 비용 없이 카드를 쓴다

검색어: 공짜 시전, 덱 위 시전, 매 턴 한 번, 연쇄

- 뒤집은 카드 중 값 맞는 것 공짜 (카드, Summons of Saruman) · X만큼 덱 위 카드를 무덤에 버리고 → 그중 비용 X 이하인 주문 하나를 공짜로 쓴다
- 모두에게 작은 생물 공짜 (카드, Aluren) · 있는 동안 누구나 → 비용 3 이하 생물을 공짜로, 상대 턴에도 낼 수 있다
- 턴 첫 장비는 공짜 (카드, Kíli the Resourceful) · 조건을 갖춘 동안 매 턴 처음 장비를 끼우는 비용이 → 0이 된다
- 손패가 많으면 버리기 드로우 공짜 (카드, New Perspectives) · 손패가 7장 이상인 동안 → 카드를 버리고 새로 뽑는 비용이 0이다. 한 장 버리고 한 장 뽑으니 손패 수가 유지되어 계속 돌릴 수 있다
- 힘 7을 만들면 숨긴 카드 공짜 (카드, Fight Rigging) · 매 턴 생물을 키우고, 공격력 7 이상이 있으면 → 숨겨 둔 카드를 공짜로 쓴다
- 동료 수로 정하는 공짜 상한 (카드, Gandalf, Party Guest) · 매 전투에 손의 주문 하나를 공짜로 쓰되 → 비용이 전설 마법사 수의 두 배 이하여야 한다
- 뽑기 대신 덱 위를 자동 시전 (카드, Omen Machine / Wild Evocation) · 매 턴 덱 맨 위나 손의 무작위 한 장이 → 땅이면 놓이고 주문이면 공짜로 반드시 시전된다. 쓰는 때를 고를 수 없다
- 무덤에서 무작위 복사 시전 (카드, Wondrous Crucible) · 매 턴 덱 위 두 장을 버린 뒤 → 무덤의 무작위 카드 한 장을 추방하고 복사본을 공짜로 쓴다
- 네 장 받고 하나 뺏기기 (카드, Kuroki, Thief of Talents) · 매 턴 상대가 카드 네 장을 뽑을지 고르고 → 뽑으면 내가 그 손에서 한 장을 공짜로 쓰고, 안 뽑으면 이 생물이 커진다
- 상대가 뺀 나머지를 공짜로 (카드, Plargg and Nassari) · 매 턴 각자 덱에서 주문이 나올 때까지 추방하고 상대가 하나를 막으면 → 나머지 중 둘까지 공짜로 쓴다
- 종족이 맞으면 덱 위 공짜 (카드, Descendants' Path / Galvanoth) · 매 턴 덱 위를 보고 내 생물과 종족이 같거나 정해진 종류면 → 공짜로 쓴다
- 무덤 스무 장이면 숨긴 카드 공짜 (카드, Cemetery Tampering) · 매 턴 덱 위 세 장을 버리고 무덤이 20장 이상이면 → 숨겨 둔 카드를 공짜로 쓴다
- 셋이 공격하면 손의 생물 난입 (카드, Paladin Elizabeth Taggerdy) · 셋 이상이 함께 공격하면 카드를 뽑고 → 공격력 이하 비용의 생물을 손에서 공격 상태로 놓는다
- 막지 않으면 내가 공짜 (카드, Brazen Bluff) · 상대 주문을 지정해 상대가 스스로 포기하지 않으면 → 나는 손에서 생물 아닌 주문을 공짜로 쓴다. 허세를 읽는 선택이다
- 제거당한 쪽이 공짜 주문 (카드, Transforming Flourish) · 상대 카드를 파괴하면 → 그 상대는 덱에서 처음 나온 주문을 공짜로 쓴다. 위험한 교환이다
- 내 것이 떠난 턴에 공짜 시전 (카드, Krang & Shredder) · 이번 턴 내 카드가 전장을 떠났으면 → 추방해 둔 카드 하나를 공짜로 쓴다
- 크게 쓰면 공짜 주문이 붙는다 (카드, West Coast Expansion) · X장 뽑는 주문에서 X가 5 이상이면 → 손의 정해진 종족 주문을 공짜로 쓴다
- 상대가 버리든지 내가 공짜로 쓰든지 (카드, Great Intelligence's Plan) · 상대가 카드 셋을 버리거나 → 내가 손의 주문을 공짜로 쓰게 하거나 고른다
- 상대마다 한 장씩 공짜로 (카드, Fevered Suspicion / Flotsam) · 상대마다 덱이나 무덤에서 주문을 한 장씩 → 공짜로 쓴다. 상대가 많을수록 커진다
- 산 수보다 싸면 공짜 (카드, Solstice Revelations) · 덱에서 처음 나온 주문이 내 산 수보다 싸면 → 공짜로 쓰고 아니면 손에 넣는다
- 종류마다 하나씩 공짜 (카드, Aminatou's Augury) · 덱 위 여덟 장을 추방해 땅 하나를 놓고 → 카드 종류마다 하나씩 공짜로 쓴다. 종류를 섞은 덱이 유리하다
- 상대가 나눈 두 더미 (카드, Brilliant Ultimatum) · 덱 위 다섯 장을 상대가 두 더미로 나누고 → 나는 한 더미를 골라 공짜로 쓴다
- 다음 큰 생물 하나를 공짜로 (카드, World War Hulk) · 이번 턴 다음에 쓰는 정해진 색 생물은 → 비용 없이 낸다
- X장을 보고 X 이하를 전부 놓기 (카드, Kamahl's Druidic Vow) · 덱 위 X장에서 땅과 비용 X 이하 전설 카드를 → 원하는 만큼 바로 놓는다
- 매 턴 하나는 공짜 (카드, One with the Multiverse / Vision, Spectral Synthezoid / Darksteel Monolith / Charred Foyer) · 매 턴 한 번 정해진 종류나 장소의 주문을 → 비용 없이 쓴다. 가장 비싼 것에 아껴 둔다
- 동료 수 이하면 공짜 (카드, Maralen, Fae Ascendant) · 이번 턴 이 카드로 추방한 주문을 → 비용이 내 특정 종족 수 이하면 턴에 하나 공짜로 쓴다
- 기다린 만큼 비싼 것도 공짜 (카드, As Foretold) · 매 턴 시간 카운터가 하나 늘고 → 매 턴마다(상대 턴도) 그 수 이하 비용의 주문 하나를 공짜로 쓴다
- 남의 카드는 공짜 (카드, Grenzo, Crooked Jailer) · 내 것이 아닌 비용 3 이하 주문을 → 매 턴 하나 공짜로 쓴다
- 셋 찾고 상대가 하나 뺀다 (카드, Emergent Ultimatum / Ecological Appreciation) · 이름이 다른 카드를 셋이나 넷 찾아 보이면 상대가 일부를 덱으로 돌리고 → 남은 것을 공짜로 쓰거나 놓는다. 무엇이 빠져도 이기는 조합을 고른다
- 공짜로 쏟고 다음 턴 땅이 잠긴다 (카드, Hazoret's Undying Fury) · 덱을 섞어 위 네 장 중 비용 5 이하 주문을 공짜로 쓰고 → 다음 턴 내 대지가 일어나지 않는다
- 섞고 맨 위를 공짜로 (카드, Creative Technique / Mind's Desire / Unexpected Results) · 덱을 섞어 맨 위나 처음 나온 주문을 → 공짜로 쓴다. 섞기 때문에 미리 맞출 수 없고, 땅이 나오면 주문이 돌아오는 것도 있다
- 부하 셋을 눕혀 공짜 주문이나 보물 (카드, Q, Your Illustrious Host / Prosperous Partnership) · 내 생물 셋을 탭하면 → 덱에서 처음 나온 주문을 공짜로 쓰거나 보물을 얻는다
- 모두 자기 턴 첫 주문은 공짜 (카드, Weftwalking) · 각 플레이어는 자기 턴에 처음 쓰는 주문을 → 비용 없이 쓸 수 있다. 가장 비싼 카드부터 낸다
- 매 턴 첫 예약은 공짜 (카드, Ranar the Ever-Watchful) · 카드를 뒷면으로 미리 추방해 두는 비용이 → 매 턴 처음 한 번은 0이다
- 때린 만큼 깊이 보고 공짜 (카드, Duelist's Flame) · 막힌 내 생물이 뚫고 상대를 때리면 → 피해만큼 덱 위를 보고 한 장을 공짜로 쓴다
- 무덤 주문 하나 공짜 (카드, Sins of the Past) · 이번 턴 무덤의 일회성 주문 하나를 → 비용 없이 쓰고 추방한다
- 공격한 수만큼 비싼 주문 공짜 (카드, Epistolary Librarian) · 공격할 때마다 → 비용이 공격 중인 생물 수 이하인 주문을 손에서 공짜로 쓴다
- 생물을 눕혀 돈 대신, 주문은 공짜 (카드, Yue, the Moon Spirit) · 생물이나 물건을 탭해서도 낼 수 있는 능력값 5를 치르면 → 손의 비생물 주문을 공짜로 쓴다
- 상대에게 공짜 카드를 주는 단점 (카드, Razor Demon) · 이 카드를 시전하면 → 상대가 정해진 목록에서 카드를 골라 공짜로 쓴다

## 14. 남의 카드를 가져와 쓴다

검색어: 훔치기, 상대 덱, 상대 무덤, 상대 손, 아무 색 마나

- 훔친 카드를 평생 쓰는 표식 (플레인즈워커, Valki, God of Lies) · 이 카드가 추방한 카드를 → 이후 계속 아무 색 마나로 쓸 수 있는 영구 표식을 얻는다
- 상대 무덤에서 무작위로 훔쳐 때린다 (카드, Kefka, Dancing Mad) · 매 턴 각 상대 무덤에서 무작위 한 장을 공짜로 쓰고 → 원래 주인은 그 비용만큼 생명을 잃는다
- 상대 덱을 한 장씩 가져온다 (카드, Mind Flayer, the Shadow / Brainstealer Dragon) · 매 턴 각 상대 덱의 위나 아래 한 장을 추방해 → 계속 아무 색 마나로 쓸 수 있다
- 상대 덱 위를 매 턴 빌린다 (카드, Stolen Strategy / Laughing Jasper Flint / The Ruinous Powers) · 매 턴 상대 덱 위를 추방해 → 그 턴 동안만 아무 색 마나로 쓸 수 있다. 어떤 카드는 쓰면 주인이 비용만큼 다친다
- 상대를 침묵시키고 덱을 빌려 쓴다 (카드, Xanathar, Guild Kingpin) · 내 턴마다 상대 하나를 정하면 → 그 턴 상대는 주문을 못 쓰고 나는 그 덱 맨 위를 계속 보며 쓸 수 있다
- 비용만큼 생명 내고 훔치기 (카드, Thought-String Analyst) · 매 턴 상대 덱 위 한 장을 가져오며 → 그 비용만큼 내가 생명을 잃고, 그 카드는 추방된 동안 계속 쓸 수 있다
- 왕관을 쓰면 훔친 것이 공짜 (카드, Court of Locthwain) · 매 턴 상대 덱 위를 가져와 쓰고 → 내가 군주 지위면 그중 한 장을 공짜로 쓴다. 지위를 지켜야 한다
- 아무 무덤의 주문 한 장 (카드, Quistis Trepe) · 들어올 때 아무 무덤의 일회성 주문을 → 아무 마나로 쓸 수 있고 쓴 뒤 추방된다
- 남의 카드만 쓸 수 있는 공동 더미 (카드, Ian Malcolm, Chaotician / Share the Spoils) · 추방된 카드 더미에서 각자 자기 턴에 한 장씩 → 아무 마나로 쓴다. Share the Spoils는 쓸 때마다 쓴 사람 덱 위로 다시 채운다
- 한 턴 동안 상대 무덤 전부를 빌린다 (카드, Mnemonic Betrayal / Shadow of the Enemy / Heartless Conscription) · 상대 무덤이나 전장의 생물을 모두 추방해 → 아무 마나로 쓴다. 기한이 한 턴인 것과 계속인 것이 있다
- 치운 카드를 내가 쓴다 (카드, Hurl Through Hell / Abstruse Appropriation) · 상대 카드를 추방하고 → 정해진 기한이나 추방된 동안 아무 색 마나로 내가 쓴다
- 뒤집어 보고 주문이면 공짜 (카드, Etrata, Deadly Fugitive) · 뒷면 생물을 마나 내고 뒤집되 → 뒤집을 수 없는 카드면 추방하고 공짜로 쓴다
- 상대의 예비 카드를 쓴다 (카드, Command the Chaff) · 상대가 경기 밖에 둔 예비 카드 더미를 보고 → 하나를 공짜로 쓴다
- 모두의 덱 위 한 장을 공짜로 (카드, Extract Power / Lidless Gaze) · 모든 플레이어의 덱 위 한 장씩을 가져와 → 추방된 동안 공짜로 쓰거나 기한 동안 아무 마나로 쓴다
- 상대가 하나 빼서 공짜로 쓴다 (카드, Allure of the Unknown) · 덱 위 여섯 장 중 상대가 하나를 골라 공짜로 쓸 수 있고 → 나는 나머지 다섯을 갖는다
- 상대 덱에서 골라 쓴다 (카드, Knowledge Exploitation / Hide) · 상대 덱을 뒤져 주문 하나를 공짜로 쓰거나 → 하나를 추방하고 비용만큼 회복한다
- 상대 덱의 생물을 한 턴 고용 (카드, Strago and Relm) · 상대 덱에서 처음 나온 주문이나 생물을 공짜로 쓰고 → 생물이면 바로 공격한 뒤 턴 끝에 희생된다
- 상대가 고른 X장 중 하나를 공짜로 (카드, Extract Brain) · 상대가 자기 손에서 X장을 골라 보여주면 → 그중 하나를 내가 공짜로 쓴다. X가 손패 수보다 크면 숨길 수 없다
- 상대 덱 위 X장에서 X 이하 공짜 (카드, Villainous Wealth / Stolen Goods / Talent of the Telepath) · 상대 덱 위를 X장 추방해 → 비용 X 이하 주문을 원하는 만큼 공짜로 쓴다. 한 장만 고르는 것도 있다
- 서로 덱 위를 나눠 갖기 (카드, Vulcan Mind-Meld) · 상대는 내 덱 위 한 장, 나는 상대 덱 위 두 장을 가져가 → 추방된 동안 아무 마나로 쓴다
- 상대 손에서 빼앗아 쓴다 (카드, Psychic Intrusion / Cruelclaw's Heist / Reversal of Fortune) · 상대 손이나 무덤에서 한 장을 가져와 → 아무 마나로 쓰거나 그 자리에서 복사해 공짜로 쓴다
- 상대 땅으로 마나 내기 (카드, Piracy) · 이번 턴 상대의 대지를 내가 탭해 → 주문에만 쓸 마나를 얻는다
- 죽은 생물의 힘만큼 주인 덱을 가져온다 (카드, Dead Man's Chest) · 붙은 생물이 죽으면 → 그 공격력만큼 주인의 덱 위를 추방해 내가 아무 마나로 쓴다
- 고블린 수만큼 손을 보고 뺏기 (카드, Taster of Wares) · 내 고블린 수만큼 상대가 손패를 보이면 하나를 추방하고 → 주문이면 이 생물이 있는 동안 내가 쓴다
- 때리면 상대 덱에서 한 장, 공격한 턴에만 (카드, Rahilda, Wanted Cutthroat / The Magic Bandit / Predators' Hour) · 상대를 때리면 덱의 카드 한 장을 추방하고 → 추방된 동안, 또는 늑대로 공격한 턴에만 아무 마나로 쓴다

## 15. 플레이어가 쌓고 쓰는 자원: 마나를 만드는 방법

검색어: 마나 생산, 가속, 카운터, 땅, 세어서 마나, 마나 저장, 배수

- 무언가를 센 만큼 마나 (카드, Songs of the Damned / Battle Hymn / Inner Fire / Brightstone Ritual) · 무덤의 생물, 내 생물, 손패처럼 정해진 것을 세어 → 그 수만큼 마나를 한 번에 얻는다
- 상대 것을 센 만큼 마나 (카드, Mana Geyser / Dragon's Desire) · 상대가 탭한 대지나 가진 마법물체 수만큼 → 내가 마나를 얻는다. 상대가 많이 쓴 직후가 기회다
- 상대 손패만큼 마나, 사라지지 않음 (카드, Rousing Refrain) · 상대 손패 수만큼 마나를 얻고 이 턴에는 단계가 바뀌어도 남으며 → 카드는 세 턴 뒤 다시 발동하도록 예약된다
- 공격 중 마나를 공격력으로 (카드, Dragonrage) · 공격 중인 생물 수만큼 마나를 얻고 → 그 생물들은 마나 1마다 공격력 1을 올리는 능력을 얻는다
- 같은 이름이 쌓일수록 커지는 마나 (카드, Rite of Flame) · 기본 마나에 더해 → 모든 무덤에 있는 같은 이름 카드 수만큼 더 얻는다
- 카드 한 장을 마나 묶음으로 (카드, Infernal Plunge / Manamorphose) · 쓰면 → 마나가 바로 들어온다. 한 턴을 앞당기거나 색을 바꾸는 용도다
- 종족 전체가 마나원 (카드, Basal Sliver / Gemhide Sliver) · 해당 종족 생물 모두가 → 탭하거나 자신을 희생해 마나를 내는 능력을 얻는다. 상대의 같은 종족도 받는다
- 모든 생물이나 땅이 마나원 (카드, Llanowar / Truga Jungle / Toxicrene) · 있는 동안 → 모두의 생물이나 대지가 아무 색 마나를 낸다. 일부는 대신 원래 능력을 지운다
- 내 도구가 전부 마나원 (카드, Ring of Unity / Galazeth Prismari) · 내 마법물체는 모두 → 탭해서 마나를 낼 수 있다
- 상대에게 카드 주고 도발 (카드, Red Death, Shipwrecker) · 상대 생물이 반드시 공격하게 만들면 → 그 상대는 카드 한 장, 나는 마나 하나를 얻는다
- 생물이나 땅에 붙여 마나원으로 (카드, Careful Cultivation / Nature's Embrace) · 붙인 대상이 무엇이냐에 따라 → 능력치와 마나 능력을 주거나 마나 능력만 준다
- 카드풀을 전부 덱에 넣으면 (카드, Worldknit) · 게임을 시작할 때 받은 카드를 한 장도 빼지 않고 덱에 넣었으면 → 내 모든 대지가 아무 색 마나를 낸다. 덱 압축을 포기한 대가다
- 땅 여섯이면 모든 색 (카드, The World Tree) · 내 대지가 여섯 이상이면 → 모든 대지가 아무 색 마나를 낸다
- 무덤에서 일하는 땅 (카드, Riftstone Portal) · 이 대지가 무덤에 있는 동안 → 내 모든 대지가 두 색 마나를 낼 수 있다
- 매 턴 마나 땅을 돕는 토큰 (카드, Preston Garvey, Minuteman) · 전투 시작마다 → 내 대지에 마나를 내는 정착지 토큰을 붙인다
- 상대 땅 색을 세어 마나 (카드, Carpet of Flowers) · 상대가 가진 섬 수만큼 → 매 턴 한 번 마나를 얻는다. 특정 색 상대에게만 강하다
- 상대가 잃은 생명만큼 마나 (카드, Neheb, the Eternal / Megatron, Tyrant) · 전투가 끝난 뒤 → 이번 턴 상대들이 잃은 생명 수만큼 마나를 얻는다. 먼저 때리고 나서 큰 카드를 낸다
- 모두가 키우고 모두가 마나를 받는다 (카드, Cheering Crowd) · 각 플레이어가 자기 턴에 이 생물에 카운터를 하나 얹으면 → 카운터 수만큼 마나를 받는다. 이득을 볼수록 주인의 생물이 커진다
- 모두에게 매 턴 공짜 마나 (카드, Shizuko, Caller of Autumn) · 누구든 자기 턴이 시작되면 → 마나 3을 얻고 그 턴 동안 사라지지 않는다
- 땅을 받는 대신 공격 금지 (카드, Zagorka, Mother of Sanctum) · 턴 끝마다 각자 마나 땅을 하나 받을 수 있는데 → 받은 상대는 다음 턴에 나를 공격할 수 없다
- 희생하면 마나가 되는 작은 생물 (카드, Spawnbed Protector) · 나온 1/1 토큰을 → 막는 데 쓰거나 희생해 마나 1로 바꾼다
- 공격 뒤에는 땅이 되는 생물 (카드, Hydro-Man, Fluid Felon) · 내 턴이 끝나면 일어나며 대지로 변해 → 다음 내 턴까지 마나를 낼 수 있고 생물이 아니라서 생물 제거를 피한다
- 매 턴 거저 들어오는 마나 (카드, Hulking Raptor / Foreboding Statue / Sanctum of Fruitful Harvest / Giant-Man, Gargantuan Genius) · 내 첫 메인 단계마다 → 정해진 양이나 특정 카드 수만큼 마나가 들어온다. 그 단계에 다 쓰지 못하면 사라지기 쉽다
- 붙은 카드의 비용이 매 턴 돌아온다 (카드, Elemental Resonance) · 내 메인 단계마다 → 붙은 카드의 비용과 똑같은 색과 양의 마나를 얻는다. 비싼 카드에 붙일수록 좋다
- 쌓인 카운터만큼 매 턴 마나 (카드, Black Market / Gardenize / Jadzia Dax, Living Legacy) · 충전 카운터나 성장 카운터를 모아 두면 → 매 턴 그 수만큼 마나를 얻는다
- 충전했다가 한 번에 털기 (카드, Ventifact Bottle / Coalition Relic) · 카운터를 미리 쌓아 두면 → 다음 메인 단계에 모두 떼며 그 수만큼 마나가 된다. 남는 마나를 다음 턴으로 옮기는 구조다
- 한 턴은 드로우, 한 턴은 마나 (카드, Bounty of the Luxa) · 카운터가 없으면 하나 놓고 카드를 뽑고 → 있으면 떼고 마나 3을 얻는다. 두 보상이 번갈아 온다
- 상대 땅 수만큼 마나 (카드, Orcish Squatters Avatar) · 매 턴 → 고른 상대의 대지 수만큼 마나를 얻는다
- 내 생물이 모두 마나원 (카드, Cryptolith Rite / Citanul Hierophants / Insidious Roots) · 내 생물이나 토큰이 → 탭해서 마나를 낸다. 머릿수가 곧 마나다
- 매 턴 커지는 마나, 원래는 벌칙 (카드, Braid of Fire) · 매 턴 쌓이는 유지 비용이 마나를 내는 것이 아니라 → 마나를 받는 것이다. 턴 시작에 들어오고 점점 늘어난다
- 부수고 마나 돌려받기 (카드, Deconstruct / Liturgy of Blood / Seismic Spike / Turn to Dust) · 대상을 파괴하면 → 마나가 바로 들어와 같은 턴에 다음 카드를 이어 쓴다
- 성장 카운터를 마나로 (카드, Haruspex) · 이 생물의 카운터를 X개 떼면 → 같은 색 마나 X를 얻는다. 커진 몸을 깎아 큰 카드를 낸다
- 손패를 마나로 태우기 (카드, Skirge Familiar / Overeager Apprentice / Path of the Pyromancer) · 카드를 버리면 → 장수만큼 마나가 들어온다. Path of the Pyromancer는 버린 것보다 한 장 더 뽑는다
- 손 전부를 버리고 마나 셋 (카드, Lion's Eye Diamond) · 손패를 모두 버리고 자신을 희생하면 → 마나 셋을 얻는다. 무덤이나 이미 쓴 카드에 쓸 데가 있어야 한다
- 땅 종류 수만큼 마나 (카드, Prismatic Geoscope) · 탭하면 → 내 땅 종류 수만큼 마나를 얻는다
- 카운터가 있어야 마나를 낸다 (카드, Rishkar, Peema Renegade / Jiang Yanggu, Wildcrafter) · 카운터가 놓인 내 생물은 → 탭해서 마나를 낼 수 있다
- 때린 피해만큼 마나 (카드, Mark of Sakiko) · 붙은 생물이 상대를 때리면 → 피해만큼 마나를 얻고 턴 끝까지 남는다
- 맞은 만큼 마나 (카드, Raphael, Ninja Destroyer) · 이 생물이 피해를 받을 때마다 → 받은 만큼 마나를 얻고 턴 끝까지 남는다
- 땅의 기능을 지우고 자해 마나 (카드, Lithoform Blight) · 붙은 대지는 원래 능력을 잃고 → 무색 마나 또는 생명 1을 낸 아무 색 마나만 낸다
- 마나를 받으면 다음 주문이 공짜 주문을 부른다 (카드, Bigger on the Inside) · 고른 플레이어에게 마나 둘을 주고 → 그 턴 다음 주문은 더 싼 주문 하나를 덱에서 공짜로 데려온다
- 게임에 한 번뿐인 마나 능력 (카드, Loot, the Pathfinder / Boom Scholar) · 카드마다 한 번만 쓸 수 있는 능력으로 → 마나 셋을 얻는다. 이런 능력 전체를 2 싸게 하는 카드도 있다
- 손패를 추방해 마나 둘씩 (카드, Cadaverous Bloom / Elvish Spirit Guide) · 손의 카드를 추방하면 → 마나가 들어온다. Elvish Spirit Guide는 전장에 나오지 않고 손에서 스스로 마나가 된다
- X 생물을 공짜로 놓되 땅 수만큼 (카드, The First Tyrannic War) · 손의 생물을 바로 놓는데 비용에 X가 있으면 → X가 0인 대신 내 대지 수만큼 카운터를 준다
- 턴마다 마나를 쏟고 다시 태어나는 소환수 (카드, Clive, Ifrit's Dominant / Terra, Magical Adept) · 변신한 동안 매 턴 많은 마나를 주고 → 마지막 장에 추방됐다가 원래 모습으로 돌아와 다시 시작한다
- 장 수가 오를수록 마나 증가 (카드, Summon: Esper Valigarmanda) · 매 턴 이야기 카운터 수만큼 마나를 주고 → 추방해 둔 주문을 그 마나로 쓸 수 있다
- 손에서 썼을 때만 마나 열 (카드, Apex of Power) · 이 주문을 손에서 썼으면 → 마나 열을 얻는다. 다른 곳에서 불러오면 받지 못한다
- 마나 생산 두 배, 세 배 (카드, Mana Reflection / Nyxbloom Ancient / Virtue of Strength) · 내 카드를 탭해 마나를 낼 때마다 → 두 배나 세 배로 나온다
- 사라질 마나를 저장 (카드, Omnath, Locus of the Void / Ozai, the Phoenix King) · 못 쓴 마나가 사라질 때 → 사라지지 않고 정해진 색이나 무색으로 바뀌어 남는다. 여러 턴 모아 터뜨린다
- 비싼 무색 카드를 묻어 두기 (카드, Ugin's Labyrinth) · 들어올 때 손의 비용 7 이상 무색 카드를 → 이 대지에 묶어 추방해 둘 수 있다. 초반에 못 쓰는 카드를 투자한다
- 모두가 마나를 모아 함께 나누기 (카드, Minds Aglow / Collective Voyage / Alliance of Arms / Shared Trauma) · 각 플레이어가 돌아가며 원하는 만큼 마나를 내고 → 모두가 낸 총합만큼 같은 효과를 받는다. 안 내고 얻어 가는 사람이 생긴다
- 모두가 돈을 대는 공격 (카드, Mana-Charged Dragon) · 공격하거나 막을 때 모두가 마나를 원하는 만큼 내고 → 총합만큼 공격력이 오른다. 맞지 않는 사람들이 보태 준다
- 땅을 놓을 때마다 마나 (카드, Lotus Cobra / Koth, the Geomancer / Tireless Provisioner) · 내 대지가 들어올 때마다 → 마나나 보물이 생긴다. 땅을 여러 장 놓는 카드가 폭발 버튼이 된다
- 내 땅이 두세 배로 낸다 (카드, Tectonic Split / Overlaid Terrain / Resonating Lute) · 내 모든 대지가 → 한 번에 같은 색 마나 둘이나 셋을 낸다. 대신 땅 절반을 희생하는 등 큰 대가가 붙기도 한다
- 같은 계열 땅 수만큼 마나 (카드, Urza's Workshop) · 도구가 셋 이상일 때 → 정해진 계열의 대지 수만큼 마나를 낸다
- 내 모든 카드가 마나원 (카드, A Realm Reborn / Esika, God of the Tree) · 내 다른 카드 전부 또는 전설 생물 전부가 → 탭해서 아무 색 마나를 낸다
- 플레인즈워커에게 마나 능력 추가 (카드, Way of the Pyromancer) · 내 플레인즈워커 모두가 → 충성도를 올리며 마나 하나를 내는 선택지를 갖는다
- 아무도 남은 마나를 잃지 않는다 (카드, Upwelling) · 턴이나 단계가 끝나도 → 모두의 쓰지 않은 마나가 계속 쌓인다
- 벽을 깎아 마나 (카드, Wall of Roots) · 매 턴 한 번 방어력을 1 깎으면 → 마나 하나가 나온다. 탭하지 않아 막기도 하지만 다섯 번쯤이면 죽는다
- 모든 생물에 마나 표식 (카드, Wrath of Sod) · 모든 생물에 카운터를 하나씩 놓아 → 마나와 관련된 표식을 단다. 이 자료에는 표식의 뜻이 적혀 있지 않다
- 카운터를 하나씩 떼어 마나 (카드, Workhorse / Crystalline Crawler / Pentad Prism / Rasputin Dreamweaver) · 미리 실린 카운터를 → 필요할 때 떼어 마나로 바꾼다. 여러 턴에 나눠 쓰거나 한 번에 쏟는다
- 약화 카운터를 떼며 마나 (카드, Morselhoarder) · 몸에 붙은 약화 카운터를 떼면 → 마나를 얻고 몸도 커진다
- 누구나 꺼내 쓰는 마나 통 (카드, Mana Cache) · 쌓인 충전 카운터를 → 각자 자기 턴에 떼어 마나로 쓴다. 다음 사람이 먼저 가져갈 수 있다
- 다섯 개를 떼면 마나 열 (카드, Ramos, Dragon Engine) · 성장 카운터 다섯을 떼면 → 다섯 색 마나를 둘씩 얻는다. 매 턴 한 번이다
- 셋이 모이면 마나 셋 (카드, Runaway Steam-Kin) · 쌓인 성장 카운터 셋을 떼면 → 마나 셋이 되고 다시 처음부터 쌓는다
- 여러 도구의 카운터를 모아 남에게 마나 (카드, Jetfire, Ingenious Scientist) · 내 마법물체들의 카운터를 원하는 만큼 떼어 → 고른 플레이어에게 마나를 주고 자신은 모습을 바꾼다. 마나는 마법물체 외 주문에는 못 쓴다
- 모두 손으로 돌리고 일곱 장만 남긴다 (카드, Worldpurge) · 전장의 모든 것이 손으로 돌아가고 → 각자 일곱 장만 남겨 덱에 섞으며 쌓인 마나도 잃는다
- 음식 셋을 다섯 색 마나로 (카드, The Food Court) · 음식 토큰 셋을 희생하면 → 다섯 색 마나를 하나씩 얻는다. 턴에 한 번이다
- 부하를 눕혀 마나 (카드, Heritage Druid / Urza, Lord High Artificer / Supportive Parents / Baylen, the Haymaker) · 정해진 종류의 내 카드를 하나에서 셋 탭하면 → 마나가 나온다. 갓 나온 생물도 쓸 수 있어 바로 되돌려받는다
- 생물의 비용만큼 마나 (카드, Energy Tap) · 내 생물 하나를 탭하면 → 그 비용만큼 마나를 얻는다. 큰 생물이 배터리가 된다
- 넘친 피해만큼 마나 (카드, The Last Agni Kai) · 생물끼리 싸워 죽이고 남은 피해만큼 → 마나를 얻는다
- 이번 턴 땅을 태운다 (카드, Rain of Filth) · 턴 끝까지 내 대지를 희생해 → 마나를 하나씩 더 낼 수 있다
- 이번 턴 특정 땅이 하나 더 (카드, High Tide / Bubbling Muck / Pyre Rhymer) · 턴 끝까지 정해진 기본 땅을 탭할 때마다 → 마나가 하나 더 나온다. 앞의 둘은 상대에게도 적용된다
- 마나가 이번 턴 안 사라진다 (카드, The Last Agni Kai) · 턴 끝까지 → 빨간 마나가 단계가 바뀌어도 남는다
- 들어오며 마나 다섯을 돌려준다 (카드, Iridescent Tiger) · 손에서 제대로 시전해 냈으면 → 다섯 색 마나를 하나씩 돌려받는다. 같은 턴에 다른 카드를 이어 낸다
- 머물수록 커지는 마나 (장소 카드, Kilnspire District) · 이 장소에 있는 동안 매 턴 카운터가 하나 늘고 → 그 수만큼 마나를 준다. 떠나는 결정을 어렵게 한다
- 한 바퀴 동안 모두의 땅이 하나 더 (계략 카드, A Display of My Dark Power) · 다음 내 턴까지 → 누구든 대지에서 마나를 뽑으면 하나를 더 얻는다
- 죽을 때 모두에게 마나를 걷는다 (카드, Liege of the Hollows) · 이 생물이 죽으면 각자 마나를 원하는 만큼 내고 → 낸 만큼 작은 생물을 얻는다
- 죽으면 땅에 붙어 마나원이 된다 (카드, Old-Growth Troll / Harold and Bob, First Numens / Princess Yue) · 생물일 때 죽으면 → 땅에 붙는 마법진이나 대지로 돌아와 마나를 여럿 낸다. 하나는 나중에 땅을 바쳐 다시 큰 생물이 되고, 하나는 방사능 피해가 따른다

## 16. 내 것을 태워 마나로 바꾼다

검색어: 희생, 제물, 마나 전환, 연료

- 생물을 태워 마나로 (카드, The Golden Throne) · 생물 하나를 희생하면 → 아무 색 조합으로 마나 3을 얻는다
- 희생물의 비용만큼 마나 (카드, Burnt Offering / Metamorphosis / Sacrifice) · 생물 하나를 희생해 → 그 생물의 비용만큼 마나를 얻는다. 죽을 생물을 다음 큰 카드의 연료로 바꾼다
- 부순 수만큼 마나나 보물 (카드, Culling Ritual / Blood Money) · 싼 것이나 모든 생물을 쓸고 → 파괴한 수만큼 마나나 보물을 받아 곧바로 새 판을 깐다
- 생물을 꽃처럼 태워 마나 셋 (카드, Lotus Ring) · 끼운 생물을 크게 만들다가 → 필요하면 희생해 같은 색 마나 셋을 얻는다
- 생물을 추방해 더 큰 생물로 (카드, Food Chain) · 내 생물을 추방하면 비용보다 하나 많은 마나가 나오되 → 생물에만 쓸 수 있다. 추방된 곳에서 다시 낼 수 있는 생물과 만나면 끝없이 돈다
- 정해진 것을 언제든 마나로 (카드, Skirk Prospector / Phyrexian Altar / Krark-Clan Ironworks / Utopia Mycon) · 생물, 특정 종족, 마법물체를 희생할 때마다 → 마나를 얻는다. 횟수 제한이 없어 죽음 보상과 맞물린다
- 땅을 태워 마나 (카드, Squandered Resources / Mana Seism) · 대지를 희생하면 → 그 대지가 내던 마나를 한 번 더 얻는다. 다음 턴을 팔아 이번 턴을 산다
- 스스로 희생하는 일회용 마나원 (카드, Blood Vassal / Wild Cantor) · 생물이나 물건이 자신을 희생해 → 마나 하나둘을 한 번 준다

## 17. 쓸 곳이 정해진 마나와 정해진 마나로만 내는 카드

검색어: 용도 제한, 전용 마나, 지불 제한

- 쓸 곳이 정해진 마나 (카드, Desolation of Smaug / Geosurge / Ambulatory Reactor) · 많은 마나를 한꺼번에 주지만 → 정해진 종류의 카드에만 쓸 수 있다
- 손 밖에서 쓰는 카드 전용 마나 (카드, Mm'menon, the Right Hand) · 내 마법물체들이 마나를 내되 → 손이 아닌 곳에서 시전하는 주문에만 쓸 수 있다
- 손에서는 못 쓰는 마나 (카드, Karolina Dean, Runaway) · 매 턴 다섯 색 마나를 받지만 → 손에 있는 주문에는 쓸 수 없다. 무덤이나 능력에 쓸 길이 필요하다
- 주문에는 못 쓰는 마나 (카드, Thran Turbine) · 매 턴 마나 2를 받지만 → 주문이 아닌 능력에만 쓸 수 있다
- 생물의 마나를 쓸 곳이 정해짐 (카드, Inga and Esika / Battery Bearer / Sorcerer Class) · 내 생물이 모두 마나를 내지만 → 생물 주문, 마법물체, 일회성 주문이나 직업 성장처럼 정해진 곳에만 쓴다
- 다른 능력이 있는 생물만 능력용 마나 (카드, Tazri, Stalwart Survivor) · 탭해서 쓰는 다른 능력을 가진 내 생물은 → 능력에만 쓸 수 있는 마나도 낸다
- 많이 주지만 주문에만 (카드, Leyline Immersion / Discreet Retreat) · 붙은 생물이나 땅이 마나를 여럿 내되 → 주문이나 특정 종족에만 쓸 수 있다
- 무덤을 색 있는 주문용 마나로 (카드, Titans' Nest) · 무덤 카드 하나를 추방할 때마다 마나 하나를 얻되 → 색이 있고 X가 없는 주문에만 쓴다. X 폭발을 막는 장치다
- 세 색 카드만을 위한 대폭발 (카드, Meeting of the Five) · 덱 위 열 장을 추방하고 마나 열을 얻되 → 정확히 세 색인 주문에만 쓸 수 있다
- 미리 내기 전용 마나 (카드, Niko Defies Destiny) · 받은 마나는 → 카드를 뒷면으로 예약하거나 그런 카드를 쓰는 데만 쓸 수 있다
- 정해진 마나로만 낼 수 있는 카드 (카드, Myr Superion / Imperiosaur / Consume Spirit) · 생물이 만든 마나, 기본 대지의 마나, 검은 마나처럼 → 정해진 출처나 색으로만 비용을 낸다. 싸고 강한 대신 준비를 요구한다
- 색마다 하나씩만 (카드, Emblazoned Golem) · X에 색 있는 마나만, 색마다 하나씩만 쓸 수 있어 → X가 최대 다섯이다
- X 비용 전용 마나 (카드, Nexos) · 기본 대지가 마나를 두 배로 내되 → 비용에 X가 든 곳에만 쓸 수 있다
- 능력에만 쓸 마나 넷 (카드, Boommobile) · 들어올 때 마나 넷을 얻되 → 능력을 쓰는 데만 쓸 수 있다

## 18. 어디서 나온 마나를 어떻게 썼는지 기억한다

검색어: 지불 이력, 낸 색, 낸 양, 마나 출처, 색 가짓수, 마나에 붙은 덤

- 한 색을 3개 이상 내면 덤 (카드, Slaying Fire / Vantress Paladin / Henge Walker) · 이 주문에 같은 색 마나를 셋 이상 썼으면 → 피해 증가, 카운터, 드로우 같은 추가 효과가 붙는다. 강제는 아니지만 한 색으로 몰게 만든다
- 색을 채우면 결과가 바뀐다 (카드, Once and Future) · 같은 색을 셋 이상 냈으면 → 카드를 손으로 바로 돌려받고, 이 카드는 추방된다
- 무색 셋으로 홀수 비용 되살리기 (카드, Desecrate Reality) · 무색 마나를 셋 이상 냈으면 → 무덤에서 비용이 홀수인 카드 한 장을 전장으로 되돌린다
- 색 기호 셋이면 보여주고 마나 (카드, Omnath, Locus of All) · 매 턴 덱 위 카드의 비용에 색 기호가 셋 이상이면 공개해 → 그 색들로 마나 3을 얻고 손에 넣는다
- 도구의 마나로 내면 대응 불가 (카드, Shadow the Hedgehog) · 마법물체에서 나온 마나를 섞어 주문을 쓰면 → 처리될 때까지 상대가 끼어들 수 없다
- 낸 마나의 색 가짓수만큼 (카드, Radiant Flames / Bring to Light / Prismatic Ending / Painful Truths) · 주문에 쓴 마나의 서로 다른 색 수가 → 피해, 드로우, 찾는 비용 상한 등 효과의 크기가 된다. 여러 색 마나를 갖추게 한다
- 큰돈 들인 주문을 쓰면 강해진다 (카드, Summitfest Closing Ceremony) · 마나 5 이상을 실제로 쓴 주문을 쓸 때마다 → 이 카드의 수치가 영구히 오른다
- 쓴 마나만큼 찾기 (카드, Ashaya's Enduring Bond) · 이 주문에 실제로 쓴 마나가 → 덱에서 찾아 공짜로 쓰는 카드의 비용 상한이 된다
- 보물의 마나로 내면 결과가 바뀐다 (카드, Pirate's Landing) · 이 주문에 보물에서 나온 마나를 썼으면 → 그냥 드로우 대신 정해진 종족을 찾아온다
- 도구에서 나온 마나만큼 성장 (카드, Coin of Mastery) · 생물을 낼 때 마법물체의 마나를 쓴 만큼 → 성장 카운터를 달고 나온다
- 보물의 마나로 내면 추가 강화 (카드, Price of Loyalty) · 보물에서 나온 마나를 썼으면 → 빌린 생물이 더 세진다
- 공짜로 내면 추방되는 생물 (카드, Primeval Spawn) · 시전하지 않았거나 마나를 한 푼도 안 냈으면 → 들어오지 못하고 추방된다. 편법 소환을 막는다
- 쓴 마나만큼 덱을 본다 (카드, Memory Deluge) · 이 주문에 실제로 낸 마나 수만큼 덱 위를 보고 → 둘을 갖는다.
- 실제로 5 이상 냈으면 더 큰 효과 (카드, Muse Seeker / Molten-Core Maestro / Colorstorm Stallion / Exhibition Tidecaller) · 일회성 주문을 쓸 때마다 작은 효과가 나고 → 그 주문에 마나를 5 이상 썼으면 효과가 커지거나 다른 보상이 붙는다. 할인받으면 오히려 손해다
- 보물로 낸 만큼 큰 생물 (카드, Kalain, Reclusive Painter) · 생물을 낼 때 보물에서 나온 마나를 쓴 만큼 → 카운터를 달고 나온다
- 4 이상 실제로 낸 비생물 주문에 보물 (카드, Prompto Argentum) · 생물 아닌 주문에 마나를 4 이상 썼으면 → 보물 하나를 돌려받는다
- 보물의 마나만큼 강하게 (카드, Spoils of the Hunt / Devour Intellect) · 이 주문에 보물의 마나를 쓴 만큼 공격력이 오르거나 → 버릴 카드를 상대 대신 내가 고른다
- 눈 마나를 쓴 만큼 되살리기 (카드, Blood on the Snow) · 주문의 마지막에 → 이 주문에 눈 대지에서 나온 마나를 쓴 수 이하 비용의 생물을 되살린다
- 어떤 색으로 냈는지에 따라 효과 (카드, Emptiness / Drowner of Truth / Induce Paranoia) · 여러 색으로 낼 수 있는 비용에 정해진 색을 썼으면 → 싼 생물 부활, 토큰, 상대 덱 버리기 같은 효과가 붙는다
- 낸 마나만큼 비싼 것을 되살린다 (카드, Astelli Reclaimer) · 이 생물에 실제로 쓴 마나 이하 비용의 카드를 → 무덤에서 전장으로 되돌린다. 비싸게 내는 선택지가 의미를 갖는다
- 낸 마나 수만큼 졸병 (카드, Prossh, Skyraider of Kher / Abby, Merciless Soldier) · 이 생물을 시전하면 → 쓴 마나 수만큼 작은 토큰이 나온다. 지휘관 재시전으로 비싸질수록 더 많이 나온다
- 쓴 곳에 따라 덤을 주는 마나 (플레인즈워커, The Unluckiest Planeswalker) · 여기서 나온 마나로 정해진 종류(마법진)의 주문을 쓰면 → 1/1 생물 토큰도 나온다
- 이 마나로 낸 생물은 더 크다 (카드, Biophagus) · 여기서 나온 마나를 생물에 쓰면 → 그 생물이 성장 카운터를 하나 더 달고 나온다
- 다음 생물에 덤을 예약하는 마나 (카드, Yuna, Grand Summoner) · 마나를 하나 내고 → 이번 턴 다음에 쓰는 생물이 성장 카운터 둘을 달고 나온다
- 다음 X 주문을 복사하는 마나 (카드, Magus Lucea Kane) · 마나 둘을 내고 → 이번 턴 다음에 쓰는 X가 든 주문이나 능력을 복사한다
- 보물로 낸 첫 주문이 공짜 주문을 부른다 (카드, Rain of Riches) · 매 턴 보물의 마나를 섞어 처음 쓴 주문은 → 더 싼 주문 하나를 덱에서 공짜로 데려온다

## 19. 마나의 색을 바꾸거나 남은 마나를 건드린다

검색어: 색 변환, 색 통일, 마나 빼앗기, 남은 마나, 마나 화상

- 매 턴 색 하나로 통일 (카드, Hall of Gemstone) · 차례인 플레이어가 색을 부르면 → 그 턴 모든 대지는 그 색 마나만 낸다
- 내 땅은 어떤 색이든 (카드, Mirri) · 내 기본 대지에서 마나를 뽑으면 → 원래 색 대신 원하는 색이 나온다
- 모든 땅이 한 색이나 무색만 (카드, Contamination / Infernal Darkness / Ritual of Subdual) · 있는 동안 → 대지에서 나오는 마나가 정해진 색으로 바뀐다. 그 색을 안 쓰는 상대는 카드를 못 쓴다
- 많이 내는 땅만 약화 (카드, Damping Sphere) · 대지 하나가 마나를 둘 이상 내면 → 무색 하나만 나온다
- 땅의 색을 서로 뒤바꾼다 (카드, Naked Singularity / Reality Twist) · 땅 종류마다 → 원래와 다른 정해진 색을 낸다. 준비한 쪽만 제대로 쓴다
- 색 구분을 없앤다 (카드, Mycosynth Lattice / Sharkey, Tyrant of the Shire) · 어떤 마나든 → 아무 색처럼 낼 수 있다. 모두에게 적용되는 것과 자신의 능력에만 되는 것이 있다
- 색을 모두 흰색으로 바꾸고 아무 색으로 (카드, False Dawn) · 이번 턴 내 색 마나가 모두 흰색이 되고 → 흰색을 아무 색으로 쓸 수 있다
- 특수 땅은 무색만 (카드, Pale Moon) · 이번 턴 기본이 아닌 대지는 → 무색 마나만 낸다. 여러 색 덱의 한 턴을 묶는다
- 못 쓴 마나가 상처가 된다 (카드, Yurlok of Scorch Thrash) · 플레이어가 쓰지 않은 마나를 잃으면 → 잃은 만큼 생명점도 잃는다. 필요한 만큼만 마나를 뽑게 된다
- 상대 땅을 눕히고 마나를 비운다 (카드, Mana Short) · 대상 플레이어의 대지를 모두 탭하고 → 남은 마나도 없앤다. 그 턴을 통째로 막는다
- 상대 마나를 빼앗아 내 것으로 (카드, Drain Power) · 상대가 대지에서 마나를 전부 뽑게 한 뒤 → 그 마나를 내가 가져온다

## 20. 비용에 찍힌 색 기호를 센다

검색어: 색 기호, 한 색 집중, 기호 수

- 비용의 색 기호를 센다 (카드, Primalcrux / Springjack Shepherd / Outrage Shaman / Light from Within) · 내 카드들의 비용에 찍힌 특정 색 기호 수만큼 → 크기, 토큰 수, 피해가 정해진다. 같은 5 비용이라도 한 색을 많이 요구하는 카드가 유리하다
- 손, 무덤, 덱의 색 기호를 센다 (카드, Phosphorescent Feast / Umbra Stalker / Sanity Grinding) · 공개한 손패나 무덤, 덱 위 열 장의 색 기호 수만큼 → 회복, 크기, 상대 덱 버리기가 커진다

## 21. 보물과 다른 일회용 자원 토큰

검색어: 보물, 토큰, 저장, 현상금, 선물, 소모품, 모아서 교환

- 공격 성공이 보물 (카드, Great Train Heist) · 이번 턴 내 생물이 지정한 상대에게 전투 피해를 줄 때마다 → 일회용 마나인 보물 토큰을 얻는다
- 토큰이 모든 도구를 겸한다 (카드, Phyrexian Adapter) · 특정 토큰들이 → 음식, 피, 단서, 보물 등 여러 소모품의 종류와 능력을 한꺼번에 갖는다
- 턴의 두 번까지만 보물 (카드, Rose Room Treasurer) · 다른 생물이 들어올 때 이번 턴 첫째, 둘째면 보물을 만들고 → 세 번째부터는 마나를 내고 그만큼 피해를 줄 수 있다. 같은 조건의 보상이 자원에서 사용처로 바뀐다
- 현상금 카운터 떼기 (카드, Mari, the Killing Quill) · 상대의 추방된 카드에 놓인 표식을 공격 성공 때 하나 떼면 → 카드 한 장과 보물 둘을 얻는다
- 조건을 채운 턴에 보물 (카드, Alicia Masters, Skilled Sculptor / Relic Retriever / Enterprising Scallywag / Safana, Calimport Cutthroat) · 이번 턴에 비생물 주문을 썼거나 무덤에서 카드가 나갔거나 하는 조건을 채우면 → 정해진 때에 보물 하나를 받는다
- 가만히 있어도 보물 (카드, Trove of Temptation / Quark, Humble Proprietor / Luke Cage, Hero for Hire) · 매 턴 정해진 때마다 → 보물 하나가 생긴다
- 보물이 병사가 된다 (카드, Vihaan, Goldwaker) · 전투마다 원하면 → 내 보물 토큰들이 턴 끝까지 3/3 생물이 된다. 쓸지 싸울지 고른다
- 상대가 앞서가면 몫을 받는다 (카드, Smuggler's Share) · 이번 턴 카드를 두 장 이상 뽑은 상대, 땅을 둘 이상 놓은 상대마다 → 나는 카드와 보물을 받는다
- 두 종류를 다 쓰면 토큰 세 가지 (카드, Fae Offering) · 한 턴에 생물 주문과 비생물 주문을 모두 쓰면 → 단서, 음식, 보물을 하나씩 얻는다
- 못 쓴 카드는 마나 생물로 (카드, Glimpse the Impossible) · 임시로 추방한 카드 중 턴 끝까지 안 쓴 것은 → 무덤으로 가고 그 수만큼 희생하면 마나를 주는 생물이 된다
- 세 사람에게 나눠 주는 선물 (카드, Gluntch, the Bestower) · 매 턴 서로 다른 세 사람을 골라 → 한 명은 카운터, 한 명은 카드, 한 명은 보물 둘을 준다
- 죽은 생물 수만큼 보물 (카드, Mahadi, Emporium Master / Gadrak, the Crown-Scourge) · 턴 끝에 → 이번 턴 죽은 생물마다 보물 하나를 얻는다
- 눕혀 둔 부하 수만큼 보물 (카드, Edward Kenway) · 턴 끝에 → 탭된 특정 종족과 탈것마다 보물 하나를 얻는다. 모두 공격시키게 된다
- 보물 셋이면 뒤집히는 임무 (카드, Sidequest: Hunt the Mark) · 상대 생물이 죽은 턴마다 보물을 얻고 → 보물이 세 개 모이면 카드가 다른 면으로 바뀐다
- 부하를 던져 피해와 보물 (카드, Ziatora, the Incinerator) · 턴 끝에 다른 생물을 희생하면 → 그 공격력만큼 피해를 주고 보물 셋을 얻는다
- 약화나 카드를 내고 보물 (카드, Scuzzback Scrounger / Ultimate Green Goblin) · 매 턴 내 생물을 약하게 하거나 손패를 버리고 → 보물을 얻는다
- 상대도 나도 받는 거래 (카드, Master of Ceremonies / Tempting Contract / Generous Plunderer) · 매 턴 상대가 보물이나 카드 같은 선물을 고르면 → 나도 똑같이 받는다. 여러 상대가 받을수록 나는 배로 불어난다
- 못 쓰면 보물로 (카드, Bank Job) · 매 턴 덱 맨 아래 생물을 추방해 그 턴에 쓸 수 있고 → 안 쓰면 버려지고 보물이 된다
- 땅이면 공룡, 주문이면 보물 (카드, Bonehoard Dracosaur) · 매 턴 덱 위 두 장을 그 턴에 쓸 수 있게 추방하고 → 나온 종류에 따라 생물이나 보물을 만든다
- 뒤처진 쪽에게 보물 (카드, Discerning Financier) · 내 턴에 상대가 나보다 대지가 많으면 → 보물 하나를 얻는다
- 상대에게 자원을 주는 부작용 (카드, North Pole Research Base) · 매 턴 → 지정한 상대가 카드 한 장과 보물을 얻는다
- 체력이 가장 많은 상대를 치면 보물 (카드, Guild Artisan) · 지휘관이 상대들 중 생명이 가장 많은 사람을 공격하면 → 보물 둘을 얻는다. 선두를 치게 만든다
- 때린 생물 수만큼 보물 (카드, Indulge) · 이번 턴 상대에게 전투 피해를 준 내 생물마다 → 보물 하나를 얻는다
- 다른 효과에 얹힌 보물 (카드, Prizefight / Inspired Tinkering / Crack Open) · 싸움, 제거, 드로우 같은 주문에 → 보물이 덤으로 붙어 다음 카드를 앞당긴다
- 보물 수만큼 강화 (카드, Gold Rush) · 보물 하나를 만들고 → 생물 하나가 가진 보물마다 +2/+2를 받는다
- 빌려 쓴 악마가 보물을 남긴다 (카드, Diabolical Salvation) · 돌진하는 큰 악마 넷이 한 턴만 싸우고 사라지며 → 죽을 때마다 보물을 남긴다
- 상대에게 보물을 주는 제거 (카드, Excavation Technique) · 무엇이든 파괴하지만 → 주인이 보물 둘을 얻는다
- 명성이냐 재산이냐 (카드, Seize the Spotlight) · 상대마다 자기 생물을 한 턴 빌려주거나 → 나에게 카드와 보물을 주거나 고른다
- 둘만 남기고 쓸어 낸 뒤 보물 (카드, Covetous Elegy) · 각자 생물 둘만 남기고 희생한 다음 → 상대에게 남은 생물마다 보물을 얻는다
- 때린 피해만큼 보물 (카드, The Reaver Cleaver / Sticky Fingers / Diamond Pick-Axe) · 끼운 생물이 공격하거나 피해를 주면 → 보물을 얻고, Reaver Cleaver는 피해량만큼 받는다
- 음식이 마나가 된다 (카드, Ninja Pizza / Night of the Sweets' Revenge) · 회복용 음식 토큰을 → 희생하거나 탭해 마나로 쓴다
- 땅 수만큼 보물 (카드, Brass's Bounty) · 내 대지마다 → 보물 하나를 얻어 다음 턴 마나가 두 배가 된다
- 죽으면 주인이 다치고 내가 보물 (카드, Smoke Spirits' Aid) · 생물 X마리에 표식을 붙이면 → 죽을 때 주인은 피해를 받고 나는 보물을 얻는다
- 빌려 온 생물이 보물도 번다 (카드, Furnace Reins / Involuntary Employment / Traitorous Greed) · 상대 생물을 한 턴 빼앗아 쓰며 → 보물이나 마나가 함께 들어온다
- 상대에게 선물하면 강화 (카드, Bilbo's Gambit) · 시전할 때 상대에게 보물을 주기로 약속하면 → 내 주문이 더 좋아진다
- 장마다 다른 보상을 주는 서사시 (카드, Fable of the Mirror-Breaker / City of Death / Urabrask) · 매 턴 다음 장으로 넘어가며 → 보물이나 마나, 토큰을 차례로 준다. 무엇이 언제 올지 미리 보인다
- 보물 넷이 모이면 용이 된다 (카드, The Misty Mountains Cold) · 매 턴 보물을 하나씩 만들고 → 넷 이상이면 이 카드를 희생해 6/6 비행 용을 부른다. 보물을 쓰면 용이 늦어진다
- 죽으면 보물 열넷 (카드, There and Back Again) · 셋째 장에 6/6 용이 나오고 → 그 용이 죽으면 보물 열네 개가 쏟아진다. 상대가 죽이기를 망설인다
- 큰 생물을 가진 상대 수만큼 보물 (카드, Summon: Yojimbo) · 공격력 4 이상 생물이 있는 상대마다 → 보물 하나를 얻는다
- 상대의 추가 드로우를 보물로 (카드, Hullbreacher) · 상대가 매 턴 첫 드로우 말고 더 뽑으려 하면 → 못 뽑고 내가 보물을 얻는다
- 토큰 하나 만들면 세 가지 (카드, Academy Manufactor / Bilbo, Fellow Conspirator / Xorn) · 단서, 음식, 보물 중 하나를 만들 때마다 → 셋을 모두 만들거나 보물이 하나 더 붙는다
- 땅이 보물 공장 (카드, Bootleggers' Stash) · 대지를 마나 대신 보물 만드는 데 탭하면 → 남는 마나를 다음 턴으로 저장하는 셈이 된다
- 공격하며 모두의 덱을 뒤진다 (카드, Locke, Treasure Hunter) · 공격할 때 각자 덱 위 한 장을 버려 땅이 나오면 보물을 얻고 → 버려진 주문 하나를 이번 턴 쓸 수 있다
- 추방 영역에서 쓸 때마다 보물 (카드, Prosper, Tome-Bound) · 추방된 곳에서 카드를 쓰거나 땅을 놓을 때마다 → 보물 하나를 얻는다
- 모두 덱 위를 보여 주고 나는 보물 (카드, Cutthroat Negotiator / Selvala, Explorer Returned) · 각자 덱 위를 공개해 땅이 아닌 수만큼 나는 보물이나 마나를 얻고 → 모두 한 장씩 뽑는다. 사람이 많을수록 좋다
- 부하를 팔아 보물 (카드, Warren Soultrader) · 생명 1을 내고 다른 생물을 희생하면 → 보물 하나를 얻는다
- 보물을 마나 말고 다르게 쓰기 (카드, Professional Face-Breaker / Stimulus Package / Capenna Express) · 보물 하나를 희생해 → 덱 위 카드 쓰기, 생물 만들기, 탈것 깨우기에 쓴다
- 보물 여러 개를 모아 큰 보상 (카드, Magda, Brazen Outlaw / Kellogg, Dangerous Mind / Jolene, the Plunder Queen / Ruthless Knave) · 보물 셋이나 다섯을 한꺼번에 희생하면 → 덱에서 아무 용이나 물건 놓기, 생물 빼앗기, 큰 성장 같은 보상을 산다. 상점처럼 가격표가 붙는다
- 보물을 바치면 덤 (카드, Evereth, Viceroy of Plunder) · 제물로 무엇이든 받지만 → 보물이면 흡혈까지 붙는다
- 상대가 남의 턴에 뽑으면 보물 (카드, Tataru Taru) · 상대가 자기 턴이 아닐 때 카드를 뽑으면 → 턴마다 한 번 보물을 얻는다
- 턴 두 번째 드로우에 보물 둘 (카드, Rom and Leeta, Unlikely Pair) · 한 턴에 두 번째 카드를 뽑으면 → 보물 둘을 얻는다
- 보물이 무기나 두 배 마나 (카드, Gemcutter Buccaneer / Goldspan Dragon) · 내 보물이 끼울 수 있는 장비가 되거나 → 희생할 때 마나를 둘씩 낸다
- 죽었다 살아나며 보물 (카드, Fake Your Own Death) · 이번 턴 고른 생물이 죽으면 → 전장으로 돌아오고 보물도 하나 생긴다
- 현상금 붙은 생물이 죽으면 보물 (카드, Most Wanted) · 붙은 생물이 죽으면 → 보물 둘을 얻는다. 누구 생물에 붙여도 된다
- 거대 생물이 죽으면 보물 열 개 (카드, Ancient Adamantoise / Goldvein Hydra / Su-Chi Cave Guard) · 이 생물이 죽으면 → 보물 열 개, 공격력만큼의 보물, 마나 여덟을 준다. 상대가 죽이기를 주저한다
- 태어나거나 죽을 때 보물 (카드, Impulsive Pilferer / Noggle Robber / Meticulous Artisan) · 작은 생물이 들어오거나 죽으면 → 보물 하나를 남긴다
- 상대보다 땅이 적으면 보물 (카드, Ticket Tortoise) · 들어올 때 상대 대지가 나보다 많으면 → 보물을 얻는다
- 죽은 생물 수나 추방된 상대 카드로 마나 토큰 (카드, Vile Redeemer / Blight Herder) · 추가로 무색 마나를 내거나 추방된 상대 카드 둘을 무덤으로 돌리면 → 희생해 마나가 되는 생물 여럿이 나온다
- 버리면 보물 (카드, The Balrog of Moria / Green Goblin, Nemesis) · 카드 자신을 버려 뽑거나 대지를 버리면 → 보물이 생긴다. 필요 없는 카드가 자원으로 바뀐다
- 가장 빠른 사람에게 보물 셋 (장소 카드, Ghirapur Grand Prix) · 이 장소를 떠날 때 → 속도가 가장 높은 플레이어들이 보물 셋을 받는다
- 상대들의 재산만큼 보물 (계략 카드, My Wealth Will Bury You) · 상대들의 마법물체와 마법진 수만큼 → 보물을 얻고, 넷보다 적으면 넷을 보장한다
- 때린 만큼 보물로 부서진다 (카드, RMS Titanic) · 상대에게 피해를 주면 이 탈것을 희생하고 → 피해량만큼 보물을 얻는다

## 22. 마나가 아닌 자원으로 값을 치른다

검색어: 에너지, 보조 자원, 카운터 지불

- 다른 자원을 비용만큼 내고 뺏기 (카드, Confiscation Coup) · 에너지 카운터를 얻고, 대상 카드의 비용만큼 에너지를 내면 → 그 카드를 가져온다
- 에너지를 비용만큼 내고 되살리기 (카드, Jolted Awake) · 에너지 카운터 둘을 얻고, 고른 무덤 카드의 비용만큼 에너지를 내면 → 전장으로 돌아온다. 모아 둔 에너지가 있어야 비싼 것을 살린다
- 에너지를 낸 만큼 덱을 넘겨 하나 공짜 (카드, Vault 112: Sadistic Simulation) · 모은 에너지를 원하는 만큼 내면 → 그 장수만큼 덱을 추방하고 하나를 공짜로 쓴다
- 에너지 X로 비용 X를 되살리고 돌아온다 (카드, Chthonian Nightmare) · 에너지 X와 생물 하나, 그리고 이 카드를 손으로 물리는 것을 비용으로 → 비용 X 생물을 되살린다. 다음 턴 또 쓸 수 있다

## 23. 카드의 비용 숫자가 곧 효과의 크기다

검색어: 마나 값, 비용만큼 피해, 비용만큼 드로우, 비용만큼 회복, 크기

- 지휘관 비용만큼 전체 약화 (카드, Cloudkill) · 내 지휘관의 비용이 클수록 → 모든 생물이 그 값만큼 공격력과 방어력을 잃는다
- 가장 비싼 카드로 재는 효과 (카드, Cabal Conditioning / Reward the Faithful) · 내 전장에서 가장 비싼 카드의 비용만큼 → 고른 플레이어들이 손패를 버리거나 생명점을 얻는다
- 비용이 곧 몸집 (카드, Animate Artifact / Starfield of Nyx) · 생물이 아닌 카드를 생물로 만들면 → 공격력과 방어력이 그 카드의 비용과 같아진다. 비쌀수록 큰 몸이 된다
- 비용만 한 탈것과 추락 (카드, Captain Rex Nebula) · 내 카드 하나를 비용 크기의 탈것으로 바꾸고 → 피해를 줄 때마다 주사위를 굴려 비용과 같은 눈이 나오면 부서지며 추가 피해를 준다
- 이번 턴 쓴 최고 비용만큼 생물 (카드, Rootha, Mastering the Moment) · 이번 턴에 쓴 일회성 주문 중 가장 비싼 것의 비용이 → 새로 나오는 비행 생물의 크기가 된다
- 덱 위 한 장의 비용만큼 병사 (카드, Infernal Genesis) · 각자 턴마다 덱 위 한 장을 버리고 → 그 비용 수만큼 작은 생물을 얻는다
- 드로우를 줄지 맞을지 상대가 고른다 (카드, Palantír of Orthanc) · 매 턴 상대가 나에게 드로우를 허락하지 않으면 → 점점 늘어나는 장수를 덱에서 버리고 그 비용 합만큼 상대가 생명을 잃는다
- 비용만큼 맞든가 희생하든가 (카드, Enchanter's Bane) · 매 턴 마법진 하나가 비용만큼 주인을 때리고 → 주인은 그것을 희생해야 피할 수 있다
- 서로의 덱 위 카드로 때린다 (카드, Parker Luck / Baneful Omen / Mohiam, Imperial Truthsayer) · 덱 위 카드를 공개해 → 그 비용만큼 상대가 생명을 잃는다. Parker Luck은 두 사람이 서로의 카드 비용만큼 맞는다
- 무덤 생물을 혼령으로 (카드, Summoner's Sending) · 매 턴 무덤의 생물을 추방해 비행 생물을 만들고 → 추방한 카드 비용이 4 이상이면 더 크게 나온다
- 희생한 비용만큼 덱을 들여다본다 (카드, Industrial Advancement) · 생물을 희생하면 → 그 비용 장수만큼 덱을 보고 생물 하나를 바로 놓는다
- 드로우의 값은 비용만큼의 생명 (카드, Duskmantle Seer / Darkstar Augur / Hotel of Fears) · 매 턴 덱 위 카드를 공개하고 손에 넣되 → 그 비용만큼 생명을 잃는다. 싼 카드로 덱을 짜게 만든다
- 뽑은 카드 비용만큼 흡수 (카드, Twilight Prophet) · 조건을 갖추면 매 턴 덱 위 카드를 손에 넣고 → 그 비용만큼 상대는 잃고 나는 얻는다. 비싼 카드를 넣을 이유가 된다
- 상대가 생명으로 막는 드로우 (카드, Protection Racket / Sin Prodder) · 매 턴 덱 위를 공개하고 상대가 그 비용만큼 생명을 잃는 쪽을 택하면 → 나는 못 갖고, 아니면 내 손에 온다
- 서로 뒤집어 서로 다친다 (카드, Keen Duelist) · 매 턴 나와 상대가 덱 위를 공개해 → 상대 카드의 비용만큼 생명을 잃고 각자 자기 카드를 손에 넣는다
- 제물의 비용만큼 피해 (카드, Broadside Bombardiers) · 공격한 턴에 다른 카드를 희생하면 → 그 비용에 2를 더한 피해를 준다
- 표적 바꾸고 비용만큼 다치기 (카드, Imp's Mischief) · 대상이 하나인 주문의 표적을 바꾸고 → 그 주문 비용만큼 생명을 잃는다
- 이름을 맞히면 비용만큼 회복 (카드, Lammastide Weave) · 카드 이름을 부르고 덱 위를 버려 맞으면 → 그 비용만큼 생명을 얻는다
- 비용 합만큼 맞고 되살리기 (카드, Command the Dreadhorde) · 모든 무덤에서 생물을 원하는 만큼 고르고 → 그 비용 합만큼 내가 피해를 받는다. 생명 총량이 예산이 된다
- 덱 위 카드의 비용이 곧 피해 (카드, Erratic Explosion / Riddle of Lightning / Kaboom! / Soulfire Eruption) · 덱 위에서 카드를 공개해 → 그 비용만큼 피해를 준다. 미리 덱 위를 고르거나 비싼 카드를 넣게 만든다
- 버린 카드의 비용이 곧 피해 (카드, Blast of Genius) · 세 장 뽑고 한 장 버리면 → 버린 카드의 비용만큼 피해를 준다. 못 쓰는 비싼 카드가 탄환이 된다
- 때리거나 갖거나 (카드, Spark of Creativity) · 덱 위 카드를 추방해 비용만큼 생물에게 피해를 주거나 → 이번 턴 그 카드를 쓰거나 고른다
- 덱 위 비용으로 키우거나 죽이기 (카드, Erratic Mutation) · 덱을 넘겨 처음 나온 주문의 비용만큼 → 대상 생물의 공격력은 오르고 방어력은 내려간다. 비싸면 제거, 싸면 강화에 가깝다
- 지휘관이 덱 위 비용만큼 커진다 (카드, Tavern Brawler) · 매 턴 덱 위 한 장을 추방해 그 비용만큼 공격력이 오르고 → 그 카드도 그 턴에 쓸 수 있다
- 부순 비용 합만큼 큰 생물 (카드, Convert to Slime) · 무덤에 카드 종류가 넷 이상이면 → 파괴한 것들의 비용 합과 같은 크기의 생물이 나온다
- 부순 비용만큼 회복이나 피해 (카드, Terashi's Grasp / Orim's Thunder / Word of Blasting) · 파괴한 카드의 비용만큼 → 내가 회복하거나 다른 곳에 피해를 준다
- 부서진 주인이 비용만큼 회복 (카드, Seeds of Innocence / Expel the Unworthy) · 제거당한 카드의 주인이 → 그 비용만큼 생명을 얻는다
- 부순 비용만큼 묘목 (카드, Artifact Mutation / Death Mutation / Aura Mutation) · 비싼 카드를 파괴할수록 → 그 비용 수만큼 1/1 생물이 생긴다
- 부순 비용만큼 내가 다친다 (카드, Feed the Swarm) · 상대 카드를 파괴하고 → 그 비용만큼 생명을 잃는다
- 무작위로 버려 전체 피해, 멈출 때까지 (카드, Kindle the Carnage) · 손패를 무작위로 버려 그 비용만큼 모든 생물을 때리고 → 원하면 몇 번이고 반복한다
- 버린 카드 비용만큼 생물 피해 (카드, Fiery Encore / Torrent Sculptor / Ill-Timed Explosion) · 카드를 버리고 뽑는 김에 → 버린 카드의 비용만큼 피해를 준다. 무거운 카드를 버릴 이유가 된다
- 모자란 만큼 보물로 보상 (카드, Hit the Mother Lode) · 비용 10 이하 카드를 덱에서 하나 찾아 공짜로 쓰거나 손에 넣고 → 나온 카드가 10보다 싼 만큼 보물을 받는다. 운이 나빠도 총액이 같다
- 가장 비싼 카드만큼 드로우 (카드, Rush of Knowledge / One with the Machine) · 내 전장 최고 비용만큼 → 카드를 뽑는다. 큰 것 하나만 있으면 된다
- 넘겨주거나 바친 비용만큼 드로우 (카드, Fateful Handoff / Morbid Curiosity) · 내 카드 하나를 상대에게 주거나 희생하면 → 그 비용만큼 뽑는다
- 내 턴에는 비싼 물건이 생물 (카드, Bello, Bard of the Brambles) · 비용 4 이상인 내 마법물체와 마법진이 → 내 턴에만 4/4 생물로 공격하고, 상대 턴에는 생물이 아니라 안전하다
- 모든 도구가 비용만 한 생물 (카드, March of the Machines / Titania's Song / Opalescence) · 생물이 아닌 마법물체나 마법진이 → 모두 비용 크기의 생물이 된다. 비용 0인 것은 크기 0이라 바로 죽는다
- 모든 도구가 비용만 한 무기 (카드, Bludgeon Brawl) · 생물이 아닌 마법물체는 → 비용만큼 내고 끼우면 비용만큼 공격력을 올리는 장비가 된다
- 지휘관 비용만큼 새 손패 (카드, Imposing Grandeur) · 각자 원하면 손패를 버리고 → 자기 지휘관의 비용만큼 새로 뽑는다
- 때리고 버린 비용만큼 추가 손실 (카드, Ninja's Blades) · 상대를 때리면 카드를 뽑고 버리며 → 버린 카드의 비용만큼 상대가 생명을 더 잃는다
- 비용만큼 커지는 장비 (카드, Hedron Matrix / Tangleweave Armor) · 끼운 생물은 자신의 비용이나 내 지휘관의 비용만큼 → 커진다
- 무덤 생물을 비용 내고 복제 (카드, Back from the Brink) · 무덤의 생물을 추방하고 그 비용을 내면 → 복제 토큰이 나온다
- 추방한 카드 비용만큼 성장 (카드, Necropolis / Phyrexian Devourer / Ruinous Intrusion) · 무덤이나 덱, 전장의 카드를 추방하면 → 그 비용만큼 카운터를 얻는다
- 추방한 비용만큼 상대에게 알 (카드, Excise the Imperfect / Deliver from Chaos) · 무엇이든 추방하는 대신 → 그 비용만큼의 토큰이나 카운터를 받는 쪽이 생긴다
- 주문 비용만큼 상대 덱을 버린다 (카드, Nightmares and Daydreams) · 다음 턴까지 일회성 주문을 쓸 때마다 → 그 비용만큼 상대 덱이 무덤으로 간다
- 추방한 카드 비용만큼 회복, 그다음 성장 (카드, The Aesir Escape Valhalla) · 무덤 카드를 추방해 비용만큼 회복하고 → 다음 장에서 같은 수만큼 생물을 키운다
- 내 카드 비용을 모두 더한 피해 (카드, Summon: Bahamut / Armor Wars) · 마지막 장에 다른 내 카드들의 비용 합이나 최고 비용만큼 → 상대에게 피해를 준다. 비싼 카드를 깔아 둔 만큼 세다
- 추방한 카드 비용만큼 공격력 (카드, Cait Sith, Fortune Teller) · 매 전투 덱 위를 추방해 쓸 수 있게 하고 → 그 비용만큼 생물의 공격력이 오른다
- 덱 위를 버린 비용만큼 드로우 (카드, Heed the Mists) · 덱 위 한 장을 버리고 → 그 비용만큼 카드를 뽑는다
- 추방될 때마다 비용을 기록 (카드, Bell Borca, Spectral Sergeant) · 카드가 추방될 때마다 → 그 비용을 적어 둔다. 기록한 숫자를 다른 효과의 재료로 쓰는 구조다
- 비용만큼 단단해지고 공격 불발 (카드, Subdue) · 대상 생물은 이번 턴 전투 피해를 못 주는 대신 → 자신의 비용만큼 방어력이 오른다
- 되살리고 비용만큼 다친다 (카드, Reanimate / Life / Sheoldred's Restoration) · 무덤의 생물을 싸게 전장에 되살리고 → 그 비용만큼 생명을 잃는다. 큰 생물일수록 위험한 거래다. 추가 비용을 내면 손실이 회복으로 바뀌는 카드도 있다
- 되찾은 카드의 비용만큼 피해나 회복 (카드, Vengeful Rebirth / Volcanic Vision / Healing Technique) · 무덤에서 카드를 손으로 되돌리면 → 그 비용만큼 피해를 주거나 회복한다. 비싼 카드를 되찾을 이유가 둘이 된다
- 물린 비용만큼 토큰 (카드, Aether Mutation / Stolen by the Fae) · 생물을 주인 손으로 돌려보내며 → 그 비용만큼 작은 생물을 얻는다
- 뽑은 생물 비용만큼 성장 (카드, Yuna's Whistle) · 덱에서 처음 나온 생물을 손에 넣고 → 그 비용만큼 내 생물에 카운터를 놓는다
- 지휘관 비용만큼 덱을 쏟는다 (카드, Majestic Genesis) · 지휘관 비용 장수만큼 덱 위를 공개해 → 지속 카드를 전부 전장에 놓는다
- 멈출 때까지 생명으로 뽑기 (카드, Ad Nauseam) · 덱 위 카드를 손에 넣고 비용만큼 생명을 잃는 것을 → 원하는 만큼 되풀이한다. 언제 멈출지가 전부다
- 희생한 것의 비용만큼 회복이나 마나 (카드, Faith Healer / Illuminor Szeras) · 정해진 카드를 희생하면 → 그 비용만큼 생명이나 마나를 얻는다
- 덱 위를 골라 그 비용만큼 드로우 (카드, Interpret the Signs / Ugin's Insight) · 덱 위를 먼저 정돈하고 → 맨 위 카드 비용만큼 뽑거나, 내 최고 비용만큼 깊이 정돈한 뒤 뽑는다
- 자기 비용만큼 강해진다 (카드, Surge of Strength / Great Defender) · 고른 생물이 이번 턴 → 자신의 비용만큼 공격력이나 방어력을 더 얻는다
- 내 최고 비용만큼 강화 (카드, Accelerated Mutation / Boon of Boseiju) · 고른 생물이 이번 턴 → 내 전장 최고 비용만큼 커진다. 작은 생물에 써도 크다
- 무작위 손패의 비용만큼 때린다 (카드, Friendly Fire / Ignite Memories) · 상대가 손에서 무작위로 한 장을 보이면 → 그 비용만큼 생물이나 플레이어가 다친다. 비싼 카드를 쥔 상대에게 세다
- 상대 덱 위 비용만큼 전체 피해 (카드, Cerebral Eruption) · 상대 덱 위를 공개해 그 비용만큼 상대와 그 생물 모두를 때리고 → 땅이면 이 카드가 손으로 돌아온다
- 희생한 비용만큼 맞는다 (카드, Hit) · 상대가 자기 카드 하나를 희생하고 → 그 비용만큼 피해도 받는다
- 다른 카드의 최고 비용이 내 공격력 (카드, Emissary Escort / Kraven, Proud Predator / Edgar, Master Machinist) · 내 다른 카드 중 가장 높은 비용만큼 → 이 생물의 공격력이 정해지거나 오른다
- 장비를 던져 비용만큼 피해 (카드, Captain America, First Avenger) · 끼운 장비를 떼어 → 그 비용만큼의 피해를 셋까지 나눠 준다
- 때리고 희생한 비용만큼 손실 (카드, Shadow, Mysterious Assassin) · 상대를 때리고 내 카드를 희생하면 → 두 장 뽑고 상대는 그 비용만큼 생명을 잃는다
- 다음에 나온 생물의 비용만큼 원숭이 (카드, Monkey Cage) · 누구의 생물이든 들어오면 이 카드를 희생하고 → 그 비용만큼 2/2 생물이 나온다. 상대는 비싼 생물을 내기 꺼린다
- 상대 주문의 비용만큼 큰 생물로 깨어난다 (카드, Veiled Sentry) · 상대가 주문을 쓰는 순간 → 이 마법진이 그 비용 크기의 생물이 된다. 싼 주문을 쓰면 작게 깨어난다
- 뺏긴 카드 비용만큼 큰 보상 (카드, Severance Priest) · 추방해 둔 카드를 돌려주지 않는 대신 → 이 생물이 떠나면 주인이 그 비용만 한 생물을 받는다
- 모두의 덱 위 비용 합만큼 큰 몸 (카드, Naya Soulbeast) · 시전할 때 각자 덱 위를 공개해 → 비용을 모두 더한 만큼 카운터를 달고 나온다
- 뽑은 두 장의 비용 합만큼 피해 (계략 카드, A Premonition of Your Demise / You Will Know True Suffering) · 공개해 뽑은 카드의 비용 합이나 내 지휘관 비용만큼 → 피해를 준다
- 죽으며 덱 위 비용만큼 때린다 (카드, Hidetsugu and Kairi) · 이 생물이 죽으면 덱 위 카드 비용만큼 상대가 생명을 잃고 → 일회성 주문이면 공짜로 쓴다. 덱 위를 미리 맞춰 둔다

## 24. 비용 숫자가 데려올 수 있는 카드의 상한이다

검색어: 비용 상한, 부활, 탐색, 바로 놓기, X 이하, 덱 위

- 경험치 이하면 전장, 초과면 손 (카드, Meren of Clan Nel Toth) · 매 턴 무덤의 생물을 골라 → 비용이 경험 카운터 수 이하면 전장으로, 아니면 손으로 돌아온다
- 탭한 생물 수가 찾는 비용 상한 (카드, Buxton, Decorated Host) · 턴 끝에 탭된 내 생물 수 이하 비용의 카드를 → 무작위로 찾아 바로 놓는다
- 얻은 생명만큼 비싼 카드 공짜 (카드, Bre of Clan Stoutarm / Enlightened Confidant / Rodolf Duskbringer) · 이번 턴 회복량 이하 비용이면 → 덱에서 뒤집은 카드를 공짜로 쓰거나 무덤에서 되살린다
- 잃은 생명만큼 되살리기 (카드, Betor, Ancestor's Voice) · 턴 끝에 얻은 생명만큼 생물 하나를 키우고 → 잃은 생명 이하 비용의 생물을 되살린다. 회복과 자해를 둘 다 원하게 된다
- 싼 카드만 매 턴 회수 (카드, Court of Ardenvale) · 매 턴 비용 3 이하 카드를 무덤에서 손으로 돌리고 → 군주 지위면 바로 전장에 놓는다
- 약화 카운터만큼 되살리기 (카드, Blighted Nightmare) · 내 생물에 약화 카운터 X를 얹고 이 카드를 손으로 물리면 → 비용 X 이하 생물을 되살린다. 되풀이해서 쓸 수 있다
- 더 싼 생물의 같은 이름 불러오기 (카드, March of Burgeoning Life) · 비용이 X 미만인 생물을 고르면 → 같은 이름을 덱에서 찾아 놓는다
- 싸면 전장, 비싸면 손 (카드, Cosmic Rebirth) · 무덤의 카드가 비용 3 이하면 → 바로 전장에 놓을 수 있고 아니면 손으로 온다
- 땅 종류 수가 되살릴 비용 상한 (카드, Bortuk Bonerattle) · 무덤의 생물 비용이 내 땅 종류 수 이하면 → 전장으로, 아니면 손으로 온다
- 뽑은 수 이하를 바로 놓기 (카드, Mind into Matter) · X장 뽑고 → 비용 X 이하 카드 하나를 손에서 바로 놓는다
- 대기 중인 지휘관이 손패로 생물 뽑기 (카드, M'Odo, the Gnarled Oracle) · 마나 X와 손패 한 장을 내면 → 고른 플레이어 덱에서 처음 나온 비용 X 이하 생물을 내가 갖는다. 전장이 아닌 대기 구역에서도 쓴다
- X장 넘겨 비용 X 이하 공짜 (카드, Muse Vortex / Epic Experiment) · 덱 위 X장을 보고 → 비용 X 이하 주문을 하나 또는 여러 장 공짜로 쓴다. X가 장수와 상한을 함께 올린다
- 무덤 장수가 상한이자 할인 (카드, Squirming Emergence / Tecton, Malignant Ruin / Matzalantli, the Great Door) · 무덤에 있는 지속 카드 수가 → 되살릴 수 있는 비용, 할인, 마나 양이 된다
- 임무 카운터만큼 비싼 것까지 (카드, Arcade Gannon) · 매 턴 한 번, 쌓인 카운터 수 이하 비용의 정해진 카드를 → 무덤에서 쓴다
- 비용 3 이하를 손에서 바로 놓기 (카드, Origin of the Avengers / Urza Assembles the Titans / Origin of Iron Man) · 정해진 장이 되면 → 비용이 기준 이하인 정해진 종류를 손에서 공짜로 놓는다
- 희생한 수까지 비싼 생물 (카드, The Hunger Tide Rises) · 생물을 원하는 만큼 희생해 → 비용이 희생한 수 이하인 생물을 덱이나 무덤에서 놓는다
- 덱 위에서 싼 것 여럿 놓기 (카드, Collected Company / Storm the Festival / Kayla's Reconstruction) · 덱 위 몇 장을 보고 → 비용이 기준 이하인 카드를 둘쯤 바로 놓는다. 덱을 그 비용 이하로 채우게 된다
- 작은 것을 고르면 더 크게 (카드, Turntimber Symbiosis / Break Out) · 덱에서 생물을 골라 비용이 기준 이하면 → 카운터를 더 받거나 바로 나와 공격한다. 비싸면 그냥 온다
- 상대 덱의 무작위 생물을 X 크기로 (카드, Better Offer) · 상대 덱에서 비용 X 이하 무작위 생물을 가져와 → 영구히 X/X로 만든다
- 비용 X 이하를 모두 되살리기 (카드, Ascend from Avernus / Raise the Past / Return to the Ranks) · 무덤에서 기준 이하 생물이 → 한꺼번에 돌아온다. 작은 생물을 대량으로 버려 둔다
- 한 턴만 빌리는 대량 부활 (카드, Rally the Ancestors / Postmortem Lunge) · 비용 X 이하나 X인 생물을 되살리되 → 정해진 때가 되면 추방된다
- 기준 이하 생물 하나 되살리기 (카드, Claim / Helping Hand / Can't Stay Away / Recommission) · 비용 2~3 이하 생물을 → 싸게 되살리고 카운터나 비행 같은 덤을 얹는다
- 상대 것을 되살려 주면 내 것도 (카드, Jailbreak) · 상대 무덤의 카드를 상대에게 되살려 주면 → 비용이 그 이하인 내 무덤 카드가 돌아온다. 상대에게 쓸모없고 비싼 것을 고른다
- 물리고 그 이하 주문 공짜 (카드, Press the Enemy) · 상대 주문이나 카드를 손으로 돌리고 → 비용이 같거나 낮은 내 주문을 공짜로 쓴다
- X장을 뒤집어 X 이하를 전부 놓기 (카드, Genesis Wave / Saheeli's Directive) · 덱 위 X장에서 비용 X 이하 카드를 → 전부 놓고 나머지는 버린다
- 비용 차이만큼 내고 물건 교환 (카드, Transmute Artifact) · 마법물체를 희생하고 아무것이나 찾아 → 더 비싸면 차이만큼 마나를 내야 놓이고 못 내면 버려진다
- 비용 X 이하 생물 찾기 (카드, Green Sun's Zenith / Nature's Rhythm / Whir of Invention) · X를 낸 만큼 비싼 카드를 → 덱에서 찾아 바로 놓는다. 초반부터 후반까지 쓸모가 있다
- 내 땅 수까지 찾기 (카드, Beseech the Queen) · 비용이 내 대지 수 이하인 카드면 → 무엇이든 찾아온다
- 최고 비용 장수만큼 찾아 놓기 (카드, Verdant Rejuvenation) · 내 가장 비싼 생물의 비용만큼 → 덱에서 지속 카드를 찾아 전부 놓는다
- 때린 피해 이하 주문 공짜 (카드, Ken, Burning Brawler) · 전투 피해를 주면 → 비용이 피해량 이하인 주문을 손에서 공짜로 쓴다. 공격력을 올리면 더 비싼 것이 나간다
- 비용만큼 내고 서사시 재연 (카드, Rydia, Summoner of Mist) · 무덤에 있는 서사시의 비용만큼 X를 내면 → 다시 전장에서 처음부터 시작하고, 끝나면 추방된다
- X장을 뽑고 X 이하를 복제 (카드, Here Comes a New Hero!) · X장을 뽑고 → 비용 X 이하 생물 하나를 복제한다. X 하나가 두 효과를 함께 키운다
- 섞어 넣고 같은 비용까지 다시 받기 (카드, Zoyowa's Justice / Audacious Swap) · 대상을 주인의 덱에 섞으면 → 주인은 비용이 그 이하인 카드나 덱 맨 위 카드를 공짜로 얻는다. 큰 것을 불확실한 것으로 바꾼다
- 무덤 생물 수가 찾는 상한 (카드, Mausoleum Secrets / Hatchery Spider) · 무덤의 생물 수 이하 비용의 카드를 → 덱에서 찾거나 바로 놓는다
- 손의 비싼 카드 수만큼 강해져 싸움 (카드, Algorithmic Ferocity) · 손에 있는 비용 4 이상 카드마다 → 내 생물이 세진 뒤 상대 생물과 싸운다
- 찾은 것이 싸면 바로, 아니면 손 (카드, Guidelight Pathmaker) · 마법물체를 찾아 비용 2 이하면 → 전장에 놓고 아니면 손에 넣는다
- 죽으면 자기 힘 이하를 되살린다 (카드, Fiendish Panda / Sandbender Scavengers) · 이 생물이 죽으면 → 비용이 자기 공격력 이하인 생물이 돌아온다. 살아 있는 동안 키워 둘 이유다
- 떠날 때 땅 수 이하를 놓는다 (카드, Anticausal Vestige) · 전장을 떠나면 한 장 뽑고 → 비용이 내 대지 수 이하인 카드를 손에서 놓는다
- 모은 공부 카운터까지의 생물 (카드, Vhal, Eager Scholar) · 변신할 때 공부 카운터를 모두 떼어 → 그 수 이하 비용의 생물을 덱에서 찾거나 무덤에서 가져온다
- 비싼 것을 되살리면 잠깐만 (카드, Wyll, Pact-Bound Duelist) · 제물을 바쳐 아무 생물이나 되살리되 → 비용이 4 이상이면 다음 내 턴 끝에 희생된다
- 비용 8 이하면 덱 위 공짜 (카드, Breaching Dragonstorm) · 덱에서 처음 나온 주문이 비용 8 이하면 → 공짜로 쓰고 아니면 손에 넣는다
- 낸 X만큼 덱을 보고 하나 데려온다 (카드, Genesis Hydra) · 시전할 때 X를 정하고 → 덱 위 X장에서 비용 X 이하 카드 하나를 놓는다

## 25. 비용 숫자로 맞을 대상과 피할 대상을 가른다

검색어: 제거 조건, 비용 이하, 비용 이상, 홀짝, 보호, 손패 파괴, 최고 비용

- 비용 숫자로부터 보호 (카드, Rebbec, Architect of Ascension) · 내 마법물체들은 → 내가 가진 마법물체들의 비용과 같은 비용의 카드에게 지정당하거나 피해받지 않는다. 비용을 골고루 갖추게 된다
- 숫자가 올라가며 그 비용을 쓸어 간다 (카드, Wave of Terror / Necroplasm) · 매 턴 카운터가 하나씩 늘고 → 카운터 수와 비용이 같은 생물이 모두 파괴된다. 싼 것부터 차례로 죽는 예고된 청소다
- 가장 싼 것부터 파괴 (카드, Culling Scales) · 매 턴 → 대지가 아닌 카드 중 비용이 가장 낮은 것이 파괴된다. 결국 자신도 대상이 될 수 있다
- 카운터 이하를 통째로 추방 (카드, Sphere of Annihilation / Sarulf, Realm Eater) · 내 턴 시작에 카운터 수를 보고 → 비용이 그 수 이하인 것이 모두 추방된다. Sarulf는 언제 터뜨릴지 고르고, Sphere는 다음 내 턴에 저절로 터진다
- 버린 카드 비용만큼 파괴 (카드, Argentum Masticore) · 매 턴 손패를 버려야 유지되고 → 버린 카드 비용 이하인 상대 카드를 파괴한다. 비싼 카드를 버릴 이유가 생긴다
- 같거나 싼 것과 맞바꾸기 (카드, Puca's Mischief) · 매 턴 내 카드 하나를 → 비용이 같거나 더 싼 상대 카드와 바꿀 수 있다. 비싸지만 쓸모없는 것을 넘기게 된다
- 숫자 하나를 불러 모두 지우기 (카드, Void) · 숫자를 부르면 → 그 비용의 생물과 마법물체가 모두 파괴되고 한 상대는 손에서도 그 비용을 버린다
- 홀수냐 짝수냐로 청소 (카드, Extinction Event / Mutinous Massacre) · 홀수나 짝수를 고르면 → 그 비용을 가진 생물이 모두 사라진다. 내 것이 덜 다치는 쪽을 고른다
- 무덤 장수가 파괴 상한 (카드, Quag Feast) · 덱 위 두 장을 버린 뒤 → 비용이 내 무덤 장수 이하면 대상을 파괴한다
- 싼 생물만 강화 (카드, Hero of the Dunes) · 비용 3 이하인 내 생물만 → 공격력이 오른다
- 기준 비용 이하를 쓸어버리기 (카드, Culling Sun / Pest Control / Gaze of Granite / Meltdown) · 비용이 정해진 수나 X 이하인 것을 → 모두 파괴한다. 비싼 카드 위주의 덱이 유리하고, X를 골라 내 것만 남긴다
- 딱 X 비용만 파괴 (카드, Crime) · 비용이 정확히 X인 것만 → 모두 파괴한다
- 싼 것을 잡으면 덤 (카드, Tainted Treats / Containment Breach / Seedship Impact) · 무엇이든 파괴하되 → 그 카드가 싼 편이었으면 작은 토큰을 덤으로 얻는다
- 손패 수가 파괴 상한 (카드, Rending Vines) · 대상 비용이 내 손패 수 이하면 → 파괴한다
- X를 맞춰야 부순다 (카드, Detonate / Disembowel / Kaervek's Purge) · 대상의 비용과 똑같은 X를 마나로 내야 → 파괴할 수 있다. 싼 표적은 싸게, 비싼 표적은 비싸게 제거한다
- 싼 것만 잡는 싼 제거 (카드, Fatal Push / Abrupt Decay / Smother) · 비용이 2~3 이하인 대상만 → 적은 마나로 파괴한다
- 비싼 것만 잡는 제거 (카드, Your Fate Ends Here) · 비용 3 이상인 대상만 → 파괴한다. 작은 생물에는 통하지 않는다
- 같은 비용 카드로 맞받아 막기 (카드, Kozilek, the Great Distortion) · 손에서 비용이 똑같은 카드를 버리면 → 상대 주문을 무효로 한다. 손패의 비용이 다양할수록 넓게 막는다
- 삼킨 것을 비용만큼 내고 소화 (카드, Gelatinous Cube) · 삼켜 추방한 생물의 비용만큼 마나를 내면 → 그것을 주인 무덤으로 보내 돌아오지 못하게 한다
- 싼 생물만 커지는 땅 (카드, Megaflora Jungle) · 비용 2 이하 생물은 → 모두 +2/+2를 받는다
- 홀짝에 따라 빠르거나 느리다 (카드, Ashling's Prerogative) · 홀수나 짝수를 정하면 → 그 비용의 생물은 나오자마자 공격하고 나머지는 눕혀서 나온다
- 가장 비싼 생물만 보호 (카드, Favor of the Mighty) · 전장에서 비용이 가장 높은 생물은 → 모든 색에게서 보호받는다. 더 비싼 것이 나오면 넘어간다
- 비용 합 20까지 덱 추방 (카드, Tasha's Hideous Laughter) · 상대는 덱 위 카드의 비용 합이 20이 될 때까지 → 계속 추방한다. 싼 카드로 짠 덱일수록 많이 잃는다
- 상대의 가장 비싼 것을 노린다 (카드, Soul Shatter / Discovery) · 상대마다 자기 카드 중 비용이 가장 높은 것을 → 희생하거나 손으로 돌린다. 작은 토큰으로 막을 수 없다
- 싼 것 하나, 비싼 것 셋 (카드, Thunderous Velocipede) · 내 생물과 탈것이 들어올 때 비용 4 이하면 카운터 하나 → 5 이상이면 셋을 달고 나온다
- 가장 비싼 생물에 세금 (카드, Tariff) · 각자 가장 비싼 생물의 비용을 다시 내지 않으면 → 그 생물을 희생한다
- 싼 생물만 훔치는 마법진 (카드, Threads of Disloyalty) · 비용 2 이하 생물에만 붙일 수 있는 → 마법진이다
- 전장과 무덤의 싼 것을 함께 추방 (카드, Shadows' Verdict) · 비용 3 이하 생물과 플레인즈워커를 → 전장과 모든 무덤에서 추방한다. 되살리기도 막는다
- 손의 비싼 카드를 보여 그보다 싼 것 추방 (카드, Calamity of the Titans) · 손의 카드를 공개하면 → 그보다 비용이 낮은 생물과 플레인즈워커가 모두 추방된다
- 싼 생물과 같은 이름까지 뿌리 뽑기 (카드, Legion's End) · 비용 2 이하 생물을 추방하면 → 같은 이름을 전장, 손, 무덤에서 모두 추방한다
- 싼 생물이면 훔쳐 한 턴 쓰기 (카드, Vindictive Triumph) · 생물을 추방하고 비용이 3 이하였으면 → 내 편으로 돌아와 턴 끝까지 있다
- 내 땅 수가 제거 상한 (카드, Lay Down Arms) · 비용이 내 평지 수 이하인 생물만 → 추방한다
- 짝수 비용만 추방 (카드, Desecrate Reality) · 상대마다 → 비용이 짝수인 카드 하나를 추방한다
- 싼 생물을 전부 빼앗기 (카드, Subjugate the Hobbits / Tempted by the Oriq / Dominate) · 비용이 3이나 X 이하인 생물의 → 조종권을 가져온다
- 내 악당이 더 비싸면 더 오래 뺏는다 (카드, Evil's Thrall) · 생물을 한 턴 빌리는데 → 그보다 비싼 정해진 종족이 있으면 다음 턴까지 갖는다
- 한 숫자에만 약한 전사 (카드, Haktos the Unscarred) · 숫자 하나가 정해지고 → 그 비용의 카드만 이 생물을 막거나 해칠 수 있다. 맞는 비용의 답을 찾아야 한다
- 상대의 가장 비싼 생물을 물린다 (카드, Summon: Valefor) · 상대마다 자기 생물 중 가장 비싼 것 하나를 → 손으로 되돌린다
- 홀수 비용 카드의 피해가 두 배 (카드, Obosh, the Preypiercer) · 비용이 홀수인 내 카드가 주는 피해는 → 두 배다. 덱을 홀수로만 짜게 만든다
- 비싼 것에게 안 당하는 생물 (카드, Mistmeadow Skulk) · 비용 3 이상인 카드는 → 이 생물을 막거나 해치지 못한다. 작은 카드로만 상대할 수 있다
- 홀짝 골라 다른 생물 청소 (카드, Thanos, the Mad Titan) · 여섯 종류 마나를 내면 한 번 커지며 → 홀수나 짝수 비용의 다른 생물이 모두 파괴된다
- 비용 X 이하를 손으로 (카드, Displacement Wave / Mists of Lórien) · 비용이 X 이하이거나 고른 카드와 똑같은 모든 카드를 → 주인 손으로 돌린다
- 싼 것을 물리면 덤 (카드, Fading Hope / Serum Snare / Perilous Voyage) · 무엇이든 손으로 돌리되 → 비용이 2~3 이하였으면 덱 위 고르기 같은 보상이 붙는다
- 비용 0만 피하는 되돌리기 (카드, Divide by Zero) · 비용이 1 이상이면 주문이든 전장 카드든 → 손으로 돌린다. 토큰이나 땅은 건드리지 못한다
- 넘친 피해로 가장 비싼 손패를 버리게 (카드, Intruder's Inquisition) · 내 생물이 상대 생물을 필요 이상으로 때렸으면 → 주인은 손에서 가장 비싼 카드를 버린다
- 손에서 비싼 것만 뺀다 (카드, Appetite for Brains / Transgress the Mind / Pelakka Predation) · 상대 손을 보고 비용이 3~4 이상인 카드만 → 골라 버리거나 추방한다
- 손에서 싼 것만 뺀다 (카드, Inquisition of Kozilek / Dread Fugue) · 상대 손을 보고 비용이 2~3 이하인 카드만 → 골라 버린다
- 싼 것을 바치면 복제를 갖는다 (카드, Grave Choice) · 상대가 토큰 아닌 생물을 희생하게 하고 비용 2 이하였으면 → 그 복제가 내 손에 들어온다. 상대는 싼 것으로 때울 수 없다
- 가장 비싼 손패를 버리게 (카드, Draconic Fealty) · 대상은 손에서 → 비용이 가장 높은 카드를 버린다. 고르지 못한다
- 싼 것에게 안 당하는 거인 (카드, Reaver Titan) · 비용 3 이하인 카드는 → 이 카드를 막거나 해치지 못한다
- 떠날 때까지 싼 것을 가둔다 (카드, Pinnacle Starcage / Seam Rip / Solitary Cell) · 비용 2~3 이하를 하나 또는 전부 추방하고 → 이 카드가 떠나면 돌려준다
- 카운터 총수가 파괴 상한 (카드, Dimension X Pizzasaur) · 카운터를 둘 놓은 뒤 → 비용이 내 전장의 카운터 총수 이하인 생물을 파괴한다
- 싼 것 하나와 비싼 것 하나를 버리게 (카드, Distended Mindbender) · 상대 손에서 비용 3 이하 하나와 4 이상 하나를 → 골라 버린다
- 버려서 X만큼 부순다 (카드, Webstrike Elite) · 이 카드를 버리며 X를 내면 → 한 장 뽑고 비용이 딱 X인 마법물체나 마법진을 파괴한다
- 서로 다른 비용끼리만 파괴 (계략 카드, Running Is Useless) · 비용이 겹치지 않게 생물을 원하는 만큼 골라 → 모두 파괴한다

## 26. 비용의 순서, 합계, 짝, 비교로 노는 규칙

검색어: 비용 계단, 비용 합, 서로 다른 비용, 같은 비용, 비용 비교, 맞히기, 멈출 때

- 합계 비용 제한 부활 (카드, Lively Dirge) · 추가 비용을 내면 → 비용 합이 4 이하가 되도록 생물을 두 장까지 골라 무덤에서 전장으로 되살린다. 작은 것 둘이냐 중간 것 하나냐를 고른다
- 무덤에 서로 다른 비용 다섯 가지 (카드, Syndicate Infiltrator / Snooping Newsie / Sanguine Spy) · 무덤에 있는 카드들의 비용이 다섯 종류 이상이면 → 생물이 커지거나 드로우를 준다. 싼 것과 비싼 것을 골고루 버리게 된다
- 때린 생물과 같은 비용의 무작위 카드 (카드, Maelstrom Archangel Avatar) · 전투 피해를 준 생물마다 → 비용이 같은 무작위 카드를 복사해 보여주고, 마나 3을 내면 하나를 골라 쓴다
- 힘과 같은 비용의 무작위 생물 (카드, Cosmic Sovereign) · 매 전투마다 이 생물의 공격력과 같은 비용의 무작위 생물이 → 한 턴만 나와 싸운다
- 자란 수와 같은 비용의 카드 소환 (카드, Tajic, Legion's Valor) · 매 턴 카운터를 하나 얹고 → 카운터 수와 비용이 같은 카드를 정해진 목록에서 만들어 바로 공격시킨다
- 무덤을 비용 순서로 올라간다 (카드, Jarsyl, Dark Age Scion) · 매 턴 정해진 숫자와 비용이 같은 무덤 카드를 공짜로 쓰면 → 그 숫자가 1 오른다. 1, 2, 3 비용을 차례로 준비하게 된다
- 비싼 카드를 뒤집은 쪽이 추가 턴 (카드, Timesifter) · 매 턴 모두가 덱 위 한 장을 추방해 → 비용이 가장 높은 사람이 다음 턴을 가져간다. 비기면 다시 한다
- 비용 +1 계단으로 바꾸기 (카드, Puppet Raiser / Birthing Ritual / Enigmatic Incarnation) · 내 카드 하나를 추방하거나 희생하면 → 비용이 1 높은 생물을 덱에서 데려온다. 덱에 비용별로 한 장씩 넣게 된다
- 버린 카드보다 비싼 것, 싼 것 고르기 (카드, Crucias, Titan of the Waves) · 카드를 버리면 보물을 얻고 → 야심을 고르면 더 비싼 카드, 실속을 고르면 더 싼 카드를 덱에서 찾는다
- 더 싼 생물로 무작위 교환 (카드, Kethek, Crucible Goliath) · 생물을 희생하면 → 덱을 넘겨 비용이 더 싼 첫 생물이 나온다. 덱 구성으로 결과를 조절한다
- 버린 것보다 비싼 카드로 교환 (카드, Ghitu Embercoiler) · 매 턴 손패를 하나 버리면 → 더 비싼 카드를 무작위로 찾아 다음 턴까지 쓸 수 있다
- 회복량에 가장 가까운 비싼 카드 (카드, Cerise, Slayer of Fear) · 이번 턴 생명을 얻었으면 → 그 양 이하에서 가장 비싼 카드를 덱에서 찾는다
- 내 카드보다 싼 것을 다 가진다 (카드, Triple Triad) · 매 턴 모두 덱 위 한 장을 추방해 → 내 카드와 그보다 싼 상대 카드를 모두 공짜로 쓴다. 비싼 카드를 뒤집은 쪽이 이긴다
- 줄어드는 숫자로 카드 찾기 (카드, Glistening Extractor) · 매 턴 기름 카운터 수와 비용이 같은 카드를 찾고 → 카운터 하나를 뗀다. 비싼 것부터 싼 것으로 내려온다
- 가장 비싼 것을 가지면 드로우 (카드, Padeem, Consul of Innovation) · 전장에서 가장 비싼 마법물체가 내 것이면 → 매 턴 카드를 뽑는다
- 가진 최고 비용보다 1 비싼 카드 공짜 (카드, In Search of Greatness) · 매 턴 내 최고 비용 +1인 카드를 손에서 공짜로 놓는다 → 비용 계단을 이어 가게 된다
- 1, 2, 3을 하나씩 되살리기 (카드, Gruesome Menagerie) · 무덤에서 비용 1, 2, 3인 생물을 하나씩 골라 → 함께 되살린다. 비용을 골고루 채워 두게 된다
- 죽으면 더 싼 생물이 대신 (카드, Rushed Rebirth) · 고른 생물이 이번 턴 죽으면 → 그보다 비용이 낮은 생물을 덱에서 찾아 놓는다
- 힘이 셋 다 다르면 되살리기 (카드, Redemption Choir) · 공격력이 서로 다른 생물이 셋 이상이면 → 비용 3 이하 카드를 무덤에서 되살린다
- 서로 다른 비용 수만큼 드로우 (카드, Sudden Insight / Lunar Insight) · 무덤이나 전장에 있는 비용 종류 수만큼 → 카드를 뽑는다. 비용이 겹치면 세지 않는다
- 비용 합 5까지 가져와 공짜로 쓰기 (카드, Dream Harvest) · 상대마다 비용 합이 5가 될 때까지 덱을 추방하고 → 이번 턴 그 카드들을 공짜로 쓴다
- 훔치게 두거나 네 장 비용만큼 맞거나 (카드, Ensnared by the Mara) · 상대가 자기 덱의 주문을 내가 공짜로 쓰게 하거나 → 덱 위 네 장의 비용 합만큼 피해를 받거나 고른다
- 몰래 고른 생물 중 가장 싼 것만 나온다 (카드, Stronghold Gambit) · 모두 손에서 한 장을 몰래 고르고 함께 공개해 → 비용이 가장 낮은 생물만 공짜로 나온다. 얼마나 욕심낼지 읽는 게임이다
- 무덤 비용 합 30으로 영구 표식 (카드, The Capitoline Triad) · 무덤에서 비용 합이 30 이상이 되도록 정해진 종류를 추방하면 → 내 생물이 모두 9/9가 되는 지울 수 없는 표식을 얻는다
- 비용 합이 4가 될 때까지 뒤집어 공짜 (카드, Improvisation Capstone) · 덱을 비용 합 4 이상이 될 때까지 추방하고 → 나온 주문을 모두 공짜로 쓴다. 싼 것이 이어지면 장수가 많다
- 더 싼 무작위 생물로 바꿔 준다 (카드, Fragment Reality) · 상대 카드를 추방하면 → 상대 덱에서 비용이 더 낮은 무작위 생물이 나온다
- 1부터 X까지 비용마다 하나씩 (카드, Ornate Imitations / Salvaged Imitations) · 비용 1, 2, 3에서 X까지 → 각 숫자의 무작위 카드를 하나씩 만들어 놓는다
- 공격마다 비용 +1 물건으로 교체 (카드, Iron Man, Titan of Innovation) · 공격할 때마다 보물을 얻고 마법물체 하나를 희생하면 → 비용이 1 높은 것을 덱에서 찾아 놓는다
- 비용 합 6 이하로 여럿 고르기 (카드, The Super Hero Civil War / The War in Heaven / Joshua, Phoenix's Dominant) · 비용 합이 정해진 값 이하가 되도록 생물을 골라 → 빼앗거나 되살린다. 큰 하나냐 작은 여럿이냐를 정한다
- 손패 수보다 싼 것, 비싼 것, 딱 같은 것 (카드, The Conundrum of Bowls) · 첫 장은 손패 수보다 싼 카드, 둘째 장은 비싼 카드를 찾고 → 셋째 장은 비용이 손패 수와 같은 주문을 공짜로 쓴다. 손패 수를 맞춰 가게 된다
- 손에서 비용이 겹치는 카드로 도박 (카드, Vault 21: House Gambit) · 손의 카드를 다섯 장까지 보여 → 비용이 같은 짝이 있는 카드마다 보물을 얻는다. 포커 같은 손 만들기다
- 버린 것과 비용이 같은 카드 찾기 (카드, Disciple of Deceit) · 이 생물이 탭에서 일어날 때마다 카드를 버려 → 비용이 똑같은 아무 카드나 찾는다. 덱에서 같은 비용끼리 짝을 짓게 한다
- 서로 다른 비용끼리만 되찾기 (카드, Seasons Past / Long Rest / Agadeem's Awakening) · 무덤에서 비용이 겹치지 않는 카드를 → 원하는 만큼 되돌린다. 비용 곡선이 고른 덱일수록 많이 얻고, Long Rest는 여덟 장 이상이면 생명도 처음 값으로 돌린다
- 딱 X 비용만 되살리기 (카드, Immortal Servitude / Fix What's Broken) · 비용이 정확히 X인 무덤 생물이 → 전부 돌아온다. 덱을 한 비용에 몰게 된다
- 합계 예산으로 여럿 되살리기 (카드, Patch Up / March from the Tomb / Call of the Death-Dweller / Legion's Chant) · 비용 합이 정해진 예산 안이면 → 무덤의 생물을 여러 장 고른다
- 전설이 죽으면 더 싼 전설이 온다 (카드, Havi, the All-Father) · 내 전설 생물이 죽을 때마다 → 비용이 더 낮은 전설 생물이 무덤에서 돌아온다. 큰 것부터 차례로 내려온다
- 희생물보다 2 비싼 것까지 (카드, Eldritch Evolution / Neoform) · 생물을 희생해 → 비용이 1이나 2 높은 생물을 덱에서 놓는다. 진화 사다리를 짜 둔다
- 3, 2, 1 비용을 하나씩 찾기 (카드, Firemind's Foresight) · 즉시 주문을 비용 3, 2, 1에서 → 한 장씩 찾는다. 정해진 콤보를 한 번에 모은다
- 비용 X인 것을 X장 찾기 (카드, Uncage the Menagerie) · 비용이 정확히 X인 서로 다른 생물을 → X장까지 찾는다
- 내 땅 수와 비용이 같은 카드 찾기 (카드, Settle the Wilds) · 땅을 하나 놓은 뒤 → 비용이 내 대지 수와 같은 카드를 찾는다. 다음 턴 딱 낼 수 있는 카드가 온다
- 합 13을 넘으면 꽝 (카드, Dance with Calamity) · 덱 위를 원하는 만큼 추방하다 멈춰 비용 합이 13 이하면 → 모두 공짜로 쓰고, 넘으면 전부 날린다. 블랙잭처럼 멈출 때를 고른다
- 뒤집힌 비용과 같은 전설을 불러온다 (카드, Gallery of Legends) · 덱에서 처음 나온 주문의 비용을 보고 → 그 비용의 전설 생물 이름을 직접 불러 복제를 한 턴 쓴다. 카드 지식이 곧 힘이다
- 죽으면 더 싼 후계자 (카드, Next of Kin) · 붙은 생물이 죽으면 비용이 더 낮은 생물을 손에서 공짜로 놓고 → 이 카드가 그 생물에게 다시 붙는다
- 특정 비용만 찾아오는 일꾼 (카드, Transit Mage / Brightglass Gearhulk / Conduit of Ruin) · 비용 4~5, 1 이하, 7 이상처럼 정해진 범위의 카드만 → 덱에서 찾는다
- 추방한 생물보다 2 비싼 무작위 생물 (카드, Fear of Change) · 들어오거나 죽을 때 내 생물을 추방하면 → 비용이 2 높은 무작위 생물이 나온다
- 상대가 비용을 맞히는 내기 (카드, The Seventh Doctor) · 공격할 때 손에서 한 장을 고르면 상대는 그 비용이 내 마법물체 수보다 큰지 맞히고 → 틀리면 내가 공짜로 쓴다. 손패로 하는 심리전이다

## 27. 상대의 카드를 무효로 하고 그 비용을 이용한다

검색어: 무효, 카운터 주문, 방해, 비용 조건, 보상

- 막고 그 비용만큼 보상 (카드, Mana Drain / Spell Swindle / Overwhelming Intellect / Access Denied / Mystic Genesis) · 상대 주문을 무효로 하면 → 그 비용만큼 다음 턴 마나, 보물, 카드, 토큰 같은 보상을 받는다. 비싼 주문을 기다렸다 막게 된다
- 막는 대신 상대에게 보상 (카드, An Offer You Can't Refuse / Illumination / Spellshift / Tibalt's Trickery) · 싸게 상대 주문을 무효로 하고 → 상대는 보물, 회복, 무작위 새 주문을 받는다
- 비용 범위가 정해진 방해 (카드, Mental Misstep / Disdainful Stroke / Prohibit / Disrupting Shoal) · 정해진 비용 이하, 이상, 또는 딱 그 숫자의 주문만 → 무효로 할 수 있다. 추가 비용으로 범위가 넓어지기도 한다
- 내 최고 비용까지만 막는다 (카드, Dispersal Shield) · 상대 주문 비용이 내 전장 최고 비용 이하면 → 무효로 한다
- 공짜로 쓴 주문만 막는다 (카드, Nix / Unravel) · 마나를 전혀 안 쓴 주문이면 무효로 하거나 → 제값보다 싸게 낸 주문이면 막으며 카드를 뽑는다. 편법 할인을 벌한다
- 비용만큼 더 내면 통과 (카드, Rethink / Power Sink) · 상대가 주문 비용만큼이나 X만큼 마나를 더 내지 못하면 → 무효가 된다. Power Sink는 남은 땅과 마나까지 모두 비운다
- 막고 같은 이름을 영구히 비싸게 (카드, Teferi's Contingency) · 주문을 무효로 하고 → 상대의 손, 덱, 무덤에 있는 같은 이름 카드가 전부 게임 내내 2 비싸진다
- 막으면 내 손이 영구히 싸진다 (카드, Absorb Energy) · 주문을 무효로 하면 → 손에서 같은 종류의 카드가 모두 계속 1 싸진다
- 막은 주문을 내가 쓴다 (카드, Spelljack / Thranduil's Decree) · 무효로 한 주문을 추방해 두고 → 나중에 내가 공짜로 쓴다
- 막고 내 카드 공짜 시전 (카드, Counterlash / Reinterpret / Counterpoint) · 주문을 무효로 하면 → 종류가 같거나 비용이 그 이하인 내 주문을 손이나 무덤에서 공짜로 쓴다
- 막고 비용이 같은 카드 받기 (카드, Kindred Denial / Expansive Reapplication) · 무효로 한 주문과 비용이 같은 카드를 → 덱에서 찾거나 새로 만든다
- 겨루기에 이겨야 마나 (카드, Scattering Stroke) · 주문을 막고 덱 위 카드로 상대와 겨뤄 이기면 → 다음 턴 그 주문 비용만큼 마나를 얻는다
- 싼 주문을 막으면 덤 (카드, Reject Imperfection / Sound the Trumpets) · 무엇이든 막되 → 막은 주문이 비용 2~3 이하였으면 추가 효과를 얻는다. 싼 것을 막는 손해를 메운다
- 막는 대신 가져와 쓴다 (카드, Guile) · 내가 주문을 무효로 할 때마다 → 대신 추방하고 내가 공짜로 쓴다
- 키운 힘만큼 요구하는 방해 (카드, Repulsive Mutation) · 생물을 X만큼 키운 뒤 → 상대가 내 최고 공격력만큼 마나를 내지 않으면 주문이 무효다
- X 주문 전용 방해 (카드, Frontline Medic) · 자신을 희생해 → 비용에 X가 든 주문을 마나 3을 내지 않으면 무효로 한다
- 생물이 들어오며 막고 가져온다 (카드, Transcendent Dragon) · 시전해서 냈으면 상대 주문을 무효로 하고 → 그 주문을 내가 공짜로 쓴다

## 28. 특정 행동에 반응하는 지속 효과

검색어: 트리거, 발동, 비용 5 이상, 주문을 쓸 때마다

- 비싼 생물을 쓰면 피해 (카드, Screamer-Killer) · 비용 5 이상 생물 주문을 쓸 때마다 → 원하는 대상에게 피해 5를 준다
- 큰 무색 주문은 공짜 주문 둘을 부른다 (카드, Zhulodok, Void Gorger) · 손에서 비용 7 이상 무색 주문을 쓰면 → 더 싼 주문을 덱에서 찾아 공짜로 쓰는 연쇄가 두 번 일어난다
- 추방된 곳에서 쓰면 비용만큼 피해 (카드, Passionate Archaeologist) · 추방 영역에서 주문을 쓸 때마다 → 그 비용만큼 상대가 피해를 받는다
- 마나를 내면 그만큼 자란다 (카드, Tyvar the Bellicose / Raggadragga, Goreguts Boss) · 마나 능력을 가진 내 생물이 → 낸 마나만큼 카운터를 얻거나 늘 +2/+2를 받는다. 마나 담당이 전투원이 된다
- 이 생물을 노리면 싼 생물 부활 (카드, Tethmos High Priest) · 내 주문으로 이 생물을 지정할 때마다 → 비용 2 이하 생물이 무덤에서 돌아온다
- 비싼 주문을 쓰면 드로우 (카드, Battle of Frost and Fire) · 이번 턴 비용 5 이상 주문을 쓸 때마다 → 두 장 뽑고 한 장 버린다
- 쓴 주문의 비용만큼 큰 토큰 (카드, Deekah, Fractal Theorist) · 일회성 주문을 쓰거나 복사할 때마다 → 그 비용만큼 큰 생물이 나온다
- 주문마다 보물 (카드, Storm-Kiln Artist) · 일회성 주문을 쓰거나 복사할 때마다 → 보물 하나가 나온다. 주문이 다음 주문 값을 댄다
- 주문 두 번째, 세 번째에 폭발 (카드, Ashling, Flame Dancer) · 한 턴에 주문을 쓸 때마다 손패를 바꾸고 → 둘째에는 전체 피해, 셋째에는 마나 넷을 준다
- 주문마다 덱 위를 1에 (카드, Jadzi, Oracle of Arcavios) · 주문을 쓸 때마다 덱 위를 공개해 땅이면 놓고 → 주문이면 마나 1로 쓸 수 있다. 그것이 또 다음을 부른다
- 비용이 10을 넘으면 큰 보상 (카드, Zaffai, Thunder Conductor / Prismari Apprentice) · 쓴 주문의 비용이 5 이상이면 생물을, 10 이상이면 피해 10까지 → 단계별로 보상이 얹힌다
- 때린 만큼 비싼 주문도 연쇄 (카드, Abaddon the Despoiler) · 이번 턴 상대들이 잃은 생명 이하 비용의 주문을 손에서 쓰면 → 더 싼 주문 하나를 덱에서 공짜로 데려온다. 때린 뒤에 쓰게 된다
- 정한 숫자의 주문을 상대가 쓰면 드로우 (카드, Nyota Uhura, Communications) · 숫자를 정해 두고 → 상대가 그 비용의 주문을 쓸 때마다 카드를 뽑는다. 상대 덱의 비용을 읽는 놀이다
- 비싼 주문마다 공짜 하나 (카드, Imoti, Celebrant of Bounty / TARDIS Bay) · 비용 6 이상 주문이나 턴 첫 주문을 쓰면 → 더 싼 주문 하나가 덱에서 공짜로 따라온다
- 손 밖에서 쓴 비용만큼 피해 (카드, Keeper of Secrets) · 손이 아닌 곳에서 주문을 쓸 때마다 → 그 비용만큼 상대에게 피해를 준다
- 다음 주문의 비용만큼 성장 (카드, Ride the Avalanche) · 이번 턴 다음 주문을 상대 턴에도 쓸 수 있게 하고 → 그 주문을 쓰면 비용만큼 생물에 카운터를 놓는다
- 주문과 비용이 같은 생물 회수 (카드, Krile Baldesion) · 비생물 주문을 쓸 때 → 비용이 똑같은 생물을 무덤에서 손으로 가져온다. 비용 짝을 맞춘 덱을 짠다
- 큰 생물이 나오면 무덤에서 돌아와 붙는다 (카드, Dragon Scales) · 비용 6 이상 생물이 들어오면 → 무덤의 이 마법진이 그 생물에게 붙어 돌아온다
- 숨긴 숫자에 걸린 주문을 복사 (카드, Ominous Lockbox) · 숫자를 정해 두고 상대가 그 비용의 주문을 쓰면 → 이 카드를 희생해 그 주문을 복사한다
- 비싼 카드를 놓으면 덱 전체가 큰다 (카드, Network Marauder) · 비용 3 이상 마법물체가 들어올 때마다 → 내 기계 생물 카드가 어디에 있든 영구히 +1/+1

## 29. 기다리면 나오거나 시간이 지나면 커진다

검색어: 시간 카운터, 예약, 카운트다운, 누적, 시간 압박

- 비용만큼 기다리고 공짜 (카드, Talon Gates) · 손의 카드를 비용 수만큼 시간 카운터를 얹어 추방하면 → 매 턴 하나씩 줄고 다 없어지면 공짜로 나온다. 마나 대신 턴을 낸다
- 여덟 턴 뒤 한꺼번에 여덟 개 (카드, Replicating Ring) · 매 턴 카운터가 쌓여 여덟이 되면 → 마나를 내는 반지 여덟 개가 생긴다
- 녹이 슬어 싼 것부터 부서진다 (카드, Corrosion) · 매 턴 상대 마법물체마다 녹 카운터가 하나씩 쌓이고 → 비용이 카운터 수 이하가 되면 파괴된다
- 점점 커지는 보물과 피해 (카드, Descent into Avernus) · 매 턴 카운터가 둘씩 늘고 → 모두 그 수만큼 보물을 받고 그만큼 피해도 받는다. 모두의 마나가 폭발하며 끝이 다가온다
- 카운터를 모아 그만큼 센 생물 훔치기 (카드, Legacy's Allure) · 매 턴 보물 카운터를 하나씩 얹다가 이 카드를 희생하면 → 공격력이 카운터 수 이하인 생물을 빼앗는다. 언제 거둘지 고민하고 상대는 그 전에 부수려 한다
- 카드를 시간표에 올리기 (카드, The Wedding of River Song) · 나와 상대가 손의 카드를 비용만큼 시간 카운터를 얹어 추방하고 → 카운터가 다 빠지면 공짜로 쓴다
- 미리 두 턴에 나눠 내기 (카드, Edgin, Larcenous Lutenist) · 손의 카드를 마나를 조금 내고 뒷면으로 추방해 두면 → 다음 턴부터 원래보다 2 싸게 쓴다
- 다섯 장을 비용만큼 기다리게 하기 (카드, The Parting of the Ways / The Eleventh Doctor) · 덱 위나 손의 카드를 비용만큼 시간 카운터를 얹어 추방하면 → 다 줄었을 때 공짜로 나온다
- 매 턴 한 장씩 더 깊이 본다 (카드, Wilfred Mott) · 시간 카운터가 매 턴 하나 늘고 → 그 수만큼 덱을 보아 비용 3 이하 카드를 놓는다
- 싼 것 하나 비싼 것 하나, 다음 턴까지 (카드, Perilous Iteration) · 비용 2 이하 하나와 3 이상 하나를 찾되 → 다음 내 턴 끝에 안 썼으면 버린다
- 찾은 주문을 세 턴 뒤 공짜 (카드, Sibylline Soothsayer) · 덱에서 비용 3 이상 카드를 처음 만나면 → 시간 카운터 셋으로 예약되어 세 턴 뒤 공짜로 나온다
- 계획 다섯이 차면 공짜 시전 (카드, Doom Reigns Supreme / Glorious Purpose) · 계획 카운터가 다섯이나 여섯이 되면 희생되며 → 상대나 내 덱 위에서 주문을 둘 또는 전부 공짜로 쓴다

## 30. 카드 자체를 영구히 바꾼다

검색어: 영구 변화, 손패 개조, 영구 할인, 영구 할증, 덱에 심기

- 손에 있는 동안 계속 싸진다 (카드, Fearsome Whelp / Blooming Cactusfolk / Fuel Tank Feaster) · 매 턴 손의 카드들이 → 게임 내내 남는 1 할인을 받는다. 오래 쥐고 있을수록 싸다
- 덱 속 땅을 영구 강화 (카드, Vigorous Farming) · 매 턴 덱에서 가장 위에 있는 대지가 → 앞으로 계속 마나 하나를 더 내게 된다
- 고쳐서 덱 위 두 번째에 넣기 (카드, Richlau, Headmaster) · 마나 1을 내면 무덤의 마법물체를 영구히 싸고 크게 고쳐 → 덱 위에서 두 번째에 넣는다
- 내 싼 카드에 영구 자해 (카드, Painful Bond) · 싸게 두 장을 뽑는 대신 → 손의 비용 3 이하 카드가 쓸 때마다 생명 1을 잃게 영구히 바뀐다
- 싼 것을 치우되 느리고 비싸게 돌려준다 (카드, Divine Purge) · 비용 3 이하를 모두 추방하고 → 주인은 계속 다시 낼 수 있지만 영구히 2 비싸고 눕혀서 나온다
- 손에서 보여줄 때마다 영구 할인 (카드, Karlov's Crossbow) · 내 턴 초에 이 카드를 손에서 공개하면 → 남은 게임 동안 같은 이름이 1씩 싸진다. 기다릴수록 싸다
- 내 싼 생물 전부에 영구 강화 (카드, Naktamun Shines Again) · 비용 2 이하인 내 모든 생물 카드가 → 덱, 손 어디에 있든 게임 내내 공격력 1을 더 갖는다
- 싼 결과가 나오면 비싸져서 돌아온다 (카드, Plunderer's Prize) · 비용 X 이하 물건을 무작위로 놓는데 X보다 싼 것이 나왔으면 → 이 주문이 영구히 1 비싸지며 손으로 돌아와 다시 쓸 수 있다
- 손 전체를 영구히 싸게 (카드, Discover the Formula) · 세 장을 찾고 → 손의 땅 아닌 카드가 모두 게임 내내 1 싸진다
- 상대 카드를 5짜리로 바꾼다 (카드, Thought Partition) · 상대 손을 보고 한 장을 골라 → 비용을 영구히 5로 바꾼다. 싼 핵심 카드를 느리게 만든다
- 내 색 수만큼 찾고 그만큼 할인 (카드, Circadian Struggle / Wildvine Pummeler) · 내 전장에 있는 색의 가짓수만큼 → 카드를 찾고 그 카드들이 영구히 싸지거나, 주문이 바로 싸진다
- 덱에 공짜 카드를 심는다 (카드, Mine Security) · 들어올 때 덱 위 여덟 장 어딘가에 강한 생물을 섞어 넣고 → 그 카드는 공짜로 쓸 수 있다
- X가 든 내 카드 전부 할인 (카드, Scalar Scholar / Topsoil Turner) · 들어올 때 비용에 X가 있는 내 모든 카드가 영구히 1 싸지거나 → 손의 숲 카드가 마나를 둘씩 내게 바뀐다

## 31. 카드를 복사한다

검색어: 복사, 복제, 새겨 두기, 반복

- 상대 도구의 능력 빌리기 (카드, Grell Philosopher) · 내 턴 시작마다 상대 마법물체를 지정하면 → 내 특정 종족 생물들이 그 물건의 능력을 턴 끝까지 쓰고, 파란 마나를 아무 색처럼 낼 수 있다
- 새겨 둔 주문을 매 턴 복사 (카드, Panoptic Mirror / Signature Spells) · 이 카드에 추방해 둔 주문을 → 매 턴 복사해 공짜로 쓴다
- 싼 주문만 복사 (카드, Expansion) · 비용 4 이하의 일회성 주문을 → 복사하고 대상을 새로 고른다
- 부순 것을 복제해 한 턴 쓰기 (카드, Flames of Moradin) · 마법물체를 부수면 → 그 복제가 손에 들어와 마나 하나로 쓸 수 있고 턴 끝에 희생된다
- 무덤 주문을 복사해 공짜 (카드, Mizzix's Mastery / Mnemonic Deluge / Spelltwine / Flawless Forgery) · 내 무덤이나 상대 무덤의 일회성 주문을 추방하고 → 복사본을 한 번에서 세 번까지 공짜로 쓴다. 비싼 주문을 미리 버려 두게 된다
- 때릴 때마다 같은 주문 반복 (카드, Surge to Victory) · 무덤 주문을 추방해 그 비용만큼 내 생물의 공격력을 올리고 → 이번 턴 때린 생물마다 그 주문을 복사해 쓴다
- 이번 턴 버려진 카드만 재현 (카드, Reenact the Crime) · 아무 무덤이든 이번 턴에 들어간 카드면 → 복사해 공짜로 쓴다. 때를 맞춰야 한다
- 내 생물 종족 수만큼 복사 (카드, Infinite Diversity / Starfleet Academy) · 내 생물들의 서로 다른 종족 수만큼 → 무덤 주문을 복사해 쓰거나 마나를 얻는다. 한 종족 덱과 반대로 섞게 만든다
- 싼 주문을 새겨 반복 (카드, Isochron Scepter) · 비용 2 이하의 즉시 주문을 손에서 추방해 → 이 물건에 새겨 둔다. 새긴 카드가 물건의 기능을 정한다
- 놓고 작은 복제도 하나 (카드, Three Tree Battalion) · 싼 생물을 덱에서 놓고 → 1/1로 줄어든 같은 카드가 하나 더 나온다
- 다음 싼 주문 하나 복사 (카드, Reflective Rimekin / Dual Strike / Gadwick's First Duel) · 다음에 쓰는 비용 3~4 이하 일회성 주문을 → 자동으로 복사한다

## 32. 주사위와 무작위, 숨긴 선택이 결과를 정한다

검색어: 주사위, 무작위, 투표, 비밀 선택, 더미 나누기

- 주사위로 정하는 시전 조건 (카드, Gale's Redirection) · 주문을 추방하고 20면 주사위를 굴려 → 낮게 나오면 아무 색 마나로 제값을 내고, 높게 나오면 공짜로 그 카드를 쓸 수 있다
- 주사위로 정하는 보물 수 (카드, Hoarding Ogre / Treasure Chest / Herald of Hadar) · 20면 주사위 결과 구간에 따라 → 보물을 1개, 2개, 3개처럼 다르게 받는다
- 주사위로 복사 비용이 바뀌는 주문책 (카드, Wizard's Spellbook) · 추방해 둔 주문을 놓고 주사위를 굴려 → 중간이면 한 장을 복사해 마나 1로 쓰고, 최고값이면 지금까지 모은 주문 전부를 복사해 공짜로 쓴다
- 15 이상이면 되찾고 회복 (카드, Song of Inspiration) · 주사위가 높게 나오면 → 고른 무덤 카드를 손으로 가져오고 그 카드들의 비용 합만큼 생명점을 얻는다
- 눈마다 마나 색이 다른 상자 (카드, Jack-in-the-Mox) · 주사위를 굴려 → 나온 눈에 배정된 색의 마나를 얻는다
- 주사위로 정하는 마나 폭발 (카드, "Name Sticker" Goblin) · 들어올 때 굴린 눈의 구간에 따라 → 한 번에 얻는 마나 양이 달라진다
- 무작위 카드 이름을 부른다 (카드, Discord, Lord of Disharmony) · 매 턴 게임 전체에서 무작위 카드 이름이 정해지고 → 다음 턴 끝까지 그 카드의 복사본을 아무 마나로 쓸 수 있다
- 비밀 숫자로 맞을 각오 겨루기 (카드, Itazura, Lingering Wick) · 상대들이 몰래 숫자를 정하고 가장 큰 숫자를 쓴 사람이 → 그만큼 피해를 받고 세 장 중 하나를 공짜로 쓴다. 나는 나머지 하나를 갖는다
- 네 장 모이면 무작위 공짜 시전 (카드, River Song's Diary) · 추방해 둔 카드가 넷 이상이면 매 턴 → 무작위 한 장을 공짜로 쓴다
- 정해진 목록에서 무작위 복사 (카드, Mysterious Confluence / Jund 'Em Out) · 정해진 카드 목록 중 무작위 한 장이 만들어져 → 공짜로 쓴다
- X+1 비용의 무작위 카드 (카드, Rootha, Ardent Artisan) · 정한 X보다 비용이 1 큰 마법물체를 → 무작위로 만들어 전장에 놓는다
- 투표로 나뉘는 보상 (카드, Tivit, Seller of Secrets / Fateful Tempest) · 모두가 둘 중 하나에 투표해 → 표마다 단서나 보물, 또는 비용 합 피해나 쓸 수 있는 카드가 쌓인다. 누가 어디에 던져도 나는 이득이다
- 앞면 더미와 뒷면 더미 (카드, Abstract Performance) · 덱에서 네 장은 가리고 네 장은 펼쳐 두 더미를 만들면 상대가 하나를 버리게 하고 → 나는 남은 더미에서 하나를 공짜로 쓰고 나머지를 갖는다
- 각자 하나를 다른 주문으로 (카드, Guff Rewrites History) · 플레이어마다 카드 하나를 덱에 섞고 → 덱에서 처음 나온 주문을 공짜로 쓰게 한다
- 무작위 무덤의 무작위 생물, 비용만큼 자해 (카드, Call from the Grave) · 아무 무덤에서 무작위 생물을 되살려 내 편으로 삼고 → 그 비용만큼 내가 다친다
- 주사위 둘을 두 효과에 나누기 (카드, Reckless Endeavor / Arcane Endeavor) · 주사위 둘을 굴려 하나는 피해나 드로우에, 다른 하나는 보물이나 공짜 시전 상한에 → 직접 배정한다
- 주사위 합이 되찾는 예산 (카드, Pair o' Dice Lost) · 주사위 둘의 합 이하로 비용을 맞춰 → 무덤 카드를 원하는 만큼 손으로 되돌린다
- 멋짐 100%가 되면 마나 폭발 (카드, Rainbow Dash) · 쌓은 멋짐 수치가 100% 이상일 때 → 다섯 색 마나와 카드를 얻고 수치가 처음으로 돌아간다
- 행운 카운터 여섯이면 상품 (카드, Pick-a-Beeble) · 찾아갈 때마다 주사위만큼 행운이 쌓이고 보물을 하나 받으며 → 여섯이 차면 보물 둘을 더 받고 놀이기구가 바뀐다
- 이름 스티커의 모음 수만큼 마나 (카드, _____ Goblin) · 들어올 때 이름 스티커를 붙이고 → 서로 다른 모음 글자 수만큼 마나를 얻는다

## 33. 덱을 짤 때 지키는 규칙과 다른 승리 조건

검색어: 덱 구성 제한, 동료, 승리 조건, 수집

- 덱의 비용 규칙을 지키면 동료 (카드, Lurrus of the Dream-Den / Gyruda, Doom of Depths / Obosh, the Preypiercer / Keruga, the Macrosage / Jegantha, the Wellspring) · 시작 덱이 비용 2 이하만, 짝수만, 홀수만, 3 이상만, 같은 색 기호가 겹치지 않는 카드만 같은 조건을 지키면 → 이 생물을 덱 밖의 추가 동료로 쓸 수 있다
- 지휘관이 덱 규칙을 어기게 한다 (카드, Maular, the Next Evolution) · 이 지휘관의 덱에는 → 색 제한을 무시하고 비용 7 이상 생물과 아무 기본 땅을 넣을 수 있다
- 보물 열 개면 승리 (카드, Revel in Riches) · 내 턴 시작에 보물을 열 개 이상 가지고 있으면 → 게임을 이긴다. 쓸지 모을지 고민하게 한다
- 물건 서른 개면 승리 (카드, Knuckles the Echidna) · 내 턴 시작에 마법물체가 서른 개 이상이면 → 게임을 이긴다. 보물도 하나로 센다
