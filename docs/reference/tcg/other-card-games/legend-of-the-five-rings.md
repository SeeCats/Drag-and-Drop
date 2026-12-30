# Legend of the Five Rings LCG

다른 게임의 사례를 찾아보기 위한 자료다. 이 게임(KCUPDH)의 규칙이 아니다.

**출처**
GitHub 저장소 Alsciende/fiveringsdb-data의 json/Card(2017년에 나온 카드판의 영문 카드 데이터). 2026-12-28에 읽음. 문장은 새로 썼다.

**다루는 범위**
데이터의 카드 1,140장 가운데 글이 없는 12장을 빼고, 문구가 같은 것을 합친 1,123줄을 처음부터 끝까지 읽어 302개 항목으로 정리했다.

**빠진 것**
힘을 조금 올리고 내리기만 하는 카드, 숫자만 다른 카드는 계열마다 한 줄로 줄였다. 저장소가 멈춘 뒤에 나온 확장이 있다면 들어 있지 않다. 규칙서는 읽지 않았다. 위장(Disguised)처럼 카드 글에 풀이가 없는 열쇳말은 널리 알려진 규칙으로 적었다.

**읽는 법**
`이름 (종류, 대표 카드) · 조건 → 효과`. 한글 이름은 이 자료에서 붙인 것이다. 같은 이름으로 다른 인물 카드가 두 가지인 경우(Doji Hotaru, Kakita Yoshi 등)가 있어, 항목의 설명에 맞는 쪽을 보면 된다.

**기본 규칙**
규칙서를 읽지 않아, 카드 글로 확인되는 것에 널리 알려진 진행을 짧게 덧붙였다. 두 사람이 각자 엎어 둔 영지 다섯(하나는 본성)을 지킨다. 덱은 둘이다. 인물과 시설이 든 덱에서 영지 위에 카드가 깔려 거기서 인물을 사고, 다른 덱에서는 이벤트와 부착물을 손에 뽑는다. 한 라운드는 인물 사기, 숫자를 몰래 골라 카드 뽑기, 쟁탈, 운명점 떼기, 다시 세우기 순서다. 쟁탈은 한 사람이 무력 한 번 정치 한 번까지 걸고, 걸 때마다 다섯 원소 고리 가운데 남은 하나를 고른다. 이기면 고리의 효과를 푼다(공기는 명예, 땅은 카드, 불은 명예나 불명예 표식, 물은 눕히거나 세우기, 공허는 운명점 떼기). 방어력만큼 차이를 내면 영지가 부서진다. 상대의 본성을 부수거나, 명예가 25가 되거나, 상대 명예가 0이 되면 이긴다.

**용어**
- 쟁탈(conflict): 고리와 영지를 걸고 하는 싸움. 무력과 정치 두 종류가 있고 그 종류의 힘만 센다. 참가자는 끝나면 눕는다.
- 운명점(fate): 카드를 사는 돈. 인물을 살 때 더 얹어 두면 라운드마다 하나씩 떼며, 없을 때 떠난다.
- 명예(honor): 플레이어의 점수. 명예 표식과 불명예 표식은 인물에게 붙는 것으로, 그 인물의 영예(glory)만큼 힘을 올리거나 내린다.
- 총애(Imperial Favor): 영예의 합을 겨뤄 이긴 한 사람만 갖는 표시. 한 종류 쟁탈에서 힘을 조금 더해 준다.
- 숫자판(honor dial): 1에서 5까지 몰래 고르는 판. 뽑을 장수와 결투에 쓴다.
- 본성(stronghold): 게임 내내 놓인 시작 카드이자 마지막 영지. 시설(holding): 인물 대신 영지에 놓이는 건물.
- 집: 쟁탈에 참가하지 않은 인물이 있는 자리.

---

## 1. 다섯 원소 고리를 걸고 다툰다

검색어: 고리, 원소, 쟁탈, 가져오기, 돌려놓기, 고리 효과

- 챔피언의 덤 고리 (인물, Akodo Toturi·Doji Hotaru) · 이 인물이 참가한 정해진 종류의 쟁탈에서 고리를 가져오면 → 그 고리의 효과를 한 번 더 푼다.
- 지키고도 고리 효과를 얻음 (인물·영지·시설, Staunch Hida·Defend the Wall·Seventh Tower·Kansen Haunt) · 원래 공격자만 고리 효과를 푸는데, 막는 쪽으로 이기면 → 공격자처럼 그 고리의 효과를 푼다. 막는 턴도 이득을 노리는 턴이 된다.
- 상대의 고리를 가로챔 (이벤트, Display of Power) · 막지 않아 진 쟁탈이 끝날 때 → 상대의 고리 효과를 취소하고, 내가 이긴 공격자인 것처럼 풀고 고리까지 가져온다. 일부러 막지 않게 된다.
- 아무도 안 가져간 고리를 푼다 (인물, Shiba Tsukune) · 쟁탈 단계가 끝날 때 → 남아 있는 고리 가운데 둘까지 효과를 푼다. 어떤 원소를 남겨 둘지 조절하게 된다.
- 고리 바꿔치기 (영지·인물·이벤트, Elemental Fury·Kuroi Mori·Shinjo Kyōra) · 쟁탈 중에 → 걸린 고리를 남아 있는 다른 고리와 바꾼다. 무력·정치 종류는 그대로다. 영지에 붙어 있으면 공격자가 노린 원소가 공개되는 순간 빗나간다.
- 가져온 고리를 나중에 교체 (이벤트·인물, Know the World·Asako Togama) · 내가 이미 가진 고리를 → 남아 있는 고리와 바꾸고 그 위에 쌓인 운명점을 갖는다.
- 원소를 덧붙임 (인물·부착·이벤트, Seeker of Knowledge·Unveiled Destiny·Study the Natural World) · 이 인물이 공격하는 동안 걸린 고리가 → 원소를 하나 더 갖는다. 이기면 어느 원소의 효과를 풀지 고르고, 일부는 영지의 원소까지 모두 푼다.
- 갖고 있는 원소를 전부 푼다 (인물, Isawa Kaede) · 공격으로 이기면 원소 하나를 고르는 대신 → 그 고리가 가진 원소의 효과를 모두 푼다. 이 인물 자신은 상대의 고리 효과를 받지 않는다.
- 모은 고리를 한꺼번에 다시 (부착, Self-Understanding) · 붙은 인물이 쟁탈에서 이길 때마다 → 이번 라운드에 내가 가져온 모든 고리의 효과를 푼다. 라운드 뒤쪽의 승리가 점점 값지다.
- 고리에 붙이는 카드 (부착, Greater Understanding) · 인물이 아니라 고리에 붙여 둔다. 그 고리에 운명점이 놓이면 → 그 고리의 효과를 푼다. 고르지 않은 고리에 점수가 쌓이는 기본 규칙이 효과의 방아쇠가 된다.
- 나를 바쳐 고리를 푼다 (인물, Guardian Kami·Kami Unleashed) · 막는 중(또는 공격 중)에 이 인물을 희생하면 → 결과와 상관없이 이긴 공격자처럼 걸린 고리의 효과를 푼다.
- 다른 원소로 바꿔 풂 (이벤트, All and Nothing) · 공허 고리의 효과를 풀 차례에 → 대신 다른 고리의 효과를 풀고 카드를 뽑는다.
- 고리 효과를 다른 이득과 교환 (이벤트·부착, Leniency·Restored Heirloom) · 고리 효과를 풀 차례에 그 효과를 포기하면 → 대신 영지에 있는 값싼 인물을 바로 내놓거나 이 무기를 버림 더미에서 붙인다.
- 한 원소를 금지 (이벤트, Way of the Phoenix) · 고리 하나를 고르면 → 이번 단계 동안 상대는 그 원소로 쟁탈을 걸 수 없다.
- 고리를 게임 밖으로 치움 (이벤트, Sudden Tempest) · 남아 있는 고리 하나를 → 이번 라운드가 끝날 때까지 없는 것으로 만든다. 위에 쌓인 운명점은 그대로 남는다.
- 고리 효과를 모두 무효로 (영지·이벤트, Pilgrimage·Mountaintop Vigil) · 이 영지에서 벌어진(또는 이번) 쟁탈은 → 고리 효과가 전부 취소된다. 영지 쪽은 부서지면 평소대로 풀린다.
- 이겨도 고리를 못 가져감 (영지, Henshin Mysteries) · 이 영지에서 이긴 쪽은 → 고리를 갖지 못하고 가운데로 돌려놓는다. 영지를 부쉈을 때만 갖는다.
- 고리를 돌려놓아 값을 치름 (이벤트·인물·시설, Deduction·Perceptive Kitsuki·Overlooked Community·Ancestral Shrine) · 가져온 고리를 가운데로 돌려놓으면 → 인물 눕히기, 상대 손 보기, 표식 치우기, 명예 얻기 가운데 카드에 적힌 것을 얻는다. 돌려놓은 원소는 다시 걸 수 있게 된다.
- 돌려놓은 수만큼 장비 찾기 (인물, Agasha Shunsen) · 가져온 고리를 여러 개 돌려놓으면 → 그 수 이하의 비용인 부착 카드를 덱에서 찾아 바로 붙인다.
- 상대가 가진 고리를 내게 (인물, Roving Michibiku) · 쟁탈에서 이기면 → 막은 상대가 모아 둔 고리 하나를 가져온다.
- 상대 고리를 되돌림 (이벤트, Winds of Change·Severed from the Stream) · 누군가 가진 고리를 → 가운데로 돌려놓는다. 하나는 영예 합계를 겨뤄 진 사람의 고리를 몽땅 돌려놓는다.
- 고리를 계속 보유 (이벤트, Wholeness of the World) · 라운드가 끝나 고리를 돌려놓을 때 → 하나를 돌려놓지 않고 계속 갖는다. 그 원소는 다음 라운드에 아무도 걸 수 없다.
- 가진 척하기 (시설, Secluded Shrine) · 쟁탈 단계 시작에 고리 하나를 고르면 → 이번 단계 동안 그것을 가진 것으로 친다. 고리를 조건으로 삼는 카드들을 싸우기 전부터 켠다.
- 가져간 고리로 강해짐 (인물, Third Tower Guard·Court Novice·Henshin Disciple·Reader of Omens) · 정해진 두 원소 가운데 하나를 내가 가졌으면 → 힘이 오르거나 열쇳말을 얻는다. 싸우는 순서를 정하는 이유가 된다.
- 고리 개수를 센다 (인물·영지, Ishiken Initiate·Beastmaster Matriarch·Kitsu Warrior·Teachings of the Elements) · 누구든(또는 상대가) 가져간 고리마다 → 힘이나 방어력이 오른다. 라운드 후반에 강하다.
- 남아 있는 고리로 강해짐 (부착·인물, Born in War·Volcanic Troll) · 아직 아무도 안 가져간 고리마다(또는 불 고리가 남아 있는 동안) → 힘이 오른다. 라운드 초반에 강하다.
- 원소를 들고 있으면 켜지는 능력 (인물·부착, Solemn Scholar·Prodigy of the Waves·Stride the Waves·Isawa Eju) · 정해진 원소의 고리를 가진 동안에만 → 공격자 눕히기, 자기 세우기, 드나들기, 영지 갈기 같은 능력을 쓴다.
- 원소를 예고함 (인물·이벤트, Ethereal Dreamer·Master Of Gisei Toshi) · 쟁탈 단계 시작에 고리 하나를 고르면 → 그 고리를 두고 싸울 때만 이 인물이 강해지거나, 주문이 아닌 이벤트가 금지된다. 상대는 그 원소를 피하거나 먼저 걸어 없앤다.
- 상대가 원소를 걸 때 받아침 (이벤트, Mantra of Fire·Mantra of Water·Mantra of Earth·Mantra of Air·Mantra of Void) · 상대가 정해진 원소로 쟁탈을 걸면 → 내 수도승을 돕고(운명점·세우기·대상 금지·명예·부착 할인) 카드를 뽑는다. 상대의 원소 선택이 내 카드를 켠다.
- 막는 쪽이 원소를 정함 (인물, Togashi Tadakatsu) · 상대가 나를 공격할 때 → 어느 고리를 걸지 내가 고른다. 상대는 종류와 공격자와 영지만, 원소를 안 뒤에 정한다.
- 고리 효과 넓히기 (인물, Isawa Tsuke·Asako Azunami) · 불 고리로 한 인물에게 명예나 불명예를 주면 → 같은 편의 같은 비용 인물 모두가 같은 것을 받는다. 다른 카드는 물 고리로 하나를 눕히고 하나를 세우는 일을 조건 없이 다 하게 한다.
- 공개된 영지의 원소로 덤 (인물, Ganzu Warrior·Garanto Guardian) · 참가한 쟁탈에서 영지가 공개되거나 막아서 이기면 → 걸린 고리와 별개로 그 영지의 원소에 맞는 고리 효과를 푼다.
- 이름을 부르고 고리를 챙김 (본성, Shiro Kitsuki) · 쟁탈이 시작되면 카드 이름을 하나 말한다 → 상대가 그 카드를 낼 때마다 남은 고리를 하나씩 가져오고 위의 운명점도 갖는다.
- 결투나 수련으로 고리 효과 (이벤트·인물, Taryū-Jiai·Togashi Mitsu) · 술사끼리 영예로 겨뤄 이기거나, 한 쟁탈에서 카드를 다섯 장 냈으면 → 원하는 고리의 효과를 바로 푼다.

