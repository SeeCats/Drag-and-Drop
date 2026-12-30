# 안드로이드: 넷러너 (Android: Netrunner)

다른 게임의 사례를 찾아보기 위한 자료다. 이 게임(KCUPDH)의 규칙이 아니다.

**출처**
GitHub 저장소 netrunner-cards-json(NetrunnerDB 자료)의 pack 폴더(영문 카드 글)와 translations/ko(한국어 이름). 2026-12-28에 읽음. 문장은 새로 썼다.

**다루는 범위**
기업과 러너의 정체성, 의제, 아이스, 자산, 업그레이드, 작전, 쇄빙기와 프로그램, 장비, 자원, 사건이다. 저장소에 있는 모든 팩에서 글이 있는 카드 약 2,060종을 이름으로 한 번씩 모두 훑었다. 이름만 다르고 글이 거의 같은 약 105종은 대표 한 장으로 읽었다. 같은 이름이 여러 번 나온 카드는 가장 나중 판의 글을 썼다. 항목은 463개이고, 규칙이 같은 카드는 한 줄로 묶어 대표 이름을 적었다.

**빠진 것**
기본 수입, 단순 뽑기, 세기와 값만 다른 벽과 쇄빙기는 묶음 하나로 적었으므로 모든 카드 이름이 나오지는 않는다. 카드의 정확한 값과 세기는 대부분 뺐다. 규칙서는 읽지 않았다. 기본 규칙 가운데 카드 글에 직접 나오지 않는 부분(피해로 지는 조건, 나쁜 평판이 주는 돈, 바이러스 청소에 드는 클릭 셋, 덱이 비면 지는 것)은 일반 지식으로 적은 것이라 규칙서 확인이 필요하다.

**읽는 법**
`이름 (종류, 대표 카드) · 조건 → 효과`. 묶음의 이름은 이 자료에서 붙인 것이다. 카드 이름은 `한국어/영어`로 적고, 한국어 이름이 데이터에 없으면 영어만 적었다. "켠다"는 뒷면 카드의 값을 치르고 앞면으로 돌리는 일(rez)이다. "줄"은 아이스에 적힌 효과 한 줄(서브루틴)이고, "벽"은 아이스를 쉽게 부른 말이다. "뇌 피해"는 코어 피해와 같다. "위협"은 두 사람 중 높은 쪽의 점수다.

**기본 규칙**
한 사람은 기업, 한 사람은 러너를 맡아 서로 다른 규칙으로 겨룬다. 기업은 의제를 뒷면으로 깔고 진척을 올려 완성하면 점수를 얻고, 러너는 서버에 침입해 카드에 접속하다가 의제를 만나면 훔쳐서 점수를 얻는다. 서버는 본사(기업의 손), 연구개발부(기업의 덱), 보관소(기업의 버린 더미)라는 중앙 서버 셋과, 기업이 새로 만드는 원격 서버로 나뉜다. 기업은 서버 앞에 아이스를 뒷면으로 세워 두었다가 러너가 다가올 때 돈을 내고 켠다. 러너는 쇄빙기로 줄을 깨거나, 줄의 효과를 맞고 지나간다. 침입에 성공하면 그 서버의 카드를 본다. 클릭은 한 턴에 할 수 있는 행동의 수다. 피해를 받으면 러너는 손을 그만큼 무작위로 버리고, 버릴 손이 모자라면 진다. 코어 피해는 손패 상한도 영구히 깎는다. 태그는 러너의 위치가 들킨 표시이고, 태그가 있으면 기업이 자원을 부수거나 큰 피해를 줄 수 있다. 나쁜 평판은 기업의 흠으로, 러너가 침입할 때마다 그만큼 공짜 돈을 쓴다.

---

## 1. 기업의 정체성이 게임의 규칙 하나를 바꾼다

검색어: 기업, 정체성, 고유 능력, 캐릭터, 뒤집히는 카드

