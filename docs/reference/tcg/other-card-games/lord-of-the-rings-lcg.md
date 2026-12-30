# Lord of the Rings LCG

다른 게임의 사례를 찾아보기 위한 자료다. 이 게임(KCUPDH)의 규칙이 아니다.

**출처**
GitHub 저장소 seastan/dragncards-lotrlcg-plugin의 tsvs/cardDb.tsv(온라인 놀이판에 쓰는 영문 카드 데이터). 2026-12-28에 읽음. 문장은 새로 썼다.

**다루는 범위**
데이터의 카드 5,074줄(이름 3,652가지)에서 글이 없는 95줄을 빼고 같은 글과 숫자만 다른 글을 합쳤다. 플레이어 카드 약 1,250줄과 시나리오 카드 약 3,310줄을 처음부터 끝까지 읽어 294개 항목으로 정리했다.

**빠진 것**
힘을 조금 올리고 내리기만 하는 카드, "아니면 한 장 더 뒤집는다" 같은 흔한 변형은 계열마다 한 줄로 줄였다. 규칙서는 읽지 않았고, 데이터에는 규칙 카드의 글이 일부만 들어 있다. 시나리오마다 있는 준비 지시와 악몽판에서 뺄 카드 목록은 옮기지 않았다. 팬이 만든 카드가 섞여 있는지는 확인하지 못했다.

**읽는 법**
`이름 (종류, 대표 카드) · 조건 → 효과`. 한글 이름은 이 자료에서 붙인 것이다. 시나리오가 다르면 같은 이름의 카드가 다른 글을 가진 경우가 많아(Forked Passage, Shadow of Fear, Thane Ulchor 등), 항목의 설명에 맞는 쪽을 보면 된다. 앞쪽 열두 묶음은 플레이어의 카드, 뒤쪽 여섯 묶음은 게임이 맡는 상대편 카드다.

**기본 규칙**
규칙서를 읽지 않아, 카드 글로 확인되는 것에 널리 알려진 진행을 짧게 덧붙였다. 한 사람에서 네 사람이 한편이 되어 카드 덱이 움직이는 상대와 싸운다. 각자 영웅 셋까지와 자기 덱을 갖고 시작한다. 한 라운드는 자원과 카드 받기, 동료와 부착물 내기, 원정, 지역으로 가기, 적과 맞붙기, 전투, 다시 세우기 순서다. 원정에서는 보낼 인물을 눕혀 정한 다음 사람 수만큼 조우 덱을 뒤집는다. 보낸 인물의 의지 합이 깔린 카드의 위협 합보다 크면 차이만큼 진행하고, 작으면 차이만큼 모두의 위협이 오른다. 전투에서는 맞붙은 적이 먼저 하나씩 공격하고, 살아남으면 우리가 친다. 임무 단계를 다 넘기면 이기고, 모두 탈락하면 진다.

**용어**
- 위협(threat): 플레이어마다 가진 눈금. 라운드마다 하나씩 오르고 50이 되면 그 사람이 탈락한다. 적과 지역에 적힌 위협은 원정에서 넘어야 하는 숫자다.
- 의지(willpower): 원정에서 세는 힘. 공격력, 방어력과 따로 있다.
- 조우 덱(encounter deck): 적, 지역, 재앙, 목표가 섞인 상대편 덱. 재앙(treachery)은 뒤집히면 한 번 일어나는 나쁜 카드다.
- 깔린 자리(staging area): 뒤집힌 적과 지역이 놓이는 가운데 자리. 여기 있는 동안 원정을 어렵게 한다.
- 맞붙기(engage): 적이 한 사람 앞으로 옮겨 오는 것. 위협이 적에 적힌 문턱에 닿으면 오고, 스스로 불러올 수도 있다.
- 가 있는 지역(active location): 한 번에 하나만 갈 수 있다. 위협을 보태지 않는 대신 진행을 먼저 받아 낸다.
- 그림자(shadow): 적이 공격할 때마다 엎어서 붙이는 조우 카드. 뒤집어 아래쪽 효과가 있으면 푼다.
- 눕히기와 세우기: 카드를 옆으로 돌려 썼음을 표시하는 것과 되돌리는 것.
- 영역(sphere): 카드의 색 네 가지(통솔, 전술, 정신, 지식). 같은 색 영웅의 자원으로만 낸다.
- 승리 더미(victory display): 처치한 두목이나 다 살핀 큰 지역을 따로 치워 두는 자리.
- 반지의 주인(Ring-bearer): 절대반지를 든 영웅. 떠나면 모두 진다.

---

## 1. 각자 오르는 위협 눈금으로 버틴다

검색어: 위협, 탈락, 한계, 은신, 낮으면, 높으면, 시간 제한

