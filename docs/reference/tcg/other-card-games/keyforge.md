# KeyForge

다른 게임의 사례를 찾아보기 위한 자료다. 이 게임(KCUPDH)의 규칙이 아니다.

**출처**
GitHub 저장소 keyteki/keyteki의 master-vault-data/packs(확장팩 15개의 영문 카드 데이터). 2026-12-28에 읽음. 문장은 새로 썼다.

**다루는 범위**
데이터의 카드 6,086건에서 이름이 같은 재수록과 문구만 조금 바뀐 것을 합쳐, 남은 2,573줄을 확장팩 순서대로 처음부터 끝까지 읽고 187개 항목으로 정리했다. 다른 플랫폼에서 이어진 특별판(Keyraken, 우두머리 카드 등)도 들어 있다. 이름이 같아도 확장마다 능력이 크게 다른 카드는 따로 읽었다.

**빠진 것**
피해, 회복, 뽑기, 처치만 하는 카드와 숫자만 다른 카드는 계열마다 한 줄로 줄였다. 데이터에서 앰버와 피해 표시가 빈칸으로 나오는 줄이 있어, 그런 곳은 앞뒤 문맥으로 읽었다. 규칙서는 읽지 않았고, 데이터에 풀이가 없는 열쇳말(Entrench, overwhelmed, Treachery 등)은 카드 글로 짐작한 만큼만 풀었다.

**읽는 법**
`이름 (종류, 대표 카드) · 조건 → 효과`. 한글 이름은 이 자료에서 붙인 것이다. 카드가 재수록되며 문구가 바뀐 경우 처음 실린 쪽을 따랐다.

**기본 규칙**
규칙서를 읽지 않아, 카드 글로 확인되는 것에 널리 알려진 진행을 짧게 덧붙였다. 두 사람이 각자 하나뿐인 완성 덱으로 겨룬다. 덱을 고쳐 짜지 않는다. 카드에는 비용이 없고, 대신 턴마다 덱에 든 세 가문 중 하나를 골라 그 가문의 카드만 내고 쓰고 버린다. 생물은 놓은 턴에는 눕혀 나오고, 다음부터 눕혀서 수확(앰버 하나 얻기)하거나 싸운다. 턴 시작에 앰버가 여섯 이상이면 여섯을 내고 열쇠를 하나 만든다. 열쇠 셋을 먼저 만들면 이긴다. 턴 끝에 손패를 여섯 장까지 채운다. 생명 점수가 없어서 상대를 죽일 수는 없고, 앰버를 다투는 경주가 된다.

**용어**
- 앰버: 열쇠를 만드는 자원. 훔치기는 상대 것을 바로 내 것으로, 포획은 상대 것을 생물 위에 묶어 두는 것. 포획한 생물이 떠나면 그 앰버는 상대편에게 간다.
- 승격(exalt): 내 생물 위에 공용 앰버를 하나 올리는 것. 그 생물이 떠나면 상대가 갖는다.
- 보관함(archives): 엎어서 따로 모아 두는 카드. 가문을 고른 뒤 한꺼번에 손에 넣을 수 있다.
- 추방(purge): 게임에서 빼는 것. 사슬(chain): 있는 동안 손패를 덜 채우게 하는 벌점.
- 줄 끝(flank): 생물 줄의 맨 왼쪽과 맨 오른쪽. 이웃: 바로 옆 생물.
- 병사(token creature): 카드 한 장을 엎어 놓아 만드는 생물.
- Omni: 고른 가문과 상관없이 쓸 수 있는 능력. 부착(upgrade): 생물에 붙이는 카드. 물건(artifact): 줄 밖에 놓는 카드.

---

## 1. 열쇠를 만들고 늦추고 지운다

검색어: 승리 조건, 열쇠, 비용 올리기, 공짜 열쇠, 색

