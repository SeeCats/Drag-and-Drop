# One Piece Card Game

다른 게임의 사례를 찾아보기 위한 자료다. 이 게임(KCUPDH)의 규칙이 아니다.

**출처**
GitHub 저장소에 있는 영문 카드 데이터(apitcg/one-piece-tcg-data의 cards/en, 파일 32개. OP01~OP12, EB01~EB02, PRB01, 시작 덱 ST28까지와 홍보 카드). 2026-12-28에 읽음. 문장은 새로 썼다.

**다루는 범위**
카드 기록 3,188건(그림만 다른 같은 카드 포함)에서 글이 없는 것과 같은 글을 합치고, 색과 숫자만 다른 것을 한 번 더 합쳐 남은 1,518줄을 처음부터 끝까지 읽어 163개 항목으로 정리했다.

**빠진 것**
색이나 이름만 바뀐 같은 틀의 카드, 힘을 조금 올리거나 비용 몇 이하를 처치하기만 하는 카드는 계열마다 한 줄로 줄였다. 데이터의 괄호 안 풀이는 빼고 읽었다. 이 저장소보다 뒤에 나온 카드는 없다. 규칙서는 읽지 않았다.

**읽는 법**
`이름 (종류, 대표 카드) · 조건 → 효과`. 한글 이름은 이 자료에서 붙인 것이다. 이 게임은 같은 인물 이름의 카드가 수십 장이라, 이름 뒤에 색과 비용을 붙였다. `Kaido 보10`은 보라색 비용 10의 Kaido, `Kaido 보L`은 보라색 지도자 Kaido다. 빨·녹·파·보·검·노는 색이고, 두 색은 이어 쓴다. 색과 비용까지 같은 카드가 두세 장 있는 경우도 있어, 항목의 설명에 맞는 쪽을 보면 된다.

**기본 규칙**
규칙서를 읽지 않아, 카드 글로 확인되는 것에 널리 알려진 진행을 짧게 덧붙였다. 두 사람이 각자 지도자 하나와 덱을 쓴다. 게임을 시작할 때 덱에서 지도자에 적힌 수만큼(대개 네다섯 장) 엎어 놓은 것이 목숨이다. 턴마다 누운 카드를 세우고, 한 장 뽑고, 자원 카드(DON)를 두 장 깐다(최대 열 장). 자원을 눕혀 인물, 이벤트, 무대를 내거나, 자원을 지도자나 인물에게 얹어 내 턴 동안 힘을 1000씩 올린다. 공격하면 눕고, 힘이 상대와 같거나 높으면 이긴다. 막는 쪽은 손의 카드를 버려 힘을 올린다. 지도자가 맞으면 목숨 한 장이 손에 들어오고, 목숨이 없을 때 맞으면 진다. 인물은 다섯까지 놓인다.

**용어**
- 자원 카드(DON): 돈이자 힘. 되돌린다(DON −1)는 말은 놓인 자원을 자원 덱으로 돌려보내는 것.
- 눕힘과 세움: 공격하거나 값으로 쓰면 눕고, 다음 내 턴 시작에 선다.
- 터짐(Trigger): 목숨에서 나올 때 손에 넣는 대신 공짜로 쓰는 효과.
- 처치(K.O.): 인물이 버림 더미로 가는 것. 싸움에서 지거나 효과로 일어난다.
- 돌진(Rush): 나온 턴에 공격. 대신 맞기(Blocker): 눕혀서 공격을 자기에게 돌림. 두 번 깎기(Double Attack), 손에 안 주고 때리기(Banish).
- 무리(type): Straw Hat Crew처럼 카드에 적힌 소속. 많은 카드가 지도자의 소속을 조건으로 삼는다.

---

## 1. 자원 카드가 돈도 되고 힘도 된다

검색어: 자원, DON, 얹기, 다시 세우기, 되돌리기, 앞당기기, 상대 턴의 돈

