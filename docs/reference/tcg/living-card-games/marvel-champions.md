# 마블 챔피언스: 카드 게임 (Marvel Champions: The Card Game)

다른 게임의 사례를 찾아보기 위한 자료다. 이 게임(KCUPDH)의 규칙이 아니다.

**출처**
GitHub 저장소 marvelsdb-json-data(MarvelCDB 자료)의 pack 폴더(영문 카드 글)와 translations/ko(한국어 이름). 2026-12-28에 읽음. 문장은 새로 썼다.

**다루는 범위**
영웅과 평소 모습, 전용 카드, 성향과 기본 카드, 플레이어용 곁 음모, 캠페인 카드, 팀전 지도자, 악당과 단계, 주 음모와 곁 음모, 모듈 묶음, 의무와 숙적이다. 저장소에 있는 모든 팩의 글이 있는 카드 약 3,800종을 모두 훑었다. 글이 거의 같은 420장가량(주로 단계만 다른 악당, 숫자만 다른 카드)은 대표 한 장으로 읽었다. 항목은 322개이고, 규칙이 같은 카드는 한 줄로 묶어 대표 이름을 적었다.

**빠진 것**
능력치, 체력, 위협 수치 같은 숫자와 단순한 피해, 뽑기, 회복 카드는 뺐다. 영웅의 전용 카드는 영웅 줄에 녹였으므로 하나하나 나오지 않는다. 숙련자(expert) 단계의 차이는 대부분 적지 않았다. 시나리오 설명서와 규칙서(추리 카드 준비법, 임무 진행법, 캠페인 이야기)는 데이터에 없어 읽지 않았다. 그래서 규칙서를 가리키는 카드는 카드 글에 나온 만큼만 적었다. 아래 기본 규칙 가운데 기절, 혼란, 강인함의 뜻과 차례의 흐름은 일반 지식으로 적은 것이라 규칙서 확인이 필요하다. 읽었지만 앞선 항목과 규칙이 비슷해 줄로 따로 적지 않은 묶음은 Band of Badoon, Kree Militant, Menagerie Medley, Badoon Headhunter, Goblin Gimmicks, Sauron, Armies of Titan, Frost Giants, Nasty Boys, Young Avengers, Under Attack, Martial Law, Hydra Assault, Weapon Master, Hydra Patrol과 일부 숙적 묶음이다.

**읽는 법**
`이름 (종류, 대표 카드) · 조건 → 효과`. 악당 항목은 악당 이름과 그 시나리오의 대표 카드를 함께 적었다. 묶음의 이름은 이 자료에서 붙인 것이다. 카드 이름은 `한국어/영어`로 적고, 한국어 이름이 데이터에 없으면 영어만 적었다. "평소 모습"은 영웅의 뒷면인 일반인 얼굴(alter-ego), "소진"은 카드를 눕혀 이번에 썼다고 표시하는 일, "준비"는 다시 세우는 일이다.

**기본 규칙**
한 명에서 네 명이 저마다 영웅 하나를 맡아 함께 악당을 상대한다. 악당은 체력이 있는 단계를 차례로 넘기며, 마지막 단계를 쓰러뜨리면 이긴다. 주 음모에 위협이 정해진 수만큼 쌓이면 대개 진다. 카드 값은 손의 다른 카드를 버려 나오는 자원(에너지, 정신, 힘, 만능)으로 낸다. 영웅은 턴마다 영웅 모습과 평소 모습을 바꿀 수 있고, 영웅 모습이면 공격, 저지(위협 지우기), 방어를, 평소 모습이면 회복을 한다. 악당은 영웅 모습인 사람은 공격하고 평소 모습인 사람 앞에서는 음모를 꾸민다. 이때 조우 덱에서 부스트 카드를 뒤집어 그림 수만큼 수치를 올린다. 그 뒤 각자 조우 카드를 받아 부하, 장비, 곁 음모, 계략을 겪는다. 부하는 나온 사람에게 붙어 따로 움직인다. 기절은 다음 공격 한 번, 혼란은 다음 저지나 음모 한 번, 강인함은 다음 피해 한 번을 없애고 사라지는 표시다. 넘침은 동료를 쓰러뜨리고 남은 피해가 주인에게 가는 것, 관통은 강인함을 먼저 벗기는 것, 반격은 맞은 뒤 되갚는 것, 수호는 악당을 치기 전에 먼저 쓰러뜨려야 하는 것, 순찰은 주 음모를 풀기 전에 먼저 쓰러뜨려야 하는 것이다.

---

## 1. 영웅은 싸우는 모습과 평소 모습이 저마다 다르게 돈다

검색어: 영웅, 변신, 평소 모습, 고유 능력, 캐릭터, 엔진

