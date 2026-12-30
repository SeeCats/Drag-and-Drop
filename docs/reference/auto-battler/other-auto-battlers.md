# 그 밖의 오토배틀러 — 구성요소 모음

다른 게임의 사례를 찾아보기 위한 자료다. 이 게임(KCUPDH)의 규칙이 아니다. Super Auto Pets, Storybook Brawl, Mechabellum, Backpack Battles, 체스러쉬를 담았다. The Bazaar는 `the-bazaar.md`에 따로 있다.

**출처** (2026-12-28에 읽음)
- Super Auto Pets: GitHub의 bencoveney/super-auto-pets-db(2022년 5월, 펫과 음식의 효과 문구와 턴 표), koisland/SuperAutoTest(2023년 10월, 능력을 옮긴 코드와 장난감, 음식), JerHowden/sapdoku(2025년 3월, 펫 450종의 팩, 등급, 발동 조건, 분류)
- Storybook Brawl: GitHub의 SBBTracker/SBBTracker(캐릭터, 영웅, 주문, 보물 이름표)와 SBBTracker/SBBBattleSim(전투 효과를 옮긴 코드)
- Mechabellum: 나무위키의 메카벨룸 본문과 유닛, 전문가, 장비, 스킬, 4인 난투, 공간 균열, 생존 모드, 성간 원정 문서. 상성은 progameguides.com 〔웹 요약〕
- Backpack Battles: 나무위키의 본문과 레인저, 리퍼, 파이로맨서 문서. 배합은 progameguides.com 〔웹 요약〕
- 체스러쉬: zathong.com의 시너지 목록, touchtapplay.com의 영웅 목록, levelwinner.com과 gamezebo.com의 안내 〔웹 요약〕
- Super Auto Pets의 아레나, 전략, 1등급 펫 대조: 나무위키

이름은 자료에 나온 그대로다. 나무위키에서 온 것은 한국어, 나머지는 영어다. 문장은 새로 썼다.

**빠진 것**
- Super Auto Pets는 펫 450종을 모두 적었지만 273종은 능력 본문을 찾지 못해 발동 조건과 분류만 있다. Golden Pack 대부분, Unicorn Pack 전부, Custom Pack 대부분이 여기에 든다. 나무위키 펫 문서도 1등급 위로는 거의 비어 있다.
- Storybook Brawl은 전투 모의실험 코드라서 상점에서만 작동하는 효과와 영웅 대부분의 능력이 없다.
- Mechabellum은 실험형 유닛 일부의 능력이 문서에 비어 있다. 공간 균열의 전용 장비는 이름 목록만 있어 항목으로 만들지 않았다. 유닛의 체력, 공격력, 사거리 수치는 뺐다.
- Backpack Battles는 버서커, 메이지, 모험가, 엔지니어, 공용 아이템 문서가 없다. 버서커와 파이로맨서의 배합 결과 열셋은 효과를 확인하지 못했다. 파이로맨서의 보조 직업 아이템은 이름만 있다.
- 체스러쉬는 나무위키 문서가 없다. 영웅 능력은 한 줄 요약뿐이고 Warrior, Sorcerer 시너지의 효과와 Olympian의 효과, 장비 목록이 없다.

**읽는 법**
`이름 (종류, 게임, 등급이나 재료, 팩이나 종족) · 조건 → 효과`.

---

## 1. Super Auto Pets: 한 줄로 선 펫이 맨 앞끼리 부딪친다

검색어: 턴, 상점 단계, 목숨, 팩, 줄 세우기

- 상점 단계 (규칙, Super Auto Pets) · 두 턴마다 한 단계씩 오른다. 11턴에 6단계다 → 새 등급의 펫과 음식이 나오고 상점 칸이 는다. 펫 칸은 셋에서 다섯, 음식 칸은 하나에서 둘이 된다
- 한 턴의 돈 (규칙, Super Auto Pets) · 턴마다 10골드가 기본이다 → 남긴 골드를 다음 턴으로 넘기는 일은 따로 그 능력을 가진 펫이 맡는다
- 패배의 값 (규칙, Super Auto Pets) · 지면 목숨을 잃는다 → 1~2턴은 1, 3~4턴은 2, 5턴부터 3으로 커진다
- 레벨업 보상 (규칙, Super Auto Pets) · 펫의 레벨이 오르면 → 지금보다 한 단계 높은 등급의 펫이 상점에 나온다. 먼저 합치면 앞선 등급을 일찍 본다
- 줄 세우기 (규칙, Super Auto Pets) · 펫은 한 줄로 서고 맨 앞끼리 부딪친다 → 앞, 뒤, 양옆이라는 자리만으로 능력이 이어진다
- 얼리기 (규칙, Super Auto Pets) · 상점의 펫과 음식을 얼리면 → 새로고침과 턴이 지나도 남는다
- 팩 (규칙, Super Auto Pets) · 쓸 수 있는 펫의 묶음을 팩으로 고른다 → Turtle, Puppy, Star, Golden, Unicorn, Custom이 있고 팩마다 특전, 딸기, 트럼펫, 마나 같은 고유 자원이 다르다
- 트럼펫 (규칙, Super Auto Pets) · Golden Pack의 자원이다 → 펫이 쓰러지며 모으고 다른 펫이 그 수를 써서 능력을 낸다
- 마나 (규칙, Super Auto Pets) · Unicorn Pack의 자원이다 → 펫이 모아 두었다가 능력에 쓴다. 자료에는 마나를 얻을 때 발동하는 펫이 있다고만 적혀 있다

#### 아레나와 전략

- 투기장 (규칙, Super Auto Pets) · 열 번 이기면 성공하고 하트를 모두 잃으면 끝난다. 난도는 보통, 어려움, 매우 어려움이다 → 같은 턴까지 온 상대 가운데 승수가 비슷한 사람과 먼저 붙는다. 가장 높은 난도에서는 승수가 높은 상대가 먼저 잡힌다
- 저주 (규칙, Super Auto Pets) · 켜면 3턴부터 두 턴마다 벌칙을 주는 장난감을 받는다 → 장난감이지만 장난감과 엮이는 능력은 발동하지 않는다
- 리본 (규칙, Super Auto Pets) · 펫을 3레벨로 만든 채 열 번 이기면 그 펫의 리본을 받는다 → 저주를 켜면 2레벨 이상이어도 파란 리본을 따로 준다
- 상대에게 넘기는 펫 (규칙, Super Auto Pets) · 쥐가 쓰러지면 더러운 쥐가 상대 쪽에 생기고 → 뻐꾸기는 적이 쓰러질 때 상대 쪽에 새끼 뻐꾸기를 넣는다. 그래서 이 둘의 리본은 얻기가 매우 어렵다
- 스케일러 (전략, Super Auto Pets) · 능력치를 올리는 펫을 모은다. 전투 중에 오르는 펫도 쓴다 → 음식과 특전에 덜 기대어 안정적이다
- 순환 (전략, Super Auto Pets) · 사거나 팔 때 이득인 펫을 계속 사고팔아 → 남는 서너 마리를 키운다. 자리 하나를 사고파는 데 비워 둔다
- 먹이 (전략, Super Auto Pets) · 음식을 먹으면 발동하는 펫, 음식을 싸게 하거나 효과를 키우는 펫을 모아 → 음식 하나의 값어치를 끌어올린다
- 소환형 (전략, Super Auto Pets) · 쓰러지며 다른 펫을 남기는 펫과 소환된 펫을 키우는 펫을 엮어 → 다섯 자리보다 많은 수로 싸운다
- 슈팅형 (전략, Super Auto Pets) · 부딪치지 않고 피해를 쏘는 펫에 그 피해를 키우는 펫을 붙여 → 상대를 골라 쓰러뜨린다
- 네시? (숨은 요소, Super Auto Pets) · 네시가 쓰러지며 남기는 펫이다. 상점에서 다시 쓰러뜨리면 의족이라는 음식이 나온다 → 사면 투기장 목표가 열두 번 승리로 늘고 모비 딕을 얻을 수 있게 된다

## 2. Super Auto Pets: 능력을 확인한 펫

검색어: 펫, 유닛, 쓰러질 때, 소환, 다칠 때, 팔 때

#### 1등급

- Ant (펫, Super Auto Pets, 1등급, Turtle Pack) · 쓰러지면 → 무작위 아군 하나의 공격과 체력이 오른다
- Beaver (펫, Super Auto Pets, 1등급, Turtle Pack/Puppy Pack) · 팔면 → 무작위 아군 둘의 체력이 오른다
- Cricket (펫, Super Auto Pets, 1등급, Turtle Pack) · 쓰러지면 → 약한 좀비 귀뚜라미를 남긴다
- Duck (펫, Super Auto Pets, 1등급, Turtle Pack/Puppy Pack) · 팔면 → 지금 상점에 있는 펫들의 체력이 오른다
- Fish (펫, Super Auto Pets, 1등급, Turtle Pack) · 레벨이 오르면 → 아군들의 공격과 체력이 오른다. 2022년에는 전원, 이후에는 둘이다
- Horse (펫, Super Auto Pets, 1등급, Turtle Pack) · 아군이 소환되면 → 그 아군의 공격이 그 전투 동안 오른다
- Mosquito (펫, Super Auto Pets, 1등급, Turtle Pack) · 전투가 시작되면 → 무작위 적에게 피해를 준다. 레벨만큼 여럿을 쏜다
- Otter (펫, Super Auto Pets, 1등급, Turtle Pack) · 사면 → 무작위 아군을 강화한다. 레벨만큼 여럿을 강화한다
- Pig (펫, Super Auto Pets, 1등급, Turtle Pack) · 팔면 → 골드를 더 받는다
- Chinchilla (펫, Super Auto Pets, 1등급, Puppy Pack) · 팔면 → 충성스러운 친칠라를 대신 남긴다
- Moth (펫, Super Auto Pets, 1등급, Puppy Pack) · 전투가 시작되면 → 맨 앞 아군의 공격이 오른다
- Marmoset (펫, Super Auto Pets, 1등급, Star Pack) · 팔면 → 상점을 공짜로 새로고침할 기회를 얻는다
- Frilled Dragon (펫, Super Auto Pets, 1등급, Custom Pack) · 아군이 쓰러질 때마다 → 자신의 공격과 체력이 오른다. (이전 버전) 전투가 시작되면 → 쓰러질 때 능력이 있는 아군 수만큼 자신이 강해진다
- Beetle (펫, Super Auto Pets, 1등급, Puppy Pack) · 먹이를 먹으면 → 상점 맨 왼쪽 펫의 체력이 오른다. (이전 버전) 전투가 시작되면 → 스스로 특전을 얻는다. 레벨에 따라 꿀, 고기뼈, 마늘로 바뀐다
- Bluebird (펫, Super Auto Pets, 1등급, Puppy Pack) · 턴을 끝내면 → 무작위 아군의 공격이 오른다. 2022년에는 맨 왼쪽 아군이었다
- Chipmunk (펫, Super Auto Pets, 1등급, Golden Pack/Puppy Pack) · 팔면 → 음식 상점을 비우고 자기가 가진 특전 음식을 할인가로 채운다. 특전을 옮기는 역할이다
- Ferret (펫, Super Auto Pets, 1등급, Puppy Pack) · 사면 → 전용 장난감을 준다
- Gecko (펫, Super Auto Pets, 1등급, Puppy Pack) · 전투가 시작될 때 장난감이 있으면 → 자신이 강해진다
- Ladybug (펫, Super Auto Pets, 1등급, Puppy Pack) · 아군이 특전을 얻으면 → 자신의 능력치가 오른다. 2022년에는 음식을 살 때마다였다
- Cockroach (펫, Super Auto Pets, 1등급, Star Pack) · 턴이 시작되면 → 지금 상점 단계에 맞춰 공격이 오른다. 문서의 문구가 뚜렷하지 않다. (이전 버전) 턴이 시작되면 → 상점 단계에 맞춰 자신이 달라진다
- Duckling (펫, Super Auto Pets, 1등급, Custom Pack) · 팔면 → 상점 맨 앞 펫이 강해진다
- Frog (펫, Super Auto Pets, 1등급, Star Pack) · 전투가 시작되면 양옆 아군의 능력치를 맞바꾼다 → 레벨이 오르면 발동하는 때가 판매, 턴 종료로 바뀐다
- Hummingbird (펫, Super Auto Pets, 1등급, Star Pack) · 전투가 시작되면 → 딸기를 가진 아군이 강해진다
- Kiwi (펫, Super Auto Pets, 1등급, Star Pack) · 팔면 → 딸기를 가진 아군이 강해진다
- Mouse (펫, Super Auto Pets, 1등급, Star Pack) · 팔면 → 음식 상점을 공짜 사과로 바꾼다. 레벨이 오르면 사과가 좋아진다
- Pillbug (펫, Super Auto Pets, 1등급, Star Pack) · 상점 단계가 오르면 → 뒤의 두 아군이 강해진다
- Bulldog (펫, Super Auto Pets, 1등급, Golden Pack) · 공격하고 나면 → 공격력이 자기 체력과 같아지고 조금 더 오른다
- Cone Snail (펫, Super Auto Pets, 1등급, Golden Pack) · 전투가 시작되면 → 바로 뒤 아군의 체력이 오른다
- Goose (펫, Super Auto Pets, 1등급, Golden Pack) · 전투가 시작되면 → 맨 앞 적의 공격을 깎는다
- Groundhog (펫, Super Auto Pets, 1등급, Golden Pack) · 쓰러지면 → 트럼펫을 얻는다
- Magpie (펫, Super Auto Pets, 1등급, Golden Pack) · 턴을 끝내면 → 남은 골드 일부를 다음 턴으로 넘긴다
- Opossum (펫, Super Auto Pets, 1등급, Golden Pack) · 팔면 → 상점에서 쓰러질 때 능력이 있는 펫을 강화한다
- Pied Tamarin (펫, Super Auto Pets, 1등급, Golden Pack) · 쓰러질 때 트럼펫이 있으면 → 하나를 써서 무작위 적에게 피해를 준다
- Silkmoth (펫, Super Auto Pets, 1등급, Golden Pack) · 앞의 아군이 다치면 → 그 아군의 체력을 올린다. 전투당 횟수가 정해져 있다

#### 2등급

- Crab (펫, Super Auto Pets, 2등급, Turtle Pack) · 전투가 시작되면 → 가장 튼튼한 아군의 체력을 비율로 베낀다
- Flamingo (펫, Super Auto Pets, 2등급, Turtle Pack) · 쓰러지면 → 뒤의 두 아군이 강해진다
- Hedgehog (펫, Super Auto Pets, 2등급, Turtle Pack) · 쓰러지면 → 적과 아군 모두에게 피해를 준다
- Kangaroo (펫, Super Auto Pets, 2등급, Turtle Pack) · 앞의 아군이 공격하면 → 자신이 강해진다
- Peacock (펫, Super Auto Pets, 2등급, Turtle Pack) · 다치면 → 공격이 오른다
- Rat (펫, Super Auto Pets, 2등급, Turtle Pack) · 쓰러지면 → 상대 맨 앞에 더러운 쥐를 보낸다. 쥐는 상대 편에서 싸우지만 앞의 아군을 해친다
- Snail (펫, Super Auto Pets, 2등급, Turtle Pack) · 지난 전투에서 졌으면 → 턴을 끝낼 때 아군이 강해진다. 2022년에는 살 때였다
- Spider (펫, Super Auto Pets, 2등급, Turtle Pack) · 쓰러지면 → 3등급 펫 하나가 작은 몸으로 나온다
- Swan (펫, Super Auto Pets, 2등급, Turtle Pack) · 턴이 시작되면 → 골드를 더 받는다
- Worm (펫, Super Auto Pets, 2등급, Turtle Pack) · 턴이 시작되면 → 상점에 더 좋은 사과가 싸게 들어온다. 2022년에는 음식을 먹으면 자신이 커졌다
- Frigatebird (펫, Super Auto Pets, 2등급, Puppy Pack/Custom Pack) · 아군이 해로운 상태에 걸리면 → 지워 준다. 횟수가 정해져 있다
- Shrimp (펫, Super Auto Pets, 2등급, Puppy Pack/Custom Pack) · 아군을 팔 때마다 → 무작위 아군의 체력이 오른다
- Toucan (펫, Super Auto Pets, 2등급, Puppy Pack/Custom Pack) · 쓰러지면 → 자기 특전을 뒤의 아군에게 물려준다
- Wombat (펫, Super Auto Pets, 2등급, Custom Pack) · 전투가 시작되면 → 가장 등급이 높은 적의 쓰러짐 능력을 베낀다
- Bat (펫, Super Auto Pets, 2등급, Puppy Pack) · 전투가 시작되면 → 무작위 적을 약하게 만든다
- Dromedary (펫, Super Auto Pets, 2등급, Puppy Pack) · 턴이 시작되면 → 상점의 펫이 강해진다
- Tabby Cat (펫, Super Auto Pets, 2등급, Puppy Pack) · 특전을 얻으면 → 그 전투 동안 아군의 공격이 오른다
- Atlantic Puffin (펫, Super Auto Pets, 2등급, Star Pack) · 딸기를 가진 아군이 많을수록 → 무작위 적에게 여러 번 피해를 준다
- Dove (펫, Super Auto Pets, 2등급, Star Pack) · 쓰러지면 → 딸기를 가진 아군 둘이 강해진다
- Guinea Pig (펫, Super Auto Pets, 2등급, Star Pack) · 사면 → 자기 복제를 하나 더 준다
- Iguana (펫, Super Auto Pets, 2등급, Star Pack) · 적이 소환되거나 밀려나면 → 그 적에게 피해를 준다
- Jellyfish (펫, Super Auto Pets, 2등급, Star Pack) · 아군의 레벨이 오르면 → 자신이 강해진다
- Koala (펫, Super Auto Pets, 2등급, Star Pack) · 아군이 다치면 → 능력을 발동한다. 전투당 횟수가 정해져 있다
- Panda (펫, Super Auto Pets, 2등급, Star Pack/Custom Pack) · 전투가 시작되면 → 앞 아군에게 자기 능력치를 비율로 주고 자신은 쓰러진다
- Salamander (펫, Super Auto Pets, 2등급, Star Pack) · 전투 시작에 능력이 있는 펫을 사면 → 자신이 강해진다
- Seahorse (펫, Super Auto Pets, 2등급, Star Pack/Custom Pack) · 전투가 시작되면 → 맨 뒤의 적을 앞으로 끌어낸다
- Stork (펫, Super Auto Pets, 2등급, Star Pack) · 쓰러지면 → 지금보다 한 단계 낮은 등급의 무작위 펫이 나온다
- Yak (펫, Super Auto Pets, 2등급, Star Pack/Custom Pack) · 턴을 끝낼 때 → 체력을 조금 잃고 대신 능력치를 얻는다

#### 3등급

- Badger (펫, Super Auto Pets, 3등급, Turtle Pack) · 쓰러지면 → 양옆 모두에게 자기 공격만큼 피해를 준다. 뒤의 아군도 맞는다
- Camel (펫, Super Auto Pets, 3등급, Turtle Pack) · 다치면 → 바로 뒤 아군이 강해진다
- Dodo (펫, Super Auto Pets, 3등급, Turtle Pack) · 전투가 시작되면 → 자기 공격의 일부를 앞 아군에게 더한다
- Dog (펫, Super Auto Pets, 3등급, Turtle Pack) · 아군이 소환되면 → 자신이 강해진다
- Dolphin (펫, Super Auto Pets, 3등급, Turtle Pack) · 전투가 시작되면 → 체력이 가장 낮은 적에게 피해를 준다
- Elephant (펫, Super Auto Pets, 3등급, Turtle Pack) · 공격하고 나면 → 뒤의 아군에게 피해를 준다. 다칠 때 강해지는 아군과 짝을 이룬다
- Giraffe (펫, Super Auto Pets, 3등급, Turtle Pack) · 턴이 끝나면 → 앞의 아군이 강해진다. 레벨만큼 여럿을 키운다
- Ox (펫, Super Auto Pets, 3등급, Turtle Pack) · 앞의 아군이 쓰러지면 → 공격이 오르고 멜론 갑옷을 얻는다. 2022년에는 앞의 아군이 공격할 때였다
- Rabbit (펫, Super Auto Pets, 3등급, Turtle Pack) · 펫이 음식을 먹으면 → 그 펫의 체력이 더 오른다
- Sheep (펫, Super Auto Pets, 3등급, Turtle Pack) · 쓰러지면 → 숫양 둘을 남긴다
- Gold Fish (펫, Super Auto Pets, 3등급, Puppy Pack/Custom Pack) · 턴이 끝나면 → 자기 판매 가격이 오른다
- Mole (펫, Super Auto Pets, 3등급, Puppy Pack/Custom Pack) · 쓰러질 때 특전을 가진 아군이 셋이면 → 그 특전들을 지우고 강한 새 몸으로 나온다
- Aardvark (펫, Super Auto Pets, 3등급, Custom Pack) · 적이 소환되면 → 자신이 강해진다
- Bear (펫, Super Auto Pets, 3등급, Custom Pack) · 쓰러지면 → 양옆의 적과 아군 모두에게 꿀을 준다
- Emperor Tamarin (펫, Super Auto Pets, 3등급, Custom Pack) · 팔면 → 상점 맨 앞 펫에게 자기 능력치를 비율로 준다
- Porcupine (펫, Super Auto Pets, 3등급, Custom Pack) · 다치면 → 자신을 해친 상대에게 피해를 되돌린다
- Wasp (펫, Super Auto Pets, 3등급, Custom Pack) · 상점 단계가 오르면 → 자신의 공격이 비율로 오른다
- Hatching Chick (펫, Super Auto Pets, 3등급, Puppy Pack) · 턴이 끝나면 앞 아군을 그 전투 동안 크게 강화한다 → 3레벨이 되면 대신 경험치를 준다
- Owl (펫, Super Auto Pets, 3등급, Puppy Pack) · 턴이 시작되면 → 판매하면 사과를 주는 쥐를 내놓는다. 2022년에는 팔면 아군을 강화했다
- Puppy (펫, Super Auto Pets, 3등급, Puppy Pack) · 사면 → 장난감을 준다. 2022년에는 골드를 3 이상 남기면 자신이 강해졌다
- Tropical Fish (펫, Super Auto Pets, 3등급, Puppy Pack) · 턴이 끝나면 → 양옆 아군의 체력이 오른다
- Anteater (펫, Super Auto Pets, 3등급, Star Pack) · 쓰러지면 → 개미 둘을 남긴다
- Capybara (펫, Super Auto Pets, 3등급, Star Pack) · 상점을 새로고침하면 → 얼리지 않은 상점 펫들이 강해진다
- Cassowary (펫, Super Auto Pets, 3등급, Star Pack) · 딸기를 가지고 있으면 → 턴이 끝날 때 강해진다
- Eel (펫, Super Auto Pets, 3등급, Star Pack/Custom Pack) · 전투가 시작되면 → 자신의 체력이 비율로 오른다
- Leech (펫, Super Auto Pets, 3등급, Star Pack) · 턴이 끝나면 → 앞 아군의 체력을 빼앗아 강해진다
- Okapi (펫, Super Auto Pets, 3등급, Star Pack) · 상점을 새로고침할 때마다 → 자신이 강해진다. 턴당 횟수가 정해져 있다
- Orangutan (펫, Super Auto Pets, 3등급, Star Pack) · 턴이 끝나면 → 체력이 가장 낮은 아군이 강해진다
- Pug (펫, Super Auto Pets, 3등급, Star Pack) · 전투가 시작되면 → 앞 아군에게 경험치를 준다
- Toad (펫, Super Auto Pets, 3등급, Star Pack) · 적이 다치면 → 그 적이 약해진다. 전투당 횟수가 정해져 있다

#### 4등급

- Bison (펫, Super Auto Pets, 4등급, Turtle Pack) · 3레벨 아군이 있으면 → 턴이 끝날 때 자신이 강해진다
- Blowfish (펫, Super Auto Pets, 4등급, Turtle Pack) · 다치면 → 무작위 적에게 피해를 준다. 코끼리나 고슴도치와 짝을 이룬다
- Deer (펫, Super Auto Pets, 4등급, Turtle Pack) · 쓰러지면 → 뒤의 적까지 치는 버스를 남긴다
- Hippo (펫, Super Auto Pets, 4등급, Turtle Pack) · 적을 쓰러뜨리면 → 자신이 강해진다
- Parrot (펫, Super Auto Pets, 4등급, Turtle Pack) · 턴이 끝나면 → 앞 아군의 능력을 자기 레벨로 베낀다
- Penguin (펫, Super Auto Pets, 4등급, Turtle Pack) · 턴이 끝나면 → 레벨이 2나 3인 아군이 강해진다
- Skunk (펫, Super Auto Pets, 4등급, Turtle Pack) · 전투가 시작되면 → 가장 튼튼한 적의 체력을 비율로 깎는다. 레벨이 오를수록 많이 깎는다
- Squirrel (펫, Super Auto Pets, 4등급, Turtle Pack) · 턴이 시작되면 → 상점 음식이 싸진다
- Turtle (펫, Super Auto Pets, 4등급, Turtle Pack) · 쓰러지면 → 뒤의 아군에게 멜론 갑옷을 준다
- Whale (펫, Super Auto Pets, 4등급, Turtle Pack) · 전투가 시작되면 앞 아군을 삼키고 → 쓰러질 때 그 아군을 자기 레벨로 뱉는다. 쓰러짐 능력을 두 번 쓰게 된다
- Doberman (펫, Super Auto Pets, 4등급, Puppy Pack/Custom Pack) · 전투가 시작될 때 팀에서 등급이 가장 낮으면 → 능력치와 코코넛 방패를 얻는다
- Jerboa (펫, Super Auto Pets, 4등급, Custom Pack) · 사과를 먹으면 → 아군 전체가 강해진다
- Lynx (펫, Super Auto Pets, 4등급, Custom Pack) · 전투가 시작되면 → 아군들의 레벨에 비례해 무작위 적에게 피해를 준다
- Seagull (펫, Super Auto Pets, 4등급, Custom Pack) · 아군이 소환되면 → 그 아군에게 자기 특전을 나눠 준다
- Buffalo (펫, Super Auto Pets, 4등급, Puppy Pack) · 아군을 셋 팔 때마다 → 자신이 강해진다. 2022년에는 펫을 살 때마다였다
- Caterpillar (펫, Super Auto Pets, 4등급, Puppy Pack) · 턴마다 스스로 경험치를 쌓아 → 3레벨이 되면 전투 시작에 나비로 변해 가장 강한 펫의 능력치를 베낀다
- Llama (펫, Super Auto Pets, 4등급, Puppy Pack) · 팀에 빈자리가 있으면 → 턴이 끝날 때 강해진다
- Lobster (펫, Super Auto Pets, 4등급, Puppy Pack) · 전투 밖에서 아군이 나오면 → 그 아군이 강해진다
- Microbe (펫, Super Auto Pets, 4등급, Puppy Pack) · 쓰러지면 → 양 팀 모두를 약하게 만든다
- Clownfish (펫, Super Auto Pets, 4등급, Star Pack) · 아군의 레벨이 오르면 → 그 아군이 더 강해진다
- Crow (펫, Super Auto Pets, 4등급, Star Pack/Custom Pack) · 팔면 → 음식 상점을 공짜 초콜릿으로 바꾼다
- Donkey (펫, Super Auto Pets, 4등급, Star Pack) · 아군이 쓰러지면 → 맨 뒤의 적을 맨 앞으로 끌어낸다
- Hawk (펫, Super Auto Pets, 4등급, Star Pack) · 전투가 시작되면 → 마주 보는 자리의 적에게 피해를 준다
- Platypus (펫, Super Auto Pets, 4등급, Star Pack) · 팔면 → 오리와 비버를 하나씩 남긴다. 둘 다 팔 때 이득이 있다
- Praying Mantis (펫, Super Auto Pets, 4등급, Star Pack) · 턴이 시작되면 → 양옆 아군을 쓰러뜨리고 강해진다

