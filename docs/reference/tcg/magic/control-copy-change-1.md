# Magic: The Gathering — 지배·복사·변화 효과 모음 1

다른 게임의 사례를 찾아보기 위한 자료다. 이 게임(KCUPDH)의 규칙이 아니다.

**출처**
GitHub 저장소 Card-Forge/forge의 cardsfolder(카드 규칙 데이터). 2026-12-27에 읽음. 문장은 새로 썼다.

**다루는 범위**
남의 카드를 빼앗거나, 무언가를 복사하거나, 카드의 종류와 능력치를 바꾸거나, 눕히고 세우고, 희생시키는 줄을 모은 묶음(control-copy-change)의 첫째 부분이다. 묶음 17개, 3,744줄을 모두 읽었다. 숫자나 색만 다른 카드는 읽기 전에 이미 한 줄로 합쳐져 있었다. 카드 한 장의 글이 여러 줄로 나뉘어 있어, 여기 적힌 것이 그 카드의 전부가 아닐 수 있다. 선택지를 가진 카드는 선택지 한 줄만 보인 경우가 많다.

**빠진 것**
단순 능력치 강화, 평범한 파괴·회복, 특성만 나열한 줄은 계열마다 한 줄로 줄였다. 종족 이름만 다른 부대 강화도 한 줄로 묶었다. 규칙을 풀어 주는 안내문은 뺐다. 같은 게임의 다른 부분은 이 폴더의 다른 파일에 있다.

**읽는 법**
`이름 (종류, 대표 카드) · 조건 → 효과`. 이름은 이 자료에서 붙인 것이다. 종류는 카드 글로 짐작한 것이라 실제 분류와 다를 수 있다. "지속"과 "지속물"은 전장에 남아 계속 작용하는 카드, "주문"은 한 번 쓰고 끝나는 카드, "부착"은 다른 카드나 사람에게 붙는 카드, "계략"과 "아바타"와 "장소"는 덱과 따로 쓰는 특별한 카드다. "영영"은 턴이 끝나도 돌아오지 않는다는 뜻이다.

**기본 규칙**
두 명 이상이 각자 덱을 들고, 상대의 생명(보통 20)을 0으로 만들면 이긴다. 한 턴에 대지를 하나 놓을 수 있고, 대지를 눕혀 다섯 색의 자원을 얻어 카드를 쓴다. 눕힌(가로로 돌린) 카드는 다음 내 턴 시작에 다시 선다. 생물은 공격하면 눕고, 서 있는 생물만 막을 수 있다. 나온 턴의 생물은 "신속"이 없으면 공격하거나 자기를 눕히는 능력을 쓸 수 없다. 생물의 1/1, 4/4 같은 숫자는 공격력과 방어력이다. 받은 피해는 턴이 끝나면 사라지고, 방어력 이상 쌓이면 죽는다. 일부 주문과 능력은 상대 턴에도 끼어들어 쓸 수 있고, 발동한 주문은 상대가 대응한 뒤에 효과가 난다. 소유는 누구 덱의 카드인가이고, 지배는 지금 누가 부리는가다. 둘은 갈라질 수 있다. 희생은 지배하는 사람이 제 카드를 전장에서 버린 카드 더미로 보내는 것이라, 파괴되지 않는 카드도 막지 못한다. 유물은 색이 없는 경우가 많은 물건 카드, 탈것은 생물이 힘을 보태야 움직이는 유물이다. 플레인즈워커는 턴마다 능력 하나를 쓰는 동료 카드로, 충성도를 올리거나 써서 능력을 낸다. 전설은 같은 이름을 한 사람이 하나만 둘 수 있다. 지휘관은 일부 방식에서 덱을 대표하는 생물로, 전장 밖 대기 자리에서 되풀이해 쓴다. 군주는 한 명만 갖는 지위로, 그 사람을 전투로 때리면 빼앗는다. 도발된 생물은 공격해야 하고 가능하면 도발한 사람이 아닌 쪽을 친다. 단서와 음식은 자원을 내고 희생해 카드나 생명을 얻는 작은 유물이다. 재생은 파괴될 상황을 한 번 넘기는 것이다.

---

## 1. 플레이어의 행동 수나 종류를 제한한다

검색어: 행동 제한, 구금, 봉인, 능력 금지

- 한 차례 구금 (지속, Martial Law·Lyev Decree·Azorius Justiciar) · 내 턴 시작마다 상대 생물 하나가 → 다음 내 턴까지 공격, 방어, 능력 사용을 못 한다
- 지목한 한 사람이 서지 못함 (계략, Imprison This Insolent Wretch) · 고른 한 사람의 카드가 → 되돌리기 때 서지 않는다

## 2. 특정 행동을 하면 대가가 따른다

검색어: 행동 벌칙, 반응, 보복, 건드리면 벌, 주문 벌칙