- 한 장씩 자라는 자원 덱 (기본 규칙과 그 응용, Donquixote Doflamingo 파L·Marco 빨파L) · 자원 카드(DON) 열 장이 따로 덱을 이루어 턴마다 두 장씩 깔린다. 비용을 낼 때 눕히고 다음 턴에 세운다 → 눕히지 않고 인물에게 얹으면 내 턴 동안 힘이 1000씩 오른다. 내는 돈과 싸우는 힘이 같은 카드다.
- 얹힌 자원 수가 능력을 켬 (열쇳말, Sanji 빨2·Roronoa Zoro 빨L·Edward.Newgate 빨9·Kumacy 검2) · 이 인물에게 자원 카드가 정한 수만큼 얹혀 있어야 → 돌진, 모두 강화, 처치 같은 능력이 켜진다. 카드를 더 낼지 이미 있는 인물을 켤지 턴마다 고른다.
- 눕은 자원을 얹어 줌 (인물·지도자·무대, Yamato 빨5·Brook 빨2·Monkey.D.Dragon 빨8·Monkey.D.Luffy 빨L·Nami 빨3) · 이미 써서 누운 자원 카드를 → 인물에게 얹어 힘으로 되살린다. 비용을 내고도 공격력이 생긴다.
- 얹힌 자원 옮겨 달기 (지도자·무대·인물, Monkey.D.Dragon 빨L·Thousand Sunny 빨2·Kouzuki Momonosuke 노6) · 이미 얹힌 자원을 → 다른 인물에게 옮기거나 돈 자리로 거둬들인다. 먼저 공격한 인물의 힘을 떼어 다음 공격에 쓴다.
- 얹을 때마다 반응 (지도자, Monkey.D.Garp 빨검L) · 내 지도자나 인물에게 자원이 얹힐 때 → 상대 인물의 비용을 하나 깎는다.
- 모두에게 하나씩 나눠 얹음 (인물·지도자, Karoo 빨1·Tony Tony.Chopper 빨녹L) · 한 종족의 내 인물 각각에게 → 누운 자원을 하나씩 얹는다.
- 쓴 자원을 다시 세움 (인물·지도자·이벤트, Cavendish 녹5·Kouzuki Oden 녹L·Carrot 녹5·Dracule Mihawk 녹8·Adio 녹9) · 조건을 채우면 누운 자원 카드를 → 세워 한 번 더 쓴다. 비싼 카드를 내고도 돈이 남는다. 대신 이번 턴에 비싼 인물을 더 못 내는 제한이 붙기도 한다.
- 턴 끝에 세워 상대 턴에 씀 (인물, Baby 5 녹1·Jewelry Bonney 녹7·Senor Pink 녹3·Urouge 녹4) · 내 턴이 끝날 때 자원을 세운다 → 상대 턴에 막는 이벤트나 받아치는 능력의 값으로 쓴다.
- 상대 턴에 쓰는 돈 (인물, Viola 녹3·Giolla 녹4·Donquixote Doflamingo 녹7·Jewelry Bonney 녹L) · 상대가 공격하면 남겨 둔 자원을 눕혀 → 상대 인물이나 자원을 눕힌다. 다 쓰지 않고 남기는 이유가 된다.
- 남은 자원이 조건 (인물, Diamante 녹5·Lao.G 녹4·Inuarashi 녹3·Caribou 녹4) · 서 있는 자원이 둘이나 셋 남아 있거나, 거꾸로 모두 누워 있으면 → 다시 서거나 처치하거나 상대 효과에 치워지지 않는다.
- 자원을 덱으로 되돌려 값을 냄 (열쇳말, Kaido 보9·King 보6·Queen 보5·Crocodile 파L·Black Maria 보4) · 놓인 자원 카드를 몇 장 자원 덱으로 되돌리면 → 카드 비용보다 훨씬 큰 효과가 난다. 다음 턴의 돈을 당겨 쓰는 셈이라 뒤처진다.
- 몽땅 되돌리는 한 방 (인물, Byrnndi World 보8·Kaido & Linlin 보10·Monkey.D.Luffy 보10·Kaido 보10) · 자원을 여섯에서 열 장까지 한꺼번에 되돌리면 → 다른 인물 전멸, 힘 79만 증가, 추가 턴 같은 끝내기가 난다.
- 되돌린 만큼 되돌려 받음 (인물·지도자, Eustass"Captain"Kid 보5·Sanji & Pudding 보5·Crocodile 보노L·Monkey.D.Luffy 보검L·Charlotte Pudding 보3) · 내 자원이 자원 덱으로 돌아가면 턴에 한 번 → 하나나 둘을 다시 깐다. 되돌리는 값이 사실상 사라진다.
- 되돌아갈 때마다 다른 덤 (인물·지도자, Vinsmoke Reiju 파보L·Killer 보5·Heat 보3·Magellan 보L·Randolph 보1) · 내 자원이 자원 덱으로 돌아갈 때 → 카드를 뽑거나 처치하거나 힘이나 비용이 오른다.
- 자원 앞당겨 깔기 (인물·이벤트·무대·지도자, Ain 보4·Lead Performer "Disaster"·Onigashima Island·Kaido 보8·Holedem 보3) · 자원 덱에서 한 장을 더 깐다 → 상대보다 빨리 비싼 카드에 닿는다. 세워서 까는 것과 눕혀서 까는 것이 값의 차이다.
- 뒤처졌을 때만 앞당김 (인물, Bepo 보4·Franky 보3·Carina 보2·Sanji 파보L·Jean Bart 보4) · 내 자원이 상대보다 적거나 같으면 → 자원을 더 깔거나 처치한다. 되돌리는 값을 낸 뒤 조건이 켜지는 짝이다.
- 훨씬 뒤처지면 싸짐 (인물, Sanji 보6·Cosette 보1) · 내 자원이 상대보다 둘 이상 적으면 → 손의 이 카드가 싸지거나 막는 능력이 생긴다.
- 자원이 여덟이나 열이면 (인물·지도자, Kyoshirou 보5·Shiki 보6·King 보L·O-Nami 보1·Fra-Nosuke 보5·Monkey.D.Luffy 파보L) · 놓인 자원이 여덟이나 열을 채우면 → 뽑기, 돌진, 처치, 상대 모두 약화가 켜진다. 게임 후반을 여는 문이 된다.
- 비었거나 많을 때만 (지도자, Monkey.D.Luffy 보L·Monkey.D.Luffy 빨보L) · 자원이 하나도 없거나 정해진 수 이상일 때만 → 하나를 더 깐다. 중간에서는 꺼져 있어 일부러 비우게 만든다.
- 잠깐 다섯 장 빌림 (인물, Black Maria 보3) · 자원 다섯 장을 눕힌 채 깔아 조건을 채우고 → 턴 끝에 상대와 같은 수가 되도록 되돌린다. 되돌아갈 때의 덤까지 노린다.
- 상대 자원을 줄임 (인물·이벤트, Magellan 보5·Judgment of Hell·Venom Road) · 상대가 → 놓인 자원을 자원 덱으로 되돌린다. 이 인물이 상대 턴에 처치되면 둘을 되돌린다.
- 상대 자원을 눕힘 (인물·이벤트, Scratchmen Apoo 녹2·Hody Jones 녹7·Tot Musica 녹2·Vinsmoke Judge 보8) · 상대의 자원 카드를 → 눕힌다. 상대 턴에 쓰려고 남긴 돈을 없앤다. 다음에 서지 못하게 하는 것도 있다.
- 상대에게도 자원을 줌 (인물, Ms. All Sunday 보4) · 놓으면 상대 인물을 처치하고 → 상대는 자원을 하나 세워서 깔 수 있다. 싼 비용의 대가다.
- 자원 다섯을 눕혀 쓰는 두 번째 쓰임 (이벤트, Divine Departure·Slam Gibson·Gum-Gum Fire-Fist Pistol Red Hawk 노1) · 한 비용짜리 이벤트가 내 턴에는 자원 셋이나 다섯을 더 눕혀 큰 처치가 되고 → 상대 턴에는 싸게 지도자의 힘을 올린다. 한 장이 초반과 후반에 다른 카드다.

## 2. 목숨이 카드 더미다

검색어: 목숨, 손으로, 터짐, 앞면과 뒷면, 채우기, 태우기, 묻기