- 각자 오르는 위협 눈금 (기본 규칙과 그 응용, Gandalf·The Galadhrim's Greeting·Galadriel's Handmaiden·Double Back) · 플레이어마다 위협 수치가 있고 매 라운드 저절로 하나씩, 원정에 실패하면 모자란 만큼 오른다. 50이 되면 탈락한다 → 이 카드들은 수치를 내린다. 시간을 사는 일이 된다.
- 위협을 올려 값을 냄 (영웅·사건, Boromir·The Master Ring·Magic Ring·Needful to Know·Far-sighted) · 자원 대신 자기 위협을 올리면 → 영웅을 다시 세우거나 조우 카드를 취소하거나 미리 본다. 체력처럼 쓰는 자원이다.
- 모두가 함께 치르는 값 (열쇳말, Legacy of Númenor·Deep Knowledge·The Wizard's Voice·Saruman·Greyflood Wanderer) · 이 표시가 있는 카드를 내면 모든 사람의 위협이 적힌 만큼 오른다 → 대신 효과가 모두에게 가거나 비용보다 훨씬 세다. 낼 때 붙일지 고르는 동료도 있다.
- 함께 오를 때 이득을 봄 (영웅·부착·동료, Saruman·Keys of Orthanc·Orthanc Guard·Isengard Messenger·Gríma) · 그 표시로 위협이 오를 때마다 → 자원을 얻거나 다시 선다. 카드에 그 표시를 덧붙이고 비용을 깎거나 카드를 뽑는 인물도 있다.
- 위협이 낮으면 싸짐 (열쇳말, Timely Aid·Resourceful·Out of Sight·Dúnedain Wanderer·Leaf Brooch) · 내 위협이 20 이하면 → 카드의 비용이 둘에서 넷까지 준다. 초반을 조용히 넘기는 덱을 만든다.
- 위협이 낮으면 되돌아옴 (사건, Swift and Silent·Noiseless Movement·Courage Awakened) · 위협이 20 이하이고 이번 라운드에 처음 낸 것이면 → 쓴 카드가 손으로 돌아온다.
- 위협이 40을 넘으면 세짐 (열쇳말·동료, Veteran of Osgiliath·Angbor the Fearless·Fierce Defense·Doom Hangs Still·Rallying Cry) · 위협이 40 이상이면 같은 카드의 더 센 쓰임이 열린다 → 적 하나를 그냥 버리거나 원정 단계를 건너뛴다. 탈락 직전이 가장 강하다.
- 일부러 40으로 올림 (사건, Pillars of the Kings·Defender of Cair Andros) · 위협을 단번에 40으로 맞추고 → 오른 폭이 크면 카드를 넉 장 뽑는다. 위협의 십의 자리만큼 단단해지는 동료도 있다.
- 시작할 때 수치로 돌아감 (영웅, Aragorn·Folco Boffin·Three Golden Hairs) · 게임에 한 번 → 위협을 처음 값으로 되돌리거나 크게 내린다. 자기를 버려 내리는 영웅도 있다.
- 영웅의 몸값이 시작 위협 (기본 규칙과 그 응용, Mirlonde·Folco Boffin·Messenger of the King) · 고른 세 영웅에 적힌 값의 합으로 시작한다. 센 영웅일수록 일찍 쫓긴다 → 같은 종류를 모으면 값을 깎아 주는 영웅이 있다.
- 피해를 위협으로 바꿈 (영웅, Frodo Baggins) · 이 영웅이 맞으면 → 피해를 취소하고 그만큼 위협을 올린다. 다른 판본은 절대반지를 눕혀 공격을 없애고 모두의 위협을 올린다.
- 탈락을 한 번 막음 (부착·계약, Favor of the Valar·A Perilous Voyage) · 위협이 한계에 닿아 탈락할 순간 → 대신 이 카드를 버리거나 뒤집고 위협을 조금 내린다. 계약 쪽은 그 전까지 위협을 못 내리고 백 장 덱을 써야 한다.
- 곧 질 것을 담보로 (사건, Justice Shall Be Done) · 카드 세 장과 영웅마다 자원 셋을 얻는다 → 라운드가 끝나면 나는 탈락한다. 이번 라운드에 끝낼 때만 쓴다.
- 반지를 끼는 값 (부착·사건, The One Ring·The Ruling Ring·The Ring of Power·Inner Strength·Power of Command) · 절대반지를 붙이면 탈락 한계가 다섯 낮아지고 반지가 사라지면 모두 진다 → 대신 반지를 눕히고 위협을 하나 올리는 카드들을 한 장 골라 시작할 때 가져온다.

## 2. 누구를 원정에 보낼지 정한다

검색어: 원정, 의지, 진행, 보내기, 남기기, 협력

- 원정에 보낼 사람과 남길 사람 (기본 규칙과 그 응용, Dúnedain Quest·Faramir·Astonishing Speed·Untroubled by Darkness) · 인물을 눕혀 의지를 보내고 그 합을 깔린 위협의 합과 견준다. 앞서면 그 차이만큼 진행하고 모자라면 위협이 오른다 → 이 카드들은 의지를 올린다. 원정 간 인물은 싸울 때 누워 있다.
- 원정하고도 눕지 않음 (부착·동료·사건, Light of Valinor·We Do Not Sleep·Rider of Rohan·Naith Guide·Strider) · 원정에 나가도 → 서 있어서 이어 싸울 수 있다. 특정 종족, 보조 임무 완료, 영웅이 둘 이하 같은 조건이 붙는다.
- 원정 도중 다시 섬 (영웅·부착, Aragorn·Idraen·Steed of the Mark·Snowmane) · 자원을 내거나 지역을 다 살피거나 원정에 성공하면 → 원정 간 영웅이 선다.
- 뒤늦게 원정에 합류 (사건·부착·동료, Late Adventurer·Hobbit Pony·Grappling Hook·Bofur) · 카드가 뒤집힌 뒤에 모자란 것을 보고 → 서 있던 인물을 원정에 더 보낸다. 공격력을 의지 대신 쓰는 도구도 있다.
- 원정에서 빼냄 (사건, Elevenses·Don't be Hasty!·Windfola) · 원정 간 인물을 → 세워서 원정에서 뺀다. 필요 이상으로 보냈을 때 되찾고 위협까지 줄인다.
- 지역은 쌓이는 짐 (기본 규칙과 그 응용, Snowbourn Scout·Asfaloth·Northern Tracker·Explorer's Almanac·The Evening Star) · 찾아가지 않은 지역은 깔린 채로 위협을 더한다. 한 번에 한 곳만 갈 수 있다 → 이 카드들은 가지 않고도 살핀 점수를 올려 없앤다.
- 가 있는 지역 바꾸기 (동료·부착·사건, West Road Traveller·Thrór's Map·Strider's Path·South Away!·Mariner's Compass) · 지금 가 있는 지역을 → 다른 지역과 바꾼다. 나쁜 여행 대가를 치르지 않고 옮겨 가기도 한다.
- 지역의 위협을 지움 (사건·부착·동료, Secret Paths·Radagast's Cunning·Power in the Earth·Guarded Ceaselessly·Bombur) · 이번 단계 동안 지역이나 적 하나가 → 위협 합계에 더해지지 않는다.
- 지역에 붙이는 카드 (부착, Ancient Mathom·Ranger Provisions·Woodmen's Clearing·Elf-stone·Hithlain) · 지역에 미리 붙여 두면 → 다 살폈을 때 카드, 자원, 위협 감소, 공짜 동료를 얻는다. 먼저 갈 곳을 정하게 만든다.
- 지역에 붙은 것을 센다 (영웅·동료·사건, Haldan·Forest Road Traveler·Woodman Lore·Familiar Lands·Mirkwood Hunter) · 내 카드가 붙은 지역에 가 있거나 그런 지역이 많으면 → 힘, 할인, 뽑기, 위협 감소를 얻는다.
- 지나온 지역을 되돌림 (사건, A Watchful Peace·Shadow of the Past·Bilbo's Plan) · 이미 살핀 지역이나 버린 조우 카드를 → 조우 덱 맨 위로 올린다. 다음에 나올 것을 아는 카드로 정해 둔다.
- 진행을 다른 데로 돌림 (사건, Ride Them Down·Backtrack) · 원정으로 얻을 진행을 → 적에게 줄 피해로 바꾸거나, 쌓인 진행을 떼어 지역에 옮긴다.
- 내가 넣는 보조 임무 (임무, Gather Information·Send for Aid·Scout Ahead·Delay the Enemy·Prepare for Battle) · 플레이어 덱에 든 임무를 깔고 본 임무 대신 진행을 쌓는다 → 끝나면 모두 카드를 찾거나 동료를 부르거나 남은 게임 내내 이득을 얻는다. 지금 늦어지는 값을 낸다.
- 끝낸 보조 임무를 센다 (영웅·동료·부착·사건, Thurindir·Thalion·Legacy Blade·Halfast Gamgee·Dour-handed) · 승리 더미에 보조 임무가 쌓일수록 → 의지, 공격력, 할인이 커진다. 셋이면 동료가 영웅으로 바뀌는 카드도 있다.
- 실패해도 위협이 안 오름 (사건·동료, Ever Onward·Elfhelm) · 원정에 실패했을 때 → 한 사람의 위협을 올리지 않거나 하나 덜 오르게 한다.
- 의지 대신 공격력으로 원정 (사건·규칙, Trained for War·Against the Shadow) · 영웅이 모두 한 영역이면 이번 단계 동안 → 공격력으로 원정하거나 의지로 방어한다. 전투용 덱과 원정용 덱의 약점을 한 번 메운다.

## 3. 막고 치고 맞붙는 순서를 다룬다

검색어: 맞붙기, 방어, 공격, 문턱, 피해, 여럿이 공격

- 적이 나에게 오는 문턱 (기본 규칙과 그 응용, Take No Notice·Halbarad·Anborn·Mablung) · 적마다 숫자가 있고 내 위협이 그 이상이면 나에게 달려든다. 낮으면 깔린 채 위협만 더한다 → 이 카드들은 그 숫자를 올려 적이 못 오게 한다.
- 문턱이 내 위협보다 높은 적에게 강함 (영웅·동료·부착, Sam Gamgee·Pippin·Dagger of Westernesse·Hobbit Cloak·Unseen Strike) · 위협이 낮은 채로 적을 스스로 끌어오면 → 힘이 오르고 다시 서고 카드를 뽑는다. 숨어 있다가 먼저 치는 덱이 된다.
- 스스로 적을 끌어옴 (동료·영웅·사건, Son of Arnor·Westfold Outrider·The Hammer-stroke·Aragorn·Knight of Minas Tirith) · 깔린 적이나 남에게 붙은 적을 → 나에게 옮긴다. 전투에 약한 동료 플레이어를 지켜 준다.
- 붙은 적이 있을수록 강함 (영웅·동료·부착, Amarthiúl·Warden of Annúminas·Guardian of Arnor·Descendants of Kings·Heir of Valandil) · 나와 맞붙은 적의 수만큼 → 의지, 방어, 자원, 할인을 얻는다. 한 사람이 적을 도맡는 이유가 된다.
- 깔린 적을 그대로 침 (영웅·부착·사건, Dunhere·Éomer·Great Yew Bow·Hands Upon the Bow·Forth Eorlingas!) · 아직 아무에게도 오지 않은 적을 → 바로 공격한다. 적의 공격을 받지 않고 없앤다.
- 멀리 있는 사람 적을 침 (열쇳말, Silverlode Archer·Legolas·Dúnedain Cache·Haldir of Lórien) · 다른 플레이어에게 붙은 적도 → 내 인물이 함께 공격한다.
- 남의 앞을 막아 줌 (열쇳말, Aragorn·Dúnedain Signal·Dori·Arwen Undómiel·Honour Guard) · 다른 플레이어를 치는 공격을 → 내 인물이 대신 막는다. 두 영웅의 방어를 더하거나 피해를 나눠 갖는 인물도 있다.
- 이번에는 공격 못 함 (사건·부착, Feint·Forest Snare·Thicket of Spears·Terrible to Behold·Hobbit-sense) · 고른 적이나 한 사람에게 붙은 적 모두가 → 이번 단계에 공격하지 못한다. 덫은 계속 묶어 둔다.
- 돌려보냄 (사건·동료, A Light in the Dark·Ithilien Archer·Guardian of Ithilien·Fastred·Pippin) · 붙은 적을 → 깔린 자리로 되돌린다. 공격은 피하지만 위협은 다시 더해진다.
- 막고 되받아침 (영웅·부착·사건, Gondorian Spearman·Spear of the Citadel·Swift Strike·Grimbeorn the Old·Andúril) · 방어자로 나서면 공격이 풀리기 전에 → 적에게 피해를 주거나, 막은 뒤 바로 반격한다.
- 죽이면 이득 (영웅·부착, Legolas·Blade of Gondolin·Foe-hammer·Rohan Warhorse·Dwalin) · 이 인물이 참가한 공격으로 적이 죽으면 → 진행, 카드, 자원, 다시 서기, 위협 감소를 얻는다.
- 남는 피해를 옆으로 (부착·영웅, Firefoot·Mighty Prowess·Azain Silverbeard·Infighting·Thror's Battle Axe) · 죽이고 남은 피해나 죽인 보람으로 → 다른 적도 다친다. 같은 무리의 적이어야 하는 것도 있다.
- 다친 만큼 강함 (영웅·동료·사건, Gimli·Glóin·Boomed and Trumpeted·Booming Ent·Treebeard) · 피해가 쌓일수록 → 공격력이나 자원이 늘고, 스스로 다쳐 다시 선다.
- 죽으면서 갚음 (영웅·동료·사건, Boromir·Last Stand·Descendant of Thorondor·Valiant Sacrifice) · 인물을 버리거나 잃으면 → 붙은 적 모두에게 피해를 주거나 카드를 뽑는다.
- 공격과 방어의 순서를 바꿈 (사건, Oath of Eorl·Quick Strike·Charge into Battle·Battle-Fury) · 원래 적이 먼저 치는데 → 내가 먼저 치거나, 단계가 오기 전에 한 번 공격한다.
- 피해를 대신 받음 (부착·동료·영웅, Song of Mocking·Vigilant Guard·White Tower Watchman·Loyal Hound·Defender of the West) · 다른 인물이 맞을 피해를 → 이 인물에게 옮긴다. 막지 않은 공격은 영웅이 맞아야 하는데 동료가 대신 맞게 하는 카드도 있다.
- 방어력 없는 적은 한 번에 (사건, Straight Shot·Rivendell Blade·Bard the Bowman) · 무기를 눕히면 방어력이 0인 적을 → 그냥 버린다. 방어력을 깎는 무기와 이어 쓴다.

## 4. 공격마다 엎어 둔 카드를 뒤집는다

검색어: 그림자, 숨은 효과, 무작위, 취소

- 공격마다 붙는 뒤집힌 카드 (기본 규칙과 그 응용, Dark Knowledge·Silver Lamp·Eldahir) · 적이 공격할 때마다 조우 덱에서 한 장씩 엎어 붙고, 막을 사람을 정한 뒤 뒤집어 나쁜 효과가 날 수 있다 → 이 카드들은 미리 보거나 앞면으로 붙게 해 막을 사람을 정하기 쉽게 한다.
- 그림자 지우기 (부착·사건·동료, A Burning Brand·Hasty Stroke·Dawn Take You All·Shadows Give Way·Jubayr) · 뒤집히기 전에 버리거나 뒤집힌 효과를 → 취소한다. 취소한 뒤 새로 한 장을 더 붙이는 영웅도 있다.
- 그림자가 나오면 강해짐 (사건·부착, Tides of Fate·Round Shield·Small Target) · 그림자 효과가 터지면 → 오히려 방어나 공격이 오른다. 효과가 있는지 없는지로 공격 대상을 다른 적으로 돌리는 도박도 있다.

## 5. 나쁜 카드가 든 덱을 엿보고 막는다

검색어: 조우 덱, 취소, 미리 보기, 승리 더미, 섞기

- 나쁜 카드 취소 (사건·영웅·동료, A Test of Will·Eleanor·Frodo Baggins·Quick Ears·The Door is Closed!) · 조우 카드가 뒤집힐 때의 효과를 → 취소한다. 대신 다른 한 장을 새로 뒤집게 하는 것이 많다.
- 조우 덱 맨 위 보기 (동료·영웅·사건, Henamarth Riversong·Denethor·Risk Some Light·Rumour from the Earth·Interrogation) · 다음에 나올 카드를 미리 보고 → 덱 밑으로 보내거나 버리거나 알고 준비한다. 원정에 몇 명을 보낼지 정확해진다.
- 나올 종류를 맞힘 (부착·동료, Wingfoot·Palantir·Minas Tirith Lampwright·Expert Treasure-hunter·Messenger Raven) · 적, 지역, 재앙 가운데 하나를 부른다 → 맞으면 다시 서거나 뽑거나 그 카드를 버린다. 틀리면 위협이 오르는 것도 있다.
- 덜 뒤집음 (사건·부착, Gildor's Counsel·Wait no Longer·The Hidden Way·Palantír of Orthanc) · 이번에 뒤집을 조우 카드를 한 장 줄인다 → 대신 덱을 뒤져 적이나 지역 하나를 스스로 고르는 것도 있다.
- 일부러 적을 불러냄 (동료·사건, Dúnedain Hunter·The Gathering Storm·Dunedain Pathfinder·A Desperate Path) · 조우 덱에서 적이나 지역이나 재앙을 스스로 꺼내면 → 값싼 동료, 할인, 모두 세우기를 얻는다.
- 조우 덱에 우리 편을 섞음 (사건·동료, Ranger Summons·Flight of the Eagles·Tom Bombadillo!·Flight to the Sea·Send for Help) · 내 동료 카드를 조우 덱에 섞어 넣는다 → 나중에 나쁜 카드 대신 뒤집히며 도우러 온다. 덱도 묽어진다.
- 승리 더미로 치움 (사건, Leave No Trace·None Return·Out of the Wild·Scout Ahead) · 없앤 적이나 지역을 버림 더미 대신 승리 더미에 넣는다 → 덱을 다시 섞어도 나오지 않는다.
- 승리 더미에 같은 것이 있으면 (영웅·사건·동료, Rossiel·The Door is Closed!·Woodland Sentry·Keen as Lances) · 이미 치운 카드와 이름이나 무리가 같으면 → 취소하거나 힘이 오르거나 싸진다.
- 버린 조우 카드를 다시 섞음 (사건·동료, The End Comes·Bilbo's Plan·Calaerion) · 덱이 떨어져 나쁜 일이 생기기 전에 → 버린 조우 카드를 섞어 넣는다.

## 6. 영웅마다 따로 모으는 자원을 쓴다

검색어: 자원, 비용, 영역, 색, 옮기기

- 영웅마다 따로 쌓이는 돈 (기본 규칙과 그 응용, Steward of Gondor·Song of Kings·Errand-rider·Parting Gifts·Narvi's Belt) · 자원은 영웅마다 라운드에 하나씩 생기고, 그 영웅의 영역 카드에만 쓴다 → 이 카드들은 자원을 더하거나 옮기거나 영역 표시를 덧붙인다.
- 아무 영역이나 낼 수 있게 (영웅·사건, Elrond·Hirluin the Fair·A Good Harvest·Thranduil·The Storm Comes) · 정해진 무리의 카드나 이번에 부른 영역의 카드는 → 영역이 달라도 낼 수 있다.
- 세 영웅이 하나씩 내야 (사건, Thicket of Spears·Reinforcements·The Great Hunt·Shadows Give Way) · 서로 다른 세 영웅의 자원으로만 낼 수 있다 → 센 효과를 준다. 자원을 한 영웅에 몰면 못 쓴다.
- 한 영웅이 다 내야 (동료, Knight of the White Tower·Master Ironsmith·Linhir Sea-captain) · 비용을 영웅 하나의 자원으로만 내면 → 덤을 얻는다. 거꾸로 모아 두게 만든다.
- 남겨 둔 자원이 힘 (영웅·부착·동료, Boromir·Visionary Leadership·Lay of Nimrodel·Ingold·Blood of Númenor) · 영웅에게 자원이 남아 있는 동안 → 무리 전체나 그 영웅이 강해진다. 쓰는 순간 약해진다.
- 싸울 때 쓰는 자원 (영웅, Na'asiyah·Elladan·Prince Imrahil) · 카드를 내는 대신 자원으로 → 힘을 올리거나 다시 서거나 덱에서 동료를 잠깐 부른다.
- 떠날 때마다 돈이나 카드 (부착·동료, Horn of Gondor·Horn of the Mark·Squire of the Citadel·Prince Imrahil) · 인물이 떠나거나 죽을 때 → 자원, 카드, 다시 서기를 얻는다. 나갔다 들어오는 동료와 맞물린다.
- 한 라운드 안 쓴 영웅에게 (사건, Tighten Our Belts·Captain's Wisdom·We Are Not Idle) · 자원을 쓰지 않은 영웅이나 눕힌 인물에게 → 자원을 준다.
- 차이 나게 비용 깎기 (동료·부착·사건, Citadel Custodian·Dwalin·Tome of Atanatar·Halbarad·Erebor Guard) · 같은 무리의 수, 같은 영역 영웅의 수, 붙은 적의 수, 덱에서 버린 카드만큼 → 비용이 준다.

## 7. 눕힌 인물을 다시 세워 더 움직인다

검색어: 눕히기, 세우기, 여러 번 행동

- 서 있는 횟수가 곧 힘 (부착·사건·영웅, Unexpected Courage·Fast Hitch·Grim Resolve·Ever Vigilant·Lure of Moria) · 인물은 원정, 방어, 공격 가운데 하나만 하면 눕는다 → 이 카드들은 다시 세워 한 라운드에 여러 일을 시킨다.
- 손을 버려 다시 섬 (영웅·동료·부착, Legolas·Glorfindel·Protector of Lórien·Elven Spear·Steed of Imladris) · 손의 카드를 버리면 → 다시 서거나 힘이 오르거나 진행한다. 버린 카드를 되쓰는 덱이 따로 있다.
- 서로를 세움 (영웅, Gimli·Legolas·Elladan·Elrohir·Merry) · 정해진 짝이 있으면 → 서로 더 강해지거나 상대를 세운다.
- 눕지 않고 막음 (동료·영웅·사건, Beorn·Watcher of the Bruinen·Light the Beacons·Defender of the Naith) · 막아도 눕지 않아 → 여러 적을 막는다. 막을 때마다 손을 버리거나 떠나는 값이 붙기도 한다.

## 8. 동료를 내고 잠깐 쓰고 떠나보낸다

검색어: 동료, 소환, 임시, 떠남, 값

- 잠깐 부르는 동료 (사건·동료, Sneak Attack·Gandalf·Reinforcements·Raise the Shire·Beorn) · 비싼 동료를 공짜나 헐값에 내고 → 단계나 라운드가 끝나면 손이나 덱으로 돌아간다. 놓을 때 효과를 여러 번 쓴다.
- 머물게 하려면 값 (동료, Gandalf·Dwarven Sellsword·Wilyador·Eagle Emissary) · 매 라운드 자원이나 위협을 내지 않으면 → 떠난다.
- 손으로 되돌려 효과 (사건·부착, The Tree People·Feigned Voices·Island Amid Perils·Elf Guide·The Elvenking) · 내 요정 동료를 손으로 되돌리면 → 더 좋은 동료 찾기, 적 묶기, 위협 감소를 얻는다. 다시 낼 때 놓는 효과가 또 난다.
- 모두 거두었다 다시 냄 (사건, Host of Galadhrim) · 내 요정 동료를 모두 손으로 돌리고 → 공짜로 하나씩 다시 낸다.
- 버려서 쓰는 동료 (동료, Westfold Horse-Breaker·Beorning Beekeeper·Damrod·Dúnedain Watcher·Emery) · 동료를 버리면 → 영웅 세우기, 깔린 적 모두 피해, 위협 감소, 그림자 취소를 한다. 언제든 터뜨릴 수 있는 사건 카드가 된다.
- 한 번 쓰고 떠남 (동료, Vassal of the Windlord·Escort from Edoras·Riddermark Knight·Westfold Lancer) · 값에 견줘 아주 세지만 → 공격이나 원정이 끝나면 떠난다.
- 옆 사람에게 넘기는 동료 (동료, Wandering Took·Rider of the Mark·Blue Mountain Trader·Ceorl·Emery) · 다른 플레이어에게 넘기면 → 위협이나 자원을 함께 옮긴다. 혼자 할 때는 쓸모가 없다.
- 버림 더미에서 되살림 (사건·영웅, Stand and Fight·To me! O my kinsfolk!·Caldara·Fortune or Fate·The Houses of Healing) · 버려진 동료나 죽은 영웅을 → 다시 내놓는다. 영웅을 스스로 버려 동료 여럿을 부르기도 한다.
- 동료가 영웅이 됨 (부착·동료·계약, Sword-thain·Prince Imrahil·Messenger of the King·Thalion) · 동료의 카드 종류를 영웅으로 바꾼다 → 자원을 만들고 영웅에게만 붙는 카드를 단다.
- 천천히 오는 나무 거인 (동료, Wandering Ent·Booming Ent·Treebeard·Skinbark) · 값에 비해 힘이 크지만 눕혀서 나오고 무기를 못 든다 → 다치면 더 세지거나 다시 선다.
- 붙은 카드가 있어야 (동료·영웅, Brand son of Bain·Redwater Sentry·Guardian of Esgaroth·North Realm Lookout·King of Dale) · 내 부착물이 붙은 동료는 → 힘, 자격, 카드 뽑기, 할인을 얻는다. 값싼 동료에게 장비를 나눠 준다.
- 내지 않고 나옴 (동료·사건, Curious Brandybuck·Brok Ironfist·Ranger of Cardolan·Elven Jeweler·A Very Good Tale) · 지역에 가거나, 영웅이 떠나거나, 적과 맞붙거나, 손을 버리거나, 다른 동료를 눕히면 → 비용 없이 나온다.

## 9. 카드를 뽑고 버린 더미를 쓴다

검색어: 뽑기, 버리기, 버림 더미, 되돌리기, 덱 뒤지기

- 버림 더미 맨 위를 봄 (동료, Mithlond Sea-watcher·Warden of the Havens·Sailor of Lune) · 내 버림 더미 맨 위가 동료냐 부착물이냐 사건이냐에 따라 → 힘과 능력이 달라진다. 무엇을 마지막에 버릴지 정하게 된다.
- 버림 더미에서만 쓰는 카드 (사건·동료, Lords of the Eldar·Elven-light·Glorfindel·Durin's Dagger) · 버려져 있을 때만, 또는 버려진 뒤에도 → 낼 수 있다. 버리는 값이 붙은 카드들의 짝이다.
- 버린 같은 카드만큼 되풀이 (사건·동료, Skyward Volley·The Evening Star·Elwing's Flight·Anchor Watch·Veteran Sword-elf) · 효과를 한 번 풀고, 버림 더미에 있는 같은 이름의 카드마다 → 한 번씩 더 푼다. 뒤로 갈수록 세다.
- 덱에서 버려지면 켜짐 (사건·동료·영웅, Hidden Cache·Ered Luin Miner·Zigil Miner·Well-Equipped·Dáin Ironfoot) · 내 덱 위를 버리는 값을 자주 내고 → 버려진 순간 자원을 주거나 바로 나오는 카드를 노린다. 숫자를 불러 맞히는 광부도 있다.
- 손을 다 비움 (영웅·동료, Erestor·Galdor of the Havens·Eregion Survivor·Lindir) · 턴마다 세 장을 더 뽑는 대신 라운드 끝에 손을 모두 버린다 → 손이 비었을 때 뽑거나 강해지는 카드와 맞물린다.
- 덱 맨 위를 앞면으로 (영웅·부착, Gandalf·Vilya·Wizard Pipe·Imladris Stargazer) · 내 덱 맨 위를 보여 둔 채 턴마다 한 장을 거기서 내거나, 뒤집어 공짜로 낸다 → 순서를 바꾸는 카드와 짝이다.
- 종류나 무리로 찾기 (사건·동료, Master of the Forge·Mustering the Rohirrim·Entmoot·Weather Hills Watchman·The Eagles Are Coming!) · 덱 위 몇 장에서 정해진 무리나 종류를 → 손에 넣는다.
- 돌아가며 다른 것을 고름 (사건·계약, The White Council·Council of the Wise) · 사람마다(또는 라운드마다) 아직 안 고른 선택지를 하나씩 고른다 → 세우기, 자원, 카드, 되섞기를 나눠 갖는다.
- 서로 주고받기 (사건·동료, Message from Elrond·Renewed Friendship·Song of Eärendil·Desperate Alliance) · 내 손의 카드나 영웅을 다른 사람에게 건네거나, 다른 사람이 내 영웅에게 장비를 붙여 주면 → 갚아 준다. 남의 위협을 내가 대신 지기도 한다.
- 모두 함께 값을 냄 (사건, Heed the Dream·Hold the Line·Arrows from the Trees·Tides of Fate) · 기본 효과를 푼 뒤, 플레이어들이 자원을 모아 내면 → 더 큰 효과가 붙는다. 다른 영역의 자원이 필요해 서로 돕게 된다.

## 10. 물건을 붙이고 덫을 깐다

검색어: 부착물, 무기, 덫, 노래, 옮기기

- 덫을 미리 깔아 둠 (부착, Ranger Spikes·Ithilien Pit·Poisoned Stakes·Entangling Nets·Ambush) · 임자 없이 깔린 자리에 놓으면 → 다음에 나오는 적에게 저절로 붙는다. 그 적은 못 오거나 다치거나 표적이 된다.
- 덫 걸린 적을 노림 (사건·동료·부착, Forest Patrol·Emyn Arnen Ranger·Ranger Spear·Valour of the North·Damrod) · 내 카드가 붙은 적을 상대할 때 → 피해, 의지, 뽑기가 는다.
- 손을 옮겨 다니는 표식 (부착, Dúnedain Mark·Dúnedain Warning·The Arkenstone·Spare Hood and Cloak·Long Lake Trader) · 붙은 영웅의 자원을 내거나 눕히면 → 필요한 영웅에게 옮겨 붙는다. 남에게도 갈 수 있다.
- 영역이나 무리를 덧붙임 (부착, Song of Wisdom·Nor am I a Stranger·In Service of the Steward·Elf-friend·Sword of Morthond) · 붙은 영웅이 → 다른 영역의 돈을 쓰거나 다른 무리로도 친다. 무리 전용 카드의 문을 연다.
- 죽을 때 쓰는 보물 (부착, The Fall of Gil-Galad·Black Arrow·The Red Arrow·Old Bogey-stories) · 게임에 한 번만 쓰고 승리 더미로 간다 → 영웅의 몸값만큼 위협 감소, 공격력 다섯, 동료 부르기.
- 지키는 것을 물리쳐야 (열쇳말, Glamdring·Sting·Necklace of Girion·Stone of Elostirion·Durin's Axe) · 센 보물을 싸게 내지만 조우 덱에서 적이나 지역을 뒤집어 그것이 지키게 한다 → 물리쳐야 손에 들어온다.
- 두 손이 차 있으면 못 든다 (열쇳말, War Axe·Golden Belt·Raiment of War·Forth, The Three Hunters!) · 이 표시의 장비는 영웅마다 둘까지다. 셋째 자리를 주거나 → 많이 들수록 강해지는 카드가 있다.
- 담배와 노래 (부착·사건, Hobbit Pipe·Smoke Rings·Old Toby·Fireside Song·Love of Tales) · 담뱃대나 노래처럼 하찮은 꼬리표를 세어 → 위협, 카드, 자원을 얻는다. 꼬리표만으로 덱 하나가 짜인다.
- 적을 묶는 외투와 가면 (부착·사건, Grey Cloak·Orc Disguise·Followed·Outmatched) · 버리거나 적에게 붙이면 → 그 적이 나에게 오지 않거나, 온 뒤에도 약점을 드러낸다.
- 영웅을 겹쳐 씀 (부착·사건, Thorongil·Helm of Secrecy) · 같은 영웅의 다른 판본을 겹쳐 두 능력을 다 쓰거나 → 게임 도중 영웅을 다른 영웅으로 갈아 끼운다.

## 11. 같은 무리를 모아 강해진다

검색어: 종족, 특성, 무리, 난쟁이, 호빗, 시너지

- 다섯이 모이면 (영웅·동료, Thorin Oakenshield·Ori·Bifur·Bombur·Oin) · 난쟁이가 다섯 이상이면 → 자원, 뽑기, 공격이 는다. 혼자 둘로 세어지는 난쟁이가 있다.
- 작은 힘이 겹침 (동료, Warrior of Lossarnach·Knights of the Swan·Ethir Swordsman·Anfalas Herdsman·Forlong) · 저마다 무리 전체의 힘 하나를 올린다 → 여럿 깔수록 모두가 함께 커진다.
- 서로 다른 두 무리가 함께 (사건, Unlikely Friendship·Coney in a Trap·Hunting Party·Oath of Eorl·The Dam Bursts) · 정해진 두 무리의 이름 있는 인물을 하나씩 갖고 있어야 → 값싸고 센 효과를 낸다. 한 무리로만 짠 덱에는 못 넣는다.
- 한 영역으로만 짜면 (사건·동료, Strength of Arms·Advance Warning·Knight of Minas Tirith·Mithrandir's Advice) · 내 영웅이 모두 같은 영역이면 → 크게 이득을 본다.
- 꼬리표가 아홉 가지면 (사건, The Free Peoples) · 내 인물들의 무리 이름이 아홉 종류를 넘으면 → 모두 서고 의지가 오른다.

## 12. 시작 전에 덱의 규칙을 고른다

검색어: 계약, 덱 짜기, 시작 조건, 제한

- 시작할 때 고르는 계약 (계약, The Grey Wanderer·Bond of Friendship·Council of the Wise·The Burglar's Turn) · 게임 내내 놓이는 카드로 덱 짜기에 큰 제약을 건다(영웅 하나, 네 영역 열 장씩, 같은 카드 한 장, 부착물 금지) → 그 대가로 규칙 하나를 깨 준다.
- 아홉 명이 모이면 뒤집힘 (계약, Fellowship) · 이름 있는 동료만 낼 수 있고, 정확히 아홉이 되면 뒤집혀 모두 강해진다 → 한 명이라도 떠나면 다시 뒤집힌다.
- 동료 없이 셋이서 (계약, Forth, The Three Hunters!) · 덱에 동료를 넣지 못한다 → 대신 장비가 싸지고 하나 더 들며, 장비 수만큼 의지가 오른다.
- 처음 뽑는 손을 고침 (영웅·부착, Galdor of the Havens·Thurindir·The One Ring·Éowyn) · 시작할 때 → 원하는 만큼만 바꾸거나 정해진 카드를 손에 넣는다.
- 덱 밖에서 영웅을 데려옴 (임무·영웅, Send for Help·Thorongil) · 수집품 전체에서 영웅이나 마법사를 골라 → 이번 라운드 동안 쓴다.

## 13. 임무 단계가 판의 규칙을 바꾼다

검색어: 시나리오, 임무, 단계, 승리 조건, 패배 조건, 특수 규칙

- 어느 길로 갈지 무작위 (임무, A Fork in the Road·No End in Sight·Closing in Around Them·Orc Patrols) · 단계를 끝내면 여러 갈래 가운데 하나가 무작위로 이어진다 → 갈래마다 규칙과 이기는 법이 달라 같은 시나리오도 매번 다르다.
- 시간이 되면 길을 잃음 (임무, A Weary Passage·Impassable Marshland·An Arduous Journey) · 세 라운드 안에 못 끝내면 → 이 단계가 묶음으로 돌아가고 다른 갈래로 튕겨 간다. 쌓은 진행이 사라진다.
- 시간 표식 (열쇳말, Hold the Fords·Battle for Dunland·Escape from Fangorn·The Witch-King's Gift) · 라운드마다 표식이 하나씩 떨어지고 다 떨어지면 → 피해, 적 등장, 공격이 터지고 다시 채워진다. 언제 터질지 모두 알고 준비한다.
- 영웅 하나가 포로로 시작 (임무, The Necromancer's Tower·Through the Caverns·Rescue the Captives) · 영웅 하나를 뒤집어 빼앗고 구할 때까지 못 쓴다 → 약해진 채 시작해 되찾는 순간이 고비가 된다.
- 모두 잡힌 채 혼자 시작 (임무, Unexpected Rescue·Gornákh's Dungeons·Prison Cell) · 영웅 하나와 카드 세 장으로 시작하고 나머지 덱은 감옥 카드 밑에 갇혀 있다 → 진행하는 만큼 갇힌 카드를 무작위로 되찾아 덱이 점점 커진다.
- 잡힌 영웅을 지키는 적 (임무, Free the Captives·Carried Away·Fight Your Way Out) · 내 영웅을 적에게 붙여 빼앗는다. 그 적은 더 세지고 카드 효과가 안 통한다 → 싸워 이겨야 영웅이 눕힌 채 돌아온다.
- 흩어진 일행 (임무, Washed Away!·Sheltered Rocks·The Endless Caves·The Company Divided·Inside the Barrow) · 플레이어마다 따로 떨어져 자기만의 자리에서 싸운다 → 먼저 끝낸 사람이 다른 사람에게 합류하고, 모두 끝나야 함께 나아간다.
- 여러 임무를 동시에 (임무, The Eastern Spur·Battle in the Dale·The Defense of Ravenhill) · 세 단계가 한꺼번에 깔리고 모두 끝내야 한다 → 이번 라운드에 진행이 없는 곳마다 벌을 받는다.
- 팀을 나눠 서로 도움 (규칙·임무, Epic Multiplayer Mode·Lead a Sortie·Man the Walls·Guard the Gate) · 셋까지의 팀이 각자 다른 전장을 맡는다 → 자기 쪽 진행을 떼어 다른 팀에 카드나 자원을 주거나 적을 없애 주고, 못 막은 적은 옆 팀으로 넘어간다.
- 쫓고 쫓기는 경주 (임무, Swift Departure·Full Sail Ahead!·Racing North·Hunted in Harad) · 상대편도 자기 임무 줄을 갖고 라운드마다 저절로 나아간다 → 뒤처지거나 따라잡히면 진다. 내 카드 몇 장은 상대편 자리에 놓여 상대를 빠르게 한다.
- 한 라운드 진행 한도 (임무, The Bridge of Khazad-dum·Lost in the Dark·Racing North) · 한 라운드에 쌓을 수 있는 진행이 정해져 있다 → 한 번에 뚫지 못하고 버텨야 한다. 특별한 동료나 짐승을 보내면 한도가 두 배가 된다.
- 앞서가면 벌, 이어 가면 시험 (임무, First Sprint·Last Climb·Home Stretch) · 전차 경주. 구간을 끝낼 때마다 조우 카드를 뒤집어 같은 표시를 찾는 시험을 한다 → 한 라운드에 여러 구간을 지날수록 시험이 어렵고, 떨어지면 넘친 진행을 잃는다.
- 일부러 지는 원정 (임무, Urdug's Gambit·Double Dealings) · 원정에 실패해도 위협 대신 표식이 쌓이거나, 진행이 그대로 위협 감소로 바뀐다 → 위협을 0까지 내려 술집에서 들키지 않는 것이 목표가 된다.
- 진행 대신 조우 덱을 비움 (임무, Roast Mutton·Searching the Woods·The Trial of Intuition) · 원정에서 얻은 만큼 조우 덱을 버린다 → 특정 카드가 나오거나 덱이 다 떨어지는 것(날이 새는 것)이 목표다.
- 막기만 하면 이김 (임무, The Defense·Assault on Helm's Deep·The Wall is Breached!·Urdug's Assault) · 진행이 내 것이 아니라 적의 것이다. 적이 많을수록 저절로 쌓이고 → 다 차면 진다. 플레이어는 방어력으로 원정하거나 적을 줄여 늦춘다.
- 라운드마다 하나씩, 정해진 때 도착 (임무, The Garrison of Gondor·Rouse the Ents·Fighting in the Fields) · 준비하는 라운드를 원하는 만큼 늘릴 수 있다 → 오래 준비할수록 뒤집을 카드가 는다. 정해진 때에 원군이 온다.
- 두 숫자를 견주어 이김 (임무·목표, Protect the Villagers·The Dragon's Wrath·Fire and Water) · 살린 사람과 죽은 사람, 얻은 점수와 도시가 받은 피해를 끝에 견준다 → 그냥 끝내는 것이 아니라 얼마나 잘 끝냈는지로 이긴다.
- 모은 점수가 있어야 나감 (임무, The Hills of Emyn Muil·The Mountains' Peaks·Closing in Around Them) · 살핀 지역이나 없앤 적의 승리 점수가 정한 만큼 있어야 → 이길 수 있다.
- 건너뛸 수 있는 단계 (임무, A Wrong Turn·Heading Up·Exploring Gundabad·Hasty Council) · 전투가 끝날 때 못 견디겠으면 → 이 단계를 버리고 다음 것으로 간다. 두 장 중 하나를 고르고 나머지는 밑에 넣기도 한다.
- 끝내면 보상, 남기면 벌 (임무, The Lower Deeps·Frenzied Warriors·Dagnir's Wrath·Imminent Pursuit) · 단계마다 매 라운드 다른 벌이 걸리고, 끝내면 → 위협 감소, 용에게 피해, 적 버리기를 얻는다. 여섯 가운데 다섯을 끝내야 마지막 싸움이 열린다.
- 준비 라운드에 못 하는 일 (임무, Terror of the Dead·Foreboding Darkness·A Forgotten Land·The Paths of the Dead) · 라운드에 카드를 한 장만 내거나, 자원을 받을지 준비 단계를 가질지 → 고르게 한다.
- 덱이 곧 생명 (임무·지역, The Shades of Angmar·Passage into Mordor·Broken Battlements) · 라운드 끝마다 덱 위를 버리고 → 덱이 떨어진 사람은 탈락한다. 덱을 되채우는 카드도 막힌다.
- 더위가 쌓임 (임무·지역, The Desert of Harad·Under the Merciless Sun·Scorched Hamada·Beasts of Legend) · 온도가 라운드마다 넷씩 오르고 → 온도의 십의 자리만큼 피해나 위협이 는다. 60에 닿으면 진다. 오아시스에서 식힌다.
- 낮과 밤 (임무·목표, Across the Wastes·Howling at Night·Battle with the Pack·North Downs) · 시간 카드가 앞뒤로 뒤집힌다 → 낮에는 의지가 오르고 밤에는 적과 지역이 세진다. 낮이 되면 두목 싸움의 진행이 지워지기도 한다.
- 방향을 잡아야 하는 항해 (열쇳말·임무, Departure from the Havens·Into the Storm·Lost at Sea·Corsair Pursuit) · 원정에 앞서 배가 바른 방향인지 시험한다. 인물을 눕힌 만큼 조우 카드를 뒤집어 바퀴 표시를 찾는다 → 바르면 다음 단계를 고르고, 빗나가면 단계마다 다른 벌을 받는다.
- 뒤집어 알아내는 섬 (지역·임무, Lost Island·A Fateful Discovery·Searching the Island·Steep Plateau) · 앞면이 똑같은 지역들이 섞여 있어 가 봐야 무엇인지 안다 → 진행을 떼어 미리 엿볼 수 있다. 본 것을 다시 섞어 놓아 기억하게 한다.
- 지도 위를 걸음 (임무·지역, Searching the Island·Jagged Cliffs·Winding Caverns·Jungle Path) · 지역 카드를 격자로 늘어놓고 옆 칸으로만 옮겨 간다 → 가 있는 칸에 따라 왼쪽이나 위아래 칸이 위협에서 빠진다.
- 물속과 물 밖 (지역, Undersea Grotto·Dark Abyss·Sunken Temple·Water-Logged Halls) · 두 면짜리 지역을 물속 면으로 뒤집어야 점수가 되는데 → 물속에서는 공격, 배치, 다시 서기 가운데 하나씩이 막히고 단계 끝마다 벌이 온다.
- 얻은 물건이 다음 길을 바꿈 (임무, Ruins of the First Age·Ancient Evils Disturbed·Deeper into the Past·The Roots of Ered Luin) · 정해진 전리품을 갖고 있느냐에 따라 → 다음에 갈 단계가 갈라진다.
- 범인과 음모를 추리 (임무, Conspiracy·The Grand Design·The Confrontation) · 악당 하나와 음모 하나를 보지 않고 빼 둔다. 조사한 만큼 지역 밑의 숨은 카드를 뒤집어 단서를 본다 → 마지막에 그것이 드러난다.
- 수수께끼 겨루기 (임무, Riddles in the Dark) · 따로 놓인 자리에서 골룸이 카드의 종류, 영역, 비용을 묻는다 → 내 덱 위에서 맞는 카드가 나온 만큼만 진행한다. 나머지 사람은 그동안 다른 전투를 버틴다.
- 숨을 시험 (임무, Three is Company·A Shortcut to Mushrooms·Escape to Buckland) · 검은 기수가 냄새를 맡으면 인물을 눕혀 의지를 모으고 → 뒤집은 조우 카드의 위협보다 높아야 숨는다. 들키면 깔린 기수가 모두 달려든다.
- 의회에서 나눠 가짐 (임무, The Council of Elrond·Embassy from The Dark Tower) · 덱에서 카드 넷을 펼쳐 하나는 공짜로 내고 하나는 손에, 하나는 버리고, 하나는 섞는다 → 다른 판본은 조우 카드와 짝지어 나쁜 것을 견디면 좋은 것을 공짜로 준다.
- 반대편 사람이 있는 판 (임무, Radagast's Request·Mirkwood Forest·Captured by Spiders·Narrow Paths) · 상대 팀이 조우 덱을 뒤져 값 안에서 고른 카드를 나에게 뒤집어 놓는다 → 두 팀이 같은 길을 가며 서로 방해한다. 조우 카드에도 비용이 붙어 있다.
- 혼자 떨어진 첫 사람 (임무, Riddles in the Dark·Captured by Spiders·The Seat of Amon Hen) · 첫 플레이어만 따로 놓인 단계로 가고 다른 이는 본 싸움을 한다 → 두 쪽이 모두 끝나야 다음으로 간다.
- 몰래 훔치기 (임무, A Warm Welcome·The Burglar's Turn·Thieves! Fire! Murder!) · 원정에 성공하면 훔치기를 시도한다. 손 카드 한 장을 고르고 조우 카드와 견주어 → 맞으면 보물을 얻고 틀리면 용이 공격한다. 몇 개나 훔치고 물러날지 정한다.
- 포기하지 못하는 두목 (임무·적, The Cold-Drake Attacks!·Hunting the Beast·A Cornered Dragon·Smaug the Golden) · 라운드마다 줄 수 있는 피해가 정해져 있고 다치면 달아나 상처를 회복한다 → 흔적을 모아 뒤쫓을수록 한 번에 더 깊이 벨 수 있다.
- 두목이 모두와 싸움 (임무, Midwinter's Crux·Blocked by Flame·The Wicked Willow·The Rear Guard) · 두목이 깔린 자리에 있으면서 → 모든 사람과 맞붙은 것으로 쳐 라운드마다 한 사람씩 다 공격한다.
- 진행을 내야 두목을 칠 수 있음 (임무, The Fire Worm·Leader of the Cult·Last Lord of Moria·The Enemy's Servant) · 진행이 정한 만큼 쌓여야 두목이 피해를 받거나, 공격자 수만큼 진행을 떼어야 한다 → 원정과 전투를 함께 해야 끝난다.
- 도망치면 되는 싸움 (임무, Anduin Passage·Along the Misty Mountains·The Passage Out·The King Rides Out) · 적과 맞붙지 않거나, 의지로 적을 달래거나, 적이 하나도 없으면 끝난다 → 싸우지 않는 덱도 이길 길이 있다.
- 지역을 우리가 차지 (임무·지역, Retake the City·Inside the Walls·Drive them Out·The Old Bridge) · 다 살핀 지역을 플레이어가 갖고 힘을 쓴다 → 공격을 막지 않으면 다시 빼앗긴다. 가진 지역이 깔린 것보다 많아야 이긴다.
- 쫓는 수치 (임무, Follow the Orcs·Rescue the Captives·Searching for Ulchor) · 못 없앤 적의 수만큼 추격 수치가 커져 → 다음 단계의 필요 진행이 는다. 도시 경비가 점점 낮은 위협에도 달려온다.
- 한 사람이 죄수를 지킴 (임무·지역, Escape Attempt·To the Elvin King's Halls·Wood Elf Path·Dry Watercourse) · 골룸을 맡은 사람은 원정에 못 가거나 카드를 못 낸다 → 언제 다른 사람에게 넘길지 정한다. 원정에 실패하면 달아나 진다.
- 단서를 붙여야 원정 (임무, On the Trail·Secrets of Rhudaur) · 단서가 붙은 영웅이 있는 사람만 원정에 나갈 수 있고 단서를 모두 잃으면 단계가 되돌아간다 → 단서를 모은 수만큼 필요한 진행이 준다.
- 스스로 다쳐 도와줌 (임무, Radagast's Request·Return to Rhosgobel) · 라운드마다 죽어 가는 동료를 살려 끝까지 데려간다 → 치료 카드는 쓰면 게임에서 빠지고, 마지막에 약초 수만큼만 살아난다.
- 내 덱의 카드가 적이 됨 (임무·지역, Out of the Dungeons·Tower Gate·The Catacombs of Carn Dûm·Tombs of Carn Dûm) · 덱 위 카드나 죽은 내 인물을 엎어 놓으면 → 오크 간수나 되살아난 시체로 나를 공격한다.
- 동료를 못 내거나 다침 (임무·지역, Flight to Gondor·The Desert Path·Barren Moorland) · 동료를 낼 때마다 → 눕히거나 피해를 하나 준다. 단계마다 고르는 것이 달라진다.

## 14. 지역을 고르고 드나드는 값을 치른다

검색어: 지역, 여행, 탐험, 발굴, 조사, 늪, 도시

- 가면 값을 치르는 지역 (지역, Great Forest Web·Necromancer's Pass·Market Square·Stair Falls·First Hall) · 그 지역에 가려면 → 영웅을 눕히거나 손을 버리거나 위협을 올린다. 안 가면 깔린 채 위협을 더한다.
- 가면 상을 주는 지역 (지역, Forest Gate·Old Forest Road·Patch of Woods·Secluded Cave·Bee Pastures) · 도착하거나 다 살피면 → 카드, 세우기, 자원, 동료를 준다. 지키는 임무나 적을 먼저 치워야 갈 수 있는 쉼터도 있다.
- 깔려 있는 동안 해로운 지역 (지역, Fords of Isen·Broken Lands·Towering Dunes·Plundered Armoury·Heart of Fangorn) · 가지 않고 두면 → 자원, 진행, 다시 서기가 막히거나 적이 세진다. 위협이 낮아도 먼저 가게 만든다.
- 가 있는 동안 규칙이 바뀌는 지역 (지역, Enchanted Stream·Amon Hen·Bridge of Khazad-dûm·West Quarter·East Quarter) · 그곳에 있는 라운드 동안 → 카드를 못 뽑거나 못 내거나, 의지 대신 공격력이나 방어력으로 원정한다. 갈 때를 고른다.
- 반드시 가야 함 (지역, The East Bight·The King's Road·Waterspout·City Street) · 여행할 수 있으면 → 꼭 이 지역으로 가야 한다. 다른 곳을 먼저 치울 수 없다.
- 한꺼번에 못 살핌 (지역, Perilous Swamp·Celebdil·River Ninglor·Pathless Country) · 라운드에 진행을 하나만 놓을 수 있거나 → 라운드 끝마다 쌓은 진행이 줄어든다.
- 돌아오는 지역 (지역, Banks of the Anduin·Ruined Square·Collapsed Tower·Drowned Cave) · 다 살펴도 → 조우 덱 맨 위로 돌아가거나 조건이 되면 다시 깔린다.
- 타오르는 지역 (열쇳말, Burning Piers·Elven Caravel·Mithlond Harbor·Dream-chaser) · 적이 라운드마다 지역에 피해를 준다. 정한 수만큼 쌓이면 불타 없어지며 벌을 준다 → 마지막 배까지 타면 진다. 원정에 성공하면 불을 끈다.
- 사람들이 있는 마을 (열쇳말, Burning Farmhouse·Gondorian Hamlet·Secluded Farmhouse) · 지역마다 주민 표식이 있고 시간이 가거나 재앙이 나오면 죽은 쪽으로 옮겨 간다 → 빨리 다 살피면 구한 쪽에 남는다.
- 함께 터지는 폐허 (열쇳말, Ancient Foundation·City Remains·Ruined Plaza) · 특정한 때가 오면 깔린 모든 지역의 표시된 효과가 한꺼번에 → 터진다. 지역이 부서져 치워진 수가 다시 벌의 크기가 된다.
- 이름 첫 글자로 여는 문 (지역, Doors of Durin) · 손에서 원하는 만큼 카드를 버리고 조우 카드를 하나 뒤집는다 → 이름의 첫 글자가 같으면 문이 열린다. 여러 글자를 준비할수록 잘 열린다.
- 셋을 던져 두목을 떨어뜨림 (지역, Dark Pit) · 인물 셋까지 눕히고 그 수만큼 내 덱 위를 버려 → 비용의 합이 두목의 남은 체력보다 크면 없앤다. 다친 만큼 확률이 오르는 끝내기다.
- 손이 많으면 나쁜 지역 (지역, Hills of Dunland·Dunland Battlefield·Raven Country·Hithaeglir Foothills) · 카드를 뽑을 때마다 적이 나오거나, 손 장수만큼 피해와 위협을 받는다 → 뽑기 좋은 카드가 독이 된다.
- 위협을 못 내림 (지역·임무, Outlying Homestead·The Empty Mug·Ambushed at Night) · 깔려 있거나 가 있는 동안 → 위협을 내리는 카드가 듣지 않거나 쓰면 게임에서 빠진다.
- 지역이 적을 가두거나 숨김 (지역, Narrow Alleyway·Belfalas Islet·Fog Bank) · 가 있는 동안 고른 적을 없는 것으로 친다 → 떠나면 그 적이 다시 달려든다.
- 숨은 카드를 맡아 둠 (지역·임무, The Ambush·Southern Road·Captured!) · 라운드마다 엎어진 조우 카드를 한 장씩 앞에 쌓아 둔다 → 언젠가 한꺼번에 뒤집어야 하고, 적이면 나에게 붙는다. 미룰수록 커진다.
- 몇 번째 라운드인지 세는 지역 (지역, Town Gate·City Wall·The Old Road·Pathless Wilderness·Battering Ram) · 표식이 라운드마다 쌓이거나 줄고 → 다 되면 도시나 반지의 주인이 큰 피해를 입거나 추격자가 는다. 빨리 가야 하는 순서를 정해 준다.
- 찾는 중과 길 잃음 (열쇳말, Spider Burrow·Pitch Black Tunnel·Blocked Passage·Lost Underground) · 수색 카드가 앞뒤로 뒤집힌다 → 앞면에서는 라운드마다 조우 카드 세 장을 보고 맞는 굴을 찾는다. 못 찾거나 원정에 지면 뒷면이 되어 본 임무에 진행을 쌓을 수 없다.
- 더 볼수록 위험한 발굴 (열쇳말, Abandoned Mine·Flooded Hall·Hidden Staircase·Secret Chamber) · 가면 조우 카드를 숫자만큼 들춰 보고 → 보물은 챙기고 함정 표시는 터진다. 숫자가 큰 지역이 상도 벌도 크다.
- 따로 쌓인 굴 덱 (열쇳말, Deep Chasm·Forked Passage·Lost Armory·Ancient Treasury·Dwarven Door) · 깊은 굴을 다 살피면 → 다음 굴이 이어서 나온다. 굴 덱 밑바닥에 목표가 있다. 두 장을 보고 고르거나 다른 장으로 갈아 끼울 수도 있다.
- 조사해서 범인 찾기 (열쇳말, The Prancing Pony·Dark Alley·Village Stable·Combe Storehouse) · 지역에 가거나 살필 때 조사 덱에서 정한 수만큼 몰래 본다 → 용의자와 은신처의 짝을 좁힌다. 어느 은신처가 진짜냐에 따라 범인 싸움의 규칙이 달라진다.
- 늪이 삼키는 시간 (열쇳말, Festering Mire·Candle-lit Pool·Stagnant Pools·Shifting Quagmire) · 가 있는 지역에 라운드마다 표식이 쌓이고 적힌 수에 닿으면 → 살피지 못한 채 가라앉으며 손 버리기, 적 등장 같은 벌을 준다.
- 머무는 동안은 좋고 나갈 때 나쁨 (지역, Deeping Wall·Postern Door) · 가 있는 동안 영웅의 방어력이나 공격력을 올려 주는 성벽이 → 다 살피면(무너지면) 위협을 크게 올리거나 공격을 못 하게 한다. 진행이 빠른 것이 오히려 나쁘다.
- 지역에 피해가 쌓임 (지역·임무, Eregion·Hills of Hollin·The Nine Walkers·Expanse of Hollin) · 적과 맞붙을 때마다 가 있는 지역에 피해가 하나씩 놓이고 → 다 살필 때 그 수만큼 손, 동료, 위협을 잃는다.
- 지역을 무기로 침 (지역, Cracked Pillar·Blocked Tunnel) · 지역을 적처럼 공격하거나 무기를 가진 인물을 눕혀 → 진행을 쌓는다. 원정에 약한 전투 덱에도 할 일이 생긴다.
- 같은 이름이 많을수록 (지역, Many-pillared Hall·Rolling Plains·Pine Slopes·Dark Black Woods) · 같은 이름의 지역이 깔린 수만큼 → 위협이나 여행 값이 함께 커진다.
- 한 사람만 딴 곳으로 (지역·열쇳말, Great Barrow·Come Back!·Long Groping Arm) · 이 카드를 뒤집은 사람이 혼자 고분에 갇혀 자기 자리에서 싸운다. 비슷한 표시가 있는 카드는 → 누구와도 상의하지 않고 혼자 견딘다.
- 지역이 옆 팀으로 흘러감 (지역, River Anduin·Langflood River·Shivering River) · 라운드 끝이나 다 살폈을 때 → 왼쪽 플레이어의 자리로 옮겨 가거나 남의 위협에도 더해진다.

## 15. 나쁜 카드가 잘한 점을 벌한다

검색어: 재앙, 벌, 고르기, 붙는 저주, 시험, 수수께끼

- 무엇이 많으면 아픈가 (재앙, Low on Provisions·Conspicuous Lot·Brutal Assault·Leaves on Tree·Pressed on All Sides) · 피해나 위협의 크기가 → 내 동료 수, 손 장수, 부착물 수, 차지한 지역 수로 정해진다. 잘 굴러가는 덱일수록 크게 맞는다.
- 눕은 사람만 맞음 (재앙, The Necromancer's Reach·Exhaustion·Sleeping Sentry·Take Cover!) · 눕힌 인물마다 → 피해를 준다. 원정에 다 보낸 라운드가 위험하다.
- 고르게 하는 재앙 (재앙, Injured Companion·Eyes in the Dark·Sound the Alarm!·Turned Around·Deadly Cold) · 위협을 올릴지, 인물을 버릴지, 시간 표식을 뗄지를 → 사람마다 고른다. 지금 어느 자원이 남는지 묻는다.
- 걸 것이 없으면 한 장 더 (열쇳말, False Lead·Cave In·Hatred Rekindled·Orc Hunting Party) · 조건에 맞는 것이 없어 아무 일도 안 일어나면 → 대신 조우 카드를 한 장 더 뒤집는다. 빈손으로 넘어가는 일이 없다.
- 붙어서 남는 재앙 (재앙, Caught in a Web·Sacked!·Shadow of Fear·Wrapped!·Song of Sleep) · 영웅에게 붙어 자원을 내거나 다른 인물을 눕힐 때까지 → 서지 못하거나 능력이 사라진다.
- 손이나 덱에 숨는 재앙 (재앙, Ill Tidings·Iron Shackles·Lost in the Wild·Daechannar's Curse·Lost and Alone) · 내 손에 들어와 자리를 차지하거나 덱 맨 위에 붙어 다음 뽑기를 지운다. 영웅을 덱에 섞어 버리는 것은 → 다시 뽑아야 돌아온다.
- 내 덱에서 버린 카드로 벌이 정해짐 (재앙, Terror of the North·Scourge of Mordor·Biting Insects·Crumbling Ruin) · 덱 위나 손에서 버려진 카드의 비용이나 종류 수만큼 → 위협이나 피해가 는다. 비싼 카드가 많은 덱이 위험하다.
- 같은 카드가 있으면 잃음 (재앙·임무, Dark Sorcery·The Sky Darkens·The Savage South·Shrine to Sauron) · 버려진 카드와 같은 이름의 카드가 손이나 판에 있으면 → 그것도 버린다. 같은 카드를 여러 장 넣은 덱을 벌한다.
- 원정이 그냥 끝남 (재앙, False Lead·Pressed on All Sides·Foul Air) · 원정을 셈하지 않고 → 단계가 끝난다. 보낸 인물들은 누운 채다.
- 너무 잘하면 벌 (재앙, Sudden Assault·Orc Territory·Man Overboard!) · 보낸 의지가 깔린 위협보다 크거나 정한 수를 넘으면 → 적이 곧바로 공격하거나 인물을 잃는다. 필요 이상으로 보내지 않게 만든다.
- 규칙을 라운드 동안 끔 (재앙, Frozen by Fear·Discord and Distrust·Fearful Shadows·Daunting Power) · 이번 라운드가 끝날 때까지 → 능력을 못 쓰거나, 모든 인물의 글이 지워지거나, 공격을 못 한다.
- 동료가 적이 됨 (재앙, Secret Cultist·Possession·A Knife in the Back) · 가장 센 동료가 적으로 바뀌어 나에게 붙는다. 다른 카드는 → 동료가 영웅을 찌르고 사라진다.
- 적에게 붙는 무기 (재앙, Sword of Rhûn·Recurve Bow·Fiery Whip·Wainrider Chariot·Fury) · 적에게 붙어 공격력, 활, 되살아남을 준다 → 이미 가진 적은 건너뛰고 다음 적에게 붙어 골고루 세진다.
- 카드를 주고 손 장수를 벌함 (재앙, Fierce Folk·Pillaging and Burning·Stalked by Dunlendings) · 카드를 뽑게 해 주고 → 바로 손 장수만큼 벌한다. 받은 카드를 그 자리에서 써야 덜 아프다.
- 그림자가 또 다른 공격을 부름 (그림자 효과, Troll Attack·Morgoth's Bidding·Inspiring Fury·Hazardous Terrain·Lashing Tentacles) · 공격 도중 뒤집힌 카드가 → 한 번 더 공격하게 하거나, 그림자를 더 붙이거나, 다음 사람에게 옮겨 가 때린다.
- 막지 않은 것으로 침 (그림자 효과, Rockslide·Winds of Wrath·Western Shore) · 막은 인물을 빼거나 막지 않은 공격으로 친다 → 피해가 방어력 없이 영웅에게 간다. 손이 많을 때만 걸리거나 다른 손해를 골라 피할 수 있는 것도 있다.
- 두목 전용 패 (재앙·규칙, Terrible Strength·The Dark Fire·Flame of Udún·Life Drain) · 두목이 공격할 때는 따로 만든 작은 그림자 덱을 쓴다 → 모든 장에 나쁜 효과가 있다.
- 던져서 정하는 시험 (재앙·열쇳말, Candles of Corpses·Nightfall·Through the Mist·The Lights of the Dead) · 인물을 눕혀 의지, 공격력, 방어력 가운데 정해진 것을 모으고 조우 카드 몇 장의 숫자 합과 견준다 → 지면 골룸이 달아날 표식을 얻는다. 여덟 개가 쌓이면 골룸은 조우 덱으로 달아난다.
- 이름을 대고 맞히는 수수께끼 (재앙, What's In My Pocket?·It Likes Riddles?·Where isss It?) · 카드의 종류, 영역, 비용을 대고 내 덱을 섞어 두세 장을 버린다 → 맞은 수만큼 진행한다. 내 덱에 무엇이 많은지 알수록 유리하다.
- 손 카드로 맞추는 훔치기 (재앙·지역, Lust for Treasure·Belching Fire·Great Hall·Western Slopes) · 덱 맨 위를 뒤집고 손에서 비용이나 영역이나 종류가 같은 카드를 정한 장수만큼 버리면 → 훔친다. 어느 시험이 걸릴지는 조우 카드가 정한다.
- 반지가 막으려면 값을 부름 (재앙, The Ring's Will·The Twilight World·Sniffing and Hissing) · 반지를 눕히지 않으면 위협이 오르거나 주인의 수명이 준다. 반지를 이미 눕혔으면 → 취소도 못 한다.
- 온 판이 뒤집힘 (재앙, The Power of Mordor·Ruins of Ages Past·Deceitful Island·Lost and Witless) · 깔린 카드를 모두 섞어 넣고 같은 수를 새로 뒤집거나 → 지역의 자리를 바꾼다. 준비한 것이 지워진다.

## 16. 적마다 다르게 풀어야 한다

검색어: 적, 두목, 맞붙을 때, 부하, 돌아옴, 유령, 독, 배

- 맞붙는 순간 치름 (적, Goblin Taskmaster·Orc Raiders·Hummerhorns·Umbar Assassin·Oliphaunt) · 플레이어와 맞붙을 때 → 피해, 부착물 버리기, 모든 동료 눕히기 같은 값을 한 번 받는다. 스스로 불러들였으면 약해지는 적도 있다.
- 맞붙자마자 한 번 더 때림 (적, Wild Bear·Deep-dweller·Ravenous Spider·Hunting Warg) · 맞붙는 순간 바로 공격한다 → 막을 사람을 미리 남겨 두어야 한다. 전투 때 또 공격한다.
- 깔린 자리에 있는 동안 괴롭힘 (적, Goblin Sniper·Orc Drummer·The Watcher·Goblin Archer) · 맞붙지 않고 깔린 자리에 남아 라운드마다 피해를 주거나 다른 적의 위협을 올린다 → 끌어내거나 깔린 자리을 직접 쏠 수단이 필요하다.
- 다른 적이 있으면 못 건드림 (적, Goblin Sniper·The Watcher·Orc War Party·Susie the Spider·Uruk Chieftain) · 다른 적이 함께 있는 동안 불러오거나 다치게 할 수 없다 → 졸개부터 치우는 순서를 정한다.
- 그림자가 비면 달아나거나 또 때림 (적, Wargs·Mountain Warg·Pack of Wargs·Old Orc-eyes·Savage Werewolf) · 받은 그림자 카드에 효과가 없으면 → 깔린 자리로 물러나거나 한 번 더 공격한다. 무난한 그림자가 오히려 나쁘다.
- 죽이고 물러남 (적, Angmar Marauder·Uruk-hai Fighter·Wolf-pelt Jake·Snow-troll·Deep-dweller) · 인물을 쓰러뜨리거나 피해를 입고 살아남으면 → 깔린 자리로 돌아가 위협에 다시 더해진다. 한 라운드에 끝내지 못하면 이득이 사라진다.
- 남는 피해가 새어 나감 (적, Hill Troll·Cave-troll·Stone Troll·Cruel Mountain-troll·Undead Horde) · 막은 인물의 체력보다 넘친 피해가 → 위협, 다른 인물, 손, 진행, 덱으로 옮겨 간다. 약한 동료를 내주고 막는 수가 통하지 않는다.
- 동료로는 못 막음 (적, Snow Warg·Lieutenant of Mordor·Orc-chieftan·Uglúk·Rock Adder) · 동료를 막는 데 못 쓰거나 아예 막을 사람을 세울 수 없다 → 영웅이 직접 맞아야 한다.
- 약한 인물은 못 막음 (적, Uruk of Mordor·The Witch-king·Uruk-hai Captain·Goblin Pursuer) · 의지나 체력이 적보다 낮거나 이미 다친 인물은 → 막는 사람이 될 수 없다.
- 한 번에 받는 피해에 한도 (적, Mumak·Lurker of the Depths·Nazgûl of Minas Morgul·Dagnir·Ophidian) · 라운드마다 받는 피해나 칠 수 있는 사람 수가 정해져 있다 → 한 방에 못 잡고 여러 라운드를 버틴다. 한도가 끝낸 곁가지 임무 수로 느는 것도 있다.
- 열쇠를 풀어야 다침 (적, Thane Ulchor·Lieutenant of Angmar·Raven Chief·Bellach) · 단계나 진행이 정한 만큼 되거나 부하나 진영을 치우기 전에는 → 피해를 받거나 맞붙지 않는다.
- 제거한 뒤에도 규칙이 남음 (적, Louis·Morris·Rupert·Stuart·Savage Hill-troll) · 네 두목이 서로에게 능력을 하나씩 나누어 준다. 어려운 판에서는 쓰러뜨린 뒤에도 → 남은 두목이 그 능력을 얻는다. 어느 것부터 잡을지가 문제가 된다.
- 먼저 잡으면 이득이 되는 적 (적, Dru-buri-Dru·War Mumak·Dungeon Guard) · 쓰러뜨리면 우리 인물이 강해지거나 위협이 줄거나 갇힌 카드가 공짜로 나온다 → 위험해도 일부러 상대한다.
- 쓰러뜨려도 돌아옴 (적, Eastern Crows·A Murder of Crows·Throngs of Unfaithful·Evil Spectre·Swarms of Mosquitoes) · 처치하면 조우 덱으로 섞이거나, 덱 밑 카드가 싸거나 다음 단계로 가면 → 다시 나온다.
- 죽으면 저주로 바뀜 (적, Wraith of Carn Dûm·Lost Soul of Lórien) · 처치된 적이 인물에게 붙어 힘을 깎는다 → 그 인물이 떠나면 다시 적으로 나온다.
- 물고 늘어짐 (적, Grasping Tentacle·Strangling Python·Dark Bats·Writhing Tentacle·Choking Tentacle) · 인물을 다치게 하거나, 공격할 때 들춘 조우 카드가 맞으면 → 적이 부착물이 되어 인물을 묶는다.
- 때릴 때 도로 맞음 (적, Thrashing Tentacle·Patrol Leader·Guardian of the Golden King) · 공격하면 조우 카드나 내 덱 밑을 보고 → 피해가 우리에게 돌아오거나, 지워지거나, 공격하는 사람이 줄어든다.
- 내 덱 위로 힘이 정해짐 (적, Nameless Thing·Unspeakable Thing·Primeval Thing·Nameless Beast) · 맞붙거나 칠 때 내 덱 위 카드를 가져가거나 버리고 → 그 카드 비용의 합이 적의 힘이 된다. 싼 덱이 안전하고 비싼 덱이 위험하다.
- 카드를 뽑으면 화냄 (적, Dunland Berserker·Boar Clan Stalker·Dunland Tribesman·Dunland Assassin·Dunland Raider) · 내가 카드를 뽑을 때마다 공격하거나 세지고 손 장수만큼 피해를 준다 → 손을 비우고 덜 뽑는 쪽으로 플레이가 바뀐다.
- 자원을 빼앗아 세짐 (적, Umbar Raider·Corsair Infiltrator·Umbar Slaver·Mithril Seeker·Raid Leader) · 영웅의 자원을 가져가거나 내가 쓴 자원을 하나 챙겨 → 그 수만큼 공격력, 방어력, 그림자가 는다.
- 자원이 목숨과 힘을 겸함 (적, Captain Sahír·Corsair Duelist·Na'asiyah·Dol Guldur Marauder) · 표식을 하나 버려 피해나 죽음을 막고 표식 수만큼 세진다 → 표식을 먼저 말려야 이긴다.
- 시간이 줄 때마다 움직임 (적, Giant Swamp Adder·Neekerbreekers·Ancient Marsh-dweller·Bellach's Marauder) · 임무의 시간 표식이 떨어질 때마다 → 공격하거나 세진다. 남은 시간을 태우는 다른 재앙과 겹친다.
- 되풀이해 도는 시계 (적, Boar's Guardian·Wolf's Guardian·Raven's Guardian) · 두세 라운드마다 표식이 다 떨어지면 → 동료를 버리거나 공격하거나 모두를 다치게 하고 표식을 다시 채운다.
- 훼방만 놓는 나무 정령 (적·열쇳말, Dark-Hearted Huorn·Angry Huorn·Huorn of Fangorn·Blocking Huorn) · 보통의 공격 대신 맞붙어 있는 동안 라운드 시작마다 → 위협, 부착물, 영웅 눕히기 같은 손해를 준다.
- 갑옷처럼 피해를 덜 받음 (적·열쇳말, Uglúk·Host of Isengard·Soldier of Isengard·Uruk-hai Archer) · 받는 피해를 정한 수만큼 늘 줄인다 → 작은 피해를 여러 번 주는 덱이 막힌다.
- 활로 라운드마다 피해 (적·열쇳말, Umbar Assassin·Southron Mounted Archer·Orc Arbalesters·Amon Lanc Archer) · 깔려 있는 동안 전투 시작에 모든 궁수의 수를 더해 → 우리 인물에게 나누어 준다. 영웅의 색깔 수나 자원이 빈 영웅 수로 느는 것도 있다.
- 숨은 카드로 엎드려 있음 (적, Evil Crow·Orc Trickster·Uruk Marksman·Black Númenorean·Brutal Uruk) · 내 앞에 뒷면 카드가 쌓이고 → 뒤집히면 적이 되어 덮친다. 뒷면인 채로도 위협을 올린다.
- 밤이면 세짐 (적, Wolf of Angmar·White Warg·Blood-thirsty Warg·Pack Hunters·Shadow-man) · 낮밤 카드나 깊어지는 밤의 단계에 따라 → 공격력, 뒤집는 장수, 맞붙는 때가 달라진다. 라운드마다 뒤집히는 시계를 보고 싸울 때를 고른다.
- 피해 대신 위협이 오름 (적·열쇳말, Shadow Host·Dead Man of Dunharrow·The Two Watchers·Wainriders) · 유령의 공격은 막은 뒤 넘은 피해를 없애고 → 그만큼 위협을 올린다. 막는 것보다 들키지 않는 것이 문제가 된다.
- 의지로 쳐야 하는 유령 (적·열쇳말, The Lord of the Dead·Restless Dead·Whisperer) · 공격할 때 공격력 대신 의지를 센다 → 원정에 강한 인물이 싸움에도 나서야 한다. 유물을 붙인 영웅이 공격하면 그 성질이 사라진다.
- 포로로 잡아 둠 (적·열쇳말, Cruel Torturer·Prison Guard·Jailer of Cirith Gurat·Jailor Gornákh) · 인물이나 내 카드를 밑에 가두고 → 처치하거나 위협을 치러 구해 낸다. 구해 낼 때마다 간수가 달려온다.
- 독을 묻힘 (적·열쇳말, Old Tomnoddy·Crazy Cob·Lazy Lob·Fat Spider·Venomous Spider) · 싸울 때마다 인물에게 독 표식이 붙고 → 많이 쌓이면 정신을 잃는다. 독이 있으면 막지도 치지도 못하게 하는 적도 있다.
- 바다 괴물의 팔 (적·열쇳말, Thrashing Arm·Crushing Arm·Grasping Arm·Slithering Arm) · 정한 기준의 지역을 붙잡아 못 쓰게 한다 → 잘라 내야 지역이 풀리고, 작은 괴물이 죽을 때마다 몸통이 다친다. 몸통과는 맞붙을 수 없다.
- 졸개를 부르는 우두머리 (적, The Great Goblin·Great Warg Chief·Chieftain Morlug·Dunland Chieftain·Stalking Goblin) · 공격하거나 맞붙을 때 조우 카드를 들춰 → 같은 무리의 적이 나올 때까지 불러낸다.
- 탈것이 되어 붙는 적 (적, Mordor Warg·Racing Warg·Fell Beast·Hell-hawk) · 나오면 다른 적에게 붙어 힘을 크게 올리고 → 주인이 쓰러지면 스스로 적이 되어 남는다.
- 표적을 옮겨 다님 (적, Rob & Bob·Goblin Sneak·Orc of Ered Luin·Giant Cave Centipede) · 한 번 공격한 뒤 → 다음 사람과 맞붙어 또 공격한다. 사람이 많을수록 한 라운드에 여러 번 움직인다.
- 누구와 맞붙는지가 정해져 있음 (적, Snaga Scouts·Na'asiyah·Harbor Thug·Attercop, Attercop) · 위협이 가장 낮은 사람, 마지막 사람, 두루마리나 포로를 가진 사람에게 간다 → 위협을 낮추는 것만으로 피할 수 없다.
- 모두와 한꺼번에 맞붙음 (적, Durin's Bane·City Guard·Smaug the Mighty·Wainrider Champion) · 깔린 자리을 떠나지 않으면서 → 조건에 드는 모든 사람을 차례로 공격한다. 용은 나오자마자 전원을 친다.
- 반지를 쓰면 빨라짐 (적, Khamûl the Easterling·Menacing Wraith·Fell Rider·Morgul Wraith) · 반지를 눕혀 힘을 빌린 라운드에는 → 추격자가 바로 맞붙거나 공격한다. 도움을 받을 때마다 값을 치른다.
- 사건 카드를 미워함 (적, Telemnar's Bane·Werewolf of Angmar·Silent Guardian·Na'asiyah) · 사건을 낼 때마다 → 공격하거나 그림자를 받거나 손의 사건을 버리게 한다. 쓴 사건을 버림 더미 대신 뒷면 적으로 일으키는 것도 있다.
- 죽은 우리 편이 적으로 일어남 (적, Dwimmerlaik·Necromancer of Carn Dûm·Silent Guardian) · 쓰러진 인물이나 내 덱 위 카드가 뒷면인 채 적이 되어 → 나와 맞붙는다.
- 적 다루는 덫 (목표, Horse-hair Lasso·Poisoned Spear·Pit Trap·Noose of Vines) · 짐승에게 붙인 덫마다 판정이 다르다 → 덱 위의 비용, 조우 카드의 위협, 지역의 위협, 막은 사람의 남은 체력이 적의 남은 체력 이상이면 잡는다. 약하게 만든 뒤 맞는 덫을 쓴다.
- 배로만 싸우는 적 (적·열쇳말, Raider Flagship·Light Cruiser·Corsair Warship·Umbar Captain) · 배끼리 치고, 배와 맞붙을 때 정한 수만큼 해적 덱을 뒤집어 선원이 넘어온다 → 배와 사람을 따로 상대한다.
- 빼앗아 우리 배로 (적, Corsair Skirmisher) · 처치한 배에 의지 합 셋 이상의 동료를 버려 태우면 → 우리 편 배가 된다.
- 두 얼굴의 거대 적 (적, Dreadnaught·Sea Serpent) · 체력이 반으로 줄거나 한 번 쓰러지면 뒤집혀 → 더 센 두 번째 싸움이 시작된다. 체력을 모든 팀이 함께 깎는 것도 있다.

## 17. 목표 카드가 눈금과 짐과 보물이 된다

검색어: 목표, 눈금, 시계, 보물, 도시 체력, 경주, 배

- 지키는 적을 떼어 내고 집음 (목표·열쇳말, Gandalf's Map·Dungeon Torch·Shadow Key·Athelas·Dragon Sign) · 목표가 나올 때 조우 카드가 함께 붙는다 → 그 적이나 지역을 치운 뒤 위협을 올리거나 영웅을 눕혀 집는다.
- 들고 있으면 짐이 됨 (목표, Gandalf's Map·Dungeon Torch·Shadow Key·Signs of Gollum·Mugash) · 이기는 데 꼭 필요한데 든 영웅이 싸우지 못하거나 다치거나 위협이 오른다 → 누가 들지가 문제가 된다. 든 사람이 다치면 떨어지는 것도 있다.
- 강한 도구지만 소리가 남 (목표, Cave Torch) · 눕혀서 어두운 지역에 진행을 셋까지 쌓고 → 조우 카드 한 장을 들춰 적이면 깔린 자리에 더한다. 쓸수록 적이 는다.
- 이야기로 얻는 보물 (목표·열쇳말, Sword of Belegost·Crypt Key·Old Lantern·Map of Ered Luin·Book of Aulë's Children) · 발굴로만 나오고 공짜로 붙어 라운드마다 쓴다 → 보물을 든 만큼 더 세지거나 달려드는 적이 함께 나온다.
- 지켜야 하는 건물의 체력 (목표, Minas Tirith·Annúminas·Lake-town) · 도시가 큰 체력을 갖고 깔린 자리에 남은 적이나 용의 불에 다친다 → 다 닳으면 진다. 내 인물 대신 도시에 피해를 넘기는 선택이 계속 나온다.
- 구한 수와 잃은 수를 견줌 (목표, Rescued Villagers·Dead Villagers) · 지역에 놓인 주민 표식을 제때 살피면 구하고, 버려지면 잃은 쪽에 쌓인다 → 끝날 때 많은 쪽으로 승패를 정한다.
- 낮과 밤을 뒤집음 (목표, Daybreak·Nightfall) · 라운드마다 낮과 밤이 바뀐다 → 낮에는 적이 물러나 맞붙지 않고, 밤에는 진행을 쌓지 못하고 조우 효과를 막지 못한다.
- 깊어지는 밤 (목표, Eventide·Dusk·Midnight) · 라운드마다 표식이 쌓여 네 개가 되면 다음 때로 넘어가고 → 마지막 단계에서는 쌓인 수만큼 라운드마다 위협이 오른다.
- 양쪽이 쌓는 두 카드 (목표, The Goblins' Assault·The Heroes' Defense·Hunting the Orcs·Savage Counter-attack) · 적을 잡으면 우리 쪽, 원정에 지거나 인물을 잃으면 적 쪽에 표식이 간다 → 우리 것이 차면 다음으로 넘어가거나 두목을 칠 수 있고, 다 떨어지면 진다.
- 추격 수치 (목표, To Isengard!·Uglúk's Uruk-hai·Mauhúr) · 라운드마다, 그리고 고른 손해마다 수치가 오른다 → 서른이 되면 진다. 당장의 손해와 남은 시간을 맞바꾼다.
- 두 바퀴 먼저 도는 경주 (목표, The Wainriders·The Challengers·Chariot Driver) · 상대편은 깔린 자리에 남은 적의 위협만큼 자기 구간에 피해를 쌓아 나아간다 → 우리가 먼저 두 바퀴를 돌아야 이긴다. 적을 줄이는 것이 곧 늦추는 것이다.
- 머리 위의 눈금 (목표, Doom, Doom, Doom·The Defense of Helm's Deep·The Corsair Fleet·Easterling Pursuit) · 라운드마다 표식이 하나씩 늘거나 줄고 → 다 되면 큰 적이 나오거나 다음 단계로 넘어간다. 재앙이 이 표식을 건드려 앞당기기도 한다.
- 카드를 밑에 묻는 적의 군대 (목표, The Black Gate·The Orcs' Search·The Havens Burn) · 깔린 자리에 남은 적이나 망가진 지역이 밑에 깔린다 → 장수만큼 위협이 오르거나 정한 수가 되면 진다.
- 패배 조건을 내 영웅에게 붙임 (목표, Assassination·Mugash·An Evil Wound·The Captives of Cirith Gurat) · 붙은 영웅이 떠나면 바로 진다 → 그 영웅에게 갈 피해를 막거나 회복을 못 하는 제약을 견딘다. 붙잡힌 영웅은 지키는 카드를 치워 되찾는다.
- 어느 음모가 숨었는지 모름 (목표, Unholy Alliance·Up in Flames·Poisoned Counsels·Assassination·Rise To Power) · 시작할 때 음모 카드 하나를 뒷면으로 뽑아 두고 뒤쪽 단계에서 공개한다 → 라운드마다 덱을 태우거나 위협을 올리는 등 마지막 싸움의 규칙이 판마다 다르다.
- 반지의 유혹 (목표, The One Ring·Bilbo's Magic Ring·Last of the Company) · 모두가 함께 쓰는 물건을 눕히고 위협을 올려 → 자원이나 카드, 적의 약화를 얻는다. 눕힌 동안 다른 카드들이 더 나빠지고, 잃으면 진다.
- 적을 자루에 담듯 우리 편을 담음 (목표, A Smelly Sack·A Strong Sack·A Tough Sack·A Foul Sack) · 트롤이 맞붙을 때 자루 덱을 뒤집고 → 비용, 공격력, 방어력, 체력, 부착물이 가장 많은 인물을 가둔다. 가장 좋은 인물부터 잃는다.
- 적의 성질을 뒤집어 씀 (목표, Banner of the Serpent·The Serpent's Garb·Summons from Mordor) · 조우 카드에 붙은 동안은 적을 돕고, 빼앗으면 → 위협을 올려 같은 물건으로 적을 약하게 하거나 자원을 얻는다.
- 버티는 만큼 최대 위협이 줄어듦 (목표·적, Sauron Worship·Orc Seeker) · 라운드마다 표식이 쌓여 탈락하는 위협 한도 자체가 낮아진다 → 위협을 낮춰도 시간이 모자란다.
- 우리 편 배를 고름 (배 목표, Dream-chaser·Dawn Star·Nárelenya·Silver Wing·Glorinaith) · 사람마다 배 하나를 골라 능력을 얻는다. 뽑기 한 장, 첫 동료 값 할인, 시작 위협 감소처럼 다르고 → 배가 가라앉으면 그 사람이 탈락하거나 모두 진다.
- 배를 뒤집어 한 번 크게 (배 목표, Golden Wing·Silent Mist·Twilight's Call·Swan Ship of Dol Amroth) · 앞면은 시작할 때의 이점, 뒷면은 뒤집힐 때 피해 여섯, 카드 세 장, 다시 세우기 같은 큰 효과를 준다 → 뒤집힌 뒤에는 평소 능력도 세진다.
- 적이 빼앗아 가는 물건 (목표, Alcaron's Scroll·Troll Purse·Troll Key) · 든 영웅이 다치면 때린 적에게 넘어가거나 처음부터 적이 지닌다 → 그 적을 쳐야 되찾는다. 든 사람만 노리는 적이 따로 있다.

## 18. 판과 판을 잇고 난이도를 올린다

검색어: 캠페인, 은혜, 짐, 경험치, 악몽, 난이도

- 다음 판에 가져가는 카드 (캠페인, A Shadow of the Past·Flight to the Ford) · 시나리오를 끝낸 방식에 따라 → 덱에 넣는 은혜나 짐 카드를 얻고, 이후 모든 판에 따라다닌다.
- 영웅에게 영구히 붙는 기술 (캠페인, Tireless Ranger·Skilled Healer·Valiant Warrior·Intimidation) · 한 번 고르면 → 이후 모든 시나리오를 그 카드가 붙은 채 시작한다.
- 캠페인에 한 번 (캠페인, The Fervor of Lore·The Might of Tactics) · 영웅에게 붙은 강한 효과를 한 번 쓰면 → 기록해 두고 캠페인이 끝날 때까지 다시 못 쓴다. 언제 쓸지 끝까지 고민하게 된다.
- 경험치로 카드를 올림 (캠페인, Raid on the Grey Havens·Command·Cirdan's Blessing) · 끝낸 결과에 따라 경험치를 받고 → 카드의 단계 높은 판을 산다.
- 셋 가운데 보물 고르기 (캠페인, Journey Up the Anduin·Abandoned Ruin) · 아직 못 찾은 보물에서 무작위 셋을 보고 → 하나를 얻는다. 판마다 다른 덱이 된다.
- 도움을 거절하는 대가 (캠페인, Lost In Mirkwood·The King's Quest) · 동행을 받지 않으면 → 대신 뒤 시나리오의 조우 덱에서 나쁜 카드를 뺀다.
- 잃은 영웅은 기록됨 (캠페인, Breaking of the Fellowship·The Uruk-hai) · 쓰러지거나 붙잡힌 영웅을 적어 두고 → 뒤 시나리오에 못 쓰거나 구해야 할 포로로 나온다.
- 믿을지 말지 (캠페인, Roam Across Rhovanion·Urdug's Gambit) · 고블린을 얼마나 믿을지 자원을 놓아 정한다 → 믿은 만큼 동료로 강하고 뒤에 맞설 때도 강하다.
- 전 판의 상처를 이어 감 (캠페인, Arnor Ravaged·Grievous Wound·Overcome by Grief·Scarred) · 앞 판의 피해나 죽음이 카드로 남아 → 다치기만 한 인물에게 피해를 더 얹거나, 잃을 때마다 위협을 올린다.
- 갈수록 세지는 적 (캠페인, Revenant·Dagnir's Spawn·A Growing Threat·Ominous Fate) · 캠페인의 몇 번째 판인지나 이제까지 쓰러뜨린 횟수로 힘이 정해지고 → 한 번 나온 나쁜 카드가 다음 판의 덱에 더해지기도 한다.
- 떠나보내지 못하는 악몽 (캠페인, Recurring Nightmare·Misplaced Trust) · 내 덱에 섞여 들어가 뽑으면 깔린 자리에 적으로 나오거나 영웅을 못 쓰게 한다 → 처치해도 다시 누군가의 덱에 섞인다.
- 스스로 고르는 어려움 (캠페인·규칙, Easy Mode·Hard Mode·Expert Mode) · 위협 감소를 막고 뽑을 때마다 위협을 올리는 제약을 걸고 → 이기면 경험치를 더 받는다.
- 어려운 판으로 갈아 끼움 (악몽 규칙, Passage Through Mirkwood·The Weather Hills·Helm's Deep) · 약한 조우 카드를 정한 대로 빼고 센 카드를 넣고 → 곁에 둔 카드 한 장이 그 시나리오 전체의 규칙을 바꾼다.
- 편법을 막는 규칙 (악몽 규칙, Journey Along the Anduin·The Siege of Cair Andros·Return to Mirkwood·Deadman's Dike) · 부착물로 트롤을 묶거나, 승점 카드로 진행을 건너뛰거나, 덱을 두껍게 하는 등 널리 쓰인 풀이를 → 시나리오마다 한 줄로 막는다.
- 자원 규칙을 바꾼 판 (악몽 규칙, The Drúadan Forest) · 자원을 라운드마다 받지 않는 대신 다섯 개로 시작하고, 뒤 단계에서 셋까지 채운다 → 처음부터 끝까지의 예산을 짠다.
- 나쁜 카드를 받아 지금을 넘김 (캠페인, Flight to the Ford·The Old Road) · 짐 덱 맨 위를 조우 덱에 섞어 넣고 → 적의 공격 하나를 없애거나 지역에 진행을 쌓는다. 끝날 때 나온 짐은 다음 판들에도 따라온다.