#### 5등급

- Armadillo (펫, Super Auto Pets, 5등급, Turtle Pack) · 전투가 시작될 때와 다칠 때 → 다른 아군 모두의 체력이 오른다
- Cow (펫, Super Auto Pets, 5등급, Turtle Pack) · 사면 → 음식 상점을 공짜 우유 둘로 바꾼다
- Crocodile (펫, Super Auto Pets, 5등급, Turtle Pack) · 전투가 시작되면 → 맨 뒤의 적에게 피해를 준다. 레벨만큼 되풀이한다
- Monkey (펫, Super Auto Pets, 5등급, Turtle Pack) · 턴이 끝나면 → 맨 앞 아군이 강해진다
- Rhino (펫, Super Auto Pets, 5등급, Turtle Pack) · 적을 쓰러뜨리면 다음 맨 앞 적에게 피해를 준다 → 1등급 적에게는 두 배다
- Rooster (펫, Super Auto Pets, 5등급, Turtle Pack) · 쓰러지면 → 자기 공격의 일부를 지닌 병아리를 남긴다. 레벨만큼 여럿이다
- Scorpion (펫, Super Auto Pets, 5등급, Turtle Pack) · 소환되면 → 땅콩을 지닌다. 닿은 적은 바로 쓰러진다
- Seal (펫, Super Auto Pets, 5등급, Turtle Pack) · 음식을 먹으면 → 무작위 아군 셋이 강해진다
- Shark (펫, Super Auto Pets, 5등급, Turtle Pack) · 아군이 쓰러지면 → 자신이 강해진다
- Turkey (펫, Super Auto Pets, 5등급, Turtle Pack) · 아군이 소환되면 → 그 아군이 강해진다
- Dragonfly (펫, Super Auto Pets, 5등급, Custom Pack) · 턴이 끝나면 → 레벨이 서로 다른 아군이 하나씩 강해진다
- Fox (펫, Super Auto Pets, 5등급, Star Pack/Custom Pack) · 턴이 끝나면 → 상점 음식을 하나 훔쳐 먹는다
- Hyena (펫, Super Auto Pets, 5등급, Custom Pack) · 전투가 시작되면 모든 펫의 능력치를 뒤섞는다 → 2레벨은 자리를, 3레벨은 둘 다 뒤섞는다
- Moose (펫, Super Auto Pets, 5등급, Custom Pack) · 턴이 끝나면 상점의 얼린 것을 풀고 → 그 안의 가장 낮은 등급 펫 수만큼 아군이 강해진다
- Raccoon (펫, Super Auto Pets, 5등급, Custom Pack) · 공격하기 전에 → 맨 앞 적의 특전을 훔친다
- Chicken (펫, Super Auto Pets, 5등급, Puppy Pack) · 쓰러지면 → 지금과 앞으로의 상점 펫이 모두 강해진다. 2022년에는 1등급을 살 때였다
- Eagle (펫, Super Auto Pets, 5등급, Puppy Pack) · 쓰러지면 → 한 단계 높은 등급의 펫이 나온다
- Goat (펫, Super Auto Pets, 5등급, Puppy Pack) · 펫을 사면 → 골드를 돌려받는다. 턴당 횟수가 정해져 있다
- Blobfish (펫, Super Auto Pets, 5등급, Star Pack) · 쓰러지면 → 바로 뒤 아군에게 경험치를 준다
- Hamster (펫, Super Auto Pets, 5등급, Star Pack) · 상점을 새로고침하면 → 골드를 돌려받는다. 턴당 횟수가 정해져 있다
- Pelican (펫, Super Auto Pets, 5등급, Star Pack) · 턴과 전투가 시작될 때 → 딸기를 가진 아군이 강해진다
- Polar Bear (펫, Super Auto Pets, 5등급, Star Pack/Custom Pack) · 턴이 시작되면 → 얼려 둔 상점 펫이 강해진다. 얼려 두고 키우게 된다
- Shoebill (펫, Super Auto Pets, 5등급, Star Pack) · 턴이 끝나면 → 딸기를 가진 아군이 모두 강해진다
- Siberian Husky (펫, Super Auto Pets, 5등급, Star Pack/Custom Pack) · 턴이 끝나면 → 특전이 없는 아군이 강해진다
- Starfish (펫, Super Auto Pets, 5등급, Star Pack) · 팔 때 능력이 있는 아군을 팔면 → 다른 아군이 강해진다. 나중 목록에서는 3레벨 아군을 팔 때다
- Swordfish (펫, Super Auto Pets, 5등급, Star Pack) · 전투가 시작되면 → 가장 튼튼한 적과 자신이 같은 피해를 받는다
- Triceratops (펫, Super Auto Pets, 5등급, Star Pack) · 다치면 → 무작위 아군이 강해진다
- Vulture (펫, Super Auto Pets, 5등급, Star Pack) · 아군이 둘 쓰러질 때마다 → 무작위 적에게 피해를 준다
- Woodpecker (펫, Super Auto Pets, 5등급, Star Pack) · 전투가 시작되면 → 바로 앞의 둘에게 피해를 되풀이한다. 앞에 아군이 있으면 아군이 맞는다
- Zebra (펫, Super Auto Pets, 5등급, Star Pack/Custom Pack) · 살 때와 팔 때 → 무작위 아군이 강해진다

#### 6등급

- Boar (펫, Super Auto Pets, 6등급, Turtle Pack) · 공격하기 전에 → 자신이 강해진다
- Cat (펫, Super Auto Pets, 6등급, Turtle Pack) · 음식을 먹일 때 → 음식이 주는 능력치가 몇 배가 된다
- Dragon (펫, Super Auto Pets, 6등급, Turtle Pack/Puppy Pack) · 1등급 펫을 사면 → 아군 전체가 강해진다
- Fly (펫, Super Auto Pets, 6등급, Turtle Pack) · 아군이 쓰러지면 → 그 자리에 좀비 파리가 나온다. 전투당 세 번까지다
- Gorilla (펫, Super Auto Pets, 6등급, Turtle Pack) · 다치면 → 다음 피해를 한 번 막는 코코넛 방패를 얻는다. 횟수가 정해져 있다
- Leopard (펫, Super Auto Pets, 6등급, Turtle Pack) · 전투가 시작되면 → 자기 공격에 비례한 피해를 무작위 적에게 준다
- Mammoth (펫, Super Auto Pets, 6등급, Turtle Pack) · 쓰러지면 → 아군 전체가 강해진다
- Snake (펫, Super Auto Pets, 6등급, Turtle Pack) · 앞의 아군이 공격하면 → 무작위 적에게 피해를 준다
- Tiger (펫, Super Auto Pets, 6등급, Turtle Pack) · 전투 중 → 앞 아군의 능력이 한 번 더 발동한다
- Lionfish (펫, Super Auto Pets, 6등급, Puppy Pack) · 적이 공격하기 전에 → 맨 앞 적을 약하게 만든다
- Lioness (펫, Super Auto Pets, 6등급, Custom Pack) · 턴이 끝나면 → 지금과 앞으로의 상점 펫이 강해진다
- Tapir (펫, Super Auto Pets, 6등급, Custom Pack) · 쓰러지면 → 팀에 있던 다른 펫의 복제가 나온다
- Walrus (펫, Super Auto Pets, 6등급, Custom Pack) · 쓰러지면 → 무작위 아군에게 땅콩을 준다
- White Tiger (펫, Super Auto Pets, 6등급, Custom Pack) · 전투가 시작되면 → 뒤의 아군이 경험치를 한꺼번에 얻는다. 레벨만큼 여럿이다
- Octopus (펫, Super Auto Pets, 6등급, Puppy Pack) · 공격하기 전에 → 무작위 적 여럿에게 피해를 준다. 2022년에는 3레벨에서야 이 능력이 열렸다
- Poodle (펫, Super Auto Pets, 6등급, Puppy Pack/Custom Pack) · 턴이 끝나면 → 등급이 서로 다른 아군이 하나씩 강해진다
- Sauropod (펫, Super Auto Pets, 6등급, Puppy Pack) · 음식을 사면 → 골드를 돌려받는다
- Tyrannosaurus (펫, Super Auto Pets, 6등급, Puppy Pack) · 턴이 끝나면 → 아군 전체가 강해진다. 2022년에는 골드를 3 이상 남겨야 했다
- Alpaca (펫, Super Auto Pets, 6등급, Star Pack) · 아군이 소환되면 → 경험치를 준다. 횟수가 정해져 있다
- Hammerhead Shark (펫, Super Auto Pets, 6등급, Star Pack/Custom Pack) · 3레벨 아군이 있으면 → 턴이 시작될 때 골드를 받는다
- Komodo (펫, Super Auto Pets, 6등급, Star Pack/Custom Pack) · 턴이 끝나면 → 앞의 아군들이 강해지고 자리가 뒤섞인다
- Lion (펫, Super Auto Pets, 6등급, Star Pack/Custom Pack) · 전투가 시작될 때 팀에서 등급이 가장 높으면 → 자신이 비율로 강해진다
- Orca (펫, Super Auto Pets, 6등급, Star Pack) · 쓰러지면 → 쓰러짐 능력을 가진 무작위 펫이 나온다
- Ostrich (펫, Super Auto Pets, 6등급, Star Pack) · 턴이 끝날 때 → 상점에 5, 6등급 펫이 있는 만큼 강해진다
- Piranha (펫, Super Auto Pets, 6등급, Star Pack) · 다칠 때와 쓰러질 때 → 아군 전체의 공격이 오른다
- Reindeer (펫, Super Auto Pets, 6등급, Star Pack) · 공격하기 전에 → 멜론 갑옷을 새로 얻는다. 횟수가 정해져 있다
- Sabertooth Tiger (펫, Super Auto Pets, 6등급, Star Pack) · 다치면 → 1등급 펫을 큰 몸으로 부른다
- Spinosaurus (펫, Super Auto Pets, 6등급, Star Pack) · 아군이 쓰러지면 → 다른 아군이 강해진다
- Stegosaurus (펫, Super Auto Pets, 6등급, Star Pack/Custom Pack) · 전투가 시작되면 → 특전이 없는 아군이 지난 턴 수만큼 강해진다
- Velociraptor (펫, Super Auto Pets, 6등급, Star Pack) · 전투가 시작되면 → 딸기를 가진 아군에게 코코넛 방패를 준다

#### 따로 나오는 펫

- Butterfly (펫, Super Auto Pets) · 나비로 변하면 → 가장 강한 펫의 능력치를 베낀다. 애벌레가 자란 모습이다
- Dirty Rat (펫, Super Auto Pets) · 상대 편에 끼어들어 → 앞의 아군이 공격할 때마다 그 아군을 다치게 한다
- Sloth (펫, Super Auto Pets) · 아주 드물게 상점에 나온다 → 아무 능력도 없다

## 3. Super Auto Pets: 먹이는 음식, 특전, 장난감

검색어: 음식, 특전, 상태, 장난감, 페널티

- Apple, Pear, Bacon, Cookie, Peach 등 (음식, Super Auto Pets) · 먹이면 → 능력치가 영구히 조금 오른다. 비싸고 늦게 나올수록 많이 오른다
- Cupcake (음식, Super Auto Pets) · 먹이면 → 다음 전투 동안만 크게 오른다
- Salad Bowl, Sushi, Pizza, Taco 등 (음식, Super Auto Pets) · 사면 → 무작위 아군 여럿이 함께 오른다. 누구에게 갈지 고를 수 없다
- Canned Food (음식, Super Auto Pets) · 사면 → 지금과 앞으로의 상점 펫이 모두 강해진다
- Chocolate (음식, Super Auto Pets) · 먹이면 → 경험치가 하나 오른다. 합칠 펫이 없어도 레벨을 올린다
- Sleeping Pill (음식, Super Auto Pets) · 먹이면 → 아군이 바로 쓰러진다. 쓰러짐 능력을 상점에서 쓰거나 자리를 비울 때 쓴다
- Lollipop (음식, Super Auto Pets) · 먹이면 → 공격과 체력이 맞바뀐다
- Blueberry (특전 음식, Super Auto Pets) · 지니면 → 적의 무작위로 고르는 능력이 이 펫을 먼저 노린다
- Milk (음식, Super Auto Pets) · 소를 사면 나온다 → 공짜로 능력치를 준다. 소의 레벨만큼 좋다
펫 하나는 특전을 하나만 지닌다. 새 특전을 먹이면 이전 것이 사라진다.

- Honey (특전 음식, Super Auto Pets) · 지닌 펫이 쓰러지면 → 벌이 나온다
- Meat Bone (특전 음식, Super Auto Pets) · 지니면 → 공격할 때 피해가 더해진다
- Garlic (특전 음식, Super Auto Pets) · 지니면 → 받는 피해가 매번 조금 준다
- Lemon (특전 음식, Super Auto Pets) · 지니면 → 받는 피해가 준다. 횟수가 정해져 있다
- Chili (특전 음식, Super Auto Pets) · 지니면 → 공격할 때 뒤의 적까지 친다
- Melon (특전 음식, Super Auto Pets) · 지니면 → 다음 큰 피해 한 번을 거의 막는다
- Mushroom (특전 음식, Super Auto Pets) · 지닌 펫이 쓰러지면 → 작은 몸으로 되살아난다
- Steak (특전 음식, Super Auto Pets) · 지니면 → 다음 공격 한 번이 아주 세진다
- Peanut (특전 음식, Super Auto Pets) · 지니면 → 다친 적이 바로 쓰러진다. 데이터에는 전갈이 지니고 나온다
- Coconut (특전 음식, Super Auto Pets) · 지니면 → 다음 피해를 한 번 완전히 막는다
- Pepper (특전 음식, Super Auto Pets) · 지니면 → 치명타를 받아도 한 번 체력 1로 버틴다
- Croissant, Cucumber, Carrot (특전 음식, Super Auto Pets) · 지니면 → 턴이 끝날 때마다 조금씩 오른다
- Grapes (특전 음식, Super Auto Pets) · 지니면 → 턴이 시작될 때마다 골드를 1 더 받는다
- Fortune Cookie (특전 음식, Super Auto Pets) · 지니면 → 절반 확률로 피해가 두 배가 된다
- Cheese (특전 음식, Super Auto Pets) · 지니면 → 다음 공격이 반드시 두 배가 된다
- Pineapple (특전 음식, Super Auto Pets) · 지니면 → 공격이 아닌 능력으로 주는 피해가 커진다
- Popcorn (특전 음식, Super Auto Pets) · 지닌 펫이 쓰러지면 → 같은 등급의 무작위 펫이 나온다
- Strawberry (특전 음식, Super Auto Pets) · 그 자체로는 아무 일도 없다 → Star Pack의 새들이 딸기를 가진 아군에게만 효과를 준다
- Weak (해로운 상태, Super Auto Pets) · 걸리면 → 받는 피해가 매번 커진다. 특전 자리를 차지해 가진 특전도 사라진다
- Ink (해로운 상태, Super Auto Pets) · 걸리면 → 주는 피해가 준다
장난감은 산 펫이 주거나 게임 규칙으로 놓이고, 부서질 때 효과를 내는 것이 많다. 도구 코드의 효과만 옮겼고 발동하는 때는 확인하지 못했다.

- Balloon (장난감, Super Auto Pets) · 발동하면 → 맨 앞 아군이 강해진다
- Tennis Ball (장난감, Super Auto Pets) · 발동하면 → 무작위 적 둘에게 피해를 준다
- Radio (장난감, Super Auto Pets) · 발동하면 → 아군 전체의 능력치가 오른다
- Garlic Press (장난감, Super Auto Pets) · 발동하면 → 앞쪽 아군에게 마늘을 준다
- Toilet Paper (장난감, Super Auto Pets) · 발동하면 → 앞쪽 적을 약하게 만든다
- Oven Mitts (장난감, Super Auto Pets) · 발동하면 → 상점에 라자냐를 넣는다
- Melon Helmet (장난감, Super Auto Pets) · 발동하면 → 앞쪽 아군에게 멜론을 준다
- Foam Sword (장난감, Super Auto Pets) · 발동하면 → 가장 약한 적에게 피해를 준다
- Toy Gun (장난감, Super Auto Pets) · 발동하면 → 맨 뒤의 적에게 피해를 준다
- Flashlight (장난감, Super Auto Pets) · 발동하면 → 맨 앞 아군이 강해진다
- Stinky Sock (장난감, Super Auto Pets) · 발동하면 → 가장 튼튼한 적의 체력을 비율로 깎는다
- Television (장난감, Super Auto Pets) · 발동하면 → 아군 전체가 강해진다
- Peanut Jar (장난감, Super Auto Pets) · 발동하면 → 앞쪽 아군에게 땅콩을 준다
- Air Palm Tree (장난감, Super Auto Pets) · 발동하면 → 앞쪽 아군에게 코코넛을 준다
플레이어에게 불리하게 작용하는 장난감이다.

- Boomerang (어려움 모드 장난감, Super Auto Pets) · 발동하면 → 가장 튼튼한 내 펫이 다친다
- Dice Cup (어려움 모드 장난감, Super Auto Pets) · 발동하면 → 내 펫의 자리가 뒤섞인다
- Dodgeball (어려움 모드 장난감, Super Auto Pets) · 발동하면 → 가장 약한 내 펫이 다친다
- Handkerchief (어려움 모드 장난감, Super Auto Pets) · 발동하면 → 상점 단계만큼 앞의 내 펫이 약해진다
- Pen (어려움 모드 장난감, Super Auto Pets) · 발동하면 → 상점 단계만큼 앞의 내 펫이 잉크를 뒤집어쓴다
- Pogo Stick (어려움 모드 장난감, Super Auto Pets) · 발동하면 → 가장 약한 적이 몇 배로 커진다
- Rock Bag (어려움 모드 장난감, Super Auto Pets) · 발동하면 → 지난 턴 수만큼 무작위 내 펫에게 돌이 떨어진다
- Scissors (어려움 모드 장난감, Super Auto Pets) · 발동하면 → 가장 튼튼한 내 펫 둘의 체력이 1이 된다
- Spinning Top (어려움 모드 장난감, Super Auto Pets) · 발동하면 → 무작위 내 펫이 다친다
- Unicycle (어려움 모드 장난감, Super Auto Pets) · 발동하면 → 지난 턴 수만큼 앞의 적이 강해진다
- Yo-Yo (어려움 모드 장난감, Super Auto Pets) · 발동하면 → 내 펫이 전부 쓰러진다. 쓰러짐 능력으로 버티게 된다
- Action Figure (어려움 모드 장난감, Super Auto Pets) · 발동하면 → 상점 단계 둘마다 적 하나가 코코넛 방패를 얻는다
- Dice, Open Piggy Bank (어려움 모드 장난감, Super Auto Pets) · 발동하면 → 골드를 1 잃는다
- Rubber Duck, Lunchbox, Spring, Trampoline, Cardboard Box, Rocking Horse, Stuffed Bear (어려움 모드 장난감, Super Auto Pets) · 발동하면 → 적 앞줄에 각각 오리, 개미 둘, 개, 캥거루, 전갈 둘, 말 셋, 곰이 나온다
- Bowling Ball (어려움 모드 장난감, Super Auto Pets) · 발동하면 → 문제를 일으킨 펫 뒤의 내 펫이 다친다
- Glasses (어려움 모드 장난감, Super Auto Pets) · 발동하면 → 내 펫 전부의 체력이 5가 된다
- Paper Shredder (어려움 모드 장난감, Super Auto Pets) · 발동하면 → 대상이 된 내 펫이 쓰러진다
- Boot (어려움 모드 장난감, Super Auto Pets) · 발동하면 → 맨 뒤의 내 펫이 다친다
- Pill Bottle (어려움 모드 장난감, Super Auto Pets) · 발동하면 → 맨 앞의 내 펫이 쓰러진다
- Ring Pyramid (어려움 모드 장난감, Super Auto Pets) · 발동하면 → 내 펫 전부가 다친다

## 4. Super Auto Pets: 발동 조건만 확인한 펫

검색어: 펫 명단, 발동 조건, Golden Pack, Unicorn Pack, Custom Pack

#### 1등급

- Pigeon (펫, Super Auto Pets, 1등급, Turtle Pack) · 팔 때 → 음식 계열 능력. 본문은 찾지 못함
- Budgie (펫, Super Auto Pets, 1등급, Custom Pack) · 전투가 시작될 때 → 특전 계열 능력. 본문은 찾지 못함
- Farmer Mouse (펫, Super Auto Pets, 1등급, Custom Pack) · 쓰러질 때 → 음식 계열 능력. 본문은 찾지 못함
- Weevil (펫, Super Auto Pets, 1등급, Custom Pack) · 아군이 음식을 먹을 때 → 음식 계열 능력. 본문은 찾지 못함
- Chihuahua (펫, Super Auto Pets, 1등급, Star Pack) · 전투가 시작될 때 → 적 방해 계열 능력. 본문은 찾지 못함
- Firefly (펫, Super Auto Pets, 1등급, Star Pack) · 쓰러질 때 → 피격 계열 능력. 본문은 찾지 못함
- Gibbon (펫, Super Auto Pets, 1등급, Custom Pack) · 상점 단계가 오를 때 → 아군 강화 계열 능력. 본문은 찾지 못함
- Pheasant (펫, Super Auto Pets, 1등급, Star Pack) · 아군이 소환될 때 → 딸기, 특전 계열 능력. 본문은 찾지 못함
- Termite (펫, Super Auto Pets, 1등급, Custom Pack) · 턴이 시작될 때 → 분류 없는 계열 능력. 본문은 찾지 못함
- ??? (펫, Super Auto Pets, 1등급, Unicorn Pack) · 턴을 끝낼 때 → 해로운 상태 계열 능력. 본문은 찾지 못함
- Alchemedes (펫, Super Auto Pets, 1등급, Unicorn Pack) · 전투가 시작될 때 → 마나 계열 능력. 본문은 찾지 못함
- Baku (펫, Super Auto Pets, 1등급, Unicorn Pack) · 턴을 끝낼 때 → 해로운 상태 계열 능력. 본문은 찾지 못함
- Barghest (펫, Super Auto Pets, 1등급, Unicorn Pack) · 전투가 시작될 때 → 해로운 상태 계열 능력. 본문은 찾지 못함
- Basilisk (펫, Super Auto Pets, 1등급, Unicorn Pack/Custom Pack) · 전투가 시작될 때 → 적 방해 계열 능력. 본문은 찾지 못함
- Bunyip (펫, Super Auto Pets, 1등급, Unicorn Pack) · 전투가 시작될 때 → 새로고침 계열 능력. 본문은 찾지 못함
- Cuddle Toad (펫, Super Auto Pets, 1등급, Unicorn Pack) · 팔 때 → 장난감 계열 능력. 본문은 찾지 못함
- Murmel (펫, Super Auto Pets, 1등급, Unicorn Pack) · 아군의 레벨이 오를 때 → 레벨업 계열 능력. 본문은 찾지 못함
- Pengobble (펫, Super Auto Pets, 1등급, Unicorn Pack) · 마나를 얻을 때 → 마나 계열 능력. 본문은 찾지 못함
- Sneaky Egg (펫, Super Auto Pets, 1등급, Unicorn Pack) · 전투가 시작될 때 → 앞자리 지키기 계열 능력. 본문은 찾지 못함
- Tsuchinoko (펫, Super Auto Pets, 1등급, Unicorn Pack) · 전투가 시작될 때 → 레벨업, 앞자리 지키기 계열 능력. 본문은 찾지 못함
- Pygmy Seahorse (펫, Super Auto Pets, 1등급, Custom Pack) · 전투가 시작될 때 → 사고팔기 계열 능력. 본문은 찾지 못함
- Silverfish (펫, Super Auto Pets, 1등급, Custom Pack) · 팔 때 → 골드 계열 능력. 본문은 찾지 못함
- Umbrella Bird (펫, Super Auto Pets, 1등급, Custom Pack) · 턴을 끝낼 때 → 해로운 상태 계열 능력. 본문은 찾지 못함
- Nudibranch (펫, Super Auto Pets, 1등급, Custom Pack) · 전투가 시작될 때 → 분류 없는 계열 능력. 본문은 찾지 못함

#### 2등급