- 목숨이 손패가 됨 (기본 규칙과 그 응용, Edward.Newgate 빨L·Charlotte Linlin 노L) · 목숨은 엎어 둔 카드 더미다. 맞을 때마다 한 장을 손에 넣는다 → 맞을수록 손이 늘어 역전할 힘이 생긴다. 턴 끝마다 스스로 한 장을 손에 넣는 지도자도 있다.
- 맞을 때 터지는 카드 (열쇳말, Scarlet 보2·Carrot 빨2·Shaka 노5·Thunder Bolt·Fiery Doll) · 피해로 뒤집힌 목숨 카드에 이 표시가 있으면 → 손에 넣는 대신 그 효과를 공짜로 쓸 수 있다. 인물이 바로 나오거나 상대를 처치한다. 마지막 공격이 뒤집히는 까닭이다.
- 목숨이 줄어야 터짐 (인물, Jinbe 노4·Kikunojo 노4·S-Shark 노4·Karasu 노3) · 목숨에서 나온 이 카드는 내 목숨이나 상대 목숨이나 둘의 합이 정한 수 이하일 때만 → 공짜로 나온다.
- 손을 버려 튀어나옴 (인물, Charlotte Cracker 노4·Satori 노5·Kingbaum 노3) · 목숨에서 나온 이 카드는 → 손 한 장이나 목숨 한 장을 버려야 놓인다.
- 일하고 손으로 (인물, Fugetsu Omusubi 노3·Jinbe 노5·Charlotte Brulee 노3) · 목숨에서 나오면 작은 효과를 낸 뒤 → 버려지지 않고 손에 들어온다.
- 터짐 표시가 연료 (지도자·인물, Nico Robin 보노L·Belo Betty 빨노L·Streusen 노1·Nami 노5·Arlong 녹노L) · 손에 있는 터짐 표시 카드를 버리거나 내면 → 자원, 처치, 힘을 얻는다. 목숨에 못 묻힌 카드에도 쓸모가 생긴다.
- 목숨을 손으로 가져와 값을 냄 (인물·이벤트, Charlotte Smoothie 노4·Hody Jones 녹7·Cavendish 빨4·Zeus 노2·Sanji 노2) · 스스로 목숨 한 장을 손에 넣으면 → 돌진, 힘, 처치, 배치를 얻는다. 손은 늘고 질 날은 가까워진다.
- 목숨을 태움 (인물·이벤트, Thunder Bolt·Enel 노7·Kingdom Come·Portgas.D.Ace 노6) · 목숨 카드를 손에 넣지 않고 버리면 → 큰 처치를 하거나 죽을 인물이 산다. 목숨을 하나만 남기는 카드도 있다.
- 목숨 채우기 (인물·이벤트·지도자, Charlotte Daifuku 노4·Enel 노10·...I Want to Live!!·Mont Blanc Noland 노5) · 덱 위 카드를 → 목숨에 얹는다. 대개 목숨이 한둘 이하일 때만 켜진다.
- 0이 되는 순간 하나 (지도자, Enel 노L) · 상대 턴에 목숨이 0이 되면 한 번 → 덱에서 하나를 채우고 손 한 장을 버린다.
- 손에서 목숨으로 묻음 (인물·이벤트, Kouzuki Hiyori 노2·Heavenly Fire·Trafalgar Law 노7·Jewelry Bonney 노3) · 손의 카드를 골라 목숨 맨 위에 올린다 → 맞을 때 터질 카드를 미리 심는다. 목숨 한 장을 손에 넣고 바꾸는 꼴이 많다.
- 목숨 순서 보기 (인물·지도자·이벤트, Charlotte Katakuri 노4·Charlotte Pudding 노2·Viola 노2·Makino 노1·Flame Dragon King) · 나나 상대의 목숨 맨 위를 몰래 보고 → 맨 위나 맨 밑에 둔다. 언제 맞아야 할지, 지금 때려도 되는지 알게 된다.
- 앞면 목숨 (지도자·인물, Kyros 검노L·Charlotte Pudding 보노L·Vegapunk 노L·Eustass"Captain"Kid 노L) · 목숨 카드를 뒤집어 앞면으로 두는 것이 값이 된다 → 처치, 자원, 세우기를 얻는다. 모두 앞면이 되면 더 낼 수 없다.
- 다시 엎어 값을 냄 (인물·이벤트, Otohime 노1·Neptune 노5·Shanks 노7·Candy Maiden) · 앞면이 된 목숨을 다시 엎으면 → 뽑기, 처치 같은 덤을 얻는다. 뒤집는 지도자와 되감는 부하가 짝을 이룬다.
- 앞면 목숨은 손에 안 옴 (지도자, Monkey.D.Luffy 검노L) · 이 지도자는 앞면 목숨을 맞으면 손 대신 → 덱 밑에 넣는다. 목숨이 0일 때 인물 카드를 앞면 목숨으로 둘까지 얹는다.
- 목숨을 맡겼다가 턴 끝에 버림 (지도자, Portgas.D.Ace 파노L) · 덱 위에서 인물을 골라 앞면 목숨으로 얹는다 → 턴이 끝나면 앞면 목숨이 모두 버려진다. 그 전에 꺼내 쓰는 카드를 찾게 된다.
- 목숨에서 꺼내 놓음 (지도자·인물, Trafalgar Law 녹노L·Sabo 노2) · 목숨 맨 위를 뒤집어 정해진 인물이면 → 바로 놓는다. 미리 올려 둔 카드와 맞물린다.
- 인물을 목숨에 묻음 (인물·이벤트, Charlotte Katakuri 노8·Gastino 노3·Merman Combat Ultramarine·Otama 노1) · 상대 인물을 버리게 하지 않고 → 상대 목숨에 앞면으로 넣는다. 자리는 비지만 목숨 하나가 늘고, 맞으면 손으로 돌아간다.
- 내 인물이 목숨이 됨 (인물·지도자, Kouzuki Momonosuke 노5·Sabo 빨노L·Capone"Gang"Bege 노2) · 내 인물을 → 내 목숨에 얹는다. 놓을 때 효과를 쓴 인물을 목숨으로 바꾸거나 죽을 인물을 살린다.
- 손에 안 주고 때림 (열쇳말, Roronoa Zoro 보6·Bellamy 노5·Zeus 노3) · 이 인물이 목숨을 깎으면 → 그 카드는 손에도 들어가지 않고 터지지도 않은 채 버려진다.
- 두 번 깎음 (열쇳말, Portgas.D.Ace 빨5·Gecko Moria 파4·Prometheus 노3) · 이 인물의 공격이 지도자에게 들어가면 → 목숨이 두 장 깎인다.
- 싸우지 않고 목숨을 깎음 (지도자·인물·이벤트, Kaido 보L·Tropical Torment·Eustass"Captain"Kid 노8·Camie 노1) · 공격 없이 → 상대 목숨 카드를 버리게 한다. 상대 목숨이 셋 이상일 때만 되어 마무리로는 못 쓰는 것이 많다.
- 목숨을 손으로 못 가져가게 함 (인물·이벤트·지도자, Edward.Newgate 빨9·Hody Jones 녹L·You May Be a Fool...but I Still Love You) · 이번 턴에 자기 효과로는 목숨을 손에 넣지 못한다 → 턴 끝에 목숨을 잃는 지도자의 벌을 피하는 데 쓰인다.
- 목숨 수만큼의 비용까지 (인물·이벤트, Gedatsu 노5·Hino Bird Zap·Charlotte Opera 노6·Yamato 노9) · 처치할 수 있는 비용의 상한이 → 상대 목숨 수나 내 목숨 수나 둘의 합이다. 상대가 덜 맞았을수록 세다.
- 목숨이 상대보다 적으면 (인물·이벤트, Charlotte Cracker 노4·Atlas 노5·Roronoa Zoro 노3·Buzz Cut Mochi) · 내 목숨이 더 적은 동안 → 돌진, 두 번 깎기, 싸움에서 안 죽기가 켜진다.
- 목숨이 둘 이하면 (인물·이벤트, Jozu 빨4·Moby Dick 빨2·Portgas.D.Ace 노10·Radical Beam!!) · 내 목숨이 한둘까지 줄면 → 힘, 돌진, 뽑기가 켜진다.
- 목숨이 움직일 때 (인물·지도자, Nami 파노L·Kalgara 노5·Jewelry Bonney 노3·Lieutenant Spacey 노3) · 누구의 목숨이든 줄거나 손에 들어오면 → 카드를 뽑거나 힘이 오른다.
- 상대가 스스로 목숨을 줄이게 함 (인물·이벤트, Trafalgar Law 파6·Koala 검노L) · 상대 손이 여섯 이상이거나 상대가 비싼 인물을 내면 → 상대는 목숨 한 장을 손에 넣는다.