## 2. 엎어 둔 영지를 열고 부순다

검색어: 영지, 공개, 함정, 방어력, 본성, 전장, 정찰

- 공개되는 순간의 함정 (영지, Night Raid·Flooded Waste·Rally to the Cause·Brushfires·Midnight Revels·Guardians of the Seikitsu) · 엎어 둔 영지가 공격받아 뒤집히면 → 공격자 눕히기, 공격자 수만큼 손 버리게 하기, 쟁탈 종류 뒤집기, 운명점 떼기 같은 일이 한 번 터진다. 공격자는 첫 공격을 값싼 인물로 떠보게 된다.
- 공개되면 이득 (영지, Tears of Amaterasu·Secret Cache·Illustrious Forge·Temple of the Dragons·Scene of the Crime) · 영지가 공개되거나 공격받으면 → 공격자 수만큼 운명점, 카드 찾기, 장비 붙이기, 고리 효과, 상대 손 보기를 얻는다.
- 부서질 때 보복 (영지, The Art of Peace·The Art of War·Restoration of Balance·Feast or Famine·Before the Throne·Upholding Authority) · 영지가 부서지는 순간 → 공격자 전원 불명예, 카드 뽑기, 상대 손을 네 장으로 줄이기, 운명점이나 명예 빼앗기가 일어난다. 부술지 말지를 다시 재게 한다.
- 그 자리에서 쓰는 능력 (영지, Fertile Fields·Manicured Garden·Shameful Display·Meditations on the Tao·Vassal Fields) · 이 영지에서 쟁탈이 벌어지는 동안 → 막는 쪽이 카드, 운명점, 표식 주기 같은 능력을 라운드마다 쓴다.
- 한 종류에만 단단함 (영지, Ancestral Lands·Entrenched Position·Inventive Buttressing) · 정치(또는 무력) 쟁탈 동안만 → 방어력이 크게 오른다.
- 크기가 변하는 방어력 (영지, Web of Lies·The Roar of the Lioness·Fortified Assembly) · 방어력이 고정된 숫자가 아니라 → 내 입찰 숫자의 두 배, 내 명예의 절반, 공격받을 때마다 쌓이는 표식으로 정해진다.
- 한 번 버티는 영지 (영지, Public Forum) · 처음 부서질 때 → 부서지는 대신 표식을 하나 얻고 남는다. 두 번 뚫어야 한다.
- 처음부터 드러난 영지 (영지, City of the Rich Frog·Toshi Ranbo·Tsuma·Wind's Path·Shinsei's Last Hope) · 공개된 채 시작하고 뒤집히지 않는 대신 → 카드 세 장 채우기, 운명점 하나 덤, 명예롭게 등장, 쟁탈 중 배치, 비용 깎고 불명예로 등장 같은 상시 이득을 준다. 놀래키는 힘을 버리고 자리를 산다.
- 공개 상태인 영지를 센다 (이벤트·인물, Iuchi Daiyu·Speak to the Heart·Shiro Shinjo·The Western Wind·Captivating Story·Veteran of Toshi Ranbo·Kakita Yoshi) · 상대의(또는 나의) 드러난 영지마다 → 힘, 운명점, 불러올 인물 수, 불명예 줄 인원이 커진다.
- 엎어진 영지를 센다 (이벤트·인물·부착, Mirumoto's Fury·In Search of Self·Shrewd Investigator·Asceticism) · 아직 안 드러난 내 영지가 많을수록 → 더 센 공격자를 눕히고 더 많은 손을 엿보며 대상이 되지 않는다. 상대가 정찰할수록 약해진다.
- 영지 다시 엎기 (인물·영지·시설, Kitsuki Yaruma·Untamed Steppe·Hidden Mountain Pass·Traveling Philosopher·Saadiyah al-Mozedu) · 드러났지만 안 부서진 영지를 → 다시 엎는다. 공개될 때의 함정을 되살리고 엎어진 수도 늘린다.
- 영지 엿보기와 열기 (인물·부착·영지, Iuchi Wayfinder·Iuchi Farseer·Hunting Falcon·Border Fortress·Reconnaissance) · 공격하기 전에 상대의 엎어진 영지를 → 보거나 뒤집는다. 함정을 미리 터뜨리거나 피해 갈 수 있다.
- 서로 하나씩 열기 (인물, Doji Diplomat·Aranat) · 놓으면 양쪽이 상대 영지 하나씩을 연다. 다른 카드는 상대에게 스스로 열 기회를 주고 → 그래도 엎어 둔 영지 수만큼 운명점을 얻는다.
- 쟁탈 장소를 옮김 (이벤트·부착·영지·인물, Chasing the Sun·Talisman of the Sun·Shrug Off Despair·Golden Plains·Matsu Agetoki) · 이미 시작된 쟁탈을 → 다른 영지로 옮기고 거기를 연다. 공격자는 약한 곳으로, 수비자는 단단한 곳으로 끌고 간다.
- 몰래 자리 바꾸기 (이벤트, Know the Terrain) · 엎어진 영지에 공격이 선언된 뒤 열리기 전에 → 다른 엎어진 영지와 바꿔 놓는다.
- 두 곳을 동시에 공격 (이벤트, A War on Two Fronts) · 내가 더 명예로우면 무력 쟁탈을 건 뒤 → 다른 영지 하나도 같은 쟁탈의 표적으로 삼는다.
- 영지 능력 끄기 (인물·이벤트·부착, Cautious Scout·Shinjo Ambusher·Highlight the Flaws·Pathfinder's Blade·Desolation) · 혼자 공격하거나 값을 치르면 → 그 영지의 글이 없는 것처럼 되거나 능력 하나가 취소된다.
- 영지에 불명예를 붙임 (이벤트·인물, Return From Shadows·Overrun·Meticulous Scout) · 조건을 채우면 인물에게 쓰던 불명예 표식을 영지에 놓는다 → 그 영지는 글이 지워진다. 표식을 치우는 카드로 되돌릴 수 있다.
- 남의 영지 능력을 쓴다 (인물·시설, Countryside Trader·Contested Countryside·Cunning Negotiator) · 공격하는 동안 → 상대 영지의 능력을 내 것처럼 발동한다. 막으려고 고른 영지가 공격자를 돕는다.
- 멀리 있는 내 영지 능력 빌리기 (인물, Keeper of Secret Names) · 쟁탈 중에 → 공격받지 않은 영지의 능력도 거기서 싸우는 것처럼 푼다.
- 영지에 붙이는 전장 (부착, Total Warfare·Makeshift War Camp·Prepared Ambush·Field of Ruin·Under Amaterasu's Gaze) · 영지 하나에 전장 카드를 하나만 붙인다 → 진 쪽이 참가자를 희생하거나, 내 편 힘이 오르거나, 내 인물을 싸움 중에 내놓을 수 있다. 다음 싸움의 장소를 정해 버린다.
- 전장이 있으면 (인물·이벤트·시설, Akodo Reserve Company·Master Tactician·Logistics·Forward Garrison·Chronicler of Conquests) · 어디든 전장이 놓여 있는 동안 → 인물 교대, 덱 맨 위 카드 내기, 운명점 보호 같은 덤이 켜진다.
- 방어력 깎기 (이벤트·인물·부착, Siege Warfare·Ride Them Down·Jewel of the Khamasin·Open Field Skirmisher·Command By Name) · 시설, 총애, 명예, 운명점 같은 값을 내면 → 공격 중인 영지의 방어력이 줄거나 1이나 0이 된다. 영지는 방어력만큼 차이를 벌려 이겨야 부서지므로 작은 차이로도 뚫린다.
- 버린 카드 값만큼 뚫기 (이벤트, Root Out Heresy) · 정치 쟁탈 중 상대 손에서 아무 카드나 버리게 하고 → 그 카드의 비용만큼 방어력을 깎는다.
- 원소가 맞으면 두 배 (이벤트, Specialized Defenses) · 공격받는 영지의 원소가 걸린 고리나 내가 가진 고리와 같으면 → 방어력이 두 배가 된다.
- 바로 부순다 (인물·이벤트, Matsu Tsuko·Togashi Ichi·Raze to the Ground) · 더 명예롭거나, 이번 쟁탈에 카드가 열 장 넘게 나왔거나, 내 영지 하나를 스스로 부수면 → 방어력과 상관없이 공격한 영지를 부순다. 본성에는 못 쓴다.
- 내 영지를 부숴 군대를 먹임 (이벤트, Feeding an Army) · 드러난 내 영지 하나를 부수면 → 값싼 내 인물 모두가 운명점을 하나씩 얻는다.
- 부서진 영지 되살리기 (이벤트, Ethereal Alignment) · 쟁탈 단계 끝에 내가 가진 고리와 원소가 같은 부서진 영지를 → 원래대로 돌린다.
- 본성을 일찍 공격 (이벤트, Scouted Terrain) · 상대의 영지 넷 이상이 드러나 있으면 → 영지 셋을 먼저 부수는 규칙을 건너뛰고 본성을 칠 수 있다. 부수지 않고 열기만 해도 이길 길이 난다.
- 두 번째 공격을 이어 붙임 (이벤트·인물, Breakthrough·Ivory Kingdoms Unicorn) · 첫 쟁탈로 영지를 부쉈으면 → 상대 차례를 건너뛰고 곧바로 다음 쟁탈을 건다.
- 공격 못 하는 영지 (시설·인물·부착, Hito District·Chisei District·Agasha Taiko·Treasured Gift) · 이 시설이 놓인 영지는 → 정치(또는 무력) 쟁탈로 공격할 수 없다. 인물을 놓을 때 영지 하나를 한 라운드 잠그거나, 상대 인물에게 선물을 붙여 나를 못 치게 하는 카드도 있다.
- 공격에 통행료 (영지·인물·부착, Foothills Keep·Asahina Peacekeeper·Unhallow) · 다른 영지를 치거나 공격자를 세우거나 막는 사람을 세우려면 → 운명점, 손의 카드, 명예를 따로 내야 한다.
- 이 영지에서 힘 세는 법이 바뀜 (영지, Massing at Twilight·Sanpuku Seidō·Unbridled Ambition·Festival of the Departed) · 이 영지에서 싸우는 동안 → 무력과 정치를 더해서 세거나, 힘 대신 영예로 세거나, 불명예 인물을 안 세거나, 이벤트로 힘을 못 올린다.
- 이 영지에서 못 하는 일 (영지, Blood of Onnotangu·Kuni Wastelands·Effective Deception·By Onnotangu's Light) · 이 영지에서 싸우는 동안 → 손에 든 운명점을 못 쓰거나, 상대 인물 능력이 멈추거나, 능력 하나가 취소되거나, 모든 인물이 운명점 없는 것으로 친다.
- 공격자를 하나 제물로 (영지, Endless Plains) · 공격이 선언되면 이 영지를 스스로 부수고 → 상대가 고른 공격자 하나를 버리게 한다. 상대가 비싼 인물 하나만 보냈다면 그것이 죽는다.

## 3. 쟁탈을 걸고 종류와 횟수를 바꾼다

검색어: 무력, 정치, 공격, 수비, 차례, 추가 쟁탈, 머릿수

- 종류 뒤집기 (이벤트·부착·인물·영지, Captive Audience·Shukujo·Ikoma Ujiaki·Khan's Ordu) · 정치 쟁탈 중에 → 무력 쟁탈로 바꾼다(반대도 있다). 막으러 나온 말재주꾼의 힘이 0이 되기도 한다.
- 모두 무력으로 (본성·영지, Castle of the Forgotten·Khan's Ordu) · 켜지고 나면 이번 라운드(또는 단계)의 모든 쟁탈이 → 원래 종류 대신 무력이 된다.
- 쟁탈 한 번 더 (본성·이벤트·부착·인물, Hisu Mori Toride·Courteous Scheming·Suffer the Consequences·Shori·Hida O-Ushi) · 원래 라운드에 무력 한 번, 정치 한 번인데, 크게 이기고 부하를 바치거나 결투나 수비에 이기면 → 한 번 더 걸 수 있다.
- 서로 한 번씩만 (이벤트, Waning Hostilities) · 쟁탈 단계 시작에 내면 → 이번에는 두 사람 모두 쟁탈을 한 번만 건다.
- 쟁탈을 넘긴 사람에게 벌 (인물·이벤트, Intimidating Hida·Hida Amoro·Kuni Purifier·Fruitful Respite·Pacifist Philosopher) · 누가 쟁탈을 걸지 않고 넘기면 → 명예, 인물, 손의 카드를 잃거나 내가 운명점을 얻는다. 약한 공격이라도 걸게 만든다.
- 넘기는 것이 이득 (인물·이벤트·시설, Asako Lawmaster·Our Foe Does Not Wait·Endless Archives) · 내가 쟁탈을 넘기면 → 명예, 덱에서 원하는 카드 채우기, 손 갈아 끼우기를 얻는다. 마지막 것은 쓸수록 커지고 상대도 쓸 수 있다.
- 몇 번째 쟁탈인지 본다 (인물·이벤트, Moto Youth·White Horde Vanguard·Curry Favor·Meddling Mediator·Shiba Pureheart) · 첫 쟁탈에서만 강해지거나, 두 번째 쟁탈 뒤에 다시 서거나, 상대가 나를 두 번째로 칠 때 → 이득을 준다.
- 상대가 막는 사람을 먼저 정함 (본성, Seven Stings Keep) · 쟁탈을 걸기 전에 공격 인원수만 말하면 → 상대가 수비자를 먼저 고르고, 나는 그것을 본 뒤에 공격자와 고리와 종류와 영지를 정한다.
- 정해진 사람만 힘을 센다 (인물, Enigmatic Magistrate·Humble Magistrate·Swift Magistrate·Silver-Tongued Magistrate·Haughty Magistrate·Implacable Magistrate·Cunning Magistrate) · 이 인물이 공격하는 동안 → 비용이 짝수인, 비싼, 운명점이 있는, 운명점이 없는, 영예가 낮은, 명예롭지 않은, 불명예인 인물 가운데 하나가 힘을 보태지 못한다. 같은 틀에서 조건만 바꾼 계열이다.
- 운명점 없는 사람은 못 센다 (이벤트, Superior Authority) · 쟁탈 중에 내면 → 운명점이 없는 인물은 양쪽 모두 힘을 보태지 못한다.
- 집에서 거든다 (인물, Kaito Kosori·Iuchi Soulweaver) · 참가하지 않고 집에 서 있어도 → 정해진 쟁탈에서 내 편에 힘을 보탠다. 다른 공격과 수비에 따로 쓸 수 있다.
- 영지에 있는 인물이 거든다 (인물, Hiruma Yoshino) · 무력 쟁탈 중에 → 공격받는 영지에 아직 안 산 인물의 힘이 내 편에 더해진다.
- 막지 않은 쟁탈 (인물·이벤트, Shadowlands Hunter·Third Whisker Sneak·Ikebana Artisan) · 수비 없이 지면 명예를 하나 잃는 기본 규칙에 기대어, 이 인물의 공격 승리는 늘 막지 않은 것으로 치거나 → 막지 않았을 때 카드를 찾는다. 명예 대신 운명점을 내는 방어 쪽 카드도 있다.
- 크게 이기면 (이벤트, Fallen in Battle·The Path of Man·Gift of Amaterasu·Guardians of Rokugan) · 힘 차이 다섯 이상으로 이기면 → 인물 하나를 버리게 하거나 운명점이나 명예를 얻는다. 이긴 차이만큼 덱을 뒤져 인물을 부르는 것도 있다.
- 머릿수로 이기기 (이벤트·인물, Strength in Numbers·Press of Battle·Flank the Enemy·Minami Kaze Regulars·Shinjo Shono) · 참가자가 상대보다 많으면(또는 공격자 수 이하의 영예면) → 상대 하나를 눕히거나 보내고 이득을 얻는다. 값싼 인물을 여럿 보내게 된다.
- 혼자 싸우면 (이벤트·부착·인물, A Legion of One·Indomitable Will·Solitary Strength·Paragon of Grace·Solitary Hero·Brash Samurai) · 내 편 참가자가 한 명뿐이면 → 힘이 오르고, 이겨도 눕지 않고, 명예를 얻는다. 동료가 들어오면 사라지는 카드도 있다.
- 혼자 온 사람을 노림 (이벤트·인물, Admit Defeat·Issue a Challenge·Mirumoto Prodigy) · 상대가 혼자 막고 있으면 눕힌다. 반대로 내가 혼자 공격하면 → 상대는 한 명만 막으러 나올 수 있다.
- 둘이 넘긴 것으로 치고 끝 (이벤트, Moment of Perfect Beauty) · 명예로운 참가자가 더 많으면 → 상대가 한 번 더 행동한 뒤 쟁탈을 곧바로 셈한다. 상대는 남은 수 가운데 하나만 쓸 수 있다.
- 행동을 몰아서 (부착·인물, Current of the Beryt·Austere Exemplar·Hawk Tattoo) · 번갈아 하나씩 행동하는 규칙을 깨고 → 연달아 두 번이나 세 번 행동한다. 대답할 틈이 사라진다.
- 첫 행동은 공격자 (인물, Child of the Plains) · 이 인물이 치는 영지가 열리면 → 막는 쪽 대신 공격자가 먼저 행동한다.
- 비긴 것으로 만듦 (인물, Kakita Toshimoko) · 질 것 같으면 상대가 고른 인물과 결투한다. 이기면 → 양쪽 힘을 0으로 세어 승자도 고리 주인도 없이 끝난다.

## 4. 싸움터에 들어가고 나온다

검색어: 참가, 집으로, 끌어들이기, 몰래, 수비 금지

- 싸움터로 뛰어듦 (인물·부착·본성·시설, Shinjo Outrider·Favored Mount·Golden Plains Outpost·Ide Messenger·Reserve Tents) · 쟁탈이 시작된 뒤에 → 집에 있던 인물을 참가시킨다. 상대는 보이는 힘만으로 막을 수 없다.
- 집으로 돌려보냄 (이벤트·인물, Outwit·Rout·Master of the Spear·Radiant Orator·Yasuki Hikaru) · 내 참가자가 정해진 힘에서 더 세면 → 상대 참가자를 집으로 보낸다. 눕지 않고 서 있으므로 다음 싸움에는 쓸 수 있다.
- 들락날락 (인물·이벤트, Moto Juro·Dispatch·Ride On·Shosuro Takao) · 같은 인물을 → 싸움에 넣거나 뺄 수 있다. 빠지면 싸움 끝에 눕는 값을 피한다.
- 스스로 빠져나옴 (인물·이벤트, Doji Representative·Smoke and Mirrors·Retreat·Visiting Advisor) · 공격하다가 내 인물을 집으로 돌린다 → 상대의 수비를 끌어낸 뒤 눕지 않고 물러난다.
- 상대를 억지로 끌어들임 (인물, Doji Challenger·Kitsu Motso·Moto Ariq·Yogo Hiroue·Shinjo Haruko) · 집에 있던 상대 인물을 → 이 싸움으로 끌고 온다. 다음 공격에 쓰려던 인물이 여기서 눕는다. 이기면 불명예까지 주는 것도 있다.
- 자리 맞바꾸기 (인물·이벤트, Master of the Swift Waves·False Loyalties) · 참가 중인 인물과 집에 있는 인물을 → 서로 바꾼다. 내 편끼리 바꾸거나 상대 편을 바꿔 놓는다.
- 모두 뺐다가 다시 넣기 (이벤트, Warriors of the Wind) · 내 기병 참가자를 전부 집으로 보낸 뒤 → 원하는 기병만 골라 다시 들여보낸다.
- 양쪽에서 하나씩 (이벤트·인물, Harmonize·Ide Tadaji) · 비용을 견줘 고른 내 인물과 상대 인물을 → 함께 집으로 보내거나 함께 끌어들인다.
- 상대가 고르게 하는 미끼 (인물, Alluring Patron) · 집에 있는 상대 인물을 두고 상대가 → 싸움터로 오거나 불명예를 받거나 가운데서 고른다.
- 움직이면 방아쇠 (인물·부착·시설, Ide Trader·Spyglass·Hida Tsuru·Outskirts Sentry·Moto Stables·Twilight Rider) · 인물이 싸움터로 들어오면 → 카드, 운명점, 힘, 명예, 세우기를 얻는다. 처음부터 참가하는 대신 일부러 나중에 넣게 된다.
- 못 들어오게 막음 (부착·인물, Grasp of Earth·Kaito Nobukai) · 켜면 이번 쟁탈 끝까지 → 상대 인물이 더 들어올 수 없다. 하나는 참가자 전원을 눕히며 자신을 바친다.
- 못 움직이고 못 눕게 함 (인물·이벤트, Borderlands Defender·The Strength of the Mountain·Never Yield·Iron Foundations Stance) · 막는 동안(또는 이번 쟁탈 동안) → 상대 카드로 눕히거나 집으로 보낼 수 없다.
- 공격만, 수비만 (인물, Aggressive Moto·Hiruma Yōjimbō·Shiba Peacemaker·Palace Guard·Tainted Hero) · 값에 견줘 힘이 센 대신 → 수비자로(또는 공격자로) 나설 수 없다. 양쪽 다 못 하다가 동료를 바치면 풀리는 것도 있다.
- 나가려면 값을 냄 (인물, Caravan Guard·Unleashed Experiment·Marauding Oni) · 센 힘의 대가로 공격이나 수비에 나설 때마다 → 운명점이나 명예를 낸다.
- 첫 싸움에 꼭 나감 (인물, Young Warrior) · 라운드의 첫 쟁탈에 → 공격이든 수비든 반드시 참가한다.
- 몰래 스며듦 (열쇳말, Tengu Sensei·Shinjo Yasamura·Infiltrator's Tools·Subterranean Guile) · 공격을 선언할 때 상대 인물 하나를 고르면 → 그 인물은 막으러 나올 수 없다. 고른 인물을 한 단계 내내 묶는 카드와, 이 열쇳말이 통하지 않는 인물도 있다.
- 수비 자격을 자름 (인물·이벤트, Matsu Seventh Legion·Butcher of the Fallen·Outflank·Asahina Takamori) · 공격할 때 조건에 맞는 인물(궁정인, 힘이 내 남은 영지 수보다 낮은 인물, 지정한 인물)은 → 막으러 나올 수 없다.
- 한 종류에 못 나감 (부착, Pacifism·Stolen Breath) · 붙은 인물은 → 무력(또는 정치) 쟁탈에 참가할 수 없다. 쟁탈 중에는 붙일 수 없어 미리 내야 한다.

## 5. 눕히고 다시 세운다

검색어: 눕히기, 세우기, 싸움 뒤, 되받아치기

- 싸우면 눕는 규칙을 피함 (부착·이벤트·인물, Sashimono·The Mountain Does Not Fall·Agasha Sumiko·Honorable Challenger·Higashi Kaze Company) · 싸움이 끝나면 참가자는 눕는데 → 정한 조건(무력, 수비, 총애, 결투 승리)에서는 서 있는다. 같은 인물이 한 라운드에 두 번 싸운다.
- 져도 눕지 않음 (인물·부착, Tireless Sōdan Senzo·Centipede Tattoo) · 진 싸움에서만 → 눕지 않는다. 지는 싸움에 던지는 데 쓴다.
- 부수면 눕지 않음 (인물, Moto Chagatai) · 상대 영지를 부순 쟁탈에서는 → 눕지 않는다.
- 스스로 다시 섬 (인물·이벤트, Border Rider·Moto Outrider·I Am Ready·Kaiu Siege Force·Heroic Resolve·Steed of the Steppes) · 자기 운명점, 시설, 모은 고리, 드러난 상대 영지 같은 값이나 조건으로 → 누운 인물을 세운다.
- 여럿을 한꺼번에 세움 (이벤트, Unfulfilled Duty·Right Hand of the Emperor·Elegance and Grace) · 비용 합이 여섯 이하가 되도록 고른 인물들을 → 모두 세운다. 운명점 없음, 무사, 명예로움 같은 자격이 붙는다.
- 하나를 눕혀 하나를 세움 (이벤트·인물, In Service to My Lord·Ide Ryōma·Steadfast Witch Hunter·Hiruma Signaller) · 값싼 내 인물을 눕히거나 희생하면 → 중요한 인물이 선다.
- 누웠을 때 되받아침 (이벤트, Ready for Battle·Earth Becomes Sky) · 상대 효과로 내 인물이 누우면 곧바로 세운다. 거꾸로 상대 인물이 세워지면 → 곧바로 눕힌다.
- 누운 채로 막기 (이벤트·인물, Fight On·Nimble Noyan) · 누운 인물을 세우며 수비에 넣거나 → 누운 참가자도 힘을 보태게 한다.
- 능력을 쓰면 눕는다 (이벤트·부착, Kirei-ko·Kamayari) · 상대 인물이 능력을 발동하면 → 그 인물을 눕힌다.
- 못 일어나게 함 (부착, Pit Trap·Softskin) · 공격자에게 붙이면 라운드 끝에도 서지 못한다. 다른 하나는 → 주인이 덱 위 세 장을 버려야만 세울 수 있다.
- 상대가 고른 사람을 눕힘 (인물·본성, Doji Gift Giver·Shizuka Toshi·Lion's Pride Brawler) · 상대에게 운명점을 주고 상대가 고른 참가자를 눕히거나, 힘이 낮은 참가자를 골라 → 눕힌다. 이미 센 힘까지 0이 된다.
- 카드에 걸고 뒤집기 (이벤트, Offer Testimony) · 양쪽이 참가자 하나씩을 걸고 손에서 카드 한 장을 동시에 보인다 → 비용이 낮은 쪽이 인물을 눕힌다.
- 홀짝 맞히기 (이벤트, Maze of Illusion) · 입찰판에 숫자를 몰래 정하고 상대가 홀짝을 맞힌다 → 틀리면 고른 인물이 눕고 불명예가 된다.

## 6. 운명점이 돈이자 수명이다

검색어: 운명점, 수명, 떼기, 옮기기, 고리 위 점수, 바닥

- 운명점은 수명 (기본 규칙과 그 응용, Good Omen·Vanguard Warrior·At Any Cost·Master of Jade) · 인물을 낼 때 얹은 운명점 수만큼 라운드를 더 산다. 이 카드들은 → 이미 나온 인물에게 운명점을 얹어 수명을 늘린다. 대가로 명예나 다른 인물을 낸다.
- 상대 수명 깎기 (인물·이벤트, Fearsome Mystic·Consumed by Five Fires·Shosuro Ibuki·Kuni Ritsuko·Mono no Aware) · 조건을 채우면 → 상대 인물들에게서 운명점을 뗀다. 버리게 하지 않고도 라운드 끝에 떠나게 만든다.
- 없으면 버리고 있으면 뗀다 (인물·이벤트, Deathseeker·Mirumoto Raitsugu·Embrace Death·Akodo Makoto) · 고른 인물에게 운명점이 없으면 버리게 하고 → 있으면 하나 뗀다. 운명점이 한 번의 방패가 된다.
- 운명점 없는 사람만 노림 (이벤트·인물, Dispatch to Nowhere·Raging Battleground·Isawa Ujina·Cleanse the Empire) · 운명점이 없는 인물을 → 버리거나 게임에서 뺀다. 싸게 여럿 내는 상대를 벌한다.
- 바닥일 때 강해짐 (열쇳말, Damned Hida·Lion's Pride Paragon·Yogo Junzo·Togashi Kazue·Shoju's Diviner) · 이 인물에게 운명점이 하나도 없는 동안 → 힘, 다시 서기, 추가 능력이 켜진다. 떠나기 직전의 라운드가 가장 세므로 일부러 운명점 없이 내기도 한다. 거꾸로 능력을 잃는 인물도 하나 있다.
- 주머니로 돌려받음 (부착·인물, Jade Tetsubō·Embrace the Void·Yogo Junzo) · 인물 위의 운명점을 → 주인의 주머니로 옮긴다. 상대에게 쓰면 수명을 없애는 공격, 내 인물에게 쓰면 떼일 점수를 되찾는 길이다.
- 운명점 옮겨 달기 (이벤트·영지·부착·인물, Karmic Twist·Sharing Shinsei's Wisdom·Command the Tributary·Togashi Kazue·Feast or Famine) · 한 인물의 운명점을 → 다른 인물에게 옮긴다. 상대 것을 빼앗거나 상대의 좋은 인물에서 하찮은 인물로 옮긴다.
- 피로 값을 치름 (이벤트·부착, Seize the Mind·Sanguine Mastery·Dark Resurrection·Shadow Steed·Whispers of Power) · 이 카드의 비용은 주머니가 아니라 → 내 인물들 위에 있는 운명점으로만 낸다. 부하의 수명을 태워 강한 효과를 산다.
- 수명으로 주문 값을 냄 (인물, Student of Esoterica) · 주문 카드의 비용을 → 이 인물 위의 운명점으로 낼 수 있다.
- 고리 위의 운명점으로 냄 (인물, Awakened Tsukumogami) · 원소가 맞는 카드의 비용을 → 고리에 쌓인 운명점으로 낸다.
- 고리에 값을 쌓음 (인물, Ascetic Visionary·Kitsuki Investigator·Togashi Initiate·Austere Exemplar) · 능력을 쓸 때 운명점을 버리지 않고 → 남은 고리 위에 놓는다. 그 고리를 다음에 가져가는 쪽이 갖게 된다.
- 고리 위 점수 주무르기 (이벤트·부착·인물·영지, Written in the Stars·Jade Masterpiece·Tranquil Philosopher·Fuchi Mura·Being and Becoming) · 남은 고리에 운명점을 얹거나 옮기거나 → 인물 위로 거둔다. 상대가 고를 고리를 유도한다.
- 고리에서 못 줍게 함 (부착, The Stone of Sorrows) · 붙은 인물이 서 있는 동안 → 상대는 고리에서 운명점을 얻거나 뗄 수 없다.
- 상대가 주운 만큼 나도 (인물·부착, Enlightened Warrior·Trusted Advisor·Four Temples Advisor) · 상대가 점수 쌓인 고리를 고르거나 내가 고리에서 운명점을 얻으면 → 이 인물에게 운명점이 붙거나 카드를 뽑는다.
- 운명점 단계를 건너뜀 (인물·부착, Steadfast Samurai·Doji Shizue·Ring of Binding·Student of War·Commander of the Legions) · 명예 차이, 총애, 선 플레이어, 낮은 입찰 같은 조건을 지키는 동안 → 운명점을 잃지도 버려지지도 않는다. 영원히 남을 수 있다.
- 수명을 두 번 깎음 (부착, Jurōjin's Curse) · 붙은 인물이 서 있으면 → 운명점을 떼는 단계를 한 번 더 한다. 모두의 수명이 줄어든다.
- 남의 주머니에서 상대 인물 위로 (이벤트·영지·인물, The Fires of Justice·Lord's Ascendancy·Diplomatic Gift-Giver) · 상대 주머니의 운명점을 → 상대 인물에게 옮긴다. 지금 쓸 돈을 없애는 대신 그 인물을 오래 살린다.
- 결투나 승리로 상대 돈 줄이기 (인물·영지, Goblin Sneak·Kitsuki Jusai·Vassal Fields·Seeking Enlightenment) · 등장, 같은 입찰, 공격 같은 때에 → 상대 주머니의 운명점을 빼앗거나 고리로 옮긴다.
- 죽어 가며 돈을 남김 (인물, Kaiu Envoy·Gallant Quartermaster·Yasuki Taka) · 떠나거나 희생되면 → 운명점을 돌려받는다. 희생을 값으로 쓰는 카드와 맞물린다.
- 놓을 수 없는 인물 (인물·시설, Doomed Shugenja·Guardian Dōjō) · 싸고 센 대신 → 낼 때 운명점을 얹을 수 없다. 시설 쪽은 명예롭게 나오는 대가다.
- 돈이 곧 힘 (인물, Yoritomo·Seeker of Enlightenment) · 내 주머니(또는 남은 고리)에 있는 운명점마다 → 힘이 오른다. 쓰지 않고 쥐고 있게 된다.

## 7. 숫자를 몰래 골라 동시에 보인다

검색어: 입찰, 숫자판, 뽑기, 낮게 부르기, 심리전

- 동시에 내는 숫자 (기본 규칙과 그 응용, Bayushi Manipulator·Contingency Plan·Ide Negotiator·Iaijutsu Master) · 두 사람이 1에서 5까지 몰래 골라 동시에 보인다. 뽑을 장수는 자기 숫자만큼이고, 더 높게 부른 쪽이 차이만큼 명예를 상대에게 준다. 이 카드들은 → 공개된 뒤 숫자를 하나 올리거나 내린다.
- 낮게 부른 쪽의 이득 (열쇳말·이벤트, Aspiring Challenger·Guardian of Virtue·Ichigenkin Soloist·Test of Courage·Warm Welcome) · 입찰판의 숫자가 상대보다 낮은 동안 → 힘, 다시 서기, 대상 금지, 버린 카드 다시 쓰기가 켜진다. 카드를 덜 뽑는 대신 상시 효과를 얻는다.
- 높게 부른 쪽의 이득 (이벤트·부착·인물, I Can Swim·Misinformation·Unmask·Infiltrator·Insolent Rival) · 내 숫자가 상대보다 높은 동안 → 불명예 인물 버리기, 힘 깎기, 덱 위 카드 훔쳐 쓰기를 할 수 있다. 명예를 주고 산 자격이다.
- 차이만큼 (이벤트, Make an Opening·Regal Bearing) · 두 입찰판 숫자의 차이만큼 → 상대 힘을 깎는다. 다른 하나는 내 숫자를 1로 돌려놓고 그 차이만큼 카드를 뽑는다.
- 같은 숫자를 부르면 (인물·이벤트, Kitsuki Jusai·Karmic Balance) · 두 숫자가 같으면 → 상대 운명점을 고리로 옮기거나, 둘 다 손과 버림 더미를 덱에 섞고 새로 네 장을 뽑는다.
- 입찰판을 바꿔치기 (인물, Social Puppeteer·Akodo Kage) · 다음 입찰 때까지 상대와 숫자판을 맞바꾸거나 → 상대 숫자를 내 것과 같게 만든다. 숫자를 보는 카드들의 유불리가 뒤집힌다.
- 숫자를 힘으로 (인물, Disguised Protector) · 쟁탈 중에 켜면 → 양쪽 모두 입찰판의 숫자를 자기 힘에 더한다.
- 입찰을 덜 뽑게 (인물, Iwasaki Pupil) · 입찰로 카드를 뽑을 때 → 둘 다 두 장씩 덜 뽑는다. 높게 부를 이유가 줄어든다.
- 낮게 부르면 덤 카드 (인물·이벤트, Tactician's Apprentice·Way of the Chrysanthemum) · 내 숫자가 낮으면 카드를 한 장 더 뽑거나 → 받은 명예만큼 한 번 더 받는다.
- 특정 숫자 금지 (부착, Mirumoto Daishō) · 붙은 인물이 결투하는 동안 → 상대는 1과 5를 부를 수 없다. 읽기 쉬워진다.

## 8. 명예 점수로 이기고 진다

검색어: 명예, 승리 조건, 패배 조건, 낮은 쪽의 이득, 거래

- 명예를 값으로 냄 (이벤트·인물, Assassination·Banzai!·Mantis Tenkinja·Moto Eviscerator·Spreading the Darkness) · 명예는 0이 되면 지고 25가 되면 이기는 점수인데 → 이것을 내고 암살, 두 번 풀기, 할인, 끼어들기를 산다.
- 덜 명예로워야 쓰는 카드 (이벤트·인물, Blackmail·From the Shadows·Forgery·Yogo Outcast·City of the Open Hand) · 내 명예가 상대보다 낮으면 → 인물 빼앗기, 취소, 힘 증가를 쓸 수 있다. 일부러 낮게 머문다.
- 여섯 이하의 벼랑 (인물·부착·본성, Alibi Artist·Liar's Mask·Kyūden Bayushi·Miyako's Undertaking·Shadow Stalker) · 명예가 여섯 이하로 떨어져 있으면 → 카드 고르기, 표식 떼기, 변신, 힘이 켜진다. 지기 직전의 상태를 자원으로 삼는다.
- 더 명예로워야 쓰는 카드 (인물·이벤트, Venerable Historian·Matsu Mitsuko·Sage of Gisei Toshi·Subdue the Spirits·Matsu Tsuko) · 내 명예가 상대보다 높으면 → 인물 움직이기, 할인, 영지 부수기가 열린다. 밀리면 무거운 짐이 되고, 상대보다 낮아지면 스스로 버려지는 인물도 있다.
- 다섯 이상 앞서면 (인물·이벤트·부착, Steadfast Samurai·Commander of the Legions·Battlefield Orders·Reconnaissance·Conduit of Heroes) · 명예가 다섯 이상 앞서면 → 같은 카드의 효과가 커지거나 값이 싸지거나 대가가 사라진다.
- 마지막 명예를 지킴 (이벤트, Duty) · 명예가 0이 될 효과가 들어오면 → 그 효과를 취소하고 하나를 얻는다. 덱에 한 장만 넣을 수 있다.
- 명예를 못 움직이게 (인물·이벤트·영지, Righteous Magistrate·Divine Ancestry·Silent Ones Monastery) · 막고 있는 동안 아무도 명예를 얻거나 잃지 못한다. 다른 카드는 → 이번 단계에 내 명예 손실을 막거나 상대가 얻는 양을 둘로 묶는다.
- 양극단을 가운데로 (이벤트, Prayers to Ebisu) · 명예가 아주 높은 사람은 잃고 → 아주 낮은 사람은 얻는다. 승리와 패배를 함께 미룬다.
- 명예를 빼앗는 싸움 (인물·부착, Blackmail Artist·Kakita Asami·Way With Words·Ardent Omoidasu) · 정치에서 앞서거나 이기면(또는 내 인물이 불명예를 받으면) → 상대 명예를 내 것으로 가져온다.
- 카드를 낼 때마다 명예가 샌다 (부착·이벤트·인물, Watch Commander·Breach of Etiquette·Compromised Secrets·Command Respect) · 상대가 카드를 내거나 능력을 쓸 때마다 → 명예를 잃거나 나에게 준다. 싸움 한가운데서 손을 아끼게 만든다.
- 얻은 만큼 되갚음 (인물, Sinister Peacekeeper·Shiotome Heroine) · 상대가 명예를 얻으면 → 하나를 잃게 하거나 내 인물이 선다.
- 잃을 때 덱이 샌다 (인물, Heartless Intimidator) · 상대가 명예를 잃을 때마다 → 그 덱의 맨 위 카드를 버리게 한다.
- 이번에 둘 이상 얻었으면 (인물, Renowned Singer·Revered Ikoma·Meticulous Scout) · 이번 단계에 명예를 둘 이상 얻은 뒤 → 카드 되찾기, 운명점, 영지 무력화를 할 수 있다.
- 상대에게 명예를 주고 산다 (이벤트·인물, Smuggling Deal·Overhear·Blatant Swindler·Deceptive Offer·The Eternal Watch) · 상대에게 명예를 하나 주거나, 상대가 명예를 줄지 손해를 볼지 고르게 하면 → 효과를 얻는다. 명예 승리에 가까운 상대에게는 값이 비싸진다.
- 둘 중 하나를 상대가 고름 (이벤트·인물, Levy·For Shame!·Procedural Interference·Shosuro Miyako) · 상대가 운명점이냐 명예냐, 눕느냐 불명예냐, 영지를 비우느냐 내게 명예를 주느냐를 → 고른다. 어느 쪽이든 손해다.

## 9. 인물에게 명예와 불명예가 붙는다

검색어: 표식, 명예, 불명예, 영예, 옮기기

- 명예와 불명예 표식 (기본 규칙과 그 응용, Way of the Crane·Way of the Scorpion·Shameful Display·Asako Diplomat·Kiku Matsuri) · 인물에게 명예 표식이 있으면 영예만큼 힘이 오르고 불명예면 그만큼 깎인다. 떠날 때 주인의 명예도 하나 오르내린다. 이 카드들은 → 표식을 준다. 반대 표식을 받으면 먼저 지워진다.
- 두 번 연달아 (이벤트·부착, Soul Beyond Reproach·Mark of Shame) · 한 인물에게 명예(또는 불명예)를 두 번 준다 → 반대 표식이 있어도 지우고 끝까지 뒤집는다.
- 이기면 명예 지면 불명예 (열쇳말, Akodo Gunsō·Hantei Sotorii·Magnificent Kimono·Phoenix Tattoo) · 쟁탈을 이기면 명예롭게 되고 → 지면 불명예가 된다. 이 열쇳말을 상대나 모두에게 붙이는 카드도 있다.
- 표식을 방패로 (이벤트·영지, Stand Your Ground·Pledge of Loyalty·Ceaseless Duty) · 명예로운 인물이 떠나게 되면 → 대신 명예 표식을 버리고 남는다. 마지막 카드는 비용이 내 남은 영지 수 이하인 인물을 표식 없이 살린다.
- 표식을 써 버림 (인물·이벤트, Master of the Court·The Spear Rushes Forth) · 명예 표식을 떼어 내면 → 이벤트를 취소하거나 상대 참가자를 눕힌다.
- 표식 옮기기 (인물, Origami Master·Bayushi Dairu·Shameless Gossip·Fearless Skirmisher) · 한 인물의 명예나 불명예를 → 다른 인물에게 옮긴다. 내 수치를 남에게 떠넘기거나 남의 영광을 가져온다.
- 대신 받게 함 (인물, Young Rumormonger·Kitsuki Shomon) · 누가 명예나 불명예를 받을 때 → 같은 편의 다른 인물이 받게 돌린다. 자기가 불명예를 대신 받고 일어서는 인물도 있다.
- 표식을 번지게 (이벤트, Final Whisper) · 상대 인물이 표식을 받으면 → 상대가 고른 다른 인물도 같은 표식을 받는다.
- 표식 모두 치우기 (이벤트·인물, Perfect Land Ethos·Yasuki Fuzake·Soshi Illusionist·Belief in the Little Teacher) · 모든(또는 고른) 명예와 불명예 표식을 → 없앤다.
- 불명예가 힘이 됨 (인물·본성, Shosuro Sadako·Utaku Kamoko·Kyūden Bayushi·Yogo Preserver) · 불명예일 때 영예를 빼지 않고 더하거나 무시한다. 불명예인 내 인물을 → 세우거나 떠날 때 카드를 뽑게 한다. 벌을 스스로 받는다.
- 내 인물을 더럽혀 값을 냄 (이벤트·부착, Forged Edict·Spies at Court·Calling in Favors·Darkness Rising·Court Mask) · 내 인물 하나를 불명예로 만들면 → 이벤트 취소, 상대 손 버리기, 부착물 빼앗기, 약한 참가자 모두 눕히기를 한다.
- 명예로우면 더 (인물·시설·영지, Daidoji Uji·Asahina Storyteller·Tactician's Camp·Magistrate Station·Noble Sacrifice) · 명예로운 인물이 있어야 → 영지를 손처럼 쓰거나, 떠날 때 카드를 뽑거나, 세우거나, 자신을 바쳐 불명예 인물을 버리게 한다.
- 불명예인 사람을 노림 (인물·영지·이벤트, Doji Fumiki·Abandoning Honor·I Can Swim·Bayushi Collector) · 불명예인 인물을 골라 → 눕히거나 버리거나 부착물을 떼어 낸다. 먼저 더럽히고 다음에 처리한다.
- 표식을 못 받음 (인물·부착, Steward of Law·Marauding Oni·Ichirō·Pragmatism·Maker of Keepsakes) · 정해진 인물(또는 참가자, 부착물을 단 인물 모두)은 → 불명예나 명예를 받을 수 없다.
- 표식의 효과를 끔 (인물, Bayushi Yojiro·Shosuro Denmaru) · 이 인물이 참가한 동안 표식이 힘에 주는 영향을 무시한다. 다른 하나는 → 명예로운 상대의 영예를 0으로 만든다.
- 표식 있는 사람을 벌함 (이벤트, Betrayal of Truth) · 쟁탈 중에 → 명예롭거나 불명예인 참가자를 모두 눕힌다. 아무 표식 없는 인물만 남는다.
- 평범한 인물에게만 (이벤트·인물, Shoshi ni Kie·Perfect Land Believer·Furtive Sympathizer·Adorned Temple) · 아무 표식도 없는 상태를 조건으로 → 힘, 세우기, 카드 뽑기가 켜진다.
- 연쇄 명예 (인물, Savvy Politician·Armament Artisan·Callow Delegate) · 누가 명예를 받거나 이 인물이 떠나면 → 다른 인물도 명예를 받는다.
- 잃은 만큼 힘이 됨 (인물, Asako Takahiro·Insolent Outcast) · 불명예인 다른 참가자마다 무력이, 명예로운 참가자마다 정치가 오른다. 다른 하나는 → 상대의 명예로운 인물 수만큼 강해진다.
- 영예로 재는 싸움 (이벤트·인물·시설, Severed from the Stream·Radiant Orator·The Imperial Palace·Ikoma Kiyono) · 서 있는 인물들의 영예 합계를 겨룬다. 이기면 → 고리를 지우거나 상대를 보낸다. 시설 하나는 이 셈에 셋을 더해 준다.

## 10. 두 인물이 결투한다

검색어: 결투, 숫자, 거절, 상대 고르기, 이긴 쪽

- 결투의 뼈대 (인물·이벤트, Kakita Kaezin·Aspiring Challenger·Policy Debate·Game of Sadane) · 두 인물의 힘에 몰래 부른 숫자를 더해 견준다. 많이 부른 쪽은 차이만큼 명예를 준다 → 이긴 쪽이나 진 쪽에 정해진 결과가 붙는다. 명예를 얼마나 걸지가 핵심이다.
- 숫자값을 카드로 냄 (부착, Duelist Training) · 붙은 인물이 결투를 걸 수 있게 되고 → 부른 숫자의 차이를 명예 대신 손의 카드로 낼 수 있다. 진 인물은 눕는다.
- 거절에도 값이 있는 결투 (이벤트·인물, Duel to the Death·Arbiter of Authority) · 결투를 걸면 상대는 자기 인물을 불명예로 만들고 거절할 수 있다 → 받아들이면 진 인물이 버려지거나 눕고 집에 간다.
- 상대가 상대를 고름 (이벤트·인물, Civil Discourse·Defend Your Honor·Kakita Yuri·Make Your Case) · 누구와 겨룰지 상대가 정한다 → 이기면 비용 올리기, 이벤트 취소, 무력 쟁탈 금지, 운명점을 얻는다. 센 효과의 균형으로 쓰인다.
- 서로 상대편을 고름 (이벤트, Heresy!) · 내가 상대 인물을, 상대가 내 인물을 고른다 → 진 쪽의 운명점을 뗀다.
- 한 명이 둘과 (인물, Mirumoto Hitomi) · 한 번에 상대 둘까지 겨룬다 → 진 인물마다 주인이 눕힐지 불명예로 할지 고른다.
- 힘 세는 법을 바꿈 (부착·인물·이벤트, True Strike Kenjutsu·Bayushi Gensato·Challenge on the Fields) · 붙은 장비와 보너스를 빼고 원래 힘으로, 또는 동료 수만큼 더해 → 결투한다.
- 결투를 지지 않음 (인물, Hida Yakamo) · 상대보다 덜 명예로운 동안 → 결투에서 진 쪽이 되지 않는다. 상대가 이긴 것으로는 치지만 벌은 받지 않는다.
- 결투에 붙는 덤 (부착·시설·본성·이벤트, Kakita Blade·Proving Ground·Kyūden Kakita·Insult to Injury·Distinguished Dōjō) · 결투가 끝나면 이긴 쪽이 → 명예, 카드, 명예 표식을 얻거나 진 쪽을 불명예로 만든다. 표식을 모았다가 한 번에 명예로 바꾸는 시설도 있다.
- 결투한 인물을 다시 씀 (이벤트, Magnificent Triumph·Storied Defeat·Rising Stars Kata·Kakita's Final Stance) · 이번 쟁탈에서 결투를 이긴 인물을 키우거나 → 진 인물을 눕힌다. 결투가 다음 카드의 조건이 된다.
- 손에서 꺼내 거는 결투 (부착, Daimyō's Gunbai) · 손에 있는 이 부채를 보이면 결투가 열리고 → 이긴 인물에게 이 카드가 붙는다. 상대가 이기면 상대 인물 것이 된다.
- 수비자가 정해지면 자동 결투 (인물, Arrogant Kakita) · 참가할 때마다 수비자 선언 뒤 → 반드시 결투를 건다. 지면 집으로 간다.
- 누적되는 벌 (부착, Justicar's Approach) · 진 인물은 불명예가 되고, 이미 불명예면 눕고 → 둘 다면 버려진다.
- 결투 취소 (이벤트, Stay Your Hand) · 내 인물을 노린 결투가 풀리기 전에 → 없던 일로 한다.

## 11. 황제의 총애를 쥐거나 쓴다

검색어: 총애, 하나뿐인 표시, 영예 겨루기

- 총애를 써 버림 (인물·이벤트·시설, Kakita Yoshi·Ikoma Ujiaki·Ride Them Down·Fair Accord·Kanjo District) · 영예 겨루기에서 이긴 사람이 갖는 황제의 총애를 버리면 → 카드 세 장, 인물 둘 투입, 방어력 1로 만들기, 운명점 둘 같은 큰 효과를 얻는다.
- 총애를 쥐고 있으면 (인물·부착·이벤트, Agasha Sumiko·Doji Shizue·Kakita Ryoku·Censure·Akodo Toturi) · 총애를 가진 동안 → 공격 뒤 눕지 않기, 버려지지 않기, 이벤트 취소, 손 막기가 된다.
- 총애를 막거나 없을 때 강함 (인물, Bayushi Shoju·Utaku Mediator·Hantei XXXVIII) · 상대는 총애를 가질 수 없다. 내가 총애가 없을 때 강해지는 인물도 있고 → 상대가 총애를 쥐면 버려지는 황제도 있다.
- 떠나며 총애를 가져옴 (인물, Fawning Diplomat) · 이 인물이 떠나면 → 겨루기 없이 총애를 얻는다.
- 상대의 선택을 빼앗는 황제 (인물, Hantei XXXVIII) · 상대가 대상을 고르는 능력을 쓰면 → 그 대상을 내가 고른다.

## 12. 두 가지 힘을 바꾸고 다시 잰다

검색어: 무력, 정치, 맞바꾸기, 두 배, 베끼기, 비례

- 무력과 정치 맞바꿈 (인물·부착·영지, Bayushi Yunako·Natural Negotiator·Along the River of Gold·Isawa Heiko·Furtive Sympathizer) · 한 인물의 두 힘을 → 서로 바꾼다. 한쪽이 0인 인물에게 특히 크다.
- 0이 되면 버려짐 (인물·부착, Bayushi Shoju·Bayushi Aramoro·Castigated) · 상대 참가자의 힘을 조금 깎고 → 그 결과가 0이면 버리게 한다. 한쪽 힘이 약한 인물이 위험하다.
- 남의 힘을 베낌 (이벤트·인물, By Any Means·My Ancestor's Strength·Kaito Temple Protector·Kabuki Hero) · 내 인물의 힘을 → 상대 참가자, 버림 더미의 조상, 자기의 다른 힘과 같게 한다.
- 모두 같은 힘으로 (이벤트, Unleash the Djinn) · 명예를 셋 내면 → 참가자 전원의 두 힘이 3이 된다. 큰 인물과 작은 인물이 같아진다.
- 보너스를 지움 (인물·이벤트, Apprentice Earthcaller·Unmask·Give No Ground) · 공격자의 힘을 → 카드에 찍힌 값으로 되돌린다. 거꾸로 내 수비자의 힘이 줄지 않게 하는 카드도 있다.
- 0으로 만듦 (이벤트·부착, In Defense of Rokugan·Wicked Tetsubō) · 막던 내 인물을 희생하거나 무기를 쓰면 → 상대 한 명의 힘이 0이 된다.
- 두 배로 (이벤트·인물, Way of the Lion·Fury of the Damned·Asako Maezawa·Vengeful Berserker·Niten Pupil) · 원래 힘을 → 두 배로 한다. 여럿을 두 배로 한 뒤 모두 희생하는 카드도 있다.
- 동료 수만큼 (인물·이벤트, Utaku Infantry·Supernatural Storm·Hida Guardian·Seppun Ishikawa·Ikoma Tsanuri) · 같은 가문의 참가자, 술사, 시설, 특정 무리의 수만큼 → 힘이 오른다.
- 상대 손 장수로 재기 (인물·이벤트, Iron Crane Legion·Disdainful Remark) · 상대 손에 있는 카드 수만큼 → 힘이나 영지 방어력이 오른다. 상대는 손을 쌓아 두기 어렵다.
- 손이 더 적으면 (인물, Matsu Swiftspear·Steward of the Rich Frog·Quarrelsome Youth·Unified Company·Hero of Three Trees) · 내 손이 상대보다 적으면 → 힘, 불명예 면역, 인물 되살리기가 켜진다. 낮은 입찰과 맞물린다.
- 공용으로 켜는 힘 (인물, Kujira's Hireling) · 운명점을 하나 내면 이 인물의 힘을 올리거나 내린다 → 어느 플레이어나 몇 번이든 쓸 수 있어 돈 싸움이 된다.
- 머릿수를 하나 더 센다 (인물, Shiksha Scout) · 이 인물이 참가한 동안 → 참가자가 한 명 더 있는 것으로 친다.

## 13. 인물이 끼어들고 떠나고 대신 죽는다

검색어: 등장, 희생, 되살리기, 위장, 빼앗기, 용병

- 쟁탈 중에 튀어나옴 (이벤트·인물, Ambush·Charge!·Cavalry Reserves·Stoke Insurrection·Raise the Alarm·Feral Ningyo) · 쟁탈 한가운데 손, 영지, 버림 더미, 심지어 상대 영지에서 → 인물을 싸움터에 바로 놓는다.
- 잠깐 부르는 조상 (인물·이벤트·영지, Kitsu Spiritcaller·Forebearer's Echoes·Spectral Visitation·Champions of Yomi) · 버림 더미의 인물을 불러 쓰고 → 쟁탈이나 단계가 끝나면 덱 밑으로 보내거나 게임에서 뺀다.
- 영지에 버려진 이를 불러 씀 (영지, Gateway to Meido) · 이 영지에서 싸우는 동안 → 버림 더미의 인물을 손에 있는 것처럼 비용을 내고 낸다.
- 상대 버림 더미의 인물을 씀 (인물·이벤트, Shosuro Actress·Miyako's Undertaking) · 배우를 희생하면 상대 버림 더미의 인물이 내 편으로 나온다. 다른 하나는 → 내 참가자가 그 인물의 복사본이 된다.
- 위장해서 끼어듦 (열쇳말, Shosuro Ibuki·Shosuro Miyako·Hiruma Yoshino·Daidoji Kageyu) · 정해진 종류의 내 인물 위에 덮어 내면 → 그 인물의 비용만큼 싸게 나온다. 쟁탈 중에도 바꿔칠 수 있다(데이터에 풀이가 없어 널리 알려진 규칙으로 적음).
- 인물이자 부착물 (인물, Tattooed Wanderer·Togashi Kazue·Ancient Master·Promising Youth·Serene Ise Zumi) · 같은 카드를 인물로 내거나 → 다른 인물에게 붙이는 가르침으로 낸다. 붙었다가 다시 인물로 돌아오는 것도 있다.
- 부착물이 인물이 됨 (인물·부착, Togashi Hoshi·Force of the River) · 붙은 카드를 떼어 → 그 수치를 힘으로 갖는 인물로 바꾼다. 영지에 엎어진 카드들을 잠깐 기병으로 내보내는 것도 있다.
- 조상을 짊어짐 (인물, Voice of the Ancestors) · 버림 더미의 인물을 → 다른 인물에게 붙여 그 힘을 더한다.
- 진 싸움이 부른다 (인물·이벤트, Vengeful Oathkeeper·Ikoma Eiji·Time for War) · 무력(또는 정치) 쟁탈에 지면 → 손이나 버림 더미에서 인물이나 무기가 공짜로 나온다. 한 종류를 버리고 다른 종류를 준비한다.
- 희생을 값으로 (인물·시설·이벤트, Stoic Gunsō·Funeral Pyre·Way of the Crab·Student of Anatomies·Silent Skirmisher) · 내 인물을 하나 희생하면 → 힘, 카드, 상대도 희생하게 하기, 글 지우기를 얻는다. 어차피 이번에 떠날 인물을 쓴다.
- 약한 것보다 센 것을 바칠수록 (인물·이벤트, Fifth Tower Watch·Weight of Duty·Doom Thrower) · 희생한 인물의 힘이나 급에 따라 → 눕힐 수 있는 상대나 깎는 방어력이 커진다.
- 죽음을 대신함 (부착·시설·인물, Reprieve·Iron Mine·Akodo Kaede) · 인물이 떠날 때 → 부착물이나 시설을 대신 버리거나, 다른 인물의 운명점을 떼고 남긴다.
- 떠나며 다음을 부름 (부착·인물, Daughter of War·Fushichō·Master of Many Lifetimes) · 인물이 떠나면 → 더 싼 인물을 덱에서 찾거나, 버림 더미의 동족을 부르거나, 영지로 되돌아가 다시 살 수 있게 된다.
- 떠나는 것을 막음 (인물, Daidoji Netsu) · 쟁탈 단계 동안 → 다른 인물은 어떤 효과로도 떠나지 않는다. 희생도 제거도 멈춘다.
- 공짜로 짝을 부름 (인물, Ashigaru Levy·Favorable Dealbroker·Benevolent Host·Shinjo Gunsō) · 놓으면 → 같은 이름의 카드나 값싼 인물을 하나 더 내놓는다.
- 자리만 차지하면 사라짐 (인물, Obstinate Recruit·Akodo Toshiro) · 비용이 없거나 크게 강해지는 대신 → 명예에서 밀리거나 지휘관이 없으면 버려진다.
- 돈 주고 넘어가는 용병 (인물, Mercenary Company) · 이 부대가 지면 → 상대가 운명점을 하나 얹고 데려갈 수 있다. 되풀이해서 주인이 바뀐다.
- 잠깐 빼앗음 (이벤트, Blackmail·Seize the Mind·Stoke Insurrection) · 쟁탈 동안 → 상대 인물이 내 편에서 싸운다. 대개 싼 인물이나 이름 없는 인물만 된다.
- 내 사람을 주고 상대를 눕힘 (이벤트, An Agreeable Arrangement) · 서 있는 내 인물 하나를 상대에게 넘기면 → 상대의 인물 하나를 눕힌다.
- 손으로 되돌림 (인물·이벤트, Adept of Shadows·Soshi Shadowshaper·Hida Tomonatsu) · 명예를 내면 자신이나 이번에 손에서 나온 인물이 → 손으로 돌아간다. 막다 이기고 자신을 바쳐 공격자를 덱 위로 보내는 것도 있다.
- 뺐다가 다시 놓음 (이벤트, Shadow Step) · 내 인물을 게임에서 뺐다가 바로 다시 놓는다 → 등장 능력이 다시 나고 서 있지만, 그림자 무리가 아니면 불명예로 나온다.
- 서로 함께 못 서는 자매 (인물, Doji Hotaru·Doji Kuwanan) · 정해진 다른 인물을 내가 갖고 있으면 → 그쪽을 버린다. 둘 중 하나만 쓸 수 있다.
- 온 판을 새로 채움 (영지, Retire to the Brotherhood) · 공개되면 양쪽 모두 운명점 없는 인물을 버리고 → 그 수만큼 덱에서 나온 인물로 바꿔 놓는다.

## 14. 영지에 시설을 짓는다

검색어: 시설, 장벽, 이웃 영지, 자리 막기

- 자리를 막는 시설 (시설, Borderlands Fortifications·Imperial Storehouse·Favorable Ground·Forgotten Library) · 인물 대신 영지에 놓여 자리를 차지하고 → 방어력과 능력을 준다. 그 자리에서는 인물을 살 수 없으니 희생하거나 옮겨 비운다.
- 시설 능력 한 번 더 (인물, Kaiu Inventor·Midnight Builder·Hida Etsuji) · 내 시설이나 영지의 능력을 → 정해진 횟수보다 한 번 더 쓴다.
- 시설이 있으면 (인물·이벤트, Kaiu Shuichi·Shrewd Yasuki·Frontline Engineer) · 누구의 것이든 시설이 놓여 있으면 → 운명점, 카드, 영예를 얻는다.
- 싸움 중에 시설을 깜 (인물, Frontline Engineer·Rebuild·Apprentice Engineer) · 막는 중에 덱에서 시설을 찾아 공격받는 영지에 놓는다 → 그 자리에서 방어력이 오른다. 버림 더미에서 되살리는 카드도 있다.
- 장벽을 따로 쌓아 두고 꺼냄 (인물·시설, Kaiu Shihobu·Kaiu Forges) · 놓을 때 덱의 시설을 몽땅 본성 밑에 모아 두고 → 라운드마다 하나씩 원하는 영지에 놓는다. 장벽끼리 갈아 끼우는 시설도 있다.
- 장벽 무리 (시설, Northern Curtain Wall·River of the Last Stand·Third Whisker Warrens·Watchtower of Valor·Watchtower of Sun's Shadow) · 같은 이름표의 장벽이 놓인 영지가 공격받으면 → 이웃 방어력 증가, 상대 손 버리기, 덱 위에서 배치, 카드 뽑기가 난다. 덱에 한 장씩만 들어간다.
- 양옆 영지에 미치는 시설 (시설, Hidden Moon Dōjō·Guardian Dōjō·Hiruma Outpost) · 바로 옆 영지의 인물을 손처럼 쟁탈 중에 내거나 명예롭게 등장시킨다. 다른 하나는 → 시설 없는 영지를 공격한 상대가 명예를 잃는다.
- 시설 빼앗기 (인물·이벤트, Akodo Zentarō·Strategic Weakpoint·Sabotage) · 공격하는 동안 그 영지의 시설을 내 영지로 옮겨 온다. 시설 쪽도 부서질 때 → 공격자 하나를 버리게 한다.
- 부서져도 덱으로 (시설, Miwaku Kabe) · 놓인 영지가 부서지면 → 버려지지 않고 덱에 섞인다.
- 인물을 숨겨 두는 뒷골목 (시설, Back-Alley Hideaway) · 우리 가문 인물이 떠나면 이 시설 밑에 숨긴다 → 나중에 시설을 바치고 그중 하나를 다시 낸다.
- 시설을 본성으로 옮김 (시설·이벤트, Mountaintop Statuary·Recalled Defenses) · 드러나면 본성 영지로 옮겨 가 → 마지막 방어를 돕는다.

## 15. 영지에 깔리는 카드와 덱과 버림 더미를 다룬다

검색어: 영지 채우기, 덱 위, 버림 더미, 상대 카드 쓰기, 먼저 넘기기

- 영지에 놓인 카드 갈기 (인물·시설·이벤트, Asahina Augur·Bustling Academy·Cycle of Rebirth·Crippling Taxes·Procedural Interference) · 영지에 깔린 살 수 있는 카드를 → 버리거나 섞고 새로 채운다. 내 것은 원하는 것을 찾으려고, 상대 것은 살 것을 없애려고 쓴다.
- 드러나며 한 장 더 채움 (열쇳말, Akodo Reserve Company·Scholar of Old Rempet·Celebrated Renown·Twilight Rider) · 영지에서 공개되면 → 덱 맨 위 카드를 그 영지에 앞면으로 하나 더 놓는다. 값비싸거나 쓸 때가 좁은 카드가 자리를 막지 않는다.
- 덱에서 골라 채움 (부착·이벤트·영지, Educated Heimin·Walking the Way·Emperor's Summons·The Wealth of the Crane·Breaking In) · 덱 위 몇 장이나 전체에서 → 원하는 인물을 골라 영지에 놓는다.
- 영지 비우고 사는 단계 다시 (이벤트, A Season of War) · 모든 영지를 갈아 채우고 이번 인물 사는 단계를 끝낸 뒤 → 한 번 더 시작한다. 수입은 받지 않는다.
- 먼저 끝내면 이득 (인물·이벤트·시설, Sneaky Shinjo·Shinjo Scout·Ride at Dawn·Way of the Unicorn·Wayfarer's Camp) · 인물 사는 단계를 상대보다 먼저 넘기면 → 운명점을 더 받거나 인물을 하나 더 내거나 상대 손을 버리게 한다. 선 표식을 계속 쥐는 카드도 있다.
- 덱 맨 위를 손처럼 (시설·부착·인물·이벤트, Artisan Academy·Pillow Book·Third Whisker Warrens·Calling the Storm) · 덱 맨 위 카드를 공개해 두고 → 손에 있는 것처럼 낸다. 손을 모두 버리고 얻는 것도 있다.
- 상대 덱 맨 위 주무르기 (시설·인물, Magnificent Lighthouse·Midnight Prowler·Chrysanthemum Steward·Licensed Quarter) · 상대 덱 위 카드를 보고 버리거나 순서를 정한다. 버림 더미에서 쓸모없는 카드를 → 다시 위에 올려놓기도 한다.
- 상대 카드를 내가 냄 (이벤트·부착·인물, Stolen Secrets·Infiltrator·Bayushi Kachiko·Kunshu·Illustrious Plagiarist) · 상대 덱이나 버림 더미의 카드를 → 내 손에 있는 것처럼 낸다.
- 덱을 크게 깎음 (영지, Deserted Shrine) · 공개되면 덱 하나를 골라 → 위에서 열 장을 버린다. 덱이 비면 명예를 잃고 섞는 규칙 때문에 압박이 된다.
- 버림 더미에서 다시 냄 (이벤트·인물·본성, In Service to My Lord·Kyūden Isawa·Togashi Mitsu·Exposed Courtyard·Guidance of the Ancestors) · 버림 더미에 있는 카드를 → 거기서 바로 내고, 쓴 뒤에는 덱 밑이나 게임 밖으로 보낸다.
- 버림 더미 치우기 (인물, Kitsuki Kagi·Slovenly Scavenger·Hida Sugi) · 이기면 버림 더미의 카드를 → 빼거나 덱에 섞거나 덱 밑에 둔다.
- 버림 더미에 있으면 못 냄 (인물, Isawa Tadaka) · 땅 고리가 걸렸거나 내 것이면 → 상대는 이미 버림 더미에 있는 이벤트와 같은 이름을 낼 수 없다.
- 버린 카드 비용만큼 (인물, War Dog Master) · 공격할 때 덱 맨 위를 버리고 → 그 비용만큼 무력이 오른다.

## 16. 손에 든 카드를 다룬다

검색어: 손패, 이름 부르기, 버리기, 비용, 여러 장 내기

- 이름을 불러 금지 (이벤트·인물·시설, Gossip·Bayushi's Whisperers·Esteemed Tea House) · 카드 이름을 하나 말하면(상대 손을 먼저 보는 것도 있다) → 이번 단계 동안 상대는 그 카드를 낼 수 없다.
- 이름 맞히기 놀이 (인물, Emissary of Lies) · 상대가 내 손에 있을 카드 이름을 하나 댄다 → 손을 보여 그 카드가 없으면 상대 인물을 집으로 보낸다. 허세가 된다.
- 손 보고 버리기 (인물·이벤트·영지, Kitsuki Investigator·Policy Debate·Upholding Authority·Daidoji Harrier·Inquisitorial Initiate) · 상대 손을 전부나 일부 보고 → 골라 버린다. 같은 이름을 모두 버리거나 상대가 보여 줄 후보를 고르는 변형이 있다.
- 손을 잠시 맡겨 둠 (이벤트, Under Siege) · 쟁탈이 시작되면 막는 사람은 손을 옆에 치우고 새로 다섯 장을 뽑는다 → 끝나면 남은 것을 버리고 원래 손을 되찾는다.
- 손 갈아 끼우기 (부착·이벤트, An Ocean in a Drop·Oracle of Stone) · 고른 사람의 손을 덱 밑으로 보내고 같은 수를 새로 뽑는다 → 상대가 아껴 둔 답을 지울 수도 있다.
- 손에서 못 냄 (인물·이벤트, Akodo Toturi·Guest of Honor·Exemplary Etiquette) · 이 인물이 참가한 쟁탈에서 → 아무도 손의 카드를 못 내거나 상대가 이벤트를 못 낸다. 인물 능력을 모두 멈추는 이벤트도 있다.
- 같이 쓰는 카드 네 장씩 (이벤트, Trading on the Sand Road) · 뽑는 단계를 건너뛰고 양쪽 덱 위 네 장씩을 펼친다 → 라운드 끝까지 누구나 그 카드들을 손처럼 낸다.
- 뽑으려던 카드를 버리게 (이벤트, Subterfuge) · 상대가 정해진 단계 밖에서 카드를 뽑으려 하면 → 그 카드들을 세 장까지 버리게 한다.
- 상대가 카드를 내면 (인물, Doji Shigeru·Winter Court Hosts·Sententious Poet·Yasuki Oguri·Daidoji Kageyu) · 이 인물이 참가한 동안 상대가 카드를 낼 때마다 → 상대는 손을 버리고 나는 카드, 운명점, 힘을 얻는다.
- 이번 싸움에 몇 장 냈나 (인물·이벤트·본성, Void Fist·Hitsu-do Disciple·Wildfire Kick·High House of Light·Shintao Monastery) · 한 쟁탈에서 카드를 셋이나 다섯 장 낸 뒤 → 큰 효과가 열린다. 한 장 더 낸 것으로 쳐 주는 시설도 있다. 값싼 카드를 이어 낸다.
- 비용을 올리고 내림 (인물, Ageless Crone·Asahina Maeko·Graceful Guardian·Court Musician·Utaku Tetsuko) · 이 인물이 참가하면 양쪽(또는 상대)의 카드 비용이 → 하나 오르거나 내린다. 다음 행동 한 번에만 걸리는 것도 있다.
- 버리게 한 만큼 되갚음 (인물, Akodo Motivator·Chukan Nobue) · 상대 효과로 내 손이 버려지면 → 상대도 같은 수를 버린다. 아예 버려지지 않게 하는 인물도 있다.

## 17. 막고 지우고 대상이 되지 않는다

검색어: 취소, 대상 금지, 글 지우기, 능력 금지

- 이벤트를 취소 (이벤트·인물, Voice of Honor·Forged Edict·Censure·Yogo Kikuyo) · 상대 이벤트가 풀리기 직전에 → 취소한다. 명예로운 인물 수, 궁정인, 총애, 손에서 튀어나오는 인물 같은 자격이 저마다 다르다.
- 대상이 되면 대신 사라짐 (부착·인물, Finger of Jade·Seppun Hidden Guard·Shiba Yōjimbō·Mushin no Shin) · 지키는 인물이 능력의 대상이 되면 → 이 카드를 희생하거나 그냥 능력을 취소한다.
- 첫 능력을 막음 (인물, Hida Kisada) · 이번 단계에 아직 쟁탈을 진 적이 없으면 → 쟁탈마다 상대가 처음 쓰는 능력이 취소된다. 상대는 하찮은 능력을 먼저 던진다.
- 취소당하지 않음 (인물, Persuasive Counselor) · 능력을 켜면 이번 쟁탈 동안 → 내 이벤트는 취소되지 않는다.
- 대상 되지 않음 (부착·인물·이벤트, Above Question·Kitsuki Yuikimi·Vine Tattoo·Cloak of Night·Reinforced Plate) · 상대 이벤트나 능력의 → 대상으로 고를 수 없다. 비용이 같거나 더 높은 인물의 능력만 막는 것도 있다.
- 꼭 골라야 하는 사람 (인물, Talented Performer·Social Puppeteer) · 이벤트의 대상을 고를 때 → 될 수 있으면 반드시 이 인물을 골라야 한다.
- 글을 지움 (부착·인물·이벤트, Cloud the Mind·Loyal Challenger·Oni Mask·A Fate Worse Than Death) · 고른 인물의 능력이 → 없는 것처럼 된다. 이름표는 남는다. 마지막 것은 눕히고 보내고 불명예를 주고 운명점까지 떼는 한 장이다.
- 능력을 못 씀 (인물·이벤트·부착, Hiruma Ambusher·Menacing Iron Warrior·Tranquility·Political Sanction·Doji Kuzunobu) · 고른 인물, 힘이 낮은 참가자, 집에 있는 인물, 받아치는 능력 전체가 → 이번 쟁탈 동안 발동되지 않는다.

## 18. 능력을 빌리고 되풀이한다

검색어: 베끼기, 한 번 더, 남의 능력, 되풀이

- 능력을 배움 (인물, Togashi Yokuni·Shosuro Deceiver) · 다른 인물에게 찍힌 능력을 골라 → 이번 단계 동안 자기 것으로 쓴다. 불명예인 참가자들의 능력을 모두 쓰는 인물도 있다.
- 같은 능력을 한 번 더 (부착·이벤트·인물, Way of the Dragon·Smuggling Deal·Togashi Kazue) · 라운드에 한 번인 능력을 → 한 번 더 쓸 수 있다.
- 남의 인물 능력을 발동 (부착·이벤트, The Skin of Fu Leng·Battlefield Orders) · 운명점 없는 모든 인물의 능력을 내 것처럼 쓰고 상대는 못 쓰게 한다. 다른 하나는 → 참가자의 능력을 그 주인이 풀게 한다.
- 이벤트를 되풀이 (부착·이벤트, The Mirror's Gaze·Dragon Tattoo·Hand to Hand) · 상대 이벤트가 끝나면 내가 똑같이 한 번 더 푼다. 내 인물을 고른 이벤트를 → 값을 내고 한 번 더 쓰기도 한다. 쓰면 상대가 이어서 한 번 쓰는 것도 있다.
- 주문 셋을 공짜로 (이벤트, Invoke the Divine) · 비용 합이 다섯 이하인 주문을 손에서 세 장까지 → 비용을 내지 않고 이어서 낸다.

## 19. 인물에게 카드를 붙인다

검색어: 부착, 장비, 문신, 옮기기, 떼기

- 떠나면 손으로 돌아옴 (열쇳말, Ancestral Daishō·Ofushikai·Dutiful Assistant·Adopted Kin) · 붙은 인물이 떠나면 → 카드가 손으로 돌아온다. 다른 부착물 모두에게 이 성질을 주는 카드도 있다.
- 두 자리만 있는 장비 (열쇳말, Fine Katana·Iron Mountain Castle·Curse of Misfortune) · 이 표시가 있는 부착물은 한 인물에게 둘까지만 붙는다 → 한도를 하나 늘리는 본성과, 다른 부착물에 이 표시를 씌워 넘치게 만드는 저주가 있다.
- 부착물 옮기고 빼앗기 (인물·이벤트·시설, Giver of Gifts·Calling in Favors·Karada District·Iuchi Rimei·Shinjo Saddle) · 붙은 카드를 → 다른 인물에게 옮기거나 내 것으로 가져온다. 상대 것은 상대의 엉뚱한 인물에게 옮긴다.
- 부착물 떼기 (이벤트·인물·영지, Let Go·Miya Mystic·Frostbitten Crossing·Fire Elemental Guard) · 부착물을 → 버리게 한다. 한 인물에게 붙은 것을 모두 떼거나 주문을 셋 낸 뒤에야 쓰는 것도 있다.
- 부착물로 서로 세움 (인물·부착, Niten Master·Niten·Togashi Gaijutsu) · 무기나 문신이 붙을 때마다 → 인물이 선다. 붙은 카드를 손으로 돌리고 다른 것을 붙이는 기술과 맞물린다.
- 부착물 수를 잼 (본성·인물·부착, Mountain's Anvil Castle·Two-Heavens Technique·Stoic Rival·Niten Adept) · 붙은 카드가 하나냐 둘이냐, 상대보다 많으냐에 따라 → 힘, 은밀함, 눕히기, 불명예 주기가 열린다. 무기가 정확히 둘일 때만 켜지는 것도 있다.
- 가문과 무리를 바꿈 (부착, Seal of the Crane·Seal of the Dragon·A New Name) · 붙은 인물이 → 다른 가문의 표시와 무리 이름을 얻는다. 그 가문 전용 카드의 대상이 된다.
- 부착물 능력 끄기 (인물, Agasha Hiyori) · 단계 시작에 고리에 운명점을 놓으면 → 부착물 하나가 능력도 수치도 없는 빈 카드가 된다.

## 20. 덱을 짜기 전에 역할을 고른다

검색어: 역할, 덱 구성, 장수 제한

- 역할 카드 (역할, Keeper of Air·Seeker of Earth·Support of the Phoenix) · 게임 밖에서 역할을 하나 고른다. 지키는 역할은 다른 가문 카드를 더 넣게 하고 → 정한 원소로 막아 이기면 운명점을 준다. 찾는 역할은 같은 원소의 영지를 하나 더 넣게 하고 그 원소 영지가 드러나면 운명점을 준다. 한 가문만 크게 빌려 쓰게 하는 역할도 있다.
- 역할이 있어야 넣는 카드 (여러 종류, Keeper Initiate·Seeker Initiate·Feast or Famine·Soul Beyond Reproach) · 정해진 역할이나 원소를 고른 덱에만 → 넣을 수 있다. 센 카드를 한 덱에 다 넣지 못하게 한다.
- 역할에 맞으면 단단한 영지 (영지, Demonstrating Excellence·Upholding Authority·Abandoning Honor·Seeking the Truth) · 역할의 원소가 이 영지와 맞으면 → 방어력이 둘 오른다.
- 한 라운드 한 장 제한 (열쇳말, Dispatch·Gossip·Those Who Serve·Adorned Barcha) · 이 표시가 있는 카드는 종류를 통틀어 → 라운드마다 한 장만 낼 수 있다.