- Albino Squirrel (펫, Super Auto Pets, 2등급, Custom Pack) · 팔 때 → 음식 계열 능력. 본문은 찾지 못함
- Dung Beetle (펫, Super Auto Pets, 2등급, Custom Pack) · 쓰러질 때 → 적 방해, 음식 계열 능력. 본문은 찾지 못함
- Farmer Chicken (펫, Super Auto Pets, 2등급, Custom Pack) · 턴을 끝낼 때 → 음식 계열 능력. 본문은 찾지 못함
- Mink (펫, Super Auto Pets, 2등급, Custom Pack) · 전투가 시작될 때 → 특전 계열 능력. 본문은 찾지 못함
- Vervet (펫, Super Auto Pets, 2등급, Custom Pack) · 살 때 → 장난감 계열 능력. 본문은 찾지 못함
- Beluga Sturgeon (펫, Super Auto Pets, 2등급, Puppy Pack) · 쓰러질 때 → 소환 계열 능력. 본문은 찾지 못함
- Lemur (펫, Super Auto Pets, 2등급, Puppy Pack) · 살 때 → 장난감 계열 능력. 본문은 찾지 못함
- Mandrill (펫, Super Auto Pets, 2등급, Puppy Pack) · 쓰러질 때 → 장난감 계열 능력. 본문은 찾지 못함
- Robin (펫, Super Auto Pets, 2등급, Puppy Pack) · 전투가 시작될 때 → 사고팔기 계열 능력. 본문은 찾지 못함
- Bass (펫, Super Auto Pets, 2등급, Star Pack) · 쓰러지거나 팔 때 → 레벨업 계열 능력. 본문은 찾지 못함
- Dumbo Octopus (펫, Super Auto Pets, 2등급, Star Pack) · 새로고침 네 번마다 → 새로고침 계열 능력. 본문은 찾지 못함
- Shima Enaga (펫, Super Auto Pets, 2등급, Star Pack/Custom Pack) · 아군이 쓰러질 때 → 딸기 계열 능력. 본문은 찾지 못함
- African Penguin (펫, Super Auto Pets, 2등급, Golden Pack) · 살 때 → 사고팔기 계열 능력. 본문은 찾지 못함
- Black Necked Stilt (펫, Super Auto Pets, 2등급, Golden Pack) · 쓰러질 때 → 트럼펫 계열 능력. 본문은 찾지 못함
- Desert Rain Frog (펫, Super Auto Pets, 2등급, Golden Pack/Custom Pack) · 공격하기 전 → 트럼펫 계열 능력. 본문은 찾지 못함
- Door Head Ant (펫, Super Auto Pets, 2등급, Golden Pack) · 앞자리가 빌 때 → 앞자리 지키기 계열 능력. 본문은 찾지 못함
- Gazelle (펫, Super Auto Pets, 2등급, Golden Pack) · 턴이 시작될 때 → 골드 계열 능력. 본문은 찾지 못함
- Hercules Beetle (펫, Super Auto Pets, 2등급, Golden Pack) · 팔 때 → 아군 강화 계열 능력. 본문은 찾지 못함
- Honduran White Bat (펫, Super Auto Pets, 2등급, Golden Pack/Custom Pack) · 전투가 시작될 때 → 트럼펫 계열 능력. 본문은 찾지 못함
- Lizard (펫, Super Auto Pets, 2등급, Golden Pack) · 다칠 때 → 소환 계열 능력. 본문은 찾지 못함
- Sea Turtle (펫, Super Auto Pets, 2등급, Golden Pack) · 아군이 소환될 때 → 소환 계열 능력. 본문은 찾지 못함
- Sea Urchin (펫, Super Auto Pets, 2등급, Golden Pack) · 쓰러질 때 → 쓰러짐 계열 능력. 본문은 찾지 못함
- Squid (펫, Super Auto Pets, 2등급, Golden Pack) · 쓰러질 때 → 트럼펫 계열 능력. 본문은 찾지 못함
- Stoat (펫, Super Auto Pets, 2등급, Golden Pack) · 팔 때 → 사고팔기 계열 능력. 본문은 찾지 못함
- Bigfoot (펫, Super Auto Pets, 2등급, Unicorn Pack) · 쓰러질 때 → 새로고침 계열 능력. 본문은 찾지 못함
- Chupacabra (펫, Super Auto Pets, 2등급, Unicorn Pack/Custom Pack) · 적을 쓰러뜨릴 때 → 분류 없는 계열 능력. 본문은 찾지 못함
- Drop Bear (펫, Super Auto Pets, 2등급, Unicorn Pack) · 앞자리가 빌 때 → 앞자리 지키기, 적 방해 계열 능력. 본문은 찾지 못함
- Frost Wolf (펫, Super Auto Pets, 2등급, Unicorn Pack) · 쓰러질 때 → 해로운 상태 계열 능력. 본문은 찾지 못함
- Gargoyle (펫, Super Auto Pets, 2등급, Unicorn Pack) · 쓰러질 때 → 마나 계열 능력. 본문은 찾지 못함
- Ghost Kitten (펫, Super Auto Pets, 2등급, Unicorn Pack) · 늘 작동하는 능력으로 → 분류 없는 계열 능력. 본문은 찾지 못함
- Golden Beetle (펫, Super Auto Pets, 2등급, Unicorn Pack/Custom Pack) · 팔 때 → 사고팔기, 골드 계열 능력. 본문은 찾지 못함
- Jackalope (펫, Super Auto Pets, 2등급, Unicorn Pack) · 아군이 뛰어나갈 때 → 앞자리 지키기 계열 능력. 본문은 찾지 못함
- Mothman (펫, Super Auto Pets, 2등급, Unicorn Pack) · 쓰러질 때 → 해로운 상태 계열 능력. 본문은 찾지 못함
- Nightcrawler (펫, Super Auto Pets, 2등급, Unicorn Pack/Custom Pack) · 쓰러질 때 → 소환 계열 능력. 본문은 찾지 못함
- Ogopogo (펫, Super Auto Pets, 2등급, Unicorn Pack) · 전투가 시작될 때 → 레벨업 계열 능력. 본문은 찾지 못함
- Sphinx (펫, Super Auto Pets, 2등급, Unicorn Pack/Custom Pack) · 살 때 → 장난감 계열 능력. 본문은 찾지 못함
- Thunderbird (펫, Super Auto Pets, 2등급, Unicorn Pack) · 전투가 시작될 때 → 마나 계열 능력. 본문은 찾지 못함
- Warf (펫, Super Auto Pets, 2등급, Unicorn Pack/Custom Pack) · 마나를 얻을 때 → 마나 계열 능력. 본문은 찾지 못함
- Wyvern (펫, Super Auto Pets, 2등급, Unicorn Pack) · 아군의 레벨이 오를 때 → 레벨업 계열 능력. 본문은 찾지 못함
- Fruit Fly (펫, Super Auto Pets, 2등급, Custom Pack) · 전투가 시작될 때 → 적 방해 계열 능력. 본문은 찾지 못함
- Pink Robin (펫, Super Auto Pets, 2등급, Custom Pack) · 쓰러질 때 → 쓰러짐 계열 능력. 본문은 찾지 못함
- Giant Squirrel (펫, Super Auto Pets, 2등급, Custom Pack) · 공격한 뒤 → 분류 없는 계열 능력. 본문은 찾지 못함
- Olm (펫, Super Auto Pets, 2등급, Custom Pack) · 쓰러질 때 → 해로운 상태, 새로고침 계열 능력. 본문은 찾지 못함
- Tadpole (펫, Super Auto Pets, 2등급, Custom Pack) · 전투가 시작될 때 → 레벨업 계열 능력. 본문은 찾지 못함

#### 3등급

- Farmer Pig (펫, Super Auto Pets, 3등급, Custom Pack) · 전투가 시작될 때 → 음식 계열 능력. 본문은 찾지 못함
- Pony (펫, Super Auto Pets, 3등급, Custom Pack) · 적을 쓰러뜨릴 때 → 음식 계열 능력. 본문은 찾지 못함
- Quail Chick (펫, Super Auto Pets, 3등급, Custom Pack) · 음식을 먹을 때 → 음식 계열 능력. 본문은 찾지 못함
- Quetzalcoatlus (펫, Super Auto Pets, 3등급, Custom Pack) · 쓰러질 때 → 분류 없는 계열 능력. 본문은 찾지 못함
- Sarcastic Fringehead (펫, Super Auto Pets, 3등급, Custom Pack) · 쓰러질 때 → 피격 계열 능력. 본문은 찾지 못함
- Sugar Glider (펫, Super Auto Pets, 3등급, Custom Pack) · 턴이 시작될 때 → 음식 계열 능력. 본문은 찾지 못함
- Flying Squirrel (펫, Super Auto Pets, 3등급, Puppy Pack) · 내 장난감이 부서질 때 → 장난감 계열 능력. 본문은 찾지 못함
- Hare (펫, Super Auto Pets, 3등급, Puppy Pack) · 공격하기 전 → 특전 계열 능력. 본문은 찾지 못함
- Hoopoe Bird (펫, Super Auto Pets, 3등급, Puppy Pack) · 쓰러질 때 → 적 방해 계열 능력. 본문은 찾지 못함
- Pangolin (펫, Super Auto Pets, 3등급, Puppy Pack) · 쓰러질 때 → 장난감 계열 능력. 본문은 찾지 못함
- Cardinal (펫, Super Auto Pets, 3등급, Star Pack) · 턴을 끝낼 때 → 특전 계열 능력. 본문은 찾지 못함
- Roadrunner (펫, Super Auto Pets, 3등급, Star Pack/Custom Pack) · 쓰러질 때 → 딸기 계열 능력. 본문은 찾지 못함
- Sage-Grouse (펫, Super Auto Pets, 3등급, Star Pack/Custom Pack) · 아군을 팔 때 → 딸기 계열 능력. 본문은 찾지 못함
- Tuna (펫, Super Auto Pets, 3등급, Star Pack) · 쓰러질 때 → 피격 계열 능력. 본문은 찾지 못함
- Baboon (펫, Super Auto Pets, 3등급, Golden Pack) · 턴을 끝낼 때 → 아군 강화 계열 능력. 본문은 찾지 못함
- Betta Fish (펫, Super Auto Pets, 3등급, Golden Pack) · 쓰러질 때 → 쓰러짐 계열 능력. 본문은 찾지 못함
- Blue Dragon (펫, Super Auto Pets, 3등급, Golden Pack/Unicorn Pack/Custom Pack) · 전투가 시작될 때 → 마나, 트럼펫 계열 능력. 본문은 찾지 못함
- Flea (펫, Super Auto Pets, 3등급, Golden Pack) · 쓰러질 때 → 해로운 상태 계열 능력. 본문은 찾지 못함
- Flying Fish (펫, Super Auto Pets, 3등급, Golden Pack) · 아군이 소환될 때 → 소환 계열 능력. 본문은 찾지 못함
- Guineafowl (펫, Super Auto Pets, 3등급, Golden Pack) · 다칠 때 → 트럼펫, 피격 계열 능력. 본문은 찾지 못함
- Jewel Caterpillar (펫, Super Auto Pets, 3등급, Golden Pack/Custom Pack) · 쓰러질 때 → 트럼펫 계열 능력. 본문은 찾지 못함
- Meerkat (펫, Super Auto Pets, 3등급, Golden Pack) · 전투가 시작될 때 → 골드 계열 능력. 본문은 찾지 못함
- Musk Ox (펫, Super Auto Pets, 3등급, Golden Pack) · 앞의 아군이 쓰러질 때 → 앞자리 지키기 계열 능력. 본문은 찾지 못함
- Osprey (펫, Super Auto Pets, 3등급, Golden Pack) · 쓰러질 때 → 소환 계열 능력. 본문은 찾지 못함
- Patagonian Mara (펫, Super Auto Pets, 3등급, Golden Pack/Custom Pack) · 쓰러질 때 → 트럼펫 계열 능력. 본문은 찾지 못함
- Royal Flycatcher (펫, Super Auto Pets, 3등급, Golden Pack) · 적이 소환될 때 → 적 방해 계열 능력. 본문은 찾지 못함
- Surgeon Fish (펫, Super Auto Pets, 3등급, Golden Pack) · 쓰러질 때 → 트럼펫 계열 능력. 본문은 찾지 못함
- Weasel (펫, Super Auto Pets, 3등급, Golden Pack) · 쓰러질 때 → 골드 계열 능력. 본문은 찾지 못함
- Axehandle Hound (펫, Super Auto Pets, 3등급, Unicorn Pack/Custom Pack) · 공격하기 전 → 적 방해 계열 능력. 본문은 찾지 못함
- Brain Cramp (펫, Super Auto Pets, 3등급, Unicorn Pack) · 앞자리가 빌 때 → 앞자리 지키기 계열 능력. 본문은 찾지 못함
- Caladrius (펫, Super Auto Pets, 3등급, Unicorn Pack/Custom Pack) · 아군이 공격하기 전 → 마나 계열 능력. 본문은 찾지 못함
- Calygreyhound (펫, Super Auto Pets, 3등급, Unicorn Pack) · 쓰러질 때 → 마나 계열 능력. 본문은 찾지 못함
- Deer Lord (펫, Super Auto Pets, 3등급, Unicorn Pack/Custom Pack) · 턴을 끝낼 때 → 쓰러짐 계열 능력. 본문은 찾지 못함
- Foo Dog (펫, Super Auto Pets, 3등급, Unicorn Pack/Custom Pack) · 살 때 → 아군 강화 계열 능력. 본문은 찾지 못함
- Fur-Bearing Trout (펫, Super Auto Pets, 3등급, Unicorn Pack) · 쓰러질 때 → 마나, 특전 계열 능력. 본문은 찾지 못함
- Griffin (펫, Super Auto Pets, 3등급, Unicorn Pack) · 팔 때 → 장난감 계열 능력. 본문은 찾지 못함
- Lucky Cat (펫, Super Auto Pets, 3등급, Unicorn Pack) · 레벨이 오를 때 → 레벨업, 골드 계열 능력. 본문은 찾지 못함
- Mana Hound (펫, Super Auto Pets, 3등급, Unicorn Pack) · 전투가 시작될 때 → 마나, 새로고침 계열 능력. 본문은 찾지 못함
- Mandrake (펫, Super Auto Pets, 3등급, Unicorn Pack) · 전투가 시작될 때 → 해로운 상태 계열 능력. 본문은 찾지 못함
- Ouroboros (펫, Super Auto Pets, 3등급, Unicorn Pack) · 새로고침할 때 → 새로고침 계열 능력. 본문은 찾지 못함
- Skeleton Dog (펫, Super Auto Pets, 3등급, Unicorn Pack) · 쓰러질 때 → 쓰러짐 계열 능력. 본문은 찾지 못함
- Slime (펫, Super Auto Pets, 3등급, Unicorn Pack/Custom Pack) · 쓰러질 때 → 소환 계열 능력. 본문은 찾지 못함
- Tatzelwurm (펫, Super Auto Pets, 3등급, Unicorn Pack) · 앞의 아군이 쓰러질 때 → 앞자리 지키기 계열 능력. 본문은 찾지 못함
- Tree (펫, Super Auto Pets, 3등급, Unicorn Pack/Custom Pack) · 전투가 시작될 때 → 특전 계열 능력. 본문은 찾지 못함
- Dimetrodon (펫, Super Auto Pets, 3등급, Custom Pack) · 전투가 시작될 때 → 사고팔기 계열 능력. 본문은 찾지 못함
- Great Potoo (펫, Super Auto Pets, 3등급, Custom Pack) · 누구든 다칠 때 → 적 방해 계열 능력. 본문은 찾지 못함
- Queen Bee (펫, Super Auto Pets, 3등급, Custom Pack) · 벌이 소환될 때 → 분류 없는 계열 능력. 본문은 찾지 못함
- Barnacle (펫, Super Auto Pets, 3등급, Custom Pack) · 턴을 끝낼 때 → 레벨업 계열 능력. 본문은 찾지 못함
- Centipede (펫, Super Auto Pets, 3등급, Custom Pack) · 아군을 살 때 → 사고팔기 계열 능력. 본문은 찾지 못함
- Gerenuk (펫, Super Auto Pets, 3등급, Custom Pack) · 전투가 시작될 때 → 적 방해 계열 능력. 본문은 찾지 못함

#### 4등급

- Andrewsarchus (펫, Super Auto Pets, 4등급, Custom Pack) · 턴을 끝낼 때 → 분류 없는 계열 능력. 본문은 찾지 못함
- Cuckoo (펫, Super Auto Pets, 4등급, Custom Pack) · 적이 쓰러질 때 → 피격 계열 능력. 본문은 찾지 못함
- Farmer Cat (펫, Super Auto Pets, 4등급, Custom Pack) · 살 때 → 음식 계열 능력. 본문은 찾지 못함
- Gelada (펫, Super Auto Pets, 4등급, Custom Pack) · 음식을 둘 먹을 때마다 → 음식 계열 능력. 본문은 찾지 못함
- Locust (펫, Super Auto Pets, 4등급, Custom Pack) · 쓰러질 때 → 소환, 음식 계열 능력. 본문은 찾지 못함
- Trout (펫, Super Auto Pets, 4등급, Custom Pack) · 아군을 팔 때 → 골드 계열 능력. 본문은 찾지 못함
- Chameleon (펫, Super Auto Pets, 4등급, Puppy Pack) · 턴을 끝낼 때 → 장난감 계열 능력. 본문은 찾지 못함
- Gharial (펫, Super Auto Pets, 4등급, Puppy Pack) · 살 때 → 장난감 계열 능력. 본문은 찾지 못함
- Tahr (펫, Super Auto Pets, 4등급, Puppy Pack) · 쓰러질 때 → 특전 계열 능력. 본문은 찾지 못함
- Whale Shark (펫, Super Auto Pets, 4등급, Puppy Pack) · 특전이나 해로운 상태를 얻을 때 → 특전, 해로운 상태 계열 능력. 본문은 찾지 못함
- Elk (펫, Super Auto Pets, 4등급, Star Pack) · 턴을 끝낼 때 → 골드 계열 능력. 본문은 찾지 못함
- Fairy Armadillo (펫, Super Auto Pets, 4등급, Star Pack) · 다칠 때 → 피격 계열 능력. 본문은 찾지 못함
- Fossa (펫, Super Auto Pets, 4등급, Star Pack) · 전투가 시작될 때 → 새로고침 계열 능력. 본문은 찾지 못함
- Hoatzin (펫, Super Auto Pets, 4등급, Star Pack/Custom Pack) · 전투가 시작될 때 → 딸기, 트럼펫 계열 능력. 본문은 찾지 못함
- Racket Tail (펫, Super Auto Pets, 4등급, Star Pack/Custom Pack) · 아군이 공격하기 전 → 딸기 계열 능력. 본문은 찾지 못함
- Ruspoli's Turaco (펫, Super Auto Pets, 4등급, Star Pack/Custom Pack) · 전투가 시작될 때 → 딸기, 마나 계열 능력. 본문은 찾지 못함
- Sea Anenome (펫, Super Auto Pets, 4등급, Star Pack/Custom Pack) · 아군을 팔 때 → 사고팔기 계열 능력. 본문은 찾지 못함
- Siamese (펫, Super Auto Pets, 4등급, Star Pack) · 턴을 끝낼 때 → 아군 강화 계열 능력. 본문은 찾지 못함
- Sparrow (펫, Super Auto Pets, 4등급, Star Pack) · 늘 작동하는 능력으로 → 딸기 계열 능력. 본문은 찾지 못함
- Blue-Footed Booby (펫, Super Auto Pets, 4등급, Golden Pack/Custom Pack) · 쓰러질 때 → 트럼펫 계열 능력. 본문은 찾지 못함
- Cockatoo (펫, Super Auto Pets, 4등급, Golden Pack) · 살 때 → 사고팔기 계열 능력. 본문은 찾지 못함
- Cuttlefish (펫, Super Auto Pets, 4등급, Golden Pack) · 쓰러질 때 → 해로운 상태 계열 능력. 본문은 찾지 못함
- Falcon (펫, Super Auto Pets, 4등급, Golden Pack) · 적을 쓰러뜨릴 때 → 소환 계열 능력. 본문은 찾지 못함
- Manatee (펫, Super Auto Pets, 4등급, Golden Pack) · 턴을 끝낼 때 → 아군 강화 계열 능력. 본문은 찾지 못함
- Manta Ray (펫, Super Auto Pets, 4등급, Golden Pack) · 턴을 끝낼 때 → 골드, 사고팔기 계열 능력. 본문은 찾지 못함
- Platybelodon (펫, Super Auto Pets, 4등급, Golden Pack/Custom Pack) · 전투가 시작될 때 → 트럼펫, 새로고침 계열 능력. 본문은 찾지 못함
- Poison Dart Frog (펫, Super Auto Pets, 4등급, Golden Pack) · 앞의 아군이 쓰러질 때 → 앞자리 지키기 계열 능력. 본문은 찾지 못함
- Saiga Antelope (펫, Super Auto Pets, 4등급, Golden Pack) · 아군이 둘 쓰러질 때마다 → 트럼펫, 소환 계열 능력. 본문은 찾지 못함
- Sealion (펫, Super Auto Pets, 4등급, Golden Pack) · 턴을 끝낼 때 → 아군 강화 계열 능력. 본문은 찾지 못함
- Slug (펫, Super Auto Pets, 4등급, Golden Pack) · 쓰러질 때 → 소환, 앞자리 지키기 계열 능력. 본문은 찾지 못함
- Vaquita (펫, Super Auto Pets, 4등급, Golden Pack) · 쓰러질 때 → 트럼펫 계열 능력. 본문은 찾지 못함
- Abomination (펫, Super Auto Pets, 4등급, Unicorn Pack) · 턴을 끝낼 때 → 분류 없는 계열 능력. 본문은 찾지 못함
- Ahuizotl (펫, Super Auto Pets, 4등급, Unicorn Pack/Custom Pack) · 턴을 끝낼 때 → 마나 계열 능력. 본문은 찾지 못함
- Anubis (펫, Super Auto Pets, 4등급, Unicorn Pack/Custom Pack) · 전투가 시작될 때 → 쓰러짐 계열 능력. 본문은 찾지 못함
- Chimera (펫, Super Auto Pets, 4등급, Unicorn Pack) · 쓰러질 때 → 마나 계열 능력. 본문은 찾지 못함
- Cyclops (펫, Super Auto Pets, 4등급, Unicorn Pack) · 아군의 레벨이 오를 때 → 레벨업, 마나 계열 능력. 본문은 찾지 못함
- Fairy (펫, Super Auto Pets, 4등급, Unicorn Pack/Custom Pack) · 살 때 → 장난감 계열 능력. 본문은 찾지 못함
- Kraken (펫, Super Auto Pets, 4등급, Unicorn Pack) · 전투가 시작될 때 → 적 방해 계열 능력. 본문은 찾지 못함
- Mimic (펫, Super Auto Pets, 4등급, Unicorn Pack/Custom Pack) · 아군이 셋 쓰러질 때마다 → 골드, 소환 계열 능력. 본문은 찾지 못함
- Minotaur (펫, Super Auto Pets, 4등급, Unicorn Pack) · 앞의 아군이 공격할 때 → 앞자리 지키기 계열 능력. 본문은 찾지 못함
- Old Mouse (펫, Super Auto Pets, 4등급, Unicorn Pack/Custom Pack) · 턴이 시작될 때 → 장난감 계열 능력. 본문은 찾지 못함
- Pegasus (펫, Super Auto Pets, 4등급, Unicorn Pack/Custom Pack) · 아군이 소환될 때 → 소환 계열 능력. 본문은 찾지 못함
- Roc (펫, Super Auto Pets, 4등급, Unicorn Pack) · 전투가 시작될 때 → 마나 계열 능력. 본문은 찾지 못함
- Rootling (펫, Super Auto Pets, 4등급, Unicorn Pack/Custom Pack) · 턴을 끝낼 때 → 아군 강화 계열 능력. 본문은 찾지 못함
- Tandgnost (펫, Super Auto Pets, 4등급, Unicorn Pack/Custom Pack) · 턴을 끝낼 때 → 분류 없는 계열 능력. 본문은 찾지 못함
- Tandgrisner (펫, Super Auto Pets, 4등급, Unicorn Pack/Custom Pack) · 턴을 끝낼 때 → 분류 없는 계열 능력. 본문은 찾지 못함
- Tiger Bug (펫, Super Auto Pets, 4등급, Unicorn Pack) · 앞자리가 빌 때 → 앞자리 지키기, 적 방해 계열 능력. 본문은 찾지 못함
- Unicorn (펫, Super Auto Pets, 4등급, Unicorn Pack) · 아군이 해로운 상태에 걸릴 때 → 해로운 상태 계열 능력. 본문은 찾지 못함
- Visitor (펫, Super Auto Pets, 4등급, Unicorn Pack) · 쓰러질 때 → 해로운 상태 계열 능력. 본문은 찾지 못함
- Worm of Sand (펫, Super Auto Pets, 4등급, Unicorn Pack) · 턴을 끝낼 때 → 새로고침 계열 능력. 본문은 찾지 못함
- Goblin Shark (펫, Super Auto Pets, 4등급, Custom Pack) · 전투가 시작될 때 → 적 방해 계열 능력. 본문은 찾지 못함
- Leafy Sea Dragon (펫, Super Auto Pets, 4등급, Custom Pack) · 전투가 시작될 때 → 사고팔기, 레벨업 계열 능력. 본문은 찾지 못함
- Spider Crab (펫, Super Auto Pets, 4등급, Custom Pack) · 아군이 공격할 때 → 앞자리 지키기 계열 능력. 본문은 찾지 못함
- Tardigrade (펫, Super Auto Pets, 4등급, Custom Pack) · 쓰러질 때 → 소환, 해로운 상태 계열 능력. 본문은 찾지 못함
- Bloodhound (펫, Super Auto Pets, 4등급, Custom Pack) · 아군을 팔 때 → 사고팔기 계열 능력. 본문은 찾지 못함
- Red Lipped Batfish (펫, Super Auto Pets, 4등급, Custom Pack) · 전투가 시작될 때 → 적 방해 계열 능력. 본문은 찾지 못함
- Spiny Bush Viper (펫, Super Auto Pets, 4등급, Custom Pack) · 쓰러질 때 → 적 방해 계열 능력. 본문은 찾지 못함

#### 5등급