## 3. 공격하고 막는다

검색어: 돌진, 대신 맞기, 못 막게, 손을 버려 막기, 다시 공격, 공격 금지

- 공격한 사람만 눕는다 (기본 규칙과 그 응용, Roronoa Zoro 녹4·Trafalgar Law 녹5) · 공격하려면 눕혀야 하고, 상대는 누워 있는 인물과 지도자만 공격할 수 있다 → 공격한 인물은 다음 상대 턴에 표적이 된다.
- 나온 턴에 때림 (열쇳말, Roronoa Zoro 빨3·Monkey.D.Luffy 빨5·Shanks 빨9·Nefeltari Vivi 빨파L) · 원래 나온 턴에는 공격할 수 없는데 → 이 표시가 있으면 바로 공격한다. 하나에게 빌려주는 지도자도 있다.
- 나온 턴에 인물만 때림 (인물·무대·지도자, Fisher Tiger 녹5·Corrida Coliseum·Koby 빨검L·Shirahoshi 녹4) · 나온 턴에 → 상대 인물은 공격할 수 있지만 지도자는 못 친다.
- 서 있는 상대도 때림 (인물, Franky 빨3·Page One 보4·Cavendish 검5·Borsalino 빨3·Koby 검8) · 원래는 누운 인물만 칠 수 있는데 → 서 있는 인물도 공격한다. 이 능력을 다른 인물에게 주는 부하도 있다.
- 공격을 대신 맞음 (열쇳말, Blueno 녹2·Boa Hancock 파3·Fukurou 검3) · 상대가 공격하면 이 인물을 눕혀 → 공격 대상을 자기로 바꾼다.
- 막으면 덤 (인물, Crocodile 파5·Monet 녹3·Jinbe 빨4·Hina 검5·Shinobu 노3) · 막는 순간 → 상대를 눕히거나 덱 밑으로 보내거나 새 인물을 내거나 상대의 공격을 묶는다.
- 못 막게 함 (인물·이벤트, Monkey.D.Luffy 빨5·Usopp 빨2·Diable Jambe·Shanks 빨9·Prince Grus 빨1) · 이 공격에는 → 상대가 대신 맞는 인물을 쓸 수 없다. 힘이 높은 것만, 또는 낮은 것만 막는 변형이 있다.
- 막으면 손해 (인물, Monkey.D.Luffy 빨10·Zeff 파3·Gol.D.Roger 빨10) · 상대가 대신 맞는 능력을 쓰면 → 큰 인물이 처치된다. 어느 한쪽의 목숨이 0일 때 쓰면 곧바로 내가 이기는 카드도 있다.
- 막기가 생기는 조건 (인물, Gaimon 녹1·Kouzuki Toki 녹1·Borsalino 파2·Nefeltari Vivi 검1·Carne 보1) · 짝이 되는 인물이 있거나, 손이 적거나, 버린 카드가 많으면 → 대신 맞는 능력이 생긴다.
- 공격 목표를 돌림 (이벤트, Oh Come My Way) · 자원을 되돌리면 → 공격 대상을 내가 고른 다른 인물로 바꾼다.
- 나만 때려 (인물, Eustass"Captain"Kid 녹8) · 이 인물이 누워 있는 동안 → 상대는 다른 것을 공격할 수 없다. 눕는 것이 약점이 아니라 능력이 된다.
- 손을 버려 막기 (기본 규칙과 그 응용, Gum-Gum Rain·Gordon 녹2·Ratchet 빨1·Kouzuki Oden 빨녹L) · 공격받으면 손의 카드를 버려 적힌 만큼 힘을 올린다. 이 카드들은 → 정해진 종족의 카드를 몇 장이든 버려 올리거나, 원래 막는 값이 없는 카드에 값을 준다.
- 버릴수록 커짐 (지도자·인물, Portgas.D.Ace 빨L·Shanks 파7) · 싸울 때 손에서 이벤트나 아무 카드를 원하는 만큼 버리면 → 장마다 힘이 1000 오른다.
- 막으면서 되받아침 (이벤트, Gum-Gum Fire-Fist Pistol Red Hawk 빨2·Punk Gibson·Overheat·Shockwave) · 상대 턴에 쓰는 이벤트로 힘을 올려 막고 → 이어서 상대 인물을 처치하거나 눕히거나 손으로 돌린다.
- 공격받을 때 쓰는 능력 (인물·지도자, Mr.4(Babe) 보5·Mr.5(Gem) 보7·Charlotte Katakuri 보L·Izo 빨5) · 상대가 공격을 선언하면 → 자원이나 손을 내고 힘을 올리거나 상대를 약하게 하거나 처치한다.
- 싸우고 나면 (인물, Ice Oni 파8·Mr.2.Bon.Kurei(Bentham) 검5·Isuka 검3·Basil Hawkins 녹5·Chinjao 검5) · 인물과 싸운 뒤 → 상대를 덱 밑으로 보내거나, 둘 다 처치하거나, 다시 서거나, 카드를 뽑는다.
- 몇 번이고 다시 섬 (인물·지도자, Kouzuki Oden 녹8·Roronoa Zoro 녹9·Monkey.D.Luffy 검7·Eustass"Captain"Kid 녹L·Kuro 녹L) · 자원, 버린 카드, 손을 값으로 내면 → 공격한 뒤 다시 서서 또 공격한다.
- 턴 끝에 서서 막을 준비 (인물, Eustass"Captain"Kid 녹7·Daddy Masterson 녹4·Donquixote Rosinante 녹파L) · 공격한 뒤 턴이 끝날 때 다시 서서 → 상대 턴에 막거나 표적에서 벗어난다.
- 공격 못 함 (지도자·인물, Vegapunk 노L·Iceburg 보L·Oars 검4) · 이 지도자는 공격할 수 없는 대신 → 턴마다 좋은 능력을 쓴다. 센 인물은 부하를 희생해야 이번 턴의 금지가 풀린다.
- 상대를 못 때리게 함 (인물, Issho 파6·Mr.3(Galdino) 파2·Boa Hancock 파6·S-Snake 노5·Smoker 검6) · 고른 상대 인물은 → 다음 상대 턴이 끝날 때까지 공격할 수 없다.
- 때리려면 손 두 장 (인물, Edward.Newgate 파10) · 목숨이 둘 이하일 때 놓으면 상대 인물 모두가 → 공격할 때마다 손 두 장을 버려야 한다.
- 속성에 강함 (인물, Dracule Mihawk 파6·Monkey.D.Garp 파6·Smoker 검3·Zephyr 보7) · 인물마다 베기, 때리기 같은 속성이 하나 있다. 정해진 속성과 싸우면 → 처치되지 않거나 힘이 오른다.
- 지도자에겐 안 죽음 (인물, Uta 검2·Crocodile 녹4) · 지도자의 공격으로는 → 처치되지 않는다.