- 두 갈래 날개로 갈리는 천사 (영웅, Angel) · 천사와 대천사 두 영웅면이 있어 공중 사건을 쓰면 → 천사는 뽑고, 대천사는 사건 값만큼 때린다. 같은 카드가 면에 따라 막기와 때리기로 달라진다. 변신 전 면은 라운드마다 피해 1을 낫는다
- 아주 작거나 아주 크거나 (영웅, Ant-Man) · 작은 면으로 바뀌면 위협 1을 지우고, 큰 면으로 바뀌면 피해 1을 준다 → 세 면을 오가며 커질 때 효과와 작아질 때 효과를 번갈아 챙긴다. 평소 모습으로 돌아오면 1을 낫는다
- 맞은 만큼 덱에서 자원을 건짐 (영웅, Bishop) · 공격으로 피해를 받으면 → 그 수만큼 덱 위를 버려 나온 자원 카드를 손에 넣는다. 자원을 쥔 수가 총의 위력이 되고, 자원으로 값을 치르면 사건에 덤이 붙는다. 일부러 맞아 돈을 번다
- 덱 맨 위가 늘 보이는 마법사 (영웅, Magik) · 덱 맨 위를 펴 놓고 단계마다 한 번 1 싸게 거기서 쓴다 → 맨 위 카드의 자원 그림에 따라 검, 왕관, 갑옷이 세지고 사건에 덤이 붙어, 덱 위를 짜는 일이 싸움이 된다. 변신할 때 주문을 덱 위에 올린다
- 기관 건물을 굴리는 국장 (영웅, Maria Hill) · 쉴드 지원 카드에 쌓인 표시를 서로 옮기고 늘린다 → 횟수가 정해진 건물의 수명을 돌려쓴다. 다른 성향의 쉴드 지원 셋을 덱에 넣을 수 있고, 덱에서 찾아 온다
- 잠입복과 돌격복 (영웅, Nick Fury) · 잠입복일 때 적이 치러 오면 공격 대신 음모를 꾸미고 그 위협이 옷에 쌓인다 → 돌격복으로 바꿔 쌓인 위협을 피해로 쏟는다. 공격하면 저절로 들켜 돌격복이 된다. 나쁜 수치를 내 탄약으로 모으는 셈이다
- 덫이 터질 때마다 한 방 (영웅, Black Widow) · 미리 깔아 둔 준비 카드의 능력을 쓸 때마다 → 적에게 피해 1을 준다. 평소 모습에서는 준비 카드를 깔 때 뽑는다. 적의 행동을 기다리는 카드로 판을 채운다
- 장비 하나씩 울리는 표범 (영웅, Black Panther·Shuri) · 기본 행동을 할 때마다 표범 장비 하나의 "특별" 능력이 난다 → 장비를 버리면 더 큰 덤을 한 번 낸다. 평소 모습은 라운드마다 표범이나 기술 장비를 2 싸게 찾아 쓴다
- 장비를 차례로 울리는 표범 (영웅, Black Panther) · Wakanda Forever! 사건을 쓰면 깔린 표범 장비를 원하는 순서로 모두 울리고 → 마지막 장비만 두 배다. 순서를 정하는 재미가 있다. 맞으면 1을 되갚고, 장비 하나를 들고 시작한다
- 손 한 장으로 다시 일어섬 (영웅, Captain America) · 라운드마다 한 번 손 1장을 버리면 → 다시 준비 상태가 된다. 방패를 던져 여러 적을 때리면 손으로 돌아와 그동안은 방패로 막는 카드를 쓸 수 없다. 평소 모습은 첫 동료를 1 싸게 쓴다
- 공격당하는 순간 뽑음 (영웅, Spider-Man) · 악당이 나를 공격하려 할 때마다 → 카드 1장을 뽑아 막을 수단을 찾는다. 평소 모습은 라운드마다 정신 자원 1을 낸다
- 기운을 돌려쓰는 대장 (영웅, Captain Marvel) · 라운드마다 에너지 자원 1을 내고 피해 1을 나으면 → 1장을 뽑는다. 평소 모습은 라운드마다 아무나 1장을 뽑게 한다. 에너지를 모아 한꺼번에 쏘는 장비가 있다
- 바뀌는 순간 때리는 변호사 (영웅, She-Hulk) · 영웅으로 바뀔 때마다 피해 2를 주고 → 평소 모습은 라운드마다 쌓일 위협 1을 막는다. 입은 피해가 클수록 Gamma Slam이 세지고, 손이 크게 다른 두 면을 오가며 손을 다시 채운다
- 장비가 곧 손패 크기 (영웅, Iron Man) · 처음엔 손이 아주 작지만 기술 장비 하나마다 상한이 1씩 늘어 7까지 간다 → 초반을 견디면 폭발한다. 평소 모습은 덱 위 3장 중 1장을 고르고 나머지를 버린다
- 표적을 데려와 사냥함 (영웅, Tigra) · 나에게 붙은 부하 수만큼 턴 시작에 뽑고(3장까지) → 사냥감 카드는 조우 덱에서 부하를 일부러 불러와 붙인다. 적이 많을수록 손과 자원이 는다
- 모습마다 다른 몸 (영웅, Hulkling) · 변신 장비를 새로 깔면 먼저 것은 버려지고 다시 준비된다 → 날개, 헐크, 갑옷, 흉내 모습이 저마다 다른 능력치와 사건 뒤의 덤을 준다. 한 번에 하나뿐이다
- 약점을 붙인 적에게만 쏘는 눈빛 (영웅, Cyclops) · 장비가 붙은 적에게만 자원 1로 피해 3을 쏜다 → 한 라운드 뒤 사라지는 전술 카드를 먼저 붙이게 된다. 엑스맨 동료는 성향을 가리지 않고 덱에 넣는다
- 죽지 않는 대신 시계가 빨라짐 (영웅, Deadpool) · 쓰러질 때마다 체력 1로 되살아나지만 → 주 음모에 매 턴 위협을 더하는 가속 표시가 하나씩 는다. 그 표시가 많을수록 자원과 뽑기가 커져, 남은 체력을 통째로 피해로 바꾸는 카드와 맞물린다
- 맞을수록 원한이 쌓임 (영웅, Drax) · 악당에게 맞을 때마다 복수 표시가 붙어(3개까지) 공격력이 오르고 → 가득 차면 뽑는다. 평소 모습으로 돌아가면 표시를 모두 지우고 그만큼 두 배로 낫는다. 악당에게 자기를 때리라고 도발하는 카드도 있다
- 주문 덱을 따로 가진 마법사 (영웅, Doctor Strange) · 다섯 장짜리 주문 덱의 맨 위가 보이고, 값과 자신의 행동을 들여 그 효과를 쓴다 → 지금 어떤 주문이 위에 있느냐가 할 일을 정한다. 평소 모습은 맨 위를 버려 다음 주문으로 넘긴다
- 내 비수를 적 덱에 심음 (영웅, Elektra) · 행동할 때마다 조우 덱의 뒷면 카드(부스트)를 받아 그림 수만큼 세지고 → 따로 가진 닌자 덱의 카드를 조우 덱에 섞어 둔다. 섞인 카드는 적의 차례에 뒤집혀 나에게 부스트를 준다. 적의 덱이 내 덱이 된다
- 적의 다음 카드를 보며 난다 (영웅, Falcon) · 조우 덱 맨 위를 늘 펴 두고 공중 카드를 쓸 때마다 버릴 수 있다 → 나쁜 카드는 버리고, 버린 카드의 그림 수만큼 피해나 위협 제거에 더한다
- 감각을 붙여 놓고 터뜨림 (영웅, Daredevil) · 다섯 감각이 든 작은 덱에서 맨 위를 꺼내 적이나 음모에 붙인다 → 그 적을 치거나 쓰러뜨리거나 막을 때 터지고 덱 밑으로 돌아간다. 붙은 수가 많은 적일수록 사건이 세다
- 남의 기술을 베낌 (영웅, Echo) · 누구든 성향이나 기본 사건을 쓰면 그 카드를 자신 밑에 끼워 두고(3장까지) → Photographic Reflexes로 2 싸게 다시 쓴다. 다른 사람이 무엇을 내느냐가 내 손이 된다
- 공격 뒤엔 저지, 저지 뒤엔 공격 (영웅, Gamora) · 공격 사건을 쓰면 위협 1을, 저지 사건을 쓰면 피해 1을 덤으로 낸다 → 번갈아 쓸 때 가장 세다. 다른 성향의 공격, 저지 사건을 6장까지 넣는다
- 카드에 기운을 실어 던짐 (영웅, Gambit) · 라운드마다 충전 표시를 모아 공격 사건에 3개까지 실으면 → 피해가 그만큼 늘고, 실은 수에 따라 원거리, 관통, 넘침이 차례로 붙는다. 한 장이 세 번 때리면 세 번 모두 는다. 평소 모습은 조우 덱 위 2장을 보고 하나를 버리며 위협을 지운다
- 자란 만큼 막고 때림 (영웅, Groot) · 평소 모습에서 성장 표시를 2개씩 10개까지 키운다 → 맞으면 표시가 대신 깎이고, 쓰는 사건은 남은 표시만큼 세다. 막을지 때릴지가 같은 표시를 다툰다
- 넘치게 죽이면 뽑음 (영웅, Rocket Raccoon) · 적에게 남은 체력보다 큰 피해를 주면 → 1장을 뽑는다. 충전이 떨어지는 총들을 쓰고, 빈 총은 평소 모습에서 버려 2장으로 바꾼다
- 시련을 넘으면 신의 선물 (영웅, Hercules) · 평소 모습에서 시련 덱을 한 장 열어 이기면 → 선물 덱에서 영구 장비를 받고 다시 준비된다. 시련은 체력이 커진 부하, 위협이 많은 음모, 동료가 대신 맞는 보호다. 스스로 어려운 일을 불러야 강해진다
- 턴이 끝나면 손을 다 잃음 (영웅, Hulk) · 영웅으로 턴을 끝내면 손을 모두 버린다 → 아낄 수 없으니 매 턴 다 써야 한다. 힘 자원만으로 값을 치르면 사건이 커진다. 평소 모습은 한 장 뽑고 한 장 버린다
- 적에게 얼음을 붙임 (영웅, Iceman) · 기본 공격이나 방어를 하면 따로 둔 얼음 6장 중 하나를 적에게 붙인다 → 적의 음모와 공격이 1씩 준다. 적이 한 번 움직이면 떨어져 돌아온다. 붙은 수만큼 평소 모습에서 카드를 덱에 되섞는다
- 기를 모아 자세를 켬 (영웅, Iron Fist) · 카드를 쓸 때마다 기 표시를 얻고 → 한 라운드만 가는 여러 자세에 써서 피해, 준비, 자원을 얻는다. 턴이 끝날 때 4개를 넘는 기는 사라지며 체력이 된다
- 발명품을 갈아입는 성장 (영웅, Ironheart) · 진척 표시 6개를 모으면 다음 판의 자신으로 카드를 통째로 바꾼다 → 1판에서 3판까지 자라며 장비가 판 번호만큼 세진다. 마지막 판은 남는 표시를 피해로 쓴다
- 증거를 모아 악당을 끝냄 (영웅, Jessica Jones) · 기본 행동마다 증거가 쌓이고, 곁 음모를 풀면 2개를 더 얻는다 → 악당의 남은 체력만큼 모이면 증거를 내고 그 단계를 바로 쓰러뜨린다. 때리는 길과 조사하는 길이 만난다
- 쇼핑을 다녀와 장비를 얻음 (영웅, Jubilee) · 평소 모습에서 쇼핑이라는 자기만의 곁 음모를 놓고 몸을 써서 풀면 → 물건을 받는다. 사건은 서로 다른 자원 종류로 값을 낼수록 커진다
- 강인함을 겹겹이 쌓음 (영웅, Luke Cage) · 한 번 막아 주고 사라지는 강인함을 몇 장이고 쌓지만 → 하나가 벗겨질 때마다 막을 수 없는 피해 1을 입는다. 쌓은 수만큼 사건이 싸지고 동료가 세지고 동료들이 다시 준비된다
- 자석 카드가 나올 때까지 끌어당김 (영웅, Magneto) · 라운드마다 자기 카드가 나올 때까지 덱을 버리고 그 카드를 손에 넣는다 → 버려진 자원 종류에 따라 능력치가 오른다. 평소 모습은 버린 더미 위 3장을 덱에 되섞는다. 자동으로 덱이 녹아 순환이 빠르다
- 쓴 사건을 손으로 되돌림 (영웅, Ms. Marvel) · 공격, 저지, 방어 사건을 쓰고 자신을 소진하면 → 그 사건이 손으로 돌아온다. 몸으로 싸울지 사건을 두 번 쓸지 고른다. 평소 모습은 전용 카드가 나올 때까지 덱을 버린다
- 에너지 모습 셋을 갈아탐 (영웅, Spectrum) · 감마는 공격, 포톤은 저지, 펄사는 방어를 2씩 올린다 → 사건이 모습을 바꾸고, 이미 그 모습이면 덤을 준다. 바꿀 때마다 피해, 위협 제거, 회복이 1씩 난다
- 네 성향을 똑같이 섞은 덱 (영웅, Adam Warlock) · 네 성향을 같은 수로, 같은 카드는 1장씩만 넣는다 → 단계마다 한 번 손 1장을 버리면 그 카드의 성향에 따라 피해, 위협 제거, 동료 회복, 능력치 상승이 난다. 규칙이 엄격한 대신 모든 버림이 행동이 된다
- 강철로 바뀔 때마다 강인함 (영웅, Colossus) · 영웅으로 바뀌면 강인함 1장을 얻고 두 장까지 겹친다 → 벗어 던져 큰 공격, 기절과 혼란, 다시 준비로 바꾼다. 막을지 쓸지 저울질한다
- 단단한 몸과 통과하는 몸 (영웅, Shadowcat) · 고체일 때 공격, 방어하면 위상 상태로, 위상일 때 하면 고체로 저절로 뒤집힌다 → 위상 상태에서는 피해를 받지 않고 수호, 순찰, 위기 같은 막는 규칙을 지나친다. 순서를 맞추는 박자 게임이 된다
- 순간이동 카드를 적에게 붙임 (영웅, Nightcrawler) · Bamf!를 적에게 붙여 두면 그 적이 칠 때 소진하지 않고 막는다 → 떼어 내 큰 피해를 주거나 손에서 버려 변신한다. 자원 1로 버린 더미에서 되찾아 계속 돌린다
- 기술을 깔아 두었다가 다음 턴에 터뜨림 (영웅, Nebula) · 기술 장비는 깔려 있는 동안 늘 힘을 주고 → 내 턴이 시작되면 저마다 특별 효과를 내고 버려진다. 오래 둘 수 없는 장비를 매 턴 새로 깐다
- 곁 음모를 풀수록 강한 용병 (영웅, Cable) · 곁 음모를 쓰러뜨리면 단계마다 한 번 다시 준비된다 → 푼 음모가 승리 칸에 쌓일수록 총과 사건이 세지고 조우 덱을 더 깊이 본다. 플레이어용 곁 음모를 하나 놓고 시작한다. 주 음모가 다 차려는 순간 풀었던 음모를 되불러 위협을 떠넘기기도 한다
- 덱에서 나온 그림에 거는 행운 (영웅, Domino) · 라운드마다 손 1장을 덱 맨 위와 맞바꾸고 → 많은 카드가 덱 위를 버려 나온 자원 그림 수만큼 세진다. 만능 자원은 둘로 친다. 운처럼 보이지만 위를 짜 두는 덱이다
- 헬멧을 되살리는 만능 자원 (영웅, Nova) · 기본 행동을 하면 만능 자원을 내는 헬멧이 다시 준비된다 → 카드를 만능 자원으로 치를 때마다 덤이 붙는다. 헬멧을 못 찾으면 힘이 반이라 평소 모습에서 찾아온다
- 힘을 다 쓰면 풀려나는 불새 (영웅, Phoenix) · 힘 표시 4개로 시작해 만능 자원으로 하나씩 꺼내 쓴다 → 0이 되면 풀려나 공격이 오르고 저지가 떨어지며 사건이 커진다. 4개로 다시 채우면 억눌린 모습으로 돌아온다. 아낄지 풀어 버릴지 정한다
- 칼과 검을 뒤집는 염력 (영웅, Psylocke) · 두 장의 염력 무기가 단검(저지)과 장검(공격)으로 뒤집히고, 기본 행동마다 하나가 뒤집힌다 → 사건은 지금 단검이 몇, 장검이 몇인지에 따라 혼란, 피해, 뽑기로 갈린다
- 두 번 움직이는 발 (영웅, Quicksilver) · 기본 행동을 하면 단계마다 한 번 다시 준비된다 → 능력치 하나가 오르면 두 배로 이득이다. 평소 모습은 손 2장을 2장으로 바꾸고 누이가 판에 있으면 3장을 뽑는다
- 만진 상대의 힘을 빌림 (영웅, Rogue) · 라운드마다 한 번 다른 인물에게 손을 대어 → 부하면 넘침, 악당이면 반격, 동료면 공중, 영웅이면 기절과 혼란에 안 걸림을 얻고 특성도 얻는다. 사건의 덤도 누구를 만졌는지에 따라 달라진다
- 부스트 그림을 다시 뽑음 (영웅, Scarlet Witch) · 조우 카드의 부스트 그림을 셀 때 단계마다 한 번 → 덱 맨 위를 버려 그 카드의 그림 수로 바꾼다. 사건은 조우 덱을 버려 나온 그림 수로 효과가 정해진다. 적의 덱으로 도박한다
- 상대한 것을 기억함 (영웅, Silk) · 쓰러뜨린 부하와 음모, 겪은 계략을 자신 밑에 4장까지 끼워 두고 → 같은 묶음에서 나온 적과 싸울 때 그 수만큼 세진다. 새로 나온 조우 카드를 끼워 둔 것과 바꿔치기도 한다
- 상대의 틈에만 끼어드는 거미 (영웅, Ghost-Spider) · 끼어들기나 반응 사건을 쓰면 단계마다 한 번 다시 준비된다 → 상대 차례에 쓸 사건을 아버지 카드에 맡겨 두고 아껴 쓴다
- 한 번씩 터지는 두 특기 (영웅, Spider-Man·Miles Morales) · 독침(피해와 기절)과 은신(강인함과 혼란)이 스스로는 나지 않고 → 사건을 정해진 자원으로 치르거나 장비를 버릴 때 터진다. 어떤 자원을 남길지가 중요하다
- 조종사와 로봇이 따로 있음 (영웅, SP//dr) · 평소에는 로봇이 옆에 놓여 있다가 영웅이 되면 조종사가 그 안으로 들어간다 → 라운드가 아니라 로봇이 소진되고 준비된다. 네 접속 장비를 소진해 자원을 내면 사건에 덤이 붙는다. 탈출하면 강인함을 얻고 체력 6으로 빠져나온다
- 맞을 때마다 만화 표시 (영웅, Spider-Ham) · 피해를 입으면 만화 표시가 생기고 → 표시 하나가 만능 자원 하나다. 혀를 내밀거나 목소리를 흉내 내라고 시키는 카드가 섞여 있어 식탁의 분위기도 바꾼다. 악당에게 맞는 대신 3장을 뽑기도 한다
- 위험을 미리 받아 값을 깎음 (영웅, Star-Lord) · 라운드마다 뒷면 조우 카드 1장을 스스로 받으면 → 카드 값이 3 싸진다. 앞에 쌓인 뒷면 카드가 많을수록 사건, 손 크기, 방어가 커지다가 악당 차례에 한꺼번에 뒤집힌다
- 날씨를 바꾸는 여신 (영웅, Storm) · 네 날씨 카드 중 하나가 판 전체에 깔려 모두의 공격력, 반격, 상태 이상에 영향을 준다 → 라운드마다 바꾸며 그 날씨의 특별 효과를 낸다. 적에게도 똑같이 적용된다
- 적이 붙으면 뽑는 신 (영웅, Thor) · 부하와 교전하면 단계마다 한 번 2장을 뽑고 → 부하를 일부러 불러내는 카드를 쓴다. 망치는 던지면 손으로 돌아오고, 평소 모습에서 찾아온다
- 활을 다시 당겨 화살을 고름 (영웅, Hawkeye) · 화살 사건마다 활을 소진해야 하고, 영웅이 몸을 쓰면 활이 다시 준비된다 → 화살통에 모은 화살을 골라 쓴다. 활이 없으면 거의 아무것도 못 한다
- 성향 둘을 섞은 이중 첩자 (영웅, Spider-Woman) · 두 성향을 같은 수로 넣고 → 성향마다 라운드에 한 번 그 카드를 쓰면 능력치 셋이 모두 1씩 오른다. 평소 모습은 아무 덱이나 맨 위를 본다
- 죽음의 표식을 붙인 적을 거둠 (영웅, Valkyrie) · 표식을 붙인 적을 직접 쓰러뜨리면 다시 준비되고 표식이 돌아온다 → 창과 칼이 표식 붙은 적에게 더 세다. 한 놈씩 정해 끝내게 한다
- 옅은 몸과 짙은 몸 (영웅, Vision) · 옅을 때는 공격도 방어도 못 하지만 피해가 2 줄고, 짙어지면 공격과 방어가 2 오르며 1장을 뽑는다 → 라운드마다 한 번 바꾸며 카드마다 쓸 수 있는 몸이 다르다
- 피를 내어 만능 자원 (영웅, Venom) · 단계마다 피해 1을 받으면 만능 자원 1을 얻고, 무기를 한 자루 더 든다 → 한 종류 자원만으로 값을 치르면 사건에 덤이 붙는다
- 탄약을 채우고 다 쏟음 (영웅, War Machine) · 영웅이 되면 탄약 5개를 싣고, 평소 모습으로 돌아가면 모두 버린다 → 사건과 장비가 탄약을 먹는다. 탄약고에 미리 모아 두면 다음에 옮겨 싣는다
- 쓰러뜨려야 음모가 준다 (영웅, Winter Soldier) · 적을 쳐서 쓰러뜨리면 위협 2를 지운다 → 의수로 값을 치른 공격 사건은 더 아프고 덤이 붙는다. 적이 없으면 덱에서 부하를 불러온다
- 피로 값을 치르는 발톱 (영웅, Wolverine) · 발톱을 소진하고 카드 값만큼 피해를 입으면 공격 사건을 공짜로 쓰고 관통을 얻는다 → 매 턴 2씩 낫는 체력이 곧 돈이다
- 넘치게 치른 기운 (영웅, Wonder Man) · 에너지 그림이 있는 사건을 쓰면 몸에 3장까지 끼워지고 장마다 공격력이 1 오르며, 기본 공격 뒤에 모두 버린다 → 필요한 값보다 에너지를 더 내면 사건이 커진다
- 나눠 때리는 크기 변화 (영웅, Wasp) · 작은 면은 부하나 곁 음모를 끝낼 때 악당에게 1을 주고, 큰 면은 기본 공격과 저지를 여러 대상에 나눈다 → 큰 사건 하나가 두 면에서 다르게 읽힌다
- 다칠 때마다 다시 일어남 (영웅, X-23) · 피해를 입으면 단계마다 한 번 다시 준비된다 → 스스로 피해를 내는 발톱과 동생 동료를 써서 여러 번 움직인다. 동생이 다쳐도 준비된다

## 2. 영웅만의 작은 덱과 시나리오 사이에 이어지는 카드

검색어: 보조 덱, 캠페인, 업그레이드, 보상, 구출, 영구 장비

- 영웅이 덤으로 가진 작은 덱 (주문·감각·시련·선물·날씨·닌자 카드, Ikonn의 환영/Images of Ikonn·Radar Sense·Defeat the Hydra·Hurricane·Ninja Stars) · 손과 따로 도는 덱이 있어 → 맨 위만 쓰거나, 붙였다가 밑으로 돌리거나, 하나만 깔거나, 적의 덱에 섞는다. 같은 다섯 장이 돌아올 것을 알고 계획한다
- 배로 값을 낸 장비의 시장 (캠페인 카드, Heavy Cannon·Grand Strategy·Onrush·Ardent Resolve) · 시나리오 사이에 단위 화폐로 사서 덱에 넣는 카드 묶음이다 → 우주선을 조종하는 사람은 장비 효과가 더 크고, 가장 비싼 것은 한 번 쓰면 게임에서 빠진다
- 시나리오를 넘기며 커지는 장비 (캠페인 카드, Propulsion Gauntlet·Wrist Navigator·Shock Knuckles·기본 공격 업그레이드/Basic Attack Upgrade·향상된 공격 업그레이드/Improved Attack Upgrade) · 덱 밖에서 놓고 시작하는 영구 장비를 하나 받고 → 다음 단계에서 뒷면이나 상위판으로 강해진다. 얻는 대신 다른 능력치가 깎이는 것도 있다
- 한 번 쓰면 캠페인에서 사라짐 (캠페인 카드, 아드레날린 자극제/Adrenal Stims·전술 스캐너/Tactical Scanner·레이저 캐논/Laser Cannon·Coup de Grâce·War Cry·Mentorship) · 놓고 시작하지만 쓰면 기록에서 지워진다 → 어느 시나리오에서 쓸지 아끼게 된다
- 쓰러뜨린 자가 다음 판의 동료 (캠페인 카드, Absorbing Man·Titania·Whirlwind·Zzzax·Typhoid Mary·Magneto) · 부하로 만난 카드가 짝이 되는 동료 카드와 이어져 있어 → 조건을 채우면 내 편으로 넘어온다
- 캠페인 내내 따라다니는 의무 (캠페인 카드, 전쟁의 규율/Martial Law·안티 히어로 선전/Anti-Hero Propaganda·의료 응급상황/Medical Emergency·Zola 알고리즘/Zola's Algorithm·System Shock) · 손패 상한이나 능력치를 깎다가 → 정해진 자원과 함께 피해, 조우 카드, 덱 5장을 내야 벗어난다
- 하나를 풀면 뒤집혀 보상이 됨 (곁 음모·캠페인 카드, Assemble the Team·Gear Up·Prepare Defenses·Find the Prisoners·Find the Norn Stones·Hack Sanctuary's Computer) · 다 풀면 카드를 뒤집어 → 모두가 동료나 장비를 공짜로 놓거나, 다친 신이 합류하거나, 방어력이 오른다. 악당과 싸우는 사이 짬을 내야 한다
- 구해야 돌아오는 내 카드 (곁 음모·환경, Security Breach·Find the Prisoners·Rescue Captives) · 음모가 나올 때 손이나 덱의 동료를 그 밑에 뒷면으로 가둔다 → 풀거나 정해진 부하를 쓰러뜨려야 돌려받는다
- 거리의 자잘한 부탁 (곁 음모, Cat in a Tree·Off the Rails·Rubble Rescue·Back Alley Burglary·Henchmen Heist) · 하나하나 다른 방해가 붙는다 → 고양이는 저지할 때 피해 2, 폭주 열차는 두 라운드 뒤 모두의 덱 3장, 잔해는 저지력 대신 공격력으로 풀게 한다. 이기면 다음 판에 이득이 된다
- 평판이 다음 판의 짐이 됨 (환경·계략, Public Outcry·Smear Campaign) · 소문 표시가 쌓이고 → 부하나 곁 음모를 없앨 때마다 하나씩 준다
- 신문사와 거리의 배경 (환경, Stop the Presses!·Protection Racket·Art Museum Heist) · 앞선 시나리오의 결과에 따라 놓이는 환경 카드가 → 강인함이나 장비를 주거나, 기절, 조우 카드, 손 버리기로 시작하게 한다

## 3. 누구나 덱에 넣는 카드의 규칙

검색어: 동료, 사건, 장비, 자원, 성향, 특성, 합동, 곁 음모, 방어

- 같은 자원으로 치러야 두 배 (자원, 용맹의 힘/The Power of Aggression·The Power of Flight·우리 모두에게 있는 힘/The Power in All of Us) · 정해진 성향이나 공중 카드를 살 때만 → 이 카드의 자원이 두 배가 된다. 덱을 한 색으로 모으게 한다
- 체력이 넉넉할수록 큰 자원 (자원, Self Confidence·Self Control·Self Preservation) · 피해가 5보다 적으면 두 배, 하나도 없으면 세 배로 값을 낸다
- 동료 수만큼 자원 (자원, Band Together·The Defenders·Organizational Support) · 부리는 동료나 같은 특성 인물마다 → 자원이 하나씩 는다. Organizational Support는 셋을 소진해 그 카드들의 자원을 쓴다
- 무엇으로 냈는지가 효과를 바꿈 (사건, 정의를 위해!/For Justice!·Multitalented·Three Steps Ahead·드롭킥/Drop Kick·사이드 스텝/Side Step) · 값을 치른 자원의 종류나 가짓수에 따라 → 피해, 위협 제거, 기절이 더 붙는다. 버릴 카드를 고르는 일이 전술이 된다
- 꼭 그 자원이 있어야 하는 카드 (사건·장비, Go All Out·Push Ahead·No Quarter·What Doesn't Kill Me·R&D Facility) · 적힌 자원을 반드시 포함해 치러야 하고 → 대신 효과가 세다. Go All Out은 능력치 셋을 더해 한 번에 때린다
- 더 내면 더 강한 동료 (동료, Ant-Man·Wasp·Firebird·Everywhere All at Once) · 값보다 많이 치르면 → 체력, 부활 표시, 위협 제거가 는다. 남는 자원이 버려지지 않는다
- 다 함께 값을 치르는 카드 (사건, Flying Formation·Team Investigation·Joining Forces·Break Time·As One!) · 여러 사람이 나누어 낼 수 있고 → 두 무리의 인물이 함께 움직여야 하는 것이 많다. 혼자는 비싸다
- 두 영웅이 있어야 쓰는 합동기 (사건·장비, Shadow and Steel·Fastball Special·Soul Sisters·Daughters of Thanos·Dynamic Duo) · 이름이 적힌 두 인물이 판에 있어야 하고 → 둘을 다시 준비시키거나 공격력을 합친다
- 특성을 나눠 주는 명찰 (장비, 명예 Avenger/Honorary Avenger·Honorary X-Men·Black Belt·Children of the Atom·S.H.I.E.L.D. Deputy) · 붙으면 그 무리로 친다 → 무리에게만 통하는 카드의 대상이 넓어진다
- 모두가 같은 무리일 때 켜지는 팀 (지원, Mighty Avengers·Uncanny X-Men·Guardians of the Galaxy·Flight Squadron·Agents of S.H.I.E.L.D.) · 내 인물이 모두 한 무리면 → 동료 한도, 능력치, 할인, 조우 카드 취소가 붙는다. 한 명이라도 섞이면 꺼진다
- 동료 한도를 늘리거나 비켜 감 (지원·동료, 트리스켈리온/The Triskelion·어벤져스 타워/Avengers Tower·Knowhere·Utopia·Stinger) · 세 명뿐인 동료 자리를 → 하나 늘리거나 자리를 안 차지한다
- 동료를 소모품으로 씀 (사건, Go Down Swinging·Save the Day·Noble Sacrifice·최후의 보루/Last Stand·"You Got This!") · 동료를 버리면 → 그 값이나 체력, 능력치만큼 피해, 위협 제거, 회복이 난다. 쓰러지기 직전에 쓴다
- 잠깐 왔다 가는 동료 (동료, Nick Fury·Professor X·Slingshot·Nick Fury, Sr.) · 라운드 끝이나 단계 끝에 떠나거나 손으로 돌아오지만 → 나올 때 효과가 크다. 떠나기 전에 막게 하는 것이 요령이다
- 나온 순간이 전부인 동료 (동료, Mockingbird·Squirrel Girl·Maria Hill·Falcon·Dazzler·White Tiger) · 나올 때 기절, 전체 피해, 뽑기, 혼란 같은 효과를 내고 → 남은 몸은 덤이다. White Tiger는 악당의 단계 번호만큼 뽑는다
- 스스로 닳는 동료의 값 (동료, Sentry·Black Cat·Grant Ward·Star-Lord·Angela·Hercules·Gilgamesh) · 싸거나 센 대신 → 조우 카드, 부하, 곁 음모를 불러오거나, 계략이 나올 때 배신하거나, 나를 혼란에 빠뜨린다
- 동료의 활동 대가를 줄임 (장비·지원·사건, Field Agent·Wingman·Mission Planning·Sensei·Coordinated Attack·Med Lab) · 동료는 공격이나 저지를 할 때마다 다치는데 → 그 피해를 줄이거나 막거나, 쓰러진 동료를 보관했다 다시 쓴다
- 정확히 쓰러뜨리면 상 (장비·동료, Flow of Battle·Stone·Shakedown·Stealth Training·Redirection Mastery) · 남은 체력과 피해가 꼭 맞을 때만 → 뽑기, 회복, 위협 제거, 기절이 난다. 센 공격보다 맞는 공격을 고르게 한다
- 넘친 피해가 다른 일을 함 (사건·장비, 승리의 순간/Moment of Triumph·경쟁에 뛰어들다/Into the Fray·Follow Through·No Quarter) · 남은 체력보다 더 준 피해가 → 회복, 위협 제거, 뽑기로 바뀐다
- 방어가 공격이 됨 (사건·장비, 카운터 펀치/Counter-Punch·"Stop Hitting Yourself"·The Best Defense…·The Best Offense...·정전기 갑옷/Electrostatic Armor·Redirection Mastery) · 막은 뒤 공격력이나 방어력만큼 되갚거나 → 방어 수치 하나로 공격과 저지까지 한다
- 다치지 않고 막으면 상 (사건·장비, 필사적인 방어/Desperate Defense·강단/Unflappable·Hard to Ignore·Riposte·물러서지 마/Never Back Down·Disarming Defense) · 막아서 피해가 0이면 → 다시 준비되거나 뽑거나 기절시키거나 적의 장비를 버린다
- 막고 다시 일어섬 (장비·사건, 불굴의 정신/Indomitable·Stand Alone·"I Can Do This All Day"·불굴의 의지/Tenacity·Limitless Stamina) · 막거나 자원을 내면 → 영웅이 다시 준비된다. 혼자 싸울 때만 되는 것도 있다
- 홀로 싸우는 영웅 (장비·사건, Ronin·Stand Alone·Army of One·In Harm's Way) · 동료가 없을 때 → 방어와 반격이 오르거나 값이 싸다. 동료 하나마다 비싸진다
- 일부러 악당을 부름 (사건, Taunt·맞대결/Toe to Toe·미끼 던지기/Bait and Switch·재빠른 응징/Swift Retribution·Observe·Demoralize) · 악당이나 적이 지금 나를 치거나 음모를 꾸미게 하는 대신 → 3장, 큰 피해, 위협 제거, 강인함을 얻는다. 차례 밖의 위험을 계산해 산다
- 부하를 찾아내 상을 받음 (사건·동료, Looking for Trouble·Spoiling for a Fight·Squared Off·"Come Get Me, Bub!"·Hugin & Munin·"Bring It!") · 조우 덱에서 부하를 끌어내 붙이고 → 위협 제거, 다시 준비, 동료 할인, 회복을 얻는다
- 적의 덱에 내 카드를 섞음 (사건·곁 음모, In-Betweener·Living Tribunal·Eternity·Double-Cross) · 내 카드를 조우 덱에 넣어 두면 → 악당 차례에 뒤집혀 악당이 다친다. 언제 나올지는 모른다
- 나올 조우 카드를 짜 놓음 (사건·장비·동료, Hunting Shadows·Intelligence·Heimdall·Global Logistics·Investigative Journalism) · 덱 위를 보고 버리거나 순서를 바꾸거나 받은 뒷면 카드와 맞바꾼다 → Hunting Shadows는 원하는 카드를 골라 맨 위에 올린다
- 조우 카드를 취소하고 새로 뽑음 (동료·장비, Black Widow·스파이 활동/Spycraft·Eyes in the Sky·Stepford Cuckoos·뒤로 물러서세요!/Get Behind Me!) · 나쁜 카드를 없애지만 다음 카드가 나온다 → 나아질지 나빠질지 모른다. Get Behind Me!는 대신 악당이 친다
- 때를 기다리는 준비 카드 (장비, 첩보 활동/Counterintelligence·목표 확보/Target Acquired·방어 태세/Defensive Stance·재빠른 대응/Rapid Response·Sting Operation·숨어 기다리다/Lie in Wait·방첩 활동/Espionage) · 미리 깔아 두면 정해진 순간에 버려지며 → 위협 방지, 부스트 취소, 동료 부활, 부하 제거가 난다. 손이 아니라 판에 답을 둔다
- 위협을 피해로, 피해를 위협으로 (사건·동료, 큰 힘에는 큰 책임이 따른다/Great Responsibility·Not my Responsibility·Entrapment·형세 역전/Turn the Tide·Brains Over Brawn) · 쌓일 위협을 몸으로 받거나, 악당이 쌓은 만큼 되갚거나, 저지력으로 때린다
- 저지력 대신 공격력으로 푸는 음모 (장비·사건·곁 음모, The Direct Approach·Smash the Problem·Keep Them Busy) · 음모에 강습을 붙이거나 영웅을 소진해 → 싸움꾼도 위협을 지운다
- 곁 음모에 거는 내기 (장비, 추적/Followed·Ambush·Chance Encounter·Containment Strategy) · 적의 곁 음모에 붙여 두면 → 풀릴 때 피해, 부하 제거, 동료 찾기가 난다. 나쁜 카드를 상금으로 바꾼다
- 내가 놓는 곁 음모 (플레이어 곁 음모, Call for Backup·Superpower Training·Build Support·Establish Perimeter·Lay the Trap·Live Dangerously·Second Chance) · 스스로 위협을 지워 풀면 → 모두가 동료나 장비를 공짜로 놓거나 큰 피해를 준다. 놓는 순간 이득이 없고 시간을 투자해야 한다. 승리 칸에 쌓인 수를 세는 카드들과 이어진다
- 곁 음모를 하나 푼 뒤에 켜짐 (사건·지원, Critical Hit·Predictable Ploy·Anticipated Attack·X-Bunker·Mission Planning) · 승리 칸에 푼 음모가 있어야 → 기절, 취소, 강인함을 싸게 쓴다
- 악당의 차례를 통째로 건너뜀 (플레이어 곁 음모, Run Them to Ground) · 다 풀면 다음 악당 단계를 쉬게 하지만 → 모두 조우 카드를 받고 그때까지 악당은 다치지 않는다
- 적을 내 편으로 (곁 음모·동료, Show of Empathy·Karma·Mind Control) · 부하에게 공감을 쌓거나 마음을 빼앗아 → 동료로 부린다. 부하의 음모 수치가 저지력이 되고 움직일 때마다 다친다
- 적끼리 싸우게 함 (동료·사건, Moondragon·Headpool·Psychic Misdirection) · 부하가 다른 적을 치게 하거나 → 나에게 올 피해를 다른 적에게 돌린다
- 부하의 규칙을 지움 (동료·장비·곁 음모, Vivian·Mitigated Threat·Shadowcat·Distraction·Pinned Down) · 글이나 가속·위기·위험 그림을 잠시 없애거나 움직이지 못하게 한다 → Mitigated Threat는 매 라운드 모두가 자원을 내야 남는다
- 약한 부하를 곧장 없앰 (사건·동료, Coup de Grâce·Lady Deadpool·Combine Forces·M·Under Control) · 장비가 붙었거나 체력이 적은 정예 아닌 부하를 → 피해 계산 없이 쓰러뜨린다
- 부하에게 붙이는 표적 (장비, Marked·Suppressing Fire·Caught in the Crossfire·Befuddle·Gatekeeper·Death-Glow) · 붙은 부하를 치면 넘치거나 회복되거나 저지력으로 때릴 수 있다 → 표적이 붙은 적만 세게 치는 사건과 짝을 이룬다. Gatekeeper는 부하를 키우는 대신 쓰러지면 주 음모에서 4를 지운다
- 기절과 혼란을 쌓아 이득 (사건·장비·동료, Upside the Head·Float Like a Butterfly·이점을 활용하다/Press the Advantage·Sonic Rifle·Cypher) · 이미 혼란한 적이면 → 기절로 바꾸거나 피해, 뽑기가 는다. 혼란한 적은 한 번 음모를 못 꾸민다
- 강인함을 미리 나눠 줌 (사건·지원, 공격 불능/Invulnerability·Shake it Off·Hidden Base·집결된 용기/Muster Courage·Defensive Formation) · 다음 피해를 통째로 막는 딱지를 준다 → 피해 크기와 상관없이 하나가 벗겨져서 큰 공격 앞에서 가치가 높다
- 꽉 찬 체력일 때와 바닥일 때 (장비·사건, Dauntless·Fighting Fit·Toughen Up·"Now I'm Mad"·Full-Body Charge·Righteous Purpose) · 다치지 않았으면 반격과 큰 피해를, 반 아래면 공격력이나 넘침을 → 체력 1 남은 인물은 능력치가 2 오르기도 한다
- 제 몸을 깎아 힘으로 (장비·사건, Blood Rage·Bloodgem·Clarity of Purpose·"Think Fast!"·War) · 피해를 받으면 → 뽑기, 만능 자원, 혼란을 얻는다. 회복과 엮어야 오래 간다
- 변신하는 순간의 덤 (사건·장비, Moxie·강압적 대화/Lay Down the Law·인내/Perseverance·기습/Surprise Attack·Ready to Rumble·Hidden Base) · 영웅과 평소 모습을 바꾼 직후에만 쓰고 → 매 라운드 오갈 이유를 준다
- 덱을 버려 막는 방어 (사건, Deflection·Shield Spell·Booster Boots) · 막은 피해만큼 덱 위를 버린다 → 덱이 바닥나면 조우 카드를 받으니 공짜가 아니다
- 덱에서 버려지면 오히려 이득 (동료·자원, White Fox·Digging Deep·Jackpot!) · 덱 맨 위에서 버려질 때 → 판에 나오거나 손에 들어오거나 덱에 돌아간다
- 버린 자원 그림에 거는 카드 (동료·장비·사건, Hulk·Legion·Adam Warlock·Captain Marvel·Sharpshooter·Feral) · 덱 위나 손을 버려 나온 자원 종류로 효과가 정해진다 → Hulk는 정신 자원이 나오면 스스로 떠난다
- 조우 덱의 그림에 거는 카드 (동료·사건·장비, Wiccan·Longshot·Pulse Grenade·Havok·Leading Blow·Misty Knight) · 조우 덱 위를 버려 나온 부스트 그림만큼 → 피해, 저지가 는다. 나쁜 카드를 미리 치우는 덤도 있다
- 부스트 카드를 무력하게 (사건·동료, 포박!/Foiled!·Defiance·선제공격/Preemptive Strike·Northstar·Wraith·Swordsman) · 악당이 공격할 때 뒤집는 덤 카드를 → 취소하거나 피해로 돌려준다. Swordsman은 부스트를 본 뒤 대신 막는다
- 안에 카드를 넣어 두는 카드 (지원·동료·장비, Resource Reserve·Contingency Planning·Avengers Compound·Plot Convenience·Jocasta·The Circe) · 손 밖에 카드 한 장을 맡겨 → 아무 때나 꺼내 쓴다. 손패 상한을 비껴간다
- 공격도 저지도 바로 되풀이 (장비·동료, Ready for a Fight·Speed·Grapnel Launcher·Command Team·준비 태세/Get Ready·Cell Phone) · 소진된 뒤에도 → 다시 준비되거나 소진 없이 한 번 더 한다
- 한 라운드 묵혀서 부르는 탈것 (지원, 퀸젯/Quinjet·Target Spotter·헬리캐리어/Helicarrier·The Pericles·순찰 경찰/Beat Cop) · 턴마다 표시가 쌓이거나 횟수가 정해져 있어 → 값 이하의 동료를 공짜로 내거나 위협을 모아 부하에게 피해로 준다
- 시작할 때 손에 들고 감 (장비, Innate Reflexes·Innate Inspiration·Cameo) · 첫 손을 뽑기 전에 손에 넣거나 → Cameo는 이 게임에 없는 영웅의 동료를 덱에 섞는 대신 2장을 버리고 사라진다
- 거미 무리 (동료·지원, Web of Life and Destiny·Spider-Man 2099·Scarlet Spider·Spider-Tingle·Across the Spider-Verse) · 거미 동료가 드나들 때마다 → 뽑기, 피해, 다시 부르기가 난다. 동료를 손으로 되돌려 나올 때 효과를 다시 쓴다
- 쉴드 무리의 건물 (지원·동료·사건, Field Agent·Government Liaison·Homeland Intervention·Sky-Destroyer·Dum Dum Dugan·Agent 13) · 같은 무리의 카드를 소진하거나 쓰면 → 위협 제거와 피해가 난다. 인물보다 시설을 많이 깐다
- 공중 특성을 요구하는 기술 (사건·장비, Dive Bomb·Agile Flight·Bombs Away·Height Advantage·Pitchback) · 날고 있을 때만 → 전체 피해, 위협 나눠 지우기, 피해 감소가 된다. 먼저 나는 수단을 얻어야 한다
- 무술가의 연속기 (사건·장비, Punch, Reverse Punch·Move in Shadow·Combo Move·Death by a Thousand Cuts·Stick) · 무술가면 1 싸고, 한 라운드 가는 자세는 카드를 쓸 때마다 → 1씩 때리거나 낫거나 위협을 지운다. 싼 카드를 여러 장 쓰게 된다
- 염력 특성 카드 (사건·장비, Telekinesis·Telepathy·Psychic Manipulation·Psychic Kicker·Psi-Flail Strike) · 염력자만 쓰며 → 악당의 음모가 위협을 더하는 대신 지우게 하거나 정신 자원 둘로 되풀이해 때린다
- 마법 특성 카드 (사건, Magic Attack·Zone of Silence·Summoning Spell·Shield Spell·영혼 명상/Spiritual Meditation) · 신비 특성만 쓰며 → 덱 위를 버린 장수만큼 효과가 난다
- 무기를 여러 자루 (장비·사건, Side Holster·Firepower·기막힌 휘두르기/Mean Swing·Bambino·Hand Cannon·Fusillade) · 무기는 둘까지만 들 수 있고 → 소진해 큰 피해로 바꾼다. Side Holster가 한 자루를 더 들게 한다
- 식탁 위의 놀이를 카드로 (장비·사건, Tic-Tac-Toe·Rock, Paper, Scissors·War·Blackout·Break Time·Mulligan·Git Gud) · 피해 토큰으로 삼목을 두거나 가위바위보로 카드를 얻고, 정말로 자리를 떠나 쉰 시간만큼 낫는다 → 직전 게임을 졌으면 싸지는 카드도 있다. 다른 놀이의 규칙을 안에 넣은 익살이다
- 판이 위험할수록 강한 카드 (사건·장비, Da Bomb·"I Got This"·Laser Swords·Bazooka·Barely a Scratch) · 위기, 가속, 증폭, 위험 그림이 판에 있을수록 → 피해와 방어가 는다. 곁 음모를 일부러 남겨 둔다
- 처음 쓴 카드면 돌아옴 (사건, Clobber·Impede) · 그 라운드의 첫 카드로 쓰면 → 손으로 돌아온다
- 버리는 단계 없이 쌓는 연타 (장비, Test the Defense·영웅의 전당/Hall of Heroes·Spider-Woman) · 공격 사건, 쓰러뜨린 부하, 저지 횟수가 모이면 → 한 번에 큰 피해나 3장 뽑기로 바뀐다
- 주 음모의 한계를 올림 (장비, 감시 하에/Under Surveillance·It Ain't Over...) · 주 음모에 붙어 → 지는 데 필요한 위협 수를 늘린다. 위협을 지우는 대신 여유를 산다
- 과거의 적과 다시 마주함 (사건, Face the Past) · 내 숙적을 불러내면 → 다시 준비되고 3장을 뽑지만 그 단계에는 악당을 못 친다
- 함께 움직이는 단짝 (동료·지원, Fantomex·E.V.A.·Cloak·Dagger·Multiple Man·Sidekick) · 한쪽이 다른 쪽을 덱에서 불러오거나 → 짝이 있을 때 다치지 않거나, 짝이 없으면 버려진다
- 죽을 때 무언가 남기는 동료 (동료·장비, Dogpool·Lady Deadpool·Clea·"Avenge Me!"·Regroup·Major Victory) · 쓰러지면 → 피해, 부하 제거, 덱으로 돌아가기, 뽑기, 다른 인물 준비가 난다

## 4. 편을 갈라 싸우는 팀전 카드

검색어: 팀전, 지도자, 대결, 떠넘기기

- 영웅끼리 편을 갈라 싸움 (팀전 카드, Captain Marvel·Provoked Response·Target Lock·Recruited by Cap·Double Agent) · 두 팀이 서로의 지도자를 상대하며 → 내 지도자를 움직여 상대 지도자를 치게 하고, 나에게 붙은 부하나 위협을 상대 쪽으로 떠넘긴다
- 지도자가 대신 맞아 줌 (팀전 카드, Provoked Response·No, You Move!·Make Me Angry) · 상대 지도자가 나를 치려 하면 → 내 지도자가 대신 받고, 피해를 줄이거나 되갚는다
- 지도자에게 연료를 넣는 자원 (팀전 카드, Suit Up·Raw Power·Secret Contact·Android Assistance·Legal Counsel) · 값으로 쓰면 → 우리 지도자에게 강인함, 에너지, 기술 표시를 주거나 몸을 바꾸거나 위협을 상대 쪽으로 옮긴다

## 5. 악당과 시나리오마다 이기고 지는 길이 다르다

검색어: 악당, 보스, 단계, 주 음모, 패배 조건, 다중 보스, 변신 보스

- 부하를 잃을수록 힘이 오르는 검투사 (악당, Unus, Gene Pool·Endless Ranks) · 동료가 쓰러질 때마다 유전자 웅덩이라는 지울 수 없는 음모에 위협이 쌓이고 → 3, 6, 9를 넘을 때마다 반격, 상태 이상 면역, 증폭이 더해진다. 동료로 막는 습관을 벌한다
- 넷이 번갈아 움직이고 하나씩은 안 죽음 (악당, War·Famine·Pestilence·Death, The Horsemen of Apocalypse) · 네 기사가 한 줄로 서고 표시가 옮겨 가며 차례로 행동한다 → 체력이 0이 되어도 다른 기사가 살아 있으면 쓰러지지 않고 능력만 멈춘다. 넷을 골고루 깎아야 한다. 장비는 되살리거나 때린 사람에게 능력을 되돌린다
- 쓰러지면 다시 차오르는 신 (악당, Apocalypse, The Age of Apocalypse·No Longer Worthy) · 쓰러질 때마다 장비를 버리고 체력을 모두 되찾으며 대신 주 음모의 위협이 준다. 음모가 다 차면 더 강한 단계로 바뀌고 마지막 단계에서 차면 진다 → 프렐레이트 부하를 쓰러뜨려야 풀리는 곁 음모를 차례로 지나 No Longer Worthy가 붙은 뒤에야 정말로 쓰러뜨릴 수 있다
- 세 몸을 바꾸는 파라오 (악당, Apocalypse, En Sabah Nur's Pyramid·Staggering Strength·Biomorphic Blast) · 생체, 거인, 기계 모습마다 넘침 공격, 반격, 면역을 갖고 바뀔 때마다 모두에게 작은 피해를 준다 → 카드가 정해진 모습이 아니면 그 모습으로 바꾸고 표시를 쌓는다. 4개가 모이면 새 초능력이 나온다
- 배경이 바뀌는 시간여행 (악당, Dark Beast, The Savage Land·Genosha·Blue Area of the Moon) · 단계마다 세 배경 중 하나가 나와 덱 버리기, 위협, 피해 가운데 다른 "특별"을 걸고 그 배경의 카드가 조우 덱에 섞인다 → 악당은 칠 때마다 지금 배경의 특별을 낸다
- 동료를 따로 보내는 임무 (캠페인 음모, Liberate the Seattle Core·Find Lost Mutants·Mission Team) · 본 싸움과 따로 동료들을 임무 구역에 보내 네 번 안에 위협을 다 지워야 한다 → 성공하면 카드나 장비를, 실패하면 위협이나 조우 카드를 받고 보낸 카드가 사라진다. 임무 구역의 감독 부하는 버린 카드의 자원 종류로 방해한다
- 때리면 준비해 둔 함정이 튀어나옴 (악당, Black Widow, 곡예/Attacrobatics·Night Vision Goggles·Stun Net) · 내 인물이 칠 때마다 주 음모의 위협이 1 줄지만 조우 덱 맨 위를 버려 그 카드의 준비 능력이 난다 → 피해 무효, 기절, 부하 등장이 튀어나온다. 자주 치는 덱이 스스로 함정을 밟는다
- 쓰러뜨리면 음모가 줄어드는 대장 (악당, Batroc, Alert Level·Rescued Captive) · 체력이 다하면 8로 돌아가며 주 음모에서 6이 준다 → 목표는 싸움이 아니라 잠입이다. 인물이 쓰러질 때마다 경보가 올라 한 번 울리고, 울린 뒤 다시 가득 차면 진다. 구한 포로는 마지막에 적의 공격을 받으며 한 명은 살아야 한다
- 감방을 열어 동료를 얻는 전투 (악당, M.O.D.O.K., Holding Cell·Adaptoid·Hostage Situation) · 감방 자물쇠를 자원으로 풀거나 악당의 체력을 바닥내면 갇힌 이가 내 동료로 나온다 → 감방이 남아 있으면 악당은 체력 10으로 되살아난다. 음모가 다 차면 지는 대신 모든 복제 로봇에 새 강화가 붙고, 강화가 바닥나면 진다
- 부하를 다 꺾어야 쓰러지는 우두머리 (악당, Citizen V, Thunderbolt Backup·Jolt·Down but Not Out) · 정예 부하를 사람 수만큼 이겨야 악당이 쓰러진다 → 가장 다친 부하는 라운드마다 뒷자리로 바뀌어 회복한다. 졸트는 때리는 대신 영웅을 세 번 소진해 설득할 수 있다
- 범인을 추리하는 싸움 (악당, Baron Zemo, The Accusation·Chief Medical Officer·Medical Records) · 카드를 모아 수단, 동기, 기회와 첩자를 맞히는 추리를 하고 고발한다 → 틀린 만큼 간부들에게 비밀이 쌓이고, 비밀이 넘친 간부는 악당 편으로 뒤집힌다. 셋이 넘어가면 진다. 게임 시작 때 비밀을 하나 늘리는 대신 다른 카드를 빌려 쓰는 유혹도 있다
- 기본으로 배우는 돌진 악당 (악당, Rhino, Charge·Armored Rhino Suit·Breakin' & Takin') · 단계가 오르면 곁 음모를 꺼내거나 모두를 기절시킨다 → 갑옷은 피해 5를 대신 받고, 돌진은 막아도 남은 피해가 넘어온다
- 공격마다 부스트가 하나 더 (악당, Klaw, The "Immortal" Klaw·Sonic Converter) · 칠 때 뒤집는 덤 카드가 하나 더 붙는다 → 막을 피해를 짐작하기 어렵다. 풀면 체력 10이 사라지는 곁 음모가 있어 저지가 곧 공격이 된다
- 내 덱이 적의 로봇이 됨 (악당, Ultron, Ultron Drones·Upgraded Drones·Android Efficiency) · 내 덱 맨 위 카드가 뒷면으로 깔려 드론 부하가 된다 → 마지막 단계에서는 드론이 있는 동안 울트론이 다치지 않는다. 덱이 빨리 줄고 쓰러뜨려야 카드가 돌아온다
- 갑옷 조각마다 음모가 빨라짐 (지도자, Iron Man, MK.5 헬멧/Mark V Helmet·스타크 타워/Stark Tower) · 기술 장비가 붙을수록 음모 수치가 오른다 → 기본 공격 뒤 정해진 자원을 내어 떼어 내야 한다
- 때릴수록 반격이 충전됨 (지도자, Captain Marvel, 에너지 방출/Energy Channel·포톤 블래스트/Photonic Blast) · 누가 칠 때마다 에너지가 쌓여 4개가 되면 → 마지막에 친 인물을 그 자리에서 되친다. 누가 네 번째를 칠지 순서를 짜야 한다
- 방패를 뺏고 뺏기는 싸움 (지도자, Captain America, Cap's Shield·방패 튕기기/Shield Toss) · 방패가 붙은 쪽이 반격을 얻고 관통이 듣지 않는다 → 영웅이 기본 공격으로 피해를 주면 방패를 빼앗아 온다. 지도자에게 돌아갈 때마다 강인함이 붙는다
- 영웅끼리 편 갈라 겨룸 (팀전 음모, Superhero Registration Act·Choosing Sides·Now It's Personal) · 두 팀이 서로 상대 지도자를 치고, 상대 팀이 내게 줄 조우 카드를 고르기도 한다 → 단계마다 매 턴 덱 버리기, 부하 수호, 동료 소진 등장처럼 다른 규칙이 걸린다. 미등록 표시가 붙은 영웅은 더 심하게 당한다
- 계략이 나올수록 다음 공격이 날카로움 (지도자, Spider-Woman, 능숙한 움직임/Finesse·베놈 블라스트/Venom Blast) · 계략 카드가 나올 때마다 기술 표시가 3개까지 쌓이고 공격할 때 모두 쓴다 → 쌓인 수만큼 피해가 늘고 원거리, 관통, 넘침이 차례로 붙는다
- 큰 피해를 받아 넘기는 사수 (악당, Bullseye, Adamantium-Laced Spine·Everything is a Weapon) · 부스트 카드마다 그림이 하나 더 붙어 빗나감이 없고 → 한 번에 피해 3까지만 받고 넘친 피해는 척추에 쌓여, 6이 되면 뒤집혀 그때부터 제대로 다친다. 동료나 평소 삶의 지원 카드를 게임에서 지워 버리겠다고 위협한다
- 충전을 빼앗아야 약해짐 (악당, Electro, Electric Charge·Chain Lightning) · 음모를 꾸밀 때마다 충전이 쌓이고 칠 때 하나를 써 부스트와 넘침을 얻는다 → 자원을 내어 충전을 빼면 공격이 약해진다. 에너지 자원을 손에 많이 쥔 사람에게 벌을 주는 카드도 있다
- 기절한 사람을 계속 때림 (악당, Hammerhead, Hardheaded·Energy Gatling Gun) · 피해를 주면 기절시키고 이미 기절했으면 더 아프다 → 쓰러지지 않은 대상을 한 번 더 치기도 한다
- 시민을 조종하는 자 (악당, Purple Man, Converted·Judge·"Fight.") · 조종당한 시민이 수호 부하로 막아서고 쓰러뜨리면 위협, 피해, 동료 손실이 난다 → 때리지 않고 기절이나 혼란으로 치우는 편이 낫다. 가장 비싼 동료를 빼앗고, 명령 카드는 내 손으로 나쁜 행동을 세 번 하게 만든다
- 두 인격을 오가는 악당 (악당, Typhoid Mary·Bloody Mary, Disturbed Psyche·Establish Trust) · 라운드가 끝날 때마다 다른 얼굴로 뒤집히고 카드의 덤도 얼굴마다 다르다 → 쓰러뜨리거나 신뢰 음모를 풀어 표시 셋을 모으면 이긴다. 신뢰를 얻으면 잠깐 싸우지 않는 얼굴이 나온다
- 훔친 그림을 서로 빼앗음 (시나리오, Art Museum Heist·Replica Shield·Art Thief) · 막지 않은 공격마다 내 작품이 악당에게 가고 작품이 많을수록 음모가 빨라진다 → 자원을 내거나 영웅을 소진해 되찾는다. 작품은 붙은 쪽에 강인함이나 혼란을 준다
- 차를 따라잡아야 때릴 수 있음 (시나리오, The Getaway·Out Front·Burning Rubber) · 악당이 앞서 있을 때는 피해가 악당 대신 주 음모의 위협을 깎는다 → 위협을 다 지우면 나란히 달려 때릴 수 있고, 라운드 끝에 위협이 남으면 다시 멀어지며 속도 표시가 쌓여 벌이 커진다
- 저마다 다른 가게를 지킴 (시나리오, Protection Racket·Battle in the Bodega·Bull in a China Shop·Change of Venue) · 사람마다 자기 앞에 주 음모가 하나씩 있고 규칙이 다르다 → 넘친 피해가 위협이 되는 가게, 장비를 놓을 때마다 위협이 느는 가게 등이다. 하나라도 다 차거나 한 명이라도 쓰러지면 모두 진다
- 탈옥수를 되잡는 감옥 (시나리오, The Raft Breakout·Master Key·Imprisoned) · 악당이 음모를 꾸밀 때 부스트로 나온 부하가 죄수로 풀려나 붙는다 → 부하를 쓰러뜨릴수록 위협이 준다. 갇히면 아무 행동도 못 해 자원이나 동료로 풀려나야 한다
- 기자들을 지키는 신문사 (시나리오, Stop the Presses!·Daily Bugle·Ben Urich) · 막지 않은 공격을 맞으면 위협을 늘리거나 기자의 기력을 깎는다 → 기자는 조우 덱을 보거나 부스트를 바꿔 주는데 하나라도 떠나면 진다. 쓰는 것과 지키는 것이 같은 표시다
- 여론을 얻어야 때릴 수 있는 거물 (악당, Kingpin, Public Support·The King's Gambit) · 처음에는 피해를 줄 수 없고 부하를 쓰러뜨려 지지를 모아야 한다 → 지지가 차면 정체가 드러나 싸움이 시작되고, 모인 지지는 부스트를 막는 데 쓴다. 각자의 숙적이 처음부터 나온다
- 방전되면 쏘는 전함 (악당, Drang, Badoon Ship·Badoon Engineer) · 여러 일이 일어날 때마다 전함이 충전되고 4가 되면 모두에게 피해를 쏜다 → 첫 사람이 우주선을 소진해 위협을 지우는 특별 행동을 갖는다
- 버린 카드를 모두 수집함 (악당, Collector, Infiltrate the Museum·Inconspicuous Box·Biogram Image) · 판에서 버려질 카드가 버린 더미 대신 수집품이 된다 → 수집품이 사람당 5장이 되면 진다. 장비와 동료를 버리는 능력이 모두 독이 되고, 라운드마다 영웅을 소진하거나 자원을 내어 하나씩 빼낸다
- 쓰러뜨려도 끝나지 않는 탈출극 (악당, Collector, The Missing Milano·Library Labyrinth·Museum Ship) · 악당은 쓰러지면 위협을 지워 주고 뒤집혔다가 라운드 끝에 온전히 돌아온다 → 스스로 조우 카드를 받고 위협 5를 지우는 지름길을 쓰며 셋째 음모까지 빠져나가야 이긴다
- 기술을 쌓아 두고 한꺼번에 터뜨림 (악당, Nebula, Wide Stance·Unyielding Persistence·Nebula's Ship) · 움직일 때마다 붙은 기술 장비의 특별을 모두 내고 버린다 → 쌓이기 전에 끊어야 한다. 배의 회피 표시가 음모의 속도를 정하며 우주선과 자원으로 줄인다
- 들고 있으면 노려지는 보석 (악당, Ronan the Accuser, Power Stone·Superior Tactics) · 힘의 돌을 든 사람은 악당의 부스트를 더 맞고, 악당이 들면 위협을 못 지운다 → 한 번에 피해 3을 주면 빼앗는다. 누가 들지 정하는 일이 싸움이 된다
- 명성이 다하면 변하는 사업가 (악당, Norman Osborn·Green Goblin, Criminal Enterprise·State of Madness) · 사업가일 때는 피해가 악명 표시를 깎고 공격은 표시를 늘린다 → 다 깎으면 괴물이 되어 진짜로 때릴 수 있지만, 음모를 꾸밀 때마다 광기가 줄어 다시 사업가로 돌아간다. 때릴 수 있는 시간이 정해져 있다
- 부하 무리가 음모를 키움 (악당, Green Goblin, Mutagen Cloud·Goblin Knight·Wicked Ambitions) · 고블린이 많을수록 음모가 빨라지고 카드를 버릴 때마다 고블린이 튀어나온다
- 상대가 덱에 새 묶음을 섞어 넣음 (악당, The Hood, Making Connections·Field Recruitment·Promised Prosperity) · 일곱 묶음을 옆에 두고 단계마다 하나씩 조우 덱에 섞는다 → 특별 능력은 덱 위를 버려 악당 자신의 카드가 아니면 내게 준다. 갈수록 어디서 무엇이 나올지 모른다
- 관객의 점수를 다투는 격투 (악당, MaGog, The Champion·The Challengers·Break a Leg) · 두 점수판 가운데 도전자 쪽을 먼저 채워야 이기고 챔피언 쪽이 차면 진다 → 쓰러뜨리면 내 점수가 크게 오르고 악당은 체력을 채워 돌아온다. 음모가 다 차도 지지 않고 상대 점수가 된다. 피해를 줄이는 대신 상대 점수를 올려 주는 선택도 있다
- 채널을 돌려 찾아내는 숨바꼭질 (악당, Spiral, The Search for Spiral·Cornered!·Erratic Teleportation) · 숨어 있는 동안은 피해도 위협 제거도 안 된다 → 수색 음모를 풀 때마다 방송 덱을 한 장 넘겨 배경이 바뀌고, 궁지 카드가 나와야 싸울 수 있다. 싸우는 동안 순간이동 표시가 차면 다시 달아난다
- 인물 위에 쌓이는 위협 (악당, Mojo, Wheel of Genres·Curtain Call·Top Billing) · 내 턴이 끝날 때마다 영웅 몸에 위협이 얹히고 그 인물이 모습을 바꾸거나 떠나면 주 음모로 옮겨 간다 → 조우 덱이 한 바퀴 돌 때마다 새 장르 묶음이 섞이며, 묶음이 다 떨어지면 진다
- 주문이 완성되기 전에 막아야 함 (악당, Ebony Maw, Fireball·Pacification·Abjuration) · 주문 카드가 내 앞에 놓여 악당이 움직일 때마다 주문 표시가 줄고 → 0이 되면 피해 4나 기절이 터진다. 몇 턴 뒤 무엇이 올지 뻔히 보인다
- 두 악당과 두 음모, 하나의 탑 (악당, Proxima Midnight·Corvus Glaive, 어벤져스 타워/Avengers Tower·Focused Defense) · 매 턴 활동하는 악당이 번갈아 바뀌고 둘을 함께 쓰러뜨려야 한다 → 음모가 다 차면 지는 대신 탑이 상하거나 조우 카드를 받고, 탑이 두 번 무너지면 진다
- 보석이 돌아가며 힘을 냄 (악당, Thanos, Infinity Gauntlet·Mind Stone·Soul Stone·Balance the Scales) · 악당이 움직일 때마다 보석이 나오거나 나온 보석의 특별이 난다 → 혼란, 기절, 카드 버리기, 회복, 부하, 덱 버리기로 보석마다 다르다. 둘째 단계에서는 모두 덱의 절반을 게임에서 잃는다
- 갇힌 신을 풀어야 이김 (악당, Hela, Odin's Torment·Gnipahellir·Garm) · 오딘이 묶여 있는 동안에는 쓰러뜨려도 부상만 입고 음모를 풀면 회복한다 → 문지기를 쓰러뜨려야 풀 수 있는 음모 셋을 차례로 지나야 하는데, 풀 때마다 헬라가 강해진다
- 여러 얼굴 중 하나로 바뀌는 사기꾼 (악당, Loki, War in Asgard·The Trickster·Master of Illusions) · 능력이 다른 로키 여럿 중 하나가 무작위로 나오고 카드 효과로 다른 로키와 바뀐다 → 거의 쓰러뜨린 상대가 다른 로키로 바뀔 수 있다. 정해진 수를 쓰러뜨리면 이긴다. 환영 장비는 조우 덱 위가 계략이면 피해를 없앤다
- 다친 의원을 살려야 하는 추격 (악당, Sabretooth, Find the Senator·Robert Kelly·Feral Rage) · 의원이 쓰러지면 진다 → 찾기 전에는 매 라운드 다치고, 찾은 뒤에는 막지 않은 공격이 의원에게 간다. 악당은 움직일 때마다 조우 덱의 그림 수만큼 낫는다
- 잡혀간 돌연변이를 구하는 거리 (악당, Sentinel, Operation Zero Tolerance·Mutants at the Mall·Mutant Detected) · 주 음모에 위협이 쌓일 때마다 내 덱 위 카드가 수용소 음모 밑에 갇힌다 → 잡힌 동료를 구하면 내 편으로 싸운다
- 로봇이 끝없이 나오는 공장 (악당, Master Mold, The Sentinel Factory·Unit Upgrade·Insert Virus Program) · 음모를 꾸밀 때 부스트 대신 센티넬 부하를 하나 꺼낸다 → 모두가 수호를 얻어 악당을 못 치게 막는다. 매그니토가 이때는 동료로 함께 싸운다
- 정해진 순서 없이 바뀌는 습격자들 (악당, Avalanche·Blob·Pyro·Toad, Save the School·The Atrium) · 네 악당을 섞어 한 명씩 나오고 쓰러뜨리면 다음이 온다 → 새 악당과 같은 이름의 부하가 이미 나와 있으면 그 부하는 치워지고 악당이 그 사람에게 곧장 덤빈다. 학교의 방을 셋 잃으면 진다
- 체력을 음모로 잠가 둔 악당 (악당, Magneto, Boarding Party·Sabotage Master Mold·Orbital Decay) · 곁 음모를 풀 때까지 받을 수 있는 피해가 일정 수에서 멈춘다 → 때리기와 음모 풀기를 번갈아 해야 한다. 칠 때마다 자석 표시가 쌓여 3개가 되면 자석 카드가 새로 나온다
- 문을 두드리는 학살자들 (악당, Arclight·Blockbuster·Chimera·Greycrow·Harpoon·Riptide·Vertigo, Knock, Knock·Mutant Massacre·Hide!) · 칠 때마다 "이걸 겪거나 더 세게 맞거나"를 고르게 한다 → 셋을 몰아내면 이기지만, 세 라운드가 지나면 몰록 피난민이 나와 대신 맞고 모두 쓰러지면 진다. 몰아낸 수만큼 남은 악당이 강해진다
- 인질을 안고 달아나는 악당 (시나리오, On the Run·Gotta Get Away·Hope's Captor) · 부하가 나에게 붙어 있으면 악당은 싸우지 않고 음모만 꾸민다 → 한 번 쓰러뜨리면 체력을 다시 채워 둘째 단계로 가고 그때 쓰러뜨려야 끝난다
- 멈추지 않는 돌진 (악당, Juggernaut, Juggernaut's Helmet·Head of Steam·Flatten) · 추진 표시마다 공격력이 오르고 주 음모가 다 차면 지는 대신 모두를 한 번씩 친다 → 같은 자원 셋을 내면 투구가 벗겨져 표시가 사라지고 정신 자원 카드에 더 다친다. 음모를 꾸미면 다시 투구를 쓴다
- 초능력을 하나씩 얻는 악당 (악당, Mister Sinister, Flight·Super Strength·Telepathy) · 단계마다 비행, 괴력, 염력이 무작위 순서로 붙고 그 능력의 카드 묶음이 조우 덱에 섞인다 → 가진 능력에 따라 같은 카드가 더 아프다. 마지막에는 지켜야 할 아이를 노린다
- 손에 같은 종류를 쥐면 위험 (악당, Stryfe, Uncontrollable Power·Psychic Override·Zero) · 손에 가장 많은 카드 종류의 장수만큼 공격력과 위협이 오른다 → 손을 여러 종류로 섞어 쥐게 된다. 함께 온 아이를 풀어 주고 폭탄 음모까지 풀어야 쓰러진다
- 쌓인 모래만큼 덱이 흘러감 (악당, Sandman, City Streets·Sand Clone) · 피해를 입을 때마다 모래가 늘고 모래 수만큼 조우 덱이 버려진다 → 덱이 한 바퀴 돌 때마다 위협이 빨라진다. 인물을 소진해 공격력만큼 모래를 치운다
- 때린 만큼 복수를 받음 (악당, Venom, Bell Tower·Guard the Bell Tower) · 피해를 줄 때마다 뒷면 부스트가 내게 쌓이고 악당이 칠 때 모두 뒤집힌다 → 피해 대신 종을 울려 두면 종이 울리는 동안 악당이 더 다치고 내가 덜 다친다
- 조우 카드가 내 덱에 섞임 (악당, Mysterio, Edge of Reality·Déjà Vu·Shifting Apparition) · 환상 카드가 내 버린 더미, 덱 밑, 덱 위로 들어온다 → 뽑는 순간 뒷면 조우 카드로 받고 다시 뽑는다. 단계가 오를수록 빨리 돌아온다
- 여섯 악당 중 몇 명과 탈출 (악당, Doctor Octopus·Kraven the Hunter·Vulture·Hobgoblin·Scorpion·Electro, Sinister Synchronization·Light at the End·Surprise!) · 사람 수보다 하나 많은 악당이 나와 차례대로 움직이고, 없으면 숨어 있던 이가 습격한다 → 이기는 길은 쓰러뜨리기가 아니라 많은 위협이 걸린 탈출 음모를 두 번 푸는 것이다. 악당을 쓰러뜨리면 그 위협이 준다
- 세 곳을 날아다니는 악당 (악당, Venom Goblin, Skies Over New York·Lower Manhattan·Midtown Manhattan) · 주 음모가 셋이고 활공 표시가 있는 곳만 악당의 영향을 받는다 → 움직일 때마다 위협이 가장 적은 곳으로 옮겨 그 지역의 특별을 낸다. 두 지역이 넘어가면 진다
- 시간이 갈라져 따로 싸움 (악당, Kang (The Conqueror)·Kang (Immortus)·Kang (Iron Lad)·Kang (Rama-Tut)·Kang (Scarlet Centurion), The Master of Time·Kang's Dominion·Time-Travel Hijinks) · 첫 싸움 뒤 사람마다 다른 시대로 흩어져 저마다 다른 캉을 상대한다 → 이긴 사람은 다른 사람의 자리로 가서 돕고, 다시 모여 마지막 캉과 싸운다. 의무 카드가 많을수록 강해진다
- 실험 무기가 하나씩 풀림 (악당, Crossbones, Experimental Weapons·Laser Rifle·Crossbones' Machine Gun) · 단계가 넘어갈 때마다 무기 덱에서 하나를 붙이고 무기가 있으면 관통한다 → 정해진 자원 둘로 떼어 낸다. 기관총은 조우 덱의 그림 수만큼 피해를 준다
- 주변 재질로 몸이 바뀜 (악당, Absorbing Man, Snowy Hillside·Rocky Outcrop·Super Absorbing Power) · 놓여 있는 환경의 특성을 얻어 카드마다 얼음, 돌, 쇠, 나무일 때 덤이 붙는다 → 시간 표시가 쌓여 5가 넘으면 환경의 벌도 커진다
- 영웅이 되는 순간을 노림 (악당, Taskmaster, Hunting Down Heroes·Captured by Hydra·Photographic Reflexes) · 영웅으로 바뀔 때마다 조우 덱 그림 수만큼 다치고 매 라운드 영웅은 피해나 위협을 고른다 → 잡힌 동료를 구하면 내 손에 들어온다. 변신이 잦은 덱을 괴롭힌다
- 부하에게 개조를 덧붙임 (악당, Zola, Ultimate Bio-Servant·Hydra Prison·Zola's Mutate) · 실험 표시가 3개가 될 때마다 새 부하가 나오고 기술 장비가 부하에게 붙는다 → 붙은 장비 수가 곧 공격력이다. 전용 동료가 감옥에 갇힌 채 시작한다
- 곁 음모가 매 턴 하나씩 (악당, Red Skull, The Red House·The Sleeper Awakened·Prison Camps) · 곁 음모만 따로 쌓은 덱에서 라운드마다 하나가 나오고, 놓인 수만큼 공격력이 오른다 → 붉은 집이 있으면 다치지 않는다. 풀면 상을 주는 음모도 섞여 있다
- 홀릴수록 내 손으로 돕게 됨 (악당, Enchantress, Hypnotic Gaze·Trance of Greed·Alluring Call) · 매혹 표시 5개가 되면 홀린 상태로 뒤집혀 능력 하나가 붙는다 → 억지로 쓰는 능력은 악당을 돕지만 나도 뽑거나 때린다. 홀린 사람은 "둘 중 하나"를 "둘 다" 겪는다. 유혹 카드는 할인과 뽑기를 주며 표시를 늘린다
- 여러 탁자가 한 악당을 상대 (시나리오, Worlds Collide·Loki, God of Lies·Fading Figment·Unified Front) · 모둠마다 자기 탁자의 로키 분신과 싸우고 하나뿐인 본체의 체력을 함께 깎는다 → 분신을 깨면 다른 모둠에게 협력 표시를 보내 피해 4, 피해 방지, 자원으로 쓰게 한다. 쓰러진 영웅은 체력 1로 살아나는 대신 공동 위협이 1 는다
- 네 악당이 저마다 음모를 가짐 (악당, Wrecker·Thunderball·Piledriver·Bulldozer, Breakout·Day of Reckoning·Clear the Road) · 악당마다 자기 조우 덱과 곁 음모가 있고 위협이 가장 많은 쪽으로 차례가 옮겨 간다 → 10이 차면 전체 피해, 기절, 덱 10장 버리기, 비싼 카드 버리기가 터지고 3만 남는다. 누구를 먼저 없앨지 정해야 한다
- 몸을 바꾸는 지도자 (지도자, Vision, Dense·Intangible·Density Control) · 라운드마다 단단한 몸과 옅은 몸을 오가고 카드의 덤도 몸에 따라 다르다 → 옅을 때는 피해가 1 줄고, 단단할 때는 맞는 피해를 막고 기절시키는 장비가 있다
- 영웅이 되는 순간 때리는 지도자 (지도자, She-Hulk, 초인적인 힘/Superhuman Strength·법 집행/Legal Practice) · 평소 모습에서 영웅으로 바뀌면 1을 맞는다 → 법정 음모는 영웅이나 동료로는 못 풀고 모습을 바꾼 뒤 평소 모습을 소진해야 풀린다

## 6. 악당에게 섞어 넣는 작은 조우 묶음

검색어: 모듈, 조우, 부하, 곁 음모, 환경, 함정, 난이도

- 쓰러뜨릴 때 갈림길이 생기는 부하 떼 (모듈, Infinites·Gene Pool) · 위협 문턱을 넘을 때마다 졸병에게 → 곧장 공격, 카드 더 뒤집기, 체력 +3이 차례로 붙는다
- 풀어도 벌이 오는 곁 음모 (모듈, Dystopian Nightmare·Hounds·Targeted for Extermination) · 곁 음모를 다 풀면 → 푼 사람이 혼란에 빠지거나 사냥개를 받는다. 누가 마지막 하나를 지울지 고르게 된다
- 과거가 쫓아오는 시계 (표준 세트, Pursued by the Past·Dark Designs·Nowhere is Safe) · 추적 표시가 사람 수보다 3 많아지면 → 숙적이 나타나거나 이미 나왔으면 움직인다. 우연히 나오던 숙적이 다가오는 시계가 된다
- 서로의 능력을 나눠 쓰는 부하들 (모듈, The Dark Riders·Imperial Guardsman·Gauntlet·Barrage·지구의 위대한 영웅들/Earth's Mightiest Heroes) · 같은 무리끼리 팀워크라는 단어를 달고 나온다(그 규칙의 정확한 뜻은 카드 글에 없다) → 저마다 장비 버리기, 전체 피해, 위협, 기절을 걸고, 서로의 특성 단어를 나눠 갖게 하는 음모도 있다
- 늘 깔린 의식이 넘치면 터짐 (모듈, Clan Akkaba·Ancient Ritual) · 지울 수 없게 고정된 곁 음모에 위협이 10 쌓이면 → 5를 지우고 모두가 조우 카드를 받는다. 부하를 쓰러뜨려도 위협이 는다
- 내 덱 위가 적의 무기가 됨 (모듈, Celestial Tech·Velociraptor) · 악당이 움직일 때 내 덱 맨 위 자원 종류에 따라 → 회복, 혼란, 강인함, 기절이 정해진다. 기절이나 혼란이 걸리면 장비가 떨어져 나간다
- 동료를 납치해 묶음 (모듈, A.I.M. Abduction·Abduct Superhumans·Hostage Situation) · 판을 떠나는 동료가 음모 밑에 갇히고 위협이 그 값만큼 는다 → 음모를 풀면 모두 돌려받는다
- 기절이나 혼란이 걸리면 사라지는 부하 (모듈, A.I.M. Scientist·Embassy Guard·S.H.I.E.L.D. Agent) · 취약한 부하는 상태 이상 하나에 바로 버려진다 → 다른 부하와 함께 있으면 때릴 수 없는 과학자처럼 다루는 법이 정해져 있다
- 돈을 받으면 물러나는 용병 (모듈, Batroc's Brigade·Soldiers of Fortune) · 자원 3을 내면 → 용병 부하나 효과를 없던 일로 한다
- 주인공이 저마다 있는 정예 묶음 (모듈, Gravitational Pull·Hard Sound·Power of the Atom·Supersonic·Extreme Risk·Pale Little Spider) · 묶음마다 정예 부하 하나와 그 부하를 찾아 움직이게 하는 계략이 짝이다 → 움직일 때마다 강인함, 추가 부스트, 전체 피해, 공중이 아니면 못 막기, 조이스틱의 "더 세게 맞고 한 장 뽑기" 같은 버릇이 다르다
- 받은 피해가 음모에 쌓여 폭발 (모듈, Runaway Nuclear Reaction·Bomb Scare·Explosion) · 부하가 맞은 만큼 위협이 쌓여 10이 되면 모두에게 피해 10을 주고 사라지거나 → 폭탄에 쌓인 위협만큼 피해가 난다. 때리기와 해체를 함께 해야 한다
- 피해를 막아 주는 곁 음모 (모듈, Sonic Bubble·Ruler of Atlantis·Criminal Underworld·Legions of Hydra) · 음모가 있는 동안 적이 피해를 받지 않거나 피해가 음모의 위협을 대신 깎는다 → 먼저 음모를 풀어야 한다
- 부하를 옆 사람에게 넘김 (모듈, Rumbling Thunder·Parcours du Combattant·Whirlwind) · 붙어 있던 부하가 모두 다음 사람에게 옮겨 가거나 한 번의 공격이 모두에게 간다 → 혼자 떠맡던 역할이 흔들린다
- 부하가 악당의 부스트가 됨 (모듈, Dangerous Recruits·Goliath·Secret Avengers) · 쓰러진 부하가 → 상대 지도자의 뒷면 부스트 카드로 쌓인다. 부하를 치울수록 다음 공격이 세다
- 미등록 표시와 추격 (모듈, Cape-Killer·Unregistered Super·Bounty Hunting·Paladin) · 영웅에게 표시가 붙으면 → 부하가 더 세게 치고, 버릴 카드가 무작위로 바뀐다. 전용 카드를 버려야 벗는다
- 가짜 몸으로 한 번 피함 (모듈, Life Model Decoy·Maria Hill) · 상대가 부하나 지도자에게 붙이면 → 다음 공격 피해를 통째로 막고 버려진다
- 온 동네가 끌려 나옴 (공통 카드, Shadow of the Past·Gang-Up·Masterplan·Under Fire) · 표준 조우 카드는 악당의 추가 공격이나 음모, 장비 버리기, 숙적 등장을 낸다 → 영웅 모습이면 공격, 평소 모습이면 음모처럼 지금 모습에 따라 갈리는 것이 많다
- 갇히면 풀 때 함정이 또 있음 (모듈, Arcade·Welcome to Murderworld·Hall of Mirrors) · 함정 음모가 있는 동안 아케이드는 다치지 않고 → 다 풀면 푼 사람이 피해, 기절, 혼란을 입는다
- 두 사람이 한 사람 (모듈, Mister Hyde·Calvin Zabo·Self-Experimentation) · 박사를 쓰러뜨리면 괴물이 나오고, 둘이 함께 있으면 하나로 합쳐져 세진다
- 서로 짝을 부르는 두 사람 (모듈, Cloak·Dagger·Brothers Grimm) · 한쪽이 판에 있으면 부스트로 나온 다른 쪽도 등장한다 → 회복과 위협 옮기기를 나누어 맡는다
- 에너지 자원이 많을수록 세지는 괴물 (모듈, Zzzax·Feedback Loop·Air Static·Haywire) · 내 손과 판의 에너지 그림 수가 부하의 공격력과 체력이 된다 → 손의 자원을 모두 에너지로 바꿔 버리는 카드까지 있다. 손을 가볍게 하게 만든다
- 장르마다 규칙이 바뀌는 방송 (모듈, Dial M for Mojo·A Game of Mojo's·The Mojo Files·Mojo Runner·Mojo in the Middle·Wild Wild Mojo) · 범죄는 자원 종류를 맞춰 음모를 풀고, 환상은 약점 자원이 있는 괴물을 쓰러뜨리면 상을 주고, 공포는 부하가 곧장 공격하고, 공상과학은 모두 강인함을 얻고, 시트콤은 의무를 치울 때 뽑고, 서부는 모든 피해가 1 는다
- 규칙을 찾아보면 벌 (모듈, Watch Me Play) · 규칙을 찾아볼 때마다 혼란에 빠진다 → 식탁에서의 행동을 벌하는 익살이다
- 한 음모씩만 손댈 수 있는 수사 (모듈, Crime Scene Investigation·Law & Order·Dragnet) · 저마다 다른 음모의 위협 제거를 막거나, 공격력을 깎거나, 악당을 다치지 않게 한다 → 정해진 자원을 원하는 만큼 내면 빨리 풀린다
- 체력을 되찾는 흡혈귀와 늑대 (모듈, Vampire·Werewolf Pack·The Kraken) · 관통에 두 배로 다치지만 피해를 주면 낫거나, 내 동료를 삼켜 목숨으로 쓴다 → 쓰러뜨리면 모두 낫는 괴물도 있다
- 칠 때마다 되받아치는 악당단 (모듈, Shocker·Speed Demon·Mandrill·Griffin) · 때린 인물을 기절시키거나, 맞기 전에 먼저 치거나, 혼란한 인물이 많을수록 세게 반격한다
- 약한 사람부터 노림 (모듈, Out for Blood·Crossfire·Caught in the Crossfire) · 남은 체력이 가장 적은 인물을 치고 → 쓰러지면 다음 약한 인물로 되풀이한다
- 판 전체의 무대 (모듈, Back-Alley Enclave·Secret Lair·Sewer Tunnels·Warehouse District) · 한 번에 하나만 놓이는 장소가 적과 아군 모두에게 공격력, 반격, 상태 이상 저항을 준다
- 재난 현장의 시민 (모듈, Towering Inferno·Sinking Ferry·Bystanders in Peril) · 자원을 내거나 인물을 소진해 시민을 구한다 → 신비 인물이나 강인한 인물처럼 상황에 맞는 이가 하면 두 배다
- 차를 탄 적과 나 (모듈, Sports Car·Traffic Jam·Carjacking) · 차가 피해 4를 대신 받는다 → 같은 종류 자원 셋을 내면 빼앗아 내가 탄다. 교통 체증이 있으면 차 탄 인물의 음모와 저지가 그쪽으로 간다
- 함께 불어나는 운동복 패거리 (모듈, Tracksuit Mafia·Tracksuit Bro·Ivan Banionis) · 쓰러뜨린 졸개가 음모 밑에 모였다가 → 새 졸개가 나올 때 함께 돌아온다
- 내 덱에 섞인 변신술사 (모듈, Infiltration·Misled·Shapeshifter Surprise·Mystique) · 조우 카드가 내 덱에 섞여 들어가 → 뽑는 순간 동료를 잃거나 미스틱이 움직인다. 미스틱은 악당의 수치를 베끼고 악당을 못 치게 한다
- 동료를 적으로 뒤집음 (모듈, Converted·Fallen Warrior·'Pool-ized·Baron Zemo) · 동료가 글 없는 부하가 되어 나에게 붙는다 → 저지력이 음모 수치가 된다. 쓰러뜨려야 버린 더미로 돌아온다
- 부탁하면 편을 바꾸는 부하 (모듈, Black Cat·Longshot) · 정신 자원을 네 번 내면 내 동료가 되거나 → 조우 덱에서 나오자마자 내 편으로 들어온다
- 이기면 상을 주는 유물 (모듈, Philosopher's Stone·Crystal Ball·Magical Teapot·The Poison) · 음모로 나온 유물을 풀면 뽑기, 할인, 다시 준비를 얻고 → 독이나 순종의 물약은 정해진 자원을 낼 때까지 매 턴 아프다
- 우주선을 써서 막는 사고 (모듈, Hull Breach·Blind Side·Power Siphon·Rogue Vessel) · 도움 없이 혼자 고르게 한다 → 우주선을 소진하거나 자원 둘을 내거나 첫 사람이 대가를 받는다
- 손의 카드를 게임에서 빼앗는 해적 (모듈, Pirate Commander·Pirate Lackey) · 피해를 주면 손의 카드 1장을 무작위로 게임에서 뺀다
- 풀 때 갈림길인 도전 음모 (캠페인 음모, Badoon Blitz·Gallery of Splendor·Kree Supremacy) · 승리 칸에 남는 선택 과제로 → 풀면 다음 시나리오에 이득이 되지만 푸는 순간 모두 작은 벌을 받기도 한다
- 한 단계에 3까지만 다치는 로봇 (모듈, Nimrod·Bastion·Nano-Sentinel Tech) · 한 단계에 받는 피해가 3에서 멈춰 여러 사람이 나누어 여러 턴 쳐야 한다 → 숙적에게 붙어 센티넬로 바꾸는 장비도 있다
- 쓰러질 때 저주를 남기는 신도들 (모듈, Acolytes·Zeal for the Cause) · 쓰러뜨린 사람이 혼란, 기절에 걸리거나 악당이 강인함과 회복을 얻는다 → 누가 어느 때에 쓰러뜨릴지 고르게 한다
- 옆 사람에게 돌아가는 부하 (모듈, The Crazy Gang·Jester·Executioner) · 음모를 꾸민 부하가 조우 카드가 되어 다음 사람에게 넘어간다 → 나올 때 효과가 되풀이된다
- 나무 졸개 뒤에 숨은 주인 (모듈, Black Tom Cassidy·Creeping Willow) · 버들이 있는 동안 피해를 받지 않고 → 버들은 곧장 공격하고 기절시킨다
- 손패를 흔드는 해방 전선 (모듈, Tempo·Extreme Measures·Dragoness·Forearm·Reaper) · 손의 특정 자원 수만큼 세지거나, 카드를 놓을 때마다 값만큼 피해를 주거나, 비싼 장비를 손으로 되돌린다
- 한 번은 못 때리는 개조 용병 (모듈, Reavers·Cybernetic Enhancements) · 강화가 붙은 부하는 자기가 한 번 칠 때까지 다치지 않고 → 패거리 수만큼 위협과 피해를 준다
- 서로 규칙을 나눠 갖는 포식자들 (모듈, Bora·Brix·Daemos·Jennix·Karn·Morlun·Solus·Verna) · 한 명마다 모두에게 순찰, 면역, 수호, 관통, 반격 하나씩을 준다 → 여럿이 모일수록 곱으로 어려워지며 거미 인물이 있으면 나올 때 더 아프다
- 적마다 재앙 그림이 하나씩 달림 (모듈, Teamwork Makes the Dream Work·Coordinated Effort·Hidden in Shadow) · 적마다 가속이나 위험 그림을 하나씩 달아 → 적의 수가 곧 매 라운드의 벌이 된다
- 벗으려면 다른 값을 치르는 기술 (모듈, Osborn Tech·Arm Cannon·Kinetic Armor·Spiked Gauntlet) · 붙은 장비를 떼려면 비싼 장비 버리기, 피해, 악당의 공격 맞기처럼 → 저마다 다른 벌을 스스로 골라야 한다
- 내 의무가 다시 돌아옴 (모듈, Loose Ends·Volunteer Work·Friends and Family·"Threat or Menace?") · 치운 의무를 다시 꺼내거나 평소 모습으로만 풀리는 음모를 놓는다 → 영웅으로만 버티지 못하게 한다
- 복제한 나와 싸움 (모듈, Evil Doppelgänger·Weakness from Within·Induced Panic) · 손의 전용 카드 수만큼 분신이 세지거나 → 손 장수만큼 위협이 는다. 손을 아끼면 불리하다
- 매 라운드 자라는 거인 (모듈, Atlas·Grow Invulnerable) · 성장 표시마다 체력이 2씩 늘고 → 10개가 되었을 때 음모가 있으면 그대로 진다
- 강인한 적을 더 세게 (모듈, Armadillo·Armored Assault·Tough and Tumble) · 강인함을 여러 겹 쌓고 → 강인한 적의 공격력이 3 오르거나 막을 수 없게 된다
- 얼음에 갇히면 얼음부터 깸 (모듈, Encased in Ice·Blizzard) · 얼음이 붙은 인물은 그 얼음 말고는 칠 수 없고 → 누구든 대신 깨 줄 수 있지만 넘친 피해는 안에 있는 사람이 받는다
- 나를 겨누는 시선이 따라다님 (모듈, Targeted for Elimination·Sentinel Mark V·Blood Debt) · 표적이 붙으면 평소 모습으로 못 돌아가거나 부하가 바로 친다 → 몸을 소진하거나 덱 8장을 버려야 벗는다
- 바깥에서 온 적의 총집합 (모듈, Anachronauts·Chitauri Soldier·Time Portal) · 부스트를 연달아 부르는 부하들이고 → 시간 문은 풀어도 버려지지 않고 조우 덱에 돌아간다
- 적과의 인연을 조우 덱이 불러옴 (모듈, Old Grudge·Analysis Paralysis·Personal Nightmare) · 다른 카드 효과가 숙적 부하와 숙적 음모를 찾아 꺼낸다 → 영웅마다 다른 어려움이 된다
- 장비 때문에 빗나가지 않는 폭격 (모듈, Goblin Gear·Advanced Glider·Smoke Bombs) · 두 번 쓰는 폭탄이 칠 때마다 장비 소진, 피해, 사건 버리기를 하고 → 활공기는 악당이 한 번 더 움직이게 한다
- 이길수록 벌이 커지는 과학자들 (모듈, Scientist Supreme·Diplomatic Immunity·Diplomatic Sanctions) · 상태 이상 하나로 쉽게 치울 수 있지만 승리 칸에 쌓인다 → 쌓인 부하 수만큼 음모가 빨라지고 손을 더 버린다
- 내 덱을 버리게 하고 종류를 셈 (모듈, Atlanteans·Atlantis Attacks·Jester·Jack O'Lantern) · 덱 위 3장을 버려 나온 카드 종류가 다양할수록 → 피해나 위협이 커진다
- 다음 행동을 거미줄이 삼킴 (모듈, Tangled Up·거미줄 포획/Webbed Up·Bear Hug) · 붙은 인물이 공격이나 저지를 하려는 순간 그 행동 대신 카드가 벗겨진다 → 약한 행동을 먼저 버려 풀게 한다
- 부하가 기술 장비를 독차지 (모듈, Fixer·Tech-Pac·Jet Pack) · 악당에게 갈 기술 장비가 이 부하에게 붙는다 → 장비가 많을수록 세지고, 저지력이 높은 인물들을 소진해 떼어 낸다
- 경찰은 악당을 침 (모듈, Cop·Crooked Cop·Wanted·Police Cordon) · 음모를 꾸미려 하면 대신 악당을 치지만 쓰러뜨리면 위협이 는다 → 살려 두는 편이 나은 부하다
- 날아다니는 적을 끌어내림 (모듈, Flight Serum·The Owl·Swoop Down) · 비행 혈청이 붙은 적은 덤벼들 때 2씩 세지고 → 손의 공격 사건을 버려야 떨어진다
- 묶어 놓고 두 번 겪게 함 (모듈, All Tied Up·Media Coverage) · 몸이 묶이면 준비도 변신도 못 하고, 언론이 붙으면 나온 카드의 효과를 한 번 더 겪는다 → 정신 자원이 있어야 푼다
- 누가 쓰러져도 커지는 난투 (모듈, All Versus All·Hecate·Kyknos) · 아군이든 적이든 인물이 쓰러질 때마다 위협이 2 는다 → 풀어도 다른 카드가 다시 꺼내 온다
- 부하에게 붙는 무기 창고 (모듈, Holoshield Generator·Flamethrower·Tech Gauntlets) · 가장 튼튼한 부하에게 붙고 부하가 없으면 데려와 붙인다 → 체력과 반격이 커져 치우기 어렵다
- 나온 효과를 모두 되풀이하는 비상사태 (모듈, Citywide Crisis·Feisty Heist·Offshore Inferno·Hot Pursuit) · 곁 음모가 저마다 나올 때 벌을 주고 → 계략 하나가 놓여 있는 모든 음모의 벌을 한꺼번에 다시 낸다. 음모를 미루기 어렵다
- 한 번 맞으면 그 단계엔 못 때림 (모듈, Sebastian Shaw·Selene·The Inner Circle) · 맞을 때마다 부스트를 얻고 그 단계에는 다시 칠 수 없다 → 큰 한 방을 모아야 한다. Selene은 동료가 칠 수 없다
- 몸을 옮겨 다니는 적 (모듈, Malice·Possessed·The Shadow King) · 쓰러뜨리면 내 가장 비싼 동료에게 옮겨 붙어 부하로 만들거나 → 조종당한 동료가 있는 동안 본체가 다치지 않는다
- 지켜야 하는 아이가 내 힘을 닮음 (모듈, Hope Summers·Captive Hope) · 첫 사람이 부리는 동료로, 능력치가 내 영웅과 같다 → 강한 일꾼이지만 떠나면 바로 진다. 음모가 소진된 채 묶어 두기도 한다
- 한 방에 2까지만 드는 갑옷 (모듈, Titanium Exoskeleton·Heavy Armament·Inhibitor Collar) · 한 번에 2까지만 다치는 적은 상태 이상을 떼어 주는 값으로 갑옷을 벗길 수 있고 → 억제 목걸이는 내 영웅의 글을 지운다
- 버린 계략이 되살아남 (모듈, Moon Knight·Khonshu's Avatar) · 버린 더미 맨 위 계략의 효과를 다시 겪게 한다 → 방금 넘긴 나쁜 일이 한 번 더 온다
- 부하가 있으면 풀 수 없는 음모 (모듈, The Black Order·Klyntar Frenzy·Grand Larceny·Zealot of Truth) · 같은 편 부하가 있는 동안 위협을 지울 수 없다 → 부하부터 치우는 순서를 강요한다
- 섞는 묶음으로 정하는 난이도 (난이도 세트, Formidable Foe·Slug It Out·Cruel Intentions·Seek and Destroy) · 표준 세트를 바꿔 끼우면 악당이 상태 이상을 두 번 겪어야 걸리고 → 숙련자 세트의 계략은 도움 없이 혼자 겪으며 다음 카드까지 부른다.

## 7. 영웅마다 따라오는 의무와 숙적

검색어: 의무, 숙적, 개인 약점, 맞춤 난관

- 평소 삶이 발목을 잡는 의무 (의무, 퇴거 통지/Eviction Notice·변호사 업무/Legal Work·사업상의 문제/Business Problems·국정 운영/Affairs of State·시대를 벗어난 사람/Man Out of Time) · 영웅마다 자기 이름의 의무가 조우 덱에 섞여 있다 → 평소 모습을 소진하면 영영 없애고, 아니면 손 버리기, 장비 소진, 가속 표시 같은 그 영웅에게 아픈 벌을 받는다
- 모습을 강제로 바꾸는 의무 (의무, Apocalyptic Influence·Discovered·Complicated Lineage) · 대천사나 돌격복처럼 원하지 않는 모습으로 바뀌고 → 모아 둔 위협이나 변신 장비를 잃는다
- 카드를 쓸 때마다 무거운 마음 (의무, T'Challa's Shadow·Press Conference) · 여러 번 행동해 의심 표시를 다 떼거나 소진할 때까지 → 모든 카드가 1 비싸지거나 지원 카드의 표시가 샌다
- 그 영웅만을 노리는 숙적 (숙적 부하, Yellowjacket·Harpoon·Taskmaster·Titania·Killmonger·Belasco) · 영웅마다 정해진 적과 음모가 따로 있다가 특정 카드로 등장한다 → 내 크기에 맞춰 변하거나, 공중 영웅에게 세거나, 장비가 많을수록 강하거나, 내 장비 피해가 듣지 않는다
- 내 자랑거리를 끄는 숙적의 음모 (숙적 음모, 과학기술 도둑/Tech Theft·Ruler of Limbo·고속도로 강도/Highway Robbery·Portal Through Time·Skrull Business) · 풀 때까지 → 기술 카드의 글이 지워지거나, 전용 지원 카드나 손 1장이 갇히거나, 덱에서 버린 카드가 묻히거나, 시간 카드가 더 뒤집힌다
- 강인함이 끝없이 붙는 숙적 (숙적 부하, Orion·Acquire Infinity Formula) · 피해를 입을 때마다 강인함이 붙고 → 닉 퓨리가 다쳐도 붙는다. 센 한 방보다 여러 번 치거나 관통이 필요하다
- 내 카드가 적의 졸개가 됨 (숙적 세트, Controller·Controlled Innocents·Diabolical Discs) · 내 덱 맨 위 카드가 조종당한 부하로 깔리고 → 쓰러뜨리면 버린 더미로 돌아오지만 위협이 1 는다. 음모를 풀면 한꺼번에 풀려난다
- 발목을 잡는 자기 능력 (의무, Loss of Control·Permanently Phased·Lack of Chi·Hot-Headed·Old Grievances·Sensory Overload) · 그 영웅의 핵심 능력을 막거나 → 쓸 때마다 다치게 하거나 표시를 대신 먹어 치운다. 평소 모습에서 쉬거나 채워야 풀린다
- 숙적을 때릴 수 없는 제자 (의무, Raised by the Kingpin·Lost Visor·Conditioned by the Hand) · 의무가 있는 동안 특정 적을 못 때리거나, 공격 자체를 못 하거나, 매 턴 아군을 친다 → 저지로 네 개를 모으거나 소진해 벗어난다
- 입을 다물어야 풀리는 벌 (의무, The Merc with the Mouth) · 플레이어 단계 내내 한마디도 하지 않아야 의무가 떨어진다 → 말 많은 인물의 성격을 식탁 위 규칙으로 옮겼다
- 쓰러뜨려도 덱으로 돌아가는 암살단 (숙적 세트, Aka·Hand Archer·Hand Blademaster·Crane Daughter) · 쓰러지면 조우 덱에 다시 섞이거나 대장 밑에 숨어 → 대장이 맞을 피해를 대신 받는다
- 강한 숙적의 버릇 (숙적 부하, Mister Sinister·Baron Mordo·Abomination·Exodus·Cottonmouth·The Magus·Nanny) · 뒤집은 덱 위 카드의 자원에 따라 기절과 피해를 주거나, 내 덱을 버리게 하거나, 같은 상대를 세 번 치거나, 강인함을 벗긴다
- 명령을 따르게 하는 암시 (숙적 세트, Purple Man·Suggestion·Indomitable Will) · 매번 특정 자원 그림이 있는 카드를 쓰지 않으면 위협 2가 쌓인다 → 악당의 능력치는 판에서 가장 높은 인물의 수치를 베낀다
- 함께 있으면 다치지 않는 숙적 (숙적 부하, Thomas Edison·Kingpin's Henchman·The Assassins Guild·Edison의 거대한 로봇/Edison's Giant Robot) · 다른 부하가 붙어 있거나 정해진 자원을 내기 전에는 → 피해가 들어가지 않는다
- 다시 태어난 데드풀들 (모듈, Dreadpool·Tabula Rasa 16·Metacidal Tendencies) · 쓰러뜨린 사람에게 조우 카드로 되돌아오고 → 내 이름과 능력 글을 지운다
- 지면 끝인 숙적의 음모 (숙적 세트, Dark Phoenix·Consume the World) · 불사조의 숙적은 자신의 어둠이고 → 세계를 삼키는 음모에 위협이 12 쌓이면 그대로 진다
- 영웅과 숙적만의 결투장 (숙적 음모, Back to the Future·Sibling Rivalry·The Carbonadium Synthesizer) · 정해진 영웅만 그 음모를 풀거나 그 부하를 칠 수 있다 → 음모가 있는 동안 쓰러지지 않는 숙적도 있다
- 쓸 때마다 값을 더 내게 함 (숙적 음모, Mother의 명령/Mother's Orders·Brother vs. Brother·Giant Monster Attack·마법 봉인/Magical Suspension) · 기본 공격, 특정 부하 공격, 저지, 카드 쓰기마다 → 자원이나 카드 1장을 더 낸다
- 가장 아끼는 것을 빼앗는 의무 (의무, Worried Father·Self-Isolation·Weight of the World·Banishment·Claustrophobia·Pacifism) · 아버지, 동생, 헬멧, 총을 가두거나 못 쓰게 하고 영웅으로 못 바뀌게 하거나 공격을 막는다 → 평소 모습을 소진하거나 회복해야 돌아온다
- 내 힘이 커질수록 커지는 숙적 (숙적 부하, Warbringer·Chimera·M.O.R.B.I.U.S.·Morlun·The Green Gobbler) · 손의 만능 자원, 판의 정신 자원, 끼워 둔 카드 수만큼 강해지거나 → 자원을 낸 만큼 되돌려 때리거나 내 표시를 모두 지운다
- 죽지 않고 속이는 숙적 (숙적 부하, Loki·Beetle·Living Laser·Omega Red·Lady Deathstrike) · 쓰러질 때 덱 위가 계략이면 모두 낫거나, 자원을 내지 않으면 덱으로 돌아가거나, 닿을 때마다 아군 모두를 다치게 한다
- 덱을 버리면 튀어나오는 뱀 결사 (숙적 세트, Viper·Serpent Solutions·Adder-tisement) · 조우 덱 위가 버려질 때마다 뱀 부하가 있으면 첫 사람에게 간다 → 조우 덱을 자주 버리는 팔콘에게 특히 아프다
- 매 라운드 모두를 태우는 숙적 (숙적 세트, Blazing Inferno·Furnax·Fan the Flames) · 악당 단계마다 모두가 피해 2를 나눠 입는다 → 성장 표시로 막는 그루트의 몸을 깎는다
- 한 대씩 맞바꾸는 결투 (숙적 세트, Callisto·Knife Fight·Leader of the Morlocks) · 결투 계략이 나오면 가장 센 적의 공격력만큼 다치고 내 공격력만큼 되갚는다 → 결투가 나올 때마다 숙적이 강인함을 얻는다