- Blue Jay (펫, Super Auto Pets, 5등급, Custom Pack) · 쓰러질 때 → 음식 계열 능력. 본문은 찾지 못함
- Farmer Crow (펫, Super Auto Pets, 5등급, Custom Pack) · 쓰러질 때 → 음식 계열 능력. 본문은 찾지 못함
- Flounder (펫, Super Auto Pets, 5등급, Custom Pack) · 음식을 둘 먹을 때마다 → 레벨업 계열 능력. 본문은 찾지 못함
- Tarantula Hawk (펫, Super Auto Pets, 5등급, Custom Pack) · 전투가 시작될 때 → 적 방해 계열 능력. 본문은 찾지 못함
- Venus Flytrap (펫, Super Auto Pets, 5등급, Custom Pack) · 팔 때 → 사고팔기 계열 능력. 본문은 찾지 못함
- Axolotl (펫, Super Auto Pets, 5등급, Puppy Pack) · 아군이 특전을 얻을 때 → 특전 계열 능력. 본문은 찾지 못함
- Mosasaurus (펫, Super Auto Pets, 5등급, Puppy Pack) · 내 장난감이 부서질 때 → 장난감 계열 능력. 본문은 찾지 못함
- Orchid Mantis (펫, Super Auto Pets, 5등급, Puppy Pack) · 전투가 시작될 때 → 사고팔기 계열 능력. 본문은 찾지 못함
- Panther (펫, Super Auto Pets, 5등급, Puppy Pack) · 늘 작동하는 능력으로 → 특전 계열 능력. 본문은 찾지 못함
- Snapping Turtle (펫, Super Auto Pets, 5등급, Puppy Pack) · 쓰러질 때 → 특전 계열 능력. 본문은 찾지 못함
- Sting Ray (펫, Super Auto Pets, 5등급, Puppy Pack) · 살 때 → 장난감 계열 능력. 본문은 찾지 못함
- Stonefish (펫, Super Auto Pets, 5등급, Puppy Pack) · 쓰러질 때 → 분류 없는 계열 능력. 본문은 찾지 못함
- Ibex (펫, Super Auto Pets, 5등급, Star Pack) · 적이 다치거나 밀릴 때 → 적 방해 계열 능력. 본문은 찾지 못함
- Beluga Whale (펫, Super Auto Pets, 5등급, Golden Pack) · 음식을 먹을 때 → 소환 계열 능력. 본문은 찾지 못함
- Blue Ringed Octopus (펫, Super Auto Pets, 5등급, Golden Pack) · 살 때 → 사고팔기 계열 능력. 본문은 찾지 못함
- Crane (펫, Super Auto Pets, 5등급, Golden Pack) · 앞의 아군이 다칠 때 → 특전 계열 능력. 본문은 찾지 못함
- Egyptian Vulture (펫, Super Auto Pets, 5등급, Golden Pack/Custom Pack) · 적을 쓰러뜨릴 때 → 쓰러짐 계열 능력. 본문은 찾지 못함
- Emu (펫, Super Auto Pets, 5등급, Golden Pack) · 앞자리가 빌 때 → 앞자리 지키기 계열 능력. 본문은 찾지 못함
- Fire Ant (펫, Super Auto Pets, 5등급, Golden Pack) · 쓰러질 때 → 쓰러짐 계열 능력. 본문은 찾지 못함
- Giant Isopod (펫, Super Auto Pets, 5등급, Golden Pack/Custom Pack) · 쓰러질 때 → 트럼펫 계열 능력. 본문은 찾지 못함
- Macaque (펫, Super Auto Pets, 5등급, Golden Pack) · 전투가 시작될 때 → 사고팔기 계열 능력. 본문은 찾지 못함
- Maltese (펫, Super Auto Pets, 5등급, Golden Pack/Custom Pack) · 쓰러질 때 → 트럼펫, 마나 계열 능력. 본문은 찾지 못함
- Nurse Shark (펫, Super Auto Pets, 5등급, Golden Pack) · 쓰러질 때 → 트럼펫 계열 능력. 본문은 찾지 못함
- Nyala (펫, Super Auto Pets, 5등급, Golden Pack) · 쓰러질 때 → 트럼펫 계열 능력. 본문은 찾지 못함
- Secretary Bird (펫, Super Auto Pets, 5등급, Golden Pack) · 아군이 둘 쓰러질 때마다 → 소환 계열 능력. 본문은 찾지 못함
- Silver Fox (펫, Super Auto Pets, 5등급, Golden Pack) · 공격하기 전 → 골드 계열 능력. 본문은 찾지 못함
- Wolf (펫, Super Auto Pets, 5등급, Golden Pack) · 쓰러질 때 → 소환 계열 능력. 본문은 찾지 못함
- Amalgamation (펫, Super Auto Pets, 5등급, Unicorn Pack) · 아군이 소환될 때 → 마나, 해로운 상태, 소환 계열 능력. 본문은 찾지 못함
- Bad Dog (펫, Super Auto Pets, 5등급, Unicorn Pack) · 살 때 → 장난감 계열 능력. 본문은 찾지 못함
- Boitata (펫, Super Auto Pets, 5등급, Unicorn Pack/Custom Pack) · 공격하기 전 → 해로운 상태 계열 능력. 본문은 찾지 못함
- Hippocampus (펫, Super Auto Pets, 5등급, Unicorn Pack/Custom Pack) · 앞의 아군이 쓰러질 때 → 새로고침, 앞자리 지키기, 마나 계열 능력. 본문은 찾지 못함
- Kappa (펫, Super Auto Pets, 5등급, Unicorn Pack/Custom Pack) · 쓰러질 때 → 소환 계열 능력. 본문은 찾지 못함
- Kitsune (펫, Super Auto Pets, 5등급, Unicorn Pack) · 아군이 쓰러질 때 → 마나, 소환 계열 능력. 본문은 찾지 못함
- Loveland Frogman (펫, Super Auto Pets, 5등급, Unicorn Pack) · 아군이 뛰어나갈 때 → 앞자리 지키기 계열 능력. 본문은 찾지 못함
- Lusca (펫, Super Auto Pets, 5등급, Unicorn Pack/Custom Pack) · 쓰러질 때 → 마나 계열 능력. 본문은 찾지 못함
- Namazu (펫, Super Auto Pets, 5등급, Unicorn Pack/Custom Pack) · 쓰러질 때 → 마나, 트럼펫 계열 능력. 본문은 찾지 못함
- Nessie (펫, Super Auto Pets, 5등급, Unicorn Pack) · 쓰러질 때 → 새로고침 계열 능력. 본문은 찾지 못함
- Nurikabe (펫, Super Auto Pets, 5등급, Unicorn Pack/Custom Pack) · 늘 작동하는 능력으로 → 분류 없는 계열 능력. 본문은 찾지 못함
- Pixiu (펫, Super Auto Pets, 5등급, Unicorn Pack) · 쓰러질 때 → 마나 계열 능력. 본문은 찾지 못함
- Red Dragon (펫, Super Auto Pets, 5등급, Unicorn Pack) · 전투가 시작될 때 → 해로운 상태 계열 능력. 본문은 찾지 못함
- Salmon of Knowledge (펫, Super Auto Pets, 5등급, Unicorn Pack) · 전투가 시작될 때 → 레벨업 계열 능력. 본문은 찾지 못함
- Vampire Bat (펫, Super Auto Pets, 5등급, Unicorn Pack) · 적이 해로운 상태에 걸릴 때 → 해로운 상태 계열 능력. 본문은 찾지 못함
- Werewolf (펫, Super Auto Pets, 5등급, Unicorn Pack) · 전투가 시작될 때 → 분류 없는 계열 능력. 본문은 찾지 못함
- Brahma Chicken (펫, Super Auto Pets, 5등급, Custom Pack) · 쓰러질 때 → 쓰러짐 계열 능력. 본문은 찾지 못함
- Jackal (펫, Super Auto Pets, 5등급, Custom Pack) · 펫이 던져질 때 → 분류 없는 계열 능력. 본문은 찾지 못함
- Pacific Fanfish (펫, Super Auto Pets, 5등급, Custom Pack) · 전투가 시작될 때 → 골드 계열 능력. 본문은 찾지 못함
- Sea Cucumber (펫, Super Auto Pets, 5등급, Custom Pack) · 전투가 시작될 때 → 해로운 상태 계열 능력. 본문은 찾지 못함

#### 6등급

- Wolverine (펫, Super Auto Pets, 6등급, Turtle Pack) · 아군이 네 번 다칠 때마다 → 피격 계열 능력. 본문은 찾지 못함
- Albatross (펫, Super Auto Pets, 6등급, Custom Pack) · 늘 작동하는 능력으로 → 적 방해 계열 능력. 본문은 찾지 못함
- Black Bear (펫, Super Auto Pets, 6등급, Custom Pack) · 쓰러질 때 → 적 방해, 음식 계열 능력. 본문은 찾지 못함
- Chimpanzee (펫, Super Auto Pets, 6등급, Custom Pack) · 아군이 옥수수를 먹을 때 → 음식 계열 능력. 본문은 찾지 못함
- Coconut Crab (펫, Super Auto Pets, 6등급, Custom Pack) · 음식을 셋 먹을 때마다 → 음식 계열 능력. 본문은 찾지 못함
- Eagle Owl (펫, Super Auto Pets, 6등급, Custom Pack) · 쓰러질 때 → 쓰러짐 계열 능력. 본문은 찾지 못함
- Farmer Dog (펫, Super Auto Pets, 6등급, Custom Pack) · 턴을 끝낼 때 → 음식 계열 능력. 본문은 찾지 못함
- Harpy Eagle (펫, Super Auto Pets, 6등급, Custom Pack) · 다칠 때 → 소환 계열 능력. 본문은 찾지 못함
- Lamprey (펫, Super Auto Pets, 6등급, Custom Pack) · 아군이 쓰러질 때 → 피격 계열 능력. 본문은 찾지 못함
- Anglerfish (펫, Super Auto Pets, 6등급, Puppy Pack) · 살 때 → 사고팔기 계열 능력. 본문은 찾지 못함
- Elephant Seal (펫, Super Auto Pets, 6등급, Puppy Pack) · 특전을 얻을 때 → 특전 계열 능력. 본문은 찾지 못함
- Mantis Shrimp (펫, Super Auto Pets, 6등급, Puppy Pack) · 전투가 시작될 때 → 적 방해 계열 능력. 본문은 찾지 못함
- Mongoose (펫, Super Auto Pets, 6등급, Puppy Pack) · 살 때 → 장난감 계열 능력. 본문은 찾지 못함
- Puma (펫, Super Auto Pets, 6등급, Puppy Pack) · 늘 작동하는 능력으로 → 장난감 계열 능력. 본문은 찾지 못함
- Ammonite (펫, Super Auto Pets, 6등급, Star Pack) · 쓰러질 때 → 레벨업, 새로고침 계열 능력. 본문은 찾지 못함
- Real Velociraptor (펫, Super Auto Pets, 6등급, Star Pack) · 아군이 특전을 잃을 때 → 특전 계열 능력. 본문은 찾지 못함
- Terror Bird (펫, Super Auto Pets, 6등급, Star Pack/Custom Pack) · 전투가 시작될 때 → 딸기 계열 능력. 본문은 찾지 못함
- Therizinosaurus (펫, Super Auto Pets, 6등급, Star Pack/Custom Pack) · 전투가 시작될 때 → 딸기 계열 능력. 본문은 찾지 못함
- Bird of Paradise (펫, Super Auto Pets, 6등급, Golden Pack) · 7골드를 쓸 때마다 → 아군 강화, 골드 계열 능력. 본문은 찾지 못함
- Catfish (펫, Super Auto Pets, 6등급, Golden Pack) · 턴이 시작될 때 → 사고팔기 계열 능력. 본문은 찾지 못함
- Cobra (펫, Super Auto Pets, 6등급, Golden Pack) · 앞의 아군이 공격할 때 → 적 방해, 앞자리 지키기 계열 능력. 본문은 찾지 못함
- German Shepherd (펫, Super Auto Pets, 6등급, Golden Pack) · 아군이 소환될 때 → 소환 계열 능력. 본문은 찾지 못함
- Grizzly Bear (펫, Super Auto Pets, 6등급, Golden Pack) · 아군이 다섯 번 공격할 때마다 → 적 방해, 소환 계열 능력. 본문은 찾지 못함
- Highland Cow (펫, Super Auto Pets, 6등급, Golden Pack) · 전투가 시작될 때 → 트럼펫 계열 능력. 본문은 찾지 못함
- Markhor (펫, Super Auto Pets, 6등급, Golden Pack/Custom Pack) · 쓰러질 때 → 트럼펫 계열 능력. 본문은 찾지 못함
- Oyster (펫, Super Auto Pets, 6등급, Golden Pack) · 팔 때 → 골드, 사고팔기 계열 능력. 본문은 찾지 못함
- Pteranodon (펫, Super Auto Pets, 6등급, Golden Pack) · 아군이 쓰러질 때 → 쓰러짐 계열 능력. 본문은 찾지 못함
- Rockhopper Penguin (펫, Super Auto Pets, 6등급, Golden Pack/Custom Pack) · 앞자리가 빌 때 → 앞자리 지키기, 트럼펫 계열 능력. 본문은 찾지 못함
- Warthog (펫, Super Auto Pets, 6등급, Golden Pack) · 쓰러질 때 → 쓰러짐 계열 능력. 본문은 찾지 못함
- Wildebeest (펫, Super Auto Pets, 6등급, Golden Pack) · 공격하기 전 → 트럼펫 계열 능력. 본문은 찾지 못함
- Akhlut (펫, Super Auto Pets, 6등급, Unicorn Pack/Custom Pack) · 쓰러질 때 → 마나 계열 능력. 본문은 찾지 못함
- Bakunawa (펫, Super Auto Pets, 6등급, Unicorn Pack/Custom Pack) · 전투가 시작될 때 → 해로운 상태 계열 능력. 본문은 찾지 못함
- Behemoth (펫, Super Auto Pets, 6등급, Unicorn Pack) · 턴을 끝낼 때 → 아군 강화 계열 능력. 본문은 찾지 못함
- Cerberus (펫, Super Auto Pets, 6등급, Unicorn Pack) · 앞자리가 빌 때 → 앞자리 지키기, 소환 계열 능력. 본문은 찾지 못함
- Cockatrice (펫, Super Auto Pets, 6등급, Unicorn Pack/Custom Pack) · 전투가 시작될 때 → 적 방해 계열 능력. 본문은 찾지 못함
- Hydra (펫, Super Auto Pets, 6등급, Unicorn Pack) · 쓰러질 때 → 소환 계열 능력. 본문은 찾지 못함
- Jersey Devil (펫, Super Auto Pets, 6등급, Unicorn Pack/Custom Pack) · 아군이 소환될 때 → 레벨업, 소환 계열 능력. 본문은 찾지 못함
- Leviathan (펫, Super Auto Pets, 6등급, Unicorn Pack/Custom Pack) · 턴이 시작될 때 → 레벨업, 사고팔기 계열 능력. 본문은 찾지 못함
- Manticore (펫, Super Auto Pets, 6등급, Unicorn Pack) · 늘 작동하는 능력으로 → 해로운 상태 계열 능력. 본문은 찾지 못함
- Phoenix (펫, Super Auto Pets, 6등급, Unicorn Pack) · 쓰러질 때 → 해로운 상태 계열 능력. 본문은 찾지 못함
- Questing Beast (펫, Super Auto Pets, 6등급, Unicorn Pack/Custom Pack) · 팔 때 → 장난감 계열 능력. 본문은 찾지 못함
- Quetzalcoatl (펫, Super Auto Pets, 6등급, Unicorn Pack) · 턴을 끝낼 때 → 레벨업 계열 능력. 본문은 찾지 못함
- Sea Serpent (펫, Super Auto Pets, 6등급, Unicorn Pack) · 늘 작동하는 능력으로 → 마나, 적 방해 계열 능력. 본문은 찾지 못함
- Sleipnir (펫, Super Auto Pets, 6등급, Unicorn Pack) · 전투가 시작될 때 → 마나 계열 능력. 본문은 찾지 못함
- Small One (펫, Super Auto Pets, 6등급, Unicorn Pack/Custom Pack) · 소환될 때 → 피격 계열 능력. 본문은 찾지 못함
- Team Spirit (펫, Super Auto Pets, 6등급, Unicorn Pack) · 아군의 레벨이 오를 때 → 레벨업 계열 능력. 본문은 찾지 못함
- Winter Spirit (펫, Super Auto Pets, 6등급, Unicorn Pack/Custom Pack) · 턴을 끝낼 때 → 마나 계열 능력. 본문은 찾지 못함
- Yeti (펫, Super Auto Pets, 6등급, Unicorn Pack) · 턴이 시작될 때 → 새로고침 계열 능력. 본문은 찾지 못함
- Amargasaurus (펫, Super Auto Pets, 6등급, Custom Pack) · 아군이 다칠 때 → 피격 계열 능력. 본문은 찾지 못함
- Yellow Boxfish (펫, Super Auto Pets, 6등급, Custom Pack) · 쓰러질 때 → 적 방해 계열 능력. 본문은 찾지 못함
- Sunfish (펫, Super Auto Pets, 6등급, Custom Pack) · 전투가 시작될 때 → 적 방해 계열 능력. 본문은 찾지 못함

## 5. Storybook Brawl: 앞줄 넷과 뒷줄 셋, 선과 악

검색어: 캐릭터, 보물, 영웅, 주문, Slay, Last Breath, Support, Quest