- 한 장씩만 넣는 대신 남의 의제를 씀 (정체성, Ampère: Cybernetics For Anyone) · 덱의 모든 카드를 1장씩만 넣어야 하지만 → 다른 기업 세력의 의제를 세력마다 두 종류까지 섞을 수 있다
- 점수를 훔치면 벌을 고름 (정체성, 아르거스 경비: 보장된 방호/Argus Security: Protection Guaranteed) · 러너가 의제를 훔칠 때마다 → 태그 1개(위치가 들킨 표시)를 받거나 피해 2를 입는 쪽을 스스로 고른다
- 일부러 드러내 놓는 의제 (정체성, BANGUN: When Disaster Strikes) · 의제를 앞면으로 깔 수 있고 → 러너가 그 앞면 의제에 접속하면 피해 2와 태그 1개를 받는다. 숨기는 대신 가시를 보여 준다
- 켠 카드를 거두어 값을 되받음 (정체성, 블루 선: 미래를 작동시킵니다/Blue Sun: Powering the Future) · 턴 시작에 켜 둔 카드 1장을 손으로 되돌리면 → 그 카드를 켜는 데 드는 값만큼 돈을 받는다. 공짜로 켠 비싼 카드일수록 이득이다
- 들여다볼 때마다 입장료 (정체성, 가가린 심우주: 경계를 확장하다/Gagarin Deep Space: Expanding the Horizon) · 러너가 원격 서버(기업이 새로 만든 구역)의 카드에 접속하려면 → 카드마다 1원을 내야 한다. 빈 카드를 여러 장 까는 허세가 강해진다
- 점수를 버려 다음 점수를 앞당김 (정체성, Jemison Astronautics: Sacrifice. Audacity. Success.) · 이미 얻은 의제를 포기하면 → 그 점수에 1을 더한 만큼 진척 표시를 다른 카드에 올린다
- 제 덱을 갈며 돈을 버는 회사 (정체성, Nuvem SA: Law of the Land) · 작전 카드를 쓸 때마다 덱 맨 위를 보고 버릴 수 있고 → 자기 턴마다 처음 덱에서 버릴 때 2원을 받는다
- 버린 카드보다 1원 싼 카드로 갈아탐 (정체성, 오비 슈퍼헤비 로지스틱스: 추출. 수출. 진출./Ob Superheavy Logistics: Extract. Export. Excel.) · 켜 둔 카드를 버리면 턴에 한 번 → 켜는 값이 정확히 1원 싼 카드를 덱에서 찾아 공짜로 깔고 켠다. 값이 계단처럼 이어지게 덱을 짜게 된다
- 모든 의제에 덤 하나 (정체성, 타이탄 다국적기업: 당신의 미래에 투자합니다/Titan Transnational: Investing In Your Future) · 의제를 완성할 때마다 → 의제 표시 1개를 얹는다. 표시를 써서 능력을 내는 의제가 한 번씩 더 쓰인다
- 서버 두 개만 갖는 회사 (정체성, A Teia: IP Recovery) · 원격 서버를 두 개까지만 둘 수 있는 대신 → 한쪽에 카드를 깔면 다른 쪽에도 손에서 1장을 공짜로 깐다. 둘째 카드는 그 턴에 완성할 수 없다
- 피해를 줄수록 덱을 고름 (정체성, AU Co.: The Gold Standard in Clones) · 피해를 주거나 손을 버릴 때마다 힘 표시가 쌓이고 → 턴 시작에 2개를 쓰면 덱 위 3장 중 1장을 버리고 둘을 손에 넣는다
- 침입 방향을 돌려 버림 (정체성, AgInfusion: New Miracles for a New World) · 러너가 다가온 꺼진 아이스를 버리면 턴에 한 번 → 러너를 다른 서버의 맨 바깥 아이스 앞으로 옮긴다. 노리던 곳이 바뀐다
- 한 번에 두 장씩 까는 회사 (정체성, Asa Group: Security Through Vigilance) · 턴마다 처음 카드를 깔 때 → 같은 서버에 의제가 아닌 카드 1장을 더 깐다
- 상대가 무엇을 낼지 예측 (정체성, Azmari EdTech: Shaping the Future) · 턴 끝에 카드 종류를 하나 대고 → 러너가 그 종류를 턴마다 처음 쓸 때 2원을 받는다
- 가진 돈이 손패 상한 (정체성, 세리브럴 이미징: 무한한 가능성/Cerebral Imaging: Infinite Frontiers) · 손에 쥘 수 있는 장수가 → 지금 가진 돈과 같다. 돈을 다 쓰면 손도 버려야 한다
- 버릴 카드를 내가 고르는 피해 (정체성, 크로노스 프로토콜: 선택적 마인드-매핑/Chronos Protocol: Selective Mind-mapping) · 턴마다 첫 네트 피해를 줄 때 → 러너의 손을 들여다보고 버릴 카드를 기업이 고른다. 원래는 무작위다
- 양쪽 손패 상한을 함께 줄임 (정체성, 사이버네틱스 디비전: 향상된 인류/Cybernetics Division: Humanity Upgraded) · 두 사람의 손패 상한이 → 모두 1씩 준다. 손패가 곧 목숨인 러너가 더 아프다
- 요새 하나에 몰아넣는 회사 (정체성, Earth Station: SEA Headquarters) · 원격 서버를 하나만 둘 수 있고, 뒤집으면 → 러너가 그 서버에 들어갈 때마다 6원을 내야 한다. 러너가 본사 침입에 성공하면 도로 뒤집힌다. 한쪽을 막으려면 다른 쪽을 지켜야 한다
- 평판이 깎일 때 더러운 카드를 찾음 (정체성, Editorial Division: Ad Nihilum) · 턴마다 처음 나쁜 평판을 받으면 → 덱에서 뒷공작 종류의 카드 1장을 찾아 온다
- 잃은 만큼 고를 권리가 쌓임 (정체성, Epiphany Analytica: Nations Undivided) · 러너가 기업 카드를 훔치거나 버리면 턴마다 표시가 쌓이고 → 클릭과 표시를 써 덱 위 3장 중 1장을 깐다
- 상대가 쓴 돈의 이자 (정체성, GameNET: Where Dreams are Real) · 침입 중 기업 카드 때문에 러너가 돈을 쓰거나 잃을 때마다 → 1원을 받는다
- 한 턴에 하나만 훔치게 (정체성, 하프시코드 스튜디오: 엔터테인먼트의 부흥/Haarpsichord Studios: Entertainment Unleashed) · 러너는 → 턴마다 의제를 하나까지만 훔칠 수 있다. 큰 한 방으로 여러 장을 여는 작전이 막힌다
- 들키면 손패를 펴 놓고 함 (정체성, 하리슈찬드라 엔터테인먼트: 당신이 스타가 되는 곳/Harishchandra Ent.: Where You're the Star) · 러너에게 태그가 있는 동안 → 러너는 손을 모두 공개하고 한다
- 승리 점수 자체를 낮춤 (정체성, 하모니 메드테크 : 의료 산업의 선두자/Harmony Medtech: Biomedical Pioneer) · 두 사람 모두 → 이기는 데 필요한 점수가 1점 줄어든다. 양쪽이 다 위험해져 판이 짧아진다
- 공개할 때마다 돈 (정체성, Hyoubu Institute: Absolute Clarity) · 턴마다 처음 카드를 공개하면 1원을 받고 → 클릭으로 러너의 손 1장이나 덱 맨 위를 공개시킬 수 있다
- 버린 더미의 뒷면이 담장 (정체성, 인더스트리얼 지노믹스: 개선된 해결책/Industrial Genomics: Growing Solutions) · 기업 버린 더미에 뒷면으로 있는 카드마다 → 러너가 카드를 치우는 값이 모두 1원씩 오른다. 러너는 먼저 버린 더미를 뒤져 뒤집어 놓아야 한다
- 깔지도 진척하지도 않고 완성하면 승리선이 내려감 (정체성, Issuaq Adaptics: Sustaining Diversity) · 이번 턴에 깔거나 진척하지 않은 의제를 완성할 때마다 표시가 쌓이고 → 표시마다 승리에 필요한 점수가 1점씩 준다
- 세 얼굴 중 하나를 숨기고 시작 (정체성, 진테키 바이오텍: 상상했던 대로의 삶/Jinteki Biotech: Life Imagined) · 게임 전에 뒷면이 다른 세 판 중 하나를 몰래 고르고 → 클릭 3번을 들여 한 번 뒤집으면 피해 2, 버린 더미를 덱에 되섞기, 진척 4개 중 고른 효과가 난다. 러너는 어느 것인지 모른다
- 직원을 갈아 넣어 침입을 끝냄 (정체성, LEO Construction: Labor Solutions) · 침입당한 서버의 켜진 바이오로이드 1장을 버리면 턴에 한 번 → 침입을 곧바로 끝낸다
- 세 행동을 모두 다르게 하면 하나 더 (정체성, MirrorMorph: Endless Iteration) · 턴의 첫 세 행동이 서로 다르면 → 1원을 받거나 또 다른 종류의 행동을 클릭 없이 더 한다
- 다가온 뒤에 벽을 세움 (정체성, Mti Mwekundu: Life Improved) · 러너가 서버 바로 앞까지 왔을 때 턴에 한 번 → 손의 아이스 1장을 맨 안쪽에 공짜로 깔고 러너를 그 앞에 세운다. 러너는 물러날 기회를 얻는다
- 매 턴 몰래 바꾸는 얼굴 (정체성, Méliès U: Only the Brightest) · 버리기 단계마다 세 뒷면 중 하나를 몰래 고르고 → 러너가 침입한 중앙 서버가 고른 곳과 맞으면 덱 위 카드를 버리고 버린 더미에서 1장을 되찾는다. 뒤집히지 않고 러너의 행동이 끝나면 돈을 받는다
- 벽 셋을 세우고 시작 (정체성, NEXT 디자인: 네트워크를 수호합니다/NEXT Design: Guarding the Net) · 첫 턴 전에 서버마다 하나씩 아이스를 3장까지 깔고 → 손을 5장으로 다시 채운다
- 새 구역을 열 때마다 한 장 (정체성, 근지구 허브: 방송 센터/Near-Earth Hub: Broadcast Center) · 턴마다 처음 원격 서버를 새로 만들면 → 카드 1장을 뽑는다. 넓게 펼치게 한다
- 작전을 쓰면 뒤집혀 행동이 늘어남 (정체성, Nebula Talent Management: Making Stars) · 작전을 쓴 턴이 끝나면 뒤집히고 → 뒤집힌 동안 턴마다 첫 작전이 클릭을 돌려준다. 러너가 본사나 덱에 침입하면 원래대로 돌아온다
- 점수가 날 때마다 새 뉴스 (정체성, 뉴 엔젤리스 솔: 당신의 뉴스/New Angeles Sol: Your News) · 의제가 완성되거나 도난당하면 → 커런트(다른 것이 나올 때까지 남는 작전)를 손이나 버린 더미에서 쓴다. 원래 커런트는 이때 사라지므로 빈자리를 바로 메운다
- 심리전 때마다 푼돈 (정체성, 니세이 디비전: 다음 세대/Nisei Division: The Next Generation) · 두 사람이 몰래 낸 돈을 공개할 때마다 → 1원을 받는다
- 손이 얇으면 진척 (정체성, PT Untaian: Life's Building Blocks) · 턴 끝에 손이 3장 이하면 → 1원으로 꺼져 있는 카드에 진척을 1개 올린다
- 완성해도 도난당해도 깐다 (정체성, Poétrï Luxury Brands: All the Rage) · 의제를 완성하면 덱 위 3장에서, 도난당하면 손에서 → 의제가 아닌 카드 1장을 깐다
- 뚫릴 때 다른 곳이 자람 (정체성, 프라브디보스트 컨설팅: 정치적인 해결책/Pravdivost Consulting: Political Solutions·텐닌 인스티튜트: 비밀이 숨겨진/Tennin Institute: The Secrets Within) · 턴마다 첫 침입이 성공하면, 또는 반대로 러너가 지난 턴에 한 번도 성공하지 못했으면 → 기업이 진척을 1개 공짜로 올린다. 앞은 뚫는 값을, 뒤는 가만히 있는 값을 치르게 한다
- 상대가 뽑으면 나도 번다 (정체성, 팔라나 식품: 지속가능한 성장/Pālanā Foods: Sustainable Growth) · 러너가 턴마다 처음 카드를 뽑으면 → 1원을 받는다
- 드러낸 점수가 벽을 키움 (정체성, SSO Industries: Fueling Innovation) · 턴 끝에 진척이 없는 아이스 하나를 골라 → 앞면으로 깔린 의제들의 점수 합만큼 진척을 올린다
- 들킨 표시를 지우기 비싸게 (정체성, 싱크: 모든 것, 모든 곳/SYNC: Everything, Everywhere) · 한 면에서는 러너가 태그를 지울 때 1원을 더 내고, 클릭으로 뒤집으면 → 기업이 태그된 러너의 자원을 2원 싸게 부순다. 막기와 때리기를 오가는 두 면이다
- 깔면서 진척까지 (정체성, Saraswati Mnemonics: Endless Exploration) · 클릭과 1원으로 카드를 깔며 진척 1개를 얹지만 → 다음 턴까지 켜거나 완성할 수 없다. 함정인지 의제인지 러너가 한 턴 고민하게 된다
- 시간을 쓰게 하면 카드가 돌아옴 (정체성, Seidr Laboratories: Destiny Defined) · 침입 중 러너가 클릭을 쓰거나 잃으면 턴마다 한 번 → 버린 더미의 카드 1장을 덱 위에 올린다
- 광고가 켜지면 상대 돈이 샌다 (정체성, 스파크 에이전시: 전세계에 이르는/Spark Agency: Worldswide Reach) · 턴마다 처음 광고를 켜면 → 러너가 1원을 잃는다
- 태그를 지우는 순간 공짜 설치 (정체성, Synapse Global: Faster than Thought) · 태그가 지워지면 턴마다 한 번 → 손의 카드 1장을 공개하고 공짜로 깐다. 스스로 클릭과 태그 1개를 써 2원을 받아도 된다. 태그를 지울지 둘지가 둘 다 손해가 된다
- 한 장 켜면 같은 카드를 찾음 (정체성, 파운드리: 프로세스를 정제합니다/The Foundry: Refining the Process) · 턴마다 처음 아이스를 켜면 → 덱에서 같은 아이스를 찾아 손에 넣는다
- 훔치면 뇌를 다치거나 시간을 냄 (정체성, Thule Subsea: Safety Below) · 러너가 의제를 훔치면 → 클릭 1번과 2원을 내지 않는 한 코어 피해 1(손패 상한이 영구히 준다)을 입는다
- 켜는 순간 벽에 이빨이 더 남 (정체성, Thunderbolt Armaments: Peace Through Power) · 침입 중에 공격형 아이스를 켜면 → 세기가 1 오르고 "깔린 카드 1장을 버리지 않으면 침입 끝"이라는 줄이 하나 더 붙는다
- 나쁜 평판을 안고 큰돈으로 시작 (정체성, GRNDL: 해방된 힘/GRNDL: Power Unleashed) · 10원으로 시작하지만 → 나쁜 평판 1을 안고 있어 러너가 침입할 때마다 공짜 돈 1원을 쥔다
- 지나간 벽이 다음 벽을 켬 (정체성, Haas-Bioroid: Architects of Tomorrow) · 러너가 켜진 바이오로이드 아이스를 지나가면 턴마다 한 번 → 바이오로이드 카드 1장을 4원 싸게 켠다
- 단순하지만 꾸준한 회사 (정체성, 하스-바이오로이드: 미래를 설계합니다/Haas-Bioroid: Engineering the Future·웨이랜드 컨소시엄: 더 나은 세상을 건설합니다/Weyland Consortium: Building a Better World·하스-바이오로이드: 함께 더 강해지다/Haas-Bioroid: Stronger Together·NBN: 세상이 당신의 것입니다*/NBN: The World is Yours*) · 첫 설치에 1원, 거래 작전에 1원, 같은 종류 아이스의 세기 +1, 손패 상한 +1처럼 → 늘 하는 일에 조금씩 덤을 준다
- 점수가 움직이면 다친다 (정체성, 진테키: 개인적인 진화/Jinteki: Personal Evolution) · 의제가 완성되든 도난당하든 → 러너가 피해 1을 입는다. 훔치는 것도 목숨을 깎는다
- 피해가 덱까지 깎음 (정체성, 진테키: 해방된 잠재력/Jinteki: Potential Unleashed) · 러너가 네트 피해를 입을 때마다 → 덱 맨 위도 1장 버려진다. 오래 끌면 덱이 바닥난다
- 앞문부터 두드려야 하는 회사 (정체성, 진테키: 완벽을 복제합니다/Jinteki: Replicating Perfection) · 러너는 중앙 서버에 먼저 침입해야만 → 그 턴에 원격 서버에 침입할 수 있다. 클릭 하나가 통행료가 된다
- 뒷면으로 버린 카드가 월급 (정체성, 진테키: 인류 회복/Jinteki: Restoring Humanity) · 턴 끝에 버린 더미에 뒷면 카드가 있으면 → 1원을 받는다. 러너가 버린 더미를 털어야 끊긴다
- 부수면 추적당함 (정체성, NBN: 소통을 통제합니다/NBN: Controlling the Message) · 러너가 턴마다 처음 기업의 깔린 카드를 버리면 → 추적(돈을 더 내는 쪽이 이기는 겨루기)을 걸어 이기면 막을 수 없는 태그를 준다
- 태그가 곧 수입 (정체성, NBN: 리얼리티 플러스/NBN: Reality Plus) · 러너가 턴마다 처음 태그를 받으면 → 2원이나 카드 2장을 얻는다
- 진척한 벽에 부딪히면 다침 (정체성, 웨이랜드 컨소시엄: 국가 설립자/Weyland Consortium: Builder of Nations) · 진척 표시가 있는 아이스와 만난 뒤에는 턴마다 처음 한 번 → 러너가 피해 1을 입는다
- 첫 삽마다 보조금 (정체성, 웨이랜드 컨소시엄: 천년건축/Weyland Consortium: Built to Last) · 진척 표시가 없던 카드를 진척하면 → 2원을 받는다. 한 장을 끝내기보다 여기저기 한 번씩 건드리게 된다
- 다 지어 놓고 시작하는 특수 회사 (정체성, Cyber Bureau: Keeping the Peace) · 첫 손 10장 가운데 5장까지 미리 깔고 합계 20원을 깎아 켠 채 시작하며 → 뒤집힌 면은 러너의 점수가 높을수록 침입 때마다 돈을 뺏는다. 여럿이 상대하는 보스 같은 구성이다
- 맨 앞 벽에서는 이미 들킨 것으로 침 (정체성, Acme Consulting: The Truth You Need) · 러너가 어느 서버든 맨 바깥 아이스와 만나는 동안 → 태그가 하나 더 있는 것으로 센다
- 버려진 카드를 게임에서 지움 (정체성, Skorpios Defense Systems: Persuasive Power) · 러너의 카드가 버려질 때 턴에 한 번 → 그중 1장을 게임에서 아주 뺀다. 되살리기 덱의 핵심을 뽑아낸다
- 나쁜 평판을 돈으로 바꿈 (정체성, The Outfit: Family Owned and Operated) · 나쁜 평판을 받을 때마다 → 3원을 받는다. 벌칙이 수입원이 된다
- 점수가 오가면 반드시 얻음 (정체성, Sportsmetal: Go Big or Go Home) · 의제가 완성되거나 도난당할 때마다 → 2원이나 카드 2장을 받는다
- 드래프트 전용 세력 조건 (정체성, Fringe Applications: Tomorrow, Today·Information Dynamics: All You Need To Know·Strategic Innovations: Future Forward·Synthetic Systems: The World Re-imagined) · 켜 둔 카드 가운데 정해진 세력이 가장 많으면 → 벽 진척, 태그, 버린 카드 되섞기, 벽 자리 바꾸기 같은 그 세력다운 힘이 난다

## 2. 러너의 정체성이 침입하는 방식을 바꾼다

검색어: 러너, 정체성, 고유 능력, 캐릭터, 뒤집히는 카드

- 명령서 세 장을 깔고 시작 (정체성, 아담: 강박적인 해커/Adam: Compulsive Hacker) · 지시문 카드 3장을 깐 채 시작하고 → 그 카드들이 힘과 제약을 함께 준다
- 하나도 안 부수고 들어가면 더 봄 (정체성, Mercury: Chrome Libertador) · 침입 중 서브루틴을 하나도 깨지 않고 본사나 덱에 들어가면 턴에 한 번 → 카드 1장을 더 본다. 벽이 하는 일을 그대로 맞고 지나갈 이유가 생긴다
- 상대와 같은 수를 내면 더 봄 (정체성, Akiko Nisei: Head Case) · 덱에 들어갈 때마다 서로 0~2원을 몰래 내고 → 같으면 1장을 더 본다
- 버린 더미를 털면 손이 떨어짐 (정체성, Alice Merchant: Clan Agitator) · 턴마다 처음 버린 더미 침입에 성공하면 → 기업이 손 1장을 버린다
- 벽이 켜지는 순간 장비를 깐다 (정체성, Barry “Baz” Wong: Tri-Maf Veteran) · 기업이 아이스를 켤 때마다 → 손의 자원이나 장비 1장을 깐다. 침입 중 상대 차례 같은 틈에 준비한다
- 덱을 찌르면 배터리가 참 (정체성, 파드마 이즈비스터 선장: 용기있는 탐험가/Captain Padma Isbister: Intrepid Explorer) · 턴마다 처음 덱에 침입을 시작하면 → 이미 힘 표시가 있는 카드 1장에 표시를 더한다
- 뇌를 다칠 때마다 상대를 갉음 (정체성, 에사 아폰토브: 환경 반란자/Esâ Afontov: Eco-Insurrectionist) · 턴마다 처음 코어 피해를 입으면 → 카드 1장을 뽑고 기업에게 손이나 덱 위에서 2장을 버리게 한다. 영구 부상을 일부러 찾는다
- 바이러스로 아무 카드나 부숨 (정체성, Freedom Khumalo: Crypto-Anarchist) · 의제가 아닌 카드에 접속했을 때 그 카드 값만큼 바이러스 표시를 쓰면 → 턴에 한 번 버린다. 원래 버릴 수 없는 작전 카드도 없앤다
- 손패 상한을 넘긴 카드가 깔림 (정체성, Magdalene Keino-Chemutai: Cryptarchitect) · 턴 끝에 손이 넘쳐 버릴 때 → 버리는 카드 중 프로그램이나 장비 1장을 깐다. 넘치게 뽑는 것이 이득이다
- 벽이 켜지면 전 재산이 그 값으로 바뀜 (정체성, 나시르 메이단: 사이버 탐험가/Nasir Meidan: Cyber Explorer) · 방금 켜진 아이스와 만나면 가진 돈을 모두 잃고 → 그 아이스를 켠 값만큼 받는다. 빈털터리로 침입하는 편이 낫다
- 벽의 종류를 바꿔 버림 (정체성, 리엘 "킷" 페들러: 초월 인류/Rielle “Kit” Peddler: Transhuman) · 턴마다 처음 만난 아이스가 → 침입하는 동안 코드 게이트 종류를 더 갖는다. 열쇠 한 종류로 첫 벽을 늘 연다
- 많이 열어 볼수록 돈 (정체성, 자이아 사데기: 다재다능한 밀수업자/Zahya Sadeghi: Versatile Smuggler) · 본사나 덱 침입이 끝나면 턴에 한 번 → 그 침입에서 본 카드마다 1원을 받는다
- 첫 벽을 비싸게 켜게 함 (정체성, 레이나 로자: 자유의 투사/Reina Roja: Freedom Fighter) · 기업이 턴마다 처음 켜는 아이스가 → 1원 더 든다
- 카드를 정체 모를 먹이로 깐다 (정체성, 에이펙스: 침습성 포식자/Apex: Invasive Predator) · 가상이 아닌 자원을 못 까는 대신 → 턴마다 손의 카드 1장을 뒷면으로 깐다. 뒷면 카드는 다른 카드의 먹이나 피해를 막는 재료가 된다
- 클릭 하나로 뽑고 숨기 (정체성, Virtual Intelligence, P.I.: “You Can Call Me Vic”) · 턴에 한 번 클릭과 1원을 내면 → 카드 1장을 뽑고 태그 1개를 지운다
- 같은 카드를 두 장 못 넣는 덱 (정체성, Nova Initiumia: Catalyst & Impetus) · 모든 카드를 1장씩만 넣고 → 같은 카드가 없음을 전제로 하는 강한 카드들을 쓴다
- 버려서 쓰는 카드마다 한 장 (정체성, 아르망 "가이스트" 워커: 기술 귀족/Armand "Geist" Walker: Tech Lord) · 카드를 스스로 버려 내는 능력을 쓸 때마다 → 카드 1장을 뽑는다. 일회용품만 모아 굴린다
- 같은 종류를 연달아 깐다 (정체성, 헤일리 카플란: 다재다능한 장학생/Hayley Kaplan: Universal Scholar) · 턴마다 처음 카드를 깔면 → 손의 같은 종류 카드 1장을 클릭 없이 더 깐다
- 하루만 빌리는 도구 (정체성, Kabonesa Wu: Netspace Thrillseeker) · 클릭으로 덱에서 바이러스가 아닌 프로그램을 찾아 1원 싸게 깔지만 → 턴 끝까지 남아 있으면 게임에서 빠진다
- 성공할 때마다 뽑고 들킴 (정체성, Liza Talking Thunder: Prominent Legislator) · 턴마다 처음 중앙 서버 침입에 성공하면 → 2장을 뽑고 태그 1개를 받는다
- 덱을 태우며 달림 (정체성, 막스: 최고의 펑크 록/MaxX: Maximum Punk Rock) · 턴 시작마다 덱 위 2장을 버리고 → 1장을 뽑는다. 버린 더미가 둘째 손이 되지만 덱이 금방 바닥난다
- 바이러스를 깔 때마다 상대 덱이 샘 (정체성, 노이즈: 비범한 해커/Noise: Hacker Extraordinaire) · 바이러스 프로그램을 깔 때마다 → 기업의 덱 맨 위가 버려진다. 버려진 의제는 버린 더미에서 훔친다
- 매 턴 정해지는 과녁 (정체성, 뉴샤 "세이블" 신타슈타: 교향곡의 천재/Nyusha "Sable" Sintashta: Symphonic Prodigy) · 턴 시작에 중앙 서버 하나가 무작위로 표적이 되고 → 턴마다 처음 그곳 침입에 성공하면 클릭을 돌려받는다
- 하루 한 번 맨손 격파 (정체성, 케찰: 자유로운 영혼/Quetzal: Free Spirit·널: 내부고발자/Null: Whistleblower·네로 세번: 정보 브로커/Nero Severn: Information Broker) · 턴에 한 번 도구 없이 → 장벽의 줄 하나를 공짜로 깨거나, 손 1장을 버려 벽의 세기를 2 낮추거나, 보초형 벽 앞에서 바로 물러난다
- 버려야 보상 (정체성, 르네 "루" 아스몬: 파티광/René “Loup” Arcemont: Party Animal) · 턴마다 처음 접속한 카드를 버리면 → 1원과 카드 1장을 얻는다
- 맞고 들어가야 강함 (정체성, Ryō “Phoenix” Ōno: Out of the Ashes) · 서브루틴이 하나라도 발동한 침입이 성공하면 턴마다 처음 → 1원을 받고 기업이 손 1장을 버린다
- 들키면 인맥이 붙음 (정체성, Sebastião Souza Pessoa: Activist Organizer) · 태그가 없다가 받으면 인맥 자원 1장을 2원 싸게 깔고 → 기업이 그 인맥을 치우려면 손 1장을 버려야 한다
- 둘을 내밀고 상대가 하나를 없앰 (정체성, Steve Cambridge: Master Grifter) · 본사 침입에 턴마다 처음 성공하면 버린 카드 2장을 고르고 → 기업이 하나를 게임에서 빼면 나머지를 손에 넣는다
- 깔리는 순간을 엿봄 (정체성, 419: Amoral Scammer·실루엣: 잠입 공작원/Silhouette: Stealth Operative) · 기업이 턴마다 처음 카드를 깔면 1원을 내지 않는 한 공개시키거나, 본사 침입 성공 때 → 뒷면 카드 1장의 앞면을 본다
- 침입 중에만 나오는 도구 (정체성, Arissana Rocha Nahu: Street Artist) · 침입하는 동안 턴에 한 번 클릭 없이 프로그램을 깔고 → 아이스에 붙는 종류가 아니면 침입이 끝날 때 버린다. 버린 카드를 되까는 덱과 맞물린다
- 덱 밖에 넣어 둔 넷 (정체성, Ayla “Bios” Rahim: Simulant Specialist) · 시작 전에 덱 위 6장을 보고 2장은 되섞고 4장을 따로 두어 → 클릭마다 1장씩 꺼낸다. 첫 손 말고도 계획을 짤 수 있다
- 기억장치가 꽉 찼을 때와 빌 때 (정체성, Dewi Subrotoputri: Pedagogical Dhalang) · 침입 성공 때 기억 공간이 꽉 찼으면 뒤집으며 1원을, 남았으면 도로 뒤집으며 1장을 얻는다 → 채우고 비우기를 되풀이하게 한다
- 처음 본 작전은 태움 (정체성, 에드워드 김: 인류의 망치/Edward Kim: Humanity's Hammer) · 턴마다 처음 접속한 작전 카드를 → 공짜로 버린다
- 버린 더미에서 깔면 한 장 (정체성, 추방자: 거리매/Exile: Streethawk) · 버린 더미에서 프로그램을 깔 때마다 → 카드 1장을 뽑는다
- 장비가 오갈 때마다 덱 위를 봄 (정체성, Hiram “0mission” Svensson: Shadow of the Past) · 장비를 깔거나 버릴 때마다 → 기업 덱 맨 위를 본다. 볼 만한 것이 있을 때만 침입한다
- 접속했는지로 뒤집히는 두 얼굴 (정체성, Hoshiko Shiro: Untold Protagonist) · 카드에 접속한 턴의 끝에 2원을 받고 뒤집히며 → 뒤집힌 동안 턴마다 1장을 뽑고 1원을 잃는다. 접속 없이 턴을 끝내면 돌아온다
- 지고 있으면 후원금 (정체성, 이안 스털링: 은퇴한 첩자/Iain Stirling: Retired Spook·Nathaniel "Gnat" Hall: One-of-a-Kind) · 턴 시작에 기업의 점수가 더 높거나, 손이 2장 이하면 → 돈을 받는다. 불리한 상태를 일부러 유지할지 재게 된다
- 들킬 일을 하나씩 막음 (정체성, 제스민더 사린: 장막 뒤의 소녀/Jesminder Sareen: Girl Behind the Curtain) · 침입마다 처음 태그를 받을 때 → 1개를 막는다
- 벽을 지나며 도구를 싸게 (정체성, 칸: 영리한 채무자 수색원/Khan: Savvy Skiptracer) · 턴마다 처음 아이스를 지나면 → 손의 쇄빙기 1장을 1원 싸게 깐다
- 상대에게 억지로 뽑게 함 (정체성, 라라미 피스크: 영리한 투자가/Laramy Fisk: Savvy Investor) · 중앙 서버 침입에 턴마다 처음 성공하면 → 기업이 1장을 뽑게 한다. 손을 의제로 막히게 하고 덱을 앞당겨 말린다
- 손 장수를 맞추면 한 장 (정체성, Lat: Ethical Freelancer) · 턴 끝에 두 사람의 손 장수가 같으면 → 1장을 뽑는다
- 점수가 나면 상대 카드를 되돌림 (정체성, 릴라 파텔: 훈련받은 실용주의자/Leela Patel: Trained Pragmatist·타오 살롱가: 텔레프레즌스 마술사/Tāo Salonga: Telepresence Magician) · 의제가 완성되거나 도난당할 때마다 → 꺼진 카드 1장을 기업 손으로 돌리거나, 아이스 둘의 자리를 바꾼다
- 덱 위가 맞으면 공짜 한 장 (정체성, MuslihaT: Multifarious Marketeer) · 턴 시작에 덱 맨 위를 보고 → 쇄빙기나 침입 사건이면 공개하고 손에 넣는다
- 뒷문으로 들어가 앞방에 나옴 (정체성, 오마 킁: 음모론자/Omar Keung: Conspiracy Theorist) · 클릭으로 버린 더미에 침입해 성공할 순간 → 대상이 본사나 덱으로 바뀐다. 기업은 버린 더미까지 벽을 세워야 한다
- 도구 종류마다 한 장은 공짜 영향력 (정체성, 교수: 지식의 수호자/The Professor: Keeper of Knowledge) · 덱을 짤 때 프로그램마다 첫 1장은 → 다른 세력 카드 한도에서 빠진다. 온갖 도구를 하나씩 모은 덱이 된다
- 다쳐 가며 싸게 깐다 (정체성, Topan: Ormas Leader) · 턴에 한 번 클릭으로 카드를 2원 싸게 깔고 → 깔 때 피해 1을 입는다
- 상대에게 흠을 안기고 시작 (정체성, 발렌시아 에스테베즈: 카얌베의 천사/Valencia Estevez: The Angel of Cayambe) · 기업이 → 나쁜 평판 1을 안고 시작한다. 러너는 침입마다 공짜 돈 1원을 쓴다
- 한 가지 일에만 쓰는 월급 (정체성, 휘자드: 마스터 게이머/Whizzard: Master Gamer·Ele "Smoke" Scovak: Cynosure of the Net·NBN: 뉴스를 만듭니다/NBN: Making News·웨이랜드 컨소시엄: 우리가 건설했기에/Weyland Consortium: Because We Built It) · 매 턴 다시 차는 돈을 주지만 → 카드 버리기, 쇄빙기, 추적, 아이스 진척처럼 정해진 일에만 쓸 수 있다
- 버린 순서를 지키는 더미 (정체성, Wyvern: Chemically Enhanced) · 버린 더미의 순서를 바꾸지 못하고, 기업 카드를 버릴 때 조건이 맞으면 → 더미 맨 위 카드를 덱에 되섞는다. 드래프트 전용이다
- 단순하지만 꾸준한 러너 (정체성, 가브리엘 산티아고: 완전한 프로/Gabriel Santiago: Consummate Professional·켄 "익스프레스" 텐마: 행방불명된 클론/Ken “Express” Tenma: Disappeared Clone·케이트 "맥" 맥카프리 : 디지털 땜장이/Kate "Mac" McCaffrey: Digital Tinker·Az McCaffrey: Mechanical Prodigy·Los: Data Hijacker·안드로메다: 몰락 귀족/Andromeda: Dispossessed Ristie·카오스 이론: 신동/Chaos Theory: Wünderkind) · 본사 침입, 침입 사건, 첫 설치, 상대의 첫 벽 켜기, 첫 손 9장, 기억 공간 +1처럼 → 늘 일어나는 일에 돈이나 여유를 덤으로 준다

## 3. 점수 카드(의제)가 완성되거나 도난당할 때 일이 난다

검색어: 의제, 점수, 승리 조건, 진척, 도난

- 도둑맞아도 되찾는 의제 (의제, 15분/15 Minutes) · 1점짜리인데 러너의 점수로 넘어간 뒤에도 → 기업이 클릭 1번으로 덱에 되섞는다
- 잠깐만 붙는 들킴 표시 (의제, 뉴스 속보/Breaking News) · 완성하면 러너에게 태그 2개를 주고 → 그 턴이 끝나면 도로 지운다. 같은 턴 안에 태그를 쓰는 공격을 몰아쳐야 한다
- 이미 낸 점수로 도난을 무름 (의제, Divested Trust) · 러너가 다른 의제를 훔칠 때 이 의제를 포기하면 → 돈 5원과 훔친 의제가 기업 손으로 돌아온다
- 0점짜리를 일로 키움 (의제, 위장 잠입 요원/Domestic Sleepers) · 완성해도 0점이지만 → 클릭 3번을 들이면 1점이 된다
- 손을 통째로 바꾸는 의제 (의제, 경영진 퇴각/Executive Retreat·Reeducation·Next Big Thing) · 완성하면 손을 덱에 되섞거나 덱 밑에 넣고 → 새로 뽑는다. Reeducation은 러너도 같은 수만큼 손을 덱 밑으로 보내게 하고, Next Big Thing은 도난당해도 기업이 쓴다
- 덱 위를 골라 두는 의제 (의제, Flower Sermon·가속된 베타 테스트/Accelerated Beta Test·Bacterial Programming·Architect Deployment Test) · 덱 위 몇 장을 보고 → 뽑고 되돌리거나, 아이스를 공짜로 켜거나, 골라 버리고 순서를 짠다. Accelerated Beta Test는 못 쓴 카드가 모두 버려져 도박이 된다
- 완성하면 원하는 카드를 찾음 (의제, Graft·미래가 여기에/The Future is Now·Off the Books·Embedded Reporting·Let Them Dream) · 완성했을 때나 턴 끝마다 표시를 써서 → 덱에서 카드, 작전, 의제를 찾아 온다
- 같은 의제끼리 서로 돕는다 (의제, Megaprix Qualifier·Sting!·연구 보조금/Research Grant) · 같은 이름의 의제가 → 이미 누군가의 점수에 있으면 값이 1점 오르거나 피해가 커지고, 깔려 있는 다른 1장이 함께 완성된다
- 번갈아 카드를 버리는 겁주기 (의제, Standoff) · 완성하면 러너와 기업이 번갈아 깔린 카드를 버리다가 → 러너가 먼저 멈추면 기업이 1장과 5원을 얻는다
- 훔치기 전에 다치는 의제 (의제, 태아형 AI/Fetal AI·Obokata Protocol·City Works Project) · 접속하거나 훔치려면 → 피해를 먼저 받아야 한다. 손이 얇은 러너는 보고도 못 가져간다
- 훔치는 데 값이 드는 의제 (의제, Bellona·Ikawah Project·NAPD 계약/NAPD Contract·Degree Mill·SDS Drone Deployment) · 훔치려면 → 돈, 클릭, 깔린 카드 2장을 덱에 되섞기, 프로그램 1장 버리기를 치러야 한다
- 들여다보기만 해도 들키는 의제 (의제, 운수좋은 날/TGTBT·익스플로다-팔루자/Explode-a-palooza·화제작/Award Bait·내일의 헤드라인/Tomorrowʼs Headline) · 러너가 접속하는 순간 → 태그를 받거나 기업이 이득을 본다. 덱에서 봐도 드러내야 한다
- 앞면으로 짓는 큰 공사 (의제, 오크타운 개수 정비/Oaktown Renovation·할리우드 개수 정비/Hollywood Renovation·언더웨이 개수 정비/Underway Renovation·신축/New Construction·Sacrifice Zone Expansion) · 앞면으로만 깔리고 진척할 때마다 → 돈, 다른 카드의 진척, 러너 덱 버리기, 새 서버 설치 같은 이득이 난다. 숨길 수 없는 대신 다 짓기 전부터 번다
- 진척을 넘치게 쌓으면 덤 (의제, 아틀라스 프로젝트/Project Atlas·빌 프로젝트/Project Beale·비트루비우스 프로젝트/Project Vitruvius·Project Yagi-Uda·자문위원회/Braintrust·쿠사나기 프로젝트/Project Kusanagi·Project Ingatan) · 필요한 수보다 진척을 더 올리고 완성하면 넘친 만큼 표시를 받아 → 카드 찾기, 점수 추가, 되찾기, 침입 중 카드 바꿔치기에 쓴다. 지금 낼지 한 턴 더 걸지 재게 한다
- 깎이는 의제와 불어나는 의제 (의제, Freedom of Information·Ontological Dependence·Regulatory Capture·의학적 성과/Medical Breakthrough·물 속의 피/Blood in the Water) · 태그, 코어 피해, 나쁜 평판, 이미 나온 같은 의제, 러너의 손 장수에 따라 → 완성에 필요한 진척 수가 달라진다. Blood in the Water는 러너가 손이 비면 거저 완성된다
- 훔친 사람에게는 값이 다른 의제 (의제, 전지구 식량 계획/Global Food Initiative·합병/Merger·Let Them Dream·Evidence Collection 4·개선된 단백질 원천/Improved Protein Source) · 러너가 훔치면 → 점수가 1점 깎이거나 늘거나, 완성한 쪽과 상관없이 러너가 돈을 받는다
- 훔쳐도 몇 턴 뒤에야 점수가 되는 의제 (의제, Project Vacheron) · 버린 더미가 아닌 곳에서 훔치면 표시 4개가 붙은 채 0점이고 → 러너의 턴마다 하나씩 빠져 다 없어져야 점수가 된다
- 상대 점수에 있어도 도는 의제 (의제, SSL Endorsement·Next Big Thing·Self-Fulfilling Production·Oracle Thinktank) · 도난당한 뒤에도 → 기업이 매 턴 돈을 꺼내거나 능력을 쓴다. Oracle Thinktank는 태그를 써서 덱으로 되돌린다
- 클릭을 만들어 내는 의제 (의제, 효율성 위원회/Efficiency Committee·Elective Upgrade·루미날 성변화/Luminal Transubstantiation·필수 업그레이드/Mandatory Upgrades) · 완성하면 → 표시를 써서 클릭 1번으로 2번을 얻거나, 그 자리에서 3번을 얻거나, 매 턴 1번을 더 받는다. 대신 그 턴에 진척이나 완성을 못 하게 묶인 것이 많다
- 침입을 그 자리에서 끊는 표시 (의제, 니세이 MK II/Nisei MK II·Transport Monopoly·Proprionegation·미로같은 서버/Labyrinthine Servers·Armored Servers) · 완성하며 얻은 표시를 침입 중에 쓰면 → 침입을 끝내거나, 성공으로 치지 않게 하거나, 버린 더미로 돌려보내거나, 물러나지 못하게 하거나, 줄을 깰 때마다 손을 버리게 한다
- 공짜로 벽을 세우고 켜는 의제 (의제, 우선 요청 사항/Priority Requisition·Remote Enforcement·Corporate Oversight A·Timely Public Release·Lightning Laboratory·Sensor Net Activation·메시지 보내기/Send a Message) · 완성하거나 표시를 쓰면 → 아이스를 공짜로 깔거나 켠다. Lightning Laboratory와 Sensor Net Activation은 턴 끝에 도로 끈다
- 단번에 서버를 통째로 짓는 의제 (의제, 디렉터 하스의 펫 프로젝트/Director Haas' Pet Project·Successful Field Test·자격 취득/License Acquisition·Hybrid Release·Eminent Domain) · 완성하면 → 손이나 버린 더미의 카드로 새 서버를 만들거나 깐다
- 다른 의제의 완성 효과를 다시 (의제, 바이프로스트 배열/Bifrost Array) · 완성하면 → 이미 완성한 다른 의제의 "완성했을 때"를 한 번 더 낸다
- 손에서 버려도 값을 하는 의제 (의제, Eminent Domain·Slash and Burn Agriculture) · 손에서 공개하고 버리면 → 카드를 싸게 깔아 켜거나 진척 2개를 올린다. 손에 쌓인 의제를 처리할 길이 된다
- 포기할 때 돈이나 시간을 뺏는 의제 (의제, Greenmail·잘못된 인도/False Lead·현상수배/Posted Bounty) · 이미 얻은 점수를 포기하면 → 4원을 받거나, 러너의 클릭 2번을 지우거나, 태그를 준다
- 나쁜 평판을 팔아 버는 의제 (의제, 적대적 매수/Hostile Takeover·지열 파쇄/Geothermal Fracking·Illicit Sales·부당 이득/Profiteering·Broad Daylight·Witch Hunt) · 나쁜 평판을 받는 대신 → 큰돈이나 피해, 태그를 얻는다. 받은 평판은 러너의 공짜 돈으로 돌아온다
- 부자일수록 유리한 의제 (의제, 기업 간의 전쟁/Corporate War·고위험 투자/High-Risk Investment) · 완성할 때 7원 이상이면 7원을 더 받고 아니면 다 잃거나 → 러너가 가진 돈만큼 받는다
- 곳간이 되는 의제 (의제, 기업 영업팀/Corporate Sales Team·글렌 우주정거장/Glenn Station·하데스의 조각/Hades Fragment·미드나이트-3 생태 건축학/Midnight-3 Arcology·원격 데이터 팜/Remote Data Farm) · 점수 칸에 놓인 채 → 매 턴 돈을 풀거나 카드 1장을 숨기거나 버린 카드를 덱 밑에 넣거나 손패 상한을 늘린다
- 들킨 러너를 두들기는 의제 (의제, 궤도 우월성/Orbital Superiority·Meteor Mining·위기 관리/Crisis Management·민간 경비 부대/Private Security Force·시장 조사/Market Research·양자 예측 모델/Quantum Predictive Model·Escalate Vitriol) · 러너에게 태그가 있을 때 → 큰 피해, 매 턴 피해, 점수 추가, 접속한 의제를 기업 점수로 가져가기, 태그 수만큼의 돈이 난다
- 완성하는 순간 때리는 의제 (의제, Show of Force·파일로틱 함정/Philotic Entanglement·Viral Weaponization·Salvo Testing·See How They Run·Armed Intimidation·아제프 프로토콜/Azef Protocol) · 완성하면 → 피해를 준다. Philotic Entanglement는 러너가 훔친 의제 수만큼, Viral Weaponization은 턴 끝에 러너의 손 장수만큼이다
- 러너의 되살리기를 끊는 의제 (의제, 크로노스 프로젝트/Chronos Project·성격 프로파일/Personality Profiles·Cyberdex Sandbox) · 완성하면 → 러너의 버린 더미를 통째로 지우거나, 덱을 뒤지거나 버린 카드를 깔 때 손을 버리게 하거나, 바이러스를 닦을 때마다 돈을 받는다
- 러너의 깔린 카드를 부수는 의제 (의제, 법을 초월하여/Above the Law·중상모략/Character Assassination·Paper Trail·Kimberlite Field·아레스 프로젝트/Project Ares) · 완성하면 → 자원이나 인맥을 버리게 한다. Kimberlite Field는 자기 카드의 값을 치른 만큼 비싼 것을 부순다
- 버린 의제를 몰래 점수로 (의제, 부활/Regenesis·Kingmaking) · 이번 턴 버린 카드가 없으면 버린 더미의 뒷면 의제를, 또는 손의 1점짜리 의제를 → 그대로 점수로 올린다
- 지나간 벽을 다시 만나게 함 (의제, Sisyphus Protocol) · 러너가 켜진 아이스를 지나면 턴마다 한 번 1원이나 손 1장으로 → 같은 아이스를 다시 만나게 한다
- 벽을 껐다 켜며 돈을 버는 의제 (의제, Stegodon MK IV·엘리바가르 분기점/Élivágar Bifurcation) · 침입이 시작될 때 다른 서버의 아이스를 끄면 → 1원을 받고, 그 침입 동안 러너의 쇄빙기가 모두 2씩 약해진다
- 벽 자리를 다시 짜는 의제 (의제, Mandatory Seed Replacement·Lotus Haze) · 완성하면 모든 아이스를 원하는 대로 다시 늘어놓거나 → 표시를 써서 켜진 업그레이드를 다른 서버로 옮긴다
- 한 종류의 벽을 못 깨게 함 (의제, 이례적인 예측/Unorthodox Predictions·암호화된 문/Encrypted Portals·특급 사이버장벽/Superior Cyberwalls·개선된 추적자/Improved Tracers) · 완성하면 고른 종류의 줄이 한 턴 동안 깨지지 않거나 → 한 종류의 벽이 늘 1씩 세다
- 천천히 쌓였다가 한꺼번에 (의제, Sericulture Expansion·Jumon·펌웨어 업데이트/Firmware Updates·꼭두각시 인형사/Puppet Master·아스트로스크립트 파일럿 프로그램/AstroScript Pilot Program·Stoke the Embers) · 완성해 두면 → 턴마다, 침입당할 때마다, 표시를 쓸 때마다 다른 카드에 진척을 얹어 준다. 의제 하나가 다음 의제를 빨리 익힌다
- 클릭을 빼앗는 의제 (의제, 투표기 도입 계획/Voting Machine Initiative·Aggressive Trendsetting·Net Quarantine·Better Citizen Program) · 완성해 두면 → 러너의 클릭을 지우거나, 카드를 부수면 클릭을 내게 하거나, 침입 사건을 쓰면 태그를 준다
- 9번 진척해야 하는 6점 (의제, 정권 장악/Government Takeover·Vulnerability Audit) · 끝내면 거의 이기지만 덱에 든 것만으로도 도난 위험이 큰 점수이거나 → 깐 턴에는 완성할 수 없다
- 피해 자체를 키우는 의제 (의제, 뒷처리꾼/The Cleaners·센티널 디펜스 프로그램/Sentinel Defense Program·칼날들의 집/House of Knives·선조 형상화/Ancestral Imager·자폭 칩/Self-Destruct Chips) · 완성해 두면 → 신체 피해가 1 늘거나, 코어 피해에 피해가 덧붙거나, 침입마다 1씩 찌르거나, 물러날 때 다치게 한다
- 훔치는 값을 진척으로 올림 (의제, 유토피아의 조각/Utopia Fragment·AR-Enhanced Security·Water Monopoly) · 완성해 두면 → 진척이 쌓인 의제일수록 훔치는 값이 오르고, 카드를 부수면 태그, 자원 설치는 1원 비싸진다
- 게임을 이기면 다음 판이 바뀜 (의제, Evidence Collection·Corporate Oversight A) · 이 의제를 점수로 가진 채 이기면 → 새 카드 묶음을 열거나 이 카드를 없앤다. 여러 판을 잇는 구성에서 쓴다
- 손을 돈으로 털어 냄 (의제, Brain Rewiring·조작된 암호화폐 붕괴/Artificial Cryptocrash·장수 혈청/Longevity Serum) · 완성할 때 낸 돈만큼 러너의 손을 덱 밑으로 보내거나, 러너가 7원을 잃거나, 기업이 손을 버리고 버린 더미를 되섞는다 → 한 번에 판을 비운다
- 모든 자산을 광고로 바꿈 (의제, 브랜드 쇄신 팀/Rebranding Team) · 완성하면 모든 자산이 광고 종류를 갖는다 → 광고를 세는 다른 카드가 함께 켜진다

## 4. 지나가는 사람을 줄마다 막고 때리는 벽(아이스)

검색어: 아이스, 방어, 서브루틴, 장벽, 코드 게이트, 보초

- 통과하지 못하게 막는 줄 (아이스, 바닐라/Vanilla·Battlement·거미줄/Spiderweb·에니그마/Enigma) · 러너가 줄(서브루틴)을 깨지 않으면 → 침입이 끝난다. 줄이 여럿이면 깰 때마다 값이 든다. Enigma처럼 클릭까지 하나 지우는 것도 있다
- 진척할수록 두꺼워지는 벽 (아이스, 아이스 벽/Ice Wall·하드리아누스의 장벽/Hadrian's Wall·Masvingo·나무꾼/Woodcutter) · 의제처럼 진척 표시를 올리면 → 세기가 오르거나 "침입 끝" 줄이 늘어난다. 같은 표시를 벽에 쓸지 점수에 쓸지 고르게 된다
- 진척해 두면 싸게 켜는 거대 벽 (아이스, 소행성대/Asteroid Belt·성운/Nebula·오리온자리/Orion·웜홀/Wormhole) · 꺼진 채 진척을 올릴 때마다 → 켜는 값이 3원씩 준다
- 진척 세 개에서 성격이 바뀌는 벽 (아이스, Akhet·Hortum·Mausolus·파로스/Pharos·Colossus) · 진척이 3개 이상이면 → 세기, 피해, 돈, 검색이 한 단계 커진다. Akhet은 줄을 하나만 깰 수 있게 되고 Hortum은 만능 쇄빙기를 막는다
- 진척이 홀수면 종류가 바뀌는 벽 (아이스, 체인즐링/Changeling·라이칸/Lycan·웬디고/Wendigo) · 진척 하나마다 → 벽의 종류가 둘 사이를 오간다. 러너가 가진 열쇠를 비껴간다
- 손패 장수만큼 줄이 있는 벽 (아이스, 아시가루/Ashigaru·IQ) · 기업의 손에 있는 카드마다 → 줄이나 세기가 하나씩 는다
- 러너의 손이 이빨 수 (아이스, 코마이누/Komainu·브레인스톰/Brainstorm·체타나/Chetana) · 만났을 때 러너의 손에 있는 카드마다 → 피해 줄이 하나씩 생기거나, 심리전을 지면 손 장수만큼 다친다. 손을 가득 쥐면 오히려 위험하다
- 시간이 가면 녹는 벽 (아이스, 포위/Envelopment·Sandstone·벌집/Hive) · 턴마다, 만날 때마다, 또는 기업이 점수를 낼수록 → 줄이나 세기가 줄어든다
- 만날수록 강해지는 벽 (아이스, 모래 늪/Quicksand·Oduduwa·반향/Echo) · 만날 때마다 또는 같은 부류의 벽이 켜질 때마다 → 세기나 줄이 늘거나 다른 벽에 진척을 옮겨 준다
- 태그가 있어야 이빨이 나는 벽 (아이스, 파칭코/Pachinko·Data Ward·Capacitor·저항/Resistor·Hydra·정보 과부하/Information Overload·Starlit Knight) · 러너가 태그를 가졌을 때 → 줄이 발동하거나 세기, 줄 수가 태그만큼 는다. Hydra는 태그가 없으면 먼저 태그를 준다
- 통행료를 걷는 문 (아이스, 톨부스/Tollbooth·Endless EULA·Gold Farmer·Paywall·팝업 창/Pop-up Window·Grubber·Loot Box) · 돈을 내지 않으면 → 침입이 끝난다. Endless EULA는 한 줄에 1원씩 여섯 줄이라 깨기보다 내는 편이 쉽다
- 부순 값을 기업이 챙김 (아이스, 집행관/Bailiff·Gold Farmer·팝업 창/Pop-up Window·Congratulations!) · 러너가 줄을 깨거나 만나거나 지나갈 때마다 → 기업이 돈을 얻거나 러너가 잃는다. 뚫려도 남는 벽이다
- 버려서 침입을 끊는 벽 (아이스, Border Control·M.I.C.·Event Horizon) · 켜진 이 벽을 스스로 버리면 → 이미 지나온 뒤라도 침입을 끝낸다. M.I.C.는 클릭을 내면 봐준다
- 위치에 따라 센 벽 (아이스, 메루 마티/Meru Mati·크릭/Crick·구텐베르크/Gutenberg·바티노무스/Bathynomus·튜링/Turing·방책/Palisade·외벽/Curtain Wall) · 본사, 버린 더미, 덱, 원격 서버, 맨 바깥처럼 정해진 자리에 있으면 → 세기가 3쯤 오른다. 어디에 놓을지가 값이다
- 벽이 많을수록 또는 홀로일 때 센 벽 (아이스, Seidr Adaptive Barrier·Surveyor·Scatter Field·관광 가이드/Tour Guide) · 같은 서버의 벽 수나 켜진 자산 수에 따라 → 세기나 줄이 늘고, Scatter Field는 거꾸로 혼자일 때 세다
- 맞는 열쇠가 없으면 막막한 벽 (아이스, 순환/Wraparound·Semak-samun·Hagen) · 장벽 전용 쇄빙기가 깔려 있지 않으면 세기가 7 오르거나, 아예 그것으로만 깨진다 → 준비가 덜 된 초반 러너를 막는다. Hagen은 거꾸로 쇄빙기가 많을수록 약하다
- 만능 열쇠를 벌하는 벽 (아이스, 튜링/Turing·검객/Swordsman·Chiyashi·Conundrum·IP Block·Bulwark) · 무엇이든 깨는 AI 쇄빙기가 있거나 그것을 쓰면 → 깰 수 없거나, 세기가 오르거나, 덱을 버리거나, 태그를 받는다
- 약하게 만들 수 없는 벽 (아이스, 연꽃 밭/Lotus Field·Self-Adapting Code Wall·경비병/Guard·Kessleroid) · 세기를 낮추거나 건너뛰거나 버리는 → 우회로가 통하지 않는다
- 켜지는 순간 한 방 (아이스, 핑/Ping·아네모네/Anemone·Flyswatter·Ablative Barrier·Pulse·파형/Wave·Hafrún·Bumi 1.0) · 이 서버로 침입하는 동안 켜면 → 태그, 피해, 바이러스 청소, 클릭 빼앗기, 카드 찾기, 쇄빙기 하나 봉인이 바로 난다. 미리 켜 두면 손해라 숨겨 둔다
- 상대에게 돈을 주고 힘을 삼 (아이스, Klevetnik·Unsmiling Tsarevna) · 켤 때 러너에게 2원을 주면 → 자원 하나를 꺼 두거나, 줄을 하나만 깨게 한다
- 제 카드를 바쳐 못 깨는 벽 (아이스, Anvil·스타프카/Stavka·Tithonium·궁수/Archer·인포서 1.0/Enforcer 1.0·Biawak) · 다른 카드를 버리거나 점수를 포기하면 → 세기가 오르거나 못 깨게 되거나 켜는 값을 대신한다. Archer는 점수 하나를 버려야만 켜진다
- 시간을 내면 비켜 주는 로봇 (아이스, 일라이 1.0/Eli 1.0·하임달 1.0/Heimdall 1.0·빅토르 1.0/Viktor 1.0·야누스 1.0/Janus 1.0·이치 2.0/Ichi 2.0) · 러너가 쇄빙기 대신 클릭을 내면 → 줄이 깨진다. 1.0은 클릭 1번에 한 줄, 2.0은 클릭 2번에 두 줄이다. 마지막 클릭으로 달리면 위험하다
- 클릭을 내면 물리는 함정 로봇 (아이스, 제드 1.0/Zed 1.0·Zed 2.0·Týr) · 러너가 클릭을 내어 줄을 깬 침입에서만 → 뇌를 다치게 하거나, 기업에게 다음 턴 클릭을 준다. 앞선 로봇과 짝을 이룬다
- 돈으로도 열리는 벽 (아이스, F2P·N-Pot·협상가/Negotiator) · 쇄빙기가 없어도 러너가 → 2~3원을 내고 줄을 하나씩 깬다. F2P는 태그가 있으면 이 길이 막힌다
- 서로의 줄을 물려받는 벽 (아이스, 멀린/Merlin·랜슬롯/Lancelot·갤러해드/Galahad·Loki·모신/Mother Goddess·오리온자리/Orion·라바나 1.0/Ravana 1.0·Mycoweb·우파요가/Upayoga) · 손의 같은 부류를 공개하거나 켜진 다른 벽을 골라 → 그 벽의 줄이나 종류를 가져와 쓴다
- 같은 편이 켜질수록 강해지는 벽 (아이스, NEXT 실버/NEXT Silver·NEXT 브론즈/NEXT Bronze·NEXT 골드/NEXT Gold·NEXT Opal·NEXT Sapphire·NEXT Diamond·Pulse) · 켜진 같은 무리의 벽마다 → 줄, 세기, 피해, 뽑는 장수가 늘고 켜는 값이 준다
- 다음 벽을 무섭게 하는 벽 (아이스, 밑밥/Chum·이나즈마/Inazuma·표시기/Marker·센세이/Sensei·한줄요약/TL;DR·붉은 테이프/Red Tape·인터럽트 0/Interrupt 0) · 침입을 막지 않는 대신 다음에 만나는 벽의 → 세기나 줄이 늘고, 줄이 두 번씩 나거나, 깰 수 없게 된다. 늘어놓는 순서가 전부다
- 러너를 다른 문으로 보내는 벽 (아이스, 셀 포탈/Cell Portal·스사 노오 미코토/Susanoo-no-Mikoto·Mind Game·Mirāju·황소개구리/Bullfrog·Sand Storm) · 줄이 발동하면 → 러너가 서버의 맨 앞이나 버린 더미 앞으로 옮겨지거나, 벽이 러너째 다른 서버로 간다. Mirāju는 거꾸로 줄을 깼을 때 옮긴다
- 스스로 돌아다니는 벽 (아이스, 건설자/Builder·ezaM·Thimblerig·Tributary·Formicary·Metamorph) · 클릭으로, 턴 시작에, 또는 침입이 시작될 때 → 다른 서버로 옮기거나 자리를 바꾼다. Formicary는 러너가 다 통과한 뒤 맨 안쪽에 나타난다
- 손으로 돌아오는 벽 (아이스, 비밀 상자/Himitsu-Bako·Descent) · 1원을 내거나 턴이 시작될 때 → 벽을 손으로 거둔다. 러너가 값을 들여 정찰한 것이 헛일이 된다
- 벽이 벽을 깐다 (아이스, 지뢰 매설기/Minelayer·브란 1.0/Brân 1.0·Bloom·실수/Howler·Tatu-Bola·건축가/Architect·Drafter) · 줄이 발동하면 → 손이나 버린 더미의 벽을 바로 안쪽이나 다른 서버에 깐다. Howler는 로봇을 켰다가 침입이 끝나면 함께 꺼진다
- 종류를 고르는 신화 벽 (아이스, 키메라/Chimera·Lycian Multi-Munition) · 켤 때 장벽, 코드 게이트, 보초 중 고르고 → 턴이 끝나면 꺼진다. 상대에게 없는 열쇠를 골라 매번 돈을 내고 세운다
- 덱에서 만나도 달려드는 벽 (아이스, 고치/Chrysalis·Herald·대천사/Archangel·Sapper) · 러너가 접속해서 이 벽을 보면 → 그 자리에서 만난 것으로 친다. 벽 뒤에 벽이 또 있다
- 버려질 준비가 된 한 번짜리 덫 (아이스, Aimor·데이터 지뢰/Data Mine·실험용 개/Lab Dog·특별 제안/Special Offer·소용돌이/Whirlpool·함정이야!/It's a Trap!·범용 연결 요금/Universal Connectivity Fee) · 싸고 침입을 막지 못하지만 → 덱 3장 버리기, 피해, 장비 파괴, 5원, 물러나기 금지 같은 효과를 한 번 내고 사라진다
- 손에서 써 버려도 되는 벽 (아이스, Descent·Tocsin·Tree Line) · 손에서 공개하고 버리며 클릭과 1원을 내면 → 카드 찾기, 의제를 덱에 되섞기, 벽에 진척 3개 같은 효과를 낸다. 필요 없는 때에도 값을 한다
- 나쁜 평판을 받는 값싼 벽 (아이스, Bulwark·펜리르/Fenris·그림/Grim·벌떼/Swarm·시노비/Shinobi·Piranhas·Valentão·추문 폭로자/Muckraker) · 켜면 나쁜 평판 1을 받는 대신 → 세기나 피해가 값에 비해 크다. Piranhas와 Valentão은 러너의 태그 하나를 지우는 것으로 대신할 수 있다
- 점수를 -1로 만드는 벽 (아이스, Meridian) · 줄이 발동하면 기업이 4원을 받고 침입이 끝나는데 → 러너가 이 벽을 -1점짜리 의제로 가져가면 막지 못한다
- 스스로 부서지는 종이벽 (아이스, 종이 벽/Paper Wall) · 공짜지만 → 모든 줄을 깨면 버려진다
- 침입 뒤 다음 침입까지 막는 벽 (아이스, 엑스칼리버/Excalibur·우로보로스/Uroboros) · 줄이 발동하면 → 러너가 그 턴에 더는 침입하지 못한다
- 들어가긴 해도 빈손이 되게 하는 벽 (아이스, 허드슨 1.0/Hudson 1.0·Holmegaard·SYNC BRE·안셀 1.0/Ansel 1.0·Trebuchet·Vertigo·대역폭/Bandwidth) · 통과는 시키지만 → 볼 수 있는 카드 수를 줄이거나 훔치기와 버리기를 막는다. Vertigo는 클릭을 다 쓰고 온 러너에게만 통한다. Bandwidth는 침입에 성공하면 태그를 도로 지워 준다
- 뽑기와 설치와 돈을 얼리는 벽 (아이스, 출입 통제/Lockdown·Jua·회신요망/RSVP·웬디고/Wendigo·비크람 1.0/Vikram 1.0) · 만나거나 줄이 발동하면 → 그 턴에 뽑기나 설치를, 그 침입 동안 돈 쓰기나 프로그램 쓰기를 못 한다
- 깔린 것을 손이나 덱으로 되돌림 (아이스, Sandman·Owl·셜록 1.0/Sherlock 1.0·Lethe) · 부수지는 않지만 → 깔린 카드를 손, 덱 위, 덱 밑으로 보내 다시 돈과 시간을 쓰게 한다
- 프로그램을 부수는 보초 (아이스, 회전포탑/Rototurret·코브라/Cobra·노포/Ballista·Sorocaban Blade·Hammer·Tribunal·마커스 1.0/Markus 1.0) · 줄마다 → 프로그램이나 장비, 자원을 하나씩 버린다. 러너가 스스로 고르는 것과 기업이 고르는 것이 있고, Hammer는 쇄빙기만은 건드리지 않는다
- 돈을 내거나 부서지거나 (아이스, Event Horizon·페어차일드 1.0/Fairchild 1.0·Bloodletter·Kamali 1.0·벌떼/Swarm) · 줄이 발동하면 → 러너가 돈, 덱 2장, 깔린 카드, 뇌 피해 중 잃을 것을 고른다
- 마음대로 되갚는 덱 긁기 (아이스, Mlinzi) · 줄마다 피해를 입지 않으려면 → 덱 위 2~4장을 버려야 한다. 덱을 다 쓰면 숨이 막히는 러너에게 아프다
- 물러나면 덜 다치는 벽 (아이스, 카루나/Karunā·Lionsmane) · 첫 줄에 피해를 입은 뒤 → 여기서 그만둘 기회를 준다. 더 들어갈지 스스로 정하게 한다
- 못 깨고 나가면 뒤통수 (아이스, Anansi·Kakugo·Cloud Eater·Phoneutria) · 이 벽과의 만남이 끝날 때 → 다 깨지 못했거나 지나갔으면 또 다친다. 줄을 깨도 끝이 아니다
- 열쇠 종류를 맞춰 깨야 하는 벽 (아이스, Virtual Service Agent) · 코드 게이트 전용 쇄빙기로 깨지 않고 지나가면 → 태그를 받는다
- 카드 종류를 알아맞히는 벽 (아이스, Peeping Tom·Engram Flush·Saisentan·역술가/Diviner) · 종류를 하나 대고 러너의 손을 공개하거나 피해로 버려진 카드를 보아 → 맞으면 줄이 늘거나 그 카드를 버리거나 피해가 더 난다. Diviner는 버려진 카드의 값이 홀수면 침입을 끝낸다
- 슬롯머신 벽 (아이스, Slot Machine) · 러너의 덱 위 3장을 공개해 → 같은 종류가 둘이면 3원, 셋이면 진척 3개를 얻는다
- 서로 몰래 돈을 거는 벽 (아이스, 눈송이/Snowflake·황소개구리/Bullfrog·천리안 감시 장치/Clairvoyant Monitor·맘바/Mamba·Konjin·Mganga·아이키/Aiki) · 두 사람이 0~2원을 몰래 내고 다르면 → 침입 끝, 위치 이동, 피해, 다른 벽을 한 번 더 만나기가 일어난다. 같은 액수를 맞히면 러너가 산다
- 돈으로 겨루는 추적 벽 (아이스, 사냥꾼/Hunter·카두세우스/Caduceus·구텐베르크/Gutenberg·유료 고속도로/Turnpike·암살자/Assassin·플레어/Flare) · 기업이 기본 세기에 돈을 더하고 러너가 링크(추적 방어)에 돈을 더해 → 기업이 높으면 태그, 돈, 파괴, 피해가 난다
- 크게 이길수록 크게 (아이스, 처녀자리/Virgo·쌍둥이자리/Gemini·궁수자리/Sagittarius·황소자리/Taurus·포기 서류/Waiver·데이터 하운드/Data Hound) · 추적 세기가 5를 넘기거나 차이가 벌어질수록 → 효과가 한 번 더 나거나 더 비싼 카드를 버린다. 이미 이긴 겨루기에도 돈을 더 건다
- 켤 때 힘을 원하는 만큼 (아이스, 드라코/Dracō) · 켤 때 낸 돈만큼 표시를 얹어 → 그만큼 세진다
- 표시를 모아 아무 때나 씀 (아이스, 데이터 레이븐/Data Raven·염탐꾼/Snoop·맘바/Mamba·Free Lunch·빅토르 2.0/Viktor 2.0) · 줄이 발동할 때 쌓인 힘 표시를 → 나중에 꺼내 태그, 손 버리기, 피해, 돈 빼앗기로 쓴다. 한 번 허용한 대가가 뒤늦게 온다
- 이길 사람이 가까워지면 깨어남 (아이스, Ablative Barrier·Boto·Jaguarundi·Attini·Starlit Knight·N-Pot) · 누구든 점수가 정해진 수(위협 단계) 이상이면 → 숨은 능력이 켜진다. 막판일수록 벽이 세진다
- 돈 차이와 손 차이로 막는 벽 (아이스, 화이트스페이스/Whitespace·데이터 고속도로/Datapike·Valentão·Piranhas) · 러너의 돈이 적거나 기업의 돈이나 손이 더 많으면 → 침입이 끝난다
- 쓰지 않은 기억 공간만큼 다침 (아이스, 대뇌 피질 자물쇠/Cortex Lock) · 프로그램을 덜 깐 러너일수록 → 남은 칸마다 피해 1을 입는다. 초반에 가장 무섭다
- 손패 상한을 흔드는 벽 (아이스, 대뇌 주름 미로/Gyri Labyrinth·수확기/Harvester) · 상한을 2 낮추거나 → 3장을 뽑게 한 뒤 상한까지 버리게 한다. 좋은 손이 흩어진다
- 방금 켰을 때만 센 벽 (아이스, Gatekeeper·스타프카/Stavka·정보 과다/TMI) · 켠 턴에만 세기가 크게 오르거나, 켤 때 추적에 지면 도로 꺼진다 → 놀라게 하는 데 값이 있다
- 러너에게 돈을 주는 센 벽 (아이스, 리틀 엔진/Little Engine·Congratulations!) · 값에 비해 세지만 줄이 발동하면 → 러너도 돈을 받는다
- 기업이 이득을 챙기는 벽 (아이스, 심부름꾼/Errand Boy·Flywheel·마스키로프카/Maskirovka·Vampyronassa·Tapestry·Watchtower·Sleipnir·시로/Shiro) · 막기보다 → 돈, 뽑기, 카드 찾기, 덱 정리를 준다. 러너가 깨지 않으면 침입이 기업을 돕는다
- 일부러 손을 보여 주는 벽 (아이스, 키츠네/Kitsune·Otoroshi) · 기업이 고른 카드에 러너를 억지로 접속시킨다 → 함정 카드를 손이나 서버에 준비해 두고 건넨다
- 선택한 카드로 스스로를 막음 (아이스, Boto·츠루기/Tsurugi) · 기업이 손 1장이나 1원을 써야 → 침입이 끝난다
- 비싼 벽을 나누어 켬 (아이스, 아이빅/Ivik·Reverb·NEXT Diamond) · 켜진 특정 벽이나 꺼진 다른 벽마다 → 켜는 값이 1원씩 준다
- 상대의 도구를 훔쳐 가두는 벽 (아이스, 자석/Magnet) · 켤 때 다른 벽에 붙은 러너의 프로그램 하나를 → 이쪽으로 끌어와 능력을 없앤다
- 들키고 지나갈지 고르는 문 (아이스, Authenticator·유령의 집/Funhouse·데이터 레이븐/Data Raven·Lamplighter) · 태그 1개를 받으면 → 벽을 그냥 지나가거나 침입을 이어 간다. 들키는 값과 깨는 값을 견주게 한다
- 버린 더미를 지우는 벽 (아이스, Hailstorm·Ansel 2.0·Macrophage) · 줄이 발동하면 → 러너의 버린 카드를 게임에서 빼거나 바이러스를 없앤다
- 바이러스를 스스로 키우다 터는 벽 (아이스, Knowledge Seeker) · 만날 때마다 바이러스 표시가 쌓여 3개가 되면 → 모두 청소되고 벽이 꺼진다. 그동안 기업은 덱 위를 정리한다
- 돌아선 손을 전부 맡겨야 통과 (아이스, Loki·Data Loop) · 만날 때 손 2장을 덱 위로 올리거나, 손을 통째로 덱에 섞지 않으면 → 침입이 끝난다
- 태그 받은 러너를 한 번에 무너뜨림 (아이스, Vicsek·Thoth·Doomscroll) · 가진 태그 수만큼 → 피해, 돈 잃기, 태그 두 배가 난다
- 나쁜 평판이 칼이 됨 (아이스, 아이아르에스/Ireress·검문소/Checkpoint) · 기업의 나쁜 평판마다 러너가 1원씩 잃거나 → 평판을 받는 대신 침입에 성공했을 때 피해 3이 뒤따른다
- 지나간 거래 수만큼 (아이스, Blockchain·Logjam) · 버린 더미에 앞면으로 있는 거래 작전이나 카드 종류 수에 따라 → 줄이나 세기가 는다. 쓴 카드가 벽의 재료가 된다
- 의제가 나가면 꺼지는 등불 (아이스, Lamplighter) · 이 서버에서 의제가 완성되거나 도난당하면 → 버려진다

## 5. 덫을 놓고 서버를 지킨다

검색어: 덫, 매복, 접속, 업그레이드, 지역, 침입 끝내기

- 의제인 척하는 진척 덫 (자산, 준벅 프로젝트/Project Junebug·대뇌 오버라이터/Cerebral Overwriter·쐐기풀 암호/Urtica Cipher·유령 지점/Ghost Branch·공격적인 비서/Aggressive Secretary·Neurostasis) · 의제처럼 진척을 올려 두었다가 러너가 접속하면 → 진척 수만큼 피해, 태그, 프로그램 파괴가 난다. 뒷면 카드에 진척이 쌓일수록 의제일 수도 덫일 수도 있다
- 어디서 보든 물리는 덫 (자산·업그레이드, 스네어!/Snare!·쇼크!/Shock!·Breached Dome·Esca·Forced Connection·Tempus·프리섹/Prisec) · 덱이나 손에서 접속해도 → 피해, 태그, 추적, 클릭 빼앗기가 난다. 손이 얇거나 클릭이 없는 채로 침입하기 무서워진다
- 벽 수만큼 센 덫 (자산, 세상의 끝/Edge of World) · 접속하면 3원을 내고 → 그 서버를 지키는 벽마다 뇌 피해 1을 준다. 두껍게 지킨 곳일수록 가짜일 수 있다
- -1점짜리를 받을지 벌을 받을지 (자산, 뉴스 팀/News Team·시큐/Shi.Kyū·Nightmare Archive) · 접속한 러너가 이 카드를 -1점 의제로 가져가거나 → 태그 2개, 피해를 받는다. 승점과 목숨을 맞바꾸게 한다
- 봐 주면 의제가 되는 덫 (자산, 플랜 B/Plan B·False Flag·프랜차이즈 도시/Franchise City·대중의 지지/Public Support·Echo Chamber) · 진척이 쌓인 채 접속당하거나, 진척 7개를 모으거나, 러너가 의제를 보거나, 표시가 다 빠지거나, 클릭 3번을 들이면 → 손의 의제가 완성되거나 이 카드가 점수가 된다. 치우지 않고 두어도 문제가 된다
- 들어온 뒤 다른 카드로 바뀌는 사람 (자산, 토시유키 사카이/Toshiyuki Sakai) · 접속당하면 → 손의 의제나 자산과 바꿔치기하고 진척은 그대로 둔다. 러너는 새 카드를 볼지 말지 다시 정한다
- 한 방에 다 거는 심리전 덫 (자산, 사이킥 역장/Psychic Field) · 접속하거나 들춰 보면 서로 0~2원을 몰래 내고 다르면 → 손 장수만큼 피해를 입는다. 엿보기까지 막는다
- 부수면 상대 점수가 되는 임원 (자산, 디렉터 하스/Director Haas·히로 회장/Chairman Hiro·이사회/The Board) · 매 턴 클릭 하나, 손패 상한 감소, 러너 점수 깎기 같은 큰 힘을 주지만 → 러너가 접속해 버리면 2점짜리가 된다
- 지키지 않을수록 힘을 내는 자산 (자산, 생명윤리 협회/Bio-Ethics Association·클론 참정권 운동/Clone Suffrage Movement·센시 배우 조합/Sensie Actors Union·Hearts and Minds·Front Company·Warm Reception) · 이 서버를 지키는 벽이 하나도 없으면 → 매 턴 피해, 작전 되찾기, 3장 뽑기 같은 더 큰 효과가 난다. 막아서가 아니라 러너가 시간을 써서 치우게 한다
- 치우는 사람을 벌하는 자산 (자산, 적대적 인프라/Hostile Infrastructure·Hostile Architecture·로날드 파이브/Ronald Five·Illegal Arms Factory·Calvin B4L3Y·Vaporframe Fabricator) · 러너가 기업 카드를 버릴 때마다 → 피해, 클릭 손실이 뒤따르거나 기업이 카드를 뽑고 깐다
- 치우는 값을 올림 (자산, 암호화 프로토콜/Encryption Protocol·극한 몰입 촬영 스튜디오/Full Immersion RecStudio·Mahkota Langit Grid·Daniela Jorge Inácio) · 깔린 카드를 버리는 데 드는 돈이 늘거나 → 손 2장을 덱 밑으로 보내야 버릴 수 있다. RecStudio는 안에 카드를 숨길수록 비싸진다
- 문 앞에서 요금을 걷는 업그레이드 (업그레이드, 마네감 비밀 실험실/Manegarm Skunkworks·Reduced Service·Cold Site Server·루르 밸리/Ruhr Valley·Giordano Memorial Field·Cayambe Grid·K. P. Lynn) · 서버에 다가오거나 침입하려면 → 클릭, 돈, 태그를 내야 한다. Giordano는 러너의 점수가 많을수록, Cayambe는 진척된 벽이 많을수록 비싸다
- 침입을 그 자리에서 끝내는 스위치 (자산·업그레이드, 감각적 공허/Anoetic Void·Embolus·Bio Vault·The Red Room·B-1001) · 손 2장, 쌓아 둔 표시, 진척 2개, 러너의 태그 하나를 쓰면 → 침입을 끝낸다. The Red Room과 B-1001은 다른 서버의 침입만 끊는다
- 훔치는 값을 올리는 방 (업그레이드, 물타기/Red Herrings·금고/Strongbox·Ben Musashi) · 이 서버의 의제를 훔치려면 → 돈이나 클릭, 피해를 더 치른다. 러너가 이 카드를 먼저 버려도 그 침입 동안은 값이 남는다
- 훔칠 수 없는 방 (업그레이드, 구 할리우드 그리드/Old Hollywood Grid) · 이 서버의 의제는 → 러너가 같은 의제를 이미 가졌을 때만 훔칠 수 있다
- 털어 간 뒤에 태그 (업그레이드, AMAZE 어뮤즈먼트/AMAZE Amusements·Overseer Matrix) · 이 서버에서 의제를 훔치거나 카드를 버리면 → 태그가 붙는다. 이 카드를 버려도 그 침입에는 효과가 남는다
- 성공으로 치지 않는 침입 (업그레이드, 크리지움 그리드/Crisium Grid·Flagship) · 이 서버 침입은 들어가도 "성공"이 되지 않는다 → 침입 성공을 조건으로 삼는 러너 카드가 모두 헛돈다
- 마지막에 심리전 하나 (업그레이드, 변덕쟁이 니세이/Caprice Nisei·Letheia Nisei·Adrian Seis·마커스 배티/Marcus Batty) · 벽을 다 지나도 0~2원을 몰래 내어 다르면 → 침입이 끝나거나 처음 벽부터 다시 하거나 볼 카드가 바뀐다. 돈이 많아도 늘 지나가지 못한다
- 나만 보고 가게 하는 경비 (업그레이드, 애쉬 2X3ZB9CY/Ash 2X3ZB9CY) · 침입이 성공하면 추적을 걸어 이기면 → 러너는 이 카드 말고는 접속하지 못한다
- 침입 자체를 못 하는 땅 (업그레이드, 격리 구역/Off the Grid) · 이 원격 서버에는 침입할 수 없고 → 러너가 본사 침입에 성공하면 이 카드가 버려진다. 지켜야 할 곳이 본사로 옮겨 간다
- 지나간 벽 앞으로 되돌림 (업그레이드, Code Replicator·쌍둥이자리/The Twins·Ganked!) · 이 카드를 버리거나 손의 같은 벽을 버리면 → 러너가 방금 지난 벽을 다시 만난다
- 다가오는 벽을 바꿔치기 (업그레이드, 미도리/Midori·Mitra Aman·뭄바드 시티 그리드/Mumbad City Grid·Daruma) · 러너가 벽에 다가오거나 지나갈 때 → 손이나 버린 더미의 벽, 다른 자리의 카드와 바꾼다. 정찰해 둔 정보가 낡아 버린다
- 서버를 통째로 터뜨림 (업그레이드, 자폭/Self-destruct) · 침입 중에 이 원격 서버의 카드를 모두 버리면 → 버린 장수만큼의 추적으로 피해 3을 준다
- 잠든 로봇을 깨워 마지막 벽으로 (업그레이드, 각성 센터/Awakening Center) · 로봇 벽을 이 카드 위에 공짜로 올려 두었다가 러너가 다 통과하면 → 7원 싸게 켜서 마주치게 하고 침입이 끝나면 버린다
- 클릭이 끝난 러너를 노림 (업그레이드, 라이언 나이트/Ryon Knight·Mr. Hendrik·하인라인 그리드/Heinlein Grid·Mason Bellamy·Manta Grid) · 러너에게 클릭이 없거나 클릭을 쓰면 → 뇌 피해, 가진 돈 전부, 추가 클릭 손실이 난다. 마지막 클릭 침입이나 로봇 벽에 클릭 내기가 위험해진다
- 서버에 붙는 지역 (업그레이드, 샌샌 시티 그리드/SanSan City Grid·아마존 공업 지구/Amazon Industrial Zone·브레이커 베이 그리드/Breaker Bay Grid·네오도쿄 그리드/NeoTokyo Grid·호쿠사이 그리드/Hokusai Grid·La Costa Grid·Tranquility Home Grid) · 서버마다 지역은 하나만 둘 수 있고 → 완성에 드는 진척 -1, 켜는 값 할인, 매 턴 진척, 침입마다 피해처럼 그 자리에만 규칙을 더한다
- 한 서버에 거꾸로 손님을 부름 (업그레이드, Mwanza City Grid·Bandelier Grid) · 침입한 러너가 카드를 3장 더 보게 하지만 → 본 장수마다 기업이 2원을 받는다. 덫이 많은 손일수록 좋다
- 버린 더미의 벽을 빌림 (업그레이드, Nanisivik Grid) · 러너가 다가오면 버린 더미의 뒷면 벽을 뒤집어 → 그 줄 하나를 발동한다
- 벽을 태워 한 줄을 반드시 (업그레이드, ZATO City Grid) · 이 서버의 벽을 만날 때 → 벽을 버리는 대신 고른 줄 하나를 깨기 전에 곧장 낸다
- 깨질 뻔한 줄을 지킴 (업그레이드, 티르의 손/Tyr's Hand) · 로봇 벽의 줄이 깨지려는 순간 켜고 버리면 → 깨지 못하게 막는다
- 지키는 벽 전체를 돕는 방 (업그레이드, 경험적인 데이터/Experiential Data·Helheim Servers·기업의 분쟁 중재자/Corporate Troubleshooter·미드웨이 스테이션 그리드/Midway Station Grid·Isaac Liberdade) · 이 서버의 벽마다 → 세기가 오르거나, 손을 버린 만큼 오르거나, 줄을 깰 때마다 러너가 1원을 더 낸다
- 턴마다 자리를 옮기는 경비 (업그레이드, Vovô Ozetti·Isaac Liberdade·The Holo Man·Mercia B4LL4RD·조지아 에밀리요브/Georgia Emelyov) · 턴이 끝나거나 돈을 내면 → 다른 서버로 옮겨 다닌다. 지켜야 할 곳에 맞춰 붙는다
- 러너의 다른 능력을 끄는 거리 (업그레이드, 나비 뭄바이 시티 그리드/Navi Mumbai City Grid·언더웨이 그리드/Underway Grid·포트 앤슨 그리드/Port Anson Grid·Signal Jamming) · 이 서버에서는 → 쇄빙기 아닌 능력을 못 쓰거나, 벽을 건너뛰거나 엿보지 못하거나, 물러나려면 프로그램을 버리거나, 카드를 깔 수 없다
- 이긴 침입에서 열쇠를 되돌림 (업그레이드, 도깨비불/Will-o'-the-Wisp) · 침입에 성공하면 이 카드를 버려 → 그때 쓴 쇄빙기 하나를 덱 밑으로 보낸다
- 깨끗이 깨도 대가 (업그레이드, Fractal Threat Matrix·밸리 그리드/Valley Grid·Henry Phillips) · 벽의 줄을 다 깨거나 깰 때마다 → 러너의 덱 2장이 버려지거나 손패 상한이 줄거나 기업이 돈을 번다
- 바깥 돈을 쓰면 폭발 (업그레이드, Shackleton Grid) · 침입 중에 러너가 지갑이 아닌 카드 위의 돈을 쓰면 → 턴에 한 번 피해 4를 준다
- 다치거나 돌아가거나 (업그레이드, Black Level Clearance) · 침입이 성공하면 → 러너는 뇌 피해 1을 입거나 물러나야 하고, 물러나면 기업이 5원과 카드를 얻는다
- 침입하려면 점수를 버려야 함 (업그레이드, Hired Help) · 이 서버에 침입하려면 → 훔친 의제 1장을 버려야 한다. 그 턴 본사에 먼저 성공했으면 면제된다

## 6. 벽을 여는 열쇠마다 값이 다르다

검색어: 쇄빙기, 열쇠, 세기, 건너뛰기, 은신

- 종류마다 맞는 열쇠 (쇄빙기, 부식제/Corroder·고르디우스의 검/Gordian Blade·닌자/Ninja) · 장벽, 코드 게이트, 보초마다 깨는 도구가 따로 있고 → 세기를 벽만큼 올린 뒤 줄마다 돈을 내어 깬다. 열쇠 셋을 다 찾을 때까지가 러너의 약점이다
- 무엇이든 여는 만능 열쇠 (쇄빙기, 크립시스/Crypsis·하루살이/Mayfly·알파/Alpha·먹보/Eater·나이트/Knight·브라만/Brahman) · 벽 종류를 가리지 않지만 → 쓸 때마다 표시가 줄거나, 침입 뒤 버려지거나, 맨 바깥 벽만 되거나, 접속을 못 하게 되거나, 다른 프로그램이 덱으로 돌아간다
- 손을 태워 깨는 열쇠 (쇄빙기, 파우스트/Faust·끝없는 굶주림/Endless Hunger·Audrey v2) · 돈 대신 → 손의 카드나 깔린 카드를 버려 줄을 깬다. 카드를 많이 뽑는 덱이 곧 부자가 된다
- 딱 맞는 세기만 여는 열쇠 (쇄빙기, 아트만/Atman) · 깔 때 낸 돈만큼 세기가 정해지고 → 세기가 정확히 같은 벽만 깬다. 상대 벽의 세기를 맞추거나 바꾸는 카드와 묶는다
- 깔 때 정해지는 힘 (쇄빙기, 오버마인드/Overmind·프로펠러/Propeller·케르베로스 "레이디" H1/Cerberus "Lady" H1·리볼버/Revolver) · 놓을 때 받은 표시만큼만 깨거나 세진다 → 다 쓰면 다시 깔 길을 찾아야 한다
- 저금해서 쓰는 열쇠 (쇄빙기, Mammon·다윈/Darwin·God of War·학습 지침/Study Guide·고압/Hyperbaric) · 턴 시작에 돈이나 태그를 넣어 표시를 쌓아 → 힘으로 쓴다. Mammon은 턴 끝에 남은 표시가 사라진다
- 쓸수록 자라는 열쇠 (쇄빙기, 네퍼/Nfr·Sūnya·눈덩이/Snowball·Curupira·비기못/Begemot·Rising Tide) · 벽을 다 깰 때마다, 다친 만큼, 버린 같은 종류만큼 → 세기가 오른다
- 판에 깔린 것에 비례하는 열쇠 (쇄빙기, Maven·제대/Echelon·통합/Unity·Na'Not'K·Adept·Tremolo) · 깔린 프로그램, 쇄빙기, 벽, 남는 기억 공간, 몸에 심은 장비 수만큼 → 세지거나 싸진다
- 손이 비어야 센 열쇠 (쇄빙기, Cradle) · 손의 카드마다 → 세기가 1씩 준다
- 버린 더미에서 튀어나오는 열쇠 (쇄빙기, 종이 클립/Paperclip·블랙 오케스트라/Black Orchestra·MKUltra) · 맞는 벽과 만나는 순간 → 버린 더미에서 바로 깔린다. 일부러 버려 두면 깔 클릭이 안 든다
- 한 번은 그냥 지나가는 열쇠 (쇄빙기, Abagnale·Demara·Lustig·팜 파탈/Femme Fatale·Afterimage) · 이 카드를 버리거나 정해 둔 벽에 돈을 내면 → 깨지 않고 건너뛴다
- 깨고 나서 벽을 끈다 (쇄빙기, 페레그린/Peregrine·골든/Golden·Saker·안쿠사/Ankusa·Flashbang) · 다 깬 벽을 → 손으로 거두게 하거나 꺼 버린다. 쇄빙기는 손으로 돌아오기도 한다. 기업은 다시 켜는 값을 또 낸다
- 깨면서 자리를 바꿈 (쇄빙기, Inversificator·Sipa) · 다 깬 벽을 턴마다 한 번 → 다른 벽과 자리를 바꾼다
- 깨면 돈이 되거나 상대가 돈을 벎 (쇄빙기, Bukhgalter·Makler·Amina·Tycoon) · 다 깨면 2원을 받거나 기업이 1원을 잃고 → Tycoon은 싸게 깨는 대신 기업에게 2원을 준다
- 벽 종류를 내 열쇠에 맞춤 (쇄빙기·프로그램·사건, Engolo·Laamb·그림붓/Paintbrush·땜질/Tinkering·Pelangi·Egret·Chromatophores) · 돈이나 표시로 만난 벽에 종류를 더해 → 가진 열쇠 하나로 연다
- 은신 돈으로만 움직이는 열쇠 (쇄빙기, 스위치 블레이드/Switchblade·단검/Dagger·굴절망원경/Refractor·후디니/Houdini·블랙캣/BlacKat·다이 V/Dai V·Penrose) · 정해진 은신 카드 위의 돈을 써야 → 싸게 많이 깨거나 세기가 크게 오른다. 보통 돈으로는 거의 못 쓴다. Cloak, Mantle, Ghost Runner 같은 카드가 그 돈을 준다
- 장소가 정해진 열쇠 (쇄빙기, 사이버-사이퍼/Cyber-Cypher·여권/Passport·돌파/Breach·가명/Alias·Tunnel Vision·Umbrella) · 고른 서버, 중앙 서버, 이번 턴의 표적, 붙은 프로그램이 있는 벽에만 → 쓸 수 있는 대신 값이 싸다
- 깐 날이 제일 좋은 열쇠 (쇄빙기, Euler·Gauss·Penrose·Living Mural) · 깐 턴에만 → 공짜로 깨거나 세기가 크게 오른다. 되까는 덱과 어울린다
- 한 침입 동안만 쓰는 열쇠 (쇄빙기, 요정/Faerie·Flechettes·카멜레온/Chameleon·데우스 X/Deus X·명사수/Sharpshooter·대못/Spike) · 한 번 쓰면 버려지거나 손으로 돌아온다 → Chameleon은 깔 때마다 종류를 새로 고른다
- 한 벽에서만 싼 열쇠 (쇄빙기, 몽구스/Mongoose) · 한 침입에 벽 하나만 깰 수 있는 대신 → 값이 싸다
- 침입에 성공한 턴에 싸지는 열쇠 (쇄빙기, 카르멘/Carmen·마르자나/Marjanah·Boi-tatá·상부상조/Mutual Favor) · 그 턴에 이미 성공했거나 내 카드를 버렸으면 → 깔거나 쓰는 값이 준다. 약한 곳을 먼저 두드린다
- 끝내지만 못하게 하는 열쇠 (쇄빙기, Banner) · 줄은 그대로 나지만 → "침입 끝"만 듣지 않게 된다
- 세기 0인 벽만 녹이는 열쇠 (쇄빙기, 웜/Wyrm·The Tungsten Tailor·Arruaceiras Crew) · 벽의 세기를 돈으로 깎아 0이 되면 → 깨거나 부수거나 돈을 받는다
- 바이러스로 여는 열쇠 (쇄빙기, Musaazi·Yusuf·Aumakua·크립시스/Crypsis) · 침입에 성공하거나 보고 그냥 나올 때마다 바이러스 표시가 쌓여 → 세기나 깨는 횟수가 된다. 기업이 바이러스를 닦으면 처음부터다
- 세기 5 이상만 부수는 도구 (프로그램, D4v1d·아고라/Aghora·사디요자타/Sadyojata) · 거대한 벽, 비싼 벽, 종류가 셋 이상인 벽에만 → 통한다. 상대가 크게 지을수록 좋아진다
- 다른 열쇠를 삼킨 열쇠 (쇄빙기, Baba Yaga·Matryoshka) · 쇄빙기를 이 위에 얹어 그 능력을 모두 쓰거나 → 같은 카드를 겹쳐 얹은 만큼 줄을 깬다
- 데바끼리 자리를 바꿈 (쇄빙기, 아고라/Aghora·사디요자타/Sadyojata·바마데바/Vamadeva) · 2원으로 손의 다른 데바와 바꾼다 → 침입 중에 상황에 맞는 열쇠로 갈아 낀다
- 벽에 직접 붙는 열쇠 (쇄빙기, Slap Vandal·Ika·나이트/Knight·보툴루스/Botulus) · 한 벽에 붙어 → 그 벽만 깬다. Botulus는 턴마다 공짜 깨기가 하나씩 쌓인다
- 열쇠에 덧붙이는 장비 (장비, Adjusted Matrix·Dedicated Processor·공룡/Dinosaurus·GAMEDRAGON™ Pro·Flame-out·개인적인 개조/The Personal Touch) · 쇄빙기 하나에 붙어 → 만능으로 바꾸거나 세기를 올리거나 올린 세기가 침입 끝까지 간다. Flame-out은 9원을 주지만 쓴 턴에 프로그램이 타 버린다
- 부분만 깨는 비상 도구 (장비·자원·프로그램, 갈고리/Grappling Hook·Gbahali·Kongamato·Boomerang·Poison Vial·e3 피드백 임플란트/e3 Feedback Implants·인듀어런스호/Endurance) · 카드를 버리거나 표시를 써서 → 줄 하나만 남기고 다 깨거나, 마지막 줄만, 또는 이미 하나 깬 벽의 나머지를 깬다
- 클릭으로 깨는 지시문 (자원, 끊임없이 런하라/Always Be Running) · 매 턴 첫 클릭을 반드시 침입에 써야 하는 대신 → 클릭 2번으로 줄 하나를 깬다
- 벽의 "만났을 때"를 끊음 (자원·장비, 사냥터/Hunting Grounds·AirbladeX (JSRF Ed.)·Hush·Tsakhia "Bankhar" Gantulga) · 턴에 한 번이나 표시로 → 만났을 때 능력을 막거나 벽의 능력을 지운다. Tsakhia는 고른 서버의 첫 벽이 하는 일을 모두 피해 1로 바꾼다
- 건너뛰기 (사건·자원·프로그램, 내부자 범행/Inside Job·페인트/Feint·S-Dobrado·박음질/Backstitching·Charlatan·Logic Bomb·Malandragem·Laser Pointer) · 만난 벽을 깨지 않고 지나간다 → 정해진 벽이나 표적 서버, 약한 벽에만 되거나, 남은 클릭을 모두 버려야 한다

## 7. 바이러스와 붙는 프로그램이 시간을 먹고 자란다

검색어: 바이러스, 기억 공간, 트로이 목마, 청소, 기생

- 쌓아 두고 기다리는 바이러스 (프로그램, 발효기/Fermenter·배양액/Medium·신경 작용제/Nerve Agent·데이터서커/Datasucker·출혈/Hemorrhage·전선관/Conduit·배양기/Incubator) · 턴마다 또는 침입 성공마다 표시가 쌓여 → 더 많은 접속, 돈, 벽 약화, 손 버리기로 바뀐다. 기업은 클릭 셋을 들여 한꺼번에 지울 수 있어 시간을 빼앗긴다
- 벽을 갉아 무너뜨리는 바이러스 (프로그램, 기생충/Parasite·Chisel·Trypano·신경 안정제/Tranquilizer) · 벽에 붙어 표시가 쌓일수록 세기가 줄고 → 0이 되거나 정해진 수가 되면 벽이 버려지거나 꺼진다
- 지워지면 함께 사라지는 바이러스 (프로그램, 혈전/Clot·흡혈 장어/Lamprey·eXer·디완/Diwan·Tapwrm·참진드기/Ixodidae·Physarum Entangler·Heliamphora) · 켜져 있는 내내 상대를 옥죄지만 → 기업이 청소하면 버려진다. Clot은 깐 턴에 의제를 완성하지 못하게 한다. Heliamphora는 사라지며 손 2장을 데려간다
- 의제의 값을 올리는 바이러스 (프로그램·자원, 차카나/Chakana·정보원/The Source·교통 체증/Traffic Jam) · 덱 침입에 세 번 성공하거나 이 카드가 있으면 → 모든 의제에 진척이 1개 더 든다
- 접속한 것을 태우는 바이러스 (프로그램, 임프/Imp·묘지기/Gravedigger·Consume·Friday Chip·Reaver) · 표시를 써 버릴 수 없는 카드도 버리거나 → 상대 카드가 버려질 때마다 표시가 쌓여 돈과 덱 긁기가 된다
- 바이러스끼리 돕는 카드 (프로그램·장비·자원, 하이브마인드/Hivemind·원종/Progenitor·바이러스 배양지/Virus Breeding Ground·Knobkierie·그리모어/Grimoire·요리책/Cookbook·서지/Surge·Contaminate) · 한 카드의 표시를 모두의 표시로 치거나, 놓을 때마다 하나 더 얹거나, 청소에서 하나를 지킨다
- 청소당하면 보상 (장비·자원, Acacia·고름/Fester) · 기업이 바이러스를 닦으면 → 지워진 수만큼 돈을 벌거나 기업이 2원을 잃는다
- 벽에 붙어 이익을 빼는 프로그램 (프로그램, Pichação·Kyuban·Saci·Stowaway·Flux Capacitor·Monkeywrench) · 붙은 벽을 지나거나, 켜고 끌 때, 그 서버에 성공할 때 → 클릭, 돈, 충전을 받는다. 상대 벽이 내 우물이 된다
- 판 위를 말처럼 걷는 프로그램 (프로그램, 비숍/Bishop·폰/Pawn·룩/Rook·나이트/Knight·딥 레드/Deep Red) · 체스 말처럼 정해진 규칙으로 벽에서 벽으로 옮겨 다니며 → 벽을 약하게 하거나 켜는 값을 올린다. Pawn이 끝까지 가면 다른 말로 바뀐다
- 프로그램을 품는 프로그램 (프로그램, 진/Djinn·레프리컨/Leprechaun·셰헤라자드/Scheherazade·Dhegdheer·원종/Progenitor) · 얹은 프로그램은 기억 공간을 먹지 않는다 → 얹는 값을 깎거나(Dhegdheer) 얹을 때 돈을 준다(Scheherazade)
- 기억 공간을 늘리는 장비 (장비, 아카마츠 메모리 칩/Akamatsu Mem Chip·에코마인드/Ekomind·메모리 조각/MemStrips·Q-결맞음 칩/Q-Coherence Chip·두뇌 칩/Brain Chip) · 깔 수 있는 프로그램 양이 는다 → Ekomind는 손 장수가 곧 용량이고, Q-Coherence Chip은 프로그램이 하나라도 버려지면 함께 사라진다
- 파괴를 막는 대역 (프로그램·자원, LLDS 에너지 조절기/LLDS Energy Regulator·희생용 구조물/Sacrificial Construct·희생양/Fall Guy·Dummy Box·조짐/Harbinger) · 깔린 카드가 버려질 때 → 대신 버려지거나 손 1장으로 막는다. Harbinger는 버려지면 뒷면으로 남아 자리를 지킨다

## 8. 침입의 순서와 결과를 바꾼다

검색어: 침입, 접속, 본사, 덱, 버린 더미, 엿보기, 성공

- 더 깊이 들여다보는 침입 (사건, 조물주의 눈/The Maker’s Eye·탐문수사/Legwork·탈옥/Jailbreak·Deep Data Mining·Finality·Tailgate) · 덱이나 본사에 성공하면 → 카드를 1~4장 더 본다. 남는 기억 공간, 뇌 피해, 본사 벽 수가 값이나 장수를 정한다
- 늘 한 장 더 보는 장비 (장비, HQ 인터페이스/HQ Interface·R&D 인터페이스/R&D Interface·도크랜드 통행증/Docklands Pass·The Gauntlet·WAKE Implant v2A-JRJ·Rotary·Severnius Stim Implant) · 들어갈 때마다 더 본다 → 깬 벽 수, 본사 성공 횟수, 태그, 버린 손이 장수를 정하기도 한다
- 허탕 친 침입을 저금함 (자원·장비, 윤회의 수레바퀴/The Turning Wheel·Mind's Eye·쌍정/The Twinning·Kasi String·The Back) · 의제를 못 훔치거나 정해진 일을 할 때마다 표시가 쌓여 → 나중에 한 번에 더 보거나, 의제 점수 1점이 된다
- 세 중앙 서버를 다 두드린 턴의 상 (사건·장비, 아포칼립스/Apocalypse·Encore·악명/Notoriety·딥 다이브/Deep Dive·Exploit·퀘스트 완료/Quest Completed·Jeitinho·The Wizard’s Chest) · 한 턴에 본사, 덱, 버린 더미 침입에 모두 성공해야 → 기업 카드를 모두 버리거나, 한 턴을 더 하거나, 1점을 얻거나, 덱 8장 중 골라 본다. Jeitinho는 그런 턴을 세 번 만들면 이긴다
- 들어가는 대신 돈을 훔침 (사건, 계좌 빼돌리기/Account Siphon·Diversion of Funds·흡혈/Vamp·Transfer of Wealth) · 본사 침입에 성공해 카드를 안 보는 대신 → 기업의 돈을 없애고 내가 번다. 태그가 따라온다. 돈이 없는 기업은 벽을 켜지 못한다
- 들어가는 대신 손을 망침 (사건, 악의적인 파괴/Wanton Destruction·CBI 습격/CBI Raid·차스투쉬카/Chastushka·Embezzle·Burner·Glut Cipher·대중을 두려워하라/Fear the Masses) · 접속을 포기하면 → 클릭 수만큼 손을 버리게 하거나, 손을 모두 덱 위로 올리거나, 몇 장을 골라 버리게 한다
- 들어가는 대신 덱을 만짐 (사건·프로그램·장비, 인덱싱/Indexing·열쇠 구멍/Keyhole·Stargate·아날로그를 꿈꾸는 자/Analog Dreamers·Cataloguer·Equivocation·과시/Showing Off·Khusyuk·Top Hat) · 덱에 성공하고 접속 대신 → 위 5장의 순서를 정하거나, 하나를 버리거나, 밑에서부터 보거나, 다섯 장 중 하나를 고른다
- 들어가는 대신 방을 통째로 날림 (사건·자원, 특이점/Singularity·Because I Can·불을 붙여라!/Light the Fire!) · 원격 서버에 성공하고 접속하지 않으면 → 그 안의 카드를 모두 버리거나 덱에 섞는다. 덫을 밟지 않는다
- 들어가는 대신 다른 이득 (사건·자원, 에셔/Escher·탐사 놀이/Exploratory Romp·정치적 그래피티/Political Graffiti·은행털이/Bank Job·보안 테스팅/Security Testing·회수 런/Retrieval Run·Reboot) · 접속을 포기하고 → 모든 벽을 다시 늘어놓거나, 진척 3개를 지우거나, 의제 점수를 깎거나, 돈을 챙기거나, 버린 프로그램을 공짜로 깐다
- 뒷문으로 들어가 다른 방에 나옴 (프로그램·사건·자원, 잠입용 문 베타/Sneakdoor Beta·Maintenance Access·Baker·Beatriz Friere Gonzalez·Eru Ayase-Pessoa·Sneakdoor Prime A·Divide and Conquer) · 벽이 얇은 버린 더미로 침입해 → 성공한 순간 본사나 덱으로 바뀐다. 기업은 모든 문을 지켜야 한다
- 침입 중에 길을 옮김 (프로그램·자원, 카피캣/Copycat·서퍼/Surfer·Slipstream) · 지난 벽과 같은 벽, 바로 앞뒤 벽, 같은 순서의 벽으로 → 자리를 옮겨 다른 서버에서 이어 간다
- 한 방에 다 쓰는 돈 (사건, 스팀핵/Stimhack·오버클럭/Overclock·Cold Read·Aircheck·Concerto) · 그 침입에만 쓸 수 있는 돈을 크게 준다 → Stimhack은 끝나면 뇌 피해, Cold Read는 쓴 프로그램 하나를 버린다
- 벽을 켜지 못하게 하는 침입 (사건·장비·자원, 협박/Blackmail·사이버 위협/Cyber Threat·EMP 장치/EMP Device·DDoS·Interdiction·Careful Planning) · 그 침입이나 턴 동안 → 기업이 벽이나 방어 카드를 켜지 못한다. Blackmail은 기업에 나쁜 평판이 있어야 한다
- 벽 켜는 값을 올림 (사건·자원·장비, 수비 방해/Running Interference·가벼운 발걸음/Tread Lightly·뇌물/Bribery·이상향/Xanadu·헤르난도 코르테즈/Hernando Cortez·코르테즈 칩/Cortez Chip·사회 공학/Social Engineering) · 켜려면 두 배, 3원, 줄 수만큼 더 내게 한다 → 기업의 돈이 마르면 벽이 꺼진 채 뚫린다. Social Engineering은 켜면 그 값을 내가 받는다
- 켠 벽을 도로 끔 (사건·장비·자원, 긴급 정지/Emergency Shutdown·Leave No Trace·Exploit·Rubicon Switch·Maxwell James·“Baklan” Bochkin·Window of Opportunity) · 켜는 데 든 돈을 헛것으로 만든다 → 본사 침입 성공, 그 침입에서 새로 켠 벽, 쌓은 표시가 조건이 된다
- 벽을 부숨 (사건·장비·자원, 포크질/Forked·나이프질/Knifed·숟가락질/Spooned·Hippo·사냥감/Prey·광란의 런/Run Amok·크라켄/Kraken·En Passant·Climactic Showdown) · 다 깨거나 지난 벽, 막 켜진 벽을 → 버리게 한다. Prey는 벽의 세기만큼 내 카드를 버려야 한다. Climactic Showdown은 기업이 벽을 버리지 않으면 더 본다
- 실패해도 다시 (사건·장비, Always Have a Backup Plan·Shred·Lucky Charm·Raindrops Cut Stone·Möbius·데이터 누출/Data Breach) · 침입이 막히면 막은 벽을 건너뛰고 다시 가거나, 끝내기를 막거나, 맞은 줄만큼 카드를 뽑거나, 성공하면 한 번 더 간다
- 침입 하나로 두 번 (사건·장비·자원, 도플갱어/Doppelgänger·Trick Shot·Marathon·Hannah "Wheels" Pilintra·The Masque B·잿더미 밖으로/Out of the Ashes·잭 싱클레어/Jak Sinclair) · 침입 성공 뒤나 턴 시작에 → 클릭 없이 또 침입한다. Jak Sinclair는 그 침입에 프로그램을 못 쓴다
- 성공할 때마다 벎 (장비·자원·사건, 데스페라도/Desperado·크레딧 깎이/Pennyshaver·테무진 계약/Temüjin Contract·치부/Dirty Laundry·레드 팀/Red Team·Side Hustle·Bravado·고배당 작업/High-Stakes Job) · 침입 성공마다 돈을 받는다 → 얇은 곳을 여러 번 두드리게 한다. Bravado는 지난 벽마다 더 준다
- 안에서 만난 카드를 훔쳐 둠 (프로그램·장비·자원, Cupellation·Detente·영화 평론가/Film Critic) · 접속한 카드를 이 위에 가두었다가 → 더 볼 때 쓰거나 나중에 훔친다. Film Critic은 "접속하면" 능력과 훔치는 값을 피한다
- 본 카드를 없앰 (사건·장비·자원, 파괴적인 런/Demolition Run·By Any Means·육식동물/Carnivore·살세트 빈민가/Salsette Slums·Watch the World Burn·Gourmand·신용 폭락/Credit Crash) · 공짜로나 손, 피해, 값을 치르고 버린다 → Watch the World Burn은 그 뒤로 같은 이름을 볼 때마다 게임에서 뺀다
- 훔친 턴에만 되는 것 (사건, Mad Dash·Reprise·크라켄/Kraken·"평등을 통한 자유"/"Freedom Through Equality"·시민에게 힘을/Power to the People) · 의제를 훔치면 → 이 카드도 1점이 되거나, 한 장을 되돌리거나, 큰돈을 받는다. Mad Dash는 못 훔치면 다친다
- 이름을 불러 바로 훔침 (자원, Whistleblower) · 침입에 성공했을 때 버리고 카드 이름을 대면 → 그 의제를 다음에 볼 때 값을 무시하고 훔친다
- 안 켜진 카드를 들춰 봄 (사건·프로그램·장비, 잠입/Infiltration·위성 업링크/Satellite Uplink·밀고자/Snitch·GPI 넷 도청기/GPI Net Tap·주행중 총격/Drive By·Falsified Credentials·Spot the Prey·블랙가드/Blackguard) · 뒷면 카드의 앞을 본다 → 버리거나, 종류를 맞혀 돈을 받거나, 그대로 침입한다. Blackguard는 보인 카드를 기업이 돈 있는 한 켜게 만든다
- 상대 덱과 손을 엿봄 (사건·자원·프로그램, 경영진 도청/Executive Wiretaps·진실을 갈구하라/Find the Truth·붉은 드레스의 여자/Woman in the Red Dress·글로벌섹 비밀 정보 사용 허가/Globalsec Security Clearance·버그/Bug·깊은 생각/Deep Thought·전문 스케줄 분석자/Expert Schedule Analyzer) · 침입 전에 → 볼 만한 것이 있는지 안다
- 기업이 둘로 나누고 러너가 고름 (사건, 정보 감별/Information Sifting) · 본사에 성공하면 기업이 손을 뒷면으로 두 무더기로 나누고 → 러너가 한쪽을 모두 본다
- 기업에게 억지로 뽑게 함 (사건·장비·프로그램, SYN Attack·피스크 투자 세미나/Fisk Investment Seminar·Polyhistor·Equivocation·에덴의 파편/Eden Shard) · 상대 손을 넘치게 해 → 의제가 드러나고 덱이 빨리 마른다. 기업은 뽑을 덱이 없으면 진다
- 기업이 스스로 버릴 두 장을 고름 (사건·자원·장비·프로그램, 차스투쉬카/Chastushka·아브구스티나 이바놉스카야/Avgustina Ivanovskaya·Cacophony·Time Bomb·골수/Marrow·Nga) · 기업이 손이나 덱 위에서 정해진 장수를 골라 버린다 → 모르고 버린 덱 위에 의제가 있을 수 있어 기업이 괴롭다
- 접속하지 않은 방에서 한 장 (사건·자원, 바늘구멍 스레딩/Pinhole Threading·갱의 증표/Gang Sign·레이몬드 플린트/Raymond Flint·하데스의 파편/Hades Shard·Counter Surveillance) · 다른 서버의 카드를 보거나, 기업이 점수를 내거나 평판을 받을 때 본사를 본다 → Counter Surveillance는 태그 수만큼 돈을 내고 그만큼 본다
- 이번 턴의 표적 (자원·장비·사건·쇄빙기, 카르페 디엠/Carpe Diem·비르투오소/Virtuoso·Info Bounty·박음질/Backstitching·Tunnel Vision) · 매 턴 중앙 서버 하나가 무작위로 표적이 되고 → 그곳에서만 돈, 추가 접속, 건너뛰기가 된다

## 9. 돈을 버는 길마다 약점이 있다

검색어: 돈, 크레딧, 수입, 저축, 나쁜 평판, 거래

- 곧장 받는 돈 (작전, 헤지 펀드/Hedge Fund·녹색 레벨 허가/Green Level Clearance·의학 연구 모금행사/Medical Research Fundraiser·한세이 재검토/Hansei Review·Vulture Fund) · 낸 것보다 많은 돈을 받는다 → 상대도 3원을 받거나, 손 1장을 버리거나, 나쁜 평판이 붙는 조건으로 액수가 커진다. 낼 돈이 없으면 쓸 수도 없어 파산이 더 깊어진다
- 턴마다 새는 우물 (자산, PAD 캠페인/PAD Campaign·Marilyn Campaign·아도니스 캠페인/Adonis Campaign·니코 캠페인/Nico Campaign·Rashida Jaheem) · 켜 두면 턴마다 돈을 준다 → 담긴 돈이 다 빠지면 버려지는 것도 있고, Marilyn은 버려질 때 덱으로 돌아간다. 러너가 값을 내고 치울지 두고 볼지 정하게 한다
- 클릭을 돈으로 (자산, 표토 채굴권/Regolith Mining License·수의 계약/Private Contracts·표적 계좌/Marked Accounts·혼합물 채굴 회사/Melange Mining Corp.·페이퍼 컴퍼니/Shell Corporation) · 클릭 1번에 2~3원을, 또는 클릭 3번에 7원을 받는다 → 맨손으로 1원 버는 것보다 낫지만 그동안 진척을 못 한다
- 두면 불어나는 저금 (자산, C.I. 펀드/C.I. Fund·Long-Term Investment·NASX·Estelle Moon·알릭스 T4LB07/Alix T4LB07·Working Prototype) · 턴마다 또는 카드를 깔고 켤 때마다 쌓였다가 → 한 번에 꺼낸다. 언제 깰지, 러너가 언제 부술지의 눈치 싸움이 된다
- 진척한 만큼 큰돈 (자산·작전, GRNDL 정제소/GRNDL Refinery·NGO Front·흔해빠진 돈 복사/Ubiquitous Vig·Mass Commercialization·비공식 경로/Back Channels·뒤바뀐 계좌/Reversed Accounts·Idiosyncresis·Charlotte Caçador) · 의제처럼 진척해 두고 터뜨리면 → 진척마다 돈을 받거나 러너의 돈을 없앤다. 의제로 보여 러너를 끌어들이는 미끼도 된다
- 침입이 없어야 버는 자산 (자산, Daily Quest·끈끈이주걱/Sundew·Tiered Subscription) · 러너가 이 서버를 그냥 두면 돈을 벌고 → 들어오면 러너가 돈을 받거나 기업이 잃는다. Tiered Subscription은 거꾸로 침입이 시작될 때마다 번다
- 상대의 손과 점수로 버는 작전 (작전, 개편 주간/Sweeps Week·자사주 매입/Stock Buy-Back·Standard Procedure·Fast Break·Game Changer) · 러너의 손 장수, 훔친 의제 수, 공개된 종류 수에 따라 → 돈이나 카드, 클릭을 받는다. 지고 있을수록 큰 역전 카드다
- 깔린 것을 헐어 돈으로 (작전·자산, 청산/Liquidation·보안 하청업체/Security Subcontract·realloc()·제품 리콜/Product Recall·추출/Extract·스비야토고르 굴삭기/Svyatogor Excavator) · 켜진 카드를 버리거나 끄면 → 그 값이나 정해진 돈을 받는다
- 손을 돈으로 (작전, 재사용/Reuse·유명인의 애장품/Celebrity Gift·Your Digital Life·Peer Review) · 손을 버리거나 공개하거나 가진 장수만큼 → 돈을 받는다. Celebrity Gift는 정보를 주는 대신 번다
- 나쁜 평판의 값 (자산·작전, 리얼리티 쓰리디/Reality Threedee·Too Big to Fail·Superdeep Borehole·Luana Campos·Nihilo Agent) · 나쁜 평판을 받으며 돈을 벌거나 → Superdeep Borehole은 매 턴 평판을 하나씩 받아 6개를 다 받으면 게임에서 이긴다. 벌칙이 승리 시계가 된다
- 나쁜 평판을 닦음 (작전·자산, 체면치레/Restoring Face·Sacrifice·목격자 매수/Witness Tampering·폭로 특집/Exposé·생방송 광장/Broadcast Square·Scapegoat·렉스 캠페인/Rex Campaign) · 임원, 점수, 진척, 시간을 바치면 → 평판을 지운다. Scapegoat은 러너가 지워 줄지 자기 카드를 덱에 섞을지 고른다
- 상대에게 클릭을 주고 더 받는 돈 (작전, Caveat Emptor) · 러너의 다음 클릭을 하나 줄이고 6원을 받거나 → 하나 늘려 주고 10원을 받는다
- 거래로 되풀이하는 큰손 (자산·업그레이드, Plutus·Bryan Stinson·Petty Cash) · 매 턴 또는 러너가 가난할 때 → 버린 더미의 거래 작전을 다시 쓰고 게임에서 뺀다. Petty Cash는 스스로 다시 나온다
- 곧장 받는 돈과 조건 (사건, 확실한 도박/Sure Gamble·운 좋은 발견/Lucky Find·창작 의뢰/Creative Commission·Guinea Pig·Isolation·살쾡이 파업/Wildcat Strike) · 낸 것보다 많이 받지만 → 5원이 있어야 하거나, 남은 클릭을 잃거나, 손을 모두 버리거나, 자원을 버린다. Wildcat Strike는 기업이 돈과 카드 중 고른다
- 홀짝을 숨겨 거는 도박 (사건, 운 시험하기/Push Your Luck·조작된 결과/Rigged Results) · 몰래 낸 돈의 홀짝이나 액수를 기업이 못 맞히면 → 두 배를 받거나 고른 벽을 건너뛰어 침입한다
- 클릭으로 캐는 돈 (프로그램·자원, 마그눔 오푸스/Magnum Opus·자유 계좌/Liberated Account·아미티지 코드버스팅/Armitage Codebusting·케이티 존스/Kati Jones·스마트웨어 판매업체/Smartware Distributor·전문가 접선/Professional Contacts) · 클릭 1번에 2~4원을 받거나 쌓아 두었다가 뺀다 → 안전하지만 침입할 시간이 준다
- 침입 말고 턴마다 새는 돈 (자원·프로그램, 일일 보도/Daily Casts·Rezeki·Crowdfunding·암흑가와의 접촉/Underworld Contact·데이터 접기/Data Folding·베스 컬레인 - 창/Beth Kilrain-Chang) · 깔아 두면 턴마다 받는다 → 기업의 돈, 남는 기억, 링크 같은 조건이 붙은 것도 있다. Crowdfunding은 한 턴에 세 번 성공하면 버린 더미에서 돌아온다
- 쌓이면 술값을 내야 하는 친구 (자원, Trickster Taka·Fencer Fueno·Mystic Maemi·Paladin Poemu·Keiko) · 턴마다, 의제를 훔칠 때마다 돈이 쌓이지만 → 3원이 넘은 채 턴을 끝내면 태그, 돈, 손, 카드를 잃는다. 저축하지 말고 매 턴 쓰라고 떠민다
- 가난해야 버는 자원 (자원, 솔 기사수도회/Order of Sol·Dadiana Chacon) · 돈이 0원이 되거나 6원보다 적으면 → 돈을 받는다. Dadiana는 0원이 되면 떠나며 피해 3을 준다
- 침입 때만 쓰는 은신 돈 (프로그램·자원, 망토/Cloak·Mantle·유령 러너/Ghost Runner·Penumbral Toolkit·Touchstone·Methuselah·넷 머커/Net Mercur) · 정해진 열쇠와 침입에만 쓰는 돈을 채워 준다 → 다른 은신 카드의 연료다. Net Mercur는 쓸 때마다 돈이나 카드를 더 준다
- 내 카드를 전당포에 (자원·사건·장비, 이솝의 전당포/Aesop’s Pawnshop·“Knickknack” O’Brian·Spec Work·보상 판매/Trade-In·싹둑 로봇 3000/Chop Bot 3000) · 깔린 카드를 버리면 → 돈이나 카드, 태그 제거를 얻는다. 쓸모가 끝난 카드를 바꾼다
- 의제를 팔아 치움 (자원·사건, 데이터 딜러/Data Dealer·예술가 마을/Artist Colony·The Shadow Net·조작극/Frame Job·해방된 체일라/Liberated Chela) · 훔친 의제를 버리면 → 9원, 원하는 카드 설치, 버린 사건 다시 쓰기, 나쁜 평판을 얻는다. Liberated Chela는 클릭 5번과 의제 하나로 2점을 만들지만 기업도 하나를 버려 막을 수 있다
- 기업에게 나쁜 평판을 붙임 (사건·자원, Kompromat·Mining Accident·Take a Dive·독자 추적/Investigative Journalism·운동권의 지원/Activist Support·탈리 페로/Tallie Perrault·기업 스캔들/Corporate Scandal·떠돌이 시위자/Itinerant Protesters) · 나쁜 평판마다 러너가 침입 때 공짜 돈을 쓰고 → 기업은 돈이나 벽을 내어 막는다. Itinerant Protesters는 평판마다 기업 손패 상한을 깎는다
- 상대가 부자일수록 (프로그램·자원, Tapwrm·베스 컬레인 - 창/Beth Kilrain-Chang·Fransofia Ward) · 기업의 돈이 많으면 → 내가 돈, 카드, 클릭, 벽 건너뛰기를 얻는다

## 10. 손패, 덱, 버린 더미를 다룬다

검색어: 뽑기, 검색, 되섞기, 되살리기, 덱 바닥

- 손과 덱을 갈아 끼움 (작전, 특별 보고서/Special Report·기업 정리/Corporate Shuffle·전력 질주/Sprint·Simulation Reset·선거일/Election Day·Hasty Relocation) · 손을 덱에 되섞거나 버리고 → 새로 뽑는다. 손에 의제가 몰려 본사가 위험할 때의 탈출구다
- 버린 의제를 덱으로 숨김 (자산·작전, 잭슨 하워드/Jackson Howard·스핀 닥터/Spin Doctor·문풀/Moon Pool·Preemptive Action·Attitude Adjustment·Distract the Masses) · 이 카드를 게임에서 빼거나 쓰면 → 버린 더미의 카드 2~3장을 덱에 되섞는다. 러너가 버린 더미를 털기 직전에 의제를 빼돌린다
- 버린 더미에서 되찾음 (작전·자산, 보관된 기억들/Archived Memories·재활용 주문/Reclamation Order·Restore·Friends in High Places·인턴/Interns·Whampoa Reclamation) · 버린 카드를 손으로, 덱 밑으로, 바로 깔린 채로 되돌린다 → 이름을 하나 대면 같은 카드를 모두 되찾는 것도 있다
- 이름이 같은 카드를 모조리 찾음 (작전, 현지화된 제품 라인/Localized Product Line·인력 채용 출장/Recruiting Trip) · 같은 카드 여러 장이나 서로 다른 인물을 원하는 수만큼 → 덱에서 한꺼번에 가져온다
- 덱 밑을 다루는 사람 (자산, 셰논 클레어/Shannon Claire) · 덱 맨 밑에서 뽑고 → 의제를 찾아 덱 밑으로 보낸다. 덱 위를 훔쳐보는 러너와 멀어진다
- 한 장 더 뽑고 한 장 내림 (자산, 일일 비즈니스 쇼/Daily Business Show·Open Forum·인류 유산 위원회/Heritage Committee) · 뽑을 때마다 한 장 더 뽑고 → 하나를 덱 밑이나 위로 돌려놓는다. 의제를 손에 두지 않게 해 준다
- 덱을 뒤집어 하나를 가려냄 (작전, 진단 가속/Accelerated Diagnostics·Cultivate·변이/Mutate·Psychokinesis) · 덱 위 몇 장을 보고 → 작전이면 쓰고 나머지는 버리거나, 하나는 손에 하나는 버림으로 나누거나, 벽이 나올 때까지 넘겨 그대로 바꿔 세운다
- 버리는 만큼 새로 깔거나 얻음 (자산, Cohort Guidance Program·Drudge Work·첨단 기술 스타트업/Tech Startup·Gaslight·Balanced Coverage) · 턴마다 손 1장이나 이 카드 자신을 버려 → 돈과 카드, 원하는 자산이나 작전을 얻는다. Balanced Coverage는 덱 위 종류를 맞히면 돈을 준다
- 다 버리고 뒷면으로 숨겨 깐다 (작전, Kakurenbo) · 클릭 셋을 들여 손을 원하는 만큼 버리고 버린 더미를 모두 뒷면으로 돌린 뒤 → 그중 하나를 진척 2개와 함께 깐다. 러너는 무엇이 깔렸는지 모른다
- 덱에서 열쇠를 찾음 (사건·프로그램, 특별 주문/Special Order·상부상조/Mutual Favor·자가 수정 코드/Self-modifying Code·시험 가동/Test Run·Compile·Beta Build·World Tree) · 필요한 프로그램을 덱이나 버린 더미에서 찾아 → 바로 깐다. 침입이나 턴이 끝나면 덱으로 돌아가는 것은 대신 공짜다
- 비싼 카드를 거저 까는 도박 (사건·자원, 유레카!/Eureka!·Spark of Inspiration·The Price·Gachapon·Frantic Coding·길거리 땜장이/Street Peddler·Prognostic Q-Loop) · 덱 위에서 나온 카드를 크게 깎아 깔지만 → 맞지 않으면 버려지거나 게임에서 빠진다
- 버린 더미를 되섞어 다시 시작 (사건·자원, 레비 AR 연구소 액세스/Levy AR Lab Access·Ashen Epilogue·Labor Rights·Harmony AR Therapy·변화/Trope·Buffer Drive) · 버린 카드를 덱에 되돌린다 → 덱이 곧 수명인 러너가 다시 산다. Ashen Epilogue는 5장을 게임에서 뺀다
- 버린 더미에서 꺼내 씀 (사건·자원·장비, 클론 칩/Clone Chip·Simulchip·익숙한 일상/Same Old Thing·데자 뷰/Déjà Vu·파헤치기/Scavenge·회수 런/Retrieval Run·Reclaim·District 99·Rip Deal) · 버린 프로그램이나 사건을 다시 쓴다 → Clone Chip은 상대 턴에도 된다. Rip Deal은 볼 수 있던 장수만큼 카드를 되찾는다
- 다쳐서 버려지면 보상 (사건, 더한 것도 겪어 봤어/I've Had Worse·강철피부 흉터/Steelskin Scarring·Strike Fund) · 피해나 덱 긁기로 버려지면 → 카드를 뽑거나 돈을 받는다. 상대의 공격이 이득이 되기도 한다
- 많이 뽑고 고르기 (사건·자원, 미스터 리/Mr. Li·The Class Act·Blueberry!™ Diesel·어스라이즈 호텔/Earthrise Hotel·와일드사이드/Wyldside·더거즈/Duggar's·Laguna Velasco District) · 여러 장을 뽑고 하나를 덱 밑으로 보낸다 → Wyldside는 매 턴 2장을 주고 클릭 하나를 가져간다
- 덱 위를 도박처럼 맞힘 (자원, 오라클 메이/Oracle May) · 종류를 대고 덱 위를 공개해 → 맞으면 뽑고 2원, 틀리면 버린다. 한 종류로 치우친 덱이 유리하다
- 같은 카드를 모아 주는 카드 (사건·장비·자원, 회원제 파티/Exclusive Party·복제기/Replicator·토끼 굴/Rabbit Hole·페이지 파이퍼/Paige Piper·업적/Capstone·넷칩/NetChip·스파이 카메라/Spy Camera·상점가/Bazaar) · 같은 이름을 여러 장 넣을수록 → 돈, 찾기, 뽑기가 늘어난다. 6장까지 넣을 수 있는 카드도 있다
- 손 밖의 보관함 (프로그램·장비·자원, 책갈피/Bookmark·개인 작업장/Personal Workshop·공급업자/The Supplier·Pauleʼs Café·런던 도서관/London Library·Customized Secretary·Madani·Bling·Asmund Pudlat) · 카드를 이 위에 올려 → 피해에서 지키거나 턴마다 값을 깎아 깐다. London Library는 공짜로 깔지만 턴이 끝나면 버려진다
- 정체성을 바꾸거나 더함 (사건·자원, 환생/Rebirth·DJ Fenris·Direct Access·종업원 파업/Employee Strike) · 게임 중에 내 정체성을 다른 것으로 바꾸거나 둘째 능력을 얹는다 → Direct Access와 Employee Strike는 상대의 능력을 지운다
- 손을 비우는 것이 목표 (자원, Bug Out Bag·무념/Emptied Mind·Respirocytes·테오필리우스 백바이터/Theophilius Bagbiter·고결한 길/The Noble Path) · 손이 비면 클릭이나 카드를 얻는다 → 손이 곧 체력이라 위태롭다. The Noble Path는 손을 다 버리면 그 침입 동안 피해를 모두 막는다

## 11. 행동 횟수(클릭)를 사고판다

검색어: 클릭, 행동, 추가 행동, 턴 종료, 첫 행동

- 두 배, 세 배로 드는 작전 (작전, 유명인의 애장품/Celebrity Gift·무신 노 신/Mushin No Shin·Red Planet Couriers·콰쾅!/BOOM!) · 쓰는 데 클릭을 2번이나 3번 내는 대신 → 효과가 한 턴치 이상이다. 기업의 클릭은 턴마다 셋뿐이다
- 쓰면 턴이 끝나는 작전 (작전, IPO·Violet Level Clearance·빅딜/Big Deal·신랄한 특종/Hard-Hitting News·Active Policing) · 효과가 큰 대신 → 행동 단계가 바로 끝난다. 마지막 클릭에 쓰게 된다. Big Deal은 진척 4개를 올리고 그 자리에서 완성까지 한다
- 클릭을 사는 카드 (작전·자산, 바이오틱 레이버/Biotic Labor·Bass CH1R180G4·하스 생태건축 AI/Haas Arcology AI·MCA Austerity Policy·지브스 모델 바이오로이드/Jeeves Model Bioroids·Wage Workers) · 돈, 진척, 같은 행동 세 번의 대가로 → 클릭을 더 얻는다. 원래 한 턴에 못 끝낼 의제를 깔자마자 완성하게 한다. MCA는 모으는 동안 러너의 클릭을 하나씩 뺏는다
- 상대의 다음 턴을 깎음 (작전, Load Testing·Active Policing·Riot Suppression·Hypoxia·O₂ Shortage) · 러너의 다음 턴 클릭을 1~3번 줄이거나 → 러너가 손 1장을 버리지 않으면 기업이 클릭 둘을 얻는다
- 버려져도 돌아오는 작전 (작전, 잠재 의식 메시지/Subliminal Messaging) · 러너가 지난 턴에 침입하지 않았으면 → 버린 더미에서 손으로 돌아온다. 러너를 매 턴 움직이게 한다
- 손을 다 쏟아붓는 의제 끝내기 (작전, Audacity·연이은 출시 발표/Seamless Launch·Focus Group·사이코그래픽스/Psychographics·Red Planet Couriers) · 손을 모두 버리거나, 태그 수나 러너 손에서 맞힌 종류 수만큼 돈을 내면 → 한꺼번에 여러 진척을 올린다
- 클릭을 사는 러너 카드 (사건·자원·장비·프로그램, 약빤 상태/Amped Up·러닝 핫/Running Hot·하이퍼드라이버/Hyperdriver·조슈아 B./Joshua B.·밤샘 작업자/All-nighter·스팀 거래상/Stim Dealer·레이첼 베크만/Rachel Beckman·Basilar Synthgland 2KVJ) · 뇌 피해, 태그, 카드 하나를 대가로 → 클릭을 더 얻는다. 영구히 다치는 대신 매 턴 더 움직이는 몸도 있다
- 양쪽 모두에게 클릭을 줌 (자원, 아크샤라 사린/Akshara Sareen) · 두 사람 모두 → 매 턴 클릭을 하나씩 더 받는다. 내 덱이 더 잘 쓴다는 데 건다
- 첫 클릭에만 쓰는 사건 (사건, 일찍 일어나는 새/Early Bird·시민에게 힘을/Power to the People·세 발자국 전진/Three Steps Ahead·극적인 등장/Making an Entrance·In the Groove·Peace in Our Time) · 턴의 첫 행동으로만 쓸 수 있고 → 그 턴 전체에 덤이 붙는다. Peace in Our Time은 10원을 받고 그 턴에 침입하지 못한다
- 사건 하나 뒤에 또 하나 (장비·프로그램, 혜성/Comet·Swift·오토스크립터/Autoscripter) · 턴마다 첫 사건, 침입 사건, 설치 뒤에 → 클릭이 돌아온다
- 두 배 드는 사건과 후원자 (사건·자원, 운 좋은 발견/Lucky Find·숙면/Power Nap·스타라이트 운동 모금/Starlight Crusade Funding·계획된 강습/Planned Assault) · 클릭 2번짜리 사건은 효과가 크고 → Starlight Crusade Funding은 매 턴 클릭 하나를 내는 대신 추가 클릭을 없애 준다
- 기업의 클릭을 줄임 (사건, 포퓰리스트 집회/Populist Rally·자유의 대가/The Price of Freedom) · 기업의 다음 턴 클릭을 하나 줄이거나 → 진척을 아예 못 하게 한다

## 12. 진척을 옮기고 점수를 앞당긴다

검색어: 진척, 의제 완성, 점수 바꾸기, 점수 추가

- 진척을 옮기고 나누는 도구 (작전·자산, 빛의 장난/Trick of Light·카구야로부터의 수송품/Shipment from Kaguya·Red Planet Couriers·별자리 프로토콜/Constellation Protocol·뭄바드 건설회사/Mumbad Construction Co.·Hearts and Minds·Reconstruction Contract) · 벽이나 덫에 올려 둔 진척을 → 의제로 옮긴다. 벽이 진척 저금통이 된다
- 진척을 품고 튀어나오는 카드 (작전, 무신 노 신/Mushin No Shin·체세포 분열/Mitosis·Priority Construction) · 카드를 깔면서 진척을 2~3개 얹지만 → 다음 턴까지 켜거나 완성하지 못한다. 러너에게 "지금 당장 볼 것인가"를 묻는다
- 점수를 낸 턴에만 되는 것 (작전, 신경 스파이크/Neurospike·공격적인 협상/Aggressive Negotiation·Myōshu·24/7 뉴스 사이클/24/7 News Cycle) · 이번 턴에 의제를 완성했으면 → 그 점수만큼 피해, 카드 찾기, 2점 추가가 가능하다. News Cycle은 점수 하나를 버려 완성 효과를 다시 낸다
- 점수로 바뀌는 카드 (작전·자산, 거부할 수 없는 제안/An Offer You Can’t Refuse·밀실 공작/Backroom Machinations·Lady Liberty·Echo Chamber·"클론은 인간이 아니다"/"Clones are not People") · 러너가 침입 제안을 거절하거나, 태그 하나를 지우거나, 쌓인 표시 수와 점수가 정확히 맞는 의제를 손에서 올리면 → 의제를 진척하지 않고 점수를 얻는다
- 점수를 맞바꿈 (작전·자산, 정보 교환/Exchange of Information·Investigator Inez Delgado A·IP Enforcement) · 태그된 러너와 의제를 하나씩 바꾸거나 → 러너의 점수에서 의제를 빼 와 다시 깐다
- 기업의 의제를 손에서 지켜 줌 (자산, 락슈미 스마트섬유/Lakshmi Smartfabrics·Perfect Recall) · 카드를 켤 때 쌓은 표시로 손의 카드 1장을 공개하면 → 그 턴이나 침입 동안 같은 이름의 의제는 훔칠 수 없다

## 13. 들킨 표시(태그)와 피해로 압박하고 버틴다

검색어: 태그, 피해, 손패 상한, 자원 파괴, 막기, 보복

- 들키게 만드는 추적 (작전, SEA 원천/SEA Source·신랄한 특종/Hard-Hitting News·중간 개편/Midseason Replacements·범인 수색/Manhunt·Eavesdrop) · 러너가 지난 턴에 침입하거나 훔쳤을 때만 쓰며, 추적에서 이기면 → 태그를 준다. Midseason은 이긴 차이만큼 준다. 러너는 돈을 남겨 두고 턴을 끝내야 한다
- 돈을 내거나 들키거나 (작전·자산, 노출된 방문 기록/Public Trail·도심 감시/City Surveillance·SYNC Rerouting·Oppo Research·Threat Assessment) · 추적 없이 → 큰돈을 내거나 깔린 카드를 잃지 않으면 태그가 붙는다
- 가진 태그를 불림 (작전, 빅 브라더/Big Brother·Threat Level Alpha·상호확증파괴/Mutually Assured Destruction) · 이미 태그가 있으면 더 주거나 두 배로 만들고 → 켜진 카드를 버린 장수만큼 준다
- 태그가 있을 때만 쏘는 작전 (작전, 초토화/Scorched Earth·콰쾅!/BOOM!·High-Profile Target·교통 사고/Traffic Accident·End of the Line) · 태그가 있는 러너에게 → 피해 2~7을 준다. 손보다 큰 피해면 그대로 이긴다. End of the Line은 태그를 하나 지우며 쏜다
- 들킨 러너의 살림을 턴다 (작전, 폐쇄 계좌/Closed Accounts·프리랜서/Freelancer·응징/Retribution·Market Forces·Self-Growth Program·수색 섬멸/Observe and Destroy·모든 것을 보는 나/The All-Seeing I) · 태그가 있으면 → 돈을 모두 없애거나 깔린 카드를 버리거나 손으로 되돌린다. The All-Seeing I는 러너가 나쁜 평판을 지워 주면 막힌다
- 태그 수가 곧 값 (작전, 사이코그래픽스/Psychographics·야반도주/Shoot the Moon·Best Defense·Bigger Picture·감시견/Watchdog·Shipment from Vladisibirsk) · 러너의 태그마다 → 진척, 공짜로 켜는 벽, 부술 수 있는 값, 뺏는 돈이 커진다
- 태그를 연료로 씀 (작전·자산, Unleash·밀실 공작/Backroom Machinations·End of the Line·릴리 록웰/Lily Lockwell·드라고 이바노프/Drago Ivanov·키건 레인/Keegan Lane) · 태그 하나를 지우는 것을 값으로 → 벽을 공짜로 켜거나 점수, 피해, 검색을 얻는다. 러너에게 태그를 붙여 두는 것이 저금이 된다
- 되갚기 작전 (작전, Riot Suppression·Threat Assessment·Wake Up Call·Hangeki·헬리온 베타 테스트/Hellion Beta Test) · 러너가 지난 턴 기업 카드를 버렸을 때만 → 뇌 피해나 클릭, 태그나 카드, 장비나 피해 중 하나를 고르게 한다. 한 번 쓰면 게임에서 빠진다
- 훔친 턴을 후회하게 함 (작전, 보복성 습격/Punitive Counterstrike·Bring Them Home·Game Over·Hunter Seeker·Measured Response) · 러너가 지난 턴 의제를 훔치거나 침입에 성공했으면 → 훔친 점수만큼 피해, 손을 덱 위로, 한 종류의 카드 전부 파괴가 난다
- 손패 상한을 조금씩 죔 (자산, Dr. Vientiane Keeling·히로 회장/Chairman Hiro·Enforced Curfew·정신 치료 클리닉/Mental Health Clinic) · 켜 두면 러너의 손패 상한이 → 턴마다 1씩, 또는 2 줄어든다. 손이 곧 체력이라 어느 순간 한 방에 죽는다. Mental Health Clinic은 돈을 벌며 상한을 늘려 준다
- 덱이나 버린 더미를 노림 (작전·자산, 아크 락다운/Ark Lockdown·블랙리스트/Blacklist·칼라 고다 리얼 TV/Kala Ghoda Real TV·Clyde Van Rite·학자금 대출/Student Loans) · 이름을 댄 카드를 모두 게임에서 빼거나, 버린 더미에서 아무것도 못 나가게 하거나, 턴마다 돈이나 덱 1장을 잃게 한다 → 되살리는 덱이 멈춘다
- 이름을 맞혀 손을 터는 카드 (작전, 살렘의 환대/Salem's Hospitality·Complete Image·선별 마케팅/Targeted Marketing) · 카드 이름을 하나 대고 → 손에서 같은 카드를 모두 버리게 하거나, 맞는 동안 피해를 되풀이하거나, 러너가 쓰면 10원을 받는다
- 손을 보며 고르는 파괴 (자산·작전, 이브라힘 살렘/Ibrahim Salem·Vera Ivanovna Shuyskaya·Touch-ups·사생활 침해/Invasion of Privacy) · 러너의 손을 보고 → 한 종류나 한 장을 버리거나 덱에 섞는다
- 자원과 인맥을 노림 (작전·자산, 자치 도시/Corporate Town·Biased Reporting·재정 파탄/Financial Collapse·Under the Bus·MCA Informant·Malia Z0L0K4·트러스트 작전/Trust Operation) · 자원을 버리게 하거나, 자원마다 돈을 잃게 하거나, 하나의 능력을 끄거나, 인맥에 밀고자를 붙여 → 태그 하나로 세게 만든다
- 꺼림칙하게 자라는 암살자 (자산, Kuwinda K4H1U3·낭인/Ronin·청산소/Clearinghouse·Urban Renewal·Reaper Function·Chief Slee) · 턴마다 표시가 쌓이거나 진척해 두었다가 → 때가 되면 피해를 준다. 러너는 그 전에 찾아가 치워야 한다
- 조금씩 새는 상처 (자산, 통발/Bladderwort·Storgotic Resonator·Prāna Condenser·Phật Gioan Baotixita·Mr. Stone) · 기업이 가난할 때, 러너 세력의 카드가 버려질 때, 점수가 날 때, 태그를 받을 때 → 피해 1씩 더한다. Prāna Condenser는 줄 피해를 참아 모았다가 한꺼번에 준다
- 네트 피해를 뇌 피해로 (업그레이드·작전, 토리 한조/Tori Hanzō·불량 두뇌칩/Defective Brainchips·Wetwork Refit) · 이 서버에서 줄 피해를 2원으로 바꾸거나 턴마다 1을 더해 → 손패 상한이 영구히 깎이는 피해로 만든다
- 태그를 막거나 지움 (자원·장비·사건·프로그램, 미끼/Decoy·위조범/Forger·Citadel Sanctuary·Misdirection·기숙사 컴퓨터/Dorm Computer·인맥 교류/Networking·Lie Low·Aaron Marrón) · 태그가 붙기 전에 막거나 뒤에 싸게 지운다 → Dorm Computer는 그 침입에서만, Aaron Marrón은 의제가 움직일 때마다 충전된다
- 들킨 채로 사는 자원 (자원·장비, 파파라치/Paparazzi·Manuel Lattes de Moura·Counter Surveillance·오벨루스/Obelus·데이터 손실 역류/Data Leak Reversal·Jarogniew Mercs·Amanuensis) · 태그가 있어야 → 더 보고, 손패 상한이 늘고, 상대 덱을 버린다. 태그를 지우지 않고 끌고 가는 덱이 된다
- 일부러 태그를 받는 값 (자원·사건·장비, Credit Kiting·Hot Pursuit·Privileged Access·Friend of a Friend·Borrowed Goods·마야/Maya·God of War) · 태그 하나를 값으로 → 큰 할인, 돈, 설치를 얻는다. 턴이 끝나기 전에 지울 클릭과 돈을 남겨야 한다
- 피해를 막는 준비물 (장비·자원·프로그램, 플라스크리트 보호복/Plascrete Carapace·구루 다빈더/Guru Davinder·Biometric Spoofing·넷 실드/Net Shield·Caldera·피드백 필터/Feedback Filter·심장 박동/Heartbeat·거암석/Monolith) · 신체, 네트, 코어 피해마다 막는 도구가 다르고 → 돈, 표시, 깔린 카드, 손의 프로그램을 낸다
- 모든 것을 버리고 산다 (자원, 희생용 클론/Sacrificial Clone) · 모든 피해를 막는 대신 → 장비, 자원, 손, 돈, 태그까지 다 사라진다
- 다칠 때마다 힘이 됨 (자원, Clan Vengeance·Salvaged Vanadis Armory·Officer Frank·인공 혈액/Synthetic Blood·긴급 구조단/First Responders·Stick and Poke) · 피해를 받으면 표시가 쌓이거나 그 턴에 → 기업의 손과 덱을 버리거나 카드를 뽑는다
- 몸에 심는 장비 (장비, 두뇌 보호 골조/Brain Cage·스컬잭/Skulljack·티타늄 갈비뼈/Titanium Ribs·넷 최적화 안구/Net-Ready Eyes·유령의 혀/Ghosttongue·Hippocampic Mechanocytes) · 놓을 때 피해를 받는 대신 → 손패 상한, 할인, 세기처럼 늘 가는 힘을 얻는다. Titanium Ribs는 피해로 버릴 카드를 스스로 고르게 한다. Chrome Parlor는 놓을 때의 피해를 막아 준다
- 다쳐 죽지 않으면 진다 (자원, 검은 파일/The Black File) · 놓여 있는 세 턴 동안 → 기업은 러너를 피해로 쓰러뜨리지 않고는 이길 수 없다
- 손패 상한을 늘림 (자원·장비·프로그램, 대중의 동정/Public Sympathy·해변의 파티/Beach Party·종이접기/Origami·박스-E/Box-E·골수/Marrow) · 손이 곧 목숨이라 → 상한이 큰 만큼 안전하다. Beach Party는 다섯이나 늘려 주고 매 턴 클릭 하나를 가져간다

## 14. 속마음을 읽는 내기와 판에 걸린 규칙

검색어: 심리전, 추적, 커런트, 봉쇄, 이름 대기, 상대의 선택

- 판에 걸려 있는 뉴스 (작전, 강화 로그인 프로토콜/Enhanced Login Protocol·대뇌 정지/Cerebral Static·자원 부족/Scarcity of Resources·예측 알고리즘/Predictive Algorithm·관리 업무/Housekeeping·미디어 공세/Media Blitz·철저한 감시/Surveillance Sweep) · 커런트는 다른 커런트가 나오거나 의제가 도난당할 때까지 남아 → 첫 침입에 클릭을 더 내게 하거나, 러너의 정체성 능력을 지우거나, 설치마다 손을 버리게 한다. 러너가 지우려면 제 커런트를 쓰거나 훔쳐야 한다. The News Now Hour는 러너의 커런트를 막는다
- 한 턴짜리 봉쇄령 (작전, NAPD Cordon·NEXT Activation Command·SYNC Rerouting·Argus Crackdown·Hyoubu Precog Manifold) · 기업의 다음 턴까지만 남고 한 번에 하나만 걸리며 → 훔치기 값, 모든 벽 강화, 침입 요금, 침입 성공 때 피해, 고른 서버의 심리전을 건다. 의제를 깔고 넘기는 턴에 쓴다
- 벽에 붙는 작전 (작전, 패치/Patch·서브 부스트/Sub Boost·Rover Algorithm·감시 AI/Oversight AI·바이오로이드 효율성 연구/Bioroid Efficiency Research·배역 섭외/Casting Call·Transparency Initiative) · 쓴 작전이 벽이나 의제에 붙어 → 세기나 줄을 더하거나, 공짜로 켜 주는 대신 다 깨지면 벽이 버려진다. 의제를 앞면으로 깔고 접속하면 태그를 주기도 한다
- 러너가 고르는 거래 (작전, 거부할 수 없는 제안/An Offer You Can’t Refuse·Hangeki·Biased Reporting·Scapegoat·O₂ Shortage) · 기업이 둘을 내밀고 러너가 고른다 → 어느 쪽도 기업에게 손해가 아니게 짜여 있다
- 종류를 하나 대고 거는 카드 (작전·자산, Standard Procedure·Focus Group·살렘의 환대/Salem's Hospitality·Balanced Coverage) · 카드 종류나 이름을 먼저 말하고 공개해 → 맞은 수만큼 돈, 진척을 얻거나 버리게 한다
- 추적에 쓰는 돈과 덤 (자산·업그레이드, 주 송신 접시 안테나/Primary Transmission Dish·넷 폴리스/Net Police·아리아바타 테크/Aryabhata Tech·차일로 시티 그리드/ChiLo City Grid·러더퍼드 그리드/Rutherford Grid) · 추적에만 쓰는 돈을 매 턴 채우거나 → 추적이 성공할 때마다 돈을 옮기고 태그를 더한다
- 몰래 낸 돈에서 이득 (자산, 효부 연구 시설/Hyoubu Research Facility·Fumiko Yamamori) · 심리전에서 낸 돈을 돌려받거나 → 서로 다르게 냈을 때마다 피해를 더 준다
- 세력 안의 카드를 많이 넣으면 공짜로 빌림 (자산·작전, 지브스 모델 바이오로이드/Jeeves Model Bioroids·뭄바 사원/Mumba Temple·역사 박물관/Museum of History·PAD 공장/PAD Factory·인류 유산 위원회/Heritage Committee·자문 방문/Consulting Visit) · 정해진 세력 카드가 6장 이상이거나 덱이 50장 이상, 벽이 15장 이하 같은 조건을 채우면 → 다른 세력 카드인데도 한도를 쓰지 않는다. 덱 모양을 바꾸는 보상이다

## 15. 깔린 카드를 옮기고 끄고 겹친다

검색어: 설치, 끄기, 얹기, 자리 바꾸기, 할인, 커런트

- 같은 서버에 한 채 더 (자산, 월드 플라자/Worlds Plaza·극한 몰입 촬영 스튜디오/Full Immersion RecStudio·각성 센터/Awakening Center) · 자산을 이 카드 위에 여러 장 얹어 → 서버 하나로 지키며 켜는 값도 깎는다
- 벽을 싸게 켜고 끄기 (자산·작전·업그레이드, Quarantine System·Divert Power·시험장/Test Ground·두뇌 복제 시설/Brain-Taping Warehouse·엘리자의 장난감 상자/Eliza's Toybox·Colorado Watershed Grid·Brasília Government Grid·와타나베 아키타로/Akitaro Watanabe) · 점수를 버리거나 다른 카드를 끄면 → 비싼 벽을 싸게 켠다. 켠 카드를 도로 끄는 것도 능력을 다시 쓰는 길이 된다
- 버린 벽을 세움 (작전, Reanimation Protocol·Retirement Plan·Building Blocks·인턴/Interns) · 버린 더미나 손의 벽을 → 큰 폭으로 싸게 깔고 켠다. 비싼 벽을 일부러 버려 둔다
- 깔린 카드를 손으로 거둠 (자산·작전, 이사벨 맥과이어/Isabel McGuire·Replanting·Wall to Wall) · 깔린 카드를 손으로 되돌려 → 능력을 다시 쓰거나 공짜로 두 장을 깐다
- 벽의 자리를 바꾸는 카드 (자산·작전, 텐마 운송회사/Tenma Line·일몰/Sunset) · 클릭이나 작전으로 → 벽 둘의 자리나 한 서버의 순서를 다시 짠다
- 벽을 두고 하는 도박장 (자산, 모래성/Sandburg·IT 부서/IT Department·Anson Rose·Warden Fatuma·트리에스테 모델 바이오로이드/Trieste Model Bioroids) · 가진 돈, 모은 표시, 쌓은 진척에 따라 → 모든 벽이나 고른 벽이 세지거나 줄이 늘거나 러너 카드로 못 깨게 된다
- 서버를 여럿 만들수록 (자산·작전, 다각화된 포트폴리오/Diversified Portfolio·Fully Operational·Flood the Market·귀갑/Turtlebacks·Khondi Plaza) · 카드가 든 원격 서버 수만큼 → 돈, 카드, 진척을 받는다
- 러너 설치를 비싸게 (자산, TechnoCo·항만 단속/Docklands Crackdown·유전자 전시관/Genetics Pavilion·Net Analytics) · 러너가 깔 때마다 1원 더 들거나, 클릭을 모은 만큼 비싸지거나, 한 턴에 2장까지만 뽑거나 → 태그를 지울 때마다 기업이 뽑는다
- 클릭과 돈을 아끼는 설치 (작전·자산, 미러모프로부터의 수송품/Shipment from MirrorMorph·Red Level Clearance·Key Performance Indicators·수평적 성장/Lateral Growth·팀 후원/Team Sponsorship·정치적 거래/Political Dealings) · 한 번에 여러 장을 깔거나 여러 효과 중 둘을 골라 → 부족한 클릭을 메운다. Political Dealings는 뽑은 의제를 바로 깐다
- 기업 카드의 능력을 지움 (사건·자원, 소문 근원지/Rumor Mill·의원/Councilman·정치적 정보원/Political Operative·미등록 S&W '35/Unregistered S&W '35·행동주의자 해커 집회/Hacktivist Meeting) · 고유 자산과 업그레이드의 능력을 없애거나, 켜자마자 돈을 내고 끄거나, 본사 침입 뒤 인물을 버린다 → Hacktivist Meeting은 벽 아닌 카드를 켤 때마다 손을 버리게 한다
- 양쪽의 값을 올리는 자원 (자원, 도넛 타가네스/Donut Taganes·Network Exchange·Fransofia Ward·룩/Rook) · 작전과 사건, 안쪽이 아닌 벽, 켜는 값이 → 1~2원씩 비싸진다
- 점수를 맞바꿈 (장비, 턴테이블/Turntable) · 의제를 훔치면 → 기업의 점수에 있는 의제와 바꿀 수 있다. 기업이 낸 큰 점수가 작은 점수로 바뀐다
- 빨리 완성하면 벌점 (자원, Word on the Street) · 기업이 깐 턴에 완성하려면 이 카드를 -1점으로 가져가야 하고 → 천천히 완성하면 러너가 돈과 카드를 받는다
- 다른 판과 이어지는 인물 (자원·자산, Investigator Inez Delgado) · 의제를 훔친 턴에 0점짜리로 올리며 정보를 얻고 → 이긴 채로 갖고 있으면 다음 카드 묶음을 연다. 여러 판을 잇는 구성에서 쓴다
- 뒷면으로 깔았다 뒤집음 (자원·사건, Assimilator·Reboot·사냥터/Hunting Grounds) · 버린 카드나 덱 위 3장을 뒷면으로 깔아 → 버릴 재료로 쓰거나 클릭 2번으로 뒤집는다
- 벽의 순서를 바꾸는 러너 카드 (사건·프로그램, 에셔/Escher·Reshape·Cordyceps) · 기업이 짜 둔 벽의 자리를 → 러너가 바꾼다. 비싼 벽을 쓸모없는 서버로 보낸다
- 러너의 뉴스 (사건, 종업원 파업/Employee Strike·소문 근원지/Rumor Mill·행동주의자 해커 집회/Hacktivist Meeting·소거/Scrubbed·넷 세계의 유명인/Net Celebrity·Security Leak·계획되지 않은 유지보수/Unscheduled Maintenance) · 다른 커런트가 나오거나 기업이 점수를 낼 때까지 남아 → 상대 정체성 지우기, 진척마다 1원, 턴마다 벽 하나만 설치 같은 규칙을 건다. 기업의 커런트도 이것으로 치운다
- 모으면 충전되는 표시 (자원·프로그램, 스톤쉽 해도실/Stoneship Chart Room·대그, 첫째 넷-고양이/Daeg, First Net-Cat·준비태세/Rigging Up·깊은 곳으로/Into the Depths·Orca) · 이미 힘 표시가 있는 카드에 하나를 더한다 → 횟수가 정해진 도구의 수명을 늘린다