## 4. 눕히고 세운다

검색어: 눕히기, 세우기, 못 일어나기, 누운 수 세기

- 눕혀서 표적으로 만듦 (인물·이벤트, Scratchmen Apoo 녹1·Gum-Gum Giant Pistol·Kuroobi 녹4·The Ark Noah) · 상대 인물을 눕힌다 → 막지도 공격하지도 못하고 내 공격의 표적이 된다.
- 누운 것만 처치 (인물·이벤트, Killer 녹3·Demon Face·Ryuma 녹4·Donquixote Doflamingo 녹1) · 누운 상대 인물만 → 처치할 수 있다. 눕히는 카드와 처치하는 카드를 이어 쓴다. 한 장에 둘을 담은 이벤트도 있다.
- 다음 턴에 못 일어남 (인물·이벤트·지도자, Donquixote Doflamingo 녹10·Carrot 녹5·Electrical Luna·Foxy 보L·Law & Bepo 녹10) · 누운 상대의 인물, 지도자, 자원은 → 다음 상대 턴에 서지 못한다.
- 눕지 않게 함 (인물, Arlong 녹3·Hatchan 녹4) · 상대 인물 하나를 상대의 다음 턴 끝까지 눕지 못하게 한다 → 눕지 못하니 공격도 막기도 못 한다.
- 내 인물이 누워 있을수록 (인물·이벤트, Usopp 녹4·Sakazuki 녹6·Raizo 녹3·Lim 녹3·Bartholomew Kuma 노6) · 누운 내 인물이 둘 이상이면 → 뽑기, 처치, 다시 서기가 켜진다. 먼저 공격한 뒤 카드를 내게 된다.
- 눕혀서 나오는 규칙 (지도자, Lim 녹보L) · 내 인물은 모두 눕혀서 나온다. 대신 자원 셋을 눕히면 → 손의 인물을 공짜로 내고 자원도 하나 깐다. 누운 수를 세는 카드가 곧바로 켜진다.
- 누운 카드 수를 셈 (이벤트·인물, The Billion-fold World Trichiliocosm·Nekomamushi 녹5·Roddy 녹1·Jewelry Bonney 녹5) · 자원까지 합쳐 누운 카드가 정한 수 이상이면 → 힘, 돌진, 처치가 열린다.
- 내 인물을 눕혀 값을 냄 (이벤트·인물, You Can Be My Samurai!!·Garchu·Kuina 녹4·We Would Never Sell a Comrade to an Enemy!!!) · 공격할 인물을 대신 눕히면 → 뽑기, 상대 눕히기, 이번 턴 동안의 보호를 얻는다.
- 지도자나 무대를 눕혀 값을 냄 (인물, Leo 검1·Usopp 검4·Nami 검2·Kyros 검3) · 지도자의 공격을 포기하고 눕히면 → 처치, 뽑기, 버리게 하기를 한다. 죽을 인물을 대신해 눕기도 한다.
- 눕히면 반응 (인물, Bartolomeo 녹3·Perona 녹4) · 내 효과로 인물이 누울 때 턴에 한 번 → 손을 고르거나 자원 하나가 선다.
- 아무도 못 일어나는 새장 (무대, Birdcage) · 놓여 있는 동안 비용이 낮은 인물은 양쪽 모두 서지 못한다. 자원 열 장이 되는 턴 끝에 → 누운 낮은 비용 인물을 모두 처치하고 사라진다.
- 다른 인물로 바뀌는 구조 (지도자·이벤트, Trafalgar Law 빨녹L·Chambres·Trafalgar Law 녹5) · 내 인물 하나를 손으로 돌리고 → 다른 색의 인물을 공짜로 낸다. 놓을 때 효과를 다시 쓰고 자리도 바꾼다.

## 5. 상대 인물을 치우고 내 인물을 살린다

검색어: 처치, 되돌리기, 덱 밑, 비용 깎기, 대신 죽기, 능력 지우기