- 자리 (규칙, Storybook Brawl) · 캐릭터는 앞줄 1~4번, 뒷줄 5~7번에 서고 → 뒷줄의 지원(Support) 캐릭터는 자기 앞의 둘을 강화한다
- 표시 능력 네 가지 (규칙, Storybook Brawl) · Slay는 적을 공격해 쓰러뜨릴 때, Last Breath는 쓰러질 때, Quest는 조건을 채우면 보상을 준다 → Support는 앞에 선 아군에게 붙는다
- 금색 캐릭터 (규칙, Storybook Brawl) · 같은 캐릭터를 합치면 금색이 된다 → 기본 능력치가 두 배가 되고 효과도 대부분 두 배다. Quest는 금색이 되면 사라진다
- 선과 악, 종족 (규칙, Storybook Brawl) · 캐릭터는 Good이나 Evil, 그리고 Animal, Dwarf, Dragon, Fairy, Mage, Monster, Royal, Treant 같은 종족을 지닌다 → 영웅과 보물이 이 표시를 보고 효과를 준다
- 비행과 원거리 (규칙, Storybook Brawl) · 비행은 뒷줄을 노리고 → 원거리는 공격할 때 반격 피해를 받지 않는다. 데이터에 표시로만 있고 풀이는 코드의 구현으로 읽었다
- Happy Little Tree (캐릭터, Storybook Brawl, 2단계, Good/Treant) · 능력 없이 → 전투 밖의 효과만 있다고 표시된 캐릭터다
- Tiny (캐릭터, Storybook Brawl, 2단계, Dwarf) · 체력 1에 공격 6으로 → 한 번 크게 때리고 쓰러진다
- B-a-a-d Billy Gruff (캐릭터, Storybook Brawl, 2단계, Evil/Animal) · 전투 능력은 없고 → 상점에서 쓰는 능력은 자료에 없다
- Kitty Cutpurse (캐릭터, Storybook Brawl, 2단계, Evil/Animal) · Slay에 성공하면 → 전투 밖의 보상을 준다. 내용은 자료에 없다
- Baby Dragon (캐릭터, Storybook Brawl, 2단계, Dragon) · 날아서 → 뒷줄을 친다
- Mad Mim (캐릭터, Storybook Brawl, 2단계, Evil/Mage) · 지원하면 → 앞의 아군 공격이 오른다
- Baby Root (캐릭터, Storybook Brawl, 2단계, Good/Treant) · 지원하면 → 앞의 아군 체력이 오른다
- Black Cat (캐릭터, Storybook Brawl, 2단계, Evil/Animal) · 쓰러지면 → 고양이 하나를 남긴다
- Bossy (캐릭터, Storybook Brawl, 2단계, Dwarf) · 살아 있으면 → 모든 드워프가 강해진다
- Crafty (캐릭터, Storybook Brawl, 2단계, Dwarf) · 가진 보물 수만큼 → 자신이 강해진다
- Lonely Prince (캐릭터, Storybook Brawl, 2단계, Good/Royal) · 전투 능력은 없고 → 다른 캐릭터를 만나 변하는 역할로 보이나 자료에 내용이 없다
- Wizard's Familiar (캐릭터, Storybook Brawl, 2단계, Animal/Mage) · 주문을 쓸 때마다 → 자신이 영구히 강해진다
- Sherwood Sureshot (캐릭터, Storybook Brawl, 2단계, Good/Royal) · 원거리로 → 피해 없이 때린다
- Humpty Dumpty (캐릭터, Storybook Brawl, 2단계, Good/Egg) · 능력치가 단계에 비해 크지만 → 전투에서 쓰러지면 영영 사라진다
- Labyrinth Minotaur (캐릭터, Storybook Brawl, 2단계, Evil/Monster) · 살아 있으면 → 다른 악 캐릭터의 공격이 오른다
- Rainbow Unicorn (캐릭터, Storybook Brawl, 2단계, Good/Animal) · 살아 있으면 → 다른 선 캐릭터의 체력이 오른다. 데이터에는 Zebracorn이라는 이름도 있다
- Cinder-Ella (캐릭터, Storybook Brawl, 2단계, Royal/Mage) · 주문을 네 번 쓰면 → Quest를 끝낸다
- Polywoggle (캐릭터, Storybook Brawl, 2단계, Animal) · Slay에 성공하면 → 한 단계 높은 무작위 캐릭터로 변하고 쌓은 능력치를 가져간다
- The White Stag (캐릭터, Storybook Brawl, 3단계, Good/Animal) · 공격하기 전에 → 뒤의 아군들이 강해진다
- Brave Princess (캐릭터, Storybook Brawl, 3단계, Good/Royal) · Slay를 세 번 하면 → Quest를 끝낸다. 전투당 한 번씩 센다
- Trojan Donkey (캐릭터, Storybook Brawl, 3단계, Animal) · 맞고 살아남으면 → 내 단계 이하의 무작위 캐릭터가 나온다
- Princess Peep (캐릭터, Storybook Brawl, 3단계, Good/Royal) · 쓰러지면 → 양 셋을 남긴다
- Queen of Hearts (Evil Queen) (캐릭터, Storybook Brawl, 단계 미확인, Evil) · 다른 악 캐릭터가 쓰러질 때마다 → 자신이 영구히 강해진다
- Wicked Witch of the West (캐릭터, Storybook Brawl, 3단계, Evil/Mage) · 지원하면 → 앞의 악 캐릭터만 강해진다
- Good Witch of the North (캐릭터, Storybook Brawl, 3단계, Good/Mage) · 지원하면 → 앞의 선 캐릭터만 강해진다
- Lucky (캐릭터, Storybook Brawl, 3단계, Dwarf) · 쓰러지면 → 전투 밖의 보상을 준다. 내용은 자료에 없다
- Spell Weaver (캐릭터, Storybook Brawl, 3단계, Evil/Mage) · 주문을 쓸 때마다 → 원거리 공격이 영구히 오른다
- Shadow Assassin (캐릭터, Storybook Brawl, 3단계, Evil/Monster) · 아군 누구든 Slay에 성공하면 → 자신의 공격이 오른다
- Sleeping Princess (캐릭터, Storybook Brawl, 3단계, Good/Royal) · 공격 0으로 자고 있다가 → 깨어나면 강한 모습으로 변한다. 깨는 조건은 자료에 없다
- Darkwood Creeper (캐릭터, Storybook Brawl, 3단계, Evil/Treant) · 아군이 맞고 살아남을 때마다 → 그 아군의 공격이 오른다
- Ogre Princess (캐릭터, Storybook Brawl, 3단계, Good/Royal/Monster) · Slay에 성공하면 → 전투 밖의 보상을 준다. 내용은 자료에 없다
- Dubly (캐릭터, Storybook Brawl, 3단계, Dwarf) · 다른 효과로 강해질 때마다 → 같은 만큼 한 번 더 강해진다
- Prized Pig (캐릭터, Storybook Brawl, 3단계, Animal) · 쓰러지면 → 전투 밖의 보상을 준다. 살아남기만 하면 이득이 없다
- Vain-Pire (캐릭터, Storybook Brawl, 3단계, Evil/Monster) · Slay에 성공할 때마다 → 자신이 영구히 강해진다
- Princess Wight (캐릭터, Storybook Brawl, 3단계, Evil/Royal) · Quest를 지닌다 → 조건은 자료에 없다
- Wretched Mummy (캐릭터, Storybook Brawl, 3단계, Evil/Monster) · 쓰러지면 → 자기 공격만큼 무작위 적에게 터진다
- Water Wraith (캐릭터, Storybook Brawl, 3단계, Evil/Monster) · 옆의 아군이 쓰러지면 → 자신이 영구히 강해진다
- Fanny (캐릭터, Storybook Brawl, 4단계, Dwarf) · 지원하면 → 앞의 드워프가 크게 강해진다
- Amy (캐릭터, Storybook Brawl, 4단계, Dwarf) · 원거리로 → 피해 없이 때린다
- Juliet (캐릭터, Storybook Brawl, 4단계, Good/Royal) · Romeo보다 먼저 쓰러지면 → Romeo가 쓰러질 때 되살아난다
- Lady of the Lake (캐릭터, Storybook Brawl, 4단계, Good/Mage) · 원거리이면서 지원하면 → 앞의 아군 체력이 오른다
- Sporko (캐릭터, Storybook Brawl, 4단계, Evil/Mage) · 원거리이면서 지원하면 → 앞의 아군 공격이 오른다
- Heartwood Guardian (캐릭터, Storybook Brawl, 4단계, Good/Treant) · 전투가 시작되면 → 앞의 트리언트가 영구히 강해진다
- The Chupacabra (캐릭터, Storybook Brawl, 4단계, Evil/Monster) · Slay에 성공하면 → 모든 괴물의 공격이 영구히 오른다
- Lightning Dragon (캐릭터, Storybook Brawl, 4단계, Dragon) · 전투가 시작되자마자 → 순서와 상관없이 먼저 한 번 날아가 때린다
- Court Wizard (캐릭터, Storybook Brawl, 4단계, Good/Mage) · 왕족이 공격하다 쓰러지면 → 바로 뒤이어 공격한다
- Medusa (캐릭터, Storybook Brawl, 4단계, Evil/Monster) · 공격하기 전에 → 상대를 공격 0의 석상으로 바꾼다
- Bearded Vulture (캐릭터, Storybook Brawl, 4단계, Evil/Animal) · 다른 동물이 쓰러질 때마다 → 자신이 영구히 강해진다
- Fairy Godmother (캐릭터, Storybook Brawl, 4단계, Good/Fairy/Mage) · 살아 있으면 → 모든 선 캐릭터가 강해진다
- Friendly Spirit (캐릭터, Storybook Brawl, 4단계, Good/Monster) · 쓰러지면 → 무작위 아군에게 자기 능력치를 전부 준다
- Puff Puff (캐릭터, Storybook Brawl, 4단계, Good) · 쓰러지면 → 앞으로 나올 것까지 모든 Puff Puff가 영구히 강해진다
- The Nutcracker (캐릭터, Storybook Brawl, 4단계, Good/Treant) · 네 전투에서 맞고 살아남으면 → Quest를 끝낸다
- Copycat (캐릭터, Storybook Brawl, 4단계, Animal/Mage) · 공격하고 나면 → 뒤에 선 아군의 Last Breath를 쓰러지지 않아도 발동시킨다
- Grim Soul (캐릭터, Storybook Brawl, 4단계, Monster) · 쓰러지면 → 무작위 아군의 Slay를 발동시킨다
- Hungry Hungry Hippocampus (캐릭터, Storybook Brawl, 4단계, Good/Animal) · 동물이 소환될 때마다 → 체력이 영구히 오른다
- King Arthur (캐릭터, Storybook Brawl, 4단계, Good/Royal) · 전투가 시작되면 → 금색 왕족만 영구히 강해진다
- Soltak Ancient (캐릭터, Storybook Brawl, 4단계, Good/Treant) · 살아 있으면 → 뒤에 선 아군이 무적이다
- Monster Book (캐릭터, Storybook Brawl, 4단계, Evil/Monster) · 쓰러지면 → 무작위 전투 주문을 쓴다
- Feasting Dragon (캐릭터, Storybook Brawl, 4단계, Dragon) · Slay에 성공하면 → 전투 밖의 보상을 준다. 내용은 자료에 없다
- Broc Lee (캐릭터, Storybook Brawl, 4단계, Evil/Treant) · 맞고 살아남을 때마다 → 공격이 영구히 크게 오른다
- Wombats in Disguise (캐릭터, Storybook Brawl, 5단계) · 쓰러지면 → 무작위 캐릭터가 나오고 자기 능력치를 물려받는다
- Baby Bear (캐릭터, Storybook Brawl, 5단계, Good/Animal) · 쓰러지면 Papa Bear가 나온다 → Papa Bear가 쓰러지면 Mama Bear가 나온다
- Lancelot (캐릭터, Storybook Brawl, 5단계, Good/Royal) · Slay에 성공할 때마다 영구히 크게 강해진다 → 강화를 스물다섯 번 받으면 Quest를 끝낸다
- Angry (캐릭터, Storybook Brawl, 5단계, Dwarf) · 맞고 살아남으면 → 모든 드워프가 영구히 강해진다
- Three Big Pigs (캐릭터, Storybook Brawl, 5단계, Evil/Animal) · 쓰러지면 → 돼지 셋을 남긴다
- Tweedle Dee (캐릭터, Storybook Brawl, 5단계, Dwarf) · 쓰러지면 공격과 체력이 맞바뀐 Tweedle Dum이 나온다 → 공격 특화가 체력 특화로 이어진다
- Southern Siren (캐릭터, Storybook Brawl, 5단계, Evil/Monster) · Slay에 성공하면 → 쓰러뜨린 적이 내 편으로 나온다
- Rotten Appletree (캐릭터, Storybook Brawl, 5단계, Evil/Treant) · 공격받기 전에 → 때리려는 적의 체력을 1로 만든다
- Cupid (캐릭터, Storybook Brawl, 5단계, Evil/Fairy) · 날아가 때리면 → 맞은 적이 자기 편을 한 번 공격한다
- Aon (캐릭터, Storybook Brawl, 5단계, Evil/Mage) · 주문을 쓸 때마다 → 모든 마법사의 공격이 영구히 오른다
- Baba Yaga (캐릭터, Storybook Brawl, 5단계, Evil/Monster/Mage) · 지원하면 → 앞의 아군 공격이 오르고 그들의 Slay가 한 번 더 발동한다
- Shoulder Faeries (캐릭터, Storybook Brawl, 5단계, Fairy) · 전투에 나올 때 → 악 가운데 가장 높은 공격과 선 가운데 가장 높은 체력을 가져온다
- Robin Wood (캐릭터, Storybook Brawl, 5단계, Good/Treant) · 전투가 시작되면 → 가장 강한 적의 공격을 빼앗아 가장 약한 아군에게 준다
- Romeo (캐릭터, Storybook Brawl, 3단계, Good/Royal) · 쓰러질 때 → 먼저 쓰러진 Juliet을 강하게 되살린다
- Empress Pea (캐릭터, Storybook Brawl, 6단계, Royal) · 지원 효과를 받으면 자신도 한 번 더 강해지고 → 쓰러지면 지원해 준 아군에게 자기 능력치를 준다
- Sheep in Wolf's Clothing (캐릭터, Storybook Brawl, 4단계, Evil/Animal) · 쓰러지면 → 훨씬 큰 양이 나온다
- Jormungand (캐릭터, Storybook Brawl, 6단계, Monster) · 자신이나 아군이 Slay에 성공할 때마다 → 아주 크게 강해진다. 자기 Slay만 영구히 남는다
- Boom Hilda (캐릭터, Storybook Brawl, 6단계, Evil/Monster/Mage) · 원거리이면서 지원하면 → 앞의 아군 공격이 크게 오른다
- The Green Knight (캐릭터, Storybook Brawl, 6단계, Good/Treant) · 지원하면 → 앞의 아군 체력이 크게 오른다
- Lordy (캐릭터, Storybook Brawl, 6단계, Dwarf) · 전투가 시작되면 → 드워프 수에 비례해 모든 드워프가 강해진다
- Doombreath (캐릭터, Storybook Brawl, 6단계, Evil/Dragon) · 공격하면 → 대상과 그 뒤의 적까지 함께 맞는다
- Hercules (캐릭터, Storybook Brawl, 6단계, Good/Royal) · 처음부터 매우 크고 → 피해량을 채우는 Quest를 지닌다
- Echowood (캐릭터, Storybook Brawl, 6단계, Treant) · 다른 아군이 영구 강화를 받을 때마다 → 같은 만큼 자신도 강해진다
- Burn Beard (캐릭터, Storybook Brawl, 6단계, Evil/Treant) · 공격이 오를 때마다 → 같은 만큼 체력도 오른다
- Good Boy (캐릭터, Storybook Brawl, 6단계, Good/Animal) · 쓰러지면 → 모든 선 아군에게 자기 능력치를 전부 준다
- Scion of the Storm (캐릭터, Storybook Brawl, 6단계) · 전투에 나올 때 → 이번 게임에 쓴 주문 수만큼 강해진다
- Ashwood Elm (캐릭터, Storybook Brawl, 6단계, Evil/Treant) · 전투가 시작되면 → 모든 트리언트의 공격이 자기 체력만큼 영구히 오른다
- Bearstine (캐릭터, Storybook Brawl, 6단계, Animal) · 동물이 소환되면 → 그 동물의 능력치가 두 배가 된다
- The Great Pumpkin (캐릭터, Storybook Brawl, 6단계, Evil) · 쓰러지면 → 그 전투에서 쓰러진 악 캐릭터마다 한 단계 낮은 악 캐릭터가 나온다
- Oni Tyrant (캐릭터, Storybook Brawl, 6단계, Evil/Monster) · 괴물이 공격하기 전에 → 영구히 크게 강해진다
- Captain Croc (캐릭터, Storybook Brawl, 6단계, Evil/Animal) · 쓰러지면 효과가 있지만 → 도구가 계산을 포기해 내용이 없다
- Needle Nose Daggers (보물, Storybook Brawl, 2단계) · 갖고 있으면 → 아군 전체의 공격이 오른다
- Dancing Sword (보물, Storybook Brawl, 2단계) · 갖고 있으면 → 악 아군이 강해진다
- Fountain of Youth (보물, Storybook Brawl, 2단계) · 갖고 있으면 → 선 아군이 강해진다
- Corrupted Heartwood (보물, Storybook Brawl, 2단계) · 동물과 트리언트가 강해지고 → 선이던 것이 악으로 바뀐다
- Crown of Atlas (보물, Storybook Brawl, 2단계) · 동물이 강해지고 → 악이던 것이 선으로 바뀐다
- Shepherd's Sling (보물, Storybook Brawl, 2~3단계) · 갖고 있으면 → 3단계 이하 캐릭터만 강해진다
- Dragon Nest (보물, Storybook Brawl, 2단계) · 갖고 있으면 → 드래곤이 크게 강해진다
- Noble Steed (보물, Storybook Brawl, 2단계) · 갖고 있으면 → Quest가 남은 캐릭터가 강해진다
- Easter Egg (보물, Storybook Brawl, 2단계) · 갖고 있으면 → 금색 캐릭터가 강해진다
- Ring of Meteors (보물, Storybook Brawl, 2단계) · 전투가 시작되면 → 양 팀 모두에게 1 피해를 준다. 체력 1인 적이 쓰러진다
- Jack's Jumping Beans (보물, Storybook Brawl, 2단계) · 전투가 시작되면 → 무작위 아군 하나가 강해진다
- Book of Heroes (보물, Storybook Brawl, 2단계) · 선 아군이 악을 쓰러뜨리면 → 강해진다
- Monster Manual (보물, Storybook Brawl, 2단계) · 괴물이 쓰러지면 → 그 괴물의 공격이 영구히 오른다
- Hermes' Sandals (보물, Storybook Brawl, 2단계) · 이름만 있고 → 전투 효과는 자료에 없다
- Bad Moon (보물, Storybook Brawl, 3단계) · 아군이 Slay에 성공하면 → 그 아군이 강해진다
- Cloak of the Assassin (보물, Storybook Brawl, 3단계) · 갖고 있으면 → Slay를 지닌 아군이 강해진다
- Deepstone Mine (보물, Storybook Brawl, 3단계) · 갖고 있으면 → 드워프가 강해진다
- Ancient Sarcophagus (보물, Storybook Brawl, 3단계) · 악 아군이 쓰러질 때마다 → 무작위 적에게 피해를 준다
- Eye of Ares (보물, Storybook Brawl, 3단계) · 갖고 있으면 → 양 팀 전체의 공격이 오른다
- Ring of Thunder (보물, Storybook Brawl, 3단계) · 이름만 있고 → 효과는 자료에 없다
- Power Orb (보물, Storybook Brawl, 3단계) · 갖고 있으면 → 아군 전체가 조금 강해진다
- Sting (보물, Storybook Brawl, 3단계) · 1번 자리의 아군만 → 공격이 크게 오른다
- Haunted Helm (보물, Storybook Brawl, 3단계) · 1번 자리의 아군만 → 체력이 크게 오른다
- Tell Tale Quiver (보물, Storybook Brawl, 3단계) · 뒷줄의 원거리 아군만 → 강해진다
- Ring of Revenge (보물, Storybook Brawl, 3단계) · 앞줄 아군이 쓰러지면 → 그 뒤의 아군이 강해진다
- Cursed Throne (보물, Storybook Brawl, 2단계) · 왕족이 괴물로도 세어지고 → 쓰러뜨릴 때마다 강해진다
- Deck of Many Things (보물, Storybook Brawl, 4단계) · 전투가 시작되면 → 무작위 전투 주문이 나간다
- Ugly Gosling Helm (보물, Storybook Brawl, 4단계) · 전투가 시작되면 → 공격이 가장 낮은 아군이 크게 강해진다
- Other Hand of Vekna (보물, Storybook Brawl, 4단계) · 아군이 쓰러지면 → 같은 줄의 아군이 강해진다
- Coin of Charon (보물, Storybook Brawl, 4단계) · 전투마다 처음 쓰러진 아군이 → 영구히 강해진다
- Moonsong Horn (보물, Storybook Brawl, 4단계) · 갖고 있으면 → 아군 전체가 조금 강해진다
- Reduplicator (보물, Storybook Brawl, 4단계) · 전투마다 처음 소환된 캐릭터가 → 하나 더 나온다
- Ring of Rage (보물, Storybook Brawl, 4단계) · 1번 자리의 아군만 → 공격이 오른다
- Horn of Olympus (보물, Storybook Brawl, 5단계) · 갖고 있으면 → 지원이 앞의 둘이 아니라 앞줄 전체에 붙는다
- Tree of Life (보물, Storybook Brawl, 5단계) · 아군이 쓰러질 때마다 → 남은 아군이 완전히 회복한다
- Dracula's Saber (보물, Storybook Brawl, 5단계) · 적이 쓰러질 때마다 → 아군 전체가 강해진다
- Exploding Mittens (보물, Storybook Brawl, 5단계) · 아군이 쓰러질 때마다 → 적 전체에게 1 피해를 준다
- Monkey's Paw (보물, Storybook Brawl, 5단계) · 캐릭터를 여섯 이하만 놓으면 → 전체가 크게 강해진다
- Summoning Portal (보물, Storybook Brawl, 5단계) · 소환될 때마다 → 점점 더 큰 보너스를 받고 나온다
- Six of Shields (보물, Storybook Brawl, 5단계) · 갖고 있으면 → 아군 전체의 체력이 오른다
- Sword of Fire and Ice (보물, Storybook Brawl, 5단계) · 앞줄은 체력, 뒷줄은 공격이 → 크게 오른다
- Ivory Owl (보물, Storybook Brawl, 6단계) · 전투가 시작되면 → 아군 전체가 강해진다
- Spear of Achilles (보물, Storybook Brawl, 6단계) · 아군이 공격할 때마다 → 그 아군이 먼저 강해진다
- Phoenix Feather (보물, Storybook Brawl, 6단계) · 공격이 가장 높은 아군이 쓰러지면 → 전투당 한 번 온전히 되살아난다
- The 9th Book of Merlin (보물, Storybook Brawl, 6단계) · 마법사가 쓰러질 때마다 → 무작위 전투 주문을 쓴다
- The Singing Sword (보물, Storybook Brawl, 6단계) · 앞줄 아군의 → 공격이 아주 크게 오른다
- Mimic (보물, Storybook Brawl, 6단계) · 다른 보물의 효과를 → 한 번 더 내는 역할로 구현되어 있다
- Magic Sword +100 (보물, Storybook Brawl, 7단계) · 1번 자리의 아군이 → 공격 100을 더 얻는다
- Mirror Mirror (보물, Storybook Brawl, 7단계) · 앞줄 아군이 쓰러지면 → 1/1 복제가 나와 능력을 한 번 더 쓴다
- The Round Table (보물, Storybook Brawl, 7단계) · 전투가 시작되면 → 공격과 체력 중 낮은 쪽이 높은 쪽과 같아진다
- The World Tree (보물, Storybook Brawl, 7단계) · 갖고 있으면 → 모든 아군이 모든 종족과 선, 악으로 세어진다
- Fairy Queen's Wand (보물, Storybook Brawl, 7단계) · 갖고 있으면 → 아군 전체가 크게 강해진다
- Mrs. Claus (영웅, Storybook Brawl, 시작 영웅) · 갖고 시작하면 → 선 아군이 늘 조금 강하다
- Krampus (영웅, Storybook Brawl, 시작 영웅) · 갖고 시작하면 → 악 아군이 늘 조금 강하다
- Merlin (영웅, Storybook Brawl, 시작 영웅) · 주문을 쓸 때마다 → 무작위 아군이 영구히 강해진다
- Geppetto (영웅, Storybook Brawl, 시작 영웅) · 소환되는 캐릭터가 → 내 단계만큼 영구히 강해져 나온다
- Muerte (영웅, Storybook Brawl, 시작 영웅) · 전투마다 처음 발동하는 Last Breath가 → 두 번 나간다
- Charon (영웅, Storybook Brawl, 시작 영웅) · 전투마다 처음 쓰러진 2단계 이상 아군이 → 영구히 강해진다
- Evella (영웅, Storybook Brawl, 시작 영웅) · 동물이 쓰러질 때마다 → 악 아군 전체의 공격이 오른다
- Sad Dracula (영웅, Storybook Brawl, 시작 영웅) · 1번 자리의 아군이 Slay를 얻고 → 쓰러뜨릴 때마다 공격이 오른다
- Fallen Angel (영웅, Storybook Brawl, 시작 영웅) · 악이 셋 이상이면 공격, 선이 셋 이상이면 체력이 → 아군 전체에 붙는다. 둘을 섞게 된다
- The Fates (영웅, Storybook Brawl, 시작 영웅) · 금색 아군이 → 더 강해진다
- Mihri, King Lion (영웅, Storybook Brawl, 시작 영웅) · 왕족에게 쌓아 가는 보너스가 붙는다 → 전투 밖에서 키운다
- Trophy Hunter (영웅, Storybook Brawl, 시작 영웅) · 아군이 적을 쓰러뜨리면 → 쓰러지지 않아도 자기 Last Breath가 발동한다
- Beauty (영웅, Storybook Brawl, 시작 영웅) · 선 아군은 악으로도, 악 아군은 선으로도 → 세어진다
- Jack's Giant (영웅, Storybook Brawl, 시작 영웅) · 앞줄 아군의 → 체력이 늘 조금 높다
- Falling Stars (주문, Storybook Brawl, 2단계, 0골드) · 양 팀 모두에게 → 1 피해를 준다. 전투 전에 걸어 둔다
- Shrivel (주문, Storybook Brawl, 5단계) · 무작위 적의 → 공격과 체력을 12 깎는다
- Earthquake (주문, Storybook Brawl, 3단계) · 적 앞줄 전체에 → 피해를 준다
- Fireball (주문, Storybook Brawl, 4단계) · 적 앞줄에 → 피해를 준다. 앞줄이 없으면 뒷줄이다
- Lightning Bolt (주문, Storybook Brawl, 4단계) · 적 뒷줄 하나에게 → 피해를 준다
- Smite (주문, Storybook Brawl, 6단계) · 무작위 적 하나에게 → 큰 피해를 준다
- Fog (주문, Storybook Brawl, 6단계) · 원거리 적 하나의 → 공격이 1이 된다
- Poison Apple (주문, Storybook Brawl, 5단계) · 무작위 적의 체력이 → 1에 가깝게 떨어진다
- Pigomorph (주문, Storybook Brawl, 6단계) · 무작위 적을 → 10/10 돼지로 바꾼다. 약한 적이면 손해다
- Cat's Call (주문, Storybook Brawl, 4단계) · 전투 중 앞줄이 전부 비면 → 고양이들이 앞줄을 채운다
- Ride of the Valkyries (주문, Storybook Brawl, 4단계) · 다음 전투에서 → 아군 전체의 공격이 오른다
- Toil and Trouble (주문, Storybook Brawl, 4단계) · 무작위 아군 둘이 → 영구히 강해진다
- Blessing of Athena (주문, Storybook Brawl, 4단계) · 아군 전체가 → 영구히 조금 강해진다
- Queen's Grace (주문, Storybook Brawl, 4단계) · 왕족 하나가 → 영구히 크게 강해진다
- Beauty's Influence (주문, Storybook Brawl, 3단계) · 악 하나를 → 선으로 바꾸고 체력을 올린다
- Worm Root, Flourish, Sugar and Spice, Witch's Brew (주문, Storybook Brawl, 2~3단계) · 각각 괴물, 트리언트, 선, 악에게만 쓸 수 있고 → 영구히 강화한다
- Luna's Grace, Magic Research, Stoneskin, Gigantify (주문, Storybook Brawl, 2~6단계) · 아무 아군에게나 쓰고 → 영구히 강화한다
- Knighthood (주문, Storybook Brawl, 6단계, 12골드) · 아군 하나를 → 셋을 모으지 않고 금색으로 만든다
- Evil Twin (주문, Storybook Brawl, 6단계, 8골드) · 선 아군 하나를 골라 쓴다 → 악 쪽 복제를 얻는 주문이다
- 전투 밖 주문 (주문, Storybook Brawl, 2~6단계) · Free Roll, Lucky Coin, Gingerbread Party, Kidnap, Wish Upon a Star, Turkish Delight 등은 → 상점에서 쓰는 주문이라 자료에 비용만 있고 효과가 없다

## 6. Mechabellum: 옮길 수 없는 부대와 네 칸의 기술

검색어: 유닛, 비용, 상성, 전문가, 증원, 장비, 전장 스킬, 타이탄

#### 전투와 돈의 규칙

- 보급품 (규칙, Mechabellum) · 라운드 수가 커질수록 받는 보급품이 는다. 유닛, 레벨, 기술, 건물 기능, 증원 카드를 모두 이 돈으로 산다 → 센터의 신속한 재보급은 지금 200을 더 받고 다음 라운드에 300을 덜 받는 빚이다
- 라운드마다 배치 두 번 (규칙, Mechabellum) · 유닛 해금은 라운드마다 하나, 배치는 두 분대까지다 → 센터의 대규모 모집이나 추가 배치 슬롯 카드로 늘린다
- 움직이지 못하는 옛 유닛 (규칙, Mechabellum) · 새로 산 분대만 놓을 수 있고 앞 라운드의 분대는 그 자리에 남는다 → 재배치 카드, 배치 모듈, 점프 드라이브가 예외다
- 같은 선택지 (규칙, Mechabellum) · 라운드마다 두 사람에게 같은 증원 카드 네 장이 나온다 → 유닛, 전문가, 장비, 스킬 가운데 하나를 고르거나 건너뛰고 50을 받는다. 유닛이 나오는 턴에는 건너뛸 수 없다
- 기술 칸 넷 (규칙, Mechabellum) · 유닛 종류마다 기술을 네 개까지 골라 두고 산다 → 하나를 사면 그 유닛의 나머지 기술이 비싸진다. 같은 종류의 분대 전부에 걸린다
- 레벨 (규칙, Mechabellum) · 적을 처치하면 경험치가 차고 산 값의 절반을 내면 오른다 → 체력과 공격력이 레벨만큼 곱해진다. 진 쪽의 높은 레벨 유닛은 상대에게 경험치를 많이 준다
- 표적 (규칙, Mechabellum) · 가장 먼저 때릴 수 있는 적을 골라 → 그 적이 사라질 때까지 놓지 않는다. 값싼 무리로 조준을 뺏는 전술이 여기서 나온다
- 남은 유닛이 곧 피해 (규칙, Mechabellum) · 전투가 끝났을 때 살아남은 유닛의 값만큼 → 상대 본체의 체력이 깎인다
- 두 센터 (규칙, Mechabellum) · 지휘 센터와 연구 센터가 부서지면 → 자기 유닛 모두가 잠깐 느려지고 약해진다. 센터에 돈을 들이면 단단해지고 약해지는 시간이 짧아진다
- 측면 배치 (규칙, Mechabellum) · 상대 진영 옆으로 유닛을 보내면 → 도착까지 시간이 걸리고 그동안 더 아프게 맞는다. 빠른 순간이동 카드가 이 시간을 반으로 줄인다
- 전자기 간섭 (규칙, Mechabellum) · 맞은 유닛은 → 산 기술이 잠시 꺼지고 느려진다. 비싼 기술에 기댄 유닛일수록 크게 잃는다
- 장갑 강화의 셈 (규칙, Mechabellum) · 맞을 때마다 레벨에 비례한 양을 깎아 막는다 → 자주 약하게 때리는 유닛은 힘을 잃고 한 방이 큰 유닛은 거의 상관없다
- 되돌리기 (규칙, Mechabellum) · 배치 단계의 행동은 되돌릴 수 있다 → 놓아 보고 비교할 수 있다
- 디펜시브 월 (방어 건물, Mechabellum, 판매가 50) · 적을 막는 벽이다 → 아군이 다가가면 땅으로 내려가 길을 비켜 준다
- 안티아머 캐논 (방어 건물, Mechabellum, 판매가 100, 지상) · 느리고 무거운 포를 여섯 발 쏜 뒤 오래 재장전한다 → 큰 유닛에 좋다
- 래피드 파이어 캐논 (방어 건물, Mechabellum, 판매가 100, 지상) · 빠르게 열 발을 쏜 뒤 재장전한다 → 작은 유닛에 좋다. 재장전 시간은 문서 안에서 서로 다르다
- 마그네틱 바리케이트 (방어 건물, Mechabellum, 판매가 50) · 적이 다가오면 → 잠시 크게 느려진다. 부서진 방어 건물은 다음 라운드에 다시 선다
- 대규모 모집 (지휘 센터 기능, Mechabellum, 50) · 이번 라운드에 → 분대를 하나 더 놓는다
- 정예 모집 (지휘 센터 기능, Mechabellum, 100) · 이번 라운드에 사는 유닛이 → 한 레벨 높게 나온다
- 향상된 사거리와 높은 기동성 (지휘 센터 기능, Mechabellum, 100, 50) · 이번 라운드만 → 모든 유닛의 사거리나 이동 속도가 오른다
- 현장 회수 (연구 센터 기능, Mechabellum, 100) · 라운드마다 분대 하나를 치우고 → 들인 돈을 돌려받는다. 상대가 답을 찾은 유닛을 접는 길이다
- 이동식 신호기 (연구 센터 기능, Mechabellum, 100) · 유닛의 이동 경로를 직접 정한다 → 자동으로만 움직이는 전투에서 길을 바꾸는 드문 수단이다
- 공격 강화와 방어 강화 (연구 센터 기능, Mechabellum, 100, 300) · 두 단계로 → 모든 유닛의 공격력이나 체력을 올린다

#### 여러 유닛이 함께 쓰는 기술