- 쓰지 않은 대지에 벌 (생물, Stoneshaker Shaman) · 각자 턴 끝에 → 서 있는(쓰지 않은) 대지 하나를 희생한다. 자원을 남기지 않고 다 쓰게 된다
- 동료를 약하게 하지 않으면 생명 손실 (생물, Gutsplitter Gang) · 내 첫 주요 단계에 내 생물에게 약화 표시를 놓을 수 있고 → 안 하면 생명 3을 잃는다
- 상대에게 이득을 주는 대가 (생물, Erhnam Djinn) · 내 턴 시작마다 상대 생물 하나가 → 내가 숲을 가졌으면 막을 수 없는 능력을 얻는다. 싼 값의 큰 생물이 치르는 대가다
- 쓰지 않은 대지가 있으면 내 것도 (주문, Calming Verse) · 남의 지속물을 모두 부수고 → 내 대지가 하나라도 서 있으면 내 지속물도 모두 부순다. 대지를 다 눕히고 쓰게 된다
- 나를 건드리면 네 것도 부숨 (생물, Black Bolt, Inhuman King) · 상대가 이 생물을 대상으로 삼으면 → 그 상대의 대지 아닌 카드 하나를 부순다
- 내 생물을 건드리면 카드를 부숨 (생물, Scalelord Reckoner) · 상대가 내 용을 대상으로 삼으면 → 그 상대의 대지 아닌 카드 하나를 부순다
- 상대가 특정 대지를 쓸 때마다 회복 (지속, Lifetap·Roots of Life·Thoughtleech) · 상대가 정해진 종류의 대지를 눕힐 때마다 → 내가 생명을 얻는다
- 건드린 것은 무엇이든 파괴 (생물, Horobi, Death's Wail) · 놓인 동안 어떤 생물이든 주문이나 능력의 대상이 되면 → 부서진다. 싼 능력 하나하나가 제거가 되고 강화 주문은 쓸 수 없다
- 생물이 나오면 주인이 희생 (지속, Tainted Aether) · 놓인 동안 누구든 생물을 내면 → 그 주인이 생물이나 대지를 하나 희생한다
- 누가 주문을 쓰든 내 생물을 바침 (생물, Desecration Elemental) · 주문이 쓰일 때마다 → 내 생물을 하나 희생한다. 상대가 싼 주문으로 괴롭힌다
- 누가 주문을 쓰든 눕는 생물 (생물, Ogre Recluse) · 주문이 쓰일 때마다 → 눕는다
- 같은 색을 놓으면 하나를 바침 (지속, Nature's Wrath) · 섬이나 파란 카드, 늪이나 검은 카드를 놓은 사람은 → 같은 부류 하나를 희생한다. 그 색 덱은 더 늘지 못한다
- 내 것을 부수면 네 것도 (지속, Karmic Justice) · 상대가 생물 아닌 내 카드를 부수면 → 그 상대의 카드 하나를 내가 골라 부순다
- 생물이 나오면 주인이 생명을 잃음 (생물, Poisonbelly Ogre) · 누구든 다른 생물을 내면 → 그 주인이 생명 1을 잃는다
- 누울 때 상대가 이득 (생물, Soldevi Steam Beast) · 이 생물이 눕혀질 때마다 → 상대가 생명 2를 얻는다
- 나를 건드리면 벌 (생물·지속, Ashenmoor Liege·Lava Runner·Forsaken Wastes) · 이 카드를 대상으로 삼은 사람은 → 생명을 4나 5 잃거나 대지를 희생한다
- 나를 건드리면 내가 손해 (생물, Tethered Skirge) · 이 생물이 대상이 될 때마다 → 내가 생명 1을 잃는다

## 3. 누가 공격하고 막을 수 있는지, 누구와 싸우는지를 바꾼다

검색어: 공격, 방어, 맞싸움, 도발, 공격한 턴에만, 분신 공격

- 공격한 턴에 한 번만 쓰는 능력 (생물, Arni Brokenbrow·Eradicator Valkyrie·Battershield Warrior) · 이 턴에 이 생물이 공격했다면 → 자원을 내고 한 번만 능력을 쓴다. 위험을 감수한 턴에만 보상이 열린다
- 내 생물과 적 생물의 맞싸움 (주문, Tail Swipe·Blizzard Brawl·Joust) · 둘을 골라 서로 공격력만큼 피해를 준다 → 주요 단계에 썼거나 눈 카드가 셋이거나 특정 종족이면 내 쪽이 먼저 강해진다
- 공격 턴 능력을 두 번 (생물, Birgi, God of Storytelling) · 놓인 동안 → 공격한 턴에 한 번만 쓰던 능력을 한 턴에 두 번 쓴다
- 나보다 약한 상대 생물을 도발 (생물, Baeloth Barrityl, Entertainer·The Master, Mesmerist) · 놓인 동안 → 공격력이 나보다 낮은 상대 생물은 매 전투 공격해야 하고 가능하면 나 아닌 쪽을 친다
- 공격하면 상대마다 분신이 나감 (주문, Corporeal Projection·Legion Loyalty) · 이 능력을 가진 생물이 한 상대를 공격하면 → 다른 상대마다 같은 분신이 나와 함께 공격하고 전투 뒤 사라진다
- 내 생물끼리 한판 붙이기 (주문, Titanic Brawl·Epic Confrontation·Chelonian Tackle) · 내 생물과 상대 생물이 → 서로 공격력만큼 피해를 준다. 붙기 전에 한쪽을 키워 주는 것이 많다
- 무리해서 공격할 때마다 (생물, Trueheart Twins·Vizier of the True) · 다음 차례에 서지 못하는 대가로 무리해 공격할 때마다 → 부대가 강해지거나 상대 생물이 눕는다
- 나올 때마다 맞싸움 (생물, Gruul Ragebeast·Thorn Mammoth·Slinza, the Spiked Stampede) · 자기나 다른 내 생물이 나올 때마다 → 그 생물이나 이 생물이 상대 생물과 싸운다. 생물 하나하나가 제거를 겸한다
- 전설끼리 무리 짓기 (대지, Unholy Citadel·Seafarer's Quay·Cathedral of Serra) · 놓인 동안 → 정해진 색의 내 전설 생물이 다른 전설과 한 무리로 싸울 수 있다

## 4. 카드를 눕히고 세우는 것을 다룬다

검색어: 눕히기, 세우기, 탭, 언탭, 묶기, 되돌리기, 재사용, 동료를 눕히는 비용

- 모두의 턴마다 다시 섬 (장소, Horizon Boughs) · 놓인 동안 → 누구의 턴이든 되돌리기 때 모든 카드가 선다. 내 턴에 쓰고도 상대 턴에 또 쓸 수 있다
- 상대 것은 누워서 나옴 (지속, Blind Obedience·Kismet·Manglehorn) · 놓인 동안 → 상대의 생물, 유물, 대지가 누운 채 나와 그 턴에 못 쓴다. 갑작스러운 공격과 방어를 한 박자 늦춘다
- 돈 낸 만큼만 다시 섬 (지속, Magnetic Mountain·Mudslide·Dream Tides) · 특정 생물은 그냥은 서지 않고 → 주인이 턴 시작에 마리당 자원을 내야 다시 선다. 공격할지, 자원을 아낄지 저울질한다
- 턴마다 대지 하나만 세움 (생물, Hokori, Dust Drinker) · 각자 턴 시작에 → 대지를 하나만 세운다
- 선 것과 누운 것이 뒤바뀜 (유물, Sands of Time) · 각자 턴 시작에 → 누운 유물·생물·대지는 서고 서 있던 것은 눕는다. 상대 턴에 미리 눕혀 두어야 내 턴에 쓸 수 있다
- 매 턴 모든 생물과 대지를 세움 (지속, Awakening) · 누구의 턴이든 시작에 → 생물과 대지가 모두 선다
- 매 턴 하나를 눕히거나 세움 (생물, Tidal Force) · 누구의 턴이든 시작에 → 아무 카드 하나를 골라 눕히거나 세운다
- 누운 카드 수가 보상 (생물·유물, Throne of the God-Pharaoh·Dragonscale General·Lydia Frye) · 내 턴 끝에 누워 있는 내 생물 수만큼 → 상대가 생명을 잃거나, 가장 약한 내 생물이 커지거나, 덱 위를 살핀다. 공격하고 남은 뒤끝까지 쓰인다
- 누운 생물이 둘 이상이면 (생물, Flight-Deck Coordinator·Thendar, the Overminer) · 내 턴 끝에 누운 내 생물이 둘 이상이면 → 생명을 얻거나 상대 대지를 부순다
- 턴 끝에 섰는지 누웠는지로 갈림 (생물, Nim Abomination·Sphinx Sovereign) · 내 턴 끝에 서 있느냐 누웠느냐에 따라 → 생명을 잃거나, 나의 회복과 상대의 손실이 갈린다. 공격했는지에 따라 결과가 정해진다
- 턴 끝에 다시 세움 (지속·생물, Wilderness Reclamation·Unstoppable Plan·Veteran Beastrider·Voltaic Servant) · 내 턴 끝에 → 내 대지, 생물, 유물이 다시 선다. 내 턴에 다 쓰고도 상대 턴에 대응하거나 막을 수 있다
- 누워 있으면 이득 (생물·지속, Amber-Plate Ainok·Pursued by Something·Defiant Survivor) · 전투 뒤 주요 단계에 이 생물이나 내 생물 하나가 누워 있으면 → 커지거나 새 생물이 생긴다. 살아남을 공격을 하게 한다
- 턴 시작마다 하나 눕힘 (생물, Harrier Griffin) · 내 턴 시작에 → 생물 하나를 눕힌다. 상대가 없으면 내 것을 골라야 한다
- 값을 내야 서는 카드 (생물·유물, Brass Man·Mana Vault·Leviathan) · 저절로 서지 않고 → 내 턴 시작에 자원을 내거나 대지를 희생해야 선다. 한 번 쓸 때마다 다음 값을 계산한다
- 상대 것을 세워 주고 내 것을 세움 (생물, Soldevi Golem) · 내 턴 시작에 상대의 누운 생물을 세우면 → 이 생물도 선다
- 종류를 골라 모두 눕히거나 세움 (주문, Turnabout) · 유물·생물·대지 가운데 하나를 골라 → 한 사람의 그 종류를 모두 눕히거나 모두 세운다. 상대 자원을 막거나 내 자원을 두 번 쓴다
- 동료와 함께 눕혀 쓰는 능력 (생물, Spawnbinder Mage·Zulaport Chainmage) · 자기와 서 있는 동료 한 명을 함께 눕히면 → 눕히기, 생명 흡수, 회복을 한다
- 다음 차례에 못 섬 (주문, Exhaustion·Misstep) · 쓰면 → 상대의 생물(과 대지)이 다음 되돌리기 때 서지 않는다. 한 턴을 벌어 준다
- 생물이 저절로 서지 않음 (지속, Intruder Alarm·Marble Titan·An-Zerrin Ruins) · 놓인 동안 → 모든 생물, 또는 힘이 센·약한·나는·특정 종족 생물이 서지 않는다. 걸리지 않는 생물로 덱을 짜 나만 움직인다
- 강화하며 다시 세움 (주문, Tenacity·Rally to Battle·Zealous Display) · 쓰면 → 내 생물이 강해지고 모두 선다. 공격한 뒤 막을 수도 있다. 내 턴이 아닐 때만 세우는 것도 있다
- 누워 있는 것만 파괴 (주문, Don't Move·Aerial Assault) · 쓰면 → 누운 생물을 부순다. Don't Move는 다음 내 턴까지 새로 눕는 생물도 부숴 공격을 막는다
- 서 있는 것만 파괴 (주문, Asphyxiate) · 쓰면 → 눕지 않은 생물 하나를 부순다. 상대는 미리 공격해 피한다
- 함께 눕고 함께 못 섬 (생물, Dragon Turtle) · 나올 때 → 자기와 상대 생물 하나가 함께 눕고 다음 차례에도 서지 않는다
- 특정 대지는 서서 나옴 (대지, Gond Gate) · 놓인 동안 → 누워서 나오던 내 관문이 선 채 나온다
- 대지 아닌 것이 서지 않음 (지속, Embargo·Crackdown) · 놓인 동안 → 대지 아닌 모든 카드, 또는 센 비백색 생물이 서지 않는다. 한 번 쓰면 끝인 셈이다
- 눕고 선 것에 따라 다른 보너스 (생물, Plargg, Dean of Chaos·Saryth, the Viper's Fang·Adept Watershaper) · 놓인 동안 → 누운 동료는 공격력·치명타·파괴 불가를, 서 있는 동료는 방어력·보호를 얻는다. 공격 나간 쪽과 남은 쪽이 모두 이득이다
- 모두의 되돌리기를 멈춤 (지속, Mist of Stagnation) · 놓인 동안 → 누구의 카드도 저절로 서지 않는다
- 색을 나누는 것끼리 다시 섬 (주문, Rally the Righteous) · 생물 하나를 고르면 → 그것과 색이 겹치는 생물이 모두 다시 서고 강해진다
- 서 있는 유물을 눕힌 만큼 생명 깎기 (생물, Necron Overlord) · 서 있는 내 유물 여러 개를 눕히면 → 그 수만큼 상대가 생명을 잃는다
- 선 것과 누운 것을 한꺼번에 뒤집음 (주문, Breaking Wave) · 쓰면 → 누운 생물은 서고 선 생물은 눕는다. 내가 공격한 뒤 쓰면 상대만 묶인다
- 한꺼번에 눕히기 (주문, Ensnare·Sleep·Thoughtweft Gambit·Blinding Light·Riptide) · 쓰면 → 상대 생물 전부, 비행 아닌 것, 특정 색 아닌 것 등이 눕는다. 막을 생물을 치워 마지막 공격을 하거나 상대 공격을 넘긴다
- 하나나 둘을 눕히기 (주문, Pressure Point·Will of the Naga·Feeling of Dread) · 쓰면 → 생물 한둘이 눕고, 어떤 것은 다음 차례에도 서지 않는다
- 눕히고 유물이면 파괴 (주문, Topple the Statue) · 아무 카드나 눕히고 → 그것이 유물이었으면 부순다
- 동료를 눕히는 것이 비용 (지속·생물, Opposition·Earthcraft·Clock of Omens·Diversionary Tactics) · 자원 대신 서 있는 내 생물이나 유물을 눕히면 → 상대 것을 눕히거나 대지·유물을 다시 세운다. 갓 나와 공격 못 하는 생물도 바로 쓸모가 있다
- 같은 종족 여럿을 눕혀 큰 효과 (생물, Captivating Vampire·Gilt-Leaf Archdruid·Inalla, Archmage Ritualist) · 서 있는 같은 종족 다섯이나 일곱을 눕히면 → 생물이나 상대 대지 전부를 영영 빼앗거나 생명을 크게 깎는다. 머릿수를 채우는 게 목표가 된다
- 눕힌 동료의 힘을 받음 (생물, Impelled Giant·Mossbridge Troll·Keldon Battlewagon) · 서 있는 동료를 눕히면 → 그 공격력만큼, 또는 합이 10을 넘으면 +20/+20으로 턴 끝까지 커진다
- 눕힌 수만큼 회복 (주문, Marshaling the Troops) · 서 있는 내 생물을 원하는 만큼 눕히면 → 하나마다 생명 4를 얻는다
- 동료를 눕혀 자기를 다시 세움 (생물·유물, Benthicore·Altar Golem·Honor-Worn Shaku) · 특정 종족이나 생물 여럿을 눕히면 → 이 카드가 다시 선다
- 강화하고 다시 세움 하나짜리 (주문, Witch's Web·Vault Skyward·Magic Damper) · 생물 하나가 강해지며 선다 → 공격한 뒤 갑자기 막거나, 눕히는 능력을 두 번 쓴다
- 눕힌 유물 수만큼 손실 (주문, Burden of Greed) · 쓰면 → 고른 사람이 누운 자기 유물 수만큼 생명을 잃는다
- 저절로는 안 서는 카드 (유물·생물·대지, Basalt Monolith·Battered Golem·Forsaken City) · 되돌리기 때 서지 않아 → 다른 방법으로 세워야 다시 쓴다. 세워 주는 수단과 짝을 짓는다
- 상대가 많을 때만 못 서는 생물 (생물, Walking Dream) · 상대 한 명이 생물을 둘 이상 가졌으면 → 이 생물이 서지 않는다
- 누울 때 돈을 낸 만큼 고름 (생물, Hawkeye, Master Marksman) · 눕혀질 때마다 자원을 세 번까지 내고 → 낸 횟수만큼 효과를 고른다
- 남의 턴마다 내 것이 다시 섬 (생물·유물, Seedborn Muse·Unwinding Clock·Drumbellower) · 놓인 동안 다른 사람의 되돌리기 때에도 → 내 카드 전부나 유물, 생물이 선다. 내 턴에 다 쓰고도 매 턴 자원과 방어수가 생긴다
- 한꺼번에 다시 세움 (주문, Mobilize·Dramatic Reversal·Reset) · 쓰면 → 내 생물, 대지, 대지 아닌 것이 모두 선다. 그 턴에 한 번 더 쓴다
- 모두가 서로 눕힐 수 있는 턴 (주문, Shoving Match) · 쓰면 → 턴 끝까지 모든 생물이 자기를 눕혀 다른 생물을 눕히는 능력을 갖는다
- 한 종족을 묻어 두고 상대 대지를 눕힘 (생물, Mistbind Clique) · 나올 때 내 요정 하나를 잠시 치우면 → 고른 사람의 대지가 모두 눕는다. 상대 턴 시작에 내면 그 턴 자원이 막힌다
- 나올 때 여럿 눕힘 (생물, Tempest Caller·Subjugator Angel·Gulf Squid·Timbermare) · 나올 때 → 상대 생물 전부, 한 사람의 대지 전부, 자기 뺀 모든 생물이 눕는다. 나온 턴이 총공격 때다
- 나오며 내 대지가 모두 누움 (생물, Silt Crawler) · 나올 때 → 내 대지가 다 누워 그 턴에 더 못 쓴다
- 나올 때 하나 눕혀 묶음 (생물, Watertrap Weaver·Harrier Strix·Stensia Innkeeper) · 나올 때 → 상대 생물이나 대지 하나가 눕고 다음 차례에도 서지 않기도 한다
- 나올 때 내 부대를 다시 세움 (생물, Village Bell-Ringer·Corridor Monitor·Breaching Hippocamp) · 나올 때 → 내 생물 하나나 전부가 선다. 갑자기 막거나 능력을 다시 쓴다
- 나올 때 서 있는 만큼 눕혀 회복 (생물, Jaddi Lifestrider) · 나올 때 내 생물을 원하는 만큼 눕히면 → 하나마다 생명 2를 얻는다
- 생물이 나올 때마다 모두 섬 (지속, Intruder Alarm) · 놓인 동안 생물은 저절로 서지 않지만 → 생물이 하나 나올 때마다 전부 선다. 눕혀서 생물을 만드는 카드와 끝없이 이어진다
- 처음 누울 때 도로 섬 (생물, Captain America, Living Legend) · 내 턴에 내 생물이 그 턴 처음 누우면 → 다시 선다. 능력을 한 번 더 쓰거나 공격하고도 지킨다
- 누워 나온 것을 바로 세움 (유물, Amulet of Vigor) · 놓인 동안 내 것이 누운 채 나오면 → 바로 선다. 느린 대신 센 대지의 약점을 없앤다
- 내 것이 설 때마다 커짐 (생물, Wake Thrasher) · 내 카드가 하나 설 때마다 → 턴 끝까지 +1/+1이다. 되돌리기 때 여럿이 함께 서면 크게 자란다
- 상대가 나를 노리면 섬 (생물, Dormant Gomazoa) · 저절로 서지 않지만 → 내가 주문의 대상이 되면 선다. 스스로 나를 대상으로 하기도 한다
- 상대 생물을 눕힐 때마다 (생물, Hylda of the Icy Crown·Icewrought Sentry) · 서 있는 상대 생물을 내가 눕힐 때마다 → 값을 내고 효과를 고르거나 이 생물이 커진다
- 다시 서면 모험이 나아감 (유물, Immovable Rod) · 다시 설 때마다 → 던전을 한 칸 나아간다. 일부러 눕혀 둔 채 유지하기도 한다
- 일부러 안 세울 수 있음 (대지·생물·유물, Bottomless Vault) · 되돌리기 때 → 눕힌 채 둘 수 있다. 누워 있는 동안 이어지는 효과를 지킬 때 쓴다
- 눕히거나 세우거나 고름 (주문, Jolt·Toils of Night and Day) · 쓰면 → 카드 한둘을 눕힐지 세울지 그때 정한다. 공격수를 막는 데도 자원을 더 얻는 데도 쓴다
- 동료가 매 턴 눕히고 세움 (플레인즈워커, Teferi, Who Slows the Sunset·Ral Zarek·Tamiyo, the Moon Sage·Garruk Wildspeaker) · 충성도를 올리며 → 내 대지나 생물은 세우고 상대 것은 눕혀 다음 차례까지 묶는다. 대지를 세우면 동료를 낸 턴에도 다른 것을 쓴다
- 턴마다 하나 눕히는 도구 (유물·생물·대지, Icy Manipulator·Rishadan Port) · 자원 하나를 내고 눕히면 → 카드 하나를 눕힌다. 상대 턴 시작에 대지를 눕혀 자원을 말리거나 공격수를 묶는다
- 턴마다 하나 세우는 도구 (유물·생물, Voltaic Key·Formidable Speaker·Patriar's Seal·Jandor's Saddlebags) · 자원 하나를 내고 눕히면 → 다른 유물이나 생물이 다시 선다. 눕혀서 센 효과를 내는 카드와 짝을 짓는다
- 값을 내면 묶임 (부착, Burden of Guilt) · 자원 하나를 낼 때마다 → 붙은 생물을 눕힌다. 막으려는 턴마다 값을 낸다
- 한 턴 세 번 쓰면 덤 (생물, Inner-Flame Igniter) · 자원을 내면 부대 공격력이 오르고 → 같은 턴 세 번째에는 먼저 때리는 능력까지 준다
- 같은 종족을 눕힌 수까지 파괴 (생물, Aryel, Knight of Windgrace) · 자신과 서 있는 기사 여럿을 눕히면 → 공격력이 그 수 이하인 생물을 부순다
- 눕히기만 하는 생물 (생물, Errant Doomsayers·Ballynock Trapper·Relic Barrier) · 자기를 눕히면 → 상대 생물이나 유물을 눕힌다. 작은 것만 되는 것도 있다. 매 턴 하나씩 묶는다
- 세우기만 하는 생물 (생물, Ioreth of the Healing House·Arbor Elf·Blossom Dryad·Fatestitcher) · 자기를 눕히면 → 다른 카드나 대지가 다시 선다. 자원을 많이 내는 대지에 쓸수록 좋다
- 낸 만큼 눕히거나 세우기 (유물·생물, Mishra's Helix·Magus of the Candelabra·Synod Artificer) · 자원을 더 낼수록 → 그 수만큼 대지나 유물을 눕히거나 세운다. 상대 턴 시작에 대지를 눕히면 아무것도 못 쓴다
- 제 분신이 있으면 못 서는 생물 (생물, Alirios, Enraptured) · 특정 종족(분신)이 있는 동안 → 서지 않는다. 분신을 써 없애야 움직인다

## 5. 피해를 막거나 영향을 받지 않는다

검색어: 보호, 대상 불가, 파괴 불가, 잠시 사라지기, 페이즈 아웃, 와드, 보호 해제

- 잠시 전장에서 사라져 피하기 (주문, Gallifrey Falls·Clever Concealment) · 내 것 여러 개를 골라 → 다음 내 턴까지 없는 것으로 친다. 모두를 쓸어버리는 효과를 피한다
- 내 카드 전체 보호 (지속, Fountain Watch·Padeem, Consul of Innovation·Darksteel Forge) · 놓인 동안 → 내 유물 등이 대상이 되지 않거나 파괴되지 않는다
- 건드리면 값을 내야 함 (생물·지속, Elder Owyn Lyons·Winter, Cursed Rider·Radagast, Wizard of Wilds) · 상대가 내 유물 등을 대상으로 삼으면 → 자원이나 생명을 더 내지 않는 한 그 효과가 무효가 된다
- 나온 턴만 숨는다 (플레인즈워커·생물, Kaito Shizuki·Crystal Golem) · 내 턴 끝에(Kaito는 나온 턴에만) → 다음 내 턴까지 사라져 상대 턴에 맞지 않는다
- 상대의 보호를 지움 (지속·유물, Nowhere to Run·Glaring Spotlight) · 놓인 동안 → 대상으로 삼을 수 없던 상대 생물도 지목할 수 있고 추가 값도 물지 않는다
- 자기 색에게 안 잡힘 (생물, Tam, Mindful First-Year) · 놓인 동안 → 다른 내 생물은 자기가 가진 색의 효과에 대상이 되지 않는다
- 전장 전체가 깜빡임 (아바타, Frenetic Efreet Avatar) · 게임 내내 → 내 카드가 내 턴마다 번갈아 사라졌다 나타난다
- 여럿을 다듬고 원하면 숨김 (주문, Change of Plans) · 내 생물 여럿이 카드를 바꿔 뽑고 → 그중 원하는 것을 잠시 사라지게 한다
- 상대의 파괴 불가를 지움 (주문, Exterminatus) · 쓰면 → 상대 카드의 파괴되지 않는 성질이 턴 끝까지 사라진다
- 나 말고 전부 보호 (지속·생물, Privileged Position·The Walls of Ba Sing Se·Avacyn's Memorial) · 놓인 동안 → 이 카드를 뺀 내 것 모두가 대상이 되지 않거나 파괴되지 않는다. 상대는 이 카드부터 치워야 한다
- 건드리면 제 카드를 희생해야 함 (생물, Mishra, Tamer of Mak Fawa) · 상대가 내 카드를 대상으로 삼으면 → 자기 카드 하나를 희생하지 않는 한 무효가 된다
- 나보다 약한 동료만 지킴 (생물, Lena, Selfless Champion) · 희생하면 → 이 생물보다 공격력이 낮은 내 생물들이 파괴되지 않는다. 자신을 키워 둘수록 더 많이 덮는다
- 사라진 것과 있는 것이 자리를 바꿈 (주문, Time and Tide) · 쓰면 → 사라져 있던 생물은 돌아오고 깜빡이는 능력을 가진 생물은 사라진다
- 누운 동안 안전 (장소·지속, Lost in the Maze) · 놓인 동안 → 누워 있는 내 생물은 대상이 되지 않는다. 공격 뒤가 안전하다
- 하나를 잠시 없는 것으로 (주문, Reality Ripple) · 쓰면 → 유물·생물·대지 하나가 주인의 다음 턴까지 사라진다. 내 것을 구하거나 상대 것을 한 차례 치운다
- 값을 내고 스스로 숨음 (생물, Blink Dog) · 자원을 내면 → 내 다음 턴까지 사라져 제거를 피한다
- 원하는 만큼 숨김 (주문, March of Swirling Mist) · 낸 만큼 생물을 골라 → 잠시 사라지게 한다. 내 것을 지키거나 상대 방어수를 치운다
- 주사위가 낮게 나올 때까지 사라짐 (놀이기구, Ferris Wheel) · 생물 하나가 사라지고 → 놀이기구를 들르는 주사위에서 3 이하가 나와야 돌아온다
- 건드리려면 제물이 필요 (생물, Vein Ripper·Valgavoth, Terror Eater·Ygra, Eater of All) · 상대가 이 생물을 대상으로 삼으면 → 생물 하나나 카드 셋, 음식 등을 희생하지 않는 한 무효가 된다
- 나올 때 종족을 불러 보호 (생물, Selfless Safewright) · 나올 때 종족을 고르면 → 그 종족의 다른 내 카드가 이번 턴 대상이 되지 않고 파괴되지 않는다. 상대의 전체 제거에 맞춰 낸다
- 나올 때 동료를 숨김 (생물, Guardian of Faith) · 나올 때 → 내 다른 생물을 원하는 만큼 잠시 사라지게 한다
- 나올 때 자기와 동료를 함께 숨김 (탈것, U.S.S. Defiant, Mirror Migrant) · 나올 때 → 이 카드와 내 생물 하나가 다음 내 턴까지 사라진다
- 고른 다섯만 빼고 모두 사라짐 (생물, Disciple of Caelus Nin) · 나올 때 각자 다섯 장까지 고르고 → 이 생물을 뺀 나머지는 각자 다음 차례까지 없는 것이 된다
- 나올 때 하나를 사라지게 (대지, Talon Gates of Madara) · 나올 때 → 생물 하나가 잠시 사라진다. 대지 놓기에 덤으로 붙은 보호다
- 건드리면 잠시 치워 피함 (생물, Monk Gyatso) · 내 다른 생물이 주문의 대상이 되면 → 그 생물을 잠시 추방해 피하고 나중에 싼값에 다시 쓴다
- 건드리면 잠시 사라짐 (생물, King of the Oathbreakers) · 내 영혼 종족이 주문의 대상이 되면 → 다음 내 턴까지 사라져 피한다. 내 강화 주문도 헛된다
- 돌아오면 다른 것을 사라지게 함 (생물, Shimmering Efreet) · 턴마다 깜빡이는 이 생물이 돌아올 때 → 다른 생물 하나가 사라진다
- 나까지 보호 (지속·주문·계략, Sigarda, Heron's Grace·Lazotep Plating·I Am Untouchable) · 놓인 동안이나 턴 끝까지 → 내 카드와 나 자신이 대상이 되지 않는다. 손을 버리게 하거나 희생시키는 주문도 막는다
- 동료끼리 번갈아 숨김 (플레인즈워커, Vronos, Masked Inquisitor) · 충성도를 올리면 → 다른 내 플레인즈워커 둘이 턴 끝에 사라져 상대 턴에 공격받지 않는다
- 값을 내고 상대의 보호를 벗김 (대지·탈것, Detection Tower·The Fire Nation Drill) · 자원 하나를 내면 → 턴 끝까지 상대 카드가 대상 지정과 파괴를 피하지 못한다
- 턴마다 하나 숨김 (유물, Haystack) · 자원을 내고 눕히면 → 내 생물 하나가 다음 내 턴까지 사라져 제거를 피한다
- 보호를 한 사람에게만 풂 (생물, Autumn Willow) · 자원 하나를 내면 → 고른 사람만 이 생물을 대상으로 삼을 수 있다. 나만 풀어 강화한다
- 숨는 대신 묶임 (생물, Homarid Warrior) · 자원 하나를 내면 → 턴 끝까지 대상이 되지 않지만 눕고 다음 차례에도 서지 않는다
- 숨는 것이 선택지 가운데 하나 (주문·생물, Sapphire Charm·Brokers Confluence·Vision, Synthezoid Avenger) · 고르면 → 생물이 잠시 사라진다. 내 것 보호와 상대 방어수 치우기에 모두 쓴다
- 작아지는 대신 숨음 (주문, Secret Identity) · 고르면 → 내 생물이 턴 끝까지 1/1 시민이 되어 대상이 되지 않는다

## 6. 파괴하거나, 파괴될 때 벌어질 일을 바꾼다

검색어: 파괴, 전체 파괴, 조건부 제거, 재생, 되살아남

- 턴 끝 재등장 (주문, Lae'zel's Acrobatics) · 내보낸 카드를 → 그 턴 끝에 주인 밑으로 되돌린다. 나올 때 효과를 다시 쓴다
- 기준 생물보다 약한 것 모두 파괴 (주문, Mandate of Abaddon) · 내 생물 하나를 고르면 → 그보다 공격력이 낮은 생물이 모두 부서진다. 같거나 큰 것은 남는다
- 모두 파괴하고 뒤끝이 붙음 (주문, Deadly Tempest·Kaya's Wrath·Bontu's Last Reckoning) · 생물을 모두 부수고 → 잃은 수만큼 각자 생명을 잃거나, 내가 회복하거나, 다음 턴 내 대지가 서지 않는다
- 한쪽만 쓸어버림 (주문, In Garruk's Wake·Ruinous Ultimatum) · 쓰면 → 내 것이 아닌 생물이나 대지 아닌 것만 모두 부서진다
- 부수고 상대에게 위로를 줌 (주문, Nature's Claim·Fateful Absence·Unwanted Remake) · 싸게 하나를 부수는 대신 → 그 주인이 생명, 단서, 새 생물을 받는다
- 부수고 주인에게 추가 손실 (주문, Phthisis·Flesh Allergy·Public Execution) · 하나를 부수고 → 주인이 그 생물의 능력치나 이번 턴 죽은 수만큼 생명을 잃거나 나머지 생물이 약해진다
- 특정 인물에게 더 아픈 제거 (주문, Liliana's Defeat·Feast of Worms) · 정해진 색의 카드를 부수고 → 특정 인물이면 주인이 생명을 잃고, 전설 대지였으면 대지를 하나 더 희생한다
- 전부 부수고 가장 많던 사람에게 단서 (주문, No Witnesses) · 생물이 가장 많은 사람이 단서를 얻고 → 생물이 모두 부서진다
- 스스로 희생해 동료를 지킴 (생물·유물, Selfless Spirit·Boromir, Warden of the Tower) · 자기를 희생하면 → 내 생물 전부나 하나가 턴 끝까지 파괴되지 않는다. 전장에 있기만 해도 상대가 전체 제거를 망설인다
- 미리 깔아 둔 제거 (생물·지속, Seal of Primordium·Fulminator Mage·Daraja Griffin·Qasali Pridemage) · 자원 없이 자기를 희생하면 → 정해진 종류 하나를 부순다. 값을 미리 치러 두고 눈에 보이는 위협으로 남긴다
- 희생해서 파괴를 한 번 넘겨 줌 (생물·유물·부착, Welding Jar·Vigilant Martyr·Full Moon's Rise) · 자기를 희생하면 → 고른 카드나 종족 전체가 이번 턴 파괴될 상황을 한 번 버틴다
- 둘만 살리고 전부 파괴 (주문, Fated Clash) · 내 생물 하나와 상대 생물 하나가 파괴되지 않게 된 뒤 → 생물이 모두 부서진다. 일대일만 남는다
- 나오는 생물을 노리는 덫 (지속, Grave Peril) · 검지 않은 생물이 나오면 → 이 카드를 희생하고 그 생물을 부순다. 내 것에도 걸린다
- 나올 때 조건에 맞는 것 파괴 (생물, Elektra, Daughter of the Hand·Meteor Golem·Obsidian Charmaw·Patron of the Vein) · 나올 때 → 상대의 정해진 종류(힘 3 이하, 특수 대지, 누운 생물 등) 하나를 부순다
- 나올 때 누운 상대 생물 모두 파괴 (생물, Ob Nixilis, the Ascended) · 나올 때 → 상대의 누운 생물이 모두 부서지고 그 수만큼 생명을 얻는다. 공격을 받은 다음이 노릴 때다
- 사람마다 약한 것 하나씩만 남김 (유물, Unstable Glyphbridge) · 손에서 써서 나오면 사람마다 공격력 2 이하 생물 하나를 내가 고르고 → 나머지 생물은 모두 부순다
- 선 것만 또는 누운 것만 모두 파괴 (주문, Split Up·Cloud's Limit Break) · 고른 상태의 생물이 → 모두(또는 주인마다 하나씩) 부서진다. 공격 직후인지 막기 전인지로 고른다

## 7. 카드의 능력치나 능력을 망가뜨린다

검색어: 약화, 능력 상실, 영구 약화, 기본 능력치, 건드리면 희생

- 내가 가진 수만큼 전체 약화 (주문, Mutilate·Battle of Wolf 359·Dead of Winter) · 쓰면 → 내가 가진 늪, 유물 생물, 눈 카드 수만큼 모든(또는 그 종류가 아닌) 생물의 공격력·방어력이 턴 끝까지 준다. 한 종류로 덱을 모으면 내 것은 살고 남만 죽는다
- 희생한 생물의 힘만큼 전체 약화 (주문, Ichor Explosion) · 생물 하나를 바치면 → 그 공격력만큼 모든 생물이 턴 끝까지 약해진다
- 영구 약화 (생물, Penregon Besieged) · 내 턴 끝마다 상대의 가장 약한 생물 하나가 → 어디로 가든 계속 -1/-1인 채로 남는다
- 고른 종족만 약화 (생물, Plague Engineer) · 나올 때 종족을 고르면 → 상대의 그 종족 생물이 모두 약해진다. 1/1 병사 떼는 바로 죽는다
- 상대 전체를 이번 턴 약화 (주문, Arms of Hadar·Neutralize the Guards) · 쓰면 → 상대 생물 모두의 능력치가 턴 끝까지 준다
- 대가로 내 생물이 약해짐 (지속, Heartless Summoning) · 놓인 동안 → 내 생물이 모두 -1/-1이다
- 한쪽은 깎고 한쪽은 올림 (지속, Flowstone Surge) · 놓인 동안 → 내 생물은 공격력이 오르고 방어력이 준다
- 상대 전체의 능력치를 바닥으로 (주문·생물, Flatline·Maha, Its Feathers Night) · 턴 끝까지 또는 놓인 동안 → 상대 생물의 기본 능력치가 0/1이 되거나 방어력이 1이 된다. 아주 작은 피해로도 쓸린다
- 건드리면 사라지는 환영 (지속, Dismiss into Dream) · 놓인 동안 → 상대 생물은 주문이나 능력의 대상이 되기만 해도 희생된다. 아무 싼 효과나 제거가 된다
- 한 종족만 비켜 가는 전체 약화 (주문, Olivia's Wrath) · 쓰면 → 흡혈귀가 아닌 모두가 내 흡혈귀 수만큼 약해진다
- 나만 크고 나머지는 약해짐 (생물, Vampirism) · 놓인 동안 → 다른 내 생물이 모두 -1/-1이다
- 희생해서 하나씩 약화 (생물, Phyrexian Plaguelord·Deathspore Thallid) · 생물을 희생할 때마다 → 고른 생물이 -1/-1이 된다. 희생감 수만큼 큰 것도 죽인다
- 희생한 방어력만큼 전체 약화 (주문, Tip the Scales) · 생물 하나를 바치면 → 그 방어력만큼 모두가 약해진다. 막기만 하던 벽이 최고의 제물이다
- 영영 서지 못하게 되는 생물 (주문, Ethereal Grasp) · 눕힌 생물이 어디로 가든 계속 → 저절로 서지 못하고 주인이 비싼 값을 내야만 선다
- 계속 병드는 저주 (주문, Sewer Plague·Shattering Finale·Baffling Defenses) · 생물이 → 매 턴 조금씩, 또는 한 번에 영구히 약해진다. 손으로 돌아가도 남는다
- 능력을 지우고 작은 동물로 (주문, Turn to Frog·Polymorphist's Jest·Sudden Spoiling) · 쓰면 → 상대 생물 하나나 전부가 턴 끝까지 능력을 잃고 1/1 개구리 등이 된다. 강화 하나에 기댄 큰 생물이 전투에서 죽는다
- 한 사람의 생물을 한 바퀴 동안 1/1로 (주문, Mass Diminish) · 쓰면 → 다음 내 턴까지 고른 사람의 생물이 모두 기본 1/1이 된다
- 나올 때 한 사람의 생물을 모두 무력화 (생물, Curious Colossus) · 나올 때 → 고른 상대의 생물이 모두 영영 능력을 잃고 1/1 겁쟁이가 된다
- 건드리면 스스로 희생 (생물, Illusionary Servant·Labyrinth Guardian) · 주문이나 능력의 대상이 되기만 하면 → 희생된다. 값보다 센 대신 내 강화 주문도 못 쓴다
- 나올 때 능력을 잠깐 지움 (생물, Merfolk Trickster) · 나올 때 → 상대 생물 하나를 눕히고 턴 끝까지 능력을 없앤다
- 혼자 남은 생물만 약하게 (생물, Skulking Killer) · 나올 때 상대에게 다른 생물이 없으면 → 고른 생물이 -2/-2가 된다
- 방어력을 1로 만드는 양날 (유물, Chariot of the Sun) · 내 생물 하나가 → 턴 끝까지 날지만 기본 방어력이 1이 된다
- 적을 우리 괴물로 만듦 (생물, Lizard, Connors's Curse) · 나올 때 → 다른 생물 하나가 능력을 잃고 4/4 도마뱀이 된다
- 한 바퀴 동안 상대 모두 무력화 (계략, You Exist Only to Amuse) · 고르면 → 다음 내 턴까지 상대 생물이 능력 없는 1/1이 된다

## 8. 다른 카드나 사람에게 붙어서 규칙을 바꾼다

검색어: 부착, 장비, 저주, 오라, 옮겨 붙기

- 나오면서 바로 붙음 (장비, Grifter's Blade) · 나올 때 내 생물 하나를 고르면 → 장착 값 없이 붙은 채 나온다
- 붙을 때 정함 (장비, Sanctuary Blade·Psychic Paper) · 생물에 붙을 때마다 → 색이나 생물 이름·종족을 새로 고른다. 옮겨 붙이면 다시 고른다
- 붙은 생물을 매 턴 눕힘 (부착, Curse of Chains·Narcolepsy) · 붙어 있는 동안 매 턴 시작에 → 그 생물이 눕는다
- 붙은 생물의 주인이 희생 (부착, Lingering Death) · 그 생물 주인의 턴 끝에 → 그 생물을 희생한다. 한 번은 더 쓸 시간이 있다
- 주인이 값을 내야 풀림 (부착, Paralyze·Dance of the Dead) · 붙은 생물은 저절로 서지 않고 → 주인이 턴 시작에 자원을 내야 다시 선다
- 붙은 카드 주인의 생명이 줄어듦 (부착, One Thousand Lashes·Numbing Dose) · 그 주인의 턴 시작마다 → 생명 1을 잃는다
- 붙은 카드의 주인이 매 턴 잃음 (양면 부착, Vengeful Strangler) · 내 턴 시작마다 → 붙은 카드의 주인이 대지 아닌 카드 하나를 희생하고 생명을 잃는다
- 붙은 것을 옮겨 붙임 (주문, Aura Finesse) · 쓰면 → 내 부착 카드를 다른 생물로 옮긴다
- 부착물이 대신 부서짐 (생물, Umbra Mystic) · 놓인 동안 내 카드가 파괴될 때 → 붙어 있던 부착 카드가 대신 부서진다
- 부착물마다 홀로 공격 강화 (생물, Xenk, Paladin Unbroken·Merchant of Truth) · 내 생물이 혼자 공격하면 → 내 부착 카드(또는 단서) 하나마다 한 번씩 커진다
- 한 사람 전체에 저주 (부착, Curse of Death's Hold·Overwhelming Splendor·Radiant Grace) · 사람에게 붙으면 → 그 사람의 생물이 모두 약해지거나, 능력을 잃고 1/1이 되거나, 누운 채 나온다
- 무언가 붙은 생물만 강화 (부착, Fencer's Magemark·Beastmaster's Magemark) · 붙은 동안 → 부착 카드가 붙은 내 생물 전부가 강해진다. 여러 생물에 나눠 붙이게 된다
- 누구 것에만 붙는지가 정해짐 (부착, Chained to the Rocks·On Thin Ice·Ossification·Betrayal) · 붙일 곳이 내 산, 내 눈 대지, 상대 생물처럼 좁혀져 있어 → 조건을 갖춘 대신 싸게 강하다. 붙은 대지가 부서지면 효과도 끝난다
- 붙은 것이 다시 서지 않음 (부착, Bind the Monster·Ice Over·Infinite Coursework) · 붙어 있는 동안 → 그 생물이나 유물이 되돌리기 때 서지 않는다. 능력까지 없애는 것도 있다. 전장에는 남아 있어 주인이 희생감으로 쓸 수는 있다
- 세지만 못 서는 양날 부착 (부착, Leaden Fists) · 붙으면 → 능력치가 크게 오르지만 서지 않는다. 내 막는 생물에게 줄지 적 공격수를 묶을지 정한다
- 가진 수만큼 커지는 부착 (부착, Blanchwood Armor·All That Glitters·Ethereal Armor) · 붙은 생물이 → 내 특정 대지, 종족, 부착물, 유물 수만큼 커진다. 한 생물에 모두 걸게 된다
- 종족이나 대지 수만큼 약화시키는 부착 (부착, Quag Sickness·Exotic Curse) · 붙은 생물이 → 내 늪이나 대지 종류 수만큼 약해진다. 대지가 늘수록 뒤늦게라도 죽는다
- 매 턴 희생하게 하는 부착 (부착, Inevitable End·Necrotic Plague) · 붙은 생물이 → 주인의 턴 시작마다 생물 하나 또는 자신을 희생하는 능력을 갖는다
- 옮겨 다니며 갉아먹는 부착 (부착, Nettlevine Blight) · 주인의 턴 끝마다 → 붙은 카드를 희생하고 그 사람의 다른 생물이나 대지로 옮겨 붙는다
- 건드리면 희생되는 부착 (생물 겸 부착, Crystalline Nautilus) · 붙은 생물이 크게 강해지지만 → 주문이나 능력의 대상이 되면 희생된다
- 상대 카드를 음식으로 (부착, Sugar Coat·Compulsory Rest) · 붙으면 → 상대 생물이 무색 음식이 되어 능력을 잃거나 공격·방어를 못 하고, 그 주인은 그것을 희생해 생명을 조금 얻는다
- 희생으로 강해지는 부착 (부착, Fallen Ideal·Lunarch Mantle·Consecrated by Blood) · 붙은 생물이 → 다른 생물이나 카드를 희생해 커지거나 날거나 재생하는 능력을 갖는다
- 주문을 복사하는 생물로 만듦 (부착, Dual Casting) · 붙은 생물이 → 자원을 내고 눕히면 내 주문 하나를 복사한다
- 붙은 생물을 다른 생물의 복사본으로 (부착, Metamorphic Alteration) · 나올 때 생물 하나를 고르면 → 붙은 생물이 그것이 된다. 내 약한 것을 키우거나 상대 강한 것을 하찮게 만든다
- 부착된 생물 전체 보호·강화 (지속·생물, Greater Auramancy·Syr Armont, the Redeemer) · 놓인 동안 → 부착 카드가 붙은 내 생물이 대상이 되지 않거나 커진다
- 대지에 붙여 새 능력을 줌 (부착, Animal Boneyard·Debtor's Pulpit·Urban Burgeoning) · 붙은 대지가 → 생물을 희생해 회복하거나, 상대 생물을 눕히거나, 다른 사람 턴마다 다시 선다
- 동료의 능력을 아무 때나 쓰게 함 (부착, Teferi's Talent) · 붙은 플레인즈워커가 충성도 12를 써서 → 앞으로 내 플레인즈워커 능력을 누구의 턴에나 쓰는 표식을 얻는다
- 한 사람의 생물이 똑같아지는 저주 (부착, Curse of Conformity) · 사람에게 붙으면 → 그 사람의 전설 아닌 생물이 모두 3/3이 되고 종족을 잃는다
- 부착된 다른 생물을 4/4로 (생물, Archon of the Wild Rose) · 놓인 동안 내 부착 카드가 붙은 다른 생물은 → 기본 4/4가 되고 난다. 가장 작은 생물에 붙이는 것이 이득이다
- 동료에게 복사 능력을 심음 (지속, Way of the Cryomancer) · 놓인 동안 내 플레인즈워커가 충성도 3을 쓰면 → 이번 턴 다음 주문이 복사된다
- 희생하면 같은 종족 모두에게 (부착, Crown of Fury·Crown of Vigor) · 평소엔 한 생물에 붙어 있다가 → 희생하면 그 생물과 종족이 겹치는 모두가 턴 끝까지 능력을 얻는다
- 건드리면 풀리는 부착 (부착, Ice Cage·Illusionary Armor·Spectral Prison) · 붙은 생물이 무언가의 대상이 되면 → 이 부착물이 사라진다. 묶인 쪽은 아무 싼 주문으로 푼다
- 눕히면 부서지는 부착 (부착, Blight·Kudzu·Brink of Disaster) · 붙은 대지나 카드가 눕혀지는 순간 → 부서진다. 주인은 쓰지 않고 놔둘지 정한다. Kudzu는 다음 대지로 옮겨 간다
- 붙으며 눕힘 (부착, Bewitching Leechcraft·Tractor Beam·Hold for Questioning) · 붙는 순간 → 그 생물이 눕고, 보통 다시 서지 못한다
- 붙으며 바로 싸움 (부착, Meltstrider's Resolve·Warbriar Blessing) · 붙는 순간 → 그 생물이 상대 생물과 맞싸운다
- 희생될 때 큰 회복 (부착, Ordeal of Heliod) · 이 부착물을 희생할 때 → 생명 10을 얻는다
- 붙은 것을 매 턴 빌림 (부착, Frenzied Fugue) · 나올 때와 내 턴 시작마다 → 붙은 카드를 세워 턴 끝까지 내가 쓴다. 상대는 자기 턴에만 쓴다
- 붙은 것을 통째로 옮김 (생물, Glamer Spinners) · 나올 때 → 한 카드에 붙은 부착 카드를 모두 같은 주인의 다른 카드로 옮긴다. 상대의 강화를 하찮은 것에 옮기거나 저주를 좋은 것에 옮긴다
- 나오며 공짜로 장착 (장비, Baseball Bat·Quick-Draw Dagger·Pirate's Cutlass·Mithril Coat) · 나올 때 → 내 생물(또는 특정 종족, 전설)에 바로 붙고 이번 턴 덤을 주기도 한다. 언제든 낼 수 있으면 기습 강화가 된다
- 상대 생물마다 상처를 붙임 (생물, Perforator Crocodile) · 나올 때 → 상대 생물마다 생명을 갉는 부착 카드가 하나씩 생겨 붙는다
- 나온 동료에게 저절로 붙음 (장비, Ronin Warclub·Stormrider Rig·Hero's Blade·Sword of the Squeak·Inventor's Goggles) · 내 생물(또는 전설, 작은 동물)이 나올 때마다 → 장착 값 없이 옮겨 붙는다. 새로 나온 것이 늘 무기를 든다
- 새로 나온 상대 생물로 옮겨 감 (부착, Illusory Gains·Prison Term) · 상대 생물이 새로 나오면 → 이 부착물이 그쪽으로 옮긴다. Illusory Gains는 빼앗는 대상이 강제로 바뀌고, Prison Term은 원할 때만 옮긴다
- 눕히면 해로운 부착 (부착, Pooling Venom) · 붙은 대지가 눕혀질 때마다 → 그 주인이 생명 2를 잃는다. 자원을 쓸지 참을지 고르게 한다
- 저주받은 사람의 주문을 남이 복사 (부착, Curse of Echoes) · 저주가 붙은 사람이 순간·느린 주문을 쓰면 → 다른 모두가 복사할 수 있다
- 붙는 순간 그 생물이 누움 (장비, Enormous Energy Blade) · 생물에 붙을 때마다 → 그 생물이 눕는다. 붙인 턴에는 공격하지 못한다
- 떼면 부서지는 장비 (장비, Captain's Hook·Grafted Exoskeleton) · 붙어 있던 생물에서 떨어지면 → 그 생물이 부서지거나 희생된다. 옮겨 붙이는 것이 제거가 되기도 한다
- 붙이면 내 것이 됨 (부착, Biting Tether·Steal Artifact·In Bolas's Clutches·Conquer) · 상대 생물, 유물, 대지에 붙이면 → 붙어 있는 동안 내가 부린다. 이 부착물이 부서지면 돌아간다
- 붙은 것을 같은 주인의 다른 카드로 옮김 (생물, Simic Guildmage) · 자원을 내면 → 부착 카드를 같은 사람이 부리는 다른 카드로 옮긴다. 상대의 강화를 엉뚱한 곳에 보낸다
- 생물이 부착물이 되었다 돌아옴 (생물, Quickening Licid) · 자원을 내고 눕히면 → 부착 카드로 바뀌어 다른 생물에 붙고, 값을 내면 다시 생물로 돌아온다. 몸과 강화를 오가며 제거를 피한다
- 부착된 대지를 값으로 깨움 (부착, Genju of the Falls·Genju of the Spires·Genju of the Fens) · 자원 둘을 내면 → 붙은 대지가 턴 끝까지 큰 정령 생물이 되어 공격한다
- 붙은 생물을 값만큼 계속 세움 (부착, Freed from the Real) · 자원 하나를 낼 때마다 → 붙은 생물이 다시 선다. 눕혀서 자원을 둘 이상 내는 생물이면 끝없이 돌아간다
- 붙은 생물을 언제든 숨김 (부착, Vanishing) · 자원을 내면 → 붙은 생물이 잠시 사라진다. 내 것이면 보호, 상대 것이면 방해다

## 9. 조건이 되면 깨어나거나 모습이 바뀐다

검색어: 변신, 양면 카드, 뒤집기, 뒷면 카드, 값을 내면 생물, 단계 성장

- 낮과 밤 변신 (양면 생물, Breakneck Rider) · 지난 턴에 아무도 주문을 쓰지 않았으면 → 센 뒷면으로 바뀌고, 한 사람이 둘 이상 쓰면 앞면으로 돌아온다. 일부러 아무것도 안 하거나 두 장을 아껴 쓰게 된다
- 턴 끝 조건으로 뒤집힘 (양면 카드, Storm the Vault·Growing Rites of Itlimoc·Thaumatic Compass·Hawkins National Laboratory·Hanweir Militia Captain·Twists and Turns) · 내 턴 끝에 유물 다섯, 생물 넷, 대지 일곱, 단서 셋 희생 같은 조건을 채우면 → 더 강한 뒷면으로 바뀐다
- 생명이 정확히 13일 때 (양면 생물, Jerren, Corrupted Bishop) · 내 턴 끝에 생명이 정확히 13이면 자원을 내고 → 변신한다. 생명을 일부러 맞춘다
- 값을 내고 턴마다 뒤집기 (양면 카드, Brigid, Clachan's Heart·Poppet Stitcher·Screeching Bat) · 턴의 정해진 시점에 자원을 내거나 그냥 원하면 → 앞뒤 모습을 바꾼다. 매 턴 어느 쪽 능력이 필요한지 고른다
- 서 있는 것 다섯을 눕혀 뒤집기 (양면 유물, Thousand Moons Smithy) · 유물이나 생물 다섯을 눕히면 → 뒷면으로 바뀐다. 공격을 쉰 값으로 변신한다
- 모두가 약해지면 변신 (양면 유물, Cryptolith Fragment) · 모든 플레이어의 생명이 10 이하면 → 뒷면으로 바뀐다
- 한 종족이 셋이면 밤이 옴 (양면 생물, Tovolar, Dire Overlord) · 내 턴 시작에 늑대나 늑대인간이 셋 이상이면 → 밤이 되고 내 늑대인간을 원하는 만큼 변신시킨다. 상대가 주문을 쓰는지 기다릴 필요가 없다
- 생명이 적으면 뒤집을 수 있음 (양면 지속, Arguel's Blood Fast) · 내 턴 시작에 생명이 5 이하면 → 뒷면으로 바꿀 수 있다
- 특정 종류가 나오면 잠깐 생물이 됨 (지속, Daxos's Torment) · 내 지속물이 나올 때마다 → 턴 끝까지 5/5로 날며 바로 공격한다. 평소에는 생물이 아니라 생물 제거를 피한다
- 최고 속도에서만 열리는 능력 (생물, Mendicant Core, Guidelight·Slick Imitator·Tsagan, Raider Warlord) · 내 속도 단계를 끝까지 올린 뒤에야 → 유물 주문 복사, 부대 강화 같은 능력이 켜진다
- 속도만큼 부대 강화 (생물, Samut, the Driving Force) · 놓인 동안 → 다른 내 생물이 내 속도 단계만큼 공격력을 얻는다
- 셋을 바쳐 변신 (양면 생물, Voldaren Pariah) · 다른 생물 셋을 희생하면 → 뒷면으로 바뀐다
- 사건을 풀면 열리는 능력 (지속, Case of the Gateway Express·Case of the Shifting Visage) · 카드에 적힌 조건을 채워 해결하면 → 그때부터 부대 강화나 생물 주문 복사가 계속된다
- 풀어야 할 사건의 조건 (지속, Case of the Trampled Garden·Case of the Shattered Pact·Case of the Locked Hothouse) · 생물 힘 합 8, 다섯 색, 대지 일곱처럼 적힌 조건을 턴 끝에 채우면 → 사건이 풀려 셋째 능력이 열린다. 드러난 목표를 향해 덱을 굴린다
- 상대 행동에 깨어나는 카드 (지속, Opal Archangel·Hidden Gibbons·Hidden Predators·Lurking Jackals·Hidden Stag) · 상대가 생물을 쓰거나, 특수 대지를 놓거나, 센 생물을 가지거나, 생명이 10 이하가 되면 → 잠자던 지속물이 싼값의 큰 생물로 바뀐다. 상대는 일부러 그 행동을 피한다
- 변신하는 순간 큰 한 방 (양면 생물, Voldaren Pariah·Kindly Stranger·Herbology Instructor) · 뒷면으로 바뀔 때 → 상대가 생물 셋을 희생하거나, 생물 하나를 부수거나, 약화시킨다. 바꿀 때를 재게 된다
- 내가 위험해지면 깨어남 (지속, Opal Avenger) · 내 생명이 10 이하가 되면 → 지속물이 3/5 생물로 바뀐다
- 희생되면 다른 모습으로 부활 (양면 생물, Biolume Egg·Tom, Bert, and William) · 희생되거나 죽으면 → 뒷면이나 유물이 되어 전장으로 돌아온다. 일부러 희생시킨다
- 단서를 희생하면 변신 (양면 생물, Daring Sleuth) · 단서를 하나 쓰면 → 뒷면으로 바뀐다
- 한 번뿐인 거대화 때 폭발 (생물, Hythonia the Cruel·Ember Swallower·Grim Giganotosaurus·Keepsake Gorgon) · 많은 자원을 내 한 번만 거대해지면 → 다른 생물 전부 파괴, 모두 대지 셋 희생, 상대 생물 하나 파괴 등이 터진다
- 앞면이 될 때 터짐 (뒷면 생물, Hidden Dragonslayer·Mischievous Quanar·Chromeshell Crab·Jeering Instigator) · 정체 모를 2/2로 놓아 두었다가 값을 내고 뒤집으면 → 파괴, 주문 복사, 생물 교환, 이번 턴 빼앗기, 부대 강화가 일어난다. 상대는 무엇인지 모르고 공격과 방어를 정한다
- 생물이 나온 턴만 생물이 됨 (유물·지속, Angel's Tomb·Answered Prayers) · 내 생물이 나올 때마다 → 턴 끝까지 나는 3/3 천사가 된다
- 유물이 나온 턴만 생물이 됨 (유물, Glint Hawk Idol·Eye of Malcator) · 내 다른 유물이 나올 때마다 → 턴 끝까지 생물이 되어 공격한다. 상대 턴의 제거를 피한다
- 겹쳐 쓸 때마다 터짐 (생물, Archipelagore·Souvenir Snatcher·Chittering Harvester·Dirge Bat) · 다른 생물 위에 겹쳐 한 몸으로 만들 때마다 → 파괴, 희생, 유물 빼앗기, 겹친 횟수만큼 묶기가 일어난다. 한 생물에 계속 쌓는다
- 주문을 쓴 턴만 생물이 됨 (유물·지속·탈것, Halcyon Glaze·Jade Idol·Mizzium Tank) · 정해진 주문을 쓰면 → 턴 끝까지 4/4 등의 생물로 싸운다
- 내가 대지를 놓으면 다시 잠듦 (지속, Hidden Stag) · 상대가 대지를 놓으면 생물로 깨어나고 → 내가 대지를 놓으면 도로 지속물이 된다. 내 대지 놓기를 참게 된다
- 지속물이 나온 턴에 신으로 깨어남 (지속, Cacophony Unleashed) · 이 카드나 다른 지속물이 나올 때마다 → 턴 끝까지 6/6 괴물이 된다
- 대지를 다 눕혀 깨움 (유물, Chimeric Idol) · 값 없이 쓰되 내 대지가 모두 눕고 → 이 유물이 3/3 생물이 된다. 자원을 다 쓴 뒤 깨우면 공짜다
- 도로 재움 (지속, Opal Acrolith) · 상대가 생물을 쓰면 생물로 깨어나고 → 값 없이 다시 지속물로 되돌린다. 제거를 맞기 직전에 재운다
- 값을 낸 턴만 생물이 되는 대지 (대지, Mutavault·Mishra's Factory·Blinkmoth Nexus·Spawning Pool·Restless Vents) · 자원을 조금 내면 → 턴 끝까지 생물로 싸우고 다시 대지로 돌아간다. 생물 전체 제거를 피하고 빈 전장에서도 공격수가 된다
- 종족이 바뀌며 자라는 생물 (생물, Nog, Ambitious Cadet) · 지금 특정 종족일 때 자원을 내면 → 다음 종족으로 바뀌며 능력치와 새 능력을 얻는다
- 정해진 순서로 자라는 생물 (생물, Figure of Fable·Warden of the First Tree·Kellan, Planar Trailblazer·Tenth District Hero·Figure of Destiny) · 자원을 낼 때마다 지금 종족이 맞으면 → 다음 종족과 더 큰 능력치, 새 능력으로 영영 바뀐다. 한 장이 초반과 후반에 다 쓰인다
- 막기만 하던 제약을 벗음 (생물, Wishful Merfolk) · 자원을 내면 → 턴 끝까지 공격할 수 있게 되고 종족도 바뀐다
- 값을 낸 턴만 생물이 되는 유물 (유물, Guardian Idol·Chimeric Sphere·Stuffed Bear·Darksteel Brute·Rakdos Keyrune·Izzet Keyrune) · 자원을 내면 → 턴 끝까지 생물로 싸운다. Chimeric Sphere는 나는 작은 몸과 큰 몸 중 고른다
- 공격력과 방어력을 값 없이 뒤집는 대지 (대지, Wandering Fumarole) · 자원을 내 1/4 생물이 된 뒤 → 값 없이 언제든 공격력과 방어력을 바꾼다. 막히지 않은 뒤 4로 바꾼다
- 다섯을 바쳐 대지를 뒤집음 (양면 대지, Westvale Abbey) · 자원을 내고 생물 다섯을 희생하면 → 대지가 뒷면으로 바뀌며 선다
- 영영 생물이 되는 대지·지속물 (대지·지속, Great Hall of the Biblioplex·Soulstone Sanctuary·Stalking Stones·Beorn's Hospitality·Ride the Shoopuf) · 자원을 한 번 크게 내면 → 끝까지 생물을 겸한다. 후반에 남는 자원을 쓸 곳이 된다
- 동료를 눕혀 뒤집음 (양면 생물, Chosen of Markov·Town Gossipmonger) · 자기와 동료 하나를 함께 눕히면 → 뒷면으로 바뀐다
- 뒷면을 억지로 뒤집음 (생물, Skirk Alarmist) · 눕히면 → 내 뒷면 생물이 값 없이 앞면이 되고 턴 끝에 희생된다. 뒤집힐 때 효과만 빼먹는다
- 생명이 크게 늘면 뒤집힘 (양면 유물, Chalice of Life) · 눕혀 생명을 1 얻고 → 시작보다 10 이상 많으면 뒷면으로 바뀐다
- 자랄수록 복사가 느는 생물 (단계 성장 생물, Echo Mage) · 눕히면 순간·느린 주문을 한 번 복사하고 → 성장 단계가 오르면 두 번 복사한다. 남의 주문도 된다
- 낸 만큼 큰 생물이 됨 (유물·지속, Chimeric Staff·Testament of Faith) · 자원을 내면 → 턴 끝까지 그만큼 큰 생물이 된다
- 세 모습을 오가는 생물 (생물, Skinshifter) · 자원을 내고 고르면 → 턴 끝까지 나는 2/2나 0/8 벽 등의 몸이 된다. 공격할 때와 막을 때가 다르다
- 변신해 사람에게 붙는 저주 (양면 카드, Curse of Leeches) · 이 면으로 바뀔 때 → 사람 한 명에게 붙는 저주가 된다

## 10. 같은 무리나 가진 수에 따라 강해진다

검색어: 종족, 부대 강화, 전체 강화, 세어서 강화, 이름, 색 수

- 같은 종족 전체에 능력을 심음 (생물, Darkheart Sliver·Necrotic Sliver·Telekinetic Sliver·Scuttling Sliver) · 이 종족이 전장에 있으면 → 편을 가리지 않고 같은 종족 모두가 "나를 희생해 회복·파괴" 또는 "나를 눕혀 상대 것을 눕힘" 같은 능력을 갖는다. 한 장 늘 때마다 모두의 선택지가 는다
- 같은 종족·종류 전체 강화 (생물·지속, Allied Teamwork·Borg Queen, Perfection Manifest·Interceptor, Shadow's Hound·Crucible of Fire·Imperious Perfect·Boartusk Liege) · 놓인 동안 → 내 특정 종족이나 유물 생물 모두가 능력치나 비행·신속 같은 능력을 얻는다
- 종족 이름 하나가 아니라 긴 목록 (생물, Spider-Ham, Peter Porker) · 놓인 동안 → 거미, 곰, 새, 고양이 등 줄줄이 적힌 동물 종족이 모두 강해진다. 종족이 섞인 덱도 묶인다
- 모은 수만큼 상대 생명 흡수 (생물·지속, Eriette of the Charmed Apple·Sanctum of Stone Fangs) · 정해진 시점마다 내 부착물이나 성소 수만큼 → 상대가 생명을 잃고 나는 얻는다
- 고른 종족 수만큼 효과 (주문, Pack's Disdain·Luminescent Rain) · 종족을 고르면 → 내가 가진 그 종족 수만큼 대상이 약해지거나 생명을 얻는다
- 전장 밖 카드까지 강화 (아바타, The Muckslinger Gang) · 게임 내내 → 내 생물 카드는 손과 덱, 발동 중에도 +3/+3이다
- 내 생물 전체를 이번 턴 강화 (주문, Bar the Door·Rush of Battle·Make a Stand) · 쓰면 → 내 생물 전부가 턴 끝까지 능력치나 능력을 얻는다. 특정 종족이나 색은 덤을 더 받는다
- 내 생물 전체를 계속 강화 (지속, Invasion of Belenon·Levitation·Eldrazi Monument) · 놓인 동안 → 내 생물 전부가 능력치나 비행 같은 능력을 갖는다
- 가진 것을 세어 부대 강화 (지속·주문, Commander's Insignia·Hold the Gates·Klothys's Design·Minthara of the Absolute) · 지휘관을 쓴 횟수, 관문 수, 비용 속 초록 기호 수, 이 카드에 쌓인 강도만큼 → 내 생물 전부가 커진다
- 능력이 없는 생물만 강화 (생물, Ruxa, Patient Professor) · 놓인 동안 → 아무 능력도 없는 내 생물이 커진다. 평범한 카드에 쓰임이 생긴다
- 이미 가진 능력을 한 단계 위로 (생물, Kwende, Pride of Femeref·Favorable Winds·Frondland Felidar) · 어떤 능력을 이미 가진 내 생물은 → 더 센 능력이나 능력치, 새 쓰임을 얻는다. 같은 능력을 모으게 된다
- 힘을 두 배로 (주문, Double Trouble·Dragonclaw Strike) · 쓰면 → 내 생물(전체 또는 하나)의 공격력이 턴 끝까지 두 배가 된다. 이미 큰 것에 쓸수록 세다
- 탈것을 몰 때 더 센 것으로 침 (생물, Stoic Star-Captain·Tapestry Warden) · 내 생물이 탈것을 움직이는 데 힘을 보탤 때 → 공격력이 2 높은 셈이거나 방어력을 대신 쓴다
- 색이나 종족이 많을수록 커짐 (생물·아바타, Reaper King Avatar·Knight of New Alara·Diligent Zookeeper) · 놓인 동안 → 내 생물이 가진 색 수나 종족 수만큼 커진다. 여러 색, 여러 종족이 섞인 카드를 모은다
- 전설끼리 서로 강화 (유물, Heroes' Podium·Mirror Box) · 놓인 동안 → 내 전설 생물이 다른 전설 수만큼 커진다
- 이름이 같은 짝에게만 (생물, Syr Joshua and Syr Saxon·Rohgahh of Kher Keep) · 놓인 동안 → 특정 이름의 다른 생물이 강해진다
- 일곱마다 한 단계 강화 (생물, Meatsqueak, Hoard Lord) · 내 음식 일곱마다 → 다람쥐가 +3/+3을 받는다
- 내 주문 전체에 성질 부여 (생물·지속, Heartflame Duelist·Pestilent Spirit·Cast Through Time·Samut, Tyrant of Naktamun) · 놓인 동안 → 내 순간·느린 주문이 회복, 닿으면 죽임, 다음 턴에 공짜로 한 번 더, 상대가 끼어들 수 없음 같은 성질을 갖는다
- 단서 수만큼 강화 (주문, Confront the Unknown) · 단서를 하나 얻고 → 내 단서 수만큼 생물이 이번 턴 커진다
- 전설 여부로 갈리는 강화 (생물·지속, Jodah, the Unifier·Flowering of the White Tree) · 놓인 동안 → 전설 생물이 전설 수만큼, 또는 전설과 비전설이 서로 다른 크기로 강해진다
- 손을 댄 생물만 강화 (지속·생물, Invigorating Hot Spring·Envoy of the Ancestors) · 표시가 놓였거나 무언가 붙은 내 생물만 → 신속, 생명 흡수 등을 얻는다
- 같은 종족 "다른" 동료만 강화 (생물, Merfolk Mistbinder·Captain of the Watch·Drogskol Captain) · 놓인 동안 → 자기는 빼고 같은 종족 생물이 강해진다. 둘을 놓으면 서로를 키우고, 이 한 장이 제거되면 부대가 한꺼번에 약해진다
- 막기만 하는 생물이나 특정 능력끼리 강화 (생물, Stalwart Shield-Bearers·Hand of the Praetors·Sephara, Sky's Blade) · 놓인 동안 → 같은 능력(공격 불가, 비행 등)을 가진 다른 생물이 강해진다
- 가진 수만큼 하나를 키우거나 죽임 (주문, Primal Bellow·Might of the Masses·Defile·Irradiate) · 쓰면 → 내 대지, 생물, 유물 수만큼 한 생물이 이번 턴 커지거나 약해진다
- 가진 수만큼 자기 능력치 (생물·탈것, Lumbering Worldwagon·Boneclub Berserker·Guidelight Synergist·Battle Squadron) · 내 대지, 고블린, 유물, 색 수만큼 → 공격력이나 능력치가 커진다
- 서 있는 생물만 강화 (지속·생물, Builder's Blessing·Dragonologist) · 놓인 동안 → 눕지 않은 내 생물만 방어력이나 보호를 얻는다. 공격 대신 지키는 쪽을 북돋는다
- 내 카드의 색 수가 힘 (생물, Shimmercreep·Opulent Clomper·Prismabasher) · 내 카드들이 가진 서로 다른 색 수만큼 → 능력치, 생명 흡수, 강화가 커진다
- 영구히 붙는 강화를 고름 (생물, Mardu Thunderkite) · 나올 때 → 내 생물들이 고른 능력 하나를 어디로 가든 계속 갖는다
- 나올 때 하나나 전부 이번 턴 강화 (생물, Free Borg Revolutionaries·Finch Formation·Fang Guardian) · 나올 때 → 내 생물 하나나 전부가 턴 끝까지 능력치나 능력을 얻는다
- 나올 때 생물 수만큼 총공격 (생물, Moonshaker Cavalry) · 나올 때 → 내 생물이 모두 날고 내 생물 수만큼 커진다. 많이 깔아 둔 뒤 끝낸다
- 같은 편이 이미 있으면 나올 때 덤 (생물, Dreamcaller Siren·Apothecary Geist·Selkie Hedge-Mage) · 나올 때 같은 종족, 특정 색, 특정 대지가 이미 있으면 → 눕히기, 회복, 손실이 붙는다
- 모은 수만큼 나올 때 효과 (생물, Blight-Breath Catoblepas·Shaman of the Pack·Goldnight Redeemer·Drana's Silencer·Bishop of the Bloodstained) · 나올 때 내 특정 종족, 비용 속 색 기호, 직업이 다른 일행 수만큼 → 약화, 생명 손실, 회복이 커진다
- 같은 이름 수만큼 회복 (생물, Cleric of the Forward Order) · 나올 때 → 내 같은 이름 생물 수만큼 생명을 얻는다. 같은 카드를 여러 장 넣는다
- 능력치 차이만큼 손실 (지속, Jaws of Defeat) · 내 생물이 나올 때 → 그 공격력과 방어력의 차만큼 상대가 생명을 잃는다. 치우친 생물을 모은다
- 나온 동료와 함께 영구 성장 (생물, Leaf-Leap Guide) · 다른 내 생물이 나올 때마다 → 둘 다 영영 +1/+1이다
- 합칠수록 세지는 강도 (유물·생물, Drix Interlacer·Awestruck Cygnet) · 내 다른 유물이나 나는 생물이 나올 때마다 → 카드에 적힌 강도 숫자가 영영 오른다. 손과 덱의 같은 이름까지 함께 오르는 것도 있다
- 쓸수록 영구히 쌓이는 부대 강화 (생물, Gale, Conduit of the Arcane) · 순간·느린 주문을 쓸 때마다 → "내 생물 +1/+0"이라는 능력을 하나씩 영영 얻는다
- 이름이 같은 무리만 강화 (생물, Genasi Enforcers·Pack Mastiff) · 자원을 내면 → 이름이 같은 내 생물이 모두 이번 턴 강해진다. 같은 카드를 여러 장 모은다
- 상대에게 종족을 붙임 (생물, Boldwyr Intimidator) · 자원을 내면 → 아무 생물이나 턴 끝까지 전사가 된다. 전사에 걸리는 제한을 상대 생물에게 씌운다
- 상대가 가진 수만큼 강화 (생물, Viridian Lorebearers) · 자원을 내면 → 상대의 유물 수만큼 생물 하나가 커진다. 상대가 많이 깔수록 세다
- 상대가 가진 수가 내 크기 (생물, Scourge of Geier Reach·Gaea's Avenger·Copperhoof Vorrac·Marauding Knight) · 상대의 생물, 유물, 서 있는 카드, 평원 수만큼 → 커진다. 앞선 상대일수록 크게 맞는다
- 상대 하나를 정해 두고 재는 크기 (생물, Pallimud·Skyshroud War Beast·Lost Order of Jarkeld) · 나올 때 고른 사람의 누운 대지, 특수 대지, 생물 수가 → 능력치가 된다
- 서 있는 내 카드 수가 크기 (생물, Maraxus of Keld) · 눕지 않은 내 유물·생물·대지 수만큼 → 크다. 자원을 쓸수록 줄어든다
- 같은 이름끼리 커짐 (생물, Seven Dwarves·Timberpack Wolf) · 같은 이름의 다른 내 생물 수만큼 → 커진다. 같은 카드를 있는 대로 넣는다
- 가장 많이 겹치는 종족 수 (생물, Skemfar Shadowsage) · 나올 때 내 생물 가운데 한 종족이 가장 많은 수만큼 → 상대가 생명을 잃거나 내가 얻는다. 종족을 가리지 않고 모으기만 하면 된다

## 11. 이번 턴에 한 일이나 방금 나온 카드가 다음 효과를 부른다

검색어: 나올 때마다, 대지가 나오면, 주문을 쓸 때마다, 연쇄, 몇 번째, 준비

- 동료가 나올 때마다 이번 턴 강화 (생물, Devilish Valet·Attended Socialite·Wingnut, Bat on the Belfry) · 내 다른 생물이 나올 때마다 → 턴 끝까지 능력치가 오르거나 비행 같은 능력을 고른다. 공격력이 두 배씩 되는 것도 있어 생물을 몰아 내게 된다
- 두 번째부터는 모두에게 (생물, Venom Connoisseur) · 내 생물이 나오면 나에게 치명타(닿으면 죽임)가 붙고 → 같은 턴 두 번째에는 내 생물 전부에게 붙는다
- 이번 턴 한 일을 턴 끝에 확인 (생물·지속, Eccentric Pestfinder·Scorpion, Seething Striker·Wary Farmer) · 턴 끝에 생명을 얻었는지, 생물이 죽었는지, 생물이나 대지가 나왔는지 보고 → 맞으면 다시 서거나 덱을 살피는 등 보상을 준다
- 특정 종류가 나올 때마다 (생물, Setessan Skirmisher·Captivating Unicorn·Doomwake Giant·Rimefur Reindeer) · 내 부착·지속물이 나올 때마다 → 능력치, 눕히기, 생명, 상대 전체 약화 같은 작은 보상이 터진다
- 이번 턴 나온 수만큼 부대 강화 (지속, Kinbinding) · 이번 턴 내 밑으로 나온 생물 수만큼 → 내 생물 전부가 커진다. 한 턴에 몰아 내게 된다
- 같은 색 주문을 먼저 썼으면 덤 (주문, Soul Reap) · 이번 턴 다른 검은 주문을 썼다면 → 부수면서 생명도 깎는다
- 누울 때마다 다른 동료 강화 (생물, Radha, Coalition Warlord) · 공격 등으로 눕혀질 때마다 → 다른 내 생물이 내 대지 종류 수만큼 이번 턴 커진다
- 지속물이나 방 열기 양쪽에 반응 (생물, Dashing Bloodsucker·Balemurk Leech) · 내 지속물이 나오거나 방의 문을 다 열면 → 능력치나 생명 흡수가 붙는다
- 힘 4 이상인 생물이 있으면 덤 (주문, Savage Punch·Roar of Challenge·Dragon Grip·Shamanic Revelation) · 내게 공격력 4 이상인 생물이 있으면 → 싸움 전 강화, 보호, 언제든 쓰기, 회복 같은 덤이 붙는다
- 이번 턴 나온 생물은 이중 공격 (생물, Deathleaper, Terror Weapon) · 놓인 동안 → 이번 턴에 나온 내 생물은 피해를 두 번 준다
- 한 턴 두 번째 주문에 반응 (생물, Wayspeaker Bodyguard) · 한 턴에 둘째 주문을 쓰면 → 상대 생물을 눕힌다
- 나를 대상으로 주문을 쓰면 발동 (생물, Agent of the Fates·Akroan Conscriptor·Artisan of Forms) · 내 주문이 이 생물을 대상으로 하면 → 상대 희생, 이번 턴 생물 빼앗기, 묶기, 다른 생물로 변신 같은 일이 터진다. 싼 강화 주문이 두 몫을 한다
- 이번 턴 생명을 얻었으면 덤 (주문·생물, Lumaret's Favor·Foolish Fate·Poisoner's Apprentice) · 먼저 생명을 얻어 두면 → 주문이 복사되거나, 상대가 생명을 잃거나, 생물이 크게 약해진다
- 다시 설 때마다 발동 (생물, Oreskos Sun Guide·Kragma Butcher·Daring Thief) · 누웠다가 서면 → 회복, 강화, 상대 카드와 교환 등이 터진다. 공격이나 다른 비용으로 일부러 눕힌다
- 대지가 나올 때마다 (생물·지속, Brushfire Elemental·Jaddi Offshoot·Tireless Tracker·Felidar Retreat) · 내 대지가 나올 때마다 → 이번 턴 강화, 회복, 단서, 상대 묶기 가운데 정해진 것이 터진다. 대지를 바로 놓지 않고 때를 골라 놓는다
- 대지가 나올 때마다 다시 섬 (생물, Tideforce Elemental·Stone-Seeder Hierophant) · 대지가 나오면 → 이 생물이 다시 선다. 대지를 여럿 내는 턴에 능력을 여러 번 쓴다
- 대지가 나오면 상대 부대를 도발 (생물, Geode Rager) · 대지가 나오면 → 고른 사람의 생물이 모두 공격해야 하고 가능하면 나 아닌 쪽을 친다
- 같은 턴 몇 번째냐에 따라 다른 보상 (생물, Zimone, Mystery Unraveler·Jake Sisko, War Correspondent) · 대지가 나올 때 첫 번째와 두 번째의 → 효과가 다르다. 한 턴에 대지를 둘 놓을 수단을 찾게 된다
- 대지가 나와야 공격할 수 있음 (생물, Shoal Serpent) · 평소엔 막기만 하다가 → 대지가 나온 턴에는 공격할 수 있다
- 대지가 나오면 공격력과 방어력이 뒤집힘 (생물, Calcite Snapper·Mirkwood Meditator) · 대지가 나오면 → 막는 몸에서 때리는 몸으로 턴 끝까지 바꿀 수 있다
- 주문을 쓰거나 복사할 때마다 (생물, Leonin Lightscribe·Witherbloom Apprentice·Octavia, Living Thesis) · 순간·느린 주문을 쓰거나 복사하면 → 부대 강화, 생명 흡수, 한 생물을 이번 턴 8/8로 만들기가 일어난다. 복사도 세어 복사 주문이 두 몫을 한다
- 유물이 셋이면 나올 때 덤 (생물, Bleak Coven Vampires·Blade-Tribe Berserkers) · 나올 때 유물이 셋 이상이면 → 생명을 흡수하거나 커져서 바로 공격한다
- 이번 턴 생물이 죽었으면 (주문·생물, Malicious Affliction·Slumbering Cerberus) · 먼저 생물이 죽은 턴에 쓰면 → 제거 주문이 복사되거나 생물이 다시 선다
- 동료 종족이 나올 때마다 부대 강화 (생물, Tajuru Warcaller·Resolute Blademaster·Kor Entanglers) · 자기나 같은 편 종족이 나올 때마다 → 내 생물 전부가 이번 턴 강해지거나 상대 생물이 눕는다. 여럿을 한 턴에 내면 겹친다
- 이번 턴 내 카드가 떠났으면 덤 (생물·주문, Deadeye Harpooner·Vengeful Rebel·Airdrop Aeronauts·Vrock) · 내 카드가 이번 턴 전장을 떠난 뒤 나오면 → 제거, 약화, 회복이 붙는다. 희생이나 되돌리기를 먼저 한다
- 내가 처음 대상으로 삼을 때 (생물, Flowerfoot Swordmaster·Mouse Trapper) · 매 턴 처음 내 주문이나 능력의 대상이 되면 → 부대가 강해지거나 상대 생물이 눕는다. 턴마다 한 번씩 건드릴 수단을 챙긴다
- 탈것을 몰면 영구 강화 (생물, Tiana, Angelic Mechanic) · 내 전설 생물이 탈것을 움직일 때마다 → 그 탈것의 공격력이 영영 오른다
- 눕는 순간 회복·조사 (생물, Judge of Currents·Lieutenant Hikaru Sulu·Vampire Envoy) · 내 특정 생물이 눕혀질 때마다 → 회복하거나 덱 위를 살펴 커진다
- 내 생물을 건드리면 싸우거나 커짐 (생물·지속, Gargos, Vicious Watcher·Wild Defiance) · 내 생물이 주문의 대상이 될 때마다 → 이 생물이 상대 생물과 싸우거나 그 생물이 +3/+3이 된다. 상대 제거에도 반응한다
- 생물이 나올 때마다 (지속·생물, Aura Shards·Angelic Chorus·Valor in Akros·Path of Discovery) · 내 생물이 나올 때마다 → 유물·지속물 파괴, 회복, 부대 강화, 탐색이 터진다. 작은 생물을 여럿 내는 덱이 된다
- 상대가 대지나 생물을 내면 이득 (지속·생물, Polluted Bonds·Authority of the Consuls·Blood Seeker) · 상대의 대지나 생물이 나올 때마다 → 상대가 생명을 잃거나 내가 얻는다
- 뒷면 카드가 뒤집힐 때마다 (지속·생물, Mastery of the Unseen·Temur War Shaman·Trail of Mystery·Pine Walker) · 내 뒷면 카드가 앞면이 될 때마다 → 회복, 강화, 맞싸움이 일어난다
- 유물이 나올 때마다 (생물·유물, Lumengrid Sentinel·Grinding Station·Underhanded Designs·Arcbound Condor) · (내) 유물이 나올 때마다 → 상대 것을 눕히거나, 자기가 다시 서거나, 생명을 흡수하거나, 상대 생물을 약하게 한다. 싼 유물을 늘어놓는다
- 같은 종족이 나올 때마다 (생물, Reaper King·Wayward Servant·Binding Mummy·Forerunner of the Coalition·High Perfect Morcant) · 같은 종족의 다른 내 생물이 나올 때마다 → 아무 카드 파괴, 생명 흡수, 눕히기, 자기 강화가 일어난다. 덱을 한 종족으로 채운다
- 나온 동료의 힘만큼 커짐 (생물, Arni, Renowned Champion·Trostani, Selesnya's Voice) · 다른 내 생물이 나올 때마다 → 그 공격력만큼 이번 턴 커지거나 그 방어력만큼 회복한다
- 작은 생물이 나올 때만 (생물, Wispdrinker Vampire·Neighborhood Guardian·Snarling Gorehound) · 공격력 2 이하인 다른 내 생물이 나올 때마다 → 생명 흡수, 강화, 덱 살피기가 일어난다. 작은 생물 덱을 북돋는다
- 눕혀질 때마다 (생물, Wanderbrine Preacher·Hemosymbic Mite·Wanderwine Distracter) · 이 생물이 눕혀질 때마다 → 회복, 동료 강화, 상대 약화가 일어난다. 공격 말고 다른 비용으로 눕혀도 된다
- 특정 주문을 쓸 때마다 눕히기 (생물·지속, Merrow Reejerey·Gadwick, the Wizened·Onslaught·D'Avenant Trapper) · 정해진 종족, 색, 종류의 주문을 쓸 때마다 → 상대 것을 눕히거나 내 것을 세운다
- 주문을 쓸 때마다 다시 섬 (생물, Chandra, Fire of Kaladesh·Traxos, Scourge of Kroog·Nettle Sentinel) · 정해진 색이나 종류의 주문을 쓰면 → 이 생물이 다시 선다. 능력을 한 턴에 여러 번 쓴다
- 주문을 쓸 때마다 내 것이 모두 섬 (유물·지속, Paradox Engine·Jeskai Ascendancy) · 주문을 쓸 때마다 → 대지 아닌 내 카드나 생물이 모두 선다. 눕혀 자원을 내는 카드로 주문을 이어 간다
- 주문을 쓰면 자기가 다시 서거나 부대가 강해짐 (생물, Gelectrode·Blistercoil Weird·Adeliz, the Cinder Wind) · 순간·느린 주문을 쓸 때마다 → 다시 서거나 같은 종족이 강해진다
- 한 턴 둘째나 셋째 주문에 반응 (생물·양면 지속, Edgin, Larcenous Lutenist·Max, the Daredevil·Vance's Blasting Cannons) · 한 턴에 정해진 번째 주문을 쓰면 → 도발, 다시 세우기, 변신이 일어난다. 싼 주문을 모아 한 턴에 쓴다
- 상대를 건드리면 보상 (생물, Rattleback Apothecary) · 상대나 상대 카드, 상대의 버린 카드 더미를 대상으로 삼으면 → 내 생물이 능력을 얻는다
- 한 턴에 자원 넷을 쓰면 (생물, Brambleguard Veteran) · 한 턴에 쓴 자원이 넷에 이르면 → 같은 종족이 강해지고 눕지 않고 공격한다
- 생명을 얻을 때마다 (생물, The Archimandrite·Famished Paladin) · 생명을 얻으면 → 얻은 만큼 특정 종족이 커지거나 이 생물이 다시 선다
- 희생할 때마다 (생물·지속, Savra, Queen of the Golgari·Ruthless Deathfang·Popular Egotist·Hearthhull, the Worldseed) · 내 카드(생물, 대지, 단서, 음식 등)를 희생할 때마다 → 상대도 희생하거나, 생명을 흡수하거나, 덤을 얻는다
- 건드리면 단단해짐 (생물, Angelic Protector·Task Force) · 대상이 될 때마다 → 턴 끝까지 방어력이 3 오른다. 공짜로 대상 삼는 능력으로 계속 불린다
- 동료 수만큼 회복이나 손실 (생물, Ondu Cleric·Hagra Diabolist) · 자기나 같은 편 종족이 나올 때마다 → 그 종족 수만큼 내가 회복하거나 상대가 생명을 잃는다. 뒤로 갈수록 커진다
- 다음에 쓸 생물에 싸움을 예약 (생물, Bloodrage Alpha) · 고르면 → 다음 늑대 주문의 생물이 나올 때 상대 생물과 싸운다
- 조건을 채우면 "준비됨"이 됨 (생물, Woodwork Prodigy·Emeritus of Conflict·Harmonized Trio·Abigale, Poet Laureate) · 내 턴 시작, 한 턴 셋째 주문, 생명 얻기, 동료 둘 눕히기처럼 카드마다 다른 조건을 채우면 → 준비된 상태가 켜진다. 다른 카드가 이 상태를 켜거나 끄기도 한다
- 나오거나 조건이 되면 덱 위를 정리·탐색 (생물, Golbez, Crystal Collector·Captain Kathryn Janeway·Mob Lookout) · 유물이나 생물이 나올 때마다 → 덱 위를 살펴 버리거나, 탐색하거나, 카드를 바꾸며 커진다

## 12. 고르거나, 조건을 맞추거나, 더 내면 강해지는 카드

검색어: 선택지, 추가 비용, 모드, 희생 비용, 선물

- 추가 비용으로 효과 고르기 (주문, Final Showdown·Shifting Grift·Return the Favor) · 쓸 때 고른 줄마다 자원을 더 내면 → 고른 효과가 모두 일어난다. 줄마다 값이 달라 남는 자원만큼 덧붙인다
- 이번 턴에 안 고른 것만 고름 (생물·지속, Lita, Little Orphan Amphibian·Zuko, Conflicted) · 발동할 때마다 목록에서 하나를 고르되 → 이미 고른 것은 (이번 턴 또는 계속) 다시 고를 수 없다
- 나올 때 모습 고르기 (생물, Primal Clay·Corrupted Shapeshifter·Aquamorph Entity) · 나올 때 → 센 몸, 나는 몸, 막기만 하는 튼튼한 몸 가운데 하나를 골라 그 능력치가 된다
- 제물을 더 내면 손으로 돌아옴 (주문, Pegasus Stampede·Walk the Aeons) · 쓸 때 대지를 더 희생하면 → 주문이 버려지지 않고 손으로 돌아온다. 추가 턴 주문은 섬 셋이 값이다
- 대표가 있으면 둘 다 (주문, Will of the Mardu·Soul Transfer) · 보통 하나만 고르지만 → 내 지휘관이나 유물과 지속물을 함께 갖고 있으면 두 효과를 모두 얻는다
- 고른 모습으로 잠깐 변함 (주문, Wild Shape) · 셋 중 하나를 고르면 → 내 생물이 턴 끝까지 그 능력치, 종족, 능력으로 바뀐다
- 추가 비용 횟수만큼 피신 (주문, Temporal Firestorm) · 쓸 때 추가 비용을 낸 횟수만큼 → 내 생물이나 플레인즈워커가 잠시 사라져 전체 피해를 피한다
- 낸 자원의 색에 따라 둘 다 (주문, Unnerving Assault·Invert the Skies) · 쓸 때 쓴 색마다 → 상대 약화와 내 강화 가운데 해당하는 효과가 일어난다. 두 색을 다 내면 둘 다 얻는다
- 두 선택지를 다 쓰는 값이 희생 (주문, Betrayal of Flesh·Solar Tide·Collective Effort) · 보통 하나만 고르지만 → 대지를 희생하거나 내 생물을 눕히면 다른 효과까지 함께 쓴다
- 조건이 되면 대지까지 싸움에 (주문, Brave the Wilds·Hunting Wilds) · 추가 비용이나 희생을 치르면 → 대지가 바로 공격하는 3/3 생물이 된다
- 추가 비용이 희생 (주문, Vicious Offering·Goblin Barrage·Blood Tribute) · 쓸 때 생물, 대지, 유물을 희생하거나 동료를 눕히면 → 효과가 커진다. 안 내고 작게 쓸 수도 있다
- 희생으로 뒤집는 숨은 카드 (생물·부착, Skirk Volcanist·Gift of Doom) · 뒷면으로 놓아 두었다가 → 대지나 생물을 희생하면 앞면으로 뒤집혀 제 능력을 낸다
- 특정 동료가 있거나 표시가 있으면 더 셈 (주문, Lethal Exploit·Faerie Fencing·Desert's Due) · 쓸 때 요정, 손댄 생물, 사막이 있으면 → 약화가 더 커진다
- 손에서 다른 주문에 얹어 씀 (주문, Torrent of Stone·Hundred-Talon Strike) · 특정 계열 주문을 쓸 때 대지 둘을 희생하거나 생물을 눕히면 → 이 카드의 효과를 덧붙이고 카드는 손에 남는다
- 낸 색에 따라 나올 때 효과가 달라짐 (생물, Catharsis) · 특정 색을 둘 이상 내고 썼으면 → 나올 때 부대가 강해지고 바로 공격한다
- 둘 중 하나를 고르는 주문 (주문, Boros Charm·Cryptic Command·Temur Charm·Blessed Alliance) · 쓸 때 두세 효과 중 하나나 둘을 고르면 → 강화, 눕히기, 보호, 희생 강요 등이 상황에 맞게 일어난다. 한 장이 여러 상황을 덮는다
- 상대에게 선물을 약속하면 덤 (주문·장비·생물, Crumb and Get It·Starforged Sword·Scrapshooter·Dawn's Truce) · 쓸 때 상대에게 선물을 주겠다고 하면 → 파괴 불가, 공짜 장착, 제거 같은 덤이 붙는다
- 추가 비용을 내고 내면 나올 때 덤 (생물, Goblin Bushwhacker·Keldon Overseer·Tempest Owl·Gatekeeper of Malakir) · 쓸 때 값을 더 냈으면 → 나올 때 부대 강화, 하나 빌리기, 눕히기, 희생 강요가 일어난다. 급하면 싸게, 여유 있으면 크게 낸다

## 13. 쓸 수 있는 때가 정해져 있거나 넓어진다

검색어: 타이밍, 내 턴에만, 상대 턴에, 한 번만, 이야기, 장

- 내 주요 시점에 쓰면 덤 (주문, Code of Constraint·Arrester's Zeal·Sphinx's Insight) · 언제든 쓸 수 있는 주문을 굳이 내 주요 단계에 쓰면 → 묶기, 비행, 생명 회복 같은 덤이 붙는다. 기습과 덤 가운데 고르게 된다
- 내 턴과 남의 턴에 달라지는 힘 (지속·생물, Glory of Warfare·Vibrating Sphere·Angry Mob) · 내 턴에는 공격력, 남의 턴에는 방어력이 → 오르거나 내린다. 공격할 때와 막을 때 얼굴이 다르다
- 내 턴에만 보호·능력 (생물·지속, Bedrock Tortoise·Miriam, Herd Whisperer·At Knifepoint) · 내 턴 동안만 → 내 생물이 대상이 되지 않거나 선제 공격, 생명 흡수 등을 얻는다. 상대 턴에는 평범하다
- 한 번뿐인 능력을 한 번 더 (생물, Wonder Man, Hollywood Hero) · 놓인 동안 → 게임 중 정해진 횟수만 쓰는 강화 능력을 한 번 더 쓴다
- 한 능력은 게임에 한 번 (생물, Audacious Knuckleblade) · 자원을 내면 → 각 능력을 딱 한 번씩만 쓴다. 언제 태울지가 고민이다
- 장이 넘어가며 다른 효과 (이야기 지속, Kiora Bests the Sea God·The Shattered States Era·War of the Spark) · 턴마다 한 장씩 넘어가 → 1장은 파괴나 빌리기, 2장은 묶기, 3장은 강화나 빼앗기처럼 정해진 순서로 터진다. 모두가 다음 일을 미리 본다
- 이야기의 장을 골라 시작 (생물, Barbara Wright) · 놓인 동안 → 내 이야기 카드가 나올 때 몇째 장부터 시작할지 고른다. 앞장을 건너뛰고 마지막을 서두를 수 있다
- 동료의 능력을 상대 턴에도 (주문, Jace's Machinations) · 쓰면 → 턴 끝까지 특정 플레인즈워커의 능력을 누구 턴에나 쓴다
- 쓰는 순간 터지는 덤 (생물, Elder Deep-Fiend·Bearer of Silence·Breaker of Creation) · 나온 때가 아니라 쓴 때 → 상대 것 넷을 눕히거나 희생시키거나 회복한다. 막혀도 덤은 얻는다
- 상대 턴에 주문을 쓰면 (생물·지속, Dream Spoilers·Breath of the Sleepless) · 남의 턴에 주문(또는 생물 주문)을 쓸 때마다 → 상대 생물이 약해지거나 눕는다. 자원을 남겨 상대 턴에 움직인다
- 상대 턴의 첫 주문에 반응 (생물, Stinging Lionfish) · 상대 턴마다 첫 주문을 쓰면 → 대지 아닌 것 하나를 눕히거나 세운다
- 갓 나온 생물도 눕히는 능력을 바로 씀 (유물·생물, Thousand-Year Elixir·Dynaheir, Invoker Adept) · 놓인 동안 → 나온 턴에도 자기를 눕혀 쓰는 능력을 쓸 수 있다
- 조건이 맞으면 상대 턴에도 쓰는 주문 (주문·생물, Flash Photography·Illusion Spinners·Bard's Company) · 내 것을 대상으로 하거나 특정 종족이 있으면 → 느린 주문이나 생물을 언제든 쓴다
- 급히 쓰면 한 턴짜리 (부착, Ward of Lights) · 언제든 쓸 수 있지만 느린 주문을 못 쓰는 때에 쓰면 → 그 턴 끝에 희생된다. 기습과 지속 중에 고른다
- 이번 턴 모든 주문을 언제든 (대지, Emergence Zone) · 자원을 내고 이 대지를 희생하면 → 이번 턴 느린 주문과 생물도 언제든 쓴다. 상대 턴에 통째로 움직인다
- 동료의 능력을 한 턴에 두 번 (유물, The Chain Veil) · 자원 넷을 내고 눕히면 → 내 플레인즈워커마다 이번 턴 능력을 한 번 더 쓴다

## 14. 유지하려면 계속 값을 치러야 하거나 스스로 사라진다

검색어: 유지비, 매 턴 희생, 자동 희생, 받침이 있어야

- 희생할지 함께 무너질지 (지속, Pillar Tombs of Aku) · 각자 턴 시작에 생물 하나를 희생할 수 있고 → 안 하면 그 사람이 생명 5를 잃고 이 카드도 사라진다
- 두 번 쓰면 사라짐 (부착, Call of the Full Moon) · 지난 턴에 한 사람이 주문을 둘 이상 썼으면 → 이 카드를 희생한다
- 동료가 없으면 스스로 희생 (생물·대지, Glimmervoid·Stenchskipper·Mark of the Oni) · 턴 끝에 내게 특정 종족·유물·생물이 없으면 → 이 카드를 희생한다
- 커지면 놓치는 지배 (부착, Domestication) · 빼앗은 생물의 공격력이 4 이상이면 턴 끝에 → 이 카드를 희생하고 생물도 돌아간다
- 동전을 져서 사라짐 (지속, Planar Chaos) · 내 턴 시작에 동전을 던져 → 지면 이 카드를 희생한다
- 다른 카드가 있으면 사라짐 (생물, Reclusive Wight) · 내 턴 시작에 대지 아닌 다른 내 카드가 있으면 → 희생한다. 홀로 두어야 산다
- 매 턴 생물을 바쳐야 하는 카드 (생물·부착, Oni Possession·Demonic Taskmaster·Greater Harvester·Puppet Conjurer) · 내 턴 시작마다 → 내 생물(또는 아무 카드) 하나를 희생한다. 몸집이 큰 대신 먹이를 계속 댄다
- 특정 동료가 있으면 대가 면제 (생물, Painwracker Oni·Scourge of Numai) · 내 턴 시작에 오우거가 없으면 → 생물을 희생하거나 생명을 잃는다
- 바친 생물만큼 회복 (생물, Doomgape) · 내 턴 시작에 생물 하나를 희생하고 → 그 방어력만큼 생명을 얻는다
- 제 스스로 눕는 생물 (생물, Tiger-Seal) · 내 턴 시작마다 → 자기가 눕는다. 다른 방법으로 세워야 싸울 수 있다
- 해마다 불어나는 유지비 (생물, Phyrexian Soulgorger·Polar Kraken·Herald of Leshrac) · 내 턴 시작마다 표시가 하나씩 쌓이고 표시 수만큼 → 생물이나 대지를 희생해야 유지된다. Herald는 거꾸로 남의 대지를 그만큼 빼앗아야 한다
- 다음 턴에 값을 한 번 더 (생물, Skizzik Surger) · 나온 다음 내 턴 시작에 대지 둘을 희생하지 않으면 → 이 생물을 잃는다
- 상대가 생물을 쓰면 사라짐 (생물, Straw Golem) · 상대가 생물 주문을 쓰면 → 희생한다. 값보다 센 대신 수명이 상대 손에 있다
- 전장이 비면 사라짐 (지속, Last Laugh·Task Mage Assembly·Mana Vortex) · 전장에 생물(이나 대지)이 하나도 없으면 → 이 카드를 희생한다
- 내가 주문을 쓰면 사라짐 (생물, Illusory Demon·Skittering Horror·Juju Bubble) · 내가 주문(또는 생물 주문, 카드)을 쓰면 → 희생한다. 싸고 센 것을 마지막에 내고 손을 멈춘다
- 있어야 할 것이 없으면 바로 희생 (생물, Merchant Ship·Covetous Dragon·Emperor Crocodile·Tethered Griffin) · 섬, 유물, 다른 생물, 지속물이 하나도 없게 되는 순간 → 희생한다. 상대는 받침을 노린다
- 있으면 안 될 것이 있으면 희생 (생물, Goblins of the Flarg·Endangered Armodon·Endrek Sahr, Master Breeder) · 드워프, 방어력 낮은 생물, 부하 일곱을 갖게 되면 → 희생한다. 덱 짜기를 좁히거나 부하를 제때 써 없애게 한다
- 다음 대지를 놓으면 사라짐 (대지, City of Traitors) · 다른 대지를 놓으면 → 이 대지를 희생한다. 큰 자원을 받는 동안 대지를 멈춘다
- 어떤 능력이 생기면 희생 (생물, Floodgate·Phyrexian Devourer) · 비행을 얻거나 공격력이 7 이상이 되면 → 희생한다. 일부러 채워 터뜨리는 효과와 짝을 이룬다

## 15. 플레이어가 쌓고 쓰는 자원을 다룬다

검색어: 자원, 마나, 에너지, 기운, 자원 추가

- 각자 차례에 자원을 줌 (유물·생물, Blinkmoth Urn·Magus of the Vineyard) · 누구든 자기 첫 주요 단계에 → 자원을 받는다. 유물 수만큼 주는 것은 유물이 서 있을 때만이라 상대 턴 전에 눕히면 나만 쓴다
- 대지를 다 썼으면 회복 (지속, Well of Life) · 내 턴 끝에 서 있는 대지가 없으면 → 생명을 얻는다
- 적게 가진 동안 회복 (대지, Sheltered Valley) · 내 턴 시작에 대지가 셋 이하면 → 생명을 얻는다. 대지를 더 놓지 않을 이유가 된다
- 따로 모은 기운으로 켜기 (지속·생물·탈것, Scurry of Gremlins·Bespoke Battlewagon·Gonti's Machinations) · 턴이 지나도 남는 기운을 쌓아 정해진 만큼 내면 → 부대 강화, 생물화, 생명 흡수가 일어난다
- 기본 대지를 모두 다시 세움 (주문, Early Harvest) · 쓰면 → 고른 사람의 기본 대지가 모두 서서 자원을 두 번 쓴다
- 상대 대지를 보고 기운을 얻음 (탈것, The Motherlode, Excavator) · 나올 때 상대의 특수 대지 수만큼 → 쌓아 두는 기운을 얻는다
- 쌓이는 기운을 가장 센 생물만큼 (생물, Peema Aether-Seer·Robobrain War Mind) · 나올 때 내 가장 높은 공격력이나 유물 생물 수만큼 → 남겨 두고 쓰는 기운을 얻는다
- 정해진 색을 누가 쓰면 다시 세움 (유물, Malachite Talisman) · 누가 특정 색 주문을 쓸 때 자원을 내면 → 아무 카드 하나를 세운다
- 무색 자원이 하나 더 (지속·생물, Forsaken Monument·Ultima, Origin of Oblivion) · 대지나 카드를 눕혀 무색 자원을 내면 → 하나 더 얻는다
- 낸 기운과 힘이 같은 생물만 보호 (주문, Localized Destruction) · 모든 것을 부수기 전에 쌓아 둔 기운을 내면 → 공격력이 낸 수와 같은 내 생물만 파괴되지 않는다. 덱의 공격력을 맞춘다
- 눕힌 만큼 다시 세우는 값 (유물·생물, Basalt Monolith·Blizzard Elemental) · 자원을 내면 → 이 카드가 바로 다시 선다. 내는 자원과 얻는 자원이 맞물리면 되풀이된다

## 16. 대지에 조건을 걸거나 대지를 싸움에 쓴다

검색어: 대지, 대지 생물, 대지 파괴, 대지 종류 수, 자원원

- 턴 시작에 내 대지가 모두 사라짐 (생물, Taniwha) · 내 턴 시작마다 → 내 대지가 다음 내 턴까지 없는 것이 된다. 큰 몸집의 대가로 자원이 끊긴다
- 대지가 일곱이면 전부 파괴 (지속, Impending Disaster) · 내 턴 시작에 전장의 대지가 일곱 이상이면 → 이 카드를 희생하고 대지를 모두 부순다. 언제 터질지 모두가 보며 대비한다
- 서로 대지 하나씩 (주문, Boom) · 내 대지와 남의 대지 하나를 → 함께 부순다
- 가진 대지 종류 수가 힘 (주문·생물, Might of Alara·Territorial Maro·Exotic Disease·Drag to the Bottom) · 내 기본 대지 종류(최대 다섯) 수만큼 → 능력치, 약화, 피해, 회복이 커진다. 여러 색 대지를 고루 깔게 된다
- 종류마다 대지 하나씩만 남김 (주문, Global Ruin) · 각자 기본 대지 종류별로 하나씩 골라 → 나머지 대지를 희생한다. 여러 색을 쓴 사람이 덜 잃는다
- 대지를 싸우는 생물로 키움 (주문, Earth Rumble·Earthshape·Rockalanche) · 내 대지 하나에 성장 표시를 놓아 생물로 만들고 → 이어 맞싸움을 하거나 그 대지보다 약한 내 생물을 보호한다
- 뒤늦게 놓으면 누워서 나오는 대지 (대지, Hive of the Eye Tyrant) · 다른 대지가 둘 이상 있으면 → 누운 채 나온다. 초반 대지로 먼저 놓게 된다
- 섬만 다시 서지 않음 (지속, Choke·Back to Basics·Arena of the Ancients·Root Cage) · 놓인 동안 → 섬, 특수 대지, 전설 생물 등 정해진 종류가 서지 않는다. 한 가지 덱을 겨냥한다
- 내 대지는 서서 나옴 (지속, Warp Speed·Vigorous Farming) · 놓인 동안 → 누워서 나오던 대지도 바로 쓴다
- 대지를 두고 벌이는 서로의 저울질 (생물, Raiding Party) · 특정 종족을 희생하면 각자 서 있는 흰 생물을 눕힌 수의 두 배만큼 평원을 지킬 수 있고 → 지키지 못한 평원은 모두 부서진다
- 이름이 다른 대지 수가 힘 (생물, Species 8472·Captain Pike, Fullness of Time·Colossal Clone Master) · 내 대지의 서로 다른 이름 수만큼 → 능력치나 회복이 커진다. 같은 대지 여러 장을 피한다
- 대지 하나를 생물로 (주문, Verdant Touch·Hydroform·Siege of Towers) · 쓰면 → 대지 하나가 턴 끝까지 또는 영영 생물이 된다. 상대 대지를 생물로 만들어 생물 제거로 없애기도 한다
- 대지 수만큼 큰 대지 생물 (단계 지속, A-Druid Class) · 셋째 단계에 이르면 → 내 대지 하나가 내 대지 수만큼 큰 생물이 되어 바로 공격한다
- 서서 나오면 덤을 고르는 대지 (대지, Q Continuum) · 이 대지가 누운 채가 아니라 선 채 나오면 → 효과 하나를 고른다
- 나올 때 쓴 대지를 되돌려 받음 (생물, Zacama, Primal Calamity·Woodcaller Automaton) · 손에서 써서 나오면 → 내 대지가 모두, 또는 하나가 다시 선다. 큰 값을 냈어도 이어서 더 쓴다
- 낸 만큼 대지가 다시 섬 (생물·부착, Palinchron·Cloud of Faeries·Treachery) · 나올 때 → 대지 둘, 다섯, 일곱까지 세운다. 사실상 공짜이고 대지가 한 번에 자원을 많이 내면 오히려 남는다
- 대지를 놓으면 다른 대지가 모두 누움 (지속, Tectonic Instability) · 누구든 대지를 놓으면 → 그 사람의 대지가 모두 눕는다. 대지는 자원을 다 쓴 뒤 마지막에 놓게 된다
- 동료가 대지를 병사로 (플레인즈워커, Nissa, Vital Force·Koth of the Hammer·Wrenn and Realmbreaker) · 충성도를 올리며 대지를 세우고 → 턴 끝이나 다음 내 턴까지 3/3에서 5/5 생물로 싸우게 한다. 자원을 내고도 공격한다
- 내 대지 둘로 남의 대지 하나 (생물, Keldon Arsonist) · 자원 하나와 대지 둘을 희생하면 → 대지 하나를 부순다
- 대지를 바쳐 상대 특수 대지를 부숨 (대지, Dust Bowl) · 자원과 대지 하나를 내면 → 기본이 아닌 대지를 부순다. 턴마다 되풀이할 수 있다
- 특수 대지를 부수면 다시 섬 (생물, Helldozer) · 자원을 내고 눕히면 대지를 부수고 → 기본 대지가 아니었으면 다시 서서 또 부순다
- 눈 덮인 대지에서만 나오는 값 (생물·대지, Faceless Haven·Ascendant Spirit·Diamond Faerie) · 눈 카드에서 난 자원만 받아 → 생물이 되거나 자란다. 대지를 눈 대지로 채운다
- 대지 하나로 남의 대지 하나를 턴마다 (생물, Army Ants·Wasteland) · 눕히고 대지(또는 이 대지 자신)를 희생하면 → 대지나 특수 대지를 부순다
- 상대 대지를 섬으로 (생물, Kukemssa Serpent·Dreamwinder) · 자원과 섬 하나를 바치면 → 상대 대지가 턴 끝까지 섬이 된다. 상대가 필요한 색을 못 낸다
- 낸 만큼 대지 파괴 (생물, Orcish Settlers) · 자원을 많이 내고 희생하면 → 대지 여럿을 한꺼번에 부순다
- 대지를 세우거나 병사로, 둘 다 (주문, Rude Awakening) · 내 대지를 모두 세우기와 2/2 생물로 만들기 중 고르며 → 둘을 이으면 자원을 다 쓰고도 대지로 공격한다

## 17. 내 것을 바치거나 나중에 갚고 이득을 얻는다

검색어: 희생, 제물, 대가, 턴 끝 희생, 시한부

- 나올 때 제물을 바쳐 몸집을 정함 (생물, Dracoplasm·Wood Elemental) · 나올 때 생물이나 대지를 원하는 만큼 희생해 → 바친 것의 능력치 합 등이 자기 능력치가 된다
- 나올 때 대지를 모두 바침 (부착·지속, Overlaid Terrain) · 나올 때 → 내 대지를 모두 희생한다
- 한 턴 쓰고 버리는 생물 (생물, Blistering Firecat·Skizzik) · 턴 끝에 → 희생한다. 추가 비용을 냈으면 남는 것도 있다
- 곁의 생물을 모두 바침 (생물, Plague Reaver) · 내 턴 끝에 → 자기 말고 내 생물을 모두 희생한다
- 터지기 전에 떠넘길 폭탄 (지속, Measure of Wickedness) · 내 턴 끝에 → 이 카드를 희생하고 생명 8을 잃는다. 그 전에 상대에게 넘기는 수를 노린다
- 내 대지가 모두 누움 (생물, Troublesome Spirit) · 내 턴 끝에 → 대지가 다 누워 상대 턴에 쓸 자원이 없다
- 가진 만큼 생명을 잃음 (아바타, Morinfen Avatar) · 내 턴 시작에 → 내 카드 하나당 생명 1을 잃는다
- 크게 키우고 희생 (유물, Junkyo Bell) · 내 턴 시작에 내 생물 하나가 내 생물 수만큼 커지고 → 턴 끝에 희생된다
- 추가 턴을 얻고 그 턴 끝에 패배 (주문, Chance for Glory) · 내 생물을 파괴되지 않게 하고 턴을 한 번 더 얻지만 → 그 턴 끝에 진다. 두 턴 안에 끝낼 때만 쓴다
- 죽인 수만큼 값을 치름 (주문, Rain of Daggers) · 상대 생물을 모두 부수고 → 부순 하나마다 내 생명을 잃는다
- 만든 분신을 마지막 장에 희생 (이야기 지속, The Apprentice's Folly) · 셋째 장에서 → 앞서 만든 특정 종족 생물을 모두 희생한다. 그 전에 써먹어야 한다
- 특정 종족·종류를 먹고 쓰는 능력 (생물·지속, Goblin Trashmaster·Ravenous Baloth·Sylvan Safekeeper·Lithatog) · 고블린, 짐승, 숲, 유물, 대지 중 정해진 것을 희생하면 → 파괴, 회복, 보호, 능력치를 얻는다. 자원 없이 언제든 써서, 어차피 죽을 카드를 먼저 먹인다
- 생물을 먹고 커지거나 버팀 (생물, Bloodthrone Vampire·Yahenni, Undying Partisan·Butcher of the Horde) · 다른 생물을 희생할 때마다 → 턴 끝까지 능력치, 파괴 불가, 고른 능력을 얻는다
- 원하는 만큼 희생해 회복 (주문, Renounce) · 내 카드를 원하는 만큼 희생하면 → 하나마다 생명 2를 얻는다. 어차피 쓸릴 때 회수한다
- 희생한 수만큼 커지는 주문 (주문, Vicious Betrayal·Devouring Rage·Devouring Greed) · 쓸 때 생물이나 특정 종족을 원하는 만큼 희생하면 → 그 수만큼 강화나 생명 흡수가 커진다
- 유물을 깨워 쓰고 희생 (생물, Depthshaker Titan) · 나올 때 내 유물들을 3/3 생물로 만들고 → 턴 끝에 희생한다. 끝내기용이다
- 지속물이 되는 순간 생명이 15 (지속, Form of the Dinosaur) · 나올 때 → 내 생명이 15가 된다. 그보다 적었으면 회복이다
- 나오는 값으로 희생 (생물·대지, Kjeldoran Dead·Lotus Field·Ugin's Construct·Death Pit Offering) · 나올 때 → 생물, 대지 하나나 둘, 색 있는 카드, 내 생물 전부를 희생한다. 값보다 센 카드의 대가다. 자기를 바칠 수도 있다
- 나올 때 하나를 바치면 제거 (생물, Cavalier of Night·Skyfisher Spider·Ravenous Rotbelly) · 나올 때 다른 생물을 희생하면 → 상대 것을 부수거나, 바친 수만큼 상대마다 희생하게 한다. 죽을 때 이득인 생물을 바친다
- 나올 때 바치면 터지는 능력 (생물, Rot-Tide Gargantua·Infernal Captor·Minister of Pain) · 나올 때 생물(자기도 됨)을 희생하는 선택을 하면 → 상대마다 희생, 하나 빌리기, 상대 전체 약화가 일어난다
- 특정 주문을 쓸 때 희생해 제거 (생물, Wasp of the Bitter End) · 정해진 플레인즈워커를 쓸 때 이 생물을 희생하면 → 생물 하나를 부순다
- 희생한 방어력만큼 회복하며 제거 (주문, Severed Strands·Worthy Cause) · 생물을 희생하면 → 그 방어력만큼 생명을 얻고 상대 생물을 부수기도 한다. 어차피 죽을 생물을 바친다
- 단서·음식·유물을 바쳐 쓰는 능력 (생물, Gyome, Master Chef·Osgir, the Reconstructor·Ezrim, Agency Chief) · 자원 조금과 유물 하나를 희생하면 → 보호, 강화, 고른 능력을 얻는다
- 값을 내고 동료를 바쳐 버팀 (생물, Pitiless Pontiff·Kels, Fight Fixer·Unrooted Ancestor) · 자원 하나와 다른 생물을 희생하면 → 턴 끝까지 파괴되지 않는다
- 이름난 제물이면 더 큰 효과 (유물, Bubbling Cauldron) · 생물을 희생하면 생명 4를 얻고 → 정해진 이름의 생물이면 상대마다 생명 4를 잃고 나는 그만큼 얻는다
- 동료를 바쳐 내 대지를 병사로 (생물, Thelonite Druid) · 생물 하나를 희생하면 → 내 숲이 모두 턴 끝까지 2/3 생물이 된다
- 짝을 맞춰 바쳐 제거 (생물, General Kudro of Drannith·Eater of Hope·Breya, Etherium Shaper) · 인간 둘, 다른 생물 둘, 유물 둘을 희생하면 → 생물을 부수거나 효과를 고른다
- 크게 만들고 턴 끝에 희생 (생물·유물, Deathknell Kami·Celestial Sword) · 자원을 내면 생물이 이번 턴 커지고 → 턴 끝에 희생된다
- 바친 생물의 힘을 상대에게 (생물, Catapult Fodder·Blood-Chin Fanatic·Jarad, Golgari Lich Lord) · 다른 생물을 희생하면 → 그 공격력이나 방어력만큼 상대가 생명을 잃는다. 전투가 막혀도 큰 몸을 던져 끝낸다
- 수를 정해 바쳐 약하게 (생물, Chatterfang, Squirrel General) · 자원 하나와 다람쥐 여럿을 희생하면 → 그 수만큼 생물의 공격력이 오르고 방어력이 내린다
- 내 것만 부수는 능력 (생물, Rats of Rath·Zabaz, the Glimmerwasp) · 자원 하나를 내면 → 내 유물, 생물, 대지를 부순다. 부서질 때 이득인 카드나 빼앗길 카드를 스스로 치운다
- 많이 쓰면 터지는 강화 (생물, Nalathni Dragon·Pyric Salamander) · 자원을 낼 때마다 공격력이 오르고 → 한 턴 네 번 이상(또는 한 번이라도) 썼으면 턴 끝에 희생한다
- 던져 올리고 부서짐 (생물·유물, Mogg Cannon·Stone Giant·Lowland Oaf) · 눕히면 내 다른 생물이 이번 턴 날고 → 턴 끝에 부서지거나 희생된다
- 특정 대지를 먹고 버팀·커짐 (생물, Foratog·Uktabi Wildcats·Valleymaker) · 숲 하나를 희생하면 → 커지거나, 파괴를 한 번 넘기거나, 고른 사람이 자원 셋을 얻는다
- 날려 주고 끝에 희생 (생물, Krovikan Elementalist) · 자원을 내면 → 내 생물이 이번 턴 날고 턴 끝에 희생된다
- 키우고 터뜨림 (유물, Puffer Extract·Chimeric Coils) · 낸 만큼 이번 턴 커지고 → 턴 끝에 부서지거나 희생된다
- 큰 대가로 끝나는 선택지 (지속, Night Out in Vegas) · 이 선택을 하면 → 생명 15를 잃고 이 카드를 희생한다

## 18. 주문이나 능력을 한 번 더 일으킨다

검색어: 주문 복사, 능력 복사, 두 번 발동, 다음 주문, 연쇄 복사

- 희생한 힘만큼 충성도로 태어나는 복사 (플레인즈워커, Ob Nixilis, the Adversary) · 쓸 때 생물을 희생하면 → 그 공격력을 시작 충성도로 하는 복사본이 하나 더 나온다
- 주문 복사 (주문, Twincast·Fork·Display of Power) · 쓰면 → 발동 중인 주문 하나(또는 여럿)를 한 번 더 일으키고 대상을 새로 고른다. 상대의 큰 주문도 베낄 수 있다
- 능력 복사 (주문·지속, Virtue of Knowledge·Return the Favor) · 쓰면 → 카드가 아니라 발동한 능력을 한 번 더 일으킨다
- 생물 주문 복사 (주문, Double Major) · 내 생물 주문이 발동 중일 때 쓰면 → 같은 생물이 하나 더 나온다. 전설이어도 복사본은 전설이 아니라 둘 다 남는다
- 당한 사람이 되쏘는 연쇄 (주문, Chain of Acid) · 하나를 부수면 → 그 주인이 이 주문을 복사해 새 대상을 고를 수 있다. 복수가 이어진다
- 다음에 쓰는 주문을 예약 복사 (이야기 지속, The Clone Saga·Summon: G.F. Cerberus) · 그 장이 열린 턴에 → 다음에 쓰는 생물 주문이나 순간 주문이 복사된다. 그 턴에 맞춰 큰 주문을 아껴 둔다
- 이번 턴 쓰는 주문이 모두 복사됨 (이야기 지속, The Mirari Conjecture) · 셋째 장이 열린 턴 끝까지 → 순간·느린 주문을 쓸 때마다 복사된다. 그 턴에 몰아 쓴다
- 자동 발동이 한 번 더 (지속·생물·유물, Panharmonicon·Teysa Karlov·Ancient Greenwarden·Annie Joins Up) · 놓인 동안 생물이 나올 때, 죽을 때, 대지가 나올 때 등 정해진 계기로 내 카드가 저절로 발동하면 → 한 번 더 발동한다. 특정 종족이나 전설, 작은 생물의 발동만 늘리는 것도 있다
- 빼앗은 카드의 발동만 두 번 (생물, Jabs, Mistress of Mockery) · 놓인 동안 → 본래 남의 것인 내 카드의 자동 발동이 한 번 더 일어난다
- 여섯을 모으면 두 번 발동 (지속, Sanctum of All) · 성소가 여섯 이상이면 → 다른 성소들의 자동 발동이 한 번씩 더 일어난다
- 상대의 등장 효과가 안 터짐 (생물, Elesh Norn, Mother of Machines) · 놓인 동안 → 무엇이 나와도 상대 카드의 자동 발동이 일어나지 않는다
- 상대 생물의 등장 효과를 따라 함 (생물, Aboleth Spawn) · 상대 생물이 나오며 제 효과를 발동하면 → 내가 그 효과를 복사하고 대상을 새로 고를 수 있다
- 동료를 눕힌 수만큼 복사 (주문, Exterminate!·Psionic Ritual) · 쓸 때 서 있는 특정 종족을 눕힐 때마다 → 주문이 하나씩 더 복사된다
- 상대 주문의 대상을 돌림 (생물, Goblin Flectomancer) · 자기를 희생하면 → 발동 중인 순간·느린 주문의 대상을 새로 정한다
- 왼쪽 사람에게 이어지는 싸움 (주문, Barroom Brawl) · 내 생물이 왼쪽 상대의 생물과 싸우면 → 그 상대도 이 주문을 복사해 자기 왼쪽과 싸울 수 있다
- 남도 복사할지 묻는 제안 (주문, Tempt with Mayhem) · 주문 하나를 정해 상대마다 복사할 기회를 주고 → 받아들인 사람 수만큼 내 복사도 는다. 상대끼리 눈치를 본다
- 모두의 주문이 복사되는 턴 (주문, Bonus Round) · 쓰면 → 턴 끝까지 누가 쓰든 순간·느린 주문이 복사된다. 내가 몰아 쓰는 턴에 쓴다
- 다음 주문을 예약 복사하는 생물 (생물, Flamehold Grappler) · 나온 턴에 → 다음에 쓰는 주문이 무엇이든 복사된다
- 같은 턴 쓴 주문 수만큼 복사 (주문, Show of Confidence·Sage of the Skies) · 쓸 때 이번 턴 먼저 쓴 주문이 있으면 → 그 수만큼(또는 한 번) 복사된다. 싼 주문을 먼저 늘어놓고 마지막에 쓴다
- 지휘관을 쓴 횟수만큼 복사 (주문·생물, Fury Storm·Hatut Zeraze Strike Force) · 쓸 때 이 게임에서 지휘관을 대기 자리에서 쓴 횟수만큼 → 복사된다. 지휘관이 자꾸 죽은 것이 이득이 된다
- 조건이 맞으면 스스로 복사 (주문, Ancestral Communion·Mentor's Guidance·Social Snub) · 쓸 때 지휘관, 특정 직업, 생물을 갖고 있으면 → 한 번 더 복사된다
- 낸 만큼 스스로 복사 (주문, Photon Blast Barrage·Brass Knuckles) · 쓰는 순간 → 낸 값만큼 또는 무조건 한 번 자기를 복사한다. 원본이 막혀도 복사본은 남는다
- 다음 주문을 여러 번 복사 (주문, Storm King's Thunder·Complete the Circuit·Teach by Example) · 먼저 써 두면 → 이번 턴 다음 순간·느린 주문이 한 번, 두 번, 또는 낸 만큼 복사된다
- 주문이든 동료 능력이든 다음 것을 복사 (주문, Repeated Reverberation) · 써 두면 → 이번 턴 다음 순간·느린 주문이나 플레인즈워커 능력이 두 번 더 일어난다
- 나올 때 주문을 복사 (생물, Dualcaster Mage·Naru Meha, Master Wizard·Lutri, the Spellchaser) · 발동 중인 순간·느린 주문이 있을 때 내면 → 그것을 복사하고 대상을 새로 고른다. 생물과 복사를 한 장으로 얻는다
- 대상이 하나인 주문이 모두에게 퍼짐 (장소, Glimmervoid Basin) · 대상이 하나뿐인 순간·느린 주문을 누가 쓰면 → 가능한 모든 대상에 하나씩 복사된다. 강화도 제거도 전체로 번진다
- 남이 쓴 주문을 모두가 복사 (지속, Hive Mind) · 누가 순간·느린 주문을 쓰면 → 다른 모두가 그 복사본을 갖는다. 내게 필요 없는 상대에게도 이득이 가므로 모두에게 해로운 주문을 고른다
- 누가 쓰든 주문이 복사되는 장소 (장소, Izzet Steam Maze) · 놓인 동안 누구든 순간·느린 주문을 쓰면 → 쓴 사람이 한 번 더 일으킨다
- 값을 안 내면 내가 베낌 (생물, Wandering Archaic) · 상대가 순간·느린 주문을 쓸 때 자원 둘을 더 내지 않으면 → 내가 그 주문을 복사한다
- 동료 능력을 두 번 (부착·생물, Rowan's Talent·Ertha Jo, Frontier Mentor) · 붙은 플레인즈워커의 능력이나 생물·사람을 대상으로 한 능력을 쓰면 → 그 능력이 복사된다
- 특정 종류 주문마다 복사 (생물·지속, Reflections of Littjara·Archmage of Echoes·Lucky Clover·Cloven Casting) · 정해진 종족, 색, 종류의 주문을 쓸 때마다 → 그 주문이 복사된다. 생물 주문이면 생물이 둘 나온다. 값을 조금 더 내야 하는 것도 있다
- 복사본이 조금 달라짐 (생물, Tawnos, the Toymaker·Salinae, the Ocean Mother·Spinerock Tyrant) · 쓴 주문이 복사되되 → 복사본은 유물을 겸하거나 1/1 물고기가 되거나 피해가 영구 약화로 바뀐다. 능력치보다 효과가 좋은 생물을 고른다
- 남의 카드를 쓸 때마다 복사 (생물, The Magic Bandit) · 본래 내 것이 아닌 주문을 쓰거나 대지를 놓으면 → 복사된다
- 한 종족 주문에 전부 복사 (생물, Ulalek, Fused Atrocity) · 엘드라지 주문을 쓸 때 자원 둘을 내면 → 발동 중인 내 주문과 능력이 모두 복사된다
- 한 번 쓰고 버리는 복사 약속 (계략, Reality Is Mine to Control) · 켜 두었다가 원하는 주문을 쓸 때 버리면 → 그 주문을 복사한다
- 이름을 정한 주문만 복사 (지속, Double Stroke) · 시작 전에 정한 이름의 순간·느린 주문을 쓸 때마다 → 복사된다. 한 장을 중심으로 덱을 짠다
- 앞서 쓴 주문 수만큼 복사 (지속, Thousand-Year Storm) · 순간·느린 주문을 쓸 때마다 → 이번 턴 그 전에 쓴 수만큼 복사된다. 마지막 하나가 폭발한다
- 동료를 노린 주문만 복사 (지속, Echoing Boon) · 정한 이름의 내 생물을 대상으로 순간·느린 주문을 쓰면 → 복사된다
- 값을 내면 주문을 복사 (유물·생물, Mirari·Mica, Reader of Ruins·Aziza, Mage Tower Captain) · 순간·느린 주문을 쓸 때 자원 셋, 유물 하나 희생, 생물 셋 눕히기 가운데 정해진 값을 내면 → 복사된다
- 주문마다 조건 없이 복사 (지속, Swarm Intelligence) · 놓인 동안 → 내 순간·느린 주문이 모두 복사된다
- 매 턴 첫 주문만 복사 (지속·생물, Double Vision·Kalamax, the Stormsire) · 턴마다 처음 쓰는 순간·느린 주문이 → 복사된다. Kalamax는 자기가 누워 있을 때 순간 주문만이다. 남의 턴에도 처음이면 되므로 턴마다 하나씩 나눠 쓴다
- 매 턴 둘째 주문을 복사 (지속, Storm of Saruman) · 한 턴에 둘째로 쓰는 주문이 → 전설이 아닌 복사본을 하나 더 낸다. 싼 것을 먼저, 큰 것을 둘째로 쓴다
- 복사하면 상대도 함께 복사 (생물, Parnesse, the Subtle Brush) · 내가 주문을 복사할 때마다 → 상대 한 명에게도 복사본을 줄 수 있다. 흥정거리로 쓴다
- 주문 대상을 빼앗고 복사까지 (주문, Wild Ricochet) · 발동 중인 주문의 대상을 새로 정하고 → 그것을 복사해 또 대상을 정한다. 상대의 한 방이 두 배로 돌아간다
- 눕히기가 이어지는 연쇄 (주문, Chain Stasis) · 생물 하나를 눕히거나 세우면 → 그 주인이 자원을 내고 이 주문을 복사해 다시 쓸 수 있다
- 주문을 계속 복사하는 표식 (플레인즈워커, Will Kenrith·Jaya, Fiery Negotiator·Jace Reawakened) · 충성도를 크게 쓰면 → 앞으로(또는 이번 턴) 내 주문이 한 번이나 두 번 복사된다
- 능력을 복사하는 생물 (생물, The Peregrine Dynamo·Echo, Perceptive Prodigy·Abstruse Archaic) · 자원을 내고 눕히면 → 전설, 생물, 무색 카드가 발동한 내 능력을 한 번 더 일으킨다
- 나를 노린 주문만 복사 (지속, Mirror Sheen) · 나를 대상으로 한 순간·느린 주문이 있을 때 값을 내면 → 복사해 상대에게 돌린다
- 동료 둘을 눕혀 아무 주문이나 복사 (생물, Sigil Tracer) · 자원과 함께 서 있는 마법사 둘을 눕히면 → 누구의 주문이든 복사한다
- 복사본을 다시 복사 (생물, Errant, Street Artist) · 자원을 내고 눕히면 → 손에서 쓰지 않은 내 주문, 곧 복사로 생긴 것만 복사한다
- 주문의 주인이 복사 (생물, Meletis Charlatan) · 자원을 내고 눕히면 → 주문을 쓴 사람이 그것을 복사한다. 남의 주문이면 남이 이득을 본다
- 발동한 능력을 복사하는 도구 (유물, Strionic Resonator·Lithoform Engine) · 자원을 내고 눕히면 → 내 능력 하나가 한 번 더 일어난다. Lithoform Engine은 더 내면 주문이나 나올 카드까지 복사한다
- 복사 한 번을 턴마다 (유물, Twinning Staff) · 자원 일곱을 내고 눕히면 → 내 주문 하나를 복사한다
- 저절로 터진 능력을 두 번 복사 (생물, Mister Fantastic) · 네 색의 자원을 내고 눕히면 → 자동 발동 하나가 두 번 더 일어난다
- 다음 주문을 복사하는 유물 (유물, Cursed Recording) · 눕히면 → 이번 턴 다음 순간·느린 주문이 복사된다
- 상대 주문만 두 번 복사 (생물, Venser, Fervent Forger) · 고르면 → 상대의 순간·느린 주문을 두 번 복사해 내 것으로 쓴다

## 19. 다른 카드의 복사본이 된다

검색어: 복사, 클론, 변신, 도플갱어, 베끼기, 복제

- 뒤집힐 때마다 새로 베낌 (생물, Vesuvan Shapeshifter) · 나오거나 앞면이 될 때 다른 생물의 복사본이 되고 → 내 턴 시작에 다시 뒷면으로 돌아갈 수 있다. 앞면이 될 때마다 가장 좋은 것을 새로 베낀다
- 그 턴만 복사 (유물, Cursed Mirror) · 나올 때 전장의 생물 하나를 → 턴 끝까지 복사하고 바로 공격할 수 있다. 그 뒤에는 유물로 돌아간다
- 매 턴 다른 물건으로 변신 (생물, Absorbing Man) · 내 첫 주요 단계마다 → 다음 내 턴까지 유물, 지속물, 대지 하나의 복사본이 되면서도 4/4 생물로 남는다
- 턴마다 베낄 상대를 바꿈 (생물, Cryptoplasm) · 내 턴 시작에 → 다른 생물의 복사본이 되되 이 능력은 남아 다음 턴에 또 바뀐다
- 여럿이 한 생물로 변함 (주문, Polymorphous Rush·Augmenter Pugilist·Nanogene Conversion·Hall of Mirrors) · 생물 하나를 고르면 → 내 생물 여럿(또는 전장의 다른 모두)이 턴 끝까지 그것의 복사본이 된다. 작은 병사 떼가 한꺼번에 커진다
- 대지가 생물을 베낌 (주문, March from Velis Vel) · 특수 대지 종류를 고르면 → 그 종류의 내 대지가 모두 턴 끝까지 내 생물 하나의 복사본이 되어 바로 공격한다
- 한 생물을 다른 생물로 잠깐 바꿈 (주문, Cytoshape) · 쓰면 → 대상이 턴 끝까지 고른 생물의 복사본이 된다. 전투 중 상대 큰 생물을 하찮은 것으로 바꿀 수 있다
- 특정 종류가 나올 때마다 다시 베낌 (생물, Protean Thaumaturge) · 내 지속물이 나올 때마다 → 다른 생물의 복사본이 되되 이 능력은 지킨다
- 나오는 생물이 모두 이것이 됨 (생물, Essence of the Wild) · 놓인 동안 → 내 생물은 무엇이든 이 생물의 복사본으로 나온다. 1/1 토큰도 큰 몸이 되지만 개성은 사라진다
- 내 카드 전부가 하나로 (주문, Mirrorform) · 쓰면 → 대지 아닌 내 카드가 모두 고른 카드의 복사본이 된다
- 모두가 한 생물의 복사본 (주문, Mirrorweave) · 전설 아닌 생물 하나를 고르면 → 다른 모든 생물이 턴 끝까지 그것이 된다. 막기만 하는 벽을 골라 상대 공격을 멎게 할 수도 있다
- 내 다른 동료가 같은 능력을 나눠 가짐 (플레인즈워커, Kasmina, Enigma Sage) · 놓인 동안 → 다른 플레인즈워커들도 이 카드의 능력을 자기 충성도로 쓴다
- 베끼고 원본을 처치 (생물, Callidus Assassin) · 누운 채 전장의 생물을 베껴 나오면서 → 이름이 같은 다른 생물 하나를 부순다. 결국 원본을 빼앗은 셈이 된다
- 유물과 생물 사이에서 베낌 (주문, True Polymorph) · 둘을 고르면 → 한쪽이 영영 다른 쪽의 복사본이 된다. 유물이 생물이, 생물이 유물이 되기도 한다
- 보호하며 다른 생물로 (주문, Fleeting Reflection) · 내 생물이 대상이 되지 않게 되고 다시 서며 → 턴 끝까지 다른 생물의 복사본이 된다
- 새로 나온 동료를 그 턴 베낌 (생물, Sarkhan, Soul Aflame) · 내 용이 나오면 → 턴 끝까지 그 용의 복사본이 되어 나온 턴부터 함께 싸운다
- 나오는 것마다 따라 변함 (생물, Unstable Shapeshifter·Renegade Doppelganger) · 다른 생물이 나올 때마다 → 그것의 복사본이 된다. Unstable은 누구 것이든 강제로 변하고, Renegade는 내 것에 한해 그 턴만이다
- 쓴 생물을 기계 복제품으로 갈아 끼움 (생물, Prototype X-8) · 손에서 쓴 내 다른 생물이 나오면 → 그것을 희생하고 유물을 겸하는 같은 복제를 만든다. 나올 때 효과가 다시 터지고 죽을 때 효과도 얻는다
- 생물 아닌 주문을 쓸 때마다 다른 생물로 (생물, Hulkling, Young Avenger) · 생물 아닌 주문을 쓰면 → 턴 끝까지 다른 생물의 복사본이 되되 4/4와 비행은 지킨다
- 주문을 쓰면 동료로 변해 여럿이 됨 (생물, Muddle, the Ever-Changing) · 순간·느린 주문을 쓰면 → 턴 끝까지 내 비전설 생물의 복사본이 되고, 공격하면 상대마다 분신이 나간다
- 카드를 버려 바꿀 때마다 변신 (지속, Crystalline Resonance) · 손의 카드를 버리고 새로 뽑을 때마다 → 다음 내 턴까지 전장의 다른 카드 복사본이 된다
- 탄 사람을 닮는 기계 (탈것, Mindlink Mech) · 매 턴 처음 사람을 태우면 → 턴 끝까지 태운 비전설 생물의 복사본이 되되 4/3으로 난다. 태운 생물의 능력을 큰 몸으로 쓴다
- 나올 때 전장의 생물을 베낌 (생물, Clone·Mirror Image·Naga Fleshcrafter) · 나올 때 → 전장의 생물(또는 내 것만, 상대 것만) 하나의 복사본으로 들어온다. 상대가 센 것을 낼수록 내 카드도 세진다
- 베끼되 크기는 정해짐 (생물, Quicksilver Gargantuan·Gigantoplasm·Hulking Metamorph) · 복사본으로 나오되 → 7/7이거나 낸 자원만큼 크거나 자기 능력치를 지킨다. 능력은 좋은데 작은 생물을 고른다
- 베끼되 약점이나 무기가 붙음 (생물, Phantasmal Image·Evil Twin·Flesh Duplicate·Mocking Doppelganger) · 복사본으로 나오되 → 건드리면 희생되거나, 이름이 같은 것을 부수거나, 세 턴만 살거나, 같은 이름을 도발한다. 싼값이나 원본 견제가 붙는다
- 매 턴 새로 베끼는 도플갱어 (생물, Vesuvan Doppelganger) · 복사본으로 나온 뒤 내 턴 시작마다 → 다른 생물로 바꿀 수 있다. 색은 베끼지 않는다
- 생물이 아닌 것을 베낌 (지속·유물·생물, Copy Artifact·Copy Enchantment·Copy Land·Clever Impersonator) · 나올 때 → 유물, 지속물, 대지, 또는 대지 아닌 무엇이든 하나를 복사한다
- 베끼면서 제 능력도 지킴 (생물, Sakashima of a Thousand Faces) · 내 다른 생물의 복사본으로 나오되 → 이 카드의 원래 능력도 함께 갖는다
- 생물을 베낀 탈것 (탈것, Imposter Mech) · 나올 때 상대 생물을 베끼되 → 생물이 아니라 사람 셋의 힘으로 움직이는 탈것이 된다. 생물 제거를 피한다
- 이번 턴 나온 것을 베낌 (생물, Sakashima's Protege) · 나올 때 → 이번 턴에 나온 카드라면 무엇이든 하나의 복사본이 된다. 방금 낸 큰 것을 바로 둘로 만든다
- 아무 대지나 베끼는 대지 (대지, Vesuva) · 누운 채 나오며 → 전장의 대지 하나의 복사본이 된다
- 동료가 유물을 다른 것으로 (플레인즈워커, Saheeli, Sublime Artificer) · 충성도를 쓰면 → 내 유물 하나가 턴 끝까지 내 다른 유물이나 생물의 복사본이 된다
- 바친 생물이 되는 생물 (생물, The Ever-Changing 'Dane) · 자원 하나와 다른 생물을 희생하면 → 그 생물의 복사본이 되고 이 능력은 남는다
- 값을 내고 같은 종족을 베낌 (유물, Mirror of the Forebears) · 종족을 정해 두고 자원 하나를 내면 → 턴 끝까지 그 종족의 내 생물 복사본이 된다
- 대지를 베끼는 대지 (대지, Thespian's Stage) · 자원을 내고 눕히면 → 다른 대지의 복사본이 되되 이 능력은 남는다. 필요할 때마다 다른 대지로 바뀐다
- 무엇이든 되는 거울 (유물, Mirage Mirror) · 자원 둘을 내면 → 턴 끝까지 유물, 생물, 지속물, 대지 중 아무것의 복사본이 된다. 상황마다 막는 생물도 대지도 된다
- 종족 안에서 서로 변신 (생물, Shapesharer) · 자원을 내면 → 변신 종족 생물 하나가 다음 내 턴까지 아무 생물의 복사본이 된다. 상대 것도 바꿀 수 있다
- 무엇으로든 잠깐 변함 (생물, Impossible Man·Mizzium Transreliquat) · 자원을 내면 → 턴 끝까지 다른 카드의 복사본이 된다. 이름이나 이 능력은 남긴다
- 값을 낸 대지가 생물을 베낌 (대지, Shore Leave Planet·Hall of Echoes) · 자원을 많이 내면 → 이 대지가 턴 끝까지 내 생물 하나의 복사본이 된다. 전설 겹침 규칙도 피한다
- 동료들의 능력을 다 가짐 (생물, Marvin, Murderous Mimic·Robaran Mercenaries) · 놓인 동안 → 이름이 다른 내 생물이나 전설 생물의 "값을 내고 쓰는 능력"을 모두 쓴다. 능력 하나를 두 몸으로 쓴다
- 한 유물이나 생물로 다 바꾸는 선택지 (주문, Masterful Replication·Sakashima's Will) · 고르면 → 내 다른 유물이나 생물이 모두 하나의 복사본이 된다. Sakashima's Will은 상대가 고른 생물 하나를 빼앗는 선택도 있다
- 동료의 복사본이 되는 선택 (생물, Silent Hallcreeper) · 고르면 → 내 다른 생물의 복사본이 영영 된다

## 20. 카드의 종류, 색, 종족, 크기를 다른 것으로 바꾼다

검색어: 종류 변경, 색 변경, 종족 변경, 유물화, 생물화, 글자 바꾸기

- 잠시 무력한 동물로 (주문, Metamorphic Blast) · 대상 생물이 → 턴 끝까지 공격력 0, 방어력 1인 토끼가 된다
- 대지를 병사로 (주문, Life) · 쓰면 → 내 대지가 모두 턴 끝까지 1/1 생물이 된다. 대지 구실도 계속한다. 자원원을 전투에 걸게 된다
- 내 유물 모두에 음식 겸용 (생물, Ragost, Deft Gastronaut) · 놓인 동안 → 내 유물이 모두 음식을 겸해, 자원을 내고 희생하면 생명을 얻는다. 쓰임이 다한 유물도 버릴 곳이 생긴다
- 나오면서 큰 생물로 변함 (지속, Displaced Dinosaurs) · 내 유물이나 전설 같은 "역사적" 카드가 나오면 → 원래 종류를 유지한 채 7/7 공룡이 된다. 싼 유물도 큰 몸집이 된다
- 게임 내내 종족 지정 (아바타, Seshiro the Anointed Avatar) · 게임 시작에 종족 하나를 고르면 → 손과 덱까지 내 모든 생물이 그 종족을 겸한다
- 매 턴 색이 바뀌거나 늘어남 (생물, Opulent Clomper·Prismatic Dragon) · 내 턴 시작마다 → 무작위 색이 되거나 색 하나를 더 얻는다
- 모두를 한 종족으로 (주문·지속, Standardize·Hivestone) · 종족 하나를 정하면 → 모든 생물 또는 내 생물이 그 종족이 된다. 종족 보너스를 온 부대가 받는다
- 종족을 지우거나 모두 주기 (주문, Ego Erasure·Shields of Velis Vel) · 쓰면 → 한 사람의 생물이 턴 끝까지 종족을 잃거나 모든 종족을 갖는다. 종족 보너스를 끊거나 켠다
- 손과 덱의 생물까지 종류를 더함 (지속, Maskwood Nexus·Conspiracy·Biotransference) · 놓인 동안 → 전장은 물론 발동 중이거나 전장 밖에 있는 내 생물 카드까지 고른 종족, 모든 종족, 유물이 된다. 종족을 따지는 효과가 전부 통한다
- 부대 능력치를 한 값으로 맞춤 (주문·지속, Biomass Mutation·March of the World Ooze·Dollmaker's Shop) · 쓰거나 놓인 동안 → 내 생물의 기본 능력치가 모두 같은 값(낸 자원, 6/6, 생물 수)이 된다. 작은 것이 많을수록 이득이다
- 동물이 탈것이 됨 (생물, Jandor, Fortuned Traveler) · 놓인 동안 → 내 말, 낙타, 코끼리 등이 다른 생물이 올라탈 수 있는 탈것을 겸한다
- 내 카드 모두 모든 색 (지속, Leyline of the Guildpact) · 놓인 동안 → 대지 아닌 내 카드가 다섯 색을 다 갖는다
- 탈것이 영영 생물로 (주문, Turbocharged Escape) · 탈것이 아닌 생물을 모두 부수고 → 내 탈것 하나가 계속 생물인 채로 남는다
- 색이 있는 것은 모두 희생 (주문, All Is Dust·Renounce the Guilds) · 쓰면 → 각자 색이 있는 카드 전부, 또는 두 색 이상인 카드 하나를 희생한다. 무색 덱은 피해가 없다
- 다른 종족에 우리 종족을 겸하게 함 (생물, Slivdrazi Monstrosity·Valentina Allegra de Fontaine) · 놓인 동안 → 내 엘드라지가 슬리버를 겸해 두 종족 보너스를 함께 받는다
- 대지가 생물을 겸함 (생물, Ambush Commander) · 놓인 동안 → 내 숲이 모두 1/1 엘프가 된다. 종족 보너스를 받지만 생물을 쓸면 대지도 잃는다
- 빼앗고 글자의 종족을 바꿈 (주문, New Blood) · 생물을 갖고 → 그 카드 글에 적힌 종족 하나를 모두 흡혈귀로 바꿔 읽는다
- 대지의 종류를 바꾸거나 더함 (지속·생물, Prismatic Omen·Celestial Dawn·Swampbenders) · 놓인 동안 → 내 대지가 다섯 종류를 다 겸하거나 늪, 평원이 된다. 어떤 색이든 내고 특정 대지를 세는 효과도 켠다
- 대지 전체가 생물 (지속, Natural Emergence) · 놓인 동안 → 내 대지가 모두 2/2 생물을 겸한다. 공격수가 늘지만 생물 제거에 자원까지 잃는다
- 내 모든 카드에 유물·지속물을 겸함 (지속, Encroaching Mycosynth·Secret Arcade) · 놓인 동안 → 대지 아닌 내 카드가 유물이나 지속물을 겸한다. 그 종류를 세거나 반응하는 효과가 모든 카드로 켜진다
- 모든 생물이 음식이 됨 (생물, Ygra, Eater of All) · 놓인 동안 → 양쪽의 다른 생물이 모두 음식 유물을 겸해, 주인이 자원을 내고 희생해 회복할 수 있다. 유물 제거가 생물에도 통한다
- 다른 내 생물이 모두 같은 거인이 됨 (생물, Graaz, Unstoppable Juggernaut) · 놓인 동안 → 다른 내 생물의 기본 능력치가 5/3이 되고 한 종족을 겸한다
- 내 대지 전체의 종류를 한 턴 바꿈 (유물, Elsewhere Flask) · 희생하면 → 내 대지가 모두 고른 기본 종류가 된다
- 색만 바꾸는 싼 주문 (주문, Quickchange·Prismatic Lace·Cerulean Wisps) · 쓰면 → 대상의 색이 바뀌고, 색에 따라 서거나 눕거나 비행 비슷한 덤이 붙는다. 색을 가리는 보호나 제거를 켜고 끈다
- 대지 하나의 종류를 바꿈 (주문, Jinx) · 쓰면 → 대지 하나가 턴 끝까지 고른 기본 종류만 된다. 상대가 필요한 색을 못 낸다
- 주문이나 카드의 색을 바꿈 (주문, Thoughtlace·Moonlace) · 쓰면 → 발동 중인 주문이나 전장 카드의 색이 영영 바뀐다. 색을 가리는 효과의 과녁을 바꾼다
- 상대의 숨은 생물을 까발림 (주문, Break Open) · 쓰면 → 상대의 뒷면 생물이 앞면이 된다. 계획한 때보다 먼저 드러난다
- 잠깐 용이나 천사로 (주문, Dragonshift·Majestic Metamorphosis·Scale Up·Water Wings) · 쓰면 → 생물이나 유물이 턴 끝까지 4/4나 6/4의 나는 큰 몸이 된다. 1/1 병사나 놀던 유물이 갑자기 공격수가 된다
- 둘 중 하나로 바꿈 (주문, Mercurial Transformation) · 대지 아닌 카드 하나가 능력을 잃고 → 1/1 개구리나 4/4 문어 중 내가 고른 것이 된다. 상대 것이면 약하게, 내 것이면 세게 쓴다
- 대지가 모두 죽지 않는 병사로 (주문, Sylvan Awakening) · 쓰면 → 다음 내 턴까지 내 대지가 파괴되지 않는 2/2 생물이 되어 바로 공격하고 막는다
- 탈것이 몰이꾼 없이 달림 (주문·탈것, Start Your Engines·Push the Limit·Gastal Thrillroller) · 쓰거나 나온 턴에 → 탈것이 태울 생물 없이도 턴 끝까지 생물이 되어 공격한다
- 모든 생물의 공격력과 방어력을 뒤집음 (생물, Mangled Soulrager) · 나올 때 전장 전체를 뒤집고 → 앞으로 나오는 내 생물 열두 번까지도 뒤집는다
- 새로 나온 동료의 크기를 닮음 (생물, Eldrazi Mimic·Belligerent Yearling) · 같은 무리의 다른 생물이 나오면 → 턴 끝까지 내 기본 능력치를 그것과 같게 할 수 있다. 큰 것을 내는 턴에 함께 커진다
- 혼돈이 나오면 남을 뒷면 기계로 (장소, Mondassian Colony Ship) · 혼돈이 나오면 → 생물 하나를 뒤집어 2/2 기계로 만든다
- 부른 숫자와 맞는 주문이면 (생물, Fluros of Myra's Marvels) · 숫자를 정해 두고 능력치나 충성도가 그 수인 주문을 쓰면 → 유물이나 생물 하나가 그 크기의 생물이 된다
- 탈것끼리 깨움 (탈것, Mobilizer Mech) · 이 탈것이 사람을 태우면 → 다른 내 탈것도 태우지 않고 움직인다
- 무엇이든 3/3 사슴으로 (플레인즈워커, Oko, Thief of Crowns) · 충성도를 올리며 → 유물이나 생물이 영영 능력을 잃고 3/3이 된다. 상대의 강자는 약하게, 내 하찮은 유물은 공격수로 만든다
- 동료들이 용이 되어 싸움 (플레인즈워커, Sarkhan the Masterless·Sarkhan, the Dragonspeaker) · 충성도를 올리면 → 턴 끝까지 내 플레인즈워커(전부 또는 자기)가 나는 4/4 용이 되어 공격한다
- 값을 내고 종족이나 색을 바꿈 (생물, Mistform Stalker·Scrapbasket·Eight-and-a-Half-Tails) · 자원을 내면 → 턴 끝까지 고른 종족이나 색이 된다. 필요한 종족 보너스에 그때그때 끼거나 색을 가리는 보호를 이용한다
- 작은 것도 7/7로 (생물, Gigantomancer) · 자원 하나를 내면 → 내 생물 하나가 턴 끝까지 기본 7/7이 된다. 여러 번 내면 작은 병사들이 모두 거인이 된다
- 유물로 만든 뒤 빼앗음 (생물, Memnarch) · 값을 내면 아무 카드나 영영 유물을 겸하게 하고 → 또 값을 내면 유물 하나를 영영 갖는다. 자원만 있으면 무엇이든 가져온다
- 생물을 능력 없는 지속물로 (생물, Soul Sculptor) · 자원을 내고 눕히면 → 생물 하나가 누가 생물 주문을 쓸 때까지 싸우지 못하는 지속물이 된다
- 카드의 글자를 고침 (생물, Balduvian Shaman) · 눕히면 → 내 흰 지속물에 적힌 색 이름 하나를 다른 색으로 바꿔 읽고, 대신 매 턴 불어나는 유지비가 붙는다
- 눕혀서 종족·색·대지 종류를 바꿈 (생물, Imagecrafter·Tidal Visionary·Sea Snidd·Orcish Farmer) · 눕히면 → 생물의 종족이나 색, 대지의 종류가 턴 끝까지 바뀐다. 상대 대지를 엉뚱한 종류로 만들어 필요한 색을 막는다
- 무엇이든 유물로 (유물, Liquimetal Coating·Myr Landshaper) · 눕히면 → 카드 하나가 턴 끝까지 유물을 겸한다. 유물 파괴로 무엇이든 없앤다
- 부대를 통째로 5/5로 (생물, Allosaurus Shepherd) · 자원을 많이 내면 → 내 엘프가 모두 턴 끝까지 기본 5/5가 된다
- 유물을 유물 아니게, 아닌 것을 유물로 (생물, Neurok Transmuter) · 자원 하나를 내면 → 생물에 유물 성질을 더하거나 빼며 색도 바꾼다
- 낸 자원이 곧 부대의 크기 (생물, Mirror Entity) · 자원을 내면 → 내 생물 전부가 턴 끝까지 그 크기가 되고 모든 종족이 된다. 작은 생물이 많을수록 한 방에 끝난다
- 대지 종류를 통째로 바꾸는 선택 (주문, Vision Charm) · 대지 종류 둘을 고르면 → 첫째 종류의 모든 대지가 턴 끝까지 둘째 종류가 된다
- 눈 카드로 바꿈 (주문·유물, Thermal Flux·Arcum's Weathervane) · 쓰면 → 카드나 대지가 눈 성질을 얻는다. 눈 카드를 세는 효과에 보탠다

## 21. 남의 카드를 빼앗거나 빌려 쓴다

검색어: 지배권, 빼앗기, 빌리기, 훔치기, 이번 턴만

- 붙은 대지를 내 턴에만 빌림 (부착, Wellspring) · 내 턴 시작에 → 붙은 대지를 세우고 턴 끝까지 내가 쓴다
- 매 턴 하나씩 빌려 공격 (생물, Dominus of Fealty·Bringer of the Red Dawn) · 내 턴 시작에 → 남의 카드 하나를 세워 턴 끝까지 쓰고 바로 공격시킨다. 빌린 것을 희생하면 돌려주지 않아도 된다
- 그 종족이 가장 많으면 모두 차지 (주문, Peer Pressure) · 종족을 하나 골라 내가 누구보다 많이 가졌으면 → 그 종족 생물을 모두 가져온다
- 빼앗은 생물이 강해짐 (생물, Don Andres, the Renegade·Laughing Jasper Flint) · 내가 부리지만 본래 남의 것인 생물은 → 능력치와 능력을 얻고 특정 종족이 된다. 훔칠 이유가 늘어난다
- 발동 중인 주문을 빼앗음 (주문, Commandeer·Aethersnatch) · 쓰면 → 상대의 주문을 내가 쓴 것으로 하고 대상을 새로 고른다. 지속물이면 내 밑으로 나온다
- 상대마다 하나씩 차지 (주문, Blatant Thievery·Bilbo's Burglaring) · 쓰면 → 상대 한 명당 카드 하나씩을 영영 갖는다. 사람이 많을수록 세다
- 상대마다 하나씩 빌려 총공격 (주문, Mass Mutiny·Harness by Force·Broadcast Takeover·Molten Primordial) · 쓰면 → 여러 상대의 생물이나 유물을 턴 끝까지 빌려 세우고 바로 공격한다
- 붙은 카드를 빼앗아 옮김 (주문, Aura Graft) · 쓰면 → 남이 붙인 부착 카드를 갖고 다른 데로 옮겨 붙인다
- 하나를 턴 끝까지 빌려 공격 (주문, Tentative Connection·Hijack·Kari Zev's Expertise·Threaten) · 쓰면 → 상대 생물을 세워 이번 턴 내 것으로 공격한다. 막을 생물이 사라지고 그 힘으로 때린다. 희생할 수단이 있으면 아예 없앤다
- 빌리고 끝에 희생 (주문, Slave of Bolas·Momo's Heist·In Thrall to the Pit) · 상대 것을 갖고 바로 공격한 뒤 → 턴 끝에 희생한다. 돌려주지 않는다
- 빌리는 조건과 덤 (주문, Wrangle·Goatnap·Hammer Helper·Caught Red-Handed) · 공격력 4 이하만, 염소면 더 세게, 주사위만큼 세게처럼 → 빌리는 대상이나 덤이 조건에 달렸다
- 영영 차지 (주문, Mass Manipulation·Invoke the Winds·Connive·Govern the Guildless) · 쓰면 → 생물이나 유물을 끝까지 갖는다. 공격력 2 이하, 단색, 특정 색 제외처럼 대상이 좁을수록 싸다
- 차지하고 내 대지가 묶임 (주문, Kefnet's Last Word) · 하나를 영영 갖는 대신 → 다음 내 턴에 내 대지가 서지 않는다
- 상대가 고른 것을 차지 (주문, Evangelize) · 상대가 자기 생물 중 하나를 골라 → 내가 갖는다. 생물이 하나뿐일 때가 가장 좋다
- 살려 주고 데려감 (주문, Debt of Loyalty) · 생물 하나에 파괴를 한 번 넘길 힘을 주고 → 그 덕에 살아나면 내 것이 된다
- 군주가 지배하는 생물 (부착, Fealty to the Realm) · 붙은 생물은 → 언제나 지금 군주인 사람이 부린다. 군주를 빼앗으면 생물도 따라온다
- 모든 생물을 빌려 총공격 (주문, Insurrection) · 쓰면 → 전장의 모든 생물이 서서 이번 턴 내 것이 되고 바로 공격한다
- 돌려줄 때 눕힘 (주문, Ray of Command) · 상대 생물을 빌렸다가 → 지배를 잃을 때 눕힌다. 상대 턴에 빌려 막는 데 쓰고 돌려줘도 바로 못 쓴다
- 빌려 쓰고 바치면 회복 (주문, Spinal Embrace) · 상대 생물을 빌려 쓰고 턴 끝에 희생하면 → 그 방어력만큼 생명을 얻는다
- 쓰는 순간 이미 빼앗음 (생물, Emrakul, the World Anew·The Beast, Deathless Prince·Eldrazi Obligator) · 주문을 쓰는 순간 → 한 사람의 생물 전부나 하나의 지배권을 가져온다. 이 생물이 무효가 되어도 효과는 남는다
- 만든 부대만큼 빌려 옴 (생물, Grishnákh, Brash Instigator) · 나올 때 군대를 키우고 → 그 공격력 이하의 상대 비전설 생물을 이번 턴 빌린다
- 한 종족을 모두 차지 (생물, Karrthus, Tyrant of Jund) · 나올 때 → 전장의 용을 모두 갖고 세운다
- 나올 때 하나를 영영 차지 (생물, Agent of Treachery·Siren of the Fanged Coast) · 나올 때 → 남의 카드 하나를 갖는다. Siren은 상대가 값(이 생물을 키워 주기)을 거절했을 때만이다
- 나올 때 하나를 빌림 (생물, Zealous Conscripts·Conquering Manticore·Smelt-Ward Gatekeepers) · 나올 때 → 상대 것 하나를 세워 이번 턴 함께 공격한다. 추가 비용이나 특정 대지 둘이 조건인 것도 있다
- 동료가 나올 때마다 하나씩 빌림 (생물, Coercive Recruiter) · 내 해적이 나올 때마다 → 생물 하나를 턴 끝까지 빌려 해적으로 삼고 공격한다
- 건드린 것은 내 것이 됨 (플레인즈워커 표식, Dack Fayden) · 표식을 얻은 뒤 내 주문이 카드를 대상으로 하면 → 그 카드를 영영 갖는다
- 동료의 마지막 능력으로 대거 차지 (플레인즈워커, Tezzeret, Master of Metal·Ashiok, Sculptor of Fears·Dihada, Binder of Wills·Drake Stone) · 충성도를 크게 쓰면 → 상대의 생물 전부, 카드 열 장, 또는 전장 전체를 이번 턴 갖는다
- 모든 지휘관을 차지 (플레인즈워커, Tevesh Szat, Doom of Fools) · 충성도 10을 쓰면 → 전장과 대기 자리의 모든 지휘관이 내 밑으로 온다
- 종족 모두가 영영 빼앗기 (플레인즈워커, Sorin, Vampire Lord) · 충성도 8을 쓰면 → 턴 끝까지 내 흡혈귀가 저마다 눕히고 생물 하나씩을 빼앗는다
- 상대 유물을 턴마다 빌림 (생물, Magus of the Unseen) · 자원을 내고 눕히면 → 상대 유물을 세워 이번 턴 쓰고 돌려줄 때 눕힌다
- 셋을 바쳐 하나를 빼앗음 (생물, Piper of the Swarm) · 자원과 함께 쥐 셋을 희생하면 → 아무 생물이나 영영 갖는다
- 한 종족을 값으로 빼앗음 (생물, Sliver Overlord) · 자원 셋을 낼 때마다 → 누구의 것이든 슬리버 하나를 영영 갖는다
- 내 생물 수 이하를 영영 빼앗음 (생물, Beguiler of Wills) · 눕히면 → 공격력이 내 생물 수 이하인 생물을 영영 갖는다. 빼앗을수록 더 큰 것도 가져온다
- 전설만 골라 차지 (생물, Empress Galina) · 자원을 내고 눕히면 → 전설 카드 하나를 영영 갖는다
- 빼앗은 대지만큼 커짐 (생물, Herald of Leshrac) · 내가 부리지만 본래 남의 것인 대지 수만큼 → 커진다. 해마다 더 많이 빼앗아야 유지된다
- 센 것 전부나 약한 것 전부를 빌림 (주문, Mob Rule) · 쓸 때 공격력 4 이상과 3 이하 중 하나를 고르면 → 그쪽 생물이 전부 이번 턴 내 것이 되어 공격한다

## 22. 카드를 맞바꾸거나 넘겨주거나 주인이 돌아간다

검색어: 교환, 선물, 떠넘기기, 돌려받기, 주인 바뀜, 조건부 주인

- 같은 종류끼리 맞바꾸기 (주문, Shifting Grift) · 유물 둘, 부착·지속물 둘, 생물 둘 가운데 고르면 → 두 카드의 지배권이 서로 바뀐다. 내 약한 것과 상대의 좋은 것을 짝짓게 된다
- 매 턴 무작위 맞교환 (지속, Power Struggle) · 각자 턴 시작에 → 자기 카드 하나와 상대의 같은 종류 카드 하나가 무작위로 골라져 주인이 바뀐다
- 턴마다 주인이 돌아감 (지속·생물, Risky Move·Karona, False God) · 각자 턴 시작에 → 그 사람이 이 카드를 갖는다. 모두가 차례로 같은 카드를 쓴다
- 값을 내면 가져갈 수 있는 생물 (생물, Emberwilde Djinn) · 각자 턴 시작에 자원이나 생명을 조금 내면 → 그 사람이 이 생물을 갖는다
- 모두에게 원래 것을 돌려줌 (생물, Trostani Discordant·Alicia Masters, Skilled Sculptor) · 내 턴 끝마다 → 각자 본래 자기 소유인 생물을 되찾는다. 빼앗는 전략을 무력하게 한다
- 턴 끝마다 다른 사람에게 넘어감 (지속, Witch Hunt) · 내 턴 끝에 → 무작위 상대가 이 카드를 갖는다. 달갑지 않은 카드가 돌아다닌다
- 매 턴 상대 하나와 무작위 교환 (아바타, Karona, False God Avatar) · 내 턴 시작마다 → 내 카드 하나와 상대 카드 하나가 무작위로 바뀐다. 하찮은 카드를 많이 깔수록 이득이다
- 가장 앞선 사람에게 가는 생물 (생물, Wild Dogs·Wild Mammoth·Thoughtbound Primoc) · 내 턴 시작에 생명, 생물 수, 특정 종족 수가 홀로 가장 많은 사람이 → 이 생물을 갖는다. 싸고 센 대신 앞서야 지킨다
- 가장 뒤진 사람에게 가는 생물 (생물, Loxodon Peacekeeper) · 내 턴 시작에 생명이 가장 적은 사람이 → 이 생물을 갖는다. 동점이면 내가 고른다
- 짝수면 넘어가는 생물 (생물, Chaos Lord) · 내 턴 시작에 전장의 카드 수가 짝수면 → 상대가 이 생물을 갖는다. 서로 수의 홀짝을 맞추려 한다
- 이 카드 자체를 내주고 바꿈 (지속, Conjured Currency) · 내 턴 시작에 → 이 카드와 남의 카드 하나의 지배권을 바꿀 수 있다. 받은 사람도 자기 턴에 또 바꾼다
- 값을 안 내면 통째로 넘어감 (생물, Rohgahh of Kher Keep) · 내 턴 시작에 자원을 안 내면 → 이 생물과 특정 이름의 부하들이 누운 채 상대 것이 된다
- 두 사람의 생물을 같은 수로 교환 (주문, Cultural Exchange) · 두 사람에게서 같은 수의 생물을 골라 → 서로 맞바꾼다. 나는 끼지 않아도 된다
- 옆 사람의 생물을 차례로 가져감 (주문, Order of Succession) · 방향을 정하면 → 각자 그 방향 옆 사람의 생물 하나씩을 가져간다
- 내 것과 남의 것을 맞바꿈 (주문, Shrewd Negotiation·Political Trickery·Trade the Helm·Vedalken Plotter·Oko, Thief of Crowns) · 내 유물·대지·생물 하나와 상대 것 하나를 고르면 → 주인이 영영 바뀐다. 하찮은 내 것을 준다
- 아무 둘이나 맞바꿈 (주문, Switcheroo·Role Reversal·Legerdemain) · 종류가 같은 카드 둘을 고르면 → 지배권이 바뀐다. 내 것이 없어도 상대 둘끼리 바꿀 수 있다
- 발동 중인 주문과 생물을 맞바꿈 (주문, Sudden Substitution) · 생물 아닌 주문 하나와 생물 하나를 고르면 → 지배권이 바뀌고 주문의 새 주인이 대상을 다시 고른다. 상대 주문을 뺏고 생물을 준다
- 주인을 전부 무작위로 (주문, Scrambleverse) · 쓰면 → 대지 아닌 모든 카드의 주인이 카드마다 무작위로 정해지고 다시 선다
- 내 소유를 전부 되찾음 (주문, Brand) · 쓰면 → 본래 내 것인 카드의 지배권을 모두 되찾는다. 빌려준 척 넘긴 것도 돌아온다
- 모두 제 것을 되찾음 (이야기 지속, The Fall of Lord Konda) · 그 장에서 → 각자 본래 소유한 카드의 지배권을 되찾는다
- 희생하고 떠넘기는 물건 (유물, Jinxed Ring) · 생물 하나를 희생하면 → 이 카드의 지배권이 상대에게 간다
- 내 것을 떠넘김 (주문, Donate·Harmless Offering·Wrong Turn) · 내 카드 하나나 아무 생물을 → 상대의 것으로 만든다. 해로운 카드를 넘기거나, 받는 사람을 골라 흥정한다
- 한 턴 동안 서로 바꿔 부림 (주문, Reins of Power·Twist Allegiance) · 상대 하나를 고르면 → 나와 그 사람의 생물 전부가 서고 턴 끝까지 서로 바뀐다. 공격받는 중에 쓰면 공격수가 내 것이 된다
- 받을 때마다 동전 던지기 (지속, Risky Move) · 이 카드를 넘겨받으면 내 생물 하나와 상대 하나를 고르고 동전을 던져 → 지면 그 생물이 상대에게 간다
- 상대에게 주는 목마 (생물, Akroan Horse) · 나올 때 → 상대가 이 카드를 갖는다.
- 나머지 전부를 상대에게 줌 (생물, Sky Swallower) · 나올 때 → 이 생물을 뺀 내 카드가 모두 상대 것이 된다. 가진 것이 없을 때 내거나 함께 끝낼 때 쓴다
- 상대에게 가는 첩자 (생물, Sleeper Agent) · 나올 때 → 상대가 이 생물을 갖는다.
- 내 것보다 약한 것과 교환 (생물, Spawnbroker) · 나올 때 내 생물 하나를 주면 → 공격력이 그 이하인 상대 생물을 받는다. 능력은 좋지만 힘이 약한 것을 노린다
- 유물을 쓴 사람에게 넘어가는 생물 (생물, Drooling Ogre) · 누가 유물 주문을 쓰면 → 그 사람이 이 생물을 갖는다
- 나올 때마다 맞교환해야 함 (지속, Confusion in the Ranks) · 유물·생물·지속물이 나오면 → 그 주인이 다른 사람의 같은 종류 하나와 맞바꾼다. 싼 것을 내고 비싼 것을 가져온다
- 상대 주문과 나를 맞바꿈 (생물, Perplexing Chimera) · 상대가 주문을 쓸 때 원하면 → 그 주문을 내가 갖고 이 생물은 상대가 갖는다. 그 뒤로는 상대도 같은 짓을 할 수 있다
- 건드린 사람이 갖게 됨 (부착, Fractured Loyalty) · 붙은 생물을 주문이나 능력의 대상으로 삼은 사람이 → 그 생물을 갖는다. 서로 싼 능력으로 뺏고 뺏긴다
- 판 전체를 옆으로 돌림 (플레인즈워커, Aminatou, the Fateshifter) · 충성도 6을 쓰고 방향을 정하면 → 각자 그 방향 옆 사람의 대지 아닌 카드를 모두 갖는다
- 이 생물과 상대 생물을 맞바꿈 (생물, Phyrexian Infiltrator) · 자원을 내면 → 이 생물과 고른 생물의 지배권이 바뀐다
- 값을 내고 자기를 선물 (생물, Fruitcake Elemental) · 자원을 내면 → 이 카드의 지배권을 아무에게나 준다.
- 바꾸고 붙은 것은 다 부숨 (유물, Gauntlets of Chaos) · 자원을 내고 희생하면 → 같은 종류의 내 것과 상대 것을 맞바꾸고 거기 붙은 부착 카드를 모두 부순다
- 돌고 도는 물건 (유물, Avarice Totem) · 자원 다섯을 내면 → 이 유물과 대지 아닌 카드 하나의 지배권이 바뀐다. 받은 사람도 자원만 있으면 되갚는다
- 부수고 피해자에게 넘어감 (생물, Starke of Rath) · 눕히면 유물이나 생물을 부수고 → 그 주인이 이 생물을 갖는다. 다음엔 그 사람이 쓴다
- 모두 제 것을 되찾는 대지 (대지, Homeward Path) · 눕히면 → 각자 본래 소유한 생물을 되찾는다. 빼앗기는 상대를 언제든 막는다
- 턴마다 하나씩 줌 (생물, Bazaar Trader) · 눕히면 → 내 유물, 생물, 대지 하나를 고른 사람에게 준다. 빌려 온 것을 줘 버리거나 해로운 것을 떠넘긴다
- 내 것을 상대에게 선물 (생물, Zedruu the Greathearted) · 자원을 내면 → 내 카드 하나를 상대에게 영영 준다
- 상대에게 가서 자리 잡는 생물 (생물, Xantcha, Sleeper Agent) · 나올 때 내가 고른 상대 밑으로 간다 → 그 사람이 부린다. 누구에게 맡길지가 결정이 된다

## 23. 상대의 턴을 대신 둔다

검색어: 턴 조종, 상대 조종

- 두 사람이 서로의 턴을 조종 (주문, Cruel Entertainment) · 두 사람을 고르면 → 다음 턴에 서로 상대의 턴을 대신 둔다
- 상대의 다음 턴을 대신 둠 (생물, Emrakul, the Promised End) · 쓰는 순간 상대를 고르면 → 그 사람의 다음 턴을 내가 조종하고, 끝난 뒤 그 사람은 턴을 한 번 더 받는다. 상대 자원을 스스로 낭비하게 만든다
- 상대의 다음 턴을 조종하는 동료 (플레인즈워커, Sorin Markov) · 충성도 7을 쓰면 → 고른 사람의 다음 턴을 내가 대신 둔다
- 한 번 바쳐 상대 턴을 조종 (유물, Mindslaver) · 자원 넷을 내고 눕혀 희생하면 → 고른 사람의 다음 턴을 내가 대신 둔다. 카드와 자원을 헛쓰게 한다

## 24. 덱과 손을 조작하거나 덱 밖의 카드를 만든다

검색어: 드로우, 버리기, 덱 섞기, 카드 생성, 목록에서 뽑기

- 대지를 바치고 카드를 바꿈 (주문, Edge of Autumn) · 손에서 버리며 대지 하나를 희생하면 → 카드 한 장을 뽑는다
- 희생하면 다음 생물이 덤을 데려옴 (생물, Sloppity Bilepiper) · 생물 하나를 희생하면 → 이번 턴 다음 생물 주문이 덱에서 더 싼 카드를 공짜로 딸려 낸다
- 유물 둘을 바쳐 정해진 목록에서 뽑기 (생물, Big Spender) · 유물 둘을 희생하면 → 이 카드에 딸린 목록에서 몇 장을 보고 한 장을 얻는다
- 버리며 쓰는 덤 (여러 종류, Vizier of Tumbling Sands·Choking Tethers·Basri, Tomorrow's Champion) · 손에서 버려 새 카드를 뽑을 때 → 작은 효과(세우기, 눕히기, 보호)가 함께 일어난다. 카드를 쓰는 길이 둘이 된다
- 덱을 섞어 버림 (유물, Lantern of Insight) · 희생하면 → 고른 사람이 덱을 섞는다. 알려진 맨 위 카드를 흩뜨린다
- 덱에 없던 카드를 만들어 냄 (생물·지속, Landlore Navigator·Current Curriculum·Foundry Groundbreaker·Grave Studies) · 유물 둘을 냈거나 누운 생물이 둘이거나 대지를 희생하면 → 이름이 정해진 카드가 덱 밖에서 생겨나 바로 전장에 놓인다
- 딸린 목록에서 한 장 뽑아 옴 (생물·대지, Tireless Angler·Slimefoot, Thallid Transplant·Brood Astronomer·Hinterland Chef) · 특정 대지가 나오거나 자기가 나오면 → 이 카드에 딸린 목록에서 한 장을 골라 얻는다. 얻은 카드가 영구히 음식 등을 겸하기도 한다
- 이름이 다른 셋을 모으면 묶음을 얻음 (지속, Swine Rebellion) · 이름이 서로 다른 멧돼지가 셋 이상이면 → 정해진 목록의 카드가 모두 전장에 생긴다

## 25. 운과 추측으로 결과가 갈린다

검색어: 주사위, 동전, 무작위, 겨루기, 도박

- 주사위 값에 따라 세지는 희생 강요 (주문, Myrkul's Edict·Earth-Cult Elemental) · 20면 주사위를 굴려 → 낮으면 한 명 또는 모두가, 중간이면 상대마다, 20이면 상대마다 가장 센 생물이나 두 개를 희생한다
- 주사위 값에 따라 길어지는 묶기 (주문·생물, Cone of Cold·Scion of Stygia) · 20면 주사위를 굴려 → 낮으면 눕히기만, 높으면 다음 차례에도 못 서게, 20이면 새로 나오는 생물까지 누워서 나온다
- 주사위 대박이 나면 덤 (주문·생물, Wyll's Reversal·Simon, Wild Magic Sorcerer·Power of Persuasion·Loathsome Troll·Scion of Stygia) · 20면 주사위가 아주 높게 나오면 → 주문을 복사하거나, 생물을 다음 내 턴 끝까지 빼앗거나, 스스로 전장으로 돌아온다
- 능력치를 주사위로 정함 (생물, Elvish Impersonators·Vedalken Squirrel-Whacker) · 나올 때 6면 주사위를 두 번 굴려 → 첫 값이 공격력, 둘째 값이 방어력이 된다
- 카드 겨루기로 생물 쟁탈 (부착, Captivating Glance) · 내 턴 끝마다 상대와 덱 맨 위 카드를 겨뤄 → 이긴 사람이 붙은 생물을 갖는다
- 셋 중 하나 무작위 파괴 (생물, Capricious Efreet) · 내 턴 시작에 내 것 하나와 남의 것 둘까지를 고르면 → 그중 하나가 무작위로 부서진다. 싼 내 카드를 걸고 도박한다
- 기록한 합이 나올 때까지 굴림 (생물, Spark Fiend) · 내 턴 시작마다 주사위 둘을 굴려 7이면 희생하고 → 처음 적어 둔 합이 나오면 다시는 굴리지 않는다. 그때까지는 매 턴 위태롭다
- 제비뽑기로 하나만 남김 (주문, The Nipton Lottery) · 무작위 생물 하나를 이번 턴 내가 갖고 → 나머지 생물은 모두 부서진다
- 이기면 전체로 번지는 제거 (주문, Spring Cleaning) · 지속물 하나를 부수고 상대와 덱 맨 위를 겨뤄 → 이기면 상대 지속물을 모두 부순다
- 무작위 사람을 정해 싸움 (생물, Strax, Sontaran Nurse) · 유물을 희생하고 눕히면 → 무작위로 뽑힌 사람의 생물과 싸운다
- 세 더미 중 하나가 무작위로 (주문, Whims of the Fates) · 각자 자기 카드 전부를 세 더미로 나누면 → 한 더미가 무작위로 희생된다. 빈 더미를 만들지 고르게 나눌지 고민한다
- 무작위 수만큼 눕힘 (주문, Saji's Torrent) · 0에서 5 사이가 무작위로 정해져 → 그만큼 생물을 눕힌다
- 동료를 눕혀 주사위 굴림 (생물, Chicken à la King) · 서 있는 새를 눕힐 때마다 → 6면 주사위를 굴린다
- 무작위 상대 생물과 싸움 (생물, Scab-Clan Giant) · 나올 때 → 상대 생물 가운데 무작위로 하나와 싸운다. 상대 생물이 적을 때 낸다
- 대지가 뽑힐 때까지 무작위 희생 (생물, Tyrant of Discord) · 나올 때 상대가 자기 카드 하나를 무작위로 희생하고 → 대지가 아니면 다시 되풀이한다
- 덱 맨 위를 겨루면 눕힘 (지속, Entangling Trap) · 카드 겨루기를 할 때마다 상대 생물을 눕히고 → 이겼으면 다음 차례에도 못 선다
- 턴마다 하나씩 돌리는 기계 장치 (기계 장치, Duplication Device·Accessories to Murder·Jamming Device·Auto-Key) · 따로 꾸린 장치 더미의 카드가 차례가 되어 돌아가면 → 강화, 약화, 복사, 유물화가 일어난다. 언제 무엇이 돌지 놓은 자리로 정한다
- 스티커 글자 수만큼 눕힘 (지속, Make a _____ Splash) · 이 카드에 이름 스티커를 붙일 때마다 → 붙은 글자 속 u의 수만큼 생물을 눕힌다. 단어를 골라 붙인다
- 특정 눈이 나오면 (생물, Dee Kay, Finder of the Lost·Goblin Blastronauts·Barbarian Class) · 내가 주사위를 굴려 4나 6이 나오거나 굴리기만 해도 → 눕히기·세우기, 굴리게 한 주문 복사, 강화가 일어난다
- 나올 때마다 모두 동전 (생물, Goblin Assassin) · 고블린이 나올 때마다 각자 동전을 던져 → 뒷면이 나온 사람은 생물을 희생한다
- 주사위를 다시 굴리게 하거나 눈을 올림 (생물, Wall of Fortune·Snickering Squirrel) · 서 있는 내 벽이나 이 생물을 눕히면 → 누구의 주사위든 다시 굴리게 하거나 결과를 1 올린다
- 동료가 무작위 주문을 뽑아 씀 (플레인즈워커, Tibalt the Chaotic) · 충성도를 쓰면 → 정해진 세 주문 중 무작위 하나의 복사본을 공짜로 쓴다
- 동전으로 피하거나 죽음 (생물, Frenetic Efreet) · 값 없이 동전을 던져 → 이기면 잠시 사라지고 지면 희생된다. 제거당할 때 반반의 기회다
- 낸 수만큼 무작위 생물을 눕힘 (생물, Goblin Polka Band) · 자원을 더 낼수록 → 무작위 생물을 그 수만큼 눕힌다. 고블린은 흥에 겨워 다음 차례에도 서지 않는다
- 상자를 열어 주사위로 보상 (유물, Treasure Chest) · 자원을 내고 희생하면 → 20면 주사위를 굴려 결과에 따라 상을 받는다
- 동전을 이기면 되풀이하는 파괴 (생물, Goblin Archaeologist) · 자원을 내고 눕혀 동전을 던져 → 이기면 유물을 부수고 다시 서며, 지면 자기를 희생한다
- 날려 보내고 동전으로 생사 (지속, Goblin Kites) · 자원을 내면 작은 내 생물이 이번 턴 날고 → 턴 끝에 동전을 져 희생될 수 있다
- 모아 둔 표로 붙이는 능력 스티커 (스티커, Cool Fluffy Loxodon·Familiar Beeble Mascot) · 표를 내고 카드에 스티커를 붙이면 → 그 카드가 적힌 능력(생물이 나올 때마다 13/13이 되기 등)을 얻는다
- 서로 하나씩 골라 동전 (생물, Mogg Assassin) · 눕히고 나는 상대 생물을, 상대는 아무 생물을 고르면 → 동전 결과에 따라 둘 중 하나가 부서진다
- 나쁜 눈이 나오면 큰 손해 (유물, Jack-in-the-Mox) · 주사위를 굴려 1이 나오면 → 이 카드를 희생하고 생명 5를 잃는다

## 26. 상대나 모두가 희생하거나 결과를 고르게 한다

검색어: 희생 강요, 상대 선택, 남길 것 고르기, 더미 나누기, 모두 하나씩

- 절반을 희생 (주문, Rush of Dread·Curse of the Cabal) · 쓰면 → 상대가 자기 생물의 절반(올림)을 희생한다. 많이 깔아 둔 상대일수록 크게 잃는다
- 두 마리만 남기고 희생 (생물, Archfiend of Depravity) · 상대 턴 끝마다 → 그 사람은 생물 둘을 고르고 나머지를 희생한다. 많이 까는 전략을 막는다
- 턴마다 모두가 하나씩 희생 (지속·생물, Braids, Cabal Minion·Kuon, Ogre Ascendant·Mana Vortex) · 각자 턴 시작에 → 생물, 대지, 유물 가운데 정해진 종류를 하나 희생한다. 먼저 놓거나 버릴 것이 많은 쪽이 유리하다
- 내 종류만 빠지는 매 턴 희생 (생물·지속, Ruthless Winnower·Call to the Grave·Defiler of Souls) · 각자 턴 시작에 → 특정 종족이나 색이 아닌 생물을 희생한다. 내 덱을 그 종족으로 채우면 나는 바칠 것이 없다
- 상대만 매 턴 희생 (생물, Sheoldred, Whispering One) · 상대 턴 시작마다 → 그 상대가 생물 하나를 희생한다
- 턴 끝에 가장 센 것을 파괴 (생물, Padishah Emperor Shaddam IV) · 내 턴 끝마다 → 상대 생물 가운데 공격력이 가장 높은 것 하나를 부순다
- 상대가 값을 치러 끝낼 수 있는 계략 (계략, My Forces Are Innumerable·Bow to My Command) · 상대들이 자기 턴 끝에 생물 둘을 희생하거나 힘 합 8 이상을 눕히면 → 나를 돕던 계략이 사라진다. 여럿이 힘을 모아 치울지 정한다
- 아무도 희생하지 않으면 변신 (양면 생물, Innocent Traveler) · 내 턴 시작에 상대 누구든 생물을 희생할 수 있고 → 아무도 안 하면 이 카드가 변신한다. 상대끼리 서로 미루게 된다
- 종류를 정해 모두 희생 (생물, World Queller) · 내 턴 시작에 카드 종류를 하나 고르면 → 모두가 그 종류를 하나씩 희생한다. 내게 없거나 남는 종류를 부른다
- 서로 남의 것 하나만 살려 줌 (주문, Fortunate Few) · 각자 남의 카드 하나씩을 골라 → 고르지 않은 것은 모두 부서진다. 덜 위험한 것을 살려 주게 된다
- 몇 마리를 희생할지 숫자를 부름 (주문, By Invitation Only) · 0에서 13 사이 수를 고르면 → 모두가 그 수만큼 생물을 희생한다
- 순서를 정해 하나, 둘, 셋 희생 (주문, Rite of Ruin) · 유물·생물·대지의 순서를 정하면 → 모두가 첫 종류 하나, 둘째 둘, 셋째 셋을 희생한다
- 둘 중 하나를 바침 (주문, Incriminate) · 한 사람의 생물 둘을 고르면 → 그 사람이 둘 중 하나를 희생한다. 대상은 내가 좁히고 결정은 상대가 한다
- 십분의 일 희생 (생물, Legate Lanius, Caesar's Ace) · 나올 때 → 상대마다 생물의 십분의 일(올림)을 희생한다
- 대상 하나를 다른 상대가 고름 (주문, Volcanic Offering) · 내가 하나, 상대 한 명이 하나를 골라 → 둘 다 부순다. 상대끼리 서로 노리게 된다
- 상대가 자기 생물을 골라 내줌 (주문, Fell Beast's Shriek·Rags) · 상대마다 자기 생물 하나를 골라 → 그것이 누운 채 도발되거나 내 것이 된다. 가장 약한 것을 내놓을 테니 수가 적을 때 노린다
- 같은 종류로 따라 희생 (주문, Fatal Grudge) · 내가 하나를 희생하면 → 상대마다 같은 종류의 카드를 하나 희생한다
- 종류를 좁힌 희생 강요 (주문, Clip Wings·Tribute to the Wild·Perilous Predicament) · 쓰면 → 상대가 나는 생물, 유물, 지속물처럼 정해진 종류를 골라 희생한다. 대상으로 삼지 못하는 카드도 없앤다
- 두 더미로 나누고 내가 고름 (주문, Make an Example) · 상대가 자기 생물을 두 더미로 나누면 → 내가 한 더미를 골라 희생시킨다. 상대는 균형 있게 나누려 한다
- 몇만 남기고 나머지 정리 (주문, Cataclysm·Divine Reckoning·Razia's Purification) · 각자 남길 것을 정해진 수나 종류별 하나씩 고르고 → 나머지를 희생하거나 부순다. 적게 가진 쪽이 유리하다
- 힘 합계 안에서만 남김 (주문, Slaughter the Strong) · 각자 공격력 합이 4 이하가 되게 생물을 고르고 → 나머지를 희생한다. 작은 생물 여럿이 살아남는다
- 직업이 다른 일행만 남김 (주문, Stick Together) · 각자 정해진 직업이 겹치지 않는 일행을 고르고 → 나머지를 희생한다
- 모두 하나씩 희생 (주문, Innocent Blood·Tremble·Social Snub) · 쓰면 → 나를 포함해 모두가 생물이나 대지를 희생한다. 내 것이 없을 때 쓴다
- 종류별로 하나씩 다 희생 (주문, Catch) · 쓰면 → 각자 유물, 생물, 지속물, 대지, 플레인즈워커를 하나씩 희생한다
- 한꺼번에 열셋 희생 (주문, Blasphemous Edict·Barter in Blood) · 쓰면 → 각자 정해진 수(둘, 열셋)의 생물을 희생한다. 파괴되지 않는 생물도 바쳐야 한다
- 내가 고른 것과 같은 종족만 생존 (주문, Winnowing) · 사람마다 생물 하나를 내가 골라 → 그것과 종족이 겹치지 않는 생물은 모두 희생된다
- 남길 것을 내가 정함 (주문, Tragic Arrogance) · 사람마다 종류별로 하나씩 내가 골라 → 나머지는 희생된다. 상대에게는 가장 하찮은 것을 남긴다
- 내가 바친 만큼 상대도 바침 (이야기 지속, War of the Spark) · 내 생물을 원하는 만큼 희생하면 → 상대마다 같은 수를 희생한다
- 가장 약한 내 생물을 바침 (장소·지속, The Dining Car) · 내 턴 시작에 → 방어력이 가장 낮은 내 생물을 희생하고 단서를 얻는다
- 돌아가며 남의 생물을 지목 (주문, Sadistic Shell Game) · 다음 상대부터 차례로 → 저마다 내 것이 아닌 생물 하나씩을 골라 부순다. 나는 잃지 않는다
- 상대가 고르고 부숨 (주문, Imperial Edict·Cruel Edict·Run Afoul) · 상대가 제 생물 하나를 골라 → 부수거나 희생한다. 대상이 되지 않는 생물도 잡지만 약한 것을 내놓는다
- 부른 숫자의 두 얼굴 (주문, Choice of Damnations) · 상대가 숫자를 부르면 → 나는 그만큼 생명을 잃게 하거나, 그 수만 남기고 모두 희생시킨다. 높게도 낮게도 부르기 어렵다
- 가장 센 생물을 바치게 함 (주문, Consecrate) · 상대가 공격력이 가장 높은 제 생물을 희생하고 → 나는 그만큼 생명을 얻는다. 약한 것을 내놓을 수 없다
- 희생시키고 그만큼 내가 회복 (주문, Tribute to Hunger·Consuming Vapors) · 상대가 생물을 희생하면 → 그 방어력만큼 내가 생명을 얻는다
- 희생한 사람이 회복 (주문, Devour Flesh) · 고른 사람이 생물을 희생하고 → 그 방어력만큼 스스로 생명을 얻는다. 나에게 쓰면 회복 주문이다
- 몰래 하나, 스스로 하나 (생물, Speedbrood Stalker) · 나올 때 상대 생물 하나를 몰래 적고 → 상대가 하나를 골라 희생한 뒤 적어 둔 것도 희생한다. 겹치면 하나만 잃는다
- 셋을 지목하고 하나만 돌려받게 함 (계략, My Will Is Irresistible) · 남의 카드 셋까지 골라 상대 한 명이 그중 하나를 고르면 → 나머지는 내 것이 된다
- 하나씩만 남기게 함 (계략, No One Will Hear Your Cries) · 켜지면 → 상대마다 생물 하나를 남기고 나머지를 희생한다
- 나냐 남이냐 (계략, May Civilization Collapse·Feed the Machine) · 고른 상대가 "나"라고 하면 그가 둘을, "남"이라고 하면 다른 상대 모두가 하나씩 → 대지나 생물을 희생한다. 편끼리 갈등하게 한다
- 아무나 둘을 바치면 사라짐 (생물, Prowling Pangolin) · 나올 때 누구든 생물 둘을 희생하면 → 이 생물을 희생한다. 값싸게 큰 대신 상대가 흥정한다
- 나올 때 상대마다 희생 (생물·유물, Portal to Phyrexia·Shadowgrange Archfiend·Tithing Blade) · 나올 때 → 상대마다 생물 하나나 셋, 또는 가장 센 것을 희생한다
- 나올 때 모두 추려 냄 (생물·지속, Cataclysmic Gearhulk·Limited Resources·Zodiark, Umbral God·Keldon Firebombers) · 나올 때 각자 종류별 하나, 대지 다섯이나 셋, 절반만 남기고 → 나머지를 희생한다
- 상대마다 가장 센 것 하나씩 (생물, Highcliff Felidar) · 나올 때 → 상대마다 공격력이 가장 높은 생물 하나씩을 부순다
- 상대가 이 생물을 키워 주지 않으면 (생물, Shrike Harpy·Siren of the Fanged Coast) · 나올 때 상대가 이 생물에 성장 표시를 줄지 고르고 → 안 주면 희생이나 빼앗기를 당한다
- 차례로 남의 것 하나씩 부숨 (생물, Druid of Purification) · 나올 때 나부터 각자 내 것이 아닌 유물·지속물을 하나씩 골라 → 모두 부순다. 상대끼리 서로 부수게 된다
- 나올 때마다 주인이 하나 약화 (지속, Death Match) · 생물이 나올 때마다 → 그 주인이 원하는 생물 하나를 이번 턴 -3/-3으로 만든다. 누구든 생물을 내면 제거가 따라온다
- 더미 둘 중 하나를 버리게 함 (플레인즈워커, Liliana of the Veil) · 충성도 6을 쓰면 내가 상대 카드 전부를 두 더미로 나누고 → 상대가 희생할 더미를 고른다. 어느 쪽도 아깝게 나눈다
- 종류별 하나만 남김 (플레인즈워커, Liliana, Dreadhorde General·Ajani, Nacatl Pariah·The Eternal Wanderer) · 충성도를 크게 쓰면 → 상대마다 종류별 하나, 또는 내가 고른 생물 하나만 남기고 희생한다
- 내가 바친 종류를 남도 바침 (생물, Shattergang Brothers) · 자원과 함께 생물, 유물, 지속물 중 하나를 희생하면 → 다른 모두가 같은 종류를 희생한다. 상대에게 그 종류가 적을 때 노린다
- 상대가 고른 투사와 싸움 (생물, Magus of the Arena) · 자원을 내고 눕히면 → 내 생물 하나와 상대가 고른 상대 생물 하나가 누워서 싸운다
- 이번 턴 생명을 잃은 상대만 희생 (생물, Papalymo Totolymo) · 희생하면 → 이번 턴 생명을 잃은 상대마다 가장 센 생물을 희생한다. 먼저 한 대씩 때려 둔다
- 종류를 골라 희생 강요 (주문, Angrath's Rampage·Pick Your Poison·Sheoldred's Edict) · 유물, 생물, 플레인즈워커 등 종류를 내가 고르면 → 상대가 그 종류를 하나 희생한다. 그 종류가 하나뿐일 때 고른다

## 27. 생명과 이기고 지는 규칙을 바꾼다

검색어: 승리 조건, 패배, 생명 고정, 회복, 추가 턴

- 생명이 늘 5로 맞춰짐 (지속, Form of the Dragon) · 매 턴 끝에 → 내 생명이 5가 된다. 많으면 깎이고 적으면 채워진다. 한 턴에 5를 못 깎는 상대에게는 버틴다
- 생명이 처음의 절반으로 (지속, The Endstone) · 내 턴 끝마다 → 내 생명이 시작 생명의 절반이 된다. 죽기 직전이면 회복, 넉넉하면 손해다
- 같은 이름 넷이면 승리 (생물, Biovisionary) · 턴 끝에 이 이름의 생물을 넷 이상 갖고 있으면 → 이긴다. 복사 효과로 수를 채우게 된다
- 카드 수가 곧 생명 (지속, Touch of the Eternal) · 내 턴 시작에 → 내 전장의 카드 수를 세어 생명이 그 수가 된다. 카드가 많으면 매 턴 회복, 적으면 급감이다
- 많이 모으면 승리 (지속·생물, Epic Struggle·Hellkite Tyrant·Liliana's Contract) · 내 턴 시작에 생물 스물, 유물 스물, 이름이 다른 악마 넷을 갖고 있으면 → 이긴다. 한 바퀴를 버텨야 해 상대가 막을 틈이 있다
- 서로 다른 방 이름 여덟이면 승리 (지속, Central Elevator) · 내 턴 시작에 열린 방의 이름이 여덟 가지 이상이면 → 이긴다
- 죽기 직전 추가 턴 (지속, Second Chance) · 내 턴 시작에 생명이 5 이하면 → 이 카드를 희생하고 턴을 한 번 더 얻는다
- 생물 수만큼 생명 손실 (주문, Stronghold Discipline·Gruesome Fate) · 쓰면 → 각자 자기 생물 수만큼, 또는 상대가 내 생물 수만큼 생명을 잃는다
- 모두의 생명을 가장 낮은 값으로 (주문, Repay in Kind) · 쓰면 → 모두의 생명이 가장 적은 사람과 같아진다. 내가 죽기 직전일 때 가장 세다
- 생명이 생물 수가 됨 (주문, Biorhythm) · 쓰면 → 각자의 생명이 자기 생물 수로 바뀐다. 생물이 없는 사람은 바로 진다
- 생명을 내고 다시 서거나 버팀 (생물, Phyrexian Colossus·Underrealm Lich) · 생명을 4나 8 내면 → 이 생물이 다시 서거나, 턴 끝까지 파괴되지 않는 대신 눕는다
- 생명 절반을 내고 괴물로 (지속, Lurking Evil) · 내 생명의 절반(올림)을 내면 → 이 카드가 나는 4/4 생물이 된다. 생명이 적을수록 싸다
- 이번 턴 잃은 만큼 되찾음 (생물, Children of Korlis) · 자기를 희생하면 → 이번 턴 잃은 생명을 그대로 돌려받는다. 큰 생명을 값으로 낸 뒤 되찾는 데 쓴다
- 생명을 정해진 값으로 (주문, Blessed Wind) · 쓰면 → 고른 사람의 생명이 20이 된다. 적을수록 크게 회복하고, 많이 불린 상대에게 쓰면 깎인다
- 변신하면 추가 턴 (양면 생물, Ultimecia, Time Sorceress) · 뒷면으로 바뀌면 → 이번 턴 뒤에 턴을 한 번 더 얻는다
- 상대들의 생명을 가장 낮은 값으로 (계략, Mortal Flesh Is Weak) · 켜지면 → 상대 모두의 생명이 그중 가장 적은 사람과 같아진다. 한 명만 깎아 두면 된다
- 모두의 생명을 가장 높은 값으로 (생물, Arbiter of Knollridge) · 나올 때 → 모두의 생명이 가장 많은 사람과 같아진다. 뒤진 내가 가장 크게 오른다
- 바닥까지 떨어진 생명을 끌어올림 (생물, Elderscale Wurm·Resolute Archangel) · 나올 때 생명이 7보다 적으면 7로, 또는 시작 생명보다 적으면 시작 값으로 → 올린다. 많이 잃을수록 이득이 크다
- 한 사람의 생명을 10이나 절반으로 (생물, Magister Sphinx·Torgaar, Famine Incarnate) · 나올 때 → 고른 사람의 생명이 정해진 값이 된다. 상대를 깎거나 나를 끌어올린다
- 생명이 내 생물들의 방어력 합 (생물, Loxodon Lifechanter) · 나올 때 원하면 → 내 생명이 내 생물 방어력의 합이 된다
- 상대의 특정 색을 세어 회복 (생물, Kithkin Zealot·Honorable Scout) · 나올 때 상대의 검거나 붉은 카드 수만큼 → 생명을 얻는다. 상대 덱에 따라 값어치가 달라진다
- 생명을 잃는 만큼 카드를 바침 (유물, Lich's Tomb) · 생명을 잃을 때마다 → 1마다 내 카드 하나를 희생한다. 카드가 곧 체력이 된다
- 세어서 회복 (주문, Landbind Ritual·Festival of Trokin·Toil to Renown·Starlight) · 쓰면 → 내 대지·생물, 누운 카드, 상대의 특정 색 생물 수만큼 생명을 얻는다
- 다섯 색과 다섯 대지를 갖추면 승리 (주문, Coalition Victory) · 쓸 때 다섯 기본 대지 종류와 다섯 색의 생물을 모두 가졌으면 → 이긴다
- 생명을 시작 값이나 낸 값으로 (주문, Oketra's Last Mercy·Welcome the Darkness) · 쓰면 → 내 생명이 시작 값(대신 다음 턴 대지가 서지 않음)이나 정한 수가 된다. 생명을 바닥까지 쓰고 되돌린다
- 동료가 생명을 1이나 10으로 (플레인즈워커, Vraska, Relic Seeker·Sorin Markov) · 충성도를 쓰면 → 고른 사람의 생명이 그 값이 된다. 뒤이은 작은 피해로 끝낸다
- 조건을 못 갖춘 상대는 패배 (플레인즈워커, Nicol Bolas, Dragon-God) · 충성도 8을 쓰면 → 전설 생물도 플레인즈워커도 없는 상대는 바로 진다
- 이번 턴 얻은 생명만큼 깎음 (지속, Midnight Snack) · 자원을 내고 희생하면 → 이번 턴 내가 얻은 생명만큼 상대가 잃는다
- 다섯을 바쳐 추가 턴 (유물, Time Sieve) · 눕히고 유물 다섯을 희생하면 → 턴을 한 번 더 얻는다. 유물을 매 턴 다섯 만들면 끝나지 않는다
- 열을 바치거나 눕혀 끝냄 (유물·생물, Bolas's Citadel·Lathril, Blade of the Elves) · 카드 열 개를 희생하거나 엘프 열을 눕히면 → 상대마다 생명 10을 잃는다
- 이번 턴 모두가 잃은 만큼 회복 (유물, Tainted Sigil) · 희생하면 → 이번 턴 모든 사람이 잃은 생명의 합만큼 얻는다
- 값비싼 즉시 패배 (유물, Door to Nothingness) · 다섯 색을 둘씩 내고 눕혀 희생하면 → 고른 사람이 진다. 놓고 한 턴을 버텨야 쓴다
- 누운 생물 열다섯을 세우면 승리 (유물, Halo Fountain) · 자원 다섯을 내고 누운 내 생물 열다섯을 다시 세우면 → 이긴다. 총공격이나 눕히는 비용 뒤에 노린다
- 생명이 4가 되는 선택지 (지속, Captive Audience) · 이 선택이 골라지면 → 이 카드를 가진 사람의 생명이 4가 된다

## 28. 게임의 구조나 여러 명 사이의 관계를 바꾼다

검색어: 군주, 투표, 지휘관, 낮과 밤, 장소, 다인전, 표식, 규칙 예외

- 왼쪽 사람의 생물을 도발 (장소·지속, Bowie Base One) · 내 턴 끝에 → 왼쪽 사람의 생물 하나가 다음에 반드시, 가능하면 나 아닌 쪽을 공격한다
- 상대에게 군주를 줌 (생물, M'Baku, Jabari Chieftain) · 내 턴 끝에 군주가 없으면 → 상대 한 명이 군주가 된다. 다시 빼앗을 거리를 만든다
- 많은 쪽의 넘치는 만큼을 없는 것으로 (지속, Equipoise) · 내 턴 시작에 상대가 나보다 더 가진 대지, 유물, 생물 수만큼 → 그 카드들이 잠시 사라진다. 한 턴 동안 수가 같아진다
- 한 색으로만 채우면 회복 (생물, Zealots en-Dal) · 내 턴 시작에 대지 아닌 내 카드가 모두 흰색이면 → 생명을 얻는다
- 상대 하나와 함께 이득 (주문, Intellectual Offering·Benevolent Offering) · 상대 한 명을 고르면 → 나와 그 사람이 같은 이득(다시 세우기, 회복)을 받는다. 누구 편을 들지 흥정하게 된다
- 대표 생물을 갈아치움 (주문, You're in Command) · 내 생물 하나를 고르면 → 그것이 내 지휘관이 되고 이전 지휘관은 자격을 잃는다
- 지휘관만 강화 (생물·지속, Bastion Protector·Codsworth, Handy Helper·Champions of Archery) · 놓인 동안 → 대표 생물만 능력치와 보호를 얻는다. 지휘관 수만큼 커지는 것도 있다
- 지휘관에게 능력을 얹는 배경 (지속, Haunted One·Shameless Charlatan·Cultist of the Absolute) · 놓인 동안 내 소유 지휘관이 → 눕혀질 때 같은 종족과 함께 강해지거나, 값을 내고 다른 생물로 변하거나, 크게 세지는 대신 매 턴 생물을 바친다
- 편을 고른 사람별 보너스 (생물, Archangel of Strife) · 각자 전쟁과 평화 중 하나를 골라 → 전쟁은 공격력, 평화는 방어력이 자기 생물에 붙는다
- 마지막에 고른 쪽이 갈림 (장소, Two Streams Facility) · 두 갈래 중 하나를 마지막으로 고른 사람들끼리 → 같은 보너스를 받는다
- 생명으로 경매 (주문, Illicit Auction) · 생물 하나를 두고 차례로 생명을 걸어 → 가장 높이 부른 사람이 그만큼 잃고 그 생물을 갖는다
- 상대 생물 전체 도발 (주문, Disrupt Decorum·Fast Forward) · 쓰면 → 상대 생물이 모두 다음 전투에 공격해야 하고 가능하면 나 아닌 쪽을 친다. 상대끼리 싸우게 된다
- 유물 아닌 적을 동화 (지속, The Best of Both Worlds) · 첫 장에서 → 상대의 유물 아닌 생물 하나를 우리 편 유물 생물로 끌어들인다
- 낮과 밤이 시작됨 (생물, Brimstone Vandal) · 낮도 밤도 아닐 때 나오면 → 낮이 되고, 이후 낮과 밤이 게임에 계속 따라다닌다
- 전설 둘까지는 함께 있을 수 있음 (생물, Syr Joshua and Syr Saxon) · 이 이름이 정확히 둘일 때만 → 같은 이름의 전설은 하나만 남긴다는 규칙이 적용되지 않는다
- 다시 서면 턴 시작 단계가 하나 더 (생물, The Ninth Doctor) · 내 되돌리기 때 이 생물이 누웠다 서면 → 턴 시작 효과가 한 번 더 일어난다
- 한 명을 첫 친구로 (생물, Zenos yae Galvus) · 나올 때 상대 생물 하나를 고르면 → 나와 그 생물을 뺀 모두가 이번 턴 -2/-2이다. 둘만 남기려 한다
- 뽑을 때 적어 둔 종족만 강화 (생물, Paliano Vanguard) · 카드를 골라 덱을 만드는 과정에서 적어 둔 종족만 → 능력치를 얻는다. 게임 전 선택이 전투에 이어진다
- 지휘관을 자리로 돌려보냄 (주문, Leadership Vacuum) · 쓰면 → 고른 사람의 지휘관이 전장에서 대기 자리로 돌아간다. 다시 내려면 값을 또 낸다
- 만나면 군주가 됨, 이미 군주면 강화 (생물, Regal Sliver) · 놓인 동안 내 같은 종족이 나올 때 → 군주가 아니면 군주가 되고, 군주면 부대가 강해진다
- 같은 이름 전설을 여럿 둘 수 있음 (유물·생물, Mirror Box·Sliver Gravemother·Spider-Verse) · 놓인 동안 → 같은 이름 전설은 하나만 남는다는 규칙이 내 카드에 적용되지 않는다. 전설을 복사할 수 있게 된다
- 턴의 순서가 거꾸로 (지속, Topsy Turvy) · 놓인 동안 → 모두의 턴 단계가 반대 순서로 진행된다
- 내 전설이 나오면 군주 (지속, Crown of Gondor) · 군주가 없을 때 내 전설 생물이 나오면 → 내가 군주가 된다
- 눕히고 군주가 됨 (부착, Fall from Favor) · 붙은 생물을 눕히고 → 나는 군주가 된다
- 상대에게 군주를 주고 시작 (생물, Garland, Royal Kidnapper) · 나올 때 → 상대 한 명이 군주가 된다. 상대를 군주로 두고 되찾는 판이 된다
- 지휘관을 한 턴 빌려 옴 (생물, Hellkite Courser) · 나올 때 대기 자리의 내 지휘관을 공짜로 내보내 바로 공격시키고 → 턴 끝에 되돌린다
- 군주를 빼앗기면 벌을 줌 (생물, Knights of the Black Rose) · 내가 군주로 시작한 턴에 상대가 군주가 되면 → 그 상대가 생명을 잃고 나는 얻는다
- 짝을 이룬 물건으로 이득을 나눔 (유물, Wedding Ring) · 같은 이름의 유물을 가진 상대가 자기 턴에 생명을 얻으면 → 나도 그만큼 얻는다
- 장소 주사위의 혼돈 (장소, Naya·Tember City·Cliffside Market·The Eon Fog) · 모두가 있는 장소에서 주사위에 혼돈이 나오면 → 부대 강화, 다른 모두의 희생, 두 카드 교환, 내 카드 모두 세우기처럼 장소마다 다른 일이 생긴다
- 낮과 밤이 바뀔 때마다 (생물, Component Collector) · 낮밤이 바뀌면 → 대지 아닌 카드 하나를 눕히거나 세운다
- 혐의를 남에게 넘김 (생물, Frantic Scapegoat) · 이 생물이 의심받는 상태일 때 다른 내 생물이 나오면 → 의심을 그쪽으로 넘긴다. 의심받으면 막을 수 없고, 막기 어렵게 공격한다
- 군주가 될 때마다 희생시킴 (생물, Custodi Lich) · 내가 군주가 되면 → 고른 사람이 생물을 희생한다. 군주를 일부러 뺏겼다 되찾는다
- 투표로 정함 (주문, Tyrant's Choice) · 나부터 각자 두 안에 투표해 → 많은 쪽이 일어난다(상대마다 생물 희생 또는 생명 4 손실). 상대가 여럿이면 뜻을 모아야 한다
- 게임 끝까지 남는 표식 (플레인즈워커, Elspeth, Knight-Errant·Gideon, Ally of Zendikar·Sorin, Solemn Visitor·Ersta, Friend to All) · 충성도를 크게 쓰면 → 파괴 불가, 부대 강화, 상대 매 턴 희생, 마법사 스물이면 승리 같은 규칙이 치울 수 없게 남는다
- 대지를 바쳐 군주가 됨 (대지, Throne of the High City) · 자원을 내고 이 대지를 희생하면 → 내가 군주가 된다
- 뽑을 때 적은 숫자까지 눕힘 (생물, Custodi Peacekeeper) · 카드를 골라 덱을 만들 때 적어 둔 수 이하의 공격력을 가진 생물만 → 눕힐 수 있다
- 횟수가 정해진 축복 (생물, Merfolk Tunnel-Guide·Mangled Soulrager) · 나올 때 → 다음 세 번이나 열두 번 동안만 일어나는 약속을 얻는다. 이 생물이 죽어도 남는다
- 반지의 유혹 (생물·주문, Dúnedain Rangers·Sméagol, Helpful Guide·Frodo Baggins) · 대지나 전설이 나오거나 내 생물이 죽은 턴이면 → 반지가 나를 유혹해 반지를 든 생물이 정해진다. 반지를 든 생물이 이미 있는지 따지는 카드도 있다
- 던전을 한 칸씩 나아감 (생물·지속, Wandering Troubadour·Thorough Investigation) · 이번 턴 대지가 나왔거나 단서를 희생하면 → 정해진 던전을 한 칸 나아간다