- 처치, 되돌리기, 덱 밑 (기본 분류, Donquixote Doflamingo 파7·Jinbe 파4·Trafalgar Law 빨보L) · 상대 인물을 치우는 길이 셋이다. 처치는 죽을 때 효과를 부르고 버림 더미에 쌓인다. 손으로 돌리면 다시 나올 때 효과가 또 난다 → 덱 밑으로 보내면 둘 다 막힌다.
- 힘을 깎아 처치 (이벤트·인물, Round Table·Chaka 빨3·Fire Fist 빨2·Ain 빨3) · 상대 힘을 먼저 내리고 → 정한 힘 이하면 처치한다. 약화와 처치가 두 장으로 나뉜다.
- 비용을 깎아 처치 (인물·지도자·무대, Hina 검3·Sakazuki 검L·Koby 검1·Rob Lucci 검L·Navy HQ) · 이번 턴 상대 인물의 비용을 내린다 → 비용 0인 인물만 치는 카드로 처치한다. 비용이 두 번째 체력처럼 쓰인다.
- 비용 0이 있으면 (인물·지도자, Smoker 검5·Onigumo 검5·Smoker 검L·Makino 검2) · 어디든 비용 0인 인물이 있으면 → 두 번 깎기, 힘, 뽑기가 켜진다.
- 비용을 상시로 깎음 (인물·지도자, Kuzan 검10·Issho 검8·Kalifa 검4·Issho 녹검L) · 내 턴 동안 → 상대 인물 모두의 비용이 줄어 있다.
- 내 비용을 올림 (인물·지도자, Morley 검4·Heracles 검1·Usopp 파검L·Monkey.D.Luffy 검L·Hina 검4) · 놓인 내 인물의 비용이 오른다 → 비용으로 고르는 처치를 피하고, 비용이 높은 인물이 있어야 켜지는 카드의 조건이 된다.
- 비용 여덟이 있으면 (인물·이벤트·지도자, Jinbe 검5·Nico Robin 검6·Monkey.D.Luffy 검8·Ursa Shock) · 내게 비용 여덟이나 열 이상인 인물이 있으면 → 처치, 돌진, 뽑기가 켜진다. 비용을 올려 채울 수 있다.
- 주고받는 처치 (인물·이벤트, Stussy 검9·Hakuba 검5·Marshall.D.Teach 빨4) · 내 인물 하나를 버리면 → 상대 인물을 처치하거나 크게 약하게 한다.
- 둘의 합으로 처치 (이벤트·인물, Get Out of Here!·Sabo 빨6) · 힘의 합이 정한 값 이하가 되도록 → 둘까지 골라 처치한다.
- 상대가 고르게 함 (인물, Monkey.D.Luffy 파4·Tsuru 파5) · 내 손 두 장을 버리면 → 상대가 스스로 고른 자기 인물 하나를 손이나 덱 밑으로 보낸다.
- 판을 비움 (인물·이벤트, Kaido 보10·Shanks 검9·It's a Waste of Human Life!!) · 이 인물만 남기거나 낮은 비용의 인물을 모두 → 치운다. 마지막 것은 양쪽 손도 다섯 장으로 줄인다.
- 한 종족만 노림 (이벤트·인물, There’s No Longer Any Need for the Seven Warlords of the Sea!!!·Zephyr 빨5·Ice Block Partisan) · 정해진 무리나 속성, 터짐 표시가 있는 상대만 → 처치하거나 약하게 한다. 값에 견줘 세다.
- 처치 못 함 (인물·이벤트, Smoker 검5·Vergo 검5·Union Armada·Yasakani Sacred Jewel) · 효과로는(또는 싸움으로는) → 처치되지 않는다. 대개 둘 중 하나만 막아 준다.
- 대신 값을 내고 삶 (인물·지도자, Portgas.D.Ace 빨5·Pica 녹4·Sanji 보3·Koby 빨검L·Borsalino 파4·Enel 노7) · 이 인물이 치워질 때 → 대신 힘을 깎거나, 다른 인물을 눕히거나, 자원이나 손이나 버린 카드를 낸다.
- 부하가 대신 (인물, Monster 빨3·Sabo 파4·Tashigi 녹3·Donquixote Rosinante 파1·Crocodile & Mihawk 파8) · 다른 인물이 치워질 때 → 이 인물이 대신 버려지거나 눕거나 손으로 돌아간다.
- 글을 지움 (이벤트·인물, Black Hole·Black Vortex·Zephyr (Navy) 보7·Marshall.D.Teach 검10·Liberation) · 상대 인물이나 지도자의 능력을 → 이번 턴 동안 없앤다. 그 뒤 조건에 맞으면 처치까지 한다.
- 놓을 때 효과 금지 (지도자, Marshall.D.Teach 검L) · 이 지도자를 쓰면 내 인물의 놓을 때 효과가 모두 꺼진다. 손을 한 장 버리면 → 상대의 놓을 때 효과도 다음 상대 턴 끝까지 꺼진다.

## 6. 인물이 나오고 죽고 다시 나온다

검색어: 놓을 때, 죽을 때, 공짜로 놓기, 짝, 변신, 할인

- 죽을 때 남기는 것 (열쇳말, Bartholomew Kuma 파4·Usopp 빨4·Blueno 검5·Rob Lucci 검5) · 처치되면 → 다른 인물이 나오거나, 상대를 처치하거나, 카드를 남긴다.
- 죽으며 다음 단계로 (인물, Baron Tamago 보3·Viscount Hiyoko 보5·Count Niwatori 보6) · 상대 턴에 처치되면 자원 하나를 되돌리고 → 다음 모습의 인물이 나온다. 셋이 차례로 이어져 빙글 돈다.
- 죽었다가 돌아옴 (인물, Marco 빨5·Marco 파3·Marco 파4·Thatch 파4) · 처치되면 손에서 카드를 버리고 → 버림 더미에서 눕혀 다시 나오거나 손에 들어온다. 치워지는 대신 카드 한 장이 되는 것도 있다.
- 자기를 버려 큰 모습으로 (인물, Vinsmoke Ichiji 보4·Alber 보4·Charlotte Katakuri 보2·Kouzuki Hiyori 녹4·Blueno 검5) · 값싼 인물을 버리면 → 같은 이름이나 무리의 비싼 인물이 손이나 버림 더미에서 나온다.
- 버려진 짝을 함께 치움 (인물·이벤트, Kin'emon 녹2·Plague Rounds) · 놓인 인물과 버림 더미의 다른 조각을 덱 밑에 넣으면 → 온전한 큰 인물을 낸다. 다른 하나는 상대나 내 인물을 치우며 버린 인물을 꺼낸다.
- 손에서 공짜로 하나 더 (인물·이벤트, Wanda 녹2·Magellan 보3·Crocodile 파7·Donquixote Doflamingo 보8) · 놓으면 같은 무리의 더 싼 인물이 → 손에서 함께 나온다.
- 짝을 부름 (인물, Sarfunkel 녹2·Rock 빨2·Sham 녹3·Ulti 보4·Bonk Punch 빨4) · 정해진 이름의 짝이 손에 있으면 → 바로 함께 놓는다. 짝이 있으면 서로 더 세지거나 죽지 않는다.
- 버림 더미에서 불러냄 (인물·지도자·무대, Gecko Moria 검L·Gecko Moria 검8·Sengoku 검7·Thriller Bark·Page One 검5) · 버린 인물을 → 비용 없이 놓는다. 눕혀서 나오는 것이 많아 막는 데는 못 쓴다.
- 여러 이름을 한꺼번에 (인물, Vinsmoke Judge 보8·Curly.Dadan 노5) · 이름이 서로 다른 작은 인물을 → 넷까지(또는 정해진 셋을) 한 번에 놓는다.
- 덱 맨 위를 뒤집어 놓음 (지도자·인물·이벤트, Donquixote Doflamingo 파L·Sanji 파9·I Will Make Whitebeard the King of the Pirates·Portgas.D.Ace 파5) · 맨 위 카드가 조건에 맞는 인물이면 → 공짜로 놓는다. 위를 고르는 카드로 확률을 높인다.
- 비용 깎기 (지도자·무대·인물, Kin'emon 녹L·Mary Geoise·Uta 빨6·Shanks 빨9·Soba Mask 보7) · 인물이 한 명 이하이거나, 큰 인물이 이미 있으면 → 다음 인물이나 손의 이 카드가 싸진다. 놓이면서 조건이던 인물을 손으로 돌리는 것도 있다.
- 혼자여야 켜짐 (인물·지도자, Buggy 녹4·Itomimizu 보3·Monkey.D.Luffy 녹보L·Saint Charlos 검3) · 같은 이름이 없거나, 내 인물이 모두 한 무리여야 → 능력이 켜진다. 섞어 짜지 못하게 한다.
- 능력 없는 인물을 아낌 (지도자·인물·이벤트, Sanji 녹파L·Uta 빨L·Usopp 파4·Diable Jambe Venaison Shoot) · 글이 없는 인물을 내거나 갖고 있으면 → 자원이 서거나 힘이 오르거나 공짜로 나온다. 빈 카드를 넣을 이유가 된다.
- 놓을 때 효과 없는 인물에게 돌진 (지도자, Sanji 빨L) · 놓을 때 효과가 없는 인물 하나에게 → 나온 턴에 공격할 힘을 준다.
- 이번 턴에 나온 인물만 (인물, Kaido 검9·Marshall.D.Teach 검10·Shiryu 검4·Tashigi 검5) · 자기 턴에 쓰는 능력이지만 나온 턴에만 켜진다 → 놓을 때 효과를 끄는 상대를 피해 간다.
- 이름을 겸함 (인물, Chopperman 녹5·Sogeking 파7·Yamato 녹4·Olin 노7) · 규칙상 다른 인물의 이름으로도 친다 → 그 이름을 부르는 카드의 도움을 모두 받는다.

## 7. 손에 든 카드를 다룬다

검색어: 손패, 버리기, 뽑기, 보여 주기, 상대 손, 이벤트

- 놓으면서 고르고 버림 (인물·이벤트, Kaya 파1·Queen 보5·Kalifa 검4·Monkey.D.Garp 파3) · 두 장을 뽑고 한두 장을 버리거나 덱 밑에 둔다 → 손은 그대로지만 질이 오르고 버림 더미도 찬다.
- 손이 적을수록 셈 (인물·지도자, Hamlet 파3·Inazuma 파6·Emporio.Ivankov 파L·Morley 파4·Monkey.D.Luffy 파L) · 손이 정한 장수 이하면(한두 장이나 0장까지) → 뽑기, 힘, 막기 금지가 켜진다. 카드를 다 내버리게 된다.
- 손이 많을수록 셈 (인물, Gecko Moria 파4·Smiley 파3·Kuzan 파6) · 손에 다섯 장 이상이거나 장수마다 → 힘과 비용이 오르고 두 번 깎는다. 거꾸로 손이 많으면 공격 못 하는 인물도 있다.
- 버리면 뽑아 채움 (지도자, Kuzan 파L) · 내 해군 카드의 효과로 손을 버리면 → 버린 수만큼 뽑는다. 버리는 값이 붙은 카드가 전부 공짜가 된다.
- 손을 보여 주어 값을 냄 (지도자·인물·이벤트, Silvers Rayleigh 빨L·Jinbe 빨3·Kingdew 파4·Phoenix Brand) · 손에서 이벤트나 같은 무리의 카드 두 장을 보여 주면 → 힘, 돌진, 처치를 얻는다. 카드를 잃지 않지만 손을 들킨다.
- 손 바꾸기 (인물·이벤트, Sasaki 파3·Yamato 보1·I Smell Adventure!!!) · 손을 덱에 섞거나 밑에 넣고 → 같은 수를 새로 뽑는다.
- 정한 장수까지 뽑음 (인물·이벤트, Emporio.Ivankov 파7·DEATH WINK) · 손이 두세 장이 되도록 → 모자란 만큼 뽑는다. 먼저 다 쓰고 낼수록 이득이다.
- 상대 손 버리게 함 (인물·이벤트, X.Drake 보5·Trafalgar Law 보4·Issho 검8·Perona 검4·Negative Hollow) · 상대가 손에서 한두 장을 버린다 → 상대 손이 다섯이나 일곱 장 이상일 때만 되는 것이 많아 손을 쌓는 쪽을 벌한다.
- 상대 손을 엿봄 (인물, Bao Huang 보2·Arlong 파4·Morgans 검2) · 상대 손에서 엎어진 카드를 골라 보게 한다 → 그것이 이벤트면 목숨 하나를 덱 밑으로 보내기도 한다.
- 상대 손을 새로 뽑게 함 (인물, Charlotte Pudding 파4) · 상대가 손을 모두 덱에 섞고 → 다섯 장을 새로 뽑는다. 많이 쌓은 손과 찾아 둔 카드를 지운다.
- 상대 손을 덱 밑으로 (인물, Gion 파4·Shakuyaku 파5·Trafalgar Law 파4) · 상대가 이벤트를 쓰거나 내가 인물을 치우면 → 상대는 손 한 장을 덱 밑에 넣는다. 버림 더미를 쓰는 상대에게도 이득을 주지 않는다.
- 덱에서 우리 편 찾기 (이벤트·인물, Whitebeard Pirates·Nami 녹1·Usopp 파2·Brannew 검2) · 덱 위 몇 장을 보고 정해진 무리의 카드를 한 장 보여 주며 손에 넣는다. 나머지는 덱 밑에 넣거나 → 버려서 버림 더미를 채운다.
- 이벤트를 쓰면 덤 (지도자·인물, Crocodile 파보L·Page One 파4·Sugar 빨보L) · 이벤트를 쓸 때 → 카드를 뽑거나 자원을 하나 더 깐다.
- 상대가 이벤트를 쓰면 (인물, Usopp 빨2·Franky 빨4·Gion 파4) · 상대가 이벤트를 쓰면 → 내가 뽑거나 내 인물 모두가 세지거나 상대 손이 준다.
- 버린 이벤트를 센다 (인물·이벤트, Mr.1(Daz.Bonez) 파5·Vinsmoke Reiju 보4·Sanji 보3·Concasser) · 버림 더미에 쌓인 이벤트가 넷 이상이거나 몇 장마다 → 힘, 비용, 막기가 붙는다.
- 지도자가 이벤트를 대신 써 줌 (지도자, Sanji 파보L) · 자원 하나를 되돌리면 → 손의 이벤트를 비용 없이 쓴다.

## 8. 버림 더미와 덱의 바닥을 쓴다

검색어: 버림 더미, 쌓인 수, 되돌리기, 덱 비우기, 다른 승리

- 버림 더미가 열이나 열다섯 장이면 (이벤트·인물, Barrier!!·Trueno Bastardo·Nefeltari Vivi 검1·Jesus Burgess 검5·...I Want to Live!!) · 버린 카드가 정한 장수 이상이면 → 막는 힘, 처치 한도, 목숨 채우기가 더해진다.
- 쌓인 만큼 힘 (인물, Kumacy 검2·Jesus Burgess 검4·Sanjuan.Wolf 검4) · 버린 카드 네다섯 장마다 → 힘이나 비용이 오른다.
- 내 덱을 버려 채움 (인물·이벤트·지도자, Victoria Cindry 검1·Taralan 검2·Finger Pistol·Gecko Moria 검L) · 내 덱 위 카드를 → 버린다. 버림 더미를 쓰는 카드가 빨리 켜지지만 덱이 줄어든다.
- 버림 더미를 덱에 돌려 값을 냄 (인물·이벤트·지도자, Rob Lucci 검6·Spandine 검3·Monkey.D.Luffy 검5·Elizabello II 검4·Imperial Flame) · 버린 카드 몇 장을(많게는 스무 장을) 덱에 되돌리면 → 처치, 돌진, 큰 힘을 얻는다. 덱이 떨어지는 것도 막는다.
- 상대 버림 더미를 치움 (인물, Viola 검2·Berry Good 검4·Brook 검6·Charlotte Mont-d'or 보3) · 상대가 버린 카드를 → 덱 밑으로 돌려보내 조건을 끈다.
- 덱이 다 떨어지면 이김 (지도자, Nami 파L) · 원래 덱이 떨어지면 지는데 → 이 지도자는 이긴다. 상대 목숨을 깎을 때마다 내 덱을 버린다.
- 때리면 덱이 깎임 (인물·이벤트, Usopp 파4·Zeff 파5·Gaimon 파2·Usopp's Rubber Band of Doom!!!) · 상대 목숨에 피해를 주면 → 내 덱 위 카드를 원하면 일곱 장까지 버린다. 덱이 스무 장 이하가 되면 켜지는 인물이 따로 있다.

## 9. 지도자 카드가 덱의 틀을 정한다

검색어: 지도자, 색, 덱 구성, 지도자 공격

- 지도자가 덱을 정함 (기본 규칙과 그 응용, Silvers Rayleigh 빨L·Roronoa Zoro 빨L) · 게임 내내 놓인 지도자의 색이 덱에 넣을 색을 정하고 이름과 무리가 카드의 조건이 된다. 하나는 → 비용이 다섯 이상인 카드를 아예 넣지 못하는 대신 작은 인물을 키운다.
- 두 색 지도자를 우대 (인물·이벤트, Nefeltari Vivi 파3·Let Us Begin the World of Violence!!!·Monkey.D.Luffy 보6) · 지도자가 두 색이면 → 뽑거나 돌진하거나 더 센 효과가 난다. 두 색 지도자는 대개 목숨이 하나 적다.
- 지도자 힘을 깎아 값을 냄 (인물, Koza 빨3·Igaram 빨2·Super Spot-Billed Duck Troops 빨2·Toh-Toh 빨1) · 서 있는 지도자의 힘을 이번 턴 동안 5000 깎으면 → 힘, 찾기, 되돌리기를 얻는다. 공격하지 않는 지도자와 짝이 되고, 지도자 힘이 0일 때 뽑는 카드도 있다.
- 지도자를 묶음 (인물·이벤트, Arlong 녹4·Capone"Gang"Bege 노3·Foxy 보L) · 상대 지도자를 → 공격하지 못하게 하거나 다음 턴에 서지 못하게 한다.
- 지도자를 다시 세움 (이벤트·지도자·인물, I'm invincible·Out-of-the-Bag·Megaton Nine-Tails Rush·Rob Lucci 검L·Roronoa Zoro 녹L) · 공격한 지도자가 → 다시 서서 한 번 더 공격한다. 인물과 싸운 뒤에만 되는 것도 있다.
- 몇 장이든 넣는 카드 (인물, Pacifista 파4) · 같은 카드는 원래 넉 장까지인데 → 이 카드는 장수 제한이 없다.

## 10. 힘을 바꾸고 운에 건다

검색어: 힘, 베끼기, 문턱, 도박, 추가 턴, 비례

- 남의 힘을 베낌 (인물·지도자, Mr.2.Bon.Kurei(Bentham) 보4·Shuraiya 빨3·Koby 빨7) · 이 인물의 원래 힘이 → 고른 상대나 상대 지도자의 힘과 같아진다. 내 지도자의 원래 힘을 정해진 값으로 올리는 것도 있다.
- 0으로 만듦 (인물, Ain 빨7) · 상대 인물 하나의 힘을 → 이번 턴 동안 0으로 한다.
- 힘이 7000이 되면 (인물·지도자, Inazuma 빨4·Lindbergh 빨4·Emporio.Ivankov 빨4·Smoker 빨녹L) · 이 인물(또는 내 인물 하나)의 힘이 7000 이상으로 오르면 → 숨은 능력이 켜진다. 자원을 얹거나 강화해서 문턱을 넘긴다.
- 상대가 크면 켜짐 (인물·이벤트, Sanji 빨6·Bear.King 빨5·Silvers Rayleigh 빨5·Glorp Web!!) · 상대에게 힘이 센 인물이 있으면 → 돌진, 뽑기, 싸움에서 안 죽기가 켜진다.
- 상대 턴에만 셈 (인물, Tony Tony.Chopper 빨3·Bartolomeo 빨2·Megalo 노3·Roronoa Zoro 녹5) · 상대 턴 동안에만 → 힘이 크게 오른다. 막는 데 쓰는 인물이 된다. 거꾸로 내 턴에만 센 인물도 있다.
- 다음 내 턴까지 이어짐 (지도자·인물, Kouzuki Oden 빨녹L·Eustass"Captain"Kid 보7·Uta 보8) · 이번 턴이 아니라 다음 내 턴 시작까지 → 지도자나 인물의 힘이 오른다. 공격과 수비에 모두 쓰인다.
- 숫자를 불러 맞히는 도박 (이벤트·인물, Cognac Mama-Mash·Charlotte Oven 보4·Charlotte Perospero 보5·Charlotte Linlin 보10) · 비용 숫자를 하나 부르고 상대 덱 맨 위를 뒤집는다 → 맞으면 처치, 뽑기, 큰 힘을 얻는다. 상대 덱 위를 미리 보는 지도자와 짝이 된다.
- 내 덱 위로 하는 도박 (인물·이벤트, Nami 빨2·Sorry. I'm a Goner.·People's Dreams Don't Ever End!!·Speed Jil 파4) · 내 덱 맨 위 카드의 힘, 비용, 무리가 조건에 맞으면 → 힘이나 돌진을 얻는다.
- 내 턴 끝에 사라짐 (인물, Thatch 빨1·Saga 빨4·Helmeppo 검6) · 이번 턴에 세지거나 버림 더미에서 나온 대신 → 턴이 끝나면 자신이나 다른 인물이 버려지거나 덱 밑으로 간다.
- 머릿수만큼 (이벤트, I'm Gonna Be King of the Pirates!!·Shadows Asgard·The World's Continuation) · 내 인물의 수나 희생하거나 손으로 돌린 인물의 수만큼 → 지도자나 인물의 힘이 오른다.
- 턴을 하나 더 (인물, Monkey.D.Luffy 보10) · 자원 열 장을 모두 되돌리고 다른 내 인물을 덱 밑에 넣으면 → 이 턴 뒤에 한 턴을 더 한다. 자원이 없는 채로 시작하는 턴이다.

## 11. 무대를 한 장 놓는다

검색어: 무대, 턴마다 쓰기, 값으로 치우기

- 한 자리뿐인 무대 (무대, Thousand Sunny 빨2·Kingdom of GERMA·Enies Lobby·Emptee Bluffs Island) · 무대는 한 장만 놓이고, 턴마다 눕혀 → 힘, 찾기, 비용 깎기를 준다. 정해진 지도자나 무리가 있어야 켜진다.
- 무대를 값으로 (인물·무대, Braham 노3·Wyper 노5·Kamakiri 노3·Conis 노1·Loguetown) · 비용 1짜리 무대를 덱 밑에 넣으면 → 눕히기, 처치, 뽑기를 얻는다. 무대를 찾아 놓는 카드와 되풀이된다.
- 무대 부수기 (이벤트, Tempest Kick Sky Slicer·Dragon Breath·Yasakani Sacred Jewel) · 상대 인물과 함께, 또는 대신 → 무대를 처치한다. 인물을 치우는 카드는 대개 무대를 못 건드린다.