- 사거리 강화 (기술, Mechabellum, 대부분 300, 타이탄 500) · 사거리가 크게 늘어난다 → 거의 모든 유닛의 첫 후보다
- 장갑 강화 (기술, Mechabellum, 100~400) · 체력이 늘고 → 맞을 때마다 레벨만큼 피해를 깎는다
- 현장 정비 (기술, Mechabellum, 150~200) · 전투 중 → 최대 체력의 일정 비율을 매초 되찾는다. 불이 붙으면 회복이 막힌다
- 기계 폭주 (기술, Mechabellum, 100~400) · 이동과 공격이 → 함께 빨라진다
- 런처 과부하 (기술, Mechabellum, 150~350) · 공격 간격이 반이 되는 대신 → 사거리가 준다
- 고폭탄 (기술, Mechabellum, 50~350) · 때리는 범위가 넓어지는 대신 → 공격력이 준다. 한 마리를 잡던 유닛이 무리를 잡게 된다
- 충전탄 (기술, Mechabellum, 100~200) · 한 발이 크게 세지는 대신 → 느려지거나 사거리가 준다
- 정예 마크맨 (기술, Mechabellum, 150~400) · 레벨이 오를 때마다 → 사거리와 공격력이 함께 자란다. 레벨을 올린 유닛 하나에 거는 기술이다
- 에너지 방어막과 휴대형 방어막 (기술, Mechabellum, 150~450) · 체력만큼 막는 막이 생기고 → 아무리 큰 공격도 최소 한 번은 막는다. 한 방이 큰 상대에게 특히 좋다
- 전자기 탄 (기술, Mechabellum, 100~400) · 맞힌 적의 → 기술이 꺼지고 느려진다
- 점화 (기술, Mechabellum, 100~300) · 확률로 불이 붙어 → 체력 비율로 타고 회복이 막힌다
- 미사일 요격 장치 (기술, Mechabellum, 100~350) · 가까이 오는 적 미사일을 떨어뜨린다 → 오래 막을수록 효율이 떨어지고 전장 스킬 미사일은 막지 못한다
- 광자 코팅 (기술, Mechabellum, 200~300) · 전투 앞부분 동안 → 덜 다치고 전자기, 점화, 산성, 퇴화 광선에 걸리지 않는다
- 점프 드라이브 (기술, Mechabellum, 100~300) · 빨라지고 → 배치 단계마다 자리를 다시 고를 수 있다
- 공중 전문화 (기술, Mechabellum, 200~300) · 공중을 때릴 때만 → 더 아프고 더 멀리 닿는다
- 더블 샷 (기술, Mechabellum, 100~250) · 한 번에 두 발을 쏘고 → 재장전이 조금 길어진다
- 대미지 공유 (기술, Mechabellum, 200~250) · 가까이 있는 같은 유닛끼리 묶여 체력이 크게 늘고 → 받은 피해를 나눠 가진다

#### 지상 유닛

- 크롤러 (유닛, Mechabellum, 100, 24기, 지상 근접) · 값싸고 빠른 무리로 조준을 뺏는다. 고유 기술: 복제는 부순 적으로 크롤러를 더 만들고, 지하 공습은 땅속으로 다가가며, 산성 폭발은 죽은 자리에 산을 남긴다 → 느슨한 진형은 체력을 내주고 흩어져 광역을 피한다
- 팽 (유닛, Mechabellum, 100, 18기, 지상과 공중) · 느리지만 멀리서 쏘는 소모병이라 다른 유닛과 발을 맞춘다 → 유탄 발사기를 달면 범위 공격이 되는 대신 공중을 못 때린다
- 사냥개 (유닛, Mechabellum, 100, 5기, 지상) · 산탄으로 무리를 지운다. 소화기로 주변의 불, 산, 연막을 없애는 드문 유닛이다 → 쳄버 컴프레션은 쏘지 않는 동안 힘을 모았다가 한 발에 쓴다. 방화 폭탄은 쉽게 요격된다
- 보이드 아이 (유닛, Mechabellum, 100, 3기, 지상) · 체력은 낮고 한 방이 크다. 서프레션 샷이 상대의 사거리를 줄여 → 힘을 모으는 광선 유닛의 조준을 끊는다. 에이리얼 모드는 공중 유닛으로 바꾸고 전자기파 갑옷은 때린 적의 기술을 끈다
- 아크라이트 (유닛, Mechabellum, 100, 1기, 지상) · 가장 싼 범위 공격 유닛이다. 대공 탄약을 사기 전에는 공중을 못 때린다 → 충격파는 맞은 적 주변에 약한 피해를 퍼뜨린다
- 마크맨 (유닛, Mechabellum, 100, 1기, 지상과 공중) · 긴 사거리로 한 대상을 크게 때린다. 돌격 모드는 사거리를 버리고 단단한 근접으로 바꾸고 → 사격 분대는 전투가 시작될 때 같은 레벨의 팽을 데려온다
- 볼텍스 (유닛, Mechabellum, 100, 1기, 지상) · 값에 비해 단단하고 아프다. 어큐물레이터 쉴드는 때린 횟수로 보호막을 펴고, 모바일 파워 스테이션은 주변 지상 아군을 강하게 하며, 그리드 통합은 옆의 볼텍스 수만큼 강해진다 → 이머전시 아머는 체력이 반 아래로 갈 때 한 번 무적이 된다. 전자기 트윈은 체력 1짜리 분신, 머신 러닝은 경험치 두 배다
- 머스탱 (유닛, Mechabellum, 200, 12기, 지상과 공중) · 빠르고 사거리가 긴 대신 약하다. 측면 기습을 막고 돌아오기 좋다 → 컬링 라운즈는 체력이 기준 아래인 적을 바로 없애고 공격력이 반이 된다
- 슬레지해머 (유닛, Mechabellum, 200, 5기, 지상) · 튼튼한 전차로 앞줄을 맡는다 → 공중을 때릴 방법이 기술에도 없다. 관통탄은 크게 세지고 느려진다
- 세이버투스 (유닛, Mechabellum, 200, 1기, 지상) · 단단하면서 한 방이 크다. 필드 엔트렌치먼트는 참호를 파서 못 움직이는 대신 단단하고 멀리 쏘며 → 적이 사거리에 없으면 다시 나온다. 보조 무장과 대공 미사일도 단다
- 스틸 볼 (유닛, Mechabellum, 200, 4기, 지상) · 같은 적을 붙잡고 있을수록 광선이 세진다 → 무리에 걸리면 힘을 못 모은다. 강화된 대상 고정은 체력이 가장 많은 적으로 옮기고, 키네틱 차지는 움직인 거리만큼 사거리가 늘며, 기체 분열은 부서질 때 크롤러를 남긴다
- 타란툴라 (유닛, Mechabellum, 200, 1기, 지상) · 두 문의 속사포로 작은 적을 지운다 → 스파이더 지뢰가 주기적으로 나가 적에게 달려가 터진다. 지뢰가 잡은 적의 경험치는 본체로 오지 않는다
- 파이어 베저 (유닛, Mechabellum, 200, 3기, 지상) · 짧은 화염방사로 무리를 태운다. 네이팜은 땅에 불을 남기고, 카운터 파이어는 맞으면 잠시 사거리가 크게 늘며 → 작열하는 충전은 체력이 반 아래면 적에게 달려가 남은 체력만큼 터진다. 해킹당하면 아군에게 돌아온다
- 스톰콜러 (유닛, Mechabellum, 200, 해금 50, 4기, 지상) · 가장 긴 사거리의 미사일이지만 가까운 적은 못 쏜다 → 빠른 적은 피하고 요격 장치에 막힌다. 헤비 미사일은 미사일을 단단하게 하고 소이탄은 땅에 불을 남긴다
- 라이노 (유닛, Mechabellum, 200, 해금 50, 1기, 지상 근접) · 빠르고 단단하게 파고든다. 소용돌이는 둘러싸이면 돌고, 최후의 공습은 죽을 때 최대 체력만큼 터지며, 잔해 재활용은 처치로 회복한다 → 컴뱃 이볼브먼트는 전투가 길수록 강해지고 강화 장갑은 감속을 막는다
- 해커 (유닛, Mechabellum, 200, 해금 50, 1기, 지상) · 피해 대신 제어 게이지를 채우고 남은 체력을 넘으면 → 적 유닛이 레벨과 기술을 지닌 채 이쪽 편이 된다. 다중 제어는 다섯을 나눠 잡고, 향상된 제어는 빼앗은 유닛을 가득 회복시키며, 보호막은 주변 아군을 덮는다
- 파시어 (유닛, Mechabellum, 300, 1기, 지상과 공중) · 미사일을 쏘며 주변을 돕는 차량이다. 탐지 레이더는 주변 아군의 사거리를 늘리고 → 광자 방출은 전투 시작에 지상 아군에게 광자 코팅을 준다. 버스트 모드는 한꺼번에 쏟고 오래 쉰다
- 스콜피언 (유닛, Mechabellum, 300, 해금 50, 1기, 지상) · 크고 느린 한 방으로 중대형을 잡는다. 산성 공격은 맞은 자리에 더 아프게 맞는 지대를 남기고 → 공성 모드는 아주 멀리 쏘는 대신 가까운 적을 못 때린다. 컨버전트 파이어는 범위를 사거리로 바꾼다
- 타이푼 (유닛, Mechabellum, 300, 해금 50, 2기, 지상과 공중) · 단단한 개틀링이다. 유지보수 어레이는 주변을 함께 회복시키고, 현장 재조립은 라운드에 한 번 되살아나며, 리액티브 아머는 처음 몇 대를 거의 막는다 → 잔해 폭발은 처치한 적이 터져 옆을 친다. 에어 디펜스 마크는 공중의 적에 표식을 단다
- 백부장 (유닛, Mechabellum, 300, 해금 50, 1기, 지상과 공중, 센츄리온) · 멀리서 싸우다 근접 모드에서는 탄이 떨어지는 순간 크게 강해져 돌격한다 → 근접 모드와 두 적을 함께 쏘는 쌍수는 전자기를 맞아도 꺼지지 않는다. 사냥개 소환, 유도 미사일도 있다
- 벌컨 (거대 유닛, Mechabellum, 400, 해금 200, 지상) · 넓은 화염으로 작은 무리를 쓸어 낸다 → 최고의 파트너는 같은 레벨의 마크맨을 데려오고, 끈적한 기름 폭탄은 멀리 있는 적을 늦추며 불이 붙는다
- 멜팅 포인트 (거대 유닛, Mechabellum, 400, 해금 200, 지상과 공중) · 한 대상을 붙잡을수록 세지는 긴 광선이다 → 무리가 오면 크롤러만 잡다 끝난다. 에너지 회절은 광선을 다섯으로 나누고 크롤러 생산으로 스스로 미끼를 만든다
- 포트리스 (거대 유닛, Mechabellum, 400, 해금 200, 지상) · 가장 무난한 거대 유닛이고 기술이 열 가지나 된다. 보호막은 주변을 넓게 덮고 → 로켓 펀치는 체력이 두 기준 아래로 떨어질 때 한 번씩 날아간다. 팽 생산, 대공 탄막, 사거리를 크게 늘리는 솔리드 샷이 있다
- 샌드웜 (거대 유닛, Mechabellum, 400, 해금 200, 지상 근접) · 이동할 때 땅속에 숨어 피해를 받지 않고 → 적 앞에서 솟아 넓게 친다. 복제와 기체 분열은 작은 라바를 낳고, 모래 폭풍은 안의 유닛 사거리를 반으로 줄이며, 타격은 솟은 직후 첫 공격을 키운다
- 라이덴 (거대 유닛, Mechabellum, 400, 해금 200, 공중) · 번개로 서로 다른 셋을 동시에 때린다 → 포크는 다섯으로, 체인은 옆으로 튀게 하고, 이온화는 남은 체력의 절반을 깎아 타이탄까지 잡는다
- 오버로드 (거대 유닛, Mechabellum, 500, 해금 200, 공중) · 크고 느린 미사일로 멀리서 때린다. 모선은 싸우면서 와스프를 낳고 → 오버로드 대포는 지상 전용 포를 더 단다. 미사일이라 요격에 약하다
- 와스프 (공중 유닛, Mechabellum, 200, 해금 50, 12기) · 값싼 공중 무리다. 방어막을 사면 한 방이 큰 적의 조준을 뺏고 → 공중 전문화를 사면 다른 공중 유닛을 잡는다. 지상 전문화도 있다
- 피닉스 (공중 유닛, Mechabellum, 200, 해금 50, 2기) · 약한 몸으로 멀리서 크게 때린다 → 양자 재조립은 부서진 뒤 가까운 피닉스를 따라다니다 전투에 한 번 되살아난다
- 팬텀 레이 (공중 유닛, Mechabellum, 200, 해금 50, 3기) · 스텔스 망토를 사면 때리기 전까지 표적이 되지 않는다 → 끈적한 기름 폭탄으로 불길의 재료를 깔고 그라운드 타겟팅으로 지상만 멀리 친다
- 레이스 (공중 유닛, Mechabellum, 300, 해금 50, 1기) · 여러 갈래로 범위를 때리는 단단한 공중 유닛이다. 퇴화 빔은 주변 적을 느리고 약하고 잘 다치게 하며 → 랜드 크루저는 지상 유닛이 되어 훨씬 멀리 쏜다
- 타이탄의 규칙 (타이탄, Mechabellum, 800, 해금 350) · 기술 칸이 여섯이고 장비를 달 수 없다 → 10라운드부터 증원으로도 나온다
- 워 팩토리 (타이탄, Mechabellum, 지상) · 포대 넷이 따로 조준하고 → 피닉스, 스틸 볼, 슬레지해머를 전투 중에 계속 만든다. 자체 화력 기술과 요격 장치도 있다
- 어비스 (타이탄, Mechabellum, 공중) · 레이저로 가로로 훑어 큰 적일수록 여러 번 맞는다 → 작고 빠른 적은 피한다. 붕해는 주기적으로 남은 체력을 비율로 깎고 다크 컴패니언은 레이스를 데려온다
- 마운틴 (타이탄, Mechabellum, 지상) · 가장 단단한 다연장포다 → 익스텐디드 레인지 탄약은 위력을 크게 내주고 전장 끝까지 쏘고, 새터레이션 봄버드먼트는 한 번에 여러 발을 쏟는다. 연기 폭탄은 적의 사거리를 줄인다
- 익스페리멘탈 데스넬 (타이탄, Mechabellum, 스타 원정대 전용) · 약한 몸으로 시작해 네 계열의 기술을 모두 쌓는다 → 레이저 추가, 미사일 일제 사격, 보호막, 자기 복제가 계열이고 계열마다 네 가지 후속 기술이 있다

#### 전문가: 시작할 때 고르는 규칙 하나

- 고르는 법 (전문가, Mechabellum) · 게임을 시작할 때 전문가와 시작 유닛이 묶인 꾸러미 넷 가운데 하나를 고른다 → 두 사람의 네 장은 서로 겹치지 않는다. 좋은 전문가일수록 본체 체력을 깎아 값을 맞춘다. 2라운드부터는 증원으로도 나온다
- 보급 전문가 (전문가, Mechabellum, 본체 체력 -600) · 라운드마다 → 보급품을 50 더 받는다
- 비용 관리 전문가 (전문가, Mechabellum, 본체 체력 +100) · 라운드마다 100을 더 받는 대신 → 모든 유닛이 조금 약해진다
- 빠른 보급 전문가 (전문가, Mechabellum, 본체 체력 -500) · 첫 라운드에 → 보급품 200을 더 받는다
- 속도 전문가 (전문가, Mechabellum, 본체 체력 +300) · 모든 유닛이 → 빨라진다
- 공중 전문가 (전문가, Mechabellum, 본체 체력 +400) · 공중 유닛의 해금이 거의 공짜가 되고 → 공중 유닛이 조금 강해진다
- 정예 전문가 (전문가, Mechabellum, 본체 체력 +200) · 유닛을 처음부터 → 2레벨로 산다. 그만큼 값도 비싸진다
- 거대 기체 전문가 (전문가, Mechabellum, 본체 체력 +100) · 거대 유닛은 공짜로, 타이탄은 150에 → 해금한다
- 강화 전문가 (전문가, Mechabellum, 본체 체력 +300) · 모든 유닛의 → 체력이 오른다
- 마크맨 전문가 (전문가, Mechabellum, 본체 체력 -200) · 2라운드에 → 3레벨 마크맨을 받는다
- 라이노 전문가 (전문가, Mechabellum, 본체 체력 -300) · 4라운드에 → 2레벨 라이노를 받는다
- 파이어배저 전문가 (전문가, Mechabellum, 본체 체력 0) · 3라운드에 파이어 베저를 받고 → 그 기술이 50씩 싸진다
- 세이버투스 전문가 (전문가, Mechabellum, 본체 체력 0) · 3라운드에 세이버투스를 받고 → 그 기술이 50씩 싸진다
- 타이푼 전문가 (전문가, Mechabellum, 본체 체력 -300) · 4라운드에 → 타이푼을 받는다
- 미사일 스페셜리스트 (전문가, Mechabellum, 본체 체력 +100) · 3라운드에 → 헤비 미사일 스킬을 받는다. (이전 버전) 2라운드에 미사일 타격 둘이었다
- 엠플리파이 스페셜리스트 (전문가, Mechabellum, 본체 체력 +500) · 첫 라운드에 → 소형 증폭 코어 셋을 받는다
- 교육 전문가 (전문가, Mechabellum, 본체 체력 +300) · 첫 라운드에 보급품 50과 → 집중 훈련 하나를 받는다
- 소형 장비 전문가 (전문가, Mechabellum, 시즌 9) · 라운드를 시작할 때마다 → 무작위 소형 장비를 하나 받는다
- 파시어 전문가 (전문가, Mechabellum, (이전 버전)) · 시즌 4에서 파시어가 일반 유닛이 되면서 → 사라졌다

#### 유닛 증원: 앞에 붙는 말로 달라진 유닛

- 양산형 (유닛 증원, Mechabellum, 무료, 모집 비용 -100) · 공격력과 체력이 낮아지는 대신 → 그 유닛이 싸진다. 비싼 거대 유닛을 일찍 뽑는 길이다
- 사거리 연장 (유닛 증원, Mechabellum, 무료) · 사거리가 늘고 → 공격력이나 체력이 준다. 벌컨, 마크맨, 피닉스 등 열 종에 있다
- 돌격 (유닛 증원, Mechabellum, 벌컨, 멜팅 포인트, 팽 등) · 단단하고 빨라지는 대신 → 사거리가 준다
- 강화 (유닛 증원, Mechabellum, 100) · 체력이 크게 는다 → 대신 사거리가 줄고 오버로드와 파시어는 공격력이 준다
- 개선형 (유닛 증원, Mechabellum, 모집 비용 +50~200) · 깎이는 것 없이 여러 능력치가 오른다 → 두 사람 모두 갖고 있지 않은 유닛만 나온다
- 스마트 (유닛 증원, Mechabellum, 50, 마크맨과 아크라이트) · 그 유닛이 → 경험치를 더 많이 얻는다
- 스트라이크 (유닛 증원, Mechabellum, 사냥개 전용) · 한 방이 아주 세지는 대신 → 공격 간격이 길어진다
- 정예 (유닛 증원, Mechabellum, 무료, 모집 비용 1.5배) · 그 유닛을 2레벨로 산다 → 크롤러만 5레벨에 네 배 값이다. 정예 모집과 겹치면 더 높아진다
- 폭주 라이노 (유닛 증원, Mechabellum, 라이노 전용) · 처치할 때마다 → 그 라운드 동안 공격력이 오른다

#### 장비: 유닛 하나에 하나

- 장비 칸 (장비, Mechabellum) · 유닛마다 하나를 달고 → 장비 확장을 50에 사면 둘이 된다. 타이탄은 달지 못한다
- 나노 복구 키트 (장비, Mechabellum) · 체력을 → 매초 최대 체력 비율로 되찾는다
- 중장갑, 보조 중갑, 특급 중장갑 (장비, Mechabellum, 세 크기) · 체력이 → 크기에 따라 는다
- 휴대용 방어막 (장비, Mechabellum) · 체력만큼 막고 → 최소 한 번은 막는 막이 생긴다
- 보호막 (장비, Mechabellum, 지상 거대 전용) · 주변을 덮는 고정된 크기의 막을 편다 → 포트리스의 보호막과 겹치지 않는다. 땅속의 샌드웜도 막이 있는 동안 표적이 된다
- 재생 장벽 (장비, Mechabellum, 지상 거대 전용) · 주변을 덮는 막이 부서져도 → 25초 뒤 다시 켜진다
- 가속 모듈 (장비, Mechabellum) · 이동 속도와 → 공격력이 오른다
- 강화 모듈 (장비, Mechabellum) · 공격력과 체력이 조금 오르고 → 레벨을 올리는 값이 100 싸진다
- 흡수 모듈 (장비, Mechabellum) · 체력이 늘고 → 준 피해 대부분을 회복한다
- 배치 모듈 (장비, Mechabellum) · 배치 단계마다 → 그 유닛을 마음대로 옮긴다
- 간섭 차단 모듈 (장비, Mechabellum) · 전자기, 해커의 제어, 센터가 부서질 때의 마비에 → 걸리지 않는다. 해커의 공격은 보통 피해가 된다
- 증폭 코어, 소형 엠플리파잉 코어 (장비, Mechabellum, 두 크기) · 공격력과 체력이 → 함께 오른다. 소형은 한 번에 셋을 얻는다
- 도미니언 코어 (장비, Mechabellum, 50) · 크게 강해지고 라운드마다 보급품 50을 낳지만 → 단 유닛이 전투 중에 부서지면 자기 부대가 모두 부서진다
- 향상된 화력 제어 시스템, 보조 사격 통제 시스템 (장비, Mechabellum, 두 크기) · 공격력이 → 오른다
- 레이저 조준경, 보조 레이저 조준경 (장비, Mechabellum, 원거리 전용, 두 크기) · 사거리가 → 는다
- 폭발성 탄약 (장비, Mechabellum) · 공격 범위가 → 넓어진다
- 광자 코팅 (장비, Mechabellum) · 전투 앞부분 동안 → 덜 다치고 상태 이상에 걸리지 않는다
- 생산 라인 (장비, Mechabellum, 거대 전용, 전차, 머스탱, 스틸 볼) · 싸우는 동안 정해진 횟수만큼 → 그 유닛을 만들어 낸다
- 포커스 모듈 (장비, Mechabellum, 300) · 공격력과 체력이 오르고 → 해로운 효과를 받지 않는다
- 방공 레이더 (장비, Mechabellum, 원거리 전용) · 공중을 못 때리던 유닛이 → 공중을 때린다
- 충전된 탄약 (장비, Mechabellum, 추가 예정으로 표시됨) · 쏘지 않고 3초가 지나면 → 다음 공격이 크게 세진다
- 고성능 소이탄 (장비, Mechabellum, 혼자 하는 모드) · 공격에 → 점화가 붙는다
- 에너지 흡수 방어구 (장비, Mechabellum, 생존 모드, 4인 난투) · 맞을 때마다 공격력이 쌓이고 → 준 피해로 회복한다
- 적응형 레이더 (장비, Mechabellum, 생존 모드, 4인 난투) · 움직인 거리만큼 → 사거리, 공격력, 체력이 자란다
- 실험용 오버로드 런처 (장비, Mechabellum, 생존 모드, 4인 난투) · 공격 간격이 → 반이 된다
- 엘리트 크루 (장비, Mechabellum, 생존 모드, 4인 난투) · 레벨마다 → 체력, 공격력, 사거리가 오른다

#### 스킬 카드

- 효율적인 (스킬, Mechabellum, 기술 연구, 거대 제조, 경무장 제조) · 기술, 거대 유닛, 나머지 유닛 가운데 하나가 → 50씩 싸진다
- 비용 지원 (스킬, Mechabellum, 마크맨, 아크라이트, 스톰콜러, 머스탱, 크롤러, 스틸 볼) · 그 유닛의 모집이 50 싸진다 → 경무장 제조와 겹치면 100짜리 유닛이 공짜가 된다
- 고급 (스킬, Mechabellum, 공격, 방어, 조준, 동력, 방어막 장치, 미사일 장치) · 전술과 시스템 카드는 모든 유닛의 공격력, 체력, 사거리, 속도 중 하나를 올리고 → 장치 카드는 설치하는 기기를 강하게 한다
- 집중 훈련 (스킬, Mechabellum) · 고른 분대의 경험치를 → 바로 가득 채운다
- 추가 배치 슬롯 (스킬, Mechabellum) · 라운드마다 놓을 수 있는 분대가 → 하나 는다
- 재배치 (스킬, Mechabellum, 재사용 1라운드) · 고른 분대를 → 이번 배치 단계에 옮길 수 있게 한다
- 미사일 타격, 헤비 미사일 (스킬, Mechabellum, 재사용 2, 3라운드) · 한 발을 떨어뜨려 → 약한 유닛을 지운다. 헤비는 미사일 스페셜리스트 전용이다
- 전자기 충격, 전자기 블래스트 (스킬, Mechabellum, 재사용 2, 4라운드) · 방어막을 크게 깎고 → 맞은 유닛의 기술을 끄고 늦춘다. 블래스트가 더 넓다
- 소이탄 (스킬, Mechabellum, 재사용 3라운드) · 직선으로 불길을 깔아 → 지나는 지상 유닛을 태운다. 기름에 불을 붙인다
- 산성 블래스트 (스킬, Mechabellum, 재사용 3라운드) · 직선으로 산을 뿌려 → 안의 유닛이 훨씬 아프게 맞는다
- 연막탄 (스킬, Mechabellum, 재사용 3라운드) · 직선으로 연기를 깔아 → 안의 유닛 사거리를 줄인다
- 끈적한 기름 폭탄 (스킬, Mechabellum, 연구 센터 150, 재사용 3라운드) · 직선으로 기름을 깔아 두 라운드 동안 늦추고 → 불이 붙으면 불길로 바뀌며 사라진다
- 궤도 폭격 (스킬, Mechabellum, 재사용 4라운드) · 범위 안에 미사일을 → 무작위로 쏟는다
- 이온 블래스트 (스킬, Mechabellum, 재사용 3라운드) · 천천히 움직이는 광선이 → 자리를 지키는 원거리 유닛을 태운다
- 궤도 투창 (스킬, Mechabellum, 재사용 3라운드) · 좁은 곳에 아주 큰 피해를 꽂는다 → 방어막으로 막을 수 없다
- 번개 폭풍 (스킬, Mechabellum, 재사용 4라운드) · 범위 안에 번개를 무작위로 떨어뜨려 → 오래 늦춘다
- 핵 (스킬, Mechabellum, 200, 재사용 4라운드) · 15초 뒤에 떨어져 → 넓은 곳을 지운다. 방어막에는 막힌다
- 피아 구분 없음 (스킬, Mechabellum) · 전장 스킬은 → 아군도 맞는다
- 지하의 위협 (스킬, Mechabellum, 3라운드부터, 재사용 3라운드) · 고른 땅에서 → 크롤러가 계속 올라온다
- 와스프 집단, 전함 동원 (스킬, Mechabellum, 재사용 3라운드) · 와스프 부대나 오버로드 하나를 → 전장에 부른다
- 라이노 습격, 벌컨 강하 (스킬, Mechabellum, 재사용 3라운드) · 하늘에서 떨어뜨려 → 아래 있던 것에 그 유닛의 체력만큼 피해를 준다. 산 기술도 함께 적용된다
- 방어막 공중 투하 (스킬, Mechabellum, 재사용 2라운드) · 어디에나 → 큰 방어막을 떨어뜨린다
- 빠른 순간이동 (스킬, Mechabellum) · 측면으로 보낸 유닛이 → 두 배 빨리 도착한다
- 지원 강화, 특급 지원 강화 (스킬, Mechabellum) · 라운드마다 보급품을 → 50 또는 150 더 받는다. 본전을 찾기까지 두어 라운드가 걸린다
- 광자 방출 (스킬, Mechabellum, 재사용 3라운드) · 고른 곳의 아군이 → 잠시 광자 코팅을 두른다
- 짧은 재사용 대기 시간 (스킬, Mechabellum, (이전 버전)) · 특정 조합에서 너무 강해 → 삭제되었다
- 센트리 미사일 (기기, Mechabellum, 50) · 상대가 다가오면 터져 → 피해를 주고 늦춘다. 쓰지 않으면 다음 라운드에도 남는다
- 방어막 생성기 (기기, Mechabellum, 100) · 정해진 양을 막는 막을 세우고 → 부서지면 영영 사라진다
- 미사일 요격 장치 (기기, Mechabellum, 100) · 주변으로 오는 적 미사일을 → 떨어뜨린다. 기기는 모두 합쳐 여덟까지다