- 열쇠 셋을 벼리면 승리 (공통 규칙, Key Charge·Might Makes Right·Epic Quest) · 턴 시작에 앰버 여섯을 내면 열쇠 하나를 만들고 → 셋을 먼저 만든 사람이 이긴다. 다른 때에 만들게 하는 카드가 많다
- 열쇠 값을 올려 늦춤 (여러 종류, Lash of Broken Dreams·Murmook·Jammer Pack·Iron Obelisk·Quadracorder) · 상대의 열쇠 값이 → 다친 내 생물 수, 내가 가진 가문 수처럼 정해진 만큼 비싸진다. 앰버를 모아 둔 상대를 한 턴 묶는다
- 손패가 많을수록 싸게 벼림 (행동, Key Abduction·Honors Keysis) · 비싼 값의 추가 열쇠를 → 손패 수나 이번 턴 쓴 카드 수만큼 깎아 벼린다
- 조건을 채우면 공짜 열쇠 (행동·물건, Might Makes Right·Epic Quest·Triumph·The Colosseum) · 힘의 합이 25인 생물들을 희생하거나, 한 턴에 같은 가문 카드 일곱을 쓰거나, 상대 생물이 없을 때 내 생물이 여섯이면 → 열쇠를 거저 만든다
- 이미 만든 열쇠를 되돌림 (행동·생물, Key Hammer·Break-key·Turnkey) · 상대의 열쇠 하나를 지우되 → 앰버 여섯을 돌려주거나, 이 생물이 떠날 때 다시 만들게 한다
- 열쇠 만드는 단계를 건너뜀 (행동·물건, Miasma·Miasma Bomb·The Sting) · 상대가 다음 턴 열쇠를 못 만들거나 → 내가 못 만드는 대신 상대가 열쇠에 쓴 앰버를 전부 받는다
- 몇 번째 열쇠를 아예 막음 (생물, Bronze Key Imp·Silver Key Imp·Gold Key Imp) · 이 약한 생물이 살아 있는 동안 → 모두 첫째, 둘째, 셋째 열쇠를 만들지 못한다
- 열쇠를 만든 순간에 벌 (여러 종류, Interdimensional Graft·Forgemaster Og·Strange Gizmo·Tendrils of Pain·Bilgum Avalanche) · 누군가 열쇠를 만들면 → 남은 앰버를 빼앗기거나 잃거나, 모든 카드가 부서지거나, 큰 피해가 난다
- 열쇠를 만들려는 순간의 이름 맞히기 (물건, Keyforgery) · 상대가 열쇠를 만들려면 가문 하나를 부르고 내 손패 하나를 무작위로 공개해 → 틀리면 만들지 못하고 이 물건이 부서진다
- 가운데나 끝에 있으면 값이 바뀜 (생물, Titan Mechanic·Titan Engineer) · 줄 끝에 있는 동안 모두의 열쇠가 싸지거나 → 끝이 아닌 동안 비싸진다
- 서로 싸게 (행동, We Can ALL Win) · 다음 턴이 끝날 때까지 → 모두의 열쇠가 2 싸진다. 앰버가 먼저 찬 쪽이 이득이다
- 앰버를 따로 보관했다가 열쇠에 씀 (물건, Pocket Universe·Safe Place·The Callipygian Ideal) · 카드 위로 옮긴 앰버는 → 훔치기를 피하면서 열쇠 값으로 쓸 수 있다
- 표식 넷이 차면 저절로 열쇠 (물건, [REDACTED]) · 특정 가문을 고를 때마다 앰버가 하나 올라가고 → 넷이 되면 공짜로 열쇠를 만든다
- 열쇠 색에 능력이 걸림 (생물·행동, Razor's Gambit·Sir Lorcas·Aerialist·Skulking Saboteurs·Raiding Party) · 빨강, 노랑, 파랑 가운데 어느 열쇠를 만들었느냐에 따라 → 반복, 회피, 처치 같은 다른 힘이 켜진다. 상대의 열쇠 색을 보는 카드도 있다
- 죽으며 정해진 색 열쇠를 만듦 (생물, Blue Æmberdrake·Red Æmberdrake·Keyfrog) · 죽을 때 앰버를 얻고 → 그 자리에서 제값에 열쇠를 만든다. 상대가 함부로 죽이지 못한다
- 무언가의 수만큼 열쇠를 깎음 (행동, Ecto-Charge·Empyrean Charge·Freedom to Be·Stasis Nexus·Parasitic Charge) · 버림 더미 장수, 양쪽 보관함 장수, 줄 끝 생물 수, 기절한 생물 수, 상대 앰버만큼 → 추가 열쇠 값이 내려간다
- 열쇠를 만든 상대에게 되갚음 (물건·생물, Sobogg's Thingamabob·Forge Compiler·Cyn Dynasty·Mookling·The First Scroll) · 상대가 열쇠를 만들면 → 상대 생물이 모두 눕거나, 내 생물이 보호막을 얻거나, 내가 뽑는다
- 모두 열쇠를 못 만드는 시간 (물건, Ceaseforge·Universal Keylock·Heart of the Forest) · 표식이 다할 때까지, 한 번 만들어질 때까지, 또는 앞선 쪽만 → 열쇠를 만들지 못한다
- 한 턴에 둘 이상 (생물·우두머리, Relativity Imp·Forgemaster·Tinkerer) · 열쇠를 만든 뒤 바로 하나를 더 만들 수 있거나 → 값이 싼 대신 이기려면 하나를 더 만들어야 한다

## 2. 앰버를 벌고 훔치고 붙잡아 둔다

검색어: 자원, 수확, 훔치기, 포획, 승격, 빼앗기

- 수확 (공통 규칙, Dew Faerie·Headhunter·Crystal Hive) · 생물을 눕혀 싸우는 대신 앰버 하나를 얻고 → 그때 추가 효과가 나는 생물이 있다. 때릴지 벌지 매번 고른다
- 훔치기 (생물·행동, Urchin·Noddy the Thief·Ghostly Hand·Too Much to Protect) · 상대의 앰버를 내 것으로 → 정확히 하나일 때, 일곱 이상일 때, 나보다 많을 때처럼 조건이 붙는 것이 많다
- 포획 (생물·행동, Charette·Drumble·Sequis·Honorable Claim) · 상대 앰버를 생물 위로 옮겨 묶어 두고 → 그 생물이 떠나면 상대에게 돌아간다. 지키면 빼앗은 것이고 잃으면 돌려준다
- 상대 편 생물에게 제 주인 것을 포획시킴 (행동·생물, Hypnotic Command·Mindwarper) · 상대 생물이 상대 앰버를 잡게 하고 → 그 생물을 처치하면 내게 온다
- 많이 모은 상대를 깎음 (행동·생물, Burn the Stockpile·Doorstep to Heaven·Gatekeeper·Effervescent Principle) · 상대 앰버가 여섯이나 일곱을 넘으면 → 다섯만 남기거나, 절반을 잃거나, 초과분을 빼앗긴다
- 내 것을 태워 세 배로 깎음 (행동, Shatter Storm·Whisper·Martian Generosity) · 내 앰버를 모두 버리고 → 상대가 세 배를 잃거나, 하나마다 두 장을 뽑는다
- 죽을 때 앰버가 오감 (생물·물건, Soul Snatcher·Dust Imp·Brabble·Tolas) · 생물이 죽으면 주인이나 상대가 앰버를 얻거나 잃고 → 내 턴이 아닐 때 더 크게 깎기도 한다
- 들어올 때 빼앗고 나갈 때 돌려줌 (생물, Magda the Rat) · 놓으면 앰버 둘을 훔치고 → 떠나면 상대가 둘을 훔친다
- 놓으려면 먼저 모아야 하는 큰 생물 (생물, Kelifi Dragon·Truebaru) · 앰버가 일곱 이상 있거나 셋을 잃어야 낼 수 있고 → 죽을 때 더 많이 돌려주기도 한다
- 승격 (열쇳말 exalt, The Callipygian Ideal·Draco Praeco·Paraguardian·Citizen Shrix) · 내 생물 위에 공용 앰버를 하나 얹는 값으로 강한 효과를 내고 → 그 생물이 죽으면 상대가 그 앰버를 갖는다. 빚을 지고 힘을 쓰는 셈이다
- 얹힌 앰버가 힘이 됨 (생물, Centurion Stenopius·Primus Unguis·Faust the Great) · 내 생물 위의 앰버 하나마다 → 공격력이 오르거나 상대 열쇠가 비싸진다. 상대에게 줄 위험이 커질수록 강하다
- 얹힌 앰버를 되찾음 (행동·생물, Library of Polliasaurus·Senator Bracchus·Mother Northelle) · 생물 위의 앰버를 → 내 앰버로 옮기거나 그대로 써 버린다. 승격의 빚을 갚는 길이다
- 상대 생물에 얹힌 앰버를 털어 옴 (행동, Curse of Vanity·Sic Semper Tyrannosaurus·Mug) · 생물 위에 있는 앰버를 내 것으로 옮기면서 → 그 생물을 처치하거나 때린다. 앰버를 양쪽 생물에 하나씩 얹는 카드로 미리 심어 둘 수도 있다
- 훔칠 수 없게 하거나 훔치면 벌 (생물·물건, The Vaultkeeper·Gargantodon·Molephin·Book of Malefaction) · 내 앰버가 도난당하지 않거나, 훔치기가 포획으로 바뀌거나 → 훔친 만큼 상대 생물이 다친다
- 손을 까고 가문 맞히기 (행동, A Fair Game) · 상대 덱 위를 버리고 손을 공개해 → 버린 카드와 같은 가문의 손패 수만큼 앰버를 얻고, 상대도 내게 똑같이 한다
- 홀짝에 따라 훔침 (생물, Even Ivan·Odd Clawde) · 상대 앰버가 짝수, 또는 홀수일 때만 → 하나를 훔친다. 상대는 하나를 더 벌거나 써서 피한다
- 상대에게 돈을 주는 싼 약점 (행동, Fertility Chant·Binding Irons) · 카드 자체에 달린 앰버를 많이 주는 대신 → 상대도 앰버를 얻는다. 상대에게 뽑기 벌칙을 주는 카드도 있다
- 서로 모두 얻음 (행동, Binate Rupture·Vault's Blessing·Peace Accord) · 양쪽이 가진 만큼 두 배로, 또는 정해진 만큼 얻고 → 먼저 싸우는 쪽이 넷을 잃게 하는 평화 협정도 있다

## 3. 턴마다 한 가문만 쓰는 제한을 다룬다

검색어: 가문, 선택, 제한, 예외, 예측, 섞기

- 턴마다 한 가문만 씀 (공통 규칙, Phase Shift·Pitlord·Witch of the Wilds) · 덱은 세 가문으로 되어 있고 턴 시작에 하나를 골라 → 그 가문의 카드만 내고, 쓰고, 버린다. 비용은 없다. 예외를 주는 카드가 귀하다
- 상대의 가문 선택을 강요하거나 막음 (행동·생물, Control the Weak·Restringuntus·Tezmal·Mark of Dis) · 상대가 다음 턴에 고를 가문을 정해 주거나 못 고르게 해 → 손에 쥔 카드를 묵힌다
- 이 생물이 있으면 가문이 고정됨 (생물, Pitlord) · 강한 대신 → 내가 매 턴 Dis를 골라야 한다. 상대에게 떠넘기면 족쇄가 된다
- 가문을 넘어 쓰게 함 (생물·물건, Ulyq Megamouth·Commander Remiel·Brobnar Ambassador·Universal Translator·CXO Taber) · 이 카드를 쓰면 → 다른 가문의 카드 하나를 내거나 쓴다
- 모든 가문에 속함 (부착·생물, Experimental Therapy·Mantle of the Zealot·Tireless Crocag·Auto-Legionary) · 어느 가문을 고른 턴에도 → 쓸 수 있다
- 가문을 고를 때마다 보상 (생물, Brobnar Plant·Jehu the Bureaucrat·Sci. Officer Qincan) · 누군가 정해진 가문을 고르면 앰버를 얻거나 → 판에 없는 가문을 골랐을 때 훔친다. 상대의 선택에 세금을 매긴다
- 덱 맨 위 가문이 이번 턴의 가문 (물건, Book of leQ) · 덱 맨 위를 공개해 → 다른 가문이면 그 가문으로 바뀌고, 같은 가문이면 턴이 끝난다
- 놓여 있는 가문이면 다 냄 (행동, United Action) · 턴의 첫 카드로 쓰면 → 판에 있는 가문의 카드를 모두 낼 수 있지만, 이번 턴에는 카드를 쓰지 못한다
- 가문을 부르고 덱 위를 맞힘 (물건·생물, Chaos Portal·Vespilon Theorist·Gambling Den) · 가문을 말하고 덱 맨 위를 공개해 → 맞으면 내거나 보관하거나 앰버를 얻고, 틀리면 버리거나 잃는다
- 여러 가문이 섞였을 때 보상 (행동·생물, Free Markets·Prince Derric, Unifier·Galactic Census·Zap·Xenotraining) · 판에 있는 가문의 가짓수만큼 → 앰버, 피해, 포획이 늘어난다
- 한 가문을 통째로 지움 (행동·생물, No Safety in Numbers·Techivore Pulpate·General Order 24) · 생물이 셋 이상인 가문을 때리거나 → 턴마다 자기 생물 하나와 같은 가문을 전부 부수게 한다
- 연달아 같은 가문을 못 고르게 함 (물건, The Ulfberht Device·Snag's Mirror) · 직전에 고른 가문, 또는 상대가 방금 고른 가문을 → 다음에 고르지 못한다
- 버리거나 낸 카드의 가문으로 갈아탐 (생물·행동, Cadet Allison·Mercurial Wormhole·Daat) · 무작위로 버린 카드나 덱 위에서 낸 카드의 가문, 또는 새로 고른 가문이 → 이번 턴의 가문이 된다. 한 턴에 두 가문을 쓰게 된다
- 어느 턴에나 쓰는 생물 (열쇳말 Versatile, Dreadstarr the Lone·Eruption·Narplet·Saucer 149) · 고른 가문과 상관없이 쓸 수 있어 → 매 턴 일한다. 대신 앰버를 얹은 채 나와 상대에게 줄 위험을 지는 것이 많다
- 상대의 선택을 내다보고 거는 내기 (행동·생물, Allusions of Grandeur·Watch Your Step·Snaglet·Befuddle) · 가문을 부르고 상대가 다음 턴에 그것을 고르면, 또는 고르지 않으면 → 앰버나 병사를 얻는다. 상대는 어느 쪽이든 손해를 저울질한다
- 이웃의 가문이 다를수록 강함 (행동·생물, Stronger Together·Camaraderie·Reservist Jones·Specialist Guthrak) · 다른 가문 이웃 하나마다 → 뽑기, 포획, 다시 세우기가 늘어난다. 줄을 섞어 세우게 된다
- 이웃과 같은 가문이면 벌 (행동·생물, Technobabble·Groupthink Tank·Bad Chemistry·Grand Melee) · 같은 가문끼리 붙어 선 생물을 → 기절시키거나 때리거나, 반대로 홀로 선 것을 부순다

## 4. 생물이 싸운다

검색어: 전투, 도발, 독, 회피, 격노, 피해 돌리기

- 전투 (공통 규칙, Anger·Relentless Assault·Brothers in Battle) · 생물을 눕혀 상대 생물과 싸우면 → 서로 공격력만큼 피해를 준다. 다른 가문 생물도 이번 턴 싸우게 하는 카드가 많다
- 싸우기 직전에 터짐 (생물, Firespitter·Lord Golgotha·Zorg·Bingle Bangbang) · 공격을 선언하면 피해가 오가기 전에 → 상대 전체, 대상의 양옆에 피해를 주거나 기절시킨다
- 상대는 못 때리고 나만 때림 (열쇳말 Skirmish·Elusive, Snufflegator·Batdrone·Umbra-Fiend) · 습격은 공격할 때 피해를 안 받고, 회피는 턴에 처음 공격받을 때 피해가 없다 → 작은 생물이 오래 산다
- 앞을 막아서는 도발 (열쇳말 Taunt, Champion Anaphiel·Chuff Ape·Lady Loreena) · 도발이 있는 생물의 양옆은 → 먼저 이 생물을 치지 않으면 공격할 수 없다. 두 칸 옆까지 지키는 것도 있다
- 때리면 다치는 가시와 먼저 찌르기 (열쇳말 Hazardous·Assault, Briar Grubbling·Ancient Bear·Armsmaster Molina) · 공격받을 때, 또는 공격할 때 → 싸움 전에 정해진 피해를 준다
- 닿으면 죽는 독 (열쇳말 Poison, Macis Asp·Spyyyder·Doom Sigil) · 피해를 조금이라도 주면 → 그 생물은 죽는다. 모두에게 독을 주는 물건도 있다
- 격노하면 싸워야 함 (열쇳말 enrage, Pestering Blow·Little Rapscal·Gizelhart's Zealot) · 격노한 생물은 쓸 때 반드시 싸워야 해서 → 수확을 막는 데 쓴다
- 싸우지 않고도 이기는 덩치 (생물, Shadow Self·Ether Spider·Shoulder Id·Lollop the Titanic) · 싸울 때 피해를 주지 않는 대신 → 옆의 피해를 대신 받거나, 앰버를 붙잡거나, 줄 피해 대신 훔친다
- 이기면 얻는 것 (생물, Mugwump·Overlord Greking·Stealer of Souls·Krump·Brain Eater) · 이 생물과 싸우다 상대가 죽으면 → 회복하며 자라거나, 그 생물을 내 편으로 만들거나, 앰버나 카드를 얻는다
- 한 마리가 셋과 차례로 싸움 (행동·생물, One Stood Against Many·Into the Fray·Gladiodontus) · 싸운 뒤 다시 일어나 → 서로 다른 적과 거듭 싸운다
- 싸우게 하면 자는 척 (물건, Evasion Sigil) · 싸우기 전에 덱 맨 위를 버려 → 이번 턴의 가문이면 싸움이 무산된다
- 피해를 이웃에게 돌림 (생물, Mindworm·Gabos Longarms·Drecker) · 싸우는 상대가 제 옆 생물을 때리게 하거나 → 다른 생물에게 피해를 주거나 이웃의 피해를 함께 받는다
- 갑옷이 곧 약점 (행동·생물, Red-Hot Armor·Maruck the Marked·Æmbertracker) · 갑옷을 잃은 만큼 피해를 받게 하거나 → 막아 낸 만큼 앰버를 잡는다. 갑옷을 무시하는 피해도 있다

## 5. 줄에서 선 자리가 힘을 정한다

검색어: 위치, 줄, 끝, 가운데, 이웃, 옮기기, 번지는 피해

- 줄의 끝인지 가운데인지 (여러 종류, Staunch Knight·Gub·Haedroth's Wall·Hand of Dis·Radiant Truth) · 생물은 한 줄로 서고 새 생물은 양 끝에 놓는다 → 끝에 있을 때 강한 것, 끝이 아닐 때 강한 것, 끝만 또는 가운데만 노리는 공격이 갈린다
- 정확히 한가운데 서야 켜짐 (생물, The Shadow Council·Eldest Bear·Captain Val Jericho·Saurus Rex) · 양옆 생물 수가 같을 때만 → 앰버 둘 훔치기, 가문 예외 같은 큰 능력이 생긴다. 상대는 한 마리만 치워도 흔든다
- 이웃을 강하게 함 (생물, Bulwark·Bull-wark·Archimedes·Breaker Hill·Lamindra) · 바로 옆의 두 생물에게 → 갑옷, 돌격, 회피, 훔치기, 죽을 때 보관 같은 능력을 준다
- 줄 사이에 끼어듦 (열쇳말 Deploy, Lamindra·The Grey Rider·Ghosthawk·Challe the Safeguard) · 보통은 끝에만 놓지만 → 원하는 자리에 넣어 이웃을 바로 고른다
- 자리를 바꾸거나 밀어냄 (여러 종류, Transposition Sandals·Sanctum Guardian·Quantum Fingertrap·Tyxl Beambuckler·Tactical Officer Moon) · 생물 둘을 맞바꾸거나 끝으로 옮겨 → 도발과 이웃 효과를 흩뜨린다
- 옆으로 번지는 피해 (행동, Lava Ball·Positron Bolt·Mighty Lance) · 하나를 때리면 양옆에도 → 줄어든 피해가 번진다. 튼튼한 이웃을 골라 세우게 된다
- 줄에서 빠지면 그 자리를 물려줌 (생물, Gebuk) · 죽으면 덱 맨 위를 버려 → 생물이면 바로 그 자리에 들어선다
- 옆에 다른 가문이 있으면 못 움직임 (생물, Xanthyx Harvester·Crewman Jörg) · 이웃이 같은 가문인지 아닌지에 따라 → 쓸 수 없거나 비로소 능력이 켜진다
- 줄 전체를 밀어 상대에게 넘어감 (물건, Whirlpool) · 턴이 끝날 때마다 맨 오른쪽 생물이 → 상대 줄의 왼쪽 끝으로 간다. 생물이 두 편을 빙빙 돈다
- 끝에 있는 생물을 강조하는 무리 (생물·행동, Chandler Anouk·Jeen Peary·Prop Dusting·Edge of the World·Flint's Stash) · 줄 끝의 내 생물은 강해지고 상대 끝은 표적이 된다 → 끝자리로 옮기는 카드와 함께 쓴다
- 왼쪽과 오른쪽이 다름 (생물·부착, Panpaca, Anga·Panpaca, Jaga·Phalanx Leader·Hoplite's Dory·Dexus) · 내 왼쪽이나 오른쪽에 선 생물에게만 → 힘을 주거나, 상대가 한쪽 끝에 놓을 때마다 앰버를 잃게 한다
- 두 짝 사이의 거리만큼 (생물, Com. Officer Hings·Com. Officer Gross) · 짝을 덱에서 데려와 줄의 양끝에 두면 → 둘 사이에 낀 생물 수만큼 뽑거나 강해진다
- 줄을 반으로 갈라 한쪽을 부숨 (행동, Tectonic Shift) · 각 줄을 가운데서 나누어 → 고른 절반을 모두 처치한다

## 6. 부수고, 죽을 때 효과가 난다

검색어: 처치, 전멸, 희생, 죽음, 부활, 폭탄, 조건부 파괴

- 전부 부수고 뽑기 벌을 받음 (행동, Gateway to Dis·Coward's End·Save the Pack) · 모든 생물, 또는 다친 것이나 안 다친 것만 처치하고 → 사슬을 받아 몇 턴 동안 손패를 덜 채운다
- 힘의 크기로 골라냄 (행동, Dance of Doom·Three Fates·Standardized Testing·Opal Knight·Onyx Knight·Quintrino Flux) · 정한 수와 같은 힘, 가장 센 셋, 가장 약한 것과 센 것, 홀수나 짝수 힘만 → 처치한다
- 하나씩만 남김 (행동, Champion's Challenge·Savage Clash·Unnatural Selection) · 양쪽에서 가장 센 생물, 또는 고른 셋만 남기고 → 나머지를 모두 처치한다
- 삼분의 일만 부숨 (행동, Tertiate) · 양쪽 생물의 삼분의 일(올림)을 → 처치한다
- 갚으며 부숨 (행동, Hecatomb·Saury About That·Mating Season) · 처치하거나 덱에 섞은 생물의 주인이 → 하나마다 앰버를 얻는다
- 되풀이할 수 있으면 계속 (행동·생물, Bouncing Deathquark·Neutron Shark·Numquid the Fair) · 적 하나와 내 것 하나를 부수기를 원하는 만큼 → 다 할 수 있는 한 반복한다. 덱 위 카드가 특정 가문이 아니면 억지로 되풀이하는 것도 있다
- 상대 덱에서 카드 종류로 부숨 (물건, Crazy Killing Machine) · 서로 덱 맨 위를 버려 그 가문의 생물이나 물건을 하나씩 부수고 → 둘을 못 부수면 자신이 부서진다
- 무리에서 벗어난 것을 부숨 (행동, Good of the Many·Extinction·Custom Virus) · 같은 편에 같은 종족이 없는 생물, 또는 고른 생물과 종족이 같은 생물을 → 모두 처치한다
- 죽음을 다른 곳으로 (물건·부착, Annihilation Ritual·Phoenix Heart·Biomatrix Backup·Bad Penny·Armageddon Cloak) · 죽을 때 버림 더미 대신 → 게임에서 빠지거나, 손이나 보관함으로 가거나, 부착물이 대신 부서진다
- 죽을 때 터짐 (생물·부착, Grenade Snib·Soulkeeper·Duma the Martyr·Dark Minion) · 죽는 순간 → 상대 앰버를 깎거나, 가장 센 적을 데려가거나, 동료를 회복시킨다
- 수확하면 희생 (생물·부착, Bloodshard Imp·Kangaphant·Containment Field) · 모든 생물이, 또는 붙은 생물이 → 수확하거나 쓰이면 죽는다
- 죽지 않고 끝으로 달아남 (생물, Reassembling Automaton·Ley, Earl of Hurl·Necromorph) · 처치될 때 다른 생물이 있거나 끝이 아니면 → 회복하고 누운 채 끝으로 옮긴다. 이웃을 대신 죽이는 것도 있다
- 열이 쌓이면 터지는 폭탄 (물건, The Big One·Doom Device·Kiligog's Trench) · 생물이 나올 때마다 표식이 쌓여 열이 되거나, 판에 카드가 열셋이 되면 → 전부 부순다. 턴마다 힘이 하나씩 커지며 그 힘의 생물만 잡는 구덩이도 있다
- 모든 생물이 지는 표결 (물건, Election) · 생물이 수확할 때마다 찬성이나 반대 표를 던져 → 여섯이 찬 쪽에 따라 생물을 모두, 또는 물건을 모두 부순다
- 시들어 가는 표시를 찍음 (물건, Slapdash Enamel·Wretched Doll) · 행동으로 카드에 부식 표식을 하나씩 올리고 → 다음 내 턴 시작에 표식이 있는 것이 모두 부서진다

## 7. 기절시키고 금지하고 지킨다

검색어: 기절, 금지, 보호막, 능력 지우기, 이름 부르기

- 기절과 무력화 (여러 종류, Tremor·Blinding Light·Smaaash·Æmber Imp·Orb of Invidius) · 기절한 생물은 다음에 쓸 때 → 움직이는 대신 기절만 풀린다. 수확할 때마다 기절하게 하는 카드도 있다
- 이미 기절했으면 처치 (행동, 1-2 Punch·Bigtwig) · 기절시키되 → 이미 기절해 있었으면 죽인다. 기절한 생물만 칠 수 있는 생물도 있다
- 수확이나 싸움을 한 턴 금지 (행동, Foggify·Inky Gloom·Sow Salt·Skippy Timehog·Scrambler Storm·Lifeward) · 상대는 다음 턴에 싸우기, 수확, 카드 쓰기, 행동 카드, 생물 내기 가운데 하나를 → 할 수 없다
- 보호막 한 겹 (열쇳말 ward, Ancient Power·Force Field·Encounter Suit·Hunter or Hunted?) · 보호막이 있는 생물은 다음 피해나 떠나는 일을 한 번 무시하고 → 보호막만 사라진다. 다른 생물로 옮길 수도 있다
- 몇 장 못 쓰게 함 (생물·물건, Ember Imp·Grommid·Quixxle Stone·Tentacus) · 상대는 턴에 두 장까지만 내거나, 생물이 더 많은 쪽은 생물을 못 내거나, 물건을 쓸 때 앰버를 내야 한다 → Grommid는 내가 생물을 못 낸다
- 능력 글을 지움 (행동·생물, Shadow of Dis·Sniffer·Captain Kresage·Purifier of Souls·Blossom Drake) · 정해진 동안 상대 생물의 글이나 열쇳말, 죽을 때 효과가 → 없는 것이 된다
- 이름을 불러 금지 (물건, Etan's Jar) · 카드 이름 하나를 말하면 → 이 물건이 있는 동안 그 카드를 낼 수 없다

## 8. 눕혀 두거나 누워 있는 것을 이용한다

검색어: 눕히기, 준비, 잠, 열세 보너스, 행동 빼앗기

- 눕혀서 막음 (행동·생물, Giltspine Netcaster·Flash Freeze·Storm Surge·Under Pressure·Kiri Giltspine) · 상대 생물이나 물건을 눕히거나 다음 턴에 서지 못하게 해 → 한 턴을 빼앗는다
- 누운 것을 노림 (행동·생물, Sleep with the Fishes·Call of the Void·Llack Gaboon·The Chosen One) · 누운 생물을 처치하거나, 누운 수만큼 세지거나 뽑는다 → 수확이나 싸움을 한 생물이 표적이 된다
- 누워 있을 때만 능력이 남음 (열쇳말 Entrench, Golden K1-TT13·Bypass Burglar·Noxious Ionox·Snapper Dyn) · 이 생물이 누워 있는 동안 → 이웃이 강해지거나, 다음 내 턴 시작에 적을 처치한다. 일으켜 쓰지 않고 눕혀 두는 것이 이득이다
- 저절로 서지 않는 거인 (생물, Frost Giant·Tranquil Reiner·Awakened Titan·Seda the Sleeper) · 힘이 큰 대신 턴이 끝나도 일어나지 않아 → 다른 카드로 세우거나 조건을 채워야 한다
- 내 생물들을 눕혀 함대를 움직임 (물건, SLRS Austeralis·SGS Illuminator·ISS Indominus·Archon's Revenge) · 같은 가문 생물 여럿을 눕히면 → 눕힌 수만큼 덱 위를 내거나 훔치거나 전체를 때린다
- 상대가 더 많으면 압도됨 (열쇳말 overwhelmed, Ashwing Protocol·Agent Buuff·Now and Later·Clawcloak Swipe) · 상대 생물이 더 많은 상태로 보이며 → 뽑기나 되풀이 같은 더 센 쪽 효과가 켜진다. 데이터 글에는 정의가 따로 적혀 있지 않다

## 9. 카드를 다시 쓰고 베끼고 용도를 바꾼다

검색어: 준비, 복제, 변신, 부착, 주인, 조합

- 누웠던 생물을 다시 세움 (생물·부착, Rocket Boots·Into the Fray·Ganger Chieftain·Brain Stem Antenna) · 이번 턴 처음 쓴 뒤나 같은 가문 카드를 낼 때 → 다시 준비되어 한 번 더 쓴다
- 나오자마자 움직임 (물건·행동, Speed Sigil·Soft Landing·Blypyp·Silvertooth) · 보통은 누운 채 놓이지만 → 정해진 카드가 준비된 채 들어온다. 반대로 기절한 채 들어오는 큰 생물도 있다 (Yxilx Dominator·Terrordactyl)
- 준비된 생물 수를 셈 (행동, Psychic Network·Mothership Support·Total Recall) · 아직 쓰지 않은 내 생물 하나마다 → 훔치기, 피해, 앰버를 얻는다. 먼저 이 카드를 쓰고 생물을 쓴다
- 희생해서 아무 때나 (물건, Key to Dis·Gorm of Omm·Mighty Javelin) · Omni가 붙은 능력은 고른 가문과 상관없이 쓸 수 있고 → 스스로 부서지며 큰 효과를 낸다
- 주인이 바뀌는 카드 (부착·생물·행동, Collar of Subordination·Harland Mindlock·Hypnobeam·Sneklifter·Exile·Smiling Ruth) · 상대 생물이나 물건을 → 내가 다룬다. 내 생물을 상대에게 넘기는 카드도 있다
- 써 버리면 상대 것이 되는 상자 (물건, Spangler Box) · 생물 하나를 가두고 상대에게 넘어가며 → 상자가 떠나면 가둔 생물이 모두 돌아온다
- 다른 생물의 능력을 빌림 (생물·행동, Replicator·Favor of Rex·Livia the Elder·Kompsos Haruspex·Sci. Officer Morpheus) · 다른 생물의 수확이나 등장 효과를 내 것처럼 일으키거나 → 내 생물들의 등장 효과가 수확할 때도 나오게 한다
- 물건이 생물로 걸어 나옴 (물건, Auto-Legionary·Animator) · 물건을 줄 끝에 세우면 → 정해진 힘을 가진 생물이 된다
- 생물로도 부착물로도 냄 (생물, CALV-1N·Explo-rover·Securi-Droid·Stealthster) · 낼 때 생물로 놓거나 → 다른 생물에 붙여 그 능력만 준다
- 주인을 찾아가면 터지는 총 (부착, Molina's Blaster·Garcia's Blaster·Walls' Blaster) · 싸우거나 수확할 때 피해 2를 주거나 정해진 인물에게 옮겨 붙고 → 옮겨 붙을 때 그 인물만의 큰 효과가 난다
- 종족끼리 배수가 됨 (생물, Desire·Envy·Greed·Gluttony) · 일곱 죄악처럼 같은 무리가 많을수록 → 값이 싸지고 더 뽑고 더 얻는다. 둘 이상일 때만 켜지는 것도 있다
- 방금 죽은 것이 있으면 (생물·물건, Bonesaw·Foozle·Font of the Eye·The Warchest) · 이번 턴 생물이 죽었으면 → 준비된 채 나오거나 앰버를 얻는다
- 무덤이 가득하면 (생물, The Grim Reaper) · 버림 더미가 충분히 쌓인 상태(haunted)면 → 준비된 채 나온다. 데이터 글에는 기준 수가 풀려 있지 않다
- 다른 카드를 통째로 베낌 (생물, Mimic Gel·Doppelganger·Cyber-Clone) · 나올 때 다른 생물의 복제가 되거나 → 턴마다 이웃 하나의 능력을 얻는다
- 함께 쓰면 켜지는 조종사와 배 (생물, Nautilixian·Green Aeronaut·Purple Aeronaut·Red Aeronaut) · 배는 같은 가문 생물을 먼저 써야 움직이고 → 네 조종사가 각자 배에 힘을 더해 한 턴에 넷을 다 쓰면 싸울 때 적이 모두 부서진다
- 모두의 생물이 이번 턴 새 능력을 얻음 (행동·물건, Song of the Wild·Heavy Subsidies·Collective Calm·Hymn to Duma) · 수확할 때 앰버를 더 얻게 하거나 스스로 부서져 포획하게 하고 → 한 번이라도 싸우면 사라지는 평화도 있다

## 10. 손패와 보관함과 덱을 다룬다

검색어: 보관함, 손패, 뽑기, 사슬, 덱 맨 위, 순서 제한

- 보관함 (열쇳말 Archive, Labwork·Library of the Damned·Archimedes·Jargogle) · 카드를 엎어 따로 쌓아 두었다가 → 가문을 고른 뒤 원하면 한꺼번에 손에 넣는다. 여러 턴에 걸쳐 큰 턴을 모은다
- 적 생물을 내 보관함에 가둠 (행동·생물, Mass Abduction·Sample Collection·Uxlyx the Zookeeper·Collector Worm) · 상대 생물을 보관함에 넣으면 → 내가 꺼낼 때까지 돌아가지 못한다. 꺼내면 주인 손으로 간다
- 상대 보관함을 턺 (생물, Dysania·Fidgit) · 상대가 모아 둔 보관함을 버리게 하고 → 버린 수만큼 앰버를 얻거나, 거기 있던 행동 카드를 내가 쓴다
- 손패를 다시 채우는 양을 조절 (생물·물건, Mother·Succubus·The Howling Pit·Greed) · 턴 끝마다 정해진 수까지 손을 채우는데 → 그 수를 나는 늘리고 상대는 줄인다
- 사슬 (공통 규칙, Binding Irons·Arise!·Library Access) · 강한 카드를 쓰면 사슬이 붙고 → 사슬이 풀릴 때까지 손을 덜 채운다. 힘의 값을 나중에 갚는다
- 손패를 까서 무기로 (행동·물건, Orbital Bombardment·Battle Fleet·Commpod·Mothergun) · 손에 든 같은 가문 카드를 원하는 만큼 공개해 → 수만큼 피해, 뽑기, 준비시키기를 한다. 쓰지는 않으므로 많이 쥐고 있을수록 좋다
- 덱과 버림 더미를 맞바꿈 (행동·물건, Reverse Time·Screaming Cave·Timequake) · 둘을 통째로 바꾸거나 전부 섞거나 → 판의 내 카드를 모두 덱에 넣고 그 수만큼 뽑는다
- 덱 위를 바로 냄 (행동·생물, Wild Wormhole·Bot Bookton·Reckless Experimentation) · 덱 맨 위를 → 가문에 상관없이 낸다
- 나올 때까지 버림 (행동·물건, Sound the Horns·Invasion Portal·Lethologica·Angry Mob) · 원하는 종류가 나올 때까지 덱 위를 버리고 → 그 카드를 손에 넣는다
- 밑에 숨겨 두었다가 냄 (물건·생물, Masterplan·Jargogle) · 손패 하나를 엎어 깔아 두고 → 아무 가문의 턴에나 꺼내 쓰거나, 내 턴에 죽으면 그 카드가 나온다
- 카드에 행동을 접붙임 (열쇳말 Graft, Infomancer·Memolith) · 행동 카드를 생물이나 물건 밑에 앞면으로 끼우면 → 쓸 때마다 그 효과가 되풀이된다
- 같은 이름이 쌓일수록 강함 (행동, Routine Job) · 버림 더미의 같은 카드 수만큼 → 더 훔친다
- 상대 손의 카드를 내가 냄 (행동, Lateral Shift·Mimicry·Remote Access·Poltergeist·Nexus) · 상대 손이나 버림 더미의 카드, 상대 물건을 → 내 것처럼 쓴다
- 정해진 짝을 덱에서 부름 (생물·행동, Help from Future Self·Troop Call·Horseman of Death·Grumpus Tamer·Ortannu the Chained) · 이름이 지정된 짝을 덱이나 버림 더미에서 가져와 → 다시 쓴다. 네 기사처럼 함께 다니는 무리가 있다
- 세 가지를 모두 갖추면 판을 뒤엎음 (행동, Groundbreaking Discovery) · 정해진 생물, 물건, 부착이 모두 내게 있으면 → 판의 모든 카드를 부수고 상대 열쇠 하나를 지운다
- 턴에 카드를 많이 쓸수록 (물건·행동·생물, Ruins of Archonis·Mind Bullets·Talmage Steelheart·Library Access) · 이번 턴에 낸 카드 수만큼 → 피해, 뽑기, 할인이 커지거나 여섯 번째 카드를 낸 사람이 앰버를 받는다
- 아무것도 안 한 턴의 보상 (생물·행동, Rogue Ogre·Sloth·Treasure Map) · 카드를 딱 한 장만 냈거나 생물을 쓰지 않았으면 → 회복하고 앰버를 얻는다. Treasure Map은 먼저 내고 이후 카드를 못 낸다
- 턴의 처음이나 마지막에만 (열쇳말 Alpha·Omega, Eureka!·First Blood·Unlocked Gateway·Archon's Callback) · 첫 행동으로만 낼 수 있거나 → 내고 나면 남은 턴을 더 쓰지 못한다
- 상대가 카드를 다룰 때마다 이득 (생물, The Amasser·The Forsaken·Ty Lourd·Designer Crick) · 상대가 뽑거나 버릴 때마다 → 병사나 앰버, 카드를 얻는다
- 손패가 다섯을 넘는 만큼 잃게 함 (생물, Change Agent·Luis Compère) · 상대 손이 다섯 장보다 많은 만큼 앰버를 잃거나, 두 장 이상 뽑았으면 → 훔친다. 쥐고 있기를 벌한다
- 한 종류에 하나씩만 (생물, Kaupe·Vapor Imp·Victor Flux) · 상대는 턴마다 카드 종류별로 한 장씩만, 또는 정해진 종류를 → 내지 못한다
- 직전에 모은 보관함을 부수거나 봉함 (행동·생물, Titan Sentry·Clipped Wings·Gone Pear Shaped·Memrox the Red) · 보관함을 손에 넣지 못하게 하거나 버리게 하거나 → 내 보관함에 갇힌 상대 카드를 영영 못 나가게 한다

## 11. 버림 더미가 쌓이고 버리는 일이 힘이 된다

검색어: 버림 더미, 귀신 들림, 버리기, 추방, 덱 섞기

- 무덤이 차면 귀신 들림 (열쇳말 haunted, Touchstone·Ghost Town·Spoo-key Charge·Portalmonster) · 버림 더미가 열 장 이상인 상태로 보이며 → 뽑기, 보관, 열쇠 만들기 같은 보너스가 켜진다. 스스로 덱을 버려 채우고, 덱을 다시 섞으면 꺼진다
- 상대가 귀신 들리면 벌 (물건·생물, Dark Heart of the Forest·Mnemoleech·Awful Atoll·Tangimangi) · 상대의 버림 더미를 채워 주면 → 열쇠를 못 만들거나, 더 훔치거나, 생물이 약해진다
- 버리면 효과가 나는 카드 (열쇳말 Scrap, Countryside Crusher·Tangler·Gegrrŏkŭŭ Sapper·Searine) · 손에서 버릴 때 → 작은 효과가 난다. 내기, 싸우기 말고 버리기도 선택지가 된다
- 추방을 창고로 씀 (행동·생물, Poltergeistoids·Junkyard Cemetery·Beast of Dark Legend·Forgotten Guardian) · 게임에서 빠진 카드를 → 다시 내거나 귀신 들림 수에 포함시킨다
- 상대 버림 더미에서 데려옴 (행동·생물, Be Our Geist·Governor Gridelk·Soul Exchange·Shell of a Ghost) · 어느 쪽 버림 더미의 생물이든 → 내 편으로 놓는다
- 덱을 거꾸로 쓰는 시간 (행동·부착, Future is Past·Return to Rubble·Till the Earth·Anachronometer) · 버림 더미와 덱을 맞바꾸거나 섞어 넣어 → 남은 카드와 귀신 상태를 한꺼번에 바꾼다
- 상대 덱 밑이나 위의 가문으로 맞힘 (생물·행동, Shakedown Sullivan·Root Access·Dive Deep·Rumor-sower·Sibyl Waimare) · 덱에서 버린 카드와 같은 가문의 생물을 → 부수거나 기절시키거나 눕힌다. 상대 덱의 구성이 결과를 정한다
- 두 장을 다 맞히면 공짜 열쇠 (행동, Dark Discovery) · 카드 이름 둘을 말하고 상대 덱 밑 두 장을 까서 → 둘 다 맞으면 열쇠를 거저 만든다

## 12. 엎어 놓은 카드가 병사가 된다

검색어: 토큰, 병사, 소환, 희생, 변신

- 덱 맨 위를 엎어 병사로 (공통 규칙, Grunt Work·Space Invaders·Sidekick·Temporal Purge) · 토큰 생물은 카드 한 장을 엎어 놓은 것으로 → 덱마다 정해진 한 종류의 병사가 된다. 어떤 카드였는지는 뒤집힐 때 드러난다. 손의 생물을 엎어 바꿀 수도 있다
- 덱마다 다른 병사 (토큰, Berserker·Blorb·Trader·Æmberling·Strange Shell·Scholar·Fish) · 격노한 채 나와 한 번 싸우고 죽거나, 스스로 부서지며 훔치거나, 앰버처럼 쓰거나, 수확하면 뽑는다 → 병사의 성격이 덱의 방향을 정한다
- 병사를 쓸 곳에 바침 (행동·물건, Token of Appreciation·Blorb Hive·The Long Con·Primordial Vault) · 병사 수만큼 열쇠를 싸게 만들거나, 정해진 수를 채우거나 부숴 → 공짜 열쇠나 거대한 생물을 얻는다
- 죽은 만큼 병사로 되돌아옴 (행동·부착, Martian Revolution·Extrematode Infection·Tya-Arhĭ, Esquire) · 내 생물을 모두 부수어 같은 수의 병사로 바꾸거나 → 감염된 생물이 세 턴 뒤 죽으며 병사 셋을 낳는다
- 병사가 모두 한 인물로 변신 (부착, Mirror Shell) · 붙은 생물이 싸우거나 수확하면 → 이번 턴 모든 병사가 그 생물의 복제가 된다
- 조건이 맞으면 카드가 돌아옴 (행동, Clone Home·Press Gang·Muster·Recruit) · 병사를 하나 만들고, 정해진 조건(생물이 더 많음, 이번 턴 적이 죽음 등)이 맞으면 → 이 카드가 버려지지 않고 보관함으로 간다. 매 턴 되풀이할 수 있다
- 병사를 만들지 앰버를 받을지 (행동·생물, Staff Up·Gezrăhi Blacksmith) · 얻을 앰버를 전부 병사로 바꾸거나 → 턴마다 병사와 카드 중 하나를 고른다

## 13. 상대와 바꾸거나 떠넘긴다

검색어: 교환, 주인 바꾸기, 저주, 거래, 추가 턴

- 서로 바꿈 (행동·물건·생물, Exchange Program·Tourist Trap·Uncommon Currency·Shĭzyokŭ Swopper·Even Swap) · 내 생물이나 물건과 상대 것의 주인을 맞바꾼다 → 싼 것을 주고 비싼 것을 받는다
- 턴마다 주인이 바뀜 (부착·물건, Freelancer·The Æmber Road·Whirlpool·The Promised Blade) · 누구의 턴이냐, 또는 생물이 적은 쪽이 누구냐에 따라 → 다루는 사람이 바뀐다. 내가 쓰고 넘길 때마다 상대도 이득을 본다
- 돈을 주고 데려옴 (부착·행동, Requisition Writ·Rein and Cycle·Fiat Transcoder·Keep the Change) · 상대에게 앰버를 주거나 버리면 → 생물이나 물건을 내 것으로 하거나 준 만큼 뽑는다
- 상대에게 쥐여 주는 저주 (열쇳말 Treachery, Curse of Cowardice·Curse of Disappearances·Curse of Forgery·Elenya the Charming) · 상대 쪽에 놓여 상대가 다루게 되고 → 매 턴 싸우지 않으면 앰버를 잃거나, 생물을 빼앗기거나, 다음 열쇠가 한 번 무산된다
- 비싼 값으로 추가 턴이나 열쇠 지우기 (물건·행동, Tachyon Manifold·Art Project·Ancestral Timekeeper) · 턴을 한 번 더 하거나 상대 열쇠를 지우는 대신 → 상대가 열 장을 뽑는다. 시간 표식 열둘을 모아야 하는 추가 턴도 있다
- 손에서 버릴 수 없는 짐 (물건·행동, Cursed Relic·Training Costs) · 내지도 버리지도 못해 손을 차지하고 → 다른 카드의 효과로만 치울 수 있다. 덱에 좋은 표시를 더해 준 값이다

## 14. 예언을 걸어 상대가 이루게 한다

검색어: 예언, 운명, 함정, 조건, 숨긴 카드

- 상대가 이루어 주는 예언 (예언, Bad Omen·Overreach·Go Forth and Conquer·Forge Ahead With Confidence) · 예언 밑에 손패 한 장을 깔아 두고 상대가 자기 턴에 수확, 싸움, 열쇠 만들기 같은 정해진 일을 하면 → 예언이 이루어져 깔린 카드의 운명이 일어난다
- 운명은 상대에게 나쁜 일 (열쇳말 Fate, Coup de Grâce·Solo·Poised Strike·Oh, You Shouldn't Have!) · 카드 아래쪽에 적힌 운명은 보통 "내 생물을 다치게 하라"처럼 당하는 쪽 기준으로 적혀 있어 → 예언으로 상대가 겪게 만든다. 한 장이 내는 카드이자 덫이 된다
- 뒤집을 수 있는 두 갈래 예언 (예언, Heads, I Win·Tails, You Lose) · 내 턴 끝마다 예언을 뒤집어 → 상대가 같은 가문 옆에 놓을 때와 다른 가문 옆에 놓을 때 가운데 하나를 노린다
- 맞혀야 이루어지는 예언 (예언, Trust Your Feelings·Ask Again Later) · 가문을 부르고 상대가 그것을 고르면, 또는 상대가 부른 가문이 덱 위와 다르면 → 이루어진다
- 운명 덕에 전장에 나오는 카드 (생물·물건, Plancina, Hidden Agent·Fallen Sovereign·Salvatorem) · 직접 낼 수 없거나 약하지만 → 예언으로 이루어지면 상대 쪽이나 내 쪽에 놓인다

## 15. 카드에 찍힌 표시를 늘리고 바꾼다

검색어: 표시, 덤, 강화, 덱 구성

- 카드에 찍힌 덤을 옮겨 심음 (열쇳말 Enhance, Infomorph·Splinter·General Xalvador·Fission Bloom·Chronus) · 이 카드가 든 덱은 다른 카드들에 앰버, 피해, 뽑기, 포획 표시가 더 인쇄되고 → 카드를 낼 때마다 그 표시가 먼저 일어난다. 표시를 한 번 더 일으키거나 다른 것으로 바꾸는 카드가 있다
- 표시 수로 재는 카드 (행동·생물, Mindfire·Wail of the Damned·Ensign El-Samra·Reclaimed by Nature) · 버린 카드의 표시마다 훔치거나, 표시가 없는 생물만 처치하거나 → 카드를 내지 않고 표시만 일으킨다

## 16. 둘이 함께 쓰는 상태가 뒤집힌다

검색어: 물때, 공용 상태, 뒤집기

- 밀물과 썰물 (공용 카드, The Tide·Binary Moray·Bilgewarden·Valoocanth·Tide Warp) · 물때를 올린 쪽은 밀물, 상대는 썰물이 되고 → 밀물일 때 강하거나 썰물일 때 못 움직이는 카드가 갈린다. 사슬 셋을 받으면 언제든 뒤집는다

## 17. 세거나 쌓은 만큼 커지고 자란다

검색어: 표식, 비례, 성장, 진화, 합체, 열세

- 표식이 차면 (물건, Wretched Doll·Vineapple Tree·Mastermindy·Disruption Field) · 표식을 하나씩 쌓아 → 다음에 한꺼번에 처치하거나, 쌓인 만큼 훔치거나, 열쇠 값을 올린다. 상대가 열쇠를 만들면 지워지는 것도 있다
- 같은 무리의 수만큼 (물건, Shard of Knowledge·Shard of Pain·Shard of Hope) · 가문마다 하나씩 있는 조각 물건을 쓰면 → 내가 가진 조각 수만큼 효과가 커진다. 세 가문 덱에 조각이 여럿이면 함께 자란다
- 지고 있을 때 돕는 카드 (행동·생물, Glorious Few·Hold the Line·Red Alert·Harmonia·Lifeweb) · 상대 생물이 더 많은 만큼 → 앰버, 뽑기, 피해를 얻거나, 상대가 지난 턴 많이 냈으면 훔친다
- 열쇠 색에 따라 능력이 다름 (생물, The Red Baron) · 내 붉은 열쇠가 만들어졌으면 훔치기를, 상대의 붉은 열쇠가 만들어졌으면 회피를 → 얻는다. 세 색 가운데 어느 열쇠부터 만들지 고르게 된다
- 옛 인물이 묻혀 있으면 세지는 기념비 (물건, Monument to Ludo·Monument to Shrix) · 버림 더미에 정해진 인물이 있으면 → 효과가 두 배가 된다
- 쌓인 앰버를 나눠 갖는 땅 (물건, Uncharted Lands) · 앰버 여섯이 놓이고 → 정해진 가문의 생물이 수확할 때마다 하나씩 가져간다
- 껍질을 벗으며 자라는 나비 (생물, Chenille·Bombyx·Fifalde) · 애벌레가 고치를, 고치가 나비를 버림 더미에서 데려오고 → 다음 단계는 앞 단계를 처치해야 나온다
- 모으면 특별한 생물이 됨 (물건·생물, Effigy of Melerukh·Thing from the Deep·Tangaika·Legendary Keyraken) · 상대가 수확할 때마다 표식이 쌓여 여섯이 되면 힘 100의 생물이 되거나 → 정해진 카드나 병사 수를 채워야 나오는 거대 생물이 있다
- 두 장을 합쳐야 하는 거대 생물 (생물·행동, It's Coming...·Build Your Champion·Deusillus·Ultra Gravitron) · 위아래 두 장으로 나뉜 생물이라 둘을 모두 손에 모아야 낼 수 있고 → 짝을 찾아 주는 카드가 따로 있다
- 몸과 다리로 나뉜 보스 (생물, Legendary Keyraken·Crushing Tentacle·Shield Tentacle) · 다리는 본체가 있을 때만 남고 죽으면 본체가 피해 3을 받으며 → 다리 수만큼 본체의 열쇠가 싸진다
- 성장 표식을 화폐처럼 (생물·행동, Æmbermancy·Nectarcyte·Sporegorger·Transmutation·Beehemoth) · 생물에 얹은 힘 표식을 → 떼어 앰버, 피해, 포획으로 바꾸거나 다른 생물로 옮긴다

## 18. 게임 내내 걸리는 규칙을 고른다

검색어: 상시 규칙, 우두머리, 시작 조건

- 우두머리마다 다른 상시 규칙 (우두머리, Schemer·Overcharged·Signature Move·Fighting Expertise·Tinkerer) · 게임 내내 적용되는 규칙 하나를 갖고 시작해 → 특정 가문을 고를 때마다 보상을 얻거나, 시작 전에 카드 셋을 보관함에 넣거나, 열쇠 색 하나를 비싸게 하는 대신 만들면 힘을 얻는다