#### 다른 모드

- 4인 난투 (모드, Mechabellum) · 네 사람이 가운데의 인공지능 유닛과 건물을 먼저 다투고 → 점수 8000을 먼저 채우거나 마지막에 점수가 가장 높으면 이긴다. 회수하면 절반만 돌려받고 재배치가 기본이다
- 실험형 유닛 (모드, Mechabellum, 4인 난투와 생존 모드의 적) · 보통 유닛보다 크고 강하지만 → 40초가 지나면 스스로 무너지기 시작한다. 난투에서는 1등만 상대한다
- 죽음의 종소리 (모드, Mechabellum, 4인 난투와 생존 모드의 타이탄, 800) · 힘을 모으는 광선으로 다섯을 함께 태운다 → 에너지 회절은 열다섯으로 나눈다. 스틸 볼 생산, 보호막, 전자기 폭탄이 있다
- 생존 모드 (모드, Mechabellum) · 혼자나 둘이 인공지능과 싸운다. 유닛마다 내구도가 있어 전멸할 때마다 하나 줄고 → 다 떨어지면 사라지며 값을 돌려준다. 레벨을 올리면 내구도가 가득 찬다
- 성간 원정 (모드, Mechabellum) · 혼자 다른 사람들이 남긴 배치와 열 번 싸운다. 네 번 지면 끝난다 → 같은 유닛을 살수록 비싸지고 7라운드에 타이탄 하나를 고른다. 유닛마다 처음 열린 기술이 정해져 있다
- 디멘셔널 리프트 (모드, Mechabellum, 공간 균열, 시즌 6) · 돌아가며 바뀌는 규칙으로 싸운다 → 증원이 없는 Godless, 건물이 없는 Barren land, 적의 경로를 정하는 Interference BEACOM, 돈을 내고 유닛을 무작위로 바꾸는 기계적 진화 등이 있다
- 2대2 (모드, Mechabellum) · 두 사람이 한 체력을 나누고 → 이긴 쪽은 옆 전장으로 도우러 간다

#### 유닛끼리의 상성

영어 이름은 Crawler=크롤러, Fang=팽, Arclight=아크라이트, Marksman=마크맨, Mustang=머스탱, Sledgehammer=슬레지해머, Steel Ball=스틸 볼, Stormcaller=스톰콜러, Rhino=라이노, Tarantula=타란툴라, Wasp=와스프, Phoenix=피닉스, Overlord=오버로드, Wraith=레이스, Scorpion=스콜피언, Vulcan=벌컨, Fortress=포트리스, Melting Point=멜팅 포인트, War Factory=워 팩토리, Sandworm=샌드웜, Hacker=해커, Fire Badger=파이어 베저, Sabertooth=세이버투스, Typhoon=타이푼, Farseer=파시어다.

- Crawler (유닛, Mechabellum, 기본 미끼) · 수로 밀고 들어가 → 하나씩 쏘는 Marksman, Steel Ball, Melting Point의 조준을 뺏는다. Arclight, Vulcan 같은 광역에 쓸려 나간다 〔웹 요약〕
- Fang (유닛, Mechabellum, 개선된 소모병) · 다수로 앞을 막고 → 휴대용 방패 업그레이드로 버틴다. 광역 피해에 약하다 〔웹 요약〕
- Arclight (유닛, Mechabellum, 대군 제압) · 지상만 치며(대공 탄약을 사면 공중도) → Crawler, Fang, Mustang 무리를 지운다. 나머지에는 대부분 밀려 조금만 뽑는다 〔웹 요약〕
- Marksman (유닛, Mechabellum, 초반 저격) · 한 발씩 강하게 쏴 → Phoenix, Overlord, Hacker를 잡는다. 무리 유닛에는 약하고 초반에만 쓸 만하다 〔웹 요약〕
- Mustang (유닛, Mechabellum, 만능) · 초반 어디에나 쓰며 → 공중 유닛과 무리를 잡는다. 장갑이 두꺼운 상대에게 약하고 중반부터 Vulcan에 진다 〔웹 요약〕
- Sledgehammer (유닛, Mechabellum, 초반 근접) · 초반 무리와 Mustang을 막고 → 후반에는 힘이 빠진다 〔웹 요약〕
- Steel Ball (유닛, Mechabellum, 뒷줄 추적) · 탱커와 근접을 갈아 낸다 → 수가 많은 Crawler에 묻히고 공중을 때리지 못해 Phoenix에 당한다 〔웹 요약〕
- Stormcaller (유닛, Mechabellum, 장거리 포격) · 멀리서 미사일로 → 느린 덩어리를 친다. 요격 장치에 막히고 가까이 붙은 적에게 약하다 〔웹 요약〕
- Rhino (유닛, Mechabellum, 고화력 근접) · 혼자 돌진해 줄을 무너뜨린다 → 업그레이드에 따라 천적이 바뀐다 〔웹 요약〕
- Tarantula (유닛, Mechabellum, 교란) · 지뢰 업그레이드로 길을 막는다 → 주력으로는 거의 쓰이지 않는다 〔웹 요약〕
- Wasp (유닛, Mechabellum, 초반 공중) · 공중에서 Melting Point, Overlord를 물고 늘어진다 → 대공 업그레이드를 단 Fortress가 후반의 답이다 〔웹 요약〕
- Phoenix (유닛, Mechabellum, 공중 우회) · 측면으로 날아가 뒷줄 포대를 친다 → Mustang, Fang, Marksman이 막는다 〔웹 요약〕
- Overlord (유닛, Mechabellum, 장거리 화력) · 뒤에서 거의 모든 지상 유닛을 상대한다 → 보호가 필요하고 Wasp에 정신이 팔린다 〔웹 요약〕
- Wraith (유닛, Mechabellum, 광역 공중) · 막을 수 없는 여러 갈래 공격으로 → 무리와 Steel Ball을 녹인다 〔웹 요약〕
- Scorpion (유닛, Mechabellum, 중반 지상) · 중형 이하를 밀어낸다 → 산성 공격 업그레이드로 War Factory까지 노린다 〔웹 요약〕
- Vulcan (유닛, Mechabellum, 거대 광역) · 지상 무리를 넓게 쓸어버린다 → Fortress가 버티고 Melting Point가 녹인다 〔웹 요약〕
- Fortress (유닛, Mechabellum, 거대 탱커) · 앞에서 버티고 → 대공 포격 업그레이드가 원래 천적인 공중을 뒤집는다 〔웹 요약〕
- Melting Point (유닛, Mechabellum, 최고 화력 광선) · 한 대상에 조준을 고정하면 거대 유닛을 녹인다 → Crawler 무리가 조준을 끊으면 쓸모가 없다 〔웹 요약〕
- War Factory (유닛, Mechabellum, 후반 지원) · 싸우면서 유닛을 계속 내보내고 → 요격 업그레이드로 미사일을 막는다. Melting Point와 Scorpion에게 약하다 〔웹 요약〕
- Sandworm (유닛, Mechabellum, 중후반 근접) · 지상 유닛을 급습한다 → 업그레이드가 있어야 하고 화력 고정형 유닛에 녹는다 〔웹 요약〕
- Hacker (유닛, Mechabellum, 위치 의존) · 적 핵심 화력 가까이에 두어야 제 몫을 한다 → 큰 지상 유닛에 강하고 무리와 공중에 약하다 〔웹 요약〕
- Fire Badger (유닛, Mechabellum, 앞줄) · 작은 유닛 무리에 강한 앞줄이다 → (이전 버전) 라운드 사이의 증원으로만 얻었고 지금은 일반 유닛이다 〔웹 요약〕
- Sabertooth (유닛, Mechabellum, 거대 유닛 저격) · 한 방으로 큰 유닛을 잡는다 → War Factory가 작은 유닛을 흘리면 헛쏜다 〔웹 요약〕
- Typhoon (유닛, Mechabellum, 앞줄 대군 제압) · 무리와 공중 소형을 막는다 → 업그레이드에 크게 기대고 Steel Ball과 Scorpion이 방패를 무시한다 〔웹 요약〕
- Farseer (유닛, Mechabellum, 중반 지원) · 아군에게 방패와 사거리를 준다 → 확실한 천적이 없다 〔웹 요약〕
- 업그레이드로 바뀌는 상성 (규칙, Mechabellum) · 유닛 종류마다 업그레이드를 사면 → 가위바위보 관계 자체가 바뀐다. 대공 포격, 지뢰, 산성 공격, 지상 포, 요격, 휴대 방패가 예로 나온다 〔웹 요약〕
- 상성 표 (규칙, Mechabellum) · 유닛 25종이 서로 이기고 지는 관계로 짜여 있어 → 상대의 배치를 본 뒤 답이 되는 유닛을 더한다 〔웹 요약〕
- 증원 전용 유닛 (규칙, Mechabellum, 이전 버전) · Farseer, Fire Badger, Sabertooth, Typhoon은 증원 선택으로만 얻었다 → 지금은 네 유닛 모두 돈으로 살 수 있는 일반 유닛이다

## 7. Backpack Battles: 가방 안의 자리와 배합

검색어: 인벤토리, 배합, 인접, 별 칸, 직업

- 가방 합성 (규칙, Backpack Battles) · 재료를 가방 안에서 서로 닿게 놓고 한 라운드를 보내면 → 결과물 하나로 합쳐진다. 맞는 배합이면 글자가 초록색으로 뜬다
- 별 표시 칸 (규칙, Backpack Battles) · 많은 아이템이 별이나 다이아몬드 모양 칸을 지니고 → 그 칸에 맞는 종류의 아이템이 놓였을 때만 효과를 준다. 가방 배치가 곧 시너지다
- 직업 (규칙, Backpack Battles) · 레인저, 리퍼, 파이로맨서, 버서커, 메이지, 모험가, 엔지니어 일곱이 있다. 이전에는 앞의 넷뿐이었다 → 직업마다 자기만 만들 수 있는 배합이 있다
- 보석 합성 (규칙, Backpack Battles) · 같은 등급의 보석 둘을 붙이면 → 한 등급 높은 보석이 된다. Chipped에서 Perfect까지 다섯 등급이고 Amethyst, Emerald, Ruby, Sapphire, Topaz가 있다
- 열기, 마나, 가시, 독, 흡혈, 행운 (규칙, Backpack Battles) · 싸우는 동안 쌓이는 자원이다 → 아이템마다 이 자원을 모으거나 써서 효과를 낸다
- Hero Sword (무기, Backpack Battles, Wooden Sword+Whetstone 둘) · 별 칸의 무기들이 → 더 아프게 때린다
- Hero Longsword (무기, Backpack Battles, Hero Sword+Whetstone 둘) · 별 칸의 무기들이 → 훨씬 더 아프게 때린다
- Falcon Blade (무기, Backpack Battles, Hero Sword+Gloves of Haste 둘) · 공격하면 → 두 번 때리고 별 칸의 아이템이 빨라진다
- Crossblades (무기, Backpack Battles, Hero Longsword+Falcon Blade) · 때릴수록 피해가 쌓이고 → 별 칸의 무기도 크게 강해진다
- Burning Blade (무기, Backpack Battles, Hero Longsword+Flame 둘) · 때리면 열기가 쌓이고 → 열기가 넷이면 자신과 별 칸 무기의 피해가 오른다. 직업 목록에는 다른 배합이 적혀 있다
- Holy Spear (무기, Backpack Battles, Spear+Glowing Crown) · 앞의 별 칸에 있는 빈칸이나 신성 아이템 수만큼 → 방패를 부수고 해로운 효과를 벗긴다. 마나를 모으면 무적이 되어 빠르게 한 번 찌른다
- Molten Spear (무기, Backpack Battles, Spear+Flame 둘) · 열기를 써서 빗나갈 공격을 맞히고 → 별 칸의 불 아이템 수만큼 방어를 벗긴다
- Flame Whip (무기, Backpack Battles, Thorn Whip+Flame 둘) · 때릴 때 가시를 써서 → 열기와 추가 피해로 바꾼다
- Bloodthorne (무기, Backpack Battles, Hungry Blade+Thorn Whip) · 재생을 → 흡혈과 가시로 바꾸고 그만큼 더 아프게 때린다
- Shovel (무기, Backpack Battles, Pan+Broom) · 때리면 확률로 눈을 가리고 → 확률로 아이템을 파낸다
- Poison Dagger (무기, Backpack Battles, Dagger+Pestilence Flask) · 때릴 때마다 독이 쌓이고 → 상대가 기절하면 한 번 더 찌른다
- Molten Dagger (무기, Backpack Battles, Dagger+Flame 둘) · 열기만큼 피해가 오르고 → 상대가 기절하면 한 번 더 찌른다
- Bloody Dagger (무기, Backpack Battles, Dagger+Blood Amulet) · 때리면 흡혈이 쌓이고 → 별 칸의 흡혈 아이템 수만큼 회복한다
- Spectral Dagger (무기, Backpack Battles, Dagger+Mana Orb) · 마나를 써서 방어를 무시하고 체력을 바로 깎는다 → 상대가 기절하면 한 번 더 찌른다
- Manathirst (무기, Backpack Battles, Hungry Blade+Mana Orb) · 때리면 마나를 모으고 → 스물이 되면 생명을 빼앗는다
- Darksaber (무기, Backpack Battles, Lightsaber+Corrupted Crystal) · 상대에게 걸린 해로운 효과가 많을수록 → 아프다. 마나를 써서 눈을 가린다
- Magic Staff (무기, Backpack Battles, Broom+Mana Orb) · 마나를 쓰면 → 피해가 오르고 공격할수록 더 커진다
- Critwood Staff (무기, Backpack Battles, Magic Staff+Acorn Collar, Ranger) · 마나를 쓰면 → 피해가 오르고 잠시 치명타가 잘 난다
- Staff of Unhealing (무기, Backpack Battles, Magic Staff+Demonic Flask, Reaper) · 주기적으로 회복하고 → 마나를 써서 회복한 만큼 피해를 준다
- Staff of Fire (무기, Backpack Battles, Magic Staff+Flame 둘) · 마나와 열기를 함께 써서 → 피해를 올린다. 직업 목록에는 다른 배합이 적혀 있다
- Tusk Piercer (무기, Backpack Battles, Bow and Arrow+Walrus Tusk, Ranger) · 전투를 가시와 함께 시작하고 → 가시가 다음 화살을 키운다
- Fortuna's Grace (무기, Backpack Battles, Bow and Arrow+Lucky Clover 둘, Ranger) · 행운을 얻고 시작한다 → 별 칸의 아이템이 치명타를 내면 두 번 쏜다
- Belladonna's Whisper (무기, Backpack Battles, Bow and Arrow+Pestilence Flask, Ranger) · 별 칸이 준 피해가 독으로 쌓이고 → 독이 많을수록 화살이 아프다
- Claws of Attack (무기, Backpack Battles, Gloves of Haste+Walrus Tusk) · 가시가 많을수록 빨라지고 → 네 번 맞히면 힘이 오른다
- Eggscalibur (무기, Backpack Battles, Pan+Heroic Potion) · 별 칸의 음식 수만큼 아프고 → 마나를 쓰면 그 음식들이 발동한다
- Pandamonium (무기, Backpack Battles, Pan+Corrupted Crystal) · 별 칸의 음식이 발동하면 → 상대가 중독된다
- Torch (무기, Backpack Battles, Wooden Sword+Lump of Coal) · 때릴 때 확률로 → 피해가 1 오른다
- Burning Torch (무기, Backpack Battles, Torch+Source of Fire) · 열기를 지니고 시작해 → 열기가 높을수록 피해가 더 잘 오른다
- Magic Torch (무기, Backpack Battles, Torch+Mana Potion) · 때릴 때 마나를 쓰면 → 자신과 별 칸 무기의 피해가 함께 오른다
- Stone Helm (방어구, Backpack Battles, Cap of Resilience+Stone Skin Potion) · 초반에 피해를 줄이고 → 치명타와 기절을 확률로 막는다
- Cap of Discomfort (방어구, Backpack Battles, Cap of Resilience+Corrupted Crystal) · 상대의 이로운 효과를 확률로 지우고 → 상대의 회복을 줄인다
- Corrupted Armor (방어구, Backpack Battles, Holy Armor+Corrupted Crystal) · 별 칸의 신성 아이템이 어둠으로도 세어지고 → 주기적으로 해로운 효과를 맞바꾼다
- Sun Armor (방어구, Backpack Battles, Holy Armor+Flame 둘) · 별 칸의 불 아이템이 신성으로도 세어지고 → 열기가 쌓이며 주기적으로 회복한다
- Moon Shield (방어구, Backpack Battles, Shield of Valor+Mana Orb) · 별 칸이 주는 방패를 키우고 → 그 방패를 마나로 바꾼다
- Sun Shield (방어구, Backpack Battles, Shield of Valor+Flame 둘) · 별 칸에서 방어를 얻을 때마다 → 상대가 피해를 받는다
- Vampiric Gloves (방어구, Backpack Battles, Gloves of Haste+Blood Amulet) · 몇 초 뒤 흡혈을 얻고 → 별 칸의 아이템이 빨라진다
- Vampiric Armor (방어구, Backpack Battles, Leather Armor+Blood Amulet) · 시작할 때와 주기적으로 → 체력을 방패로 바꾸고 흡혈로 메운다
- Spiked Shield (방어구, Backpack Battles, Wooden Buckler+Walrus Tusk) · 근접 공격을 확률로 막으면 → 상대의 기력을 깎고 가시를 얻는다
- Strong Health Potion (물약, Backpack Battles, Health Potion+Healing Herbs) · 체력이 낮아지면 → 회복하고 재생을 얻는다
- Strong Stone Skin Potion (물약, Backpack Battles, Stone Skin Potion+Stone 둘) · 체력을 방어로 바꾸고 → 잠시 가시를 얻는다
- Strong Heroic Potion (물약, Backpack Battles, Heroic Potion+Banana) · 기력이 바닥나면 → 다시 채우고 힘을 올린다
- Strong Pestilence Flask (물약, Backpack Battles, Fly Agaric+Pestilence Flask, Reaper) · 상대가 재생할 때 → 중독시키고 나중에 독을 더한다
- Mana Potion (물약, Backpack Battles, Health Potion+Blueberries) · 마나를 쓰거나 체력이 낮아지면 → 마나와 최대 체력을 얻는다
- Strong Demonic Flask (물약, Backpack Battles, Demonic Flask+Corrupted Crystal, Reaper) · 상대 체력이 낮아지면 → 걸린 해로운 효과 수만큼 생명을 빼앗고 회복을 줄인다
- Steel Goobert (펫, Backpack Battles, Goobert+Hero Sword) · 별 칸이 발동할 때마다 → 다이아몬드 칸의 무기가 강해지고 방어를 얻는다
- Blood Goobert (펫, Backpack Battles, Goobert+Blood Amulet) · 흡혈을 지니고 시작하고 → 별 칸이 발동하면 생명을 빼앗는다
- Light Goobert (펫, Backpack Battles, Goobert+Lightsaber) · 별 칸이 발동하면 → 회복하고 상대의 눈을 가린다
- Chili Goobert (펫, Backpack Battles, Goobert+Chili Pepper) · 별 칸이 다섯 번 발동하면 → 회복하고 열기를 얻는다
- Carrot Goobert (펫, Backpack Battles, Goobert+Carrot 둘, Ranger) · 별 칸이 발동하면 → 해로운 효과를 지우고 무기가 잠시 강해진다
- Poison Goobert (펫, Backpack Battles, Goobert+Fly Agaric 둘, Reaper) · 별 칸이 발동하면 → 해로운 효과를 지우고 힘을 올린다
- Rainbow Goobert (펫, Backpack Battles, 여러 Goobert를 한꺼번에, 직업마다 다름) · 서로 다른 Goobert 다섯을 합치면 → 회복, 방어, 흡혈, 힘, 실명을 한 번에 준다. Reaper판은 독, 다른 판은 이름과 재료가 다르다
- Armored Courage Puppy (펫, Backpack Battles, Courage Puppy+Forging Hammer, Berserker) · 별 칸의 펫 수만큼 아프고 → 막히지 않는다
- Armored Power Puppy (펫, Backpack Battles, Power Puppy+Forging Hammer, Berserker) · 행운, 재생, 힘 중 하나를 무작위로 주고 → 별 칸의 음식 수만큼 빨라진다
- Ruby Chonk (펫, Backpack Battles, Ruby Whelp+Holo Fire Lizard) · 때리면 열기가 쌓이고 → 열둘이 되면 확률로 기절시킨다
- Burning Coal (그 밖의 아이템, Backpack Battles, Lump of Coal+Source of Fire) · 보석처럼 끼우는데 → 무기, 방어구, 가방 중 어디에 두느냐에 따라 효과가 다르다
- Piggybank와 Bunch of Coins (그 밖의 아이템, Backpack Battles, Hammer+Piggybank) · 저금통을 망치로 깨면 → 동전 다섯이 나온다
- Lucky Piggy (그 밖의 아이템, Backpack Battles, Piggybank+Lucky Clover 둘) · 상점에 갈 때마다 골드를 주고 → 별 칸의 확률 효과가 잘 터진다
- Platinum Customer Card (그 밖의 아이템, Backpack Battles, Customer Card 둘) · 해로운 효과를 되돌리고 → 상점에 고유 아이템이 더 잘 나온다
- Heart of Darkness (그 밖의 아이템, Backpack Battles, Heart Container+Corrupted Crystal) · 주기적으로 상대의 이로운 효과를 훔치고 → 재생할 때 최대 체력과 힘이 오른다
- Chain Whip, Busted Blade, Double Axe, Dragon Claws, Dragonscale Armor, Dragonskin Boots, Armored Wisdom Puppy, Cheese Goobert (효과를 확인하지 못한 배합, Backpack Battles, Berserker) · 대부분 Forging Hammer를 붙여 만든다 → 효과는 자료에 없다
- Frostbite, Ice Armor, Frozen Buckler, Obsidian Dragon, Burning Sword (효과를 확인하지 못한 배합, Backpack Battles, Pyromancer) · 얼음 셋은 Spell Scroll Frostbolt를 붙여 만든다 → 효과는 자료에 없다
- Belladonna's Shade, Fortuna's Hope, Tusk Poker, Rat Chef, Squirrel Archer (배합, Backpack Battles, Ranger) · Shortbow나 펫에 재료를 붙여 만든다 → 효과는 아래의 벨라돈나의 그림자, 포르투나의 희망, 상아 단궁, 쥐 셰프, 다람쥐 궁수에 적었다
- Strong Divine Potion, Strong Mana Potion, Strong Vampiric Potion (배합, Backpack Battles, Reaper) · 물약에 Cauldron을 붙여 만든다 → 효과는 아래의 강력한 성스러운 포션, 강력한 마나 포션, 강력한 흡혈 포션에 적었다

#### 맞붙는 방식과 직업

- 비동기 대전 (규칙, Backpack Battles) · 상대는 실제로 지금 하는 사람이 아니라 → 트로피와 라운드가 같은 상황에서 다른 사람이 만들었던 가방이다
- 보조 직업 (규칙, Backpack Battles) · 시작 직업마다 보조 직업이 다섯이다 → 8라운드 상점에 나오는 고유 아이템 다섯 중 하나를 사면 그 보조 직업으로 바뀐다
- 직업 배지 (규칙, Backpack Battles) · 다른 직업의 배지를 가방에 넣으면 → 그 직업의 전용 아이템도 상점에 나온다. 레인저는 나뭇잎 배지, 리퍼는 해골 배지다
- 고유 스킬 (규칙, Backpack Battles) · 3라운드와 10라운드 상점에 → 가방 칸을 차지하는 직업 전용 스킬이 나온다
- 시작 가방 고르기 (규칙, Backpack Battles) · 직업마다 시작 가방이 둘이고 → 가방 안에 넣은 아이템에만 걸리는 효과가 다르다
- 엔지니어 (규칙, Backpack Battles, 2026년 3월에 추가) · 전투 중에 흐르는 전류가 닿으면 → 전용 아이템이 발동하는 직업이라고 소개된다. 아이템 목록은 문서에 없다
- 레인저 가방 (레인저, Backpack Battles, 시작 가방) · 안에 든 아이템의 치명타 확률이 → 가진 행운만큼 더 오른다
- 덩굴매듭 바구니 (레인저, Backpack Battles, 시작 가방) · 안의 자연 아이템 수만큼 회복량이 늘고 → 1, 10라운드의 상점에 할인이 더 뜬다
- 꿰뚫는 화살 (레인저, Backpack Battles, 보조 직업 사냥꾼) · 별 칸 무기의 치명타가 → 상대의 방어까지 벗긴다. 다이아몬드 칸이 발동하면 확률로 행운을 얻는다
- 위그드라실 잎 (레인저, Backpack Battles, 보조 직업 생명술사) · 별 칸의 자연 아이템 수만큼 마나와 재생을 갖고 시작하고 → 마나를 쓸 때마다 회복하며 해로운 효과를 지운다
- 독담초 (레인저, Backpack Battles, 보조 직업 길잡이) · 가시를 얻을 때마다 상대를 중독시키고 → 독이 열여덟 쌓이면 상대가 피해를 더 받는다
- 대왕 클로버 (레인저, Backpack Battles, 보조 직업 숲지기) · 상점에 갈 때마다 행운의 클로버가 생기고 → 행운이 열다섯이 되면 다른 이로운 효과를 한꺼번에 얻는다
- 커다란 간식 그릇 (레인저, Backpack Battles, 보조 직업 야수조련사) · 별 칸의 음식이 빨라지고 펫이 확률로 두 번 발동하며 → 숲속 친구들이 상점에 나오기 시작한다
- 활과 화살 (레인저, Backpack Battles, 무기, 영웅) · 별 칸의 무기가 맞힐 때마다 → 이 활의 피해가 쌓인다. 일곱에서 멈춘다
- 치명의 지팡이 (레인저, Backpack Battles, 무기, 전설) · 마나를 쓰면 → 추가 피해를 주고 잠깐 모든 공격이 치명타가 된다
- 포르투나의 희망 (레인저, Backpack Battles, 무기, 영웅) · 맞힐 때 확률로 → 행운을 얻는다
- 상아 단궁 (레인저, Backpack Battles, 무기, 희귀) · 맞힐 때 절반 확률로 → 가시를 얻는다
- 벨라돈나의 그림자 (레인저, Backpack Battles, 무기, 전설) · 맞힐 때 확률로 → 독과 무작위 해로운 효과를 건다
- 도토리 목걸이 (레인저, Backpack Battles, 장신구, 영웅) · 별 칸의 아이템이 → 행운만큼 치명타 확률을 얻는다
- 빨간 난초 목걸이 (레인저, Backpack Battles, 장신구, 전설) · 별 칸의 아이템이 → 행운만큼 체력을 빨고 흡혈만큼 치명타가 잘 난다
- 파란 세이지 목걸이 (레인저, Backpack Battles, 장신구, 전설) · 별 칸의 무기가 맞히면 → 행운이 많을수록 높은 확률로 마나를 얻는다
- 하얀 백합 목걸이 (레인저, Backpack Battles, 장신구, 전설) · 별 칸이 발동할 때 확률로 행운과 재생을 얻고 → 그 둘만큼 별 칸의 치명타 확률이 오른다
- 당근 (레인저, Backpack Battles, 음식, 희귀) · 주기적으로 해로운 효과를 하나 지우고 → 행운이 넷 이상이면 확률로 힘도 얻는다
- 스노우마스터 (레인저, Backpack Battles, 펫, 전설) · 주기적으로 한기를 걸고 → 상대의 한기가 열을 넘으면 대신 힘을 얻는다. 별 칸의 얼음 아이템 수만큼 빨라진다
- 쥐 (레인저, Backpack Battles, 숲속 친구, 일반) · 주기적으로 피해를 주며 → 확률로 독이나 실명을 건다. 별 칸의 펫과 음식 수만큼 빨라진다
- 다람쥐 (레인저, Backpack Battles, 숲속 친구, 희귀) · 주기적으로 → 상대의 이로운 효과 하나를 훔친다
- 고슴도치 (레인저, Backpack Battles, 숲속 친구, 영웅) · 가진 가시만큼 아픈 피해를 주고 → 체력이 4분의 3 아래로 떨어지면 한 번 가시와 방어를 얻는다
- 쥐 셰프 (레인저, Backpack Battles, 숲속 친구, 희귀) · 별 칸의 음식 수만큼 재생을 갖고 시작하고 → 주기적으로 기력과 힘을 준다
- 다람쥐 궁수 (레인저, Backpack Battles, 숲속 친구, 영웅) · 무기이면서 펫이다. 기력을 쓰지 않고 쏘며 → 맞힐 때마다 이로운 효과를 훔친다
- 하이퍼 고슴도치 (레인저, Backpack Battles, 숲속 친구, 신화) · 가시와 힘만큼 아파지고 → 체력이 낮아지면 가시, 힘, 방어를 한꺼번에 얻는다
- 명사수 (레인저, Backpack Battles, 고유 스킬, 3라운드) · 별 칸의 원거리 무기가 → 더 아프고 빠르고 정확해진다
- 도토리 에이스 (레인저, Backpack Battles, 고유 스킬, 10라운드) · 목걸이 넷의 별 칸이 늘어나고 → 그 칸의 아이템이 기력을 덜 쓴다. 치명의 지팡이는 거의 쓰지 않는다
- 보관용 관 (리퍼, Backpack Battles, 시작 가방) · 안의 아이템이 발동할 때 확률로 → 상대에게 독이 붙는다
- 유물 케이스 (리퍼, Backpack Battles, 시작 가방) · 주기적으로 → 안의 무기가 조금씩 더 아파지고 기력을 덜 쓴다
- 저주받은 단검 (리퍼, Backpack Battles, 보조 직업 마검사) · 맞힐 때마다 해로운 효과를 걸고 → 상대에게 걸린 수만큼 이 단검과 별 칸이 정확해지고 치명타가 잘 난다
- 악몽의 머리빗 (리퍼, Backpack Battles, 보조 직업 흡혈귀) · 흡혈을 갖고 시작하고 → 별 칸 무기가 준 피해를 크게 빨아들인다. 다이아몬드 칸의 흡혈 아이템 수만큼 더 빤다
- 버둥 씨 (리퍼, Backpack Battles, 보조 직업 마녀) · 주기적으로 피로 피해를 주고 받은 해로운 효과를 확률로 되돌려준다 → 체력이 절반 아래면 별 칸이 두 배로 빨라진다. 인형들이 상점에 나온다
- 가마솥 (리퍼, Backpack Battles, 보조 직업 연금술사) · 상점에 갈 때 붙어 있는 포션을 강력한 포션으로 바꾸고 → 전투 중에는 회복, 마나, 열기 중 하나를 준다
- 뱀 (리퍼, Backpack Battles, 보조 직업 독술사) · 주기적으로 중독시키고 → 행운만큼 상대가 독을 지우지 못하게 막는다. 별 칸의 펫 수만큼 행운과 체력을 갖고 시작한다
- 사신의 낫 (리퍼, Backpack Battles, 무기, 전설) · 별 칸이 거는 독이 두 배가 되고 → 상대의 독이 스물다섯이면 치명타가 매우 잘 난다. 문서의 영어 이름은 다른 아이템의 것이 잘못 적혀 있다
- 죽음의 연꽃 (리퍼, Backpack Battles, 주문, 신화) · 주기적으로 마나를 얻으며 상대의 이로운 효과를 지우고 → 행운을 써서 기력을 되찾는다. 리퍼 재료와 메이지 재료 두 길로 만들 수 있다
- 카드 덱 (리퍼, Backpack Battles, 장신구, 희귀) · 플레잉 카드가 상점에 나오기 시작하고 → 전투가 시작되면 별 칸을 따라 이은 카드가 1.5초마다 한 장씩 뒤집힌다. 카드 효과는 전투마다 한 번뿐이다
- 연인 (리퍼, Backpack Battles, 플레잉 카드, 일반) · 체력을 빠는 피해를 주고 → 앞서 뒤집힌 카드가 짝수면 재생을 얻는다
- 스페이드 에이스 (리퍼, Backpack Battles, 플레잉 카드, 희귀) · 다음 공격이 치명타가 되고 → 앞선 카드가 홀수면 행운과 가시를 얻는다
- 하얀 눈의 청룡 (리퍼, Backpack Battles, 플레잉 카드, 영웅) · 앞선 카드마다 방어가 커지고 → 한기를 건다
- 불 도마뱀 반짝이 카드 (리퍼, Backpack Battles, 플레잉 카드, 전설) · 앞선 카드마다 피해가 커지고 → 열기를 준다
- 칠흑의 연꽃 (리퍼, Backpack Battles, 플레잉 카드, 신화) · 앞선 카드마다 마나를 만들고 → 상대의 이로운 효과를 지운다
- 바보 (리퍼, Backpack Battles, 플레잉 카드, 영웅) · 카드가 뒤집히는 속도가 빨라지고 → 이 카드가 맨 처음이면 힘을 얻는다
- 반대로! (리퍼, Backpack Battles, 플레잉 카드, 희귀) · 해로운 효과를 되돌려주고 → 앞선 카드에 겹치는 것이 없으면 이로운 효과를 훔친다
- 짐보 (리퍼, Backpack Battles, 플레잉 카드, 신화) · 앞선 카드에 같은 것이 둘이면 치명타를 막고, 셋이면 무기의 기력 소모가 줄고 → 넷이면 이미 나온 카드 둘을 다시 쓴다
- 행운 양 (리퍼, Backpack Battles, 인형, 영웅) · 주기적으로 행운을 써서 → 가장 많이 가진 이로운 효과를 더 얻는다
- 버둥 부인 (리퍼, Backpack Battles, 인형, 전설) · 주기적으로 → 상대의 모든 이로운 효과를 하나씩 지운다
- 악마의 플라스크 (리퍼, Backpack Battles, 포션, 신화) · 상대 체력이 절반 아래로 내려가면 한 번 → 걸린 해로운 효과 수만큼 피해를 준다
- 강력한 마나 포션 (리퍼, Backpack Battles, 포션, 전설) · 마나를 쓰거나 체력이 절반 아래면 → 마나와 최대 체력을 얻는다
- 강력한 흡혈 포션 (리퍼, Backpack Battles, 포션, 신화) · 두 사람의 체력이 모두 80% 아래면 → 흡혈을 얻고 잠시 준 피해로 회복한다
- 강력한 성스러운 포션 (리퍼, Backpack Battles, 포션, 신화) · 해로운 효과가 열이 되면 → 모두 지우고 무작위 이로운 효과를 얻는다
- 광대버섯 (리퍼, Backpack Battles, 음식, 희귀) · 주기적으로 → 중독시킨다
- 파멸의 버섯 (리퍼, Backpack Battles, 음식, 신화) · 주기적으로 독을 크게 쌓고 → 상대의 회복을 줄인다
- 얼음 용 (리퍼, Backpack Battles, 무기 펫, 신화) · 맞힐 때마다 한기를 걸고 → 한기가 열이 되면 큰 방어를 얻는다
- 두꺼비 (리퍼, Backpack Battles, 펫, 영웅) · 별 칸이 이로운 효과를 열 번 얻으면 회복하고 → 열 번 쓰면 행운과 마나를 준다
- 독개구리 (리퍼, Backpack Battles, 펫, 전설) · 두꺼비와 같지만 → 이로운 효과를 쓸 때 독을 건다
- 까마귀 (리퍼, Backpack Battles, 펫, 신화) · 주기적으로 별 칸이 빨라지고 거는 해로운 효과가 확률로 하나 더 복제되며 → 상대의 행운을 훔친다
- 버섯 농장 (리퍼, Backpack Battles, 고유 스킬, 3라운드) · 버섯을 둘 이상 가지고 상점에 가면 광대버섯이 하나 생기고 → 별 칸의 버섯이 빨라진다
- 어둠의 의식 (리퍼, Backpack Battles, 고유 스킬, 10라운드) · 별 칸의 어둠 아이템 수만큼 빨라지며 17초 뒤 → 상대에게 해로운 효과를 스무 번 건다
- 카드와의 유대 (리퍼, Backpack Battles, 고유 스킬, 3, 10라운드, 카드 덱 필요) · 카드가 뒤집힐 때마다 재생을 얻고 → 세 번째 뒤의 카드면 마나도 얻는다
- 불구덩이 (파이로맨서, Backpack Battles, 시작 가방) · 상점에 갈 때마다 골드를 하나 써서 불꽃을 만들고 → 안의 화염 아이템 수만큼 최대 체력이 오른다
- 봉납의 그릇 (파이로맨서, Backpack Battles, 시작 가방) · 상점에 가면 안에 든 아이템을 모두 태우고 → 합친 값에 따라 불꽃과 다른 아이템으로 돌려준다
- 불꽃 (파이로맨서, Backpack Battles, 장신구, 일반) · 전투를 → 열기 하나와 함께 시작한다
- 고추 (파이로맨서, Backpack Battles, 음식, 희귀) · 주기적으로 열기와 체력을 주고 → 열기가 열을 넘으면 해로운 효과도 지운다
- 파이로맨서의 보조 직업 (파이로맨서, Backpack Battles, 불꽃 친구, 불타는 깃발, 어둠의 랜턴, 얼어붙은 불꽃, 용의 둥지) · 차례로 화염, 성전사, 재부르미, 냉기술사, 비늘관리자가 된다 → 아이템 효과는 문서에 비어 있다

## 8. 체스러쉬(Chess Rush): 짧은 판과 세 장 합성

검색어: 직업, 종족, 시너지, 희귀도, 터보

한국어 문서를 찾지 못해 영어 안내 글의 요약만 있다. 이 절의 항목은 모두 〔웹 요약〕이다.

#### 규칙

- 전장과 인원 (규칙, Chess Rush) · 여덟 명이 8x8 칸에서 겨룬다 → 골드 대신 마나를 써서 영웅을 사고 같은 영웅 셋을 합쳐 올린다 〔웹 요약〕
- Turbo 모드 (규칙, Chess Rush) · 한 판을 10분 안팎으로 줄인 방식이다 → 여럿이 편을 먹는 협동 방식도 있다 〔웹 요약〕
- 장비 (규칙, Chess Rush) · 몬스터 라운드를 이기면 → 상자에서 장비가 나온다 〔웹 요약〕
- 추천 조합 (규칙, Chess Rush) · 게임 안에 Recommended Lineup이 있어 → 처음부터 무엇을 모을지 보여준다 〔웹 요약〕

#### 직업 시너지

- Warrior (직업 시너지, Chess Rush, 3, 6) · 단계만 확인됨 → 자료에 효과 설명이 없다 〔웹 요약〕
- Assassin (직업 시너지, Chess Rush, 3, 6) · 보이지 않게 시작하고 첫 공격이 크게 아프다 → 확률로 다시 숨는다 〔웹 요약〕
- Sorcerer (직업 시너지, Chess Rush, 3, 6) · 단계만 확인됨 → 자료에 효과 설명이 없다 〔웹 요약〕
- Rider (직업 시너지, Chess Rush, 2, 4, 6) · 확률로 → 방어와 마법 저항을 얻는다 〔웹 요약〕
- Summoner (직업 시너지, Chess Rush, 2, 4, 6) · 불러낸 펫이 → 부른 영웅의 체력 일부를 물려받는다 〔웹 요약〕
- Hunter (직업 시너지, Chess Rush, 3, 6) · 공격이 빨라지고 → 때릴 때마다 표식이 쌓여 그 적이 더 아프게 맞는다. 열에서 멈춘다 〔웹 요약〕
- Warlock (직업 시너지, Chess Rush, 2, 4) · 준 피해로 회복하고 → 넘친 회복은 보호막이 된다 〔웹 요약〕
- Druid (직업 시너지, Chess Rush, 2, 4) · 둘이면 셋이 아니라 둘만 모아 합칠 수 있고 → 넷이면 쓰러질 때 옆 아군에게 마나를 준다 〔웹 요약〕
- Punisher (직업 시너지, Chess Rush, 2, 4, 6) · 확률로 → 조금 약한 공격을 세 번 잇달아 한다 〔웹 요약〕
- Protector (직업 시너지, Chess Rush, 2, 4) · 자신과 바로 뒤 영웅이 받는 피해를 줄이고 → 일부를 대신 받는다 〔웹 요약〕

#### 종족 시너지

- Human (종족 시너지, Chess Rush, 2, 4, 6) · 4초마다 → 마나를 얻는다 〔웹 요약〕
- Elf (종족 시너지, Chess Rush, 2, 4, 6) · 공격을 피할 확률이 오르고 → 여섯이면 적을 묶는 효과가 더해진다 〔웹 요약〕
- Beast (종족 시너지, Chess Rush, 2, 4, 6) · 공격력이 오르고 → 야수가 능력을 쓸 때마다 아군 모두의 공격력이 더 오른다 〔웹 요약〕
- Cyborg (종족 시너지, Chess Rush, 2, 4, 6) · 체력이 재생된다 → 단계가 오르면 받는 수가 하나, 둘, 전원으로 는다 〔웹 요약〕
- Eastern (종족 시너지, Chess Rush, 2, 4, 6) · 보호막을 얻고 → 여섯이면 무작위 아군 셋이 크게 강해진다 〔웹 요약〕
- Goblin (종족 시너지, Chess Rush, 2, 4) · 공격 속도가 → 오른다 〔웹 요약〕
- Undead (종족 시너지, Chess Rush, 2, 4) · 적의 방어를 → 깎는다 〔웹 요약〕
- Demon (종족 시너지, Chess Rush, 2, 4, 6) · 공격에 고정 피해가 더해지고 → 여섯이면 주변으로 번진다 〔웹 요약〕
- Oceanborn (종족 시너지, Chess Rush, 2, 3, 4) · 마법 저항이 → 오른다 〔웹 요약〕
- Void (종족 시너지, Chess Rush, 2, 4) · 능력을 쓴 적에게 족쇄를 채워 → 다음 능력에 마나가 더 많이 든다 〔웹 요약〕
- Dragon (종족 시너지, Chess Rush, 2, 3) · 마나를 → 일부, 단계가 오르면 가득 채운 채 시작한다 〔웹 요약〕
- Angel (종족 시너지, Chess Rush, 2, 4) · 처음 쓰러진 영웅 하나 또는 둘이 → 영혼으로 6초 더 싸운다 〔웹 요약〕
- Jelly (종족 시너지, Chess Rush, Gurru 하나뿐) · 같은 영웅이 둘 있을 때 → 부족한 한 장을 대신한다 〔웹 요약〕
- Olympian (종족 시너지, Chess Rush, 이름만 확인됨) · 이름만 나온다 → 자료에 효과 설명이 없다 〔웹 요약〕

#### 영웅: Common

- Bionic Ninja (영웅, Chess Rush, Common, Cyborg Assassin) · 무작위 적을 덮쳐 → 기절시킨다. 자주 이어서 쓴다 〔웹 요약〕
- Nightingale (영웅, Chess Rush, Common, Elf Punisher) · 고정 피해를 주며 마나를 뺏고 → 자신의 마법 저항을 올린다 〔웹 요약〕
- Famine (영웅, Chess Rush, Common, Undead Hunter) · 적이 쓰러질 때마다 → 공격력이 쌓인다 〔웹 요약〕
- Miss Supersonic (영웅, Chess Rush, Common, Cyborg Engineer) · 무작위 적들에게 → 탄을 쏟는다 〔웹 요약〕
- Steel Fist (영웅, Chess Rush, Common, Cyborg Engineer) · 용암을 터뜨려 → 피해를 주고 기절시킨다 〔웹 요약〕
- Icetusk (영웅, Chess Rush, Common, Beast Warrior) · 주먹으로 밀쳐 낸다 → 마법 면역도 뚫는다 〔웹 요약〕
- Bangar (영웅, Chess Rush, Common, Furry Warrior) · 주변 적의 공격을 자신에게 돌리고 → 방어를 올린다 〔웹 요약〕
- Hog Rider (영웅, Chess Rush, Common, Goblin Rider Hunter) · 쓰러질 피해를 받으면 → 돌진해 때리고 기절시킨다 〔웹 요약〕
- Totemface (영웅, Chess Rush, Common, Goblin Sorcerer) · 적 하나를 → 약한 동물로 바꾼다 〔웹 요약〕
- Witch Doctor (영웅, Chess Rush, Common, Beast Druid) · 회복 토템을 → 세운다 〔웹 요약〕
- Frost Lotus (영웅, Chess Rush, Common, Human Sorcerer) · 눈보라를 불러 → 피해를 주고 늦춘다 〔웹 요약〕

#### 영웅: Uncommon

- Everbloom (영웅, Chess Rush, Uncommon, Elf Druid) · 꽃의 정령을 → 부른다 〔웹 요약〕
- Lilith (영웅, Chess Rush, Uncommon, Demon Assassin) · 칼날을 → 퍼뜨린다 〔웹 요약〕
- Moonlight Dragon (영웅, Chess Rush, Uncommon, Elf Dragon Sorcerer) · 구체가 지나가며 → 적은 다치고 아군은 회복한다 〔웹 요약〕
- Firefur (영웅, Chess Rush, Uncommon, Furry Hunter) · 던진 칼날이 → 되돌아오며 또 친다 〔웹 요약〕
- Wukong (영웅, Chess Rush, Uncommon, Furry Warrior) · 회전하며 때리고 → 해로운 효과를 풀고 마법에 면역이 된다 〔웹 요약〕
- General Puffer (영웅, Chess Rush, Uncommon, Oceanborn Warrior) · 물줄기를 뿜어 → 방어를 깎는다 〔웹 요약〕
- Groundsmasher (영웅, Chess Rush, Uncommon, Cyborg Engineer) · 땅을 내리쳐 → 고정 피해를 준다 〔웹 요약〕
- Voodoo Elder (영웅, Chess Rush, Uncommon, Goblin Warlock) · 튕기는 독이 → 기절시킨다 〔웹 요약〕
- Scourge (영웅, Chess Rush, Uncommon, Demon Rider) · 화염구를 던진다. 자신과 대상의 체력을 견줘 → 더 아프거나 더 오래 기절시킨다 〔웹 요약〕
- Evergreen (영웅, Chess Rush, Uncommon, Elf Druid) · 씨앗이 적을 다치게 하고 → 근처 아군을 회복시킨다 〔웹 요약〕
- Unicorn Cavalier (영웅, Chess Rush, Uncommon, Elf Rider) · 단검이 → 여러 적 사이를 튕긴다 〔웹 요약〕
- Marsh Lord (영웅, Chess Rush, Uncommon, Beast Warlock) · 불러낸 새끼 개구리가 적의 공격을 늦춘다 → 능력에 맞지 않는다 〔웹 요약〕

#### 영웅: Rare

- Stinger (영웅, Chess Rush, Rare, Elf Assassin) · 확률로 → 치명타를 낸다 〔웹 요약〕
- Flamecaller (영웅, Chess Rush, Rare, Human Sorcerer) · 레벨이 가장 높은 적을 태우고 → 쓰러뜨리고 남은 피해는 다른 적에게 넘어간다 〔웹 요약〕
- Templar Knight (영웅, Chess Rush, Rare, Human Rider) · 아군을 회복시키며 → 그 둘레의 적을 다치게 한다 〔웹 요약〕
- Forest's Breath (영웅, Chess Rush, Rare, Elf Hunter) · 부메랑이 → 적들을 훑는다 〔웹 요약〕
- Void Destruction (영웅, Chess Rush, Rare, Void Sorcerer) · 피해가 이어지는 → 장판을 깐다 〔웹 요약〕
- Calamity (영웅, Chess Rush, Rare, Undead Rider) · 체력이 가장 낮은 아군에게 보호막을 주고 → 그 막이 터지며 피해를 준다 〔웹 요약〕
- Siren (영웅, Chess Rush, Rare, Oceanborn Assassin) · 적들이 → 서로를 때리게 한다 〔웹 요약〕
- Nether Prince (영웅, Chess Rush, Rare, Demon Warlock) · 주변에 → 폭발을 일으킨다 〔웹 요약〕
- The Devourer (영웅, Chess Rush, Rare, Demon Punisher) · 변신해 멀리서 때리며 → 체력을 빨아들인다 〔웹 요약〕
- Werewolf (영웅, Chess Rush, Rare, Human Beast Warrior) · 변신하고 → 늑대 영혼을 부른다 〔웹 요약〕
- Horned Menace (영웅, Chess Rush, Rare, Beast Assassin) · 가장 먼 적에게 달려들어 → 기절시킨다 〔웹 요약〕
- Stalker Drone S90 (영웅, Chess Rush, Rare, Cyborg Hunter) · 레이저가 → 적 사이를 튕긴다 〔웹 요약〕
- Venom (영웅, Chess Rush, Rare, Dragon Beast Assassin) · 중독시키고 늦춘다 → 마법 면역도 뚫는다 〔웹 요약〕

#### 영웅: Epic

- Gurru (영웅, Chess Rush, Epic, Jelly Druid) · 능력이 없는 대신 → 어떤 영웅의 합성에도 한 장으로 낀다 〔웹 요약〕
- Lightbringer (영웅, Chess Rush, Epic, Human Sorcerer) · 3초를 모아 → 충격파를 쏜다 〔웹 요약〕
- Sword Dancer (영웅, Chess Rush, Epic, Elf Assassin) · 떠 있는 검이 → 보호막과 공격력을 준다 〔웹 요약〕
- The Executioner (영웅, Chess Rush, Epic, Demon Warrior) · 레벨이 가장 높은 적을 저주해 침묵시킨다 → 마법 면역도 뚫는다 〔웹 요약〕
- General of War (영웅, Chess Rush, Epic, Human Warrior) · 광선으로 → 줄지은 적을 기절시킨다 〔웹 요약〕
- Misfortune (영웅, Chess Rush, Epic, Undead Warlock) · 맥동할 때마다 → 적은 다치고 아군은 회복한다 〔웹 요약〕
- Starhorn (영웅, Chess Rush, Epic, Furry Sorcerer) · 넓은 곳을 → 침묵시킨다 〔웹 요약〕
- Kraken (영웅, Chess Rush, Epic, Oceanborn Hunter) · 먹물이 확률로 기절시키고 → 기절한 적은 더 아프게 맞는다 〔웹 요약〕
- Dragoon (영웅, Chess Rush, Epic, Human Dragon Rider) · 용으로 변해 → 범위로 때린다 〔웹 요약〕
- Nightowl (영웅, Chess Rush, Epic, Beast Druid) · 정령을 부르고 → 그 공격이 확률로 기절시킨다 〔웹 요약〕
- Berserker (영웅, Chess Rush, Epic, Goblin Warrior) · 때릴수록 → 공격 속도가 쌓인다 〔웹 요약〕

#### 영웅: Legendary

- Joey The Ultimate Weapon (영웅, Chess Rush, Legendary, Cyborg Engineer) · 3초 뒤 터지는 → 넓은 폭탄을 놓는다 〔웹 요약〕
- Shakaraka King of the Sea (영웅, Chess Rush, Legendary, Oceanborn Hunter) · 상어 떼가 → 적들을 기절시킨다 〔웹 요약〕
- Nebula Void Doom (영웅, Chess Rush, Legendary, Void Warlock) · 10초 동안 주변에 → 고정 피해를 준다 〔웹 요약〕
- Apocalypse (영웅, Chess Rush, Legendary, Undead Sorcerer) · 튕기는 폭발이 → 피해를 주고 늦춘다 〔웹 요약〕
- T3000 Terminator (영웅, Chess Rush, Legendary, Cyborg Engineer) · 무작위 적을 두 번 폭격하고 → 세 번째에는 주변 모두를 친다 〔웹 요약〕
