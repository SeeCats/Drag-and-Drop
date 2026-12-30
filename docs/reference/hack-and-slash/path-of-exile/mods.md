# Path of Exile 1 — 아이템, 지도, 리그 속성

다른 게임의 사례를 찾아보기 위한 자료다. 이 게임(KCUPDH)의 규칙이 아니다.

**출처**
GitHub의 PathOfBuildingCommunity/PathOfBuilding 데이터. 2026-12-27에 읽음. 문장은 새로 썼다.

**다룬 범위**
장비, 플라스크, 보석, 지도에 붙는 속성(modifier) 자료 전부다. 파일 22개, 4,509줄을 모두 읽었고 항목은 701개다. 고유 보석 Watcher's Eye와 Bound by Destiny에 붙을 수 있는 능력은 고유 장비 파일에 빠져 있어서 이 파일에 따로 묶었다(25번과 26번).

**넣은 기준**
규칙, 조건, 맞바꾸기가 있는 속성은 하나씩 적었다. 같은 규칙에 수치나 원소만 다른 것은 한 줄로 합쳤다. 제거되었거나 이전 버전인 리그의 속성도 섞여 있지만 자료에 버전 표시가 없어 따로 구분하지 못했다.

**빠진 것**
수치만 오르는 속성은 마지막 묶음에 갈래별 한 줄로만 남겼다. Cluster Jewel의 큰 특성은 이름만 있고 효과가 없어 구조만 적었다. Vestigial 속성 343줄도 고유 장비 이름과 내부 이름뿐이라 한 줄로만 적었다. 지도 속성의 숫자는 자료에서 빈칸이다. 용어 풀이는 이해를 돕기 위한 짧은 설명이며 자료의 문장이 아니다.

**읽는 법**
`이름 (속성이 속한 체계, 영문 문구나 자료의 내부 이름) · 조건 → 효과`. 괄호 앞쪽은 어느 제작 방식이나 리그에서 나오는 속성인지다. 자료에 문구만 있고 이름이 없으면 영문 문구의 일부를 적었다. 같은 기믹은 가장 관련 깊은 묶음에 한 번만 넣었다.

**속성이 나오는 체계**
- 타락: 되돌릴 수 없는 도박을 한 장비. Delve: 지하 탐험. Essence: 재료로 정해진 속성을 박는 제작
- 영향력: Shaper, Elder, Crusader, Redeemer, Hunter, Warlord 여섯 세력의 힘이 깃든 장비. Eldritch: 장비의 내재 속성을 바꾸는 엔드게임 제작
- 제작대: 직접 골라 붙이는 속성. 장막: 배신자 조직에게서 얻는 속성. 야수 제작: 잡은 야수를 쓰는 제작
- Crucible: 무기와 방패에 딸린 작은 특성 나무. Scourge: 이득과 벌칙이 함께 붙는 변이. Synthesis: 합성한 장비의 내재 속성. Necropolis: 유령 들린 속성
- Foulborn: 변이한 고유 장비. Graft: 스스로 스킬을 쓰는 이식물. Viscera: 몬스터의 몸 조각. 용병: 용병에게서 온 장비
- Tattoo와 Runegraft: 이미 찍은 특성 칸을 덮어쓰는 문신. 틴크처: 근접 무기에 바르는 약
- Jewel, 심연 보석, Cluster Jewel, Charm: 특성 나무나 장비의 구멍에 끼우는 보석

**기본 규칙**
위에서 내려다보며 실시간으로 몰려오는 적을 잡는 액션 RPG다. 장비의 속성은 앞쪽(접두사)과 뒤쪽(접미사)으로 나뉘어 무작위로 붙고, 장비 종류마다 처음부터 달린 내재 속성도 있다. 스킬은 장비의 소켓에 꽂는 젬이고, 이어진 소켓의 보조 젬이 스킬의 성질을 바꾼다. 특성 나무에서 길을 이어 능력을 찍으며, 그중 큰 특성(keystone)은 장점과 단점을 함께 주어 규칙을 바꾼다.

- 체력이 0이 되면 죽는다. 마나는 스킬 비용이고, 에너지 보호막은 체력 앞에서 먼저 깎이고 한동안 맞지 않으면 다시 차는 막이다
- 예약: 오라나 전령을 켜 두는 동안 마나의 일부가 묶이는 것. 오라는 나와 주변 아군을 강화한다
- 충전: 광분, 권능, 인내 세 종류. 들고 있으면 강해지고 일부 스킬이 소모한다. 분노는 공격할수록 쌓이고 쉬면 줄어든다
- 상태이상: 점화(불타는 지속 피해), 냉각(느려짐), 빙결(멈춤), 감전(받는 피해 증가), 중독과 출혈(지속 피해)
- 노출은 저항이 낮아지는 디버프, 시듦은 카오스 피해를 더 받는 중첩, 꿰뚫기는 준 물리 피해의 일부를 저장했다가 다음 타격 때 다시 주는 디버프다
- 저주는 적을 약하게 하고 보통 하나만 걸린다. 표식은 적 하나에게만 거는 저주다
- 막기는 피해를 없애고, 주문 억제는 주문 피해를 줄이고, 회피는 공격을 빗나가게 하고, 방어도는 물리 피해를 줄인다. 요새화는 받는 피해를 줄이는 중첩이다
- 저항에는 상한이 있고 넘긴 만큼은 보통 버려진다. 흡수는 준 피해의 일부를 체력 등으로 되찾는 것이다
- Vaal 스킬은 적을 죽여 모은 영혼으로 쓰는 강한 스킬이다. 플라스크는 충전을 써서 마시는 물약이고 적을 죽이면 다시 찬다
- 소환수, 토템(내 스킬을 대신 쓰는 설치물), 함정(적이 밟으면 발동), 지뢰(내가 터뜨림), 낙인(적에게 붙어 되풀이해 발동)이 나를 대신해 공격한다
- 적은 일반, 마법, 희귀, 고유 등급으로 나뉘고 고유가 보스급이다. "최근에"는 지난 몇 초 안을 뜻한다
- 아이템을 한 번 타락시키면 보통 더는 고칠 수 없다

---

## 1. 플레이어의 행동 수나 종류를 제한한다

검색어: 행동 제한, 사용 금지, 봉인, 침묵, 사용 조건

- 이동 스킬 봉인 (Scourge 속성, Your Movement Skills are Disabled) · 이 장비를 입으면 → 돌진이나 순간이동 같은 이동 스킬을 쓸 수 없다. 걸어서만 피해야 한다
- 직접 피해 금지 (Scourge·문신 속성, You can't deal Damage with your Skills yourself) · 내가 직접 쓰는 스킬은 → 피해를 주지 못한다. 토템이나 소환수에게만 맡기게 된다. 문신 판본은 토템을 하나 더 준다
- 맞으면 침묵 (Scourge 속성, chance to Curse you with Silence when Hit) · 적에게 맞으면 확률로 → 스킬을 못 쓰게 하는 저주에 걸린다
- 반격 스킬이 시간으로 준비된다 (Viscera 속성, Greater Incarnation of Neglect's Cube) · 피해를 주는 반격 스킬이 → 4초마다 저절로 준비된다

## 2. 이득을 주고 다른 것을 깎는다

검색어: 대가, 맞바꾸기, 벌칙, 저주받은 장비, 트레이드오프

- 카오스 저항이 0 (Delve 속성, Chaos Resistance is Zero) · 저항이 모자란 사람에게는 이득이고 올려 둔 사람에게는 손해인 → 고정값을 준다. 같은 줄이 사람에 따라 보너스도 벌칙도 된다
- 마나가 새는 장비 (Delve 속성, Lose Mana per second) · 장비를 입고 있으면 → 매초 마나가 줄어든다. 속성 목록에 순수한 벌칙이 섞여 있다
- 적이 내 피해로 회복한다 (Delve 속성, Damage Leeched by Enemy as Life) · 특정 속성으로 맞으면 → 때린 적이 체력을 빨아 간다. 이것도 벌칙뿐인 속성이다
- 체력이 새는 장비 (일반 속성 of the Starfish, Lose Life per second) · 장비를 입고 있으면 → 매초 체력이 줄어든다. 벌칙뿐인 속성이다
- 나를 향한 공격에 피해가 더해진다 (일반 속성 Glinting, Frigid, Smouldering, Damage to Attacks against you) · 이 장비를 입으면 → 적이 나를 때릴 때마다 추가 피해를 준다. 벌칙뿐인 속성이다
- 광분 충전마다 더 아프게 맞기 (Essence 속성, Cold Damage to Hits against you per Frenzy Charge) · 광분 충전을 들고 있을수록 → 내가 맞을 때 냉기 피해가 더해진다. 이로운 자원에 붙은 벌칙이다
- 반대급부로 저항을 주는 흡혈 (일반 속성 of Puhuarte, Lightning Damage Leeched by Enemy as Life) · 저항을 크게 주는 대신 → 그 속성으로 때린 적이 체력을 되찾는다
- 보호막을 새는 피해 (Foulborn 속성, 40% of Non-Chaos Damage taken bypasses Energy Shield) · 받는 피해의 일부가 → 에너지 보호막을 지나 체력에 닿는다. 두 자원을 함께 깎이게 한다
- 힘 700을 요구하는 세 배 피해 (Foulborn 속성, +700 Strength Requirement / chance to deal Triple Damage) · 장비를 끼는 데 필요한 힘이 엄청나게 오르는 대신 → 가끔 피해가 세 배가 된다
- 반지를 하나만 (Foulborn 속성, Can't use other Rings) · 이 반지를 끼면 → 다른 반지 칸이 막힌다
- 함성 금지 (Foulborn 속성, Your Warcries are disabled) · 이 장비를 입으면 → 함성을 쓸 수 없다
- 받는 피해 증가, 체력 반감 같은 순수 벌칙 (Foulborn 속성, 25% increased Damage taken, reduced maximum Life, Chance to Block Attack Damage is Unlucky, 100% increased Flask Charges used) · 변이로 얻는 줄 자체가 벌칙이라 → 원래 장비의 다른 능력을 그 값에 사는 구조가 된다
- 치명타마다 체력 (Foulborn 속성, Lose 1% of Life when you deal a Critical Strike) · 치명타를 낼 때마다 → 체력을 조금 잃는다
- 소환수가 내 체력을 먹는다 (Foulborn 속성, Lose Life and Energy Shield per Second per Minion) · 소환수 하나마다 매초 → 체력과 보호막이 샌다. 수를 늘릴수록 위험하다
- 넓지만 느린 이식 스킬 (Graft 속성 of Earthshaking, of Dilution) · 범위를 넓히면 공격 속도가 줄고, 지속을 늘리면 회복 버프가 약해진다 → 이식물 속성 안에도 맞바꾸기가 있다
- 세지만 덜 자주 (Graft 속성, of Cratering, of Hasty Reconstruction) · 이식 스킬의 피해를 곱으로 올리면 쿨다운이 느려지고, 쿨다운을 빠르게 하면 막아 주는 막이 약해진다 → 같은 스킬을 다른 박자로 쓴다
- 회오리를 하나 더, 피해는 줄여서 (Graft 속성 of Whirlwinds) · 스킬 피해가 크게 줄어드는 대신 → 회오리가 하나 더 생기고 최대 수도 늘어난다
- 중첩마다 공격도 위험도 (Graft 속성 of Peril) · 이식물이 주는 전류 중첩 하나마다 → 최대 공격 피해가 곱으로 오르고 받는 피해도 오른다
- 나에게 치명타가 잘 터진다 (타락 보석 속성, Hits have increased Critical Strike Chance against you) · 이 보석을 끼면 → 적의 치명타 확률이 크게 오른다. 벌칙뿐이다
- 처치하면 충전을 잃는 바닥 (장막 속성, +1 to Minimum Frenzy Charges / chance to lose a Frenzy Charge on Kill) · 충전의 최소 수가 하나 오르는 대신 → 처치할 때 가끔 충전을 잃는다. 같은 줄에 얻는 쪽 판본도 있다
- 체력과 마나를 서로 갉아먹기 (장막 속성 Chosen, Lose Life per second / maximum Mana) · 최대 마나가 크게 오르는 대신 체력이 매초 새거나, 최대 체력이 오르는 대신 마나가 새는 → 짝지은 두 줄이 있다
- 집중하면 내가 감전된다 (장막 속성, Shock yourself for 4 Seconds when you Focus) · 집중을 누르면 → 4초 동안 내가 피해를 더 받는다. 벌칙 판본이다
- 흡수하는 동안 적도 흡수 (장막 속성, You have Vaal Pact while Focused / 15% of Damage Leeched by Enemy as Life while Focused) · 집중하는 동안 빠른 흡수 특성을 얻는 대신 → 적도 내 피해의 일부로 회복한다
- 틴크처의 첫 부작용은 공짜 (장막 속성, The first 1-2 Mana Burn applied to you has no effect) · 무기에 바르는 틴크처는 쓰는 동안 마나를 태우는 중첩이 쌓이는데 → 처음 한두 개는 해가 없다
- 틴크처의 마나 화상 (틴크처 속성, Sustained, Potent, Diluted) · 켜 두면 근접 무기 공격이 강해지고 마나를 깎는 중첩이 점점 쌓이는 물건이라 → 효과를 키우면 빨리 쌓이고, 묽게 하면 천천히 쌓인다. 언제 끄느냐가 판단거리다
- 해로운 효과는 빨리 가고 힘은 늘 빠져 있다 (용병 속성, Debuffs on you expire faster / You are Debilitated) · 나에게 걸린 디버프가 두 배 가까이 빨리 사라지는 대신 → 나는 언제나 약화된 상태다
- 저주는 짧고 굵게 (용병 속성, 20% reduced Curse Duration / 15% increased Effect of your Curses) · 저주가 빨리 끝나는 대신 → 세게 듣는다
- 이득과 벌칙을 짝지어 받는 Scourge 장비 (Scourge 속성, HellscapeUpside, HellscapeDownside) · 장비를 지옥 세계에서 변이시키면 → 이로운 줄과 해로운 줄이 함께 붙는다. 내 빌드가 쓰지 않는 능력이 깎이는 벌칙을 노리게 된다
- 피해 종류 하나 포기 (Scourge 속성, Deal no Fire Damage) · 이 장비를 입으면 → 화염, 냉기, 번개, 물리, 카오스 가운데 하나의 피해를 전혀 주지 못한다. 그 속성을 안 쓰면 공짜 벌칙이다
- 기능 하나를 통째로 막기 (Scourge 속성, Cannot gain Charges, Cannot inflict Curses, Cannot inflict Elemental Ailments, Cannot Leech Life, Cannot Block, Cannot Evade, Never deal Critical Strikes) · 충전, 저주, 상태이상, 흡수, 막기, 회피, 치명타, 기절 가운데 하나가 → 완전히 막힌다
- 늘 저주에 걸린 채 (Scourge 속성, You are Cursed with Enfeeble, You are Cursed with Temporal Chains) · 장비를 입는 동안 → 정해진 저주가 내게 계속 걸려 있다
- 회복이 끊긴다 (Scourge 속성, You have no Life Regeneration, You cannot Recharge Energy Shield) · 체력, 마나, 보호막의 재생이나 재충전 가운데 하나가 → 아예 멈춘다
- 처치하거나 막으면 자원을 잃는다 (Scourge 속성, Lose 3% of Life on Kill, Lose Mana when you Block) · 원래 이득이던 사건이 → 체력, 마나, 보호막을 깎는다. 잘 싸울수록 손해가 쌓인다
- 적이 단단해지는 오라 (Scourge 속성, Enemies within 6 metres have +9% to Fire Resistance, Your Hits treat Cold Resistance as higher than actual value) · 가까운 적의 저항이 오르거나 → 내 타격이 저항을 실제보다 높게 친다. 저항 깎기를 거꾸로 뒤집은 벌칙이다
- 풀 체력일 때 더 아프다 (Scourge 속성, 12% increased Damage taken while on Full Life) · 체력이 꽉 찬 상태에서 맞으면 → 피해를 더 받는다
- 마나를 없애고 체력으로 산다 (Keystone Tattoo 속성, Removes all mana / Skills Cost Life instead of Mana) · 마나가 사라지고 스킬 비용과 예약을 모두 체력으로 내는 대신 → 최대 체력이 곱으로 오른다
- 흡수만이 살길 (Keystone Tattoo 속성, Life Leech from Melee Damage is Instant / Cannot Recover Life other than from Leech) · 근접으로 때리면 그 자리에서 체력이 차지만 → 물약과 재생을 포함한 다른 회복이 모두 막힌다. 때리는 손을 멈추면 죽는다
- 반격 스킬의 준비 조건 바꾸기 (Keystone Tattoo 속성, Damaging Retaliation Skills become Usable every sixth Hit from Enemies instead) · 피해를 주는 반격 스킬이 원래의 준비 조건 대신 → 적에게 여섯 번 맞을 때마다 준비된다
- 틴크처의 부작용 종류를 바꾸기 (Keystone Tattoo 속성, Tinctures inflict Weeping Wounds instead of Mana Burn) · 틴크처를 켜 둘 때 쌓이는 부작용이 → 마나를 태우는 것에서 Weeping Wounds라는 다른 중첩으로 바뀐다. 마나 화상과 엮인 효과도 모두 이쪽으로 옮겨 간다
- 체력을 태워 주문에 싣기 (Runegraft of the Witchmark) · 주문을 쓸 때마다 체력의 8%를 더 내는 대신 → 최대 체력에 비례한 카오스 피해가 붙는다
- 능력치를 깎아 방어 (Runegraft of the Fortress) · 힘, 민첩, 지능이 모두 줄어드는 대신 → 모든 방어 수치가 크게 오른다
- 충전 상한을 옮기기 (Crucible 속성, WeaponTreeMaximumPowerCharges2H) · 권능 충전 최대치가 둘 오르는 대신 → 나머지 두 충전의 최대치가 둘씩 내려간다. 한 종류에 몰아 주게 한다
- 바닥은 높고 천장은 낮은 충전 (Crucible 속성, WeaponTreeMinimumAllCharges2H) · 모든 충전의 최소 수가 둘 오르고 → 최대 수가 하나 내려간다. 모으는 수고를 버리고 늘 비슷하게 유지한다
- 처치마다 충전, 빨리 사라짐 (Crucible 속성, WeaponTreeChargeOnKill) · 적을 죽일 때마다 반드시 무작위 충전을 얻는 대신 → 충전의 지속 시간이 4분의 1이 된다. 쉬지 않고 죽여야 유지된다
- 최대치를 깎아 충전당 효과 키우기 (Crucible 속성, WeaponTreeDamagePerCharge2H, WeaponTreeAreaOfEffectPerEnduranceCharge2H, WeaponTreeMovementSpeedPerFrenzyCharge) · 든 충전 하나마다 피해, 범위, 이동 속도를 크게 얻는 대신 → 충전 최대치가 하나 줄어든다
- 오라 효과와 예약을 함께 (Crucible 속성, WeaponTreeWrathEffectAndReservation2h2, WeaponTreePrideEffectAndReservation2h3) · 이름이 적힌 오라나 전령, 깃발의 효과가 커지는 만큼 → 묶이는 마나도 늘어난다. 하나를 세게 켤지 여럿을 켤지 고른다
- 저항끼리 맞바꾸기 (Crucible 속성, WeaponTreeColdResistanceReducedLightningResistance, WeaponTreeMaximumLightningResistanceMaximumColdResistance1) · 한 원소의 저항이나 저항 상한이 오르면 → 다른 원소가 내려간다. 모자란 곳을 메우는 조각 맞추기가 된다
- 공격하는 속성에 내가 약해진다 (Crucible 속성, WeaponTreeChaosDoTMultiplierReducedChaosResistance, WeaponTreeColdDamagePercentageMinusColdResistance) · 한 속성의 피해가 커지는 대신 → 같은 속성의 내 저항이 깎인다
- 상대에게 거는 만큼 나도 걸린다 (Crucible 속성, WeaponTreeIgniteDuration2h2, WeaponTreeShockEffect1, WeaponTreeWitherOnHitChance1) · 점화, 냉각, 감전, 중독, 시듦, 기절이 적에게 더 세지거나 길어지는 만큼 → 내게 걸리는 같은 효과도 세진다
- 한 상태이상을 피하고 다른 것에 약해지기 (Crucible 속성, WeaponTreeAvoidFreezeChanceToBeIgnited2, WeaponTreeAvoidBleedChanceToBePoisoned2) · 빙결을 완전히 피하는 대신 불붙을 확률이 오르고, 출혈을 피하는 대신 중독이 잘 된다 → 위험의 종류를 고르는 셈이다
- 반사도 한쪽만 (Crucible 속성, 100% increased Reflected Elemental Damage taken / 100% reduced Reflected Physical Damage taken) · 물리 반사는 전혀 받지 않지만 원소 반사는 두 배로 받는다 → 반대 판본도 있어 내가 주는 피해 종류로 고른다
- 큰 치명타 피해, 낮은 확률 (Crucible 속성, WeaponTreeLocalCritChanceCritMulti2h1) · 치명타 배율이 크게 오르는 대신 기본 확률이 깎인다 → 반대로 확률만 크게 올리고 추가 피해를 없애는 판본도 있다. 후자는 치명타를 신호로만 쓴다
- 새 피해에 못 거는 상태이상 (Crucible 속성, WeaponTreeAddedCold2hHighCannotChill5, WeaponTreeBrittleChanceCannotFreezeChill2, WeaponTreeScorchChanceCannotIgnite1) · 큰 냉기 피해를 얻지만 냉각을 못 걸거나, 희귀한 대체 상태이상을 얻는 대신 → 같은 속성의 원래 상태이상을 못 건다
- 능력치는 오르고 기본 보너스는 없음 (Crucible 속성, WeaponTreeStrengthAndNoInherentBonusFromStrength2h1) · 힘, 민첩, 지능 가운데 하나를 크게 얻는 대신 → 그 능력치가 원래 주던 체력이나 회피 보너스가 사라진다. 요구 조건이나 비례 효과용으로만 쓰인다
- 내게 걸린 저주마다 피해 (Crucible 속성, WeaponTreeDamagePerCurseOnSelfCurseEffectOnSelf1) · 내가 저주에 걸려 있을수록 피해가 커지고 → 저주는 나에게 더 세게 듣는다
- 평소엔 약하고 함성 뒤에 강하게 (Crucible 속성, WeaponTreeWarcryDamagePerWarcryUsedRecently2h2) · 기본 피해가 크게 깎이는 대신 → 최근에 함성을 지른 횟수마다 크게 되찾고 넘긴다
- 이동 스킬을 버리고 걸음을 빠르게 (Crucible 속성, WeaponTreeMovementSpeedTravelSkillsDisabled2) · 이동 속도가 크게 오르는 대신 → 돌진 같은 이동 스킬을 못 쓴다. 이동 스킬 쿨다운을 빠르게 하고 걸음을 늦추는 반대 판본도 있다
- 막아도 조금은 아프다 (Crucible 속성, WeaponTreeLocalBlockDamageFromBlockedHits3) · 막기 확률이나 상한이 오르는 대신 → 막은 타격에서도 피해의 일부를 받는다
- 공격 막기와 주문 막기 중 하나 (Crucible 속성, WeaponTreeLocalBlockCannotBlockSpells1, WeaponTreeSpellBlockNoChanceToBlock1) · 공격 막기를 크게 얻고 주문 막기를 포기하거나 → 그 반대를 고른다
- 자주 맞지만 덜 아픈 치명타 (Crucible 속성, WeaponTreeEnemyCritChanceAgainstSelfReducedDamageFromCrits2) · 적의 치명타가 두 배로 잘 터지는 대신 → 치명타의 추가 피해가 크게 준다. 드물지만 더 아프게 맞는 반대 판본도 있다
- 처음 한 번만 잘 막는 억제 (Crucible 속성, chance to Suppress Spell Damage if you've Suppressed Spell Damage Recently) · 주문 억제 확률이 크게 오르는 대신 → 최근에 억제했다면 그 대부분을 잃는다. 연달아 오는 주문에 약하다
- 노출을 걸면 나도 걸린다 (Crucible 속성, WeaponTreeAllExposureOnHit) · 맞힐 때마다 세 원소의 저항을 모두 깎는 대신 → 내가 원소 피해로 맞으면 가끔 내 저항도 깎인다
- 집중하는 동안만 냉각 무시 (Crucible 속성, WeaponTreeUnaffectedByChillWhileChannelling) · 평소에는 냉각이나 감전이 내게 더 세게 듣는 대신 → 스킬을 누르고 있는 동안은 전혀 듣지 않는다
- 반드시 맞지만 절반 속도 (Crucible 속성, WeaponTreeLocalAlwaysHitReducedAttackSpeed) · 무기가 빗나가지 않는 대신 → 공격 속도가 반이 된다

## 3. 피해가 계산되는 방식을 바꾼다

검색어: 피해 규칙, 처형, 치명타, 운, 배율, 저항 반전

- 처형 (타락 아이템 속성, Culling Strike) · 맞힌 적의 체력이 바닥에 가까우면 → 남은 양과 상관없이 즉시 죽인다
- 물리 감소 무시 확률 (Eldritch 내재 속성, chance to ignore Enemy Physical Damage Reduction) · 맞힐 때 확률로 → 적의 물리 피해 감소를 없는 것으로 친다. 단단한 적일수록 이득이 크다
- 적에게 건 상태이상 종류만큼 두 배 확률 (Essence 속성, chance to deal Double Damage for each type of Ailment you have inflicted on them) · 한 적에게 여러 종류의 상태이상을 걸수록 → 두 배 피해가 자주 터진다
- 봉인을 다 푼 주문의 치명타 (Elevated Redeemer 속성, increased Critical Strike Chance with Spells which remove the maximum number of Seals) · 주문을 쉬는 동안 쌓이는 봉인을 최대까지 모아 한 번에 풀면 → 그 주문의 치명타가 크게 오른다. 연타하지 않고 기다리게 한다
- 약한 피해로도 크게 거는 상태이상 (Elevated Redeemer 속성, Shock Enemies as though dealing more Damage, Freeze Enemies as though dealing more Damage) · 감전이나 빙결의 세기를 계산할 때만 → 피해를 더 준 것처럼 쳐준다
- 방어도가 원소 피해에도 (Essence 속성, Armour applies to Fire, Cold and Lightning Damage taken from Hits if you have Blocked Recently) · 최근에 막았다면 → 물리만 줄이던 방어도의 일부가 화염, 냉기, 번개에도 통한다
- 빗나가지 않는 무기 (Vagan 속성, Hits can't be Evaded; of Unerring, Always Hits Burning Enemies) · 이 무기의 타격은 → 회피할 수 없다. 불타는 적에게만 반드시 맞는 판본도 있다
- 출혈 중인 적만 처형 (Elder 속성, Hits with this Weapon have Culling Strike against Bleeding Enemies) · 피 흘리는 적의 체력이 바닥에 가까우면 → 바로 죽인다. 전부 처형하는 속성보다 조건이 하나 더 붙은 형태다
- 적의 저항을 거꾸로 읽기 (Foulborn 속성, Hits have chance to treat Enemy Monster Elemental Resistance values as inverted) · 맞힐 때 확률로 → 적의 저항이 높을수록 오히려 약점이 된다. 튼튼한 적일수록 크게 터진다
- 운이 나쁜 적의 피해 (Foulborn 속성, Damage of Enemies Hitting you is Unlucky) · 적이 나를 때릴 때 피해를 두 번 굴려 → 낮은 쪽을 쓴다. 피해 폭이 넓은 적일수록 이득이다
- 막거나 억제한 뒤 운이 좋은 피해 (Foulborn 속성, Fire Damage with Hits is Lucky if you've Blocked an Attack Recently, Cold Damage Lucky if you've Suppressed Spell Damage Recently) · 공격 막기는 화염, 주문 막기는 번개, 주문 억제는 냉기 피해를 → 두 번 굴려 높은 쪽으로 만든다. 방어의 종류가 공격 속성을 정한다
- 낮은 체력일 때 운이 좋은 피해 (Foulborn 속성, Your Damage with Hits is Lucky while on Low Life) · 체력이 낮은 동안 → 피해를 두 번 굴려 높은 쪽을 쓴다
- 치명타가 처형을 겸한다 (Charm 속성 Assassin's, Critical Strikes have Culling Strike) · 치명타를 낼 때 적의 체력이 바닥에 가까우면 → 즉시 죽는다
- 느린 공격만 두 배 피해 (장막 속성, Double Damage with Attacks if Attack Time is longer than 1 second) · 한 번 휘두르는 데 1초가 넘으면 → 가끔 두 배 피해를 준다. 느린 무기를 고를 이유가 된다
- 늘 운이 나쁜 피해 (Scourge 속성, Damage with Hits is Unlucky) · 내 피해를 두 번 굴려 → 낮은 쪽만 쓴다
- 치명타가 나도 피해는 그대로 (Scourge 속성, Your Critical Strikes do not deal extra Damage) · 치명타는 여전히 일어나지만 → 추가 피해가 없다. 치명타 자체에 반응하는 효과만 남는다
- 명중이 체력보다 높으면 (Keystone Tattoo 속성, 40% more Attack Damage if Accuracy Rating is higher than Maximum Life / Never deal Critical Strikes) · 명중 수치가 최대 체력을 넘으면 공격 피해가 크게 오르는 대신 → 치명타가 없다. 두 수치의 크기 비교가 조건이 된다
- 치명타는 신호일 뿐 (Keystone Tattoo 속성, Skills that have dealt a Critical Strike in the past 8 seconds deal 40% more Elemental Damage / Your Critical Strikes do not deal extra Damage) · 스킬이 치명타를 한 번 내면 8초 동안 → 그 스킬의 원소 피해가 오른다. 치명타 자체는 더 아프지 않아 가끔만 터지면 충분하다
- 운을 없애기 (Runegraft of Stability, Your Lucky or Unlucky effects are instead Unexciting) · 두 번 굴려 좋거나 나쁜 쪽을 쓰던 효과가 → 좋지도 나쁘지도 않은 굴림으로 바뀐다. 내게 걸린 나쁜 운도 함께 지운다
- 번개만, 그리고 들쭉날쭉 (Keystone Tattoo 속성, 25% more Maximum Lightning Damage / 50% less Minimum Lightning Damage) · 번개가 아닌 피해는 못 주게 되고 → 번개의 최대 피해는 오르되 최소 피해는 반으로 떨어진다. 폭이 더 벌어진다
- 냉각이 피해 배율이 된다 (Keystone Tattoo 속성, Cannot deal non-Cold Damage / Cold Damage taken increased by Chill Effect) · 냉기만 줄 수 있는 대신 → 적이 느려진 만큼 냉기 피해도 더 받는다
- 낚싯대를 들면 전부 치명타 (Runegraft of the Angler) · 낚싯대를 무기로 들고 있으면 → 모든 타격이 치명타다. 쓸모없는 무기를 진지한 선택지로 만든다
- 반드시 맞고 절대 치명타 없음 (Keystone Tattoo 속성, Your hits can't be Evaded / Never deal Critical Strikes) · 공격이 빗나가지 않는 대신 → 치명타가 없다. 명중과 치명타 투자를 통째로 덜어 낸다
- 얼음 구슬 위에서 터뜨린 소용돌이의 치명타 (Crucible 속성, WeaponTreeSkillVortexFrostbolt) · 날아가는 얼음 구슬을 표적으로 소용돌이를 쓰면 → 그 소용돌이의 치명타 확률이 크게 오른다

## 4. 피해의 종류를 바꾸거나 무작위로 정한다

검색어: 전환, 속성 변경, 추가 피해, 무작위 원소

- 물리 피해 전환 (Eldritch 내재 속성, Physical Damage Converted to Fire Damage) · 물리 피해의 일부가 → 화염, 냉기, 번개, 카오스로 바뀐다. 바뀐 만큼 물리는 줄어든다. 전환과 달리 추가로 얻는 판본은 원래 피해를 남긴다
- 무작위 속성으로 추가 피해 (Crusader 속성, Physical Damage as Extra Damage of a random Element) · 맞힐 때마다 화염, 냉기, 번개 가운데 → 무작위 하나로 추가 피해를 얻는다
- 체력 일부를 보호막으로 (Chayula 속성, 10% of Maximum Life Converted to Energy Shield) · 최대 체력의 일부가 → 에너지 보호막으로 바뀐다
- 회피를 방어도로 바꾸는 범위 (Foulborn 속성, Increases and Reductions to Evasion Rating in Radius are Transformed to apply to Armour) · 보석 둘레에서 회피를 올리던 특성이 → 방어도를 올리는 것으로 바뀐다
- 소환수 피해 속성 바꾸기 (장막·용병 속성, Minions convert Physical Damage to Fire Damage, Minions convert 100% of Fire Damage to Chaos Damage) · 소환수의 물리나 화염 피해가 → 다른 속성으로 바뀐다
- 모든 것을 불로 (Keystone Tattoo 속성, 50% of Physical, Cold and Lightning Damage Converted to Fire Damage / Deal no Non-Fire Damage) · 다른 피해의 절반이 화염으로 바뀌고 → 화염이 아닌 나머지는 사라진다
- 스킬 하나의 피해 종류를 통째로 바꾸기 (Crucible 속성, WeaponTreeSkillExsanguinateReap, WeaponTreeSkillConsecratedPathPurifyingFlame, WeaponTreeSkillManabondStormbind) · 피 스킬이 불 스킬이 되고, 신성한 불이 카오스와 불경한 땅이 되고, 번개가 절반 냉기가 된다 → 스킬 모양은 그대로인데 맞는 빌드가 달라진다
- 원래 전환을 거꾸로 깎기 (Crucible 속성, WeaponTreeSkillToxicRainRainofArrows, WeaponTreeSkillCobraLashVenomGyre) · 물리를 카오스로 바꾸던 스킬의 전환율을 60% 깎고 → 출혈을 훨씬 세게 만든다. 중독용 스킬이 출혈용이 된다

## 5. 한 능력치가 다른 능력의 힘이 된다

검색어: 비례, 능력치 전환, 초과 저항, 스케일링, 투자

- 능력치 150마다 받는 피해 감소 (Eldritch 내재 속성, 1% less Damage Taken per 150 Intelligence, Strength, Dexterity) · 힘, 민첩, 지능을 많이 쌓을수록 → 받는 피해가 조금씩 줄어든다. 능력치가 방어력이 된다
- 능력치 100마다 피해 (Eldritch 내재 속성, increased Damage per 100 Dexterity) · 능력치가 높을수록 → 피해가 커진다
- 능력치 16마다 주문 피해 (Shaper·Elder 속성, increased Spell Damage per 16 Dexterity) · 힘이나 민첩처럼 마법과 거리가 먼 능력치도 → 일정량마다 주문 피해로 바뀐다
- 막기 확률이 피해가 된다 (Crusader 속성, increased Damage per 1% Chance to Block Attack Damage) · 공격을 막을 확률이 높을수록 → 피해가 커진다. 방어 투자가 공격을 겸한다
- 충전마다 추가 피해 (Tul·Warlord 속성, Cold Damage to Spells per Power Charge, Fire Damage per Endurance Charge) · 든 충전 수만큼 → 고정 피해가 더해진다
- 넘치는 저항이 다른 능력이 된다 (Breach 신 이름의 속성, Armour is increased by Overcapped Fire Resistance, Critical Strike Chance is increased by Overcapped Lightning Resistance, Evasion Rating is increased by Overcapped Cold Resistance) · 상한을 넘겨 버려지던 저항만큼 → 방어도, 치명타 확률, 회피가 오른다. 남는 저항을 일부러 쌓게 한다
- 힘만큼 명중 (Warlord 속성, Gain Accuracy Rating equal to your Strength) · 힘 수치가 → 그대로 명중에도 더해진다
- 명중으로 투사체 피해 (Elder 속성, increased Projectile Attack Damage per 200 Accuracy Rating) · 명중이 높을수록 → 투사체 공격 피해가 커진다. 넘치는 명중이 쓸모를 얻는다
- 힘 50마다 범위 (Elder 속성, increased Area of Effect per 50 Strength) · 힘이 높을수록 → 공격 범위가 넓어진다
- 능력치 10마다 무기 피해 (Shaper·Hunter 속성, Adds Cold Damage to Attacks with this Weapon per 10 Dexterity) · 힘은 화염, 민첩은 냉기, 지능은 번개 피해로 → 이 무기의 공격에 더해진다
- 적에게 박힌 꿰뚫기 수만큼 피해 (Elevated Hunter 속성, Adds Physical Damage for each Impale on Enemy) · 저장해 둔 꿰뚫기가 많은 적일수록 → 추가 피해가 커진다
- 체력에서 나오는 다른 방어 (Foulborn 속성, Gain Maximum Life as Extra Armour, Evasion Rating per 10 Player Maximum Life, Maximum Energy Shield is Equal to 35% of Your Maximum Life) · 최대 체력이 높을수록 → 방어도, 회피, 에너지 보호막이 따라 오른다. 보호막을 체력의 일정 비율로 고정하는 것도 있어 보호막 투자가 무의미해진다
- 최대 체력 100마다 공격 (Foulborn 속성, increased Damage Over Time per 100 Player Maximum Life, Effect of Non-Damaging Ailments per 100 Player Maximum Life) · 체력이 많을수록 → 지속 피해나 상태이상 효과가 커진다. 방어 투자가 공격이 된다
- 저항과 능력치를 다른 것으로 읽기 (Foulborn 속성, Maximum Energy Shield is increased by Chaos Resistance, Mana is increased per Overcapped Lightning Resistance, Totem Life is increased by their Overcapped Fire Resistance) · 저항이나 넘친 저항만큼 → 보호막, 마나, 토템 체력이 오른다
- 빛 반경이 명중이 된다 (Foulborn 속성, Increases and Reductions to Light Radius also apply to Accuracy) · 시야를 밝히는 능력의 증감이 → 명중에도 그대로 적용된다. 쓸모없던 능력치에 쓸모가 생긴다
- 지능 500마다 좀비 하나 (Foulborn 속성, +1 to maximum number of Raised Zombies per 500 Intelligence) · 지능을 크게 쌓을 때마다 → 거느릴 수 있는 좀비가 하나 늘어난다
- 주문 억제가 방어도로도 (Foulborn 속성, Modifiers to Chance to Suppress Spell Damage also apply to Chance to Defend with 200% of Armour) · 주문 억제 확률의 절반이 → 방어도를 두 배로 치는 확률에도 더해진다
- 마나 비용만큼 카오스 피해 (Foulborn 속성, Skills gain Added Chaos Damage equal to Mana Cost) · 비싼 스킬일수록 → 추가 카오스 피해가 커진다. 다만 비용이 내가 낼 수 있는 최대치를 넘으면 붙지 않는다
- 타락한 장비 수만큼 피해 (Foulborn 속성, increased Chaos Damage for each Corrupted Item Equipped) · 입고 있는 타락 장비가 많을수록 → 카오스 피해가 커진다
- 넘친 냉기 저항으로 범위 피해 줄이기 (Graft 타락 속성, chance to take 20% less Area Damage per 2% Overcapped Cold Resistance) · 상한을 넘긴 냉기 저항이 많을수록 → 범위 피해를 덜 받을 확률이 오른다. 화염 저항은 기절 버티기로 바뀌는 판본이 있다
- 타락 장비 수만큼 흡수 속도 (타락 보석 속성, Recovery per second from Life Leech for each Corrupted Item Equipped) · 입은 타락 장비가 많을수록 → 체력이나 마나를 빨아들이는 속도가 빨라진다
- 투구의 보호막이 회피나 소환수 피해로 (Charm 속성, of the Trickster, Necromancer's) · 쓴 투구의 에너지 보호막이 많을수록 → 회피가 오르거나 소환수의 물리 피해가 더해진다. 투구 한 부위를 고르는 기준이 바뀐다
- 묶어 둔 마나가 방어도로 (Charm 속성 Guardian's) · 오라를 켜느라 묶인 마나가 많을수록 → 나와 가까운 아군이 방어도를 얻는다. 포기한 자원이 방어로 돌아온다
- 최근에 건 중독 수만큼 길어지는 중독 (Charm 속성 Assassin's) · 최근에 중독을 많이 걸수록 → 다음 중독이 오래가되 두 배가 상한이다
- 집중하는 동안 회피가 재생이 된다 (제작대 속성, 1% of Evasion Rating is Regenerated as Life per second while Focused) · 집중이 켜진 동안 → 회피 수치에 비례해 체력이 찬다
- 소환수 능력이 나에게도 (장막 속성, Increases and Reductions to Minion Damage also affect you) · 소환수의 피해, 공격 속도, 시전 속도를 올린 만큼 → 나에게도 적용된다. 소환사가 직접 싸우는 길을 연다
- 무기 피해를 주문에 싣기 (장막 속성, Gain Added Spell Damage equal to 20% of Damage of Equipped Wand) · 낀 지팡이(완드)나 단검의 피해 일부가 → 주문의 추가 피해가 된다. 두 자루를 끼면 하나하나의 몫이 줄어 공짜 두 배가 되지 않는다
- 요새화 중첩이 적을 약하게 (용병 속성, Enemies within 6 metres take increased Physical Damage per two Fortification on you) · 내 요새화 중첩이 많을수록 → 가까운 적이 물리 피해를 더 받는다. 방어 중첩이 공격을 겸한다
- 능력치의 기본 보너스를 하나 더 (Necropolis 속성, maximum Mana per 2 Intelligence, Accuracy Rating per 2 Dexterity) · 지능 2마다 마나, 민첩 2마다 명중이 → 추가로 오른다
- 마나 500마다 피해 (Synthesis 속성, increased Attack Damage per 500 Maximum Mana, Spell Damage per 500 Maximum Mana) · 최대 마나가 많을수록 → 공격이나 주문 피해가 커진다
- Vaal 스킬 피해를 보통 스킬에도 (Synthesis 속성, Increases and Reductions to Damage with Vaal Skills also apply to Non-Vaal Skills) · Vaal 스킬만 올리던 투자가 → 모든 스킬에 듣는다
- 같은 문신을 모을수록 (Tattoo 속성, maximum Life per Allocated Journey Tattoo of the Body, maximum Energy Shield per Journey Tattoo of the Soul) · 정해진 문신을 많이 새길수록 → 최대 체력이나 보호막이 크게 오른다
- 힘이 다른 피해에도 (Keystone Tattoo 속성, Strength's Damage bonus applies to all Spell Damage as well, Projectile Attack Damage as well as Melee Damage) · 힘이 근접 피해만 올리던 규칙이 → 주문이나 투사체 공격까지 넓어진다
- 여러 부족의 문신을 모으기 (Ancestral Tattoo 속성, Recovery Rate per Tribe for which you have an allocated Tattoo) · 서로 다른 부족의 문신을 많이 새길수록 → 체력, 마나, 보호막 회복이 빨라진다. 한 종류만 모으는 문신과 반대 방향이다
- 양손 무기 피해를 주문으로 (Runegraft of the Spellbound) · 낀 양손 무기의 물리 피해 30%가 → 주문의 추가 피해가 된다. 전사 무기를 든 주문사가 된다
- 능력치가 낮아야 켜지는 힘 (Crucible 속성, WeaponTreeDoubleDamageChanceIfLowStrength2h1, WeaponTreeMovementSpeedIfLowDexterity2h1, WeaponTreeAreaOfEffectIfLowIntelligence1) · 힘이 100 미만이면 두 배 피해, 민첩이 100 미만이면 이동 속도, 지능이 100 미만이면 범위를 → 얻는다. 장비의 능력치 보너스를 오히려 피하게 한다
- 가장 낮은 능력치로 피해 (Crucible 속성, WeaponTreeAddedChaosPerLowestAttribute) · 세 능력치 가운데 제일 낮은 값 10마다 → 카오스 피해가 붙는다. 고르게 올려야 이득이다
- 빛 반경이 체력 재생이 된다 (Viscera 속성, Greater Templar Skull) · 시야를 넓히는 능력의 증감이 → 일부 비율로 체력 재생 속도에도 적용된다
- 마나 재생이 보호막 재충전에도 (Viscera 속성, Witch's Head) · 마나 재생을 올린 만큼의 일부가 → 보호막 재충전 속도에도 듣는다
- 묶인 마나로 방어도 (Viscera 속성, Enslaver's Head) · 예약된 마나 100마다 → 방어도가 오른다
- 내 저항을 소환수에게 (Viscera 속성, Incarnation of Dread's Head) · 내 저항의 일부만큼 → 소환수의 저항이 더해진다
- 소환수 수만큼 내 피해 (Viscera 속성, Spider Queen's Head) · 거느린 소환수가 많을수록 → 내 피해가 상한까지 오른다
- 쏜 투사체 수만큼 피해 (Viscera 속성, Greater Construct's Head) · 한 번에 만든 투사체가 많을수록 → 투사체마다 피해가 커진다
- 레벨만큼 덜 맞기 (Viscera 속성, Greater Hollowed Skull) · 내 레벨 1마다 → 맞는 물리 피해가 1씩 줄어든다
- 권능 충전마다 카오스 피해 (Viscera 속성, Greater Templar Banner) · 권능 충전을 하나 들 때마다 → 번개 피해의 일부를 카오스로 더 준다
- 모자란 체력만큼 빨라지는 회복 (Viscera 속성, Greater Aristocrat's Torso) · 체력이 5% 비어 있을 때마다 → 회복 속도가 오른다. 다칠수록 빨리 낫는다
- 상태이상 종류마다 더 아픈 적 (Viscera 속성, Nightmarish Core of the Unbreakable) · 한 적에게 여러 종류의 상태이상을 걸수록 → 그 적이 피해를 더 받는다
- 내게 걸린 저주만큼 피해 (Viscera 속성, Greater Terrifying Maw) · 내가 저주에 많이 걸릴수록 → 피해가 커진다. 작은 조각은 거꾸로 저주를 약하게 받는 능력이다
- 스킬마다 뜻밖의 능력치로 세지기 (Crucible 속성, WeaponTreeSkillTectonicSlamInfernalBlow2H, WeaponTreeSkillVolatileDeadCremation2H, WeaponTreeSkillBarrageFrenzy, WeaponTreeSkillViperStrikePestilentStrike2H) · 두 근접 스킬은 방어도로, 두 시체 주문은 민첩으로, 활 스킬은 인내 충전으로, 독 근접 스킬은 광분 충전으로 → 피해, 저항 관통, 치명타를 얻는다. 원래 어울리지 않던 능력치를 모으게 한다
- 번개 주문에 마나 비용만큼 냉기 (Crucible 속성, WeaponTreeSkillArcCracklingLance2H) · 두 번개 주문의 비용이 오르는 대신 → 비용에 비례한 냉기 피해가 붙는다. 낼 수 있는 최대치를 넘는 비용에는 붙지 않는다
- 소환수 피해를 1.5배로 받는 공격 (Crucible 속성, WeaponTreeSkillDominatingBlowAbsolution) · 적을 때려 소환수를 만드는 두 스킬은 → 소환수 피해를 올린 만큼의 150%를 자기 피해로도 받는다

## 6. 위치나 움직임이 결과를 바꾼다

검색어: 이동 중, 정지 중, 거리, 주위 적, 왼손 오른손

- 움직일 때와 멈췄을 때의 방어 (타락 아이템 속성, V2AddedArmourWhileStationaryCorrupted, V2AddedEvasionWhileMovingCorrupted) · 멈춰 있으면 방어도나 물리 감소를, 움직이면 회피, 재생, 주문 억제를 → 얻는다. 같은 자리에 붙는 두 속성이 서로 다른 움직임을 권한다
- 가까운 적의 저항 깎기 (Delve 속성, Enemies within 6 metres) · 내 주위에 들어온 적은 → 저항이 낮아진다. 붙어서 싸울 이유를 준다
- 이동 벌칙 무시 (Delve 속성, Ignore all Movement Penalties from Armour) · 무거운 갑옷이 주는 이동 속도 감소를 → 없던 일로 한다
- 움직이는 동안만 면역 (Delve 속성, Cannot be Shocked or Ignited while moving, Cannot be Chilled or Frozen while moving) · 움직이고 있을 때는 → 정해진 상태이상에 걸리지 않는다. 멈추는 순간이 약점이 된다
- 주위 적 실명 (Redeemer 속성, Enemies within 3.5 metres are Blinded) · 가까이 온 적은 → 앞을 못 보는 상태가 되어 공격이 자주 빗나간다
- 주위 적의 수만큼 빨라지기 (Essence 속성, increased Attack and Cast Speed for each Enemy within 6 metres) · 가까운 적이 많을수록 → 속도가 오르되 상한이 있다. 포위당하는 편이 이득이다
- 정신착란 안개를 두르기 (Trickster's 속성, You are affected by Delirium Fog) · 이 장비를 입으면 → 원래 리그의 거울을 건드려야 생기는 안개 효과를 늘 받는다
- 처치하거나 맞히면 유령처럼 통과 (Elder·of Phasing 속성, chance to gain Phasing on Kill, Gain Phasing on Hit with this weapon) · 적을 죽이거나 맞히면 → 잠시 적의 몸을 뚫고 지나갈 수 있다
- 치명타를 내면 종적 감추기 (Redeemer 속성, chance to gain Elusive on Critical Strike) · 치명타를 내면 → 시간이 갈수록 약해지는 회피·속도 버프를 얻는다
- 멈춰 있는 동안 4초마다 인내 충전 (Elder·Foulborn 속성, Gain an Endurance Charge every 4 seconds while Stationary) · 서 있기만 해도 → 방어 충전이 쌓인다. 변종은 매초 쌓인다
- 멈추면 신성한 땅 (Crusader 속성, You have Consecrated Ground around you while stationary) · 움직이지 않으면 발밑에 → 이로운 땅이 깔린다. 승급판은 떠난 뒤에도 1초 동안 효과가 남는다
- 나쁜 바닥을 밟으면 빨라진다 (Essence 속성, increased Movement speed while on Burning, Chilled or Shocked ground) · 해로운 땅을 밟는 동안 → 이동 속도가 오른다. 피할 곳이 지름길이 된다
- 다섯에게 둘러싸였을 때 막기 (Elder 속성, Chance to Block Attack Damage if there are at least 5 Enemies within 6 metres) · 가까이에 적이 다섯 이상이면 → 막기 확률이 오른다. 주위 적 수만큼 이동 속도가 붙는 Essence 속성도 있다
- 양손과 보조손에 따른 능력 (Foulborn 속성, increased maximum Mana per 18 Strength when in Main Hand, increased maximum Energy Shield per 25 Strength when in Off Hand) · 같은 무기를 주 손에 들면 마나, 보조 손에 들면 보호막이 → 힘에 비례해 오른다
- 아군 다섯이 모이면 (Charm 속성 Guardian's) · 가까이에 아군이 다섯 이상이면 → 모두가 빨라진다. 소환수도 머릿수가 된다
- 가까운 적을 얼리는 몸 (Charm 속성 of the Occultist) · 내 주위에 들어온 적은 → 때리지 않아도 느려진다
- 바로 옆 적마다 공격 속도 (장막 속성, increased Attack Speed per Enemy in Close Range) · 가까운 적이 많을수록 → 공격이 빨라진다
- 표식 찍힌 적에게서 터지는 주문 (Runegraft of the Novamark) · 원래 내 몸에서 퍼지는 원형 주문이 → 표식을 새긴 적의 자리에서 터진다. 멀리서도 근거리 주문을 쓴다
- 내 몸 대신 겨눈 자리에서 터지기 (Crucible 속성, WeaponTreeSkillVoltaxicBurstDischarge) · 원래 나를 중심으로 터지던 두 주문이 → 겨눈 곳에서 터진다
- 밀어내기를 끌어당기기로 (Crucible 속성, WeaponTreeSkillCycloneSweep) · 회전 공격과 휩쓸기가 적을 밀치되 → 방향이 뒤집혀 내 쪽으로 끌려온다. 주위를 도는 동안 적이 모인다
- 순간이동하면 냉기 폭탄이 커진다 (Crucible 속성, WeaponTreeSkillFrostBombOrbofStorms2H) · 냉기 순간이동 주문을 쓰면 깔아 둔 냉기 폭탄의 범위가 커지고 → 번개 구체 곁에서 집중 스킬을 쓰면 번개가 더 자주 친다. 설치물 사이를 옮겨 다니게 한다

## 7. 투사체가 날아가는 길에 규칙이 있다

검색어: 관통, 연쇄, 갈래, 되돌아옴, 거리 비례

- 관통할수록 세지는 투사체 (타락 아이템 속성, V2IncreasedProjectileDamageForEachPierceCorrupted) · 투사체가 적을 하나 뚫을 때마다 → 피해가 커진다. 표적을 줄 뒤쪽에 두게 된다
- 연쇄할수록 세지는 투사체 (타락 아이템 속성, V2IncreasedProjectileDamageForEachChainCorrupted) · 다른 적으로 튈 때마다 → 피해가 커진다
- 추가 투사체, 화살 연쇄와 관통 (타락 아이템 속성, V2AdditionalProjectilesCorrupted, V2AdditionalChainCorrupted) · 장비 하나로 → 투사체 수, 연쇄 횟수, 관통 수가 하나씩 늘어난다
- 추가 근접 표적 (Eldritch 내재 속성, Non-Vaal Strike Skills target 2 additional nearby Enemies) · 한 명만 때리는 근접 스킬이 → 주변의 다른 적도 함께 때린다
- 가까운 표적에게는 끝없이 튀는 투사체 (Essence 속성, Projectiles can Chain from any number of additional targets in Close Range) · 가까운 거리의 적을 맞고 튈 때는 → 연쇄 횟수가 줄지 않는다. 붙어서 쏘면 적 무리 안에서 오래 튄다
- 붙어 있지 않을 때 센 화살 (Foulborn 속성, 50% more Damage with Arrow Hits not at Close Range) · 가까운 거리가 아니면 → 화살 피해가 절반 더 붙는다. 거리를 벌리게 한다
- 가까운 적은 모두 뚫는 투사체 (Foulborn 속성, Projectiles Pierce all Targets within 3.5 metres) · 쏜 자리 근처의 적은 → 횟수 제한 없이 뚫고 지나간다
- 멀리 갈수록 세지는 투사체 (Charm 속성 Deadeye's, Projectiles gain Damage as they travel farther) · 날아간 거리가 길수록 → 피해가 상한까지 커진다. 표적과 거리를 두게 된다
- 벽에 튀는 투사체 (Charm 속성 Deadeye's, chance to be able to Chain when colliding with terrain) · 벽이나 지형에 부딪히면 확률로 → 사라지지 않고 튕겨 다른 적을 노린다
- 흩어지지 않는 연사 (Charm 속성 Deadeye's, Projectile Barrages have no spread) · 투사체를 줄지어 쏘는 연사가 → 퍼지지 않고 한 줄로 날아간다
- 화살 하나만 쏠 때 넓어진다 (용병 속성, 30% more Area of Effect with Bow Attacks that fire a single Projectile) · 활 공격이 화살을 하나만 쏘면 → 범위가 곱으로 커진다. 투사체 수를 늘리지 않을 이유가 된다
- 멀리 갈수록 세지는 꿰뚫기 (용병 속성, Projectiles gain Impale effect as they travel farther) · 투사체가 멀리 날수록 → 남기는 꿰뚫기가 커진다
- 투사체 속도가 제각각 (용병 속성, between 50% more and 50% less Projectile Speed at random) · 근접 무기 공격이 만드는 투사체마다 → 속도가 무작위로 달라진다
- 갈라지고 돌아오는 투사체 (Scourge 속성, Projectiles Split towards +1 targets, Attack Projectiles Return to you) · 투사체가 → 추가 표적 쪽으로 갈라지거나 나에게 되돌아오며 다시 맞힌다
- 투사체를 하나로 줄이고 튀게 하기 (Runegraft of Refraction) · 투사체를 하나만 쏘게 되는 대신 → 한 번 더 튀고 갈래까지 친다
- 코앞에서 센 투사체 (Keystone Tattoo 속성, more Damage to targets at the start of their movement) · 날아가기 시작한 직후에 맞히면 피해가 크고 → 멀리 날수록 약해진다. 활을 들고 달라붙게 한다
- 불벽을 지나면 갈라지는 연사 (Crucible 속성, WeaponTreeSkillBlazingSalvoFlameWall) · 불꽃 연사의 투사체가 내가 세운 불의 벽을 통과하면 → 둘로 갈라진다. 두 스킬을 겹쳐 놓게 한다
- 투사체 수 보너스를 끄고 범위를 세 배로 (Crucible 속성, WeaponTreeSkillFireballRollingMagma2H) · 두 화염 주문은 투사체 수를 늘리는 효과를 받지 않는 대신 → 폭발 범위가 세 배가 된다
- 둥글게 쏘고 되돌아오기 (Crucible 속성, WeaponTreeSkillIceSpearBallLightning) · 두 주문의 투사체가 사방으로 퍼졌다가 → 나에게 돌아온다. 적 한가운데 서게 한다
- 느리고 많은 투사체 (Crucible 속성, WeaponTreeSkillEssenceDrainSoulrend2H) · 투사체 속도가 반이 되는 대신 → 네 개를 더 쏜다
- 뚫거나 갈라지거나 튀거나 (Viscera 속성, Greater Skeletal Tail) · 투사체가 셋 가운데 무엇을 한 번 더 할지 → 무작위로 정해진다
- 갈라진 뒤에는 모두 뚫기 (Viscera 속성, Hydra's Head) · 화살이 한 번 갈라지고 나면 → 그 뒤로는 만나는 적을 전부 뚫는다. 첫 표적과의 거리가 중요해진다
- 튄 투사체만 카오스 피해 (Viscera 속성, Eradicator's Head) · 다른 적에게 한 번 튄 투사체는 → 카오스 피해를 더 준다

## 8. 시간이 지나야 바뀌거나 땅에 남는다

검색어: 주기, 간격, 집중, 바닥 효과, 지속 시간

- 정해진 간격의 충전 (Eldritch 내재 속성, Gain a Frenzy Charge every 13 seconds) · 아무것도 하지 않아도 몇 초마다 → 충전을 하나 얻는다. 최고 보스 앞에서는 간격이 크게 짧아진다
- 걸어간 자리에 바닥 효과 (Eldritch 내재 속성, Drops Scorched Ground while moving, Sapped Ground, Brittle Ground) · 움직이면 지나간 자리에 → 적의 저항을 깎거나, 적의 피해를 줄이거나, 적이 치명타에 약해지는 땅이 남는다. 적을 내 발자국 위로 끌게 된다
- 주기적으로 켜지는 속성 지대 (Hunter 속성, Shocking Conflux for 3 seconds every 8 seconds) · 8초마다 3초 동안 → 내가 주는 피해가 종류와 상관없이 감전을 건다. 그 짧은 시간에 큰 공격을 맞추게 된다
- 지나간 자리가 불탄다 (Essence 속성, Drops Burning Ground while moving) · 움직이면 → 몇 초 동안 큰 화염 피해를 주는 땅이 남는다. 달리는 것이 공격이 된다
- 4초마다 몰아서 회복 (Hunter 속성, Every 4 seconds, Regenerate 15% of Life over one second) · 늘 조금씩 차지 않고 4초에 한 번씩 1초 동안 → 큰 몫을 회복한다. 회복이 오는 때를 버티게 된다
- 신성한 땅 대신 불경한 땅 (Foulborn 속성, Create Profane Ground instead of Consecrated Ground) · 이로운 땅을 만들던 효과가 → 다른 종류의 땅을 만든다
- 4초마다 해로운 효과 씻기 (Charm 속성 of the Guardian) · 4초에 한 번 → 저주와 상태이상이 모두 사라진다
- 집중 스킬에 얹는 폭발 구간 (제작대 속성, while Focused) · 집중 스킬을 누르면 잠시 동안만 → 운 좋은 치명타, 두 배 피해, 속도, 상태이상 면역, 추가 물리 감소 가운데 장비가 정한 효과가 켜진다. 짧은 창에 큰 공격을 모으게 된다
- 세 번에 한 번 반드시 치명타 (용병 속성, Your Travel Skills Critically Strike once every 3 uses) · 이동 스킬을 세 번 쓸 때마다 한 번은 → 치명타가 된다. 확률 대신 횟수로 세게 한다
- 맞으면 신성한 땅 (Scourge 속성, Create Consecrated Ground when Hit) · 맞으면 발밑에 → 이로운 땅이 8초 동안 깔린다
- 버프는 느리게, 디버프는 빠르게 (Runegraft of the Warp) · 내게 걸린 이로운 효과는 오래가고 → 해로운 효과는 빨리 끝난다
- 처음 2초는 커지는 은신 (Runegraft of the Agile) · 원래 얻자마자 약해지는 종적 감추기 버프가 → 처음 2초 동안은 오히려 세진다
- 녹아 가는 시간만큼 세지는 지속 피해 (Crucible 속성, WeaponTreeSkillWaveofConviction2H) · 퍼져 나가는 파도의 지속 시간이 0.1초 지날 때마다 → 지속 피해 배율이 오른다. 늦게 맞은 적이 더 아프다
- 신성한 땅의 넓이와 세기 바꾸기 (Crucible 속성, WeaponTreeConsecratedGroundEffectConsecratedGroundArea1) · 이로운 땅이 반으로 좁아지는 대신 → 효과가 커진다. 땅 위에서 원소 상태이상을 전부 피하는 대신 효과가 반이 되는 줄도 있다
- 누를수록 넓어지는 지속 지대 (Crucible 속성, WeaponTreeSkillBlightWither2H) · 두 집중 스킬을 누르고 있는 1초마다 → 범위가 크게 넓어지고 상한이 있다
- 4초마다 허공의 소환물 (Viscera 속성, Incarnation of Fear's Head) · 아무것도 하지 않아도 4초마다 → 소환물이 하나 나온다
- 끝나면 한 번 더 쏟아지는 비 (Crucible 속성, WeaponTreeSkillFirestormBladefall) · 하늘에서 떨어지는 두 주문이 끝날 때 확률로 → 같은 자리에 다시 쏟아진다

## 9. 조건이 맞을 때만 켜진다

검색어: 최근에, 상황 조건, 보스전, 낮은 체력, 가득 찬 체력

- 출혈 중인 적에게만 붙는 추가 피해 (Delve 속성, against Bleeding Enemies) · 피를 흘리는 적을 맞히면 → 물리 피해가 더해진다
- 최근에 적을 맞혔다면 (Delve 속성, if you've Hit an Enemy Recently) · 조금 전에 적을 맞힌 상태면 → 방어도, 회피, 이동 속도, 공격 속도, 마나와 에너지 보호막 재생 가운데 하나를 얻는다. 계속 때리고 있어야 방어 능력까지 유지된다
- 체력이 가득할 때의 보너스 (Delve 속성, when on Full Life) · 체력이 꽉 차 있으면 → 피해나 회피가 크게 오른다. 한 대만 맞아도 꺼진다
- 고유 몬스터가 가까이 있을 때 (Eldritch 내재 속성, While a Unique Enemy is in your Presence) · 근처에 고유 등급 적이 있는 동안 → 같은 속성이 평소보다 센 값으로 바뀐다. 잡몹을 쓸 때와 보스전의 장비 성능이 달라진다
- 최상위 보스 앞에서만 센 속성 (Eldritch 내재 속성, While a Pinnacle Atlas Boss is in your Presence) · 게임 끝의 최고 보스가 근처에 있을 때 → 가장 큰 값이 된다. 조건이 좁을수록 값이 크다는 한 줄기 규칙이 모든 속성에 걸려 있다
- 충전 하나마다 피해 (Eldritch 내재 속성, increased Damage per Frenzy Charge, Mana Regeneration Rate per Power Charge) · 들고 있는 충전 수만큼 → 피해나 마나 재생이 오른다. 충전을 쓰지 않고 쥐고 있을 이유가 된다
- 최근에 막았다면 (Essence·Elder 속성, if you've Blocked Recently) · 방금 막기에 성공했다면 → 추가 화염 피해, 큰 방어도, 더 높은 막기 확률 가운데 하나를 얻는다. 막기가 다음 막기를 부른다
- 최근에 처치했다면 (Hunter·Redeemer·Shaper 속성, if you've Killed Recently) · 방금 적을 죽였다면 → 범위, 시전 속도, 치명타가 크게 오른다. 잡몹을 쓸 때 강하고 보스전에서 꺼진다
- 최근에 치명타를 냈다면 (Redeemer 속성, if you've dealt a Critical Strike Recently) · 치명타를 낸 뒤 잠시 → 화염 피해가 더해진다
- 상태이상에 걸린 적에게 추가 피해 (Shaper·Warlord·Elder 속성, against Chilled or Frozen Enemies, against Poisoned Enemies) · 적이 얼거나 불타거나 중독되거나 눈이 멀었으면 → 추가 피해나 큰 치명타 확률을 얻는다. 상태이상 하나를 먼저 거는 순서가 생긴다
- 최근에 맞지 않았다면 이동 속도 (Matatl 속성, if you haven't been Hit Recently) · 한동안 맞지 않으면 → 더 빨라진다
- 최근에 맞은 종류를 다시 피하기 (Redeemer 속성, chance to avoid Projectiles if you've taken Projectile Damage Recently, Chance to Block Spell Damage if you were Damaged by a Hit Recently) · 투사체나 타격에 한 번 당하면 → 잠시 동안 같은 위험을 더 잘 넘긴다. 연속으로 맞아 죽는 일을 줄인다
- 흡수하는 동안 피해 (Crusader 속성, increased Damage while Leeching) · 체력을 빨아들이는 중이면 → 피해가 커진다
- 마나가 넉넉하면 공격 속도 (Elevated Hunter 속성, increased Attack Speed while not on Low Mana) · 마나가 바닥나지 않았으면 → 공격이 빨라진다. 같은 줄이 맞힐 때마다 마나도 준다
- 낮은 체력일 때 주문 막기 (Essence 속성, Chance to Block Spell Damage while on Low Life) · 체력이 적은 상태면 → 주문을 더 자주 막는다
- 풀 체력인 적에게 큰 치명타 (Shaper 속성, Critical Strike Multiplier against Enemies that are on Full Life) · 아직 멀쩡한 적을 때리면 → 치명타 피해가 커진다. 첫 타격에 힘을 싣게 한다
- 최근에 치명타가 없었다면 (Elder·Shaper 속성, if you haven't dealt a Critical Strike Recently) · 한동안 치명타를 못 냈다면 → 치명타 확률이나 피해가 크게 오른다. 다음 한 방이 터지도록 밀어 준다
- 최근에 처치하지 못했다면 회복 (Elevated 영향력 속성, increased Life Recovery Rate if you haven't Killed Recently) · 같은 줄 앞쪽은 처치할 때 체력 회복, 뒤쪽은 처치가 없을 때 회복 속도를 준다 → 잡몹전과 보스전을 한 줄로 함께 챙긴다
- 당한 상태이상이 힘이 된다 (Elevated Crusader 속성, increased Damage if you've been Ignited Recently, increased Critical Strike Chance if you've been Shocked Recently, reduced Damage taken if you've been Frozen Recently) · 최근에 불타거나 감전되거나 얼었다면 → 피해, 치명타, 받는 피해 감소를 얻는다. 같은 줄이 그 상태이상을 짧게 만들어 준다
- 최근에 기절시켰다면 (Elder·Redeemer 속성, if you have Stunned an Enemy Recently) · 적을 기절시킨 뒤 → 범위가 넓어지거나 두 배 피해가 가끔 터진다
- 처형했다면 범위 (Elevated Conquest 속성, increased Area of Effect if you've dealt a Culling Strike Recently) · 체력이 바닥난 적을 처형하면 → 한동안 범위가 넓어진다. 마무리가 다음 공격을 키운다
- 불타는 동안 근접 피해 (Soultorched 속성, more Melee Damage while Burning) · 내가 불타고 있으면 → 근접 피해가 곱으로 커진다. 일부러 불을 지고 싸우게 한다
- 감전된 적을 죽인 수만큼 번개 피해 (Esh 속성, Lightning Damage for each Shocked Enemy you've Killed Recently) · 최근에 감전된 적을 많이 죽였을수록 → 번개 피해가 쌓인다. 무리를 쓸수록 강해지고 멈추면 사라진다
- 불타거나 언 동안의 이득 (Foulborn 속성, Action Speed cannot be modified to below Base Value while Ignited, Damage taken while Frozen Recouped as Life) · 불타는 동안에는 느려지지 않고, 언 동안 받은 피해는 일부가 체력으로 돌아온다 → 상태이상 하나가 다른 위험의 방패가 된다
- 충전이 가득하면 점화 면역 (Foulborn 속성, Cannot be Ignited while at maximum Endurance Charges) · 인내 충전이 최대인 동안 → 불붙지 않는다. 충전을 쓰지 않고 들고 있게 된다
- 최근에 억제하지 못했다면 더 강하게 억제 (Foulborn 속성, Prevent +35% of Suppressed Spell Damage if you have not Suppressed Spell Damage Recently) · 한동안 주문을 억제하지 않았다면 → 다음 억제가 훨씬 많이 막는다. 띄엄띄엄 오는 큰 주문에 강하고 연타에 약하다
- 죽어 있는 동안 피해 증가 (타락 보석 속성, increased Damage while Dead) · 내가 쓰러져 있는 동안 → 남아서 이어지는 피해가 커진다. 죽은 뒤에도 토템이나 지속 피해가 남는 게임이라 성립하는 농담 같은 줄이다
- 최근에 소환수를 썼다면 (심연 보석 속성 of Authority) · 소환수 스킬을 방금 썼다면 → 소환수의 피해가 커진다. 소환한 뒤 방치하지 않고 계속 누르게 한다
- 최근에 소환수가 죽었다면 (심연 보석 속성 of Retaliation, if a Minion has been Killed Recently) · 내 소환수가 방금 죽었다면 → 시전 속도가 빨라진다. 손실이 보상으로 돌아온다
- 최근에 처치하지 못했다면 (심연 보석 속성, of the Inquisitor, of the Guardian, of the Deadeye) · 한동안 아무도 죽이지 못했다면 → 저항 관통, 방어도, 명중이 오른다. 잡몹 없는 보스전용 조건이다. 처치했을 때 이동 속도와 피해를 주는 반대편 줄도 있다
- 한동안 안 맞았다면 (심연 보석 속성, of Momentum, of Confidence) · 최근에 피해를 받지 않았다면 → 이동 속도나 물리 피해 감소가 붙는다. 무사할수록 더 튼튼해진다
- 어떤 몬스터에게만 센 보석 (심연 보석 속성, against Abyssal Monsters) · 심연에서 나온 몬스터를 상대할 때만 → 피해나 방어가 오른다
- 신성한 땅 위에서 저주 약화 (심연 보석 속성 of the Sanctum) · 이로운 땅을 밟고 있으면 → 나에게 걸린 저주가 약해진다
- 종적을 감춘 동안의 보호 (심연·Charm 보석 속성, of Escape, of the Assassin) · 점점 약해지는 회피 버프가 켜져 있으면 → 상태이상을 피하거나 치명타의 추가 피해를 받지 않는다
- 20초 안에 막았다면 방어 무시 (Charm 속성 Gladiator's) · 한 번이라도 막은 뒤 20초 동안 → 내 타격이 적의 물리 피해 감소를 무시한다
- 분노 25 이상이면 기절 면역 (Charm 속성 of the Berserker) · 분노를 일정량 유지하는 동안 → 기절하지 않는다
- 강한 적이 가까이 있으면 (제작대 속성, while a Rare or Unique Enemy is within 6 metres) · 희귀나 고유 적이 곁에 있는 동안 → 치명타 피해, 공격 속도, 보호막 재생이 오른다
- 최근에 얼려 부쉈다면 (제작대 속성, if you've Shattered an Enemy Recently) · 언 적을 산산조각 냈다면 → 치명타 피해가 커진다
- 보호막 재충전이 시작됐다면 치명타 방어 (장막 속성, Take no Extra Damage from Critical Strikes if Energy Shield Recharge started Recently) · 보호막이 최근에 다시 차기 시작했다면 → 치명타의 추가 피해를 받지 않는다. 잠깐 물러나는 것이 방어가 된다
- 최근에 지뢰를 터뜨렸다면 재생 (장막 속성, if you've Detonated a Mine Recently) · 지뢰를 터뜨린 뒤 잠시 → 체력이 저절로 찬다
- 감전된 채 싼 번개 스킬 (용병 속성, less Mana cost of Lightning Skills while Shocked) · 내가 감전돼 있으면 → 번개 스킬 비용이 크게 준다
- 갓 나온 소환수의 치명타 (용병 속성, Minions created Recently have increased Critical Hit Chance) · 방금 만든 소환수는 → 치명타를 훨씬 자주 낸다. 오래 두기보다 계속 새로 부르게 한다
- 체력이 낮을 때 센 주문 (Keystone Tattoo 속성, 30% more Spell Damage when on Low Life) · 체력이 낮은 동안 → 주문 피해가 곱으로 오른다. 일부러 체력을 묶어 두고 보호막으로 버티게 한다
- 나보다 멀쩡한 적에게 세게 (Runegraft of the Combatant) · 적의 남은 체력 비율이 내 비율보다 높으면 → 공격 피해가 커진다. 내가 다칠수록 조건이 쉽게 맞는다
- 같은 병을 앓을 때 세진다 (Runegraft of Suffering) · 내가 점화, 중독, 출혈에 걸려 있으면 → 적에게 건 같은 상태이상의 피해가 커진다. 스스로 병을 지고 싸우게 한다
- 많이 죽인 뒤에만 넓은 범위 (Crucible 속성, WeaponTreeAreaOfEffectIfKilledRecentlyReducedAreaOfEffect1, WeaponTreeAreaOfEffectReducedAreaOfEffectIfKilledRecently2) · 평소에는 범위가 좁고 최근에 다섯 이상 죽이면 크게 넓어진다 → 거꾸로 평소에 넓고 죽인 뒤에 좁아지는 판본도 있다
- 낮은 체력에서만 켜지는 버팀 (Crucible 속성, WeaponTreeCannotBeStunnedOnLowLifeDamageTakenOnLowLife2, WeaponTreeElusiveOnLowLifeReducedElusiveEffect2) · 체력이 낮으면 기절하지 않거나 종적을 감추는 버프가 켜지는 대신 → 그때 받는 피해가 조금 늘거나 버프가 약해진다
- 내가 불타거나 피 흘리거나 중독됐을 때 센 지속 피해 (Viscera 속성, Greater Flesh-fused Lantern, Greater Heretical Tome, Greater Diseased Wing) · 내가 그 상태이상에 걸려 있으면 → 같은 속성의 지속 피해 배율이 크게 오른다
- 눈이 먼 동안 피해 (Viscera 속성, Desert Queen's Crown) · 내가 실명한 동안 → 피해가 커진다. 큰 조각은 모래 자세로 눈을 멀게 한 적이 더 아프게 한다
- 불타면 행동이 빨라진다 (Viscera 속성, Primate Foot) · 내가 불타고 있으면 → 이동이나 모든 행동이 빨라진다
- 불타는 땅 위의 공격수 (Viscera 속성, Greater Voidbearer's Leg) · 타는 땅을 밟고 있으면 → 피해가 크게 오른다
- 최근에 이동 스킬을 썼다면 (Viscera 속성, Skeleton Wheel, Constrictor's Head) · 이동 스킬을 쓴 직후 → 속도가 오르거나 투사체를 하나 더 쏜다. 싸우는 중에도 계속 움직이게 한다
- 최근에 맞았다면 투사체 하나 더 (Viscera 속성, Constrictor's Head) · 방금 맞았다면 → 스킬이 투사체를 하나 더 쏜다
- 최근에 소환수 스킬을 썼다면 달려드는 소환수 (Viscera 속성, Overseer's Whip) · 소환수 스킬을 쓴 직후에만 → 소환수가 빨라지거나 스스로 적에게 달려든다. 버튼이 돌격 명령이 된다
- 체력을 내는 스킬에만 보너스 (Viscera 속성, Corrupted Carapace) · 비용이 체력인 스킬은 → 피해가 커지거나 가끔 두 배로 친다
- 종족을 가리는 피해 (Viscera 속성, Noble's Head, Greater Poacher's Leg) · 언데드나 야수를 상대할 때만 → 피해가 커진다. 큰 조각은 체력이 15% 이하인 언데드를 바로 죽인다

## 10. 쌓고 쓰는 자원을 다룬다

검색어: 충전, 마나, 분노, 영혼, 최소 충전, 회복

- 최소 충전 (타락 아이템 속성, +1 to Minimum Endurance Charges) · 충전을 다 쓰거나 시간이 지나도 → 정해진 수 아래로는 내려가지 않는다. 모으지 않아도 바닥이 보장된다
- 마나를 쓰면 충전 (타락 아이템 속성, V2GainFrenzyChargeAfterSpending200ManaCorrupted) · 쓴 마나의 합이 정해진 양에 이를 때마다 → 광분 충전을 얻는다. 비싼 스킬이 충전 수단이 된다
- 충전을 얻는 조건들 (타락 아이템 속성, power charge on crit, frenzy charge on kill, endurance charge on stun) · 치명타는 권능, 처치는 광분, 기절은 인내 충전을 → 확률로 준다. 충전마다 어울리는 행동이 다르다
- Vaal 스킬의 영혼 할인 (Delve 속성, Non-Aura Vaal Skills require reduced Souls) · 적을 죽여 모은 영혼으로 쓰는 강력한 스킬이 → 더 적은 영혼으로 준비된다
- 영혼을 하나 더 (Delve 속성, chance to gain an additional Vaal Soul on Kill) · 적을 죽일 때 → 확률로 Vaal 스킬에 쓰는 영혼을 하나 더 얻는다
- 맞으면 광분 충전 (Delve 속성, chance to gain a Frenzy Charge when Hit) · 적에게 맞으면 → 공격 쪽 충전을 얻는다
- 충전마다 체력 재생과 명중 (Eldritch 내재 속성, Regenerate Life per second per Endurance Charge, Accuracy Rating per Frenzy Charge) · 든 충전 수만큼 → 충전 종류에 맞는 다른 능력이 오른다
- 맞히면 분노 (Eldritch 내재 속성, Gain Rage on Attack Hit) · 공격이 맞을 때마다 → 쌓일수록 공격이 강해지는 분노를 얻는다
- 막으면 충전이나 회복 (Shaper·Essence 속성, Gain an Endurance, Frenzy or Power charge when you Block, Recover Life when you Block) · 막기에 성공하면 → 무작위 충전을 얻거나 체력, 마나, 에너지 보호막을 되찾는다
- 플라스크 사용이 연금술사의 천재성 (Essence 속성, Gain Alchemist's Genius when you use a Flask) · 플라스크를 쓰면 → 플라스크 충전과 효과를 돕는 버프가 켜진다. 물약이 다음 물약을 돕는다
- 스킬 쓸 때 마나 도박 (Essence 속성, 10% chance to Recover 10% of Mana when you use a Skill, 10% chance to lose 10% of Mana) · 스킬을 쓸 때 열 번에 한 번꼴로 → 마나를 크게 되찾거나 크게 잃는다. 앞뒤가 뒤집힌 두 속성이 따로 있다
- 충전이 한 번에 가득 (Elevated Warlord 속성, instead gain up to your maximum number of Power Charges) · 충전을 얻을 때 낮은 확률로 → 하나가 아니라 최대치까지 한꺼번에 찬다
- 치명타로 플라스크 충전 (Hunter 속성, Gain a Flask Charge when you deal a Critical Strike) · 치명타를 낼 때마다 → 플라스크 충전이 찬다. 때리는 동안 물약이 유지된다
- 언 적을 죽이면 권능 충전 (of Tul·Foulborn 속성, Power Charge on Killing a Frozen Enemy) · 얼어 있는 적을 죽이면 → 권능 충전을 얻는다
- 처치한 희귀 몬스터의 능력 훔치기 (Warlord·Viscera 속성, When you Kill a Rare Monster, chance to gain one of its Modifiers) · 희귀 몬스터를 죽이면 확률로 → 그 몬스터가 가진 속성 하나를 10초 동안 내가 쓴다. 어떤 적을 먼저 잡을지 신경 쓰게 된다
- 최근에 맞았다면 매초 인내 충전 (Warlord 속성, Gain 1 Endurance Charge every second if you've been Hit Recently) · 맞고 있는 동안 매초 → 방어 충전이 쌓인다
- 되돌리기를 보호막으로 (Foulborn 속성, Recoup Energy Shield instead of Life) · 받은 피해가 체력으로 돌아오던 효과가 → 에너지 보호막으로 돌아온다
- 가득 차면 전부 잃는 권능 충전 (Foulborn 속성, Lose all Power Charges on reaching Maximum Power Charges, Gain a Power Charge every Second if you haven't lost Power Charges Recently) · 최근에 잃지 않았으면 매초 하나씩 쌓이고 최대에 닿으면 → 모두 사라진다. 스스로 차고 비는 주기가 생긴다
- 피 흘리는 동안의 이득 (Foulborn 속성, Gain a Power Charge on Hit while Bleeding, Immune to Elemental Ailments while Bleeding, increased Armour while Bleeding) · 내가 출혈 중이면 → 충전, 원소 상태이상 면역, 방어도를 얻는다. 나쁜 상태를 일부러 유지하게 한다
- 마나를 많이 쓰면 비용 할인 (Foulborn 속성, 50% reduced Mana Cost of Skills for 2 seconds after Spending a total of 800 Mana) · 마나를 모두 합쳐 크게 쓰고 나면 → 2초 동안 비용이 절반이 된다. 비용을 깎지 않고 비용 효율을 올리는 판본도 있다
- 마나가 모자라도 활은 쏜다 (Foulborn 속성, Insufficient Mana doesn't prevent your Bow Attacks) · 마나가 부족해도 → 활 공격이 막히지 않는다
- 강한 적을 때려 영혼 먹기 (Foulborn 속성, Eat a Soul when you Hit a Rare or Unique Enemy) · 희귀나 고유 적을 맞히면 짧은 간격마다 → 쌓일수록 빨라지는 영혼을 얻는다. 원래 처치로 얻던 중첩을 보스전에서도 쌓는다
- 맞기 직전에 모자란 마나 채우기 (Foulborn 속성, Gain Missing Unreserved Mana before being Hit by an Enemy) · 적에게 맞기 직전 → 비어 있는 마나의 일부가 찬다. 많이 비었을수록 많이 찬다
- 스킬을 쓰면 보호막 재충전 시작 (Foulborn 속성, chance for Energy Shield Recharge to start when you use a Skill) · 원래 맞지 않고 기다려야 시작되는 보호막 재충전이 → 스킬을 쓸 때 확률로 바로 시작된다
- 분노가 늦게 식는다 (Foulborn 속성, Inherent Rage Loss starts 2 seconds later) · 싸움을 멈춰도 → 분노가 줄기 시작하는 때가 늦춰진다
- Vaal 스킬 뒤의 폭주 (Foulborn 속성, You gain Adrenaline for 3 seconds on using a Vaal Skill) · 영혼을 써서 Vaal 스킬을 쓰면 → 3초 동안 여러 능력이 크게 오른다
- 쿨다운을 쓰지 않을 확률 (Graft 속성 of Chronomancy) · 이식 스킬이 나갈 때 4분의 1 확률로 → 쿨다운 사용 횟수가 줄지 않는다
- 넘친 피해를 체력으로 (Charm 속성 of the Slayer, Overkill Damage is Leeched as Life) · 적을 죽이고 남은 피해의 일부가 → 체력으로 돌아온다. 과잉 타격이 버려지지 않는다
- 가까운 적의 충전 막기 (Charm 속성 Guardian's, Enemies within 6 metres cannot gain Power, Frenzy or Endurance Charges) · 내 곁의 적은 → 충전을 얻지 못한다
- 분노가 적을 때 함성으로 채우기 (Charm 속성 Berserker's) · 분노가 25보다 적으면 함성을 지를 때 주위 적의 위세에 비례해 → 분노를 얻는다. 이미 많으면 얻지 못한다
- 집중하는 순간의 회복 (제작대 속성, Recover Mana and Energy Shield when you Focus, Minions Recover 100% of their Life when you Focus) · 집중을 누르는 순간 → 마나와 보호막이 크게 차거나 소환수 체력이 전부 찬다
- 영혼을 못 모으는 동안의 보상 (제작대 속성, during Soul Gain Prevention) · Vaal 스킬을 쓴 직후 영혼이 쌓이지 않는 동안 → 방어도, 속도, 다른 스킬 피해, 피해 회피를 얻는다. 빈 시간을 버는 시간으로 바꾼다
- 집중하는 동안 공짜 스킬 (장막 속성, Non-Aura Skills Cost no Mana or Life while Focused) · 집중이 켜진 동안 → 오라가 아닌 스킬은 비용이 없다
- 비용 일부를 체력으로 (장막 속성, Skills Cost Life instead of 3-5% of Mana Cost) · 마나 비용의 작은 몫을 → 체력으로 대신 낸다. 체력 비용이 있어야 켜지는 효과의 열쇠가 된다
- 바치지 않고도 받는 보상 (용병 속성, chance on Skill use to not Sacrifice Life but still gain benefits as though you had) · 체력을 바쳐 강해지는 스킬을 쓸 때 확률로 → 체력은 그대로인데 보상은 다 받는다
- 쿨다운을 건너뛸 확률 (Runegraft of Time) · 스킬을 쓸 때 다섯 번에 한 번꼴로 → 쿨다운을 소모하지 않는다
- 위기에서 완전 회복 도박 (Runegraft of the River) · 체력이 낮은 구간에 들어서는 순간 다섯 번에 한 번꼴로 → 체력이 가득 찬다
- 저절로 차는 영혼 (Runegraft of the Soulwick) · 적을 죽이지 않아도 매초 → Vaal 스킬용 영혼을 하나 얻는다
- 체력 물약으로 분노 (Runegraft of Fury) · 체력 플라스크를 쓰면 → 분노를 얻는다
- 보호막으로 마나를 대신 내기 (Keystone Tattoo 속성, Spend Energy Shield before Mana for Skill Mana Costs / Energy Shield protects Mana instead of Life) · 스킬 비용이 보호막에서 먼저 빠지고 보호막은 체력 대신 마나를 지킨다 → 방어막이 거대한 비용 통장이 된다. 재충전 속도는 절반이다
- 마나를 체력으로 태우기 (Keystone Tattoo 속성, Removes all Energy Shield / Sacrifice 20% of Mana per Second to Recover that much Life) · 보호막이 사라지는 대신 체력이 가득하지 않으면 → 매초 마나의 20%를 바쳐 그만큼 체력을 채운다. 다치면 스킬 쓸 마나가 말라 간다
- 충전 훔치기 (Crucible 속성, WeaponTreeStealChargesOnHit2h2) · 적을 맞히면 확률로 → 적이 가진 충전을 빼앗아 내 것으로 만든다
- 맞힐 때 체력과 마나를 맞바꾸기 (Crucible 속성, WeaponTreeLocalManaOnHitReducedLifeOnHit1, WeaponTreeLocalLifeOnHitReducedManaOnHit1) · 적을 맞힐 때마다 마나를 얻고 체력을 잃거나 → 체력을 얻고 마나를 잃는다
- 쿨다운을 다른 충전으로 넘기기 (Crucible 속성, WeaponTreeSkillVigilantStrikeFlickerStrike) · 충전을 내면 쿨다운을 건너뛰는 두 공격이 → 광분이나 인내 대신 권능 충전을 쓴다. 충전 종류가 다른 빌드에 문을 연다
- 무리 처치 수만큼 빨라지기 (Crucible 속성, WeaponTreeSkillChainHookShieldCharge) · 끊기지 않고 이어 죽인 수 10마다 → 두 스킬의 공격 속도가 오른다
- 쿨다운을 얻고 네 단계에서 시작 (Crucible 속성, WeaponTreeSkillFlameblastIncinerate2H) · 오래 모아야 세지는 두 화염 주문이 네 단계에서 시작하는 대신 → 쿨다운이 생기고 상태이상을 못 건다. 짧게 끊어 쓰는 스킬이 된다
- 강한 적을 마무리하면 영혼 먹기 (Crucible 속성, WeaponTreeSkillDoubleStrikeDualStrike2H) · 정해진 두 근접 스킬로 희귀나 고유 적을 마무리하면 → 20초 동안 처치마다 빨라지는 상태가 된다
- 확률로 체력 전부 회복 (Viscera 속성, Greater Severed Scythe-hand) · 적을 죽이면 스무 번에 한 번꼴로 → 체력이 가득 찬다
- 충전을 다른 충전으로 바꿔 받기 (Viscera 속성, Greater King Crab's Claw) · 인내 충전을 얻을 때 확률로 → 특별한 소금물 충전을 대신 얻는다
- 강한 적을 죽이면 신전이나 보스의 힘 (Viscera 속성, Greater Incarnation of Dread's Head, Elder's Head, Shaper's Head) · 희귀나 고유 적을 죽이면 → 무작위 신전 버프나 보스 이름이 붙은 강화가 잠시 켜진다
- 치명타로 맞힌 적마다 광분 충전 (Viscera 속성, Eater of Worlds' Head) · 치명타 한 번에 여러 적이 맞으면 → 적마다 따로 충전 기회를 굴린다
- 태우는 동안 차는 마나 (Crucible 속성, WeaponTreeSkillRighteousFireScorchingRay) · 몸에 두른 불이나 불 광선이 적에게 닿아 있는 동안 → 마나가 빠르게 찬다
- Vaal 스킬의 빈 시간 줄이기 (Crucible 속성, WeaponTreeSkillVolcanicFissureMoltenStrike2H) · 정해진 두 Vaal 스킬을 쓴 뒤 영혼을 못 모으는 시간이 → 5분의 1로 짧아진다
- 넘친 피해와 파편으로 회복 (Crucible 속성, WeaponTreeSkillHexblastDoomBlast2H, WeaponTreeSkillSplittingSteelLancingSteelShatteringSteel2H) · 저주를 터뜨리는 주문이 죽이고 남은 피해나 강철 스킬이 쓴 파편마다 → 체력이나 보호막이 찬다

## 11. 상태이상과 디버프의 규칙을 바꾼다

검색어: 점화, 감전, 빙결, 중독, 출혈, 노출, 전염

- 더 빨리 태우는 지속 피해 (Delve 속성, deal Damage Faster) · 출혈, 중독, 점화가 → 총 피해는 그대로 두고 더 짧은 시간에 들어간다. 적이 회복하거나 사라지기 전에 피해를 다 넣는다
- 두 배로 아픈 중독과 출혈 (Delve 속성, 60% chance to deal 100% more Damage) · 이 무기로 건 중독이나 출혈이 → 절반 넘는 확률로 두 배 피해를 낸다. 여러 번 걸어 볼수록 이득이 고르게 나온다
- 맞히면 저항 노출 (Eldritch 내재 속성, Inflict Fire Exposure on Hit) · 적을 맞히면 → 그 속성의 저항이 한동안 낮아진다
- 옮겨붙는 상태이상 (Eldritch 내재 속성, Ignites you inflict spread to other Enemies, Shocks you inflict spread) · 하나를 불태우거나 감전시키면 → 가까운 적에게도 같은 상태가 번진다. 한 마리만 세게 때려도 무리가 탄다
- 불 꺼뜨리기 (Eldritch 내재 속성, chance to Extinguish Enemies on Hit) · 불타는 적을 맞히면 → 점화가 꺼진다. 점화를 새로 걸 자리를 만들거나 다른 효과와 짝지어 쓴다
- 출혈을 악화시키기 (Eldritch 내재 속성, chance to Aggravate Bleeding on targets you Hit) · 피 흘리는 적을 때리면 → 적이 멈춰 있어도 움직일 때처럼 큰 출혈 피해를 받는다
- 불안과 저지, 절름발이 (Eldritch 내재 속성, Unnerve, Hinder, Maim) · 맞히면 확률로 → 주문 피해를 더 받게 하거나 발을 느리게 한다. 공격용과 주문용 디버프가 따로 있다
- 느리게 사라지는 시듦 (Eldritch 내재 속성, Withered you Inflict expires slower) · 카오스 피해를 더 받게 하는 중첩 디버프가 → 더 오래 남는다
- 적의 체력 재생 막기 (Eldritch 내재 속성, Enemies you've Hit Recently have reduced Life Regeneration rate) · 최근에 맞힌 적은 → 체력 재생이 크게 느려진다. 때리다 말면 회복하는 적에 대한 답이다
- 옮겨붙는 빙결 (Eldritch 내재 속성, Freezes you inflict spread to other Enemies) · 적 하나를 얼리면 → 가까운 적도 함께 얼어붙는다
- 불로도 감전 (of the Sentinel 속성, Your Fire Damage can Shock) · 원래 번개만 일으키는 감전을 → 화염 피해로도 걸 수 있다
- 막으면 공격자에게 상태이상 (Shaper 속성, chance to Shock Attackers on Block, Chill Attackers on Block) · 공격을 막으면 → 때린 적이 감전되거나 느려진다
- 맞은 적을 바로 느리게 (Tul 속성 of Tul, Chill Enemy when Hit, reducing their Action Speed by 30%) · 나를 때린 적은 → 1초 동안 행동이 크게 느려진다. 피해량에 따라 달라지는 보통 냉각과 달리 세기가 정해져 있다
- 상태이상의 짝을 바꾸기 (of the Sentinel 속성, Your Cold Damage can Ignite, Your Lightning Damage can Freeze) · 냉기로 불을 붙이거나 번개로 얼리는 식으로 → 피해 종류와 상태이상의 정해진 짝이 풀린다
- 맞히면 부패를 남기기 (Essence 속성, Your Hits inflict Decay) · 적을 맞히면 → 무기 세기와 무관하게 고정량의 카오스 지속 피해가 8초 동안 들어간다. 약한 무기로도 피해를 낸다
- 출혈 중에 움직여도 덜 아프다 (Uul-Netol 속성, Moving while Bleeding doesn't cause you to take extra Damage) · 피를 흘릴 때 움직이면 더 아픈 규칙을 → 나에게서 없앤다
- 되돌아오는 감전 (of Esh 속성, Shock Reflection) · 감전 반사라는 이름의 효과를 얻는다 → 자료에는 이름만 있고 자세한 규칙은 적혀 있지 않다
- 불붙은 적을 맞히면 체력 (of Xoph 속성, Gain Life for each Ignited Enemy hit with Attacks) · 불타는 적을 공격할 때마다 → 체력을 얻는다. 냉각된 적은 실명시키는 of Tul처럼 신마다 상태이상과 짝지은 줄이 있다
- 냉각된 적을 실명시키기 (of Tul 속성, Blind Chilled Enemies on Hit) · 이미 냉각된 적을 맞히면 → 앞이 안 보이게 된다
- 나를 때리면 재를 뒤집어쓴다 (Xoph 속성, Cover Enemies in Ash when they Hit you) · 적이 나를 맞히면 → 느려지고 화염 피해를 더 받는 재투성이가 된다
- 막으면 영구 위협 (Uul-Netol 속성, Permanently Intimidate Enemies on Block) · 공격을 막으면 → 그 적은 끝까지 공격 피해를 더 받는다. 보스 상대로 한 번만 막아도 계속 남는다
- 한동안 쓰지 않은 상태이상이 길어진다 (Essence 속성, increased Duration of Ailments of types you haven't inflicted Recently) · 최근에 걸지 않은 종류의 상태이상은 → 더 오래간다. 돌려 가며 걸게 한다
- 중독된 적이 죽으면 옮는다 (Foulborn 속성, When you kill a Poisoned Enemy, Enemies within 1.5 metres are Poisoned) · 중독된 적을 죽이면 → 바로 옆 적에게 중독이 옮는다
- 카오스 피해로 원소 상태이상 (Foulborn 속성, Your Chaos Damage can Ignite, Your Chaos Damage can Freeze, All Damage can Ignite) · 원래 상태이상을 걸지 못하는 피해가 → 점화, 빙결, 감전을 건다
- 감전된 적이 약해진다 (Foulborn 속성, Enemies Shocked by you are Debilitated, Enemies Frozen by you take increased Damage) · 감전이나 빙결에 → 적의 힘을 빼거나 피해를 더 받게 하는 덤이 붙는다
- 실명한 적은 치명타를 못 낸다 (Foulborn 속성, Enemies Blinded by you have 100% reduced Critical Strike Chance) · 내가 눈을 가린 적은 → 치명타 확률이 사라진다
- 낮은 체력의 적은 반드시 감전 (Foulborn 속성, Hits always Shock Enemies that are on Low Life) · 적의 체력이 낮으면 → 맞힐 때마다 감전된다
- 한 번 더 남는 꿰뚫기 (Foulborn 속성, chance on Hitting an Enemy for all Impales on that Enemy to last for an additional Hit) · 맞힐 때 확률로 → 적에게 저장된 꿰뚫기가 모두 한 번 더 쓰인다
- 침묵 저주 면역 (타락 보석 속성, You cannot be Cursed with Silence) · 스킬을 못 쓰게 하는 저주 하나를 → 걸리지 않게 한다
- 디버프에 덧붙이는 효과 (심연 보석 속성, of Mangling, of Languishing, of Enervation, of Daunting) · 내가 건 절름발이, 시듦, 저지, 위협에 → 지속 피해 증가, 모든 저항 감소, 체력 재생 감소, 긴 기절이 덤으로 붙는다. 디버프 종류마다 짝이 다르다
- 이어진 줄에 닿은 적은 상태이상을 못 건다 (Charm 속성 of the Guardian, Enemies in your Link Beams cannot apply Elemental Ailments) · 아군과 이은 연결 줄 위에 있는 적은 → 원소 상태이상을 걸 수 없다. 줄이 적을 지나가게 서게 된다
- 약한 타격에도 최소 효과 보장 (Charm 속성, Elementalist's, of the Elementalist) · 감전과 냉각의 세기는 피해에 비례하지만 → 아무리 약해도 정해진 만큼은 듣는다. 약한 연타로도 보스를 느리게 한다
- 노출이 더 깊어진다 (Charm 속성 Elementalist's) · 내가 건 저항 감소가 → 조금 더 크게 들어간다
- 집중하면 주위 감전 (제작대 속성, Shock Enemies within 3 metres when you Focus) · 집중을 누르면 → 가까운 적이 피해량과 상관없이 감전된다
- 물약이 듣는 동안의 점화 규칙 (장막 플라스크 속성, Your Physical Damage can Ignite during Effect, Ignites you inflict during Effect spread) · 플라스크 효과가 켜진 동안 → 물리 피해로도 불을 붙이거나, 점화가 옮겨붙거나, 불을 붙일 때 체력을 되찾거나, 불붙은 적이 약해진다
- 냉각이 거꾸로 듣는다 (용병 속성, The Effect of Chill on you is reversed while on Chilled ground) · 얼어붙은 땅 위에서는 나를 느리게 하던 냉각이 → 오히려 빠르게 한다. 피하던 바닥을 찾아다니게 된다
- 다섯 번부터 면역 (Scourge 속성, Corrupted Blood cannot be inflicted on you if you have at least 5 Corrupted Blood Debuffs) · 오염된 피가 다섯 겹이 되면 → 더 쌓이지 않는다. 완전 면역 대신 상한을 준다
- 치명타 배율이 상태이상으로 (Keystone Tattoo 속성, Damage over Time Multiplier for Ailments is equal to Critical Strike Multiplier / Non-Critical Strikes cannot inflict Ailments) · 치명타 피해 배율이 상태이상의 지속 피해에 그대로 옮겨 가는 대신 → 치명타가 아니면 상태이상을 못 걸고 치명타 자체의 추가 피해도 없다
- 점화를 겹치되 1초만 (Keystone Tattoo 속성, You can inflict an additional Ignite on each Enemy / Base Ignite Duration is 1 second) · 적 하나에 불을 하나 더 겹칠 수 있는 대신 → 점화가 1초 남짓이고 약해지며 화염이 아닌 피해는 주지 못한다. 계속 붙여야 한다
- 꿰뚫기를 한 번에 몰아 박기 (Keystone Tattoo 속성, Inflict 5 additional Impales on Enemies you Impale / For 5 seconds they cannot be Impaled again) · 꿰뚫을 때 한꺼번에 여섯 개를 박고 옆 적에게도 옮기는 대신 → 5초 동안 같은 적에게 다시 박을 수 없다. 연타하던 것을 박자 싸움으로 바꾼다
- 중독된 적의 피해가 카오스로 (Runegraft of Rotblood) · 내가 중독시킨 적은 → 주는 물리 피해의 일부가 카오스로 바뀐다. 카오스 저항으로 버틴다
- 노출을 돌려 가며 걸기 (Keystone Tattoo 속성, remove Exposure to those Elements and inflict Exposure to other Elements) · 한 원소로 때리면 그 원소의 저항 감소는 지워지고 → 나머지 원소의 저항이 크게 깎인다. 원소를 번갈아 써야 이득이다
- 출혈을 여덟 겹까지 (Keystone Tattoo 속성, inflict Bleeding on an Enemy up to 8 times) · 원래 하나만 듣는 출혈을 여덟 번까지 겹치는 대신 → 하나하나는 절반이고 적이 움직여도 더 아프지 않다. 한 방이 아니라 연타용 출혈이 된다
- 얼리지 않고도 산산조각 (Crucible 속성, WeaponTreeSkillBurningArrowExplosiveArrow, WeaponTreeSkillEarthquakeEarthshatter) · 정해진 스킬로 죽이면 언 적처럼 → 부서져 시체가 남지 않는다
- 스킬 하나의 상태이상 규칙 바꾸기 (Crucible 속성, WeaponTreeSkillFrostBladesLightningStrike2H, WeaponTreeSkillFreezingPulseEyeOfWinter2H, WeaponTreeSkillBaneContagion) · 냉기나 번개 스킬이 불을 붙이거나, 중독을 걸거나, 카오스 스킬이 적을 느리게 한다 → 스킬의 원래 짝이 풀리고 가끔 두 배로 센 상태이상이 걸린다
- 대체 상태이상만 거는 원소 공격 (Crucible 속성, WeaponTreeSkillElementalHitWildStrike) · 두 스킬이 맞으면 저항 감소, 적 피해 감소, 치명타 취약을 언제나 거는 대신 → 점화, 냉각, 빙결, 감전은 전혀 못 건다
- 녹으면서 서리를 뒤집어쓴다 (Crucible 속성, WeaponTreeSkillIceCrashGlacialHammer) · 정해진 근접 스킬로 얼린 적이 풀려나면 → 4초 동안 느려지고 냉기에 약한 상태가 이어진다
- 처음 거는 중독만 다섯 배 (Crucible 속성, WeaponTreeSkillGroundSlamSunder) · 아직 중독되지 않은 적에게 정해진 두 스킬로 건 중독은 → 훨씬 세다. 여러 겹 쌓던 중독을 한 방짜리로 바꾼다
- 도망을 공포로 (Viscera 속성, Greater Scarecrow's Pitchfork) · 적을 도망치게 할 확률이 → 그대로 공포에 질리게 할 확률이 된다
- 첫 중독에 덤으로 시듦 (Viscera 속성, Scorpion Stinger) · 아직 중독되지 않은 적에게 거는 중독은 더 아프고 → 큰 조각은 시듦 중첩까지 한꺼번에 얹는다. 매번 새 적을 노리게 한다
- 냉각만으로 산산조각 (Viscera 속성, Greater Elder's Head) · 느려지기만 한 적도 → 언 적처럼 부서진다
- 멀쩡한 적의 힘 빼기 (Viscera 속성, Greater Devourer's Antenna) · 체력이 가득한 적을 맞히면 → 4초 동안 약해진다
- 도발당한 적이 느려진다 (Viscera 속성, Greater Blackened Lungs) · 함성에 도발당한 적은 → 행동도 느려진다
- 시들게 하는 주위 (Viscera 속성, Greater Severed Rhoa Head) · 때리지 않아도 매초 → 가까운 적에게 카오스 피해를 더 받는 중첩을 하나씩 건다
- 석화에서 빨리 풀리기 (Viscera 속성, Chimeral Eye) · 돌로 굳는 상태가 → 훨씬 빨리 풀린다. 큰 조각은 거꾸로 석상 스킬을 준다
- 중독을 한 번에 둘 (Viscera 속성, Incarnation of Neglect's Cube) · 중독을 걸 때 확률로 → 같은 적에게 하나가 더 걸린다
- 덫에 걸린 적의 쿨다운 늦추기 (Crucible 속성, WeaponTreeSkillBearTrapSiphoningTrap2H) · 두 덫의 디버프에 걸린 적은 → 스킬을 다시 쓰는 데 더 오래 걸린다

## 12. 조건이 되면 저절로 발동한다

검색어: 자동 발동, 처치 폭발, 트리거, 연계

- 처치 시 폭발 (타락 아이템 속성, V2PhysicalExplodeCorrupted) · 내가 죽인 적이 → 확률로 터지며 그 적의 최대 체력에 비례한 피해를 주위에 준다. 체력이 많은 적일수록 좋은 폭탄이다
- 스킬을 쓰면 소켓 주문이 따라 나온다 (Tacati 속성, Trigger a Socketed Spell on Using a Skill) · 아무 스킬이나 쓰면 4초에 한 번 → 이 장비에 꽂은 주문이 저절로 나간다. 대신 그렇게 나간 주문은 비용이 더 든다. 손을 늘리지 않고 버프나 디버프를 돌린다
- 공격하면 유령 포격 (Ghostly Arms 속성, Trigger level 20 Ghostly Artillery) · 이 무기로 공격하면 → 유령 포병 스킬이 따라 나간다
- 맞히면 불꽃 폭발 (Essence 속성, Cast Level 20 Fire Burst on Hit) · 적을 맞히면 → 별도의 화염 폭발이 시전된다
- 연속 공격 직후의 보조 (Shaper·Elder 속성, Cast on Melee Kill Support, Cast while Channelling Support, Endurance Charge on Melee Stun Support) · 근접 처치, 집중 시전, 기절 같은 사건에 반응하는 보조 젬을 → 장비가 대신 끼워 준다
- 발동 스킬만 두 배 피해 (Sentinel 속성, Socketed Triggered Skills deal Double Damage) · 이 장비에 꽂은 스킬이 저절로 발동했을 때 → 피해가 두 배다. 직접 쓰면 보너스가 없다
- 입는 순간 유령 셋 (Essence 속성, Triggers Level 20 Spectral Spirits when Equipped) · 장비를 끼는 순간 → 유령 스킬이 켜지고 최대 수가 셋 늘어난다
- 체력을 비용으로 내면 주문 발동 (Foulborn 속성, Trigger Socketed Spells when you Spend at least 200 Life on an Upfront Cost) · 스킬 비용으로 체력을 크게 내면 절반 확률로 → 이 장비에 꽂은 주문이 저절로 나간다. 일부러 체력 비용이 큰 스킬을 찾게 된다
- 불타거나 감전된 채 죽으면 폭발 (Foulborn 속성, Ignited Enemies you Kill Explode, Shocked Enemies you Kill Explode) · 상태이상이 걸린 적을 죽이면 → 그 속성으로 터진다. 이 폭발은 같은 상태이상을 다시 걸지 못해 끝없는 연쇄가 막힌다
- 저주받은 적의 폭발 (Foulborn 속성, Cursed Enemies you or your Minions Kill have a chance to Explode) · 저주에 걸린 적을 나나 소환수가 죽이면 → 확률로 최대 체력의 4분의 1만큼 카오스 피해를 준다
- 근접 타격에 번개 줄기 (Foulborn 속성, Trigger Level 20 Lightning Bolt on Melee Hit with this Weapon) · 이 무기로 근접 타격을 맞히면 짧은 간격마다 → 번개가 따라 떨어진다
- 피 흘리는 적의 폭발 (Charm 속성 Gladiator's) · 출혈 중인 적을 죽이면 → 터지며 최대 체력의 일부를 물리 피해로 준다
- 낮은 확률의 큰 폭발 (Charm 속성 Chieftain's) · 나나 토템이 적을 죽이면 100번에 한 번꼴로 → 그 적 최대 체력의 2배 반만큼 화염 폭발이 난다. 드물지만 화면을 쓸어 낸다
- 집중하면 소켓 주문 한꺼번에 (제작대 속성, Trigger Socketed Spells when you Focus) · 집중을 누르면 → 이 장비에 꽂은 주문이 모두 저절로 나간다. 버프와 저주를 버튼 하나로 켠다
- 처치하면 늑대나 피의 격노 (제작대 속성, Trigger Level 10 Summon Spectral Wolf on Kill, Trigger Level 1 Blood Rage when you Kill an Enemy) · 적을 죽이면 → 유령 늑대가 나오거나 확률로 체력을 깎아 빨라지는 버프가 저절로 켜진다
- 맞으면 주위에 체력만큼 불 (Scourge 속성, Deal your maximum Life as Fire Damage to Enemies within 1.8 metres when Hit) · 맞을 때마다 → 내 최대 체력에 비례한 화염 피해가 주위로 터진다. 튼튼한 사람이 맞아 주며 공격한다
- 보스 앞에서만 오는 조상 영혼 (Loyalty Tattoo 속성, Summon Spirit of Kaom, Spirit of Maata, Spirit of Kiloava, Spirit of Ikiaho, Spirit of Akoya, Spirit of Utula) · 고유 적이 곁에 있을 때 토템이 죽거나, 체력이 낮아지거나, 보스의 공격을 막거나, 이동 스킬을 쓰거나, 분노가 최대가 되거나, 큰 한 방을 맞으면 → 정해진 영혼이 나타난다. 영혼은 하나만 고르고 부르는 사건이 저마다 다르다
- 보스전 영혼의 다른 부름 조건 (Loyalty Tattoo 속성, Spirit of Ahuana, Spirit of Kahuturoa, Spirit of Tawhanuku, Spirit of Rakiata) · 고유 적의 주문을 억제하거나, 치명타를 맞거나, 보호막 재충전이 시작되거나, 표식을 새긴 고유 적에게 치명타를 내면 → 그 사건에 묶인 영혼이 나타난다
- 스킬이 짝 스킬을 부른다 (Crucible 속성, WeaponTreeSkillGlacialCascadeIceNova, WeaponTreeSkillTornadoShotSplitArrow, WeaponTreeSkillStormBurstDivineIre, WeaponTreeSkillCleaveReave) · 정해진 스킬을 쓰면 얼음 폭발, 회오리, 끌어당기는 구체, 치명타 때의 유령 늑대가 → 저절로 따라 나온다. 자리까지 정해진 것도 있어 마지막 폭발 지점에서 시작한다
- 분신 화살과 순간이동 화살이 서로를 부른다 (Crucible 속성, WeaponTreeSkillMirrorArrowBlinkArrow) · 한쪽을 쏘면 → 다른 쪽이 저절로 나간다. 분신을 만들며 동시에 자리를 옮긴다
- 시체를 터뜨리면 그 자리로 이동 (Crucible 속성, WeaponTreeSkillBodySwapDetonateDead) · 시체 폭발 스킬로 시체를 터뜨리면 → 시체와 자리를 바꾸는 스킬이 따라 나간다
- 모으는 동안 매초 주문 (Crucible 속성, WeaponTreeSkillBladeFlurryChargedDash) · 정해진 집중 스킬을 누르고 있는 동안 → 이 무기에 꽂은 주문이 매초 저절로 나간다
- 공격할 때마다 자세가 바뀐다 (Crucible 속성, WeaponTreeSkillLaceratePerforate) · 피와 모래 두 자세에 따라 달라지는 공격을 쓰면 → 자세가 저절로 뒤집혀 두 효과를 번갈아 낸다
- 모으는 동안 물덩이 소환 (Crucible 속성, WeaponTreeSkillWinterOrbHydrosphere) · 얼음 구체를 유지하는 집중 스킬을 누르고 있으면 → 물 구체 스킬이 저절로 나간다
- 기절시키면 뼈 시체가 솟는다 (Crucible 속성, WeaponTreeSkillHeavyStrikeBoneshatter) · 정해진 근접 스킬로 적을 기절시키면 → 시체를 만드는 스킬이 발동한다. 시체가 필요한 스킬의 재료를 스스로 댄다
- 낙인 붙은 적이 죽으면 폭발 (Crucible 속성, WeaponTreeSkillWintertideBrandArcanistBrand) · 정해진 낙인이 붙은 채 죽은 적은 → 최대 체력의 4분의 1만큼 카오스 피해로 터진다

## 13. 대신 공격하는 설치물을 둔다

검색어: 토템, 함정, 지뢰, 낙인

- 토템이 맞은 피해를 내가 회복 (Charm 속성 of the Chieftain) · 내 토템이 피해를 받으면 → 그 일부가 시간을 두고 내 체력으로 돌아온다
- 토템이 대신 맞아 준다 (Charm 속성 of the Hierophant, taken from your nearest Totem's Life before you) · 내가 맞을 피해의 일부를 → 가장 가까운 토템이 먼저 받는다
- 토템을 둘 세우거나 세우자마자 도발 (Charm 속성, Hierophant's, of the Chieftain) · 토템을 세울 때 확률로 → 하나가 더 서거나, 서는 순간 주위 적의 시선을 끈다
- 덫을 뭉치로 던지기 (Charm 속성 Saboteur's) · 함정을 던질 때 낮은 확률로 → 최대 네 개를 더 던진다
- 주문의 마지막 반복만 넓게 (장막 속성, Final Repeat of Spells has increased Area of Effect) · 자동으로 되풀이되는 주문의 마지막 한 번만 → 범위가 넓어진다
- 지뢰를 체력으로 예약 (용병 속성, Your Skills that throw Mines reserve Life instead of Mana) · 지뢰를 깔 때 묶이는 자원이 → 마나에서 체력으로 바뀐다
- 토템을 줄이고 낙인을 늘리기 (Keystone Tattoo 속성, -1 to maximum number of Summoned Totems / additional Brand Attached to an Enemy) · 세울 수 있는 토템이 하나 줄어드는 대신 → 적 하나에 낙인을 하나 더 붙인다
- 붙은 지 오래된 낙인이 넓어진다 (Crucible 속성, WeaponTreeBrandAreaOfEffectAtLowDuration1) · 낙인의 붙어 있는 시간이 절반 지나면 → 범위가 커진다. 대신 낙인의 전체 지속은 짧아진다
- 함성으로만 터지는 덫 (Crucible 속성, WeaponTreeSkillIceTrapLightningTrap) · 얼음 덫과 번개 덫을 적이 밟아도 터지지 않고 → 내가 함성을 질러야 터진다. 대신 저항을 뚫는다. 함정이 지뢰처럼 쓰인다
- 피해 없는 지뢰, 세 배 넘는 오라 (Crucible 속성, WeaponTreeSkillStormblastMinePyroclastMineIcicleMine2H) · 정해진 지뢰 셋은 피해를 전혀 주지 않는 대신 → 깔려 있는 동안 주위에 주는 효과가 네 배가 된다
- 두 종류의 토템을 함께 세우면 (Crucible 속성, WeaponTreeSkillSparkLightningTendrils2H) · 한 주문의 토템과 다른 주문의 토템이 함께 서 있으면 → 서로의 주문을 오래가게 하거나 강한 타격을 자주 나오게 한다
- 토템이 죽을 때 폭발 (Crucible 속성, WeaponTreeTotemExplodeOnDeath1) · 토템 체력이 줄어드는 대신 → 부서질 때 터지며 피해를 준다. 부서지는 것이 손해만은 아니게 된다
- 맞으면 체력의 두 배를 되쏘는 토템 (Crucible 속성, WeaponTreeSkillDecoyTotemRejuvenationTotemDevouringTotem2H) · 미끼 토템 같은 지원용 토템이 맞으면 → 최대 체력의 두 배를 화염 피해로 주위에 돌려준다. 적을 끌어모으는 토템이 무기가 된다
- 종류를 섞어야 빨라지는 쇠뇌 토템 (Crucible 속성, WeaponTreeSkillShrapnelBallistaSiegeBallista) · 토템 최대 수가 많을수록 두 쇠뇌 토템이 빨라지지만 → 같은 종류를 세울수록 그 종류가 느려진다. 두 종류를 나눠 세우게 한다
- 지뢰가 던지는 덫 (Crucible 속성, WeaponTreeSkillFireTrapExplosiveTrap) · 불 덫이나 폭발 덫을 지뢰로 쓰면 → 덫이 하나나 둘 더 던져진다
- 자리에 원형으로 흩뿌리는 덫 (Crucible 속성, WeaponTreeTrapsThrowInACircle) · 여러 함정을 던질 때 → 목표 지점 둘레에 무작위로 흩어진다
- 지뢰를 두 번 터뜨리기 (Crucible 속성, WeaponTreeMineDetonateTwiceChance1) · 지뢰가 확률로 한 번 더 터지는 대신 → 지뢰를 깔 때 묶이는 마나가 늘어난다
- 불 고리로 이은 토템의 추가 화염 (Crucible 속성, WeaponTreeSkillHolyFlameTotemShockwaveTotem) · 이어지는 불 광선이 닿은 토템이 쓰는 두 스킬은 → 물리 피해의 일부를 화염으로 더 준다. 다른 종류의 토템을 함께 세우게 한다

## 14. 소환수가 대신 싸운다

검색어: 소환수, 골렘, 좀비, 분신

- 공격적인 소환수 (Delve 속성, Minions are Aggressive) · 소환수가 → 주인 곁에 머물기보다 스스로 적에게 달려든다
- 때리면 수명이 늘어나는 소환수 (Delve 속성, chance to refresh their Duration when they Hit a Rare or Unique Enemy) · 시간이 지나면 사라지는 소환수가 강한 적을 맞히면 → 확률로 남은 시간이 처음으로 돌아간다. 보스전에서 소환수가 오래 쌓인다
- 되돌아오는 피해를 견디는 소환수 (Eldritch 내재 속성, Minions prevent Reflected Damage) · 소환수가 반사 피해를 받을 때 → 대부분을 막는다
- 소환수를 불러 모으는 스킬 (of the Convocation 속성, Grants Level 1 Convocation) · 장비를 끼면 → 흩어진 소환수를 곁으로 부르는 스킬이 생긴다
- 적으로 나타나는 벌레 (Foulborn 속성, An Enemy Writhing Worm spawns every 2 seconds) · 2초마다 내 근처에 → 적 벌레가 태어난다. 죽이거나 맞힐 표적을 스스로 만들어 처치 조건 효과를 돌린다
- 내 공격이 소환수를 깨운다 (Foulborn 속성, Minions deal increased Damage if you've Hit Recently) · 내가 최근에 적을 맞혔다면 → 소환수 피해가 크게 오른다. 뒤에서 구경만 하지 못하게 한다
- 유령 소환수 강화 묶음 (장막 속성, Raised Spectres) · 되살린 유령 소환수만 → 범위, 투사체 수, 치명타, 저항 상한이 오른다
- 분신이 내 장갑을 낀다 (용병 속성, Your Blink and Mirror arrow clones use your Gloves) · 활로 만든 분신이 → 내 장갑의 능력까지 쓴다
- 죽으면 장비를 돌려주는 수호자 (Synthesis 속성, Item drops on Death if Equipped by an Animated Guardian) · 장비를 입혀 싸우게 하는 소환수가 죽으면 원래 장비가 사라지는데 → 이 줄이 붙은 장비는 땅에 떨어진다. 좋은 장비를 맡길 용기를 준다
- 방패를 소환수에게 (Keystone Tattoo 속성, All bonuses from an Equipped Shield apply to your Minions instead of you) · 낀 방패의 모든 능력이 → 나 대신 소환수에게 간다
- 죽기 직전 터지는 소환수 (Keystone Tattoo 속성, Minions Explode when reduced to Low Life) · 소환수의 체력이 낮아지면 → 스스로 터져 최대 체력의 3분의 1만큼 화염 피해를 준다. 소환수가 다치는 것이 공격이 된다
- 상태이상을 소환수에게 떠넘기기 (Runegraft of Loyalty) · 내게 걸릴 원소 상태이상이 확률로 → 가까운 소환수에게 대신 걸린다
- 셋뿐이지만 신전 버프를 두른 영혼 (Crucible 속성, WeaponTreeSkillSummonRagingSpiritSummonPhantasmSupport) · 수십 마리 거느리던 임시 소환수가 셋으로 제한되는 대신 → 신전 버프 둘을 늘 두른다. 머릿수 대신 질을 고른다
- 버프 없는 골렘 부대 (Crucible 속성, WeaponTreeGolemsAllowedReducedGolemBuffEffect2h1) · 골렘을 둘 더 부르는 대신 → 골렘이 나에게 주던 버프가 완전히 사라진다. 하나를 줄이고 버프를 크게 키우는 반대 판본도 있다
- 갓 되살린 소환수의 폭주 (Crucible 속성, WeaponTreeSkillRaiseSpectreRaiseZombie2H) · 좀비와 유령을 되살리면 → 14초 동안 여러 능력이 크게 오른다. 보스 앞에서 다시 부르게 한다
- 소환수는 치명타 대신 반드시 명중 (Crucible 속성, WeaponTreeMinionAlwaysHitMinionCannotCrit) · 소환수의 공격이 빗나가지 않는 대신 → 치명타를 내지 못한다
- 수호자를 연결 대상으로 (Crucible 속성, WeaponTreeSkillAnimateGuardian) · 원래 다른 사람과 잇는 연결 스킬을 → 장비 입힌 소환수에게도 쓸 수 있고 효과도 커진다. 혼자서도 협동용 스킬을 쓴다
- 낙인을 내 소환수에게 붙이기 (Crucible 속성, WeaponTreeSkillStormArmageddonBrandSummonReaper) · 적에게 붙이는 낙인을 → 내 사신 소환수에게도 붙일 수 있다. 소환수가 돌아다니며 낙인을 터뜨린다
- 셋의 수를 맞추는 골렘 (Crucible 속성, Summoned Carrion Golems Impale on Hit if you have the same number of them as Summoned Chaos Golems) · Carrion Golem은 Chaos Golem과, Chaos Golem은 Stone Golem과, Stone Golem은 Carrion Golem과 수가 같으면 → 맞힐 때 꿰뚫기를 남긴다. 세 종류를 같은 수로 부르게 한다
- 처치하면 새끼 거미 떼 (Viscera 속성, Greater Spider Queen's Head) · 적을 죽이면 → 거미가 솟아나 함께 싸운다
- 갓 부른 소환수의 돌격 (Viscera 속성, Arachnid Egg Sac) · 최근에 만든 소환수는 → 속도가 오른다
- 중독된 적을 죽인 소환수가 회복 (Viscera 속성, Greater Infested Torso) · 소환수가 중독된 적을 죽이면 → 자기 체력을 되찾는다
- 좀비 하나마다 체력 재생 (Viscera 속성, Greater Golden Ankh) · 거느린 좀비가 많을수록 → 내 체력이 빨리 찬다

## 15. 시체를 재료로 쓴다

검색어: 시체, 소모, 제물, 폭발

- 함성으로 시체 폭발 (Charm 속성 Berserker's) · 함성을 지르면 → 주변 시체가 터지며 체력에 비례한 피해를 준다
- 시체를 쓰면 회복 (Charm 속성 of the Necromancer) · 시체를 소모하면 → 2초에 걸쳐 마나나 에너지 보호막이 찬다. 내가 만든 시체의 체력을 키워 폭발을 세게 하는 줄도 있다
- 최근에 시체를 썼다면 (장막 속성, if you've Consumed a corpse Recently) · 시체를 소모한 뒤 잠시 → 피해, 속도, 체력, 마나, 보호막 재생 가운데 하나를 얻는다
- 제물 스킬 둘을 함께 (장막 속성, You can have two Offerings of different types) · 시체를 바쳐 아군을 강화하는 제물은 원래 하나만 유지되는데 → 종류가 다르면 둘까지 켜 둔다
- 3초마다 시체를 먹기 (Viscera 속성, Ravenous Skull) · 3초마다 근처 시체 하나가 사라지며 → 체력과 마나가 찬다
- 처치한 시체로 회복 (Viscera 속성, Vulture's Gut) · 마지막 타격으로 죽인 적의 시체를 소모해 → 체력과 마나를 얻는다. 시체를 쓰는 다른 스킬과 재료를 다툰다
- 희귀 시체의 영혼 (Viscera 속성, Greater Distended Stomach) · 희귀 몬스터의 시체를 소모하면 → 쌓일수록 빨라지는 영혼을 얻는다
- 시체 곁의 적은 회복하지 못한다 (Viscera 속성, Greater Chitinous Leg) · 내가 최근에 만든 시체 가까이 있는 적은 → 체력 재생이 완전히 멈춘다

## 16. 적에게 저주나 표식을 건다

검색어: 저주, 표식, 저주 한도

- 맞히면 저주 (타락 아이템 속성, Curse Enemies with Enfeeble on Hit) · 적을 맞히면 → 저주를 시전하지 않아도 정해진 저주가 걸린다. 저주에 쓸 행동이 사라진다
- 추가 저주 (타락 아이템 속성, V2AdditionalCurseCorrupted) · 적 하나에 걸 수 있는 저주 수가 → 하나 늘어난다
- 적에게 걸린 저주 수만큼 피해 (Delve 속성, increased Damage per Curse on Enemy) · 저주가 많이 걸린 적일수록 → 피해가 커진다. 저주를 여러 개 거는 데 투자할 이유가 된다
- 표식이 없으면 저절로 새기기 (Shaper·Elder 속성, Trigger Level 8 Assassin's Mark when you Hit a Rare or Unique Enemy and have no Mark) · 강한 적을 맞혔는데 걸어 둔 표식이 없으면 → 자동으로 표식이 새겨진다. 이미 있으면 덮어쓰지 않는다
- 한도를 무시하는 근접 저주 (of Curses 속성, Melee Strikes Curse Enemies with Flammability on Hit, ignoring Curse Limit) · 근접으로 때리면 → 저주 수 제한에 들어가지 않는 화염 약화 저주가 걸린다
- 이식 스킬마다 정해진 저주 (Graft 속성, of Frostbite, of Conductivity, of Punishment, of Vulnerability) · 이식물의 스킬이 맞으면 → 정해진 저주가 걸린다
- 저주 면역인 적에게도 저주 (Charm 속성 Occultist's, Your Hexes can affect Hexproof Enemies) · 저주가 통하지 않는 적에게도 → 내 저주가 걸린다
- 물약이 듣는 동안 저주 하나 더 (장막 플라스크 속성, You can apply an additional Curse during Effect) · 플라스크가 켜진 동안에만 → 저주 한도가 하나 는다
- 끝나지 않는 저주 (Keystone Tattoo 속성, Your Hexes have infinite Duration / 20% less Effect of your Curses) · 저주가 시간으로 사라지지 않는 대신 → 효과가 약해진다. 한 번만 걸면 된다
- 무작위 저주 (Runegraft of Blasphemy) · 저주에 안 걸린 적을 맞히면 확률로 → 아무 저주나 하나 걸린다
- 저물 때 세지는 저주 (Crucible 속성, WeaponTreeCurseEffectIfMostlyExpiredReducedCurseEffect2h1) · 저주가 평소에는 약하지만 → 지속 시간이 절반 넘게 지나면 크게 세진다. 자꾸 다시 걸면 손해라 기다리게 한다
- 표식 새긴 적을 때리면 광분 충전 (Crucible 속성, WeaponTreeFrenzyOnHittingMarkedEnemyReducedMarkEffect2) · 표식 효과가 약해지는 대신 → 그 적을 맞힐 때 확률로 충전을 얻는다. 표식 새긴 적만 처형하는 줄도 있는데 그쪽은 그 적에 대한 명중이 줄어든다
- 저주받은 적은 치명타를 못 낸다 (Viscera 속성, Hag's Head) · 내 저주에 걸린 적은 → 치명타를 내지 못한다. 저주가 방어 수단이 된다
- 같은 세력 장비 다섯이면 저주 (Viscera 속성, Baran's Head, Veritania's Head, Drox's Head, Al-Hezmin's Head) · 한 세력의 영향력 장비를 다섯 개 입으면 → 맞히는 적마다 그 세력에 맞는 저주가 걸린다

## 17. 켜 두는 오라와 깃발을 고른다

검색어: 오라, 예약, 전령, 깃발, 연결

- 오라 하나만 돕는 속성 (타락 아이템 속성, Anger has increased Mana Reservation Efficiency, Discipline has increased Aura Effect) · 이름이 적힌 오라 하나만 → 예약이 싸지거나 효과가 커진다
- 오라에 덤 효과 (Delve 속성, Auras from your Skills grant increased Damage to you and Allies) · 켜 둔 오라마다 → 원래 효과 말고 작은 피해 보너스도 함께 준다. 오라를 많이 켤수록 이득이다
- 스킬 하나의 버프만 키우기 (Eldritch 내재 속성, Herald of Agony, Tempest Shield, Arctic Armour, Flame Golems) · 이름이 적힌 전령, 골렘, 오라, 제물 스킬의 → 버프 효과만 커진다. 장비 선택이 쓰는 스킬 하나에 묶인다
- 상(Aspect) 스킬을 주는 장비 (야수 제작 속성, Aspect of the Spider, Aspect of the Crab, Aspect of the Cat) · 쓰러뜨린 야수 신에게서 온 속성으로 → 마나를 예약하는 동물의 상 스킬을 얻는다
- 깃발에 쓴 용맹만큼 지속 피해 (of Banners 속성, You and Allies near your Banner have Damage over Time Multiplier per Valour consumed) · 깃발을 꽂을 때 쓴 용맹이 많을수록 → 깃발 주변 아군의 지속 피해가 커진다
- 예약이 필요 없는 오라 (Foulborn 속성, Purity of Ice has no Reservation, Purity of Lightning has no Reservation) · 이름이 적힌 오라 하나는 → 마나를 묶지 않고 켜 둔다
- 깃발을 떠나면 용맹을 돌려받기 (Charm 속성 of the Champion) · 깃발의 범위를 벗어나면 → 깃발에 쓴 용맹의 일부가 돌아온다. 자리를 옮기는 손해가 줄어든다
- 예약 없는 깃발 (Charm 속성 Champion's) · 깃발 스킬은 → 마나를 묶지 않는다
- 전령을 켠 동안의 속도 (Cluster Jewel 속성, while affected by a Herald) · 전령 버프를 받고 있으면 → 작은 특성마다 나나 소환수의 속도가 오른다
- 이어진 아군을 세게 (장막 속성, Your Linked targets deal increased Damage) · 연결 스킬로 이은 아군이 → 피해를 더 준다
- 냉각 지대에서 세지는 저주 (용병 속성, Curses on Enemies in your Chilling Areas have increased Effect) · 내가 깐 냉각 지대 안의 적은 → 걸린 저주가 더 세게 듣는다. 지대와 저주를 겹치게 한다
- 특정 오라 안에서만 얻는 방어 (Synthesis 속성, while affected by Grace, while affected by Discipline, while affected by Determination) · 이름이 적힌 오라의 영향을 받는 동안 → 그 오라에 어울리는 추가 방어를 얻는다
- 나만을 위한 오라 (Keystone Tattoo 속성, Auras from your Skills can only affect you / 40% more Mana Reservation) · 오라가 아군에게 닿지 않고 예약도 비싸지는 대신 → 예약한 마나가 많을수록 효과가 커진다
- 충전을 나눠 갖기 (Keystone Tattoo 속성, Share Endurance, Frenzy and Power Charges with nearby party members) · 내가 얻은 충전이 → 가까운 파티원에게도 간다
- 적도 받는 오라 (Runegraft of Treachery) · 오라 예약이 싸지는 대신 → 아군에게 주던 오라가 적에게도 간다
- 깃발에 쓴 용맹만큼 요새화 (Runegraft of Rallying) · 깃발을 꽂을 때 쓴 용맹 5마다 → 방어 중첩을 하나 얻는다
- 한 번 이어 여럿에게 (Crucible 속성, WeaponTreeLinkToExtraAlliesReducedLinkBuffEffect2h1) · 연결 스킬이 무작위 아군 한둘에게 더 이어지는 대신 → 효과는 약해진다
- 신들의 상 스킬 (야수 제작 속성, Aspect of Arakaali, Aspect of Solaris, Aspect of Lunaris, Aspect of the Brine King) · 야수로 제작하면 → 신 이름이 붙은 상 스킬을 장비에서 얻는다
- 깃발이 적을 약하게 아군을 강하게 (Viscera 속성, Champion's Banner, Sun-bleached Breastplate) · 깃발 가까이 있는 적이 정해진 원소 피해를 더 받거나 → 아군이 그 원소로 추가 피해를 준다
- 땅이 떠난 뒤에도 남는다 (Viscera 속성, Greater Venarius' Scripture) · 신성한 땅을 벗어나도 → 4초 동안 효과가 이어진다. 땅 위의 아군이 덜 아프게 하는 큰 조각도 있다

## 18. 외쳐서 싸움을 바꾼다

검색어: 함성, 도발, 강화 공격

- 특정 함성 강화 (Eldritch 내재 속성, Attacks Exerted by Seismic Cry, Enduring Cry has increased Cooldown Recovery Rate) · 이름이 적힌 함성만 → 쿨다운이 빨리 돌거나 뒤이은 강화 공격이 세진다
- 도발당한 적이 더 아프다 (of the Sentinel 속성, Enemies Taunted by your Warcries take increased Damage) · 함성으로 나를 노리게 만든 적은 → 피해를 더 받는다. 위험을 자초한 대가로 피해를 얻는다
- 함성으로 출혈 지우기 (Elder 속성, Removes Bleeding when you use a Warcry) · 함성을 지르면 → 출혈이 멈춘다
- 함성에 간헐천이 반응 (Graft 속성 of Deafening) · 내가 함성을 지르면 → 이식물이 만든 간헐천이 투사체를 더 쏜다. 자동으로 나가는 설치물과 직접 누르는 스킬이 이어진다
- 이동 스킬에 함성 강화를 낭비하지 않기 (제작대 속성, Warcries cannot Exert Travel Skills) · 함성이 다음 공격 몇 번을 강화하는데 → 이동 스킬은 그 횟수를 쓰지 않는다. 공격용 강화가 이동에 새지 않는다
- 겹친 함성마다 치명타 (용병 속성, Critical Strike Chance for each Warcry Exerting them) · 한 공격을 여러 함성이 함께 강화하면 → 함성 수만큼 치명타 확률이 오른다. 서로 다른 함성을 연달아 지르게 한다
- 함성으로 상자 열기 (Necropolis 속성, Your Warcries open Chests) · 함성을 지르면 → 근처 상자가 열린다. 전투 스킬이 채집 도구를 겸한다
- 띄엄띄엄 지르는 함성 (Runegraft of Bellows) · 최근에 함성을 지르지 않았다면 → 함성이 두 배 빨리 나간다
- 함성을 남을 위해서만 (Keystone Tattoo 속성, Your Warcries do not grant Buffs or Charges to You / 100% more Warcry Duration) · 함성이 나에게는 버프도 충전도 주지 않는 대신 → 두 배 오래간다
- 함성 분신을 줄이고 자주 부르기 (Crucible 속성, WeaponTreeSkillFrozenLegionGeneralsCry) · 분신을 부르는 두 스킬의 쿨다운이 두 배로 빨라지는 대신 → 분신 수가 줄거나 피해가 약해진다. 한 번에 몰아치기보다 자주 부른다

## 19. 물약에 조건과 대가를 붙인다

검색어: 플라스크, 즉시 회복, 해독, 면역, 충전

- 플라스크를 마신 동안의 능력 (타락 아이템 속성, during any Flask Effect) · 플라스크 효과가 하나라도 있으면 → 공격 속도, 시전 속도, 치명타, 이동 속도가 오른다
- 저절로 차는 플라스크 (Eldritch 내재 속성, Flasks gain a Charge every 3 seconds) · 적을 죽이지 않아도 몇 초마다 → 플라스크 충전이 찬다. 잡몹이 없는 보스전에서 물약이 마르는 문제를 푼다
- 물약을 마시면 불 끄기 (일반 속성 of the Conquest, Remove Ignite and Burning when you use a Flask) · 플라스크를 쓰는 순간 → 몸에 붙은 불이 꺼진다. 물약이 해제 수단을 겸한다
- 옆자리가 빈 플라스크 (Essence 속성, Magic Flasks have 30% increased effect on you if no Flasks are Adjacent to them) · 양옆 칸에 다른 플라스크가 없으면 → 마법 플라스크 효과가 커진다. 플라스크 수를 줄이는 대신 하나를 강하게 쓴다
- 충전을 쓰지 않는 물약 (Elder 속성, chance for Flasks you use to not consume Charges) · 플라스크를 쓸 때 확률로 → 충전이 줄지 않는다
- 걸린 뒤에 마셔야 듣는 해독 (플라스크 접미사, of Grounding, of Entropy, of the Antidote, of Assuaging) · 해당 상태이상에 걸린 채로 마시면 → 그 뒤 몇 초 동안 면역이 된다. 미리 마셔서는 효과가 없다
- 미리 마시는 면역 (플라스크 접미사, of the Eel, of the Urchin, of the Hedgehog) · 언제 마시든 지속 시간 내내 면역이 되는 대신 → 플라스크 지속 시간이 크게 짧아진다. 걸린 뒤에 듣는 접미사와 짝을 이루는 선택이다
- 즉시 회복의 값 (플라스크 접두사, Seething, Ebullient, Terrified) · 회복량을 크게 깎는 대신 → 전부 한순간에 들어온다. 절반만 즉시 들어오거나 체력이 낮을 때만 즉시인 중간형도 있다
- 느리지만 많은 회복 (플라스크 접두사, Saturated, Undiluted) · 총 회복량을 크게 늘리면 속도가 줄고 → 속도만 올리는 접두사가 따로 있다
- 끝날 때 한꺼번에 들어오는 마나 (플라스크 접두사 Foreboding, Mana Recovery occurs instantly at the end of Effect) · 회복량이 크게 늘지만 마나는 → 효과가 끝나는 순간에 한 번에 들어온다. 필요한 때보다 앞서 마셔야 한다
- 가득 차도 꺼지지 않는 마나 물약 (플라스크 접두사 Enduring, Effect is not removed when Unreserved Mana is Filled) · 회복량을 크게 줄이는 대신 → 마나가 가득 차도 효과가 이어진다. 연달아 마셔도 뒤에 줄 서지 않는다. 물약 효과를 켜 두는 용도가 된다
- 한쪽을 깎아 다른 쪽을 채우기 (플라스크 접두사, Dizzying, Aged) · 체력 회복이 커지는 대신 마나를 떼거나 마나 회복이 커지는 대신 체력을 뗀다 → 어느 자원이 남는지에 따라 고른다
- 위급할 때 강한 물약 (플라스크 접두사 Wary, more Recovery if used while on Low Life) · 체력이 낮을 때 마시면 → 회복량이 두 배 넘게 뛴다. 미리 마시지 않고 버티게 한다
- 마신 뒤에도 더 이어지는 회복 (플라스크 접미사 of Perenniality) · 다치거나 한 상태에서 마시면 → 10초에 걸쳐 회복이 조금 더 들어온다
- 효과와 지속의 맞바꾸기 (플라스크 접두사, Alchemist's, Provisioned) · 지속 시간을 줄이고 효과를 키우거나, 효과를 줄이고 충전 회복을 늘린다 → 짧고 강하게 쓸지 늘 켜 둘지 고른다
- 맞거나 치명타로 차는 플라스크 (플라스크 접두사, Avenger's, Sinner's, Surgeon's, Specialist's) · 내가 맞을 때, 치명타를 당할 때, 치명타를 낼 때 → 충전이 찬다. 플라스크가 채워지는 행동을 고르는 접두사 묶음이다
- 마시면 주위 적이 느려진다 (플라스크 접미사, of Interference, of Restraint) · 체력이나 마나가 가득 차지 않은 상태에서 마시면 → 가까운 적의 이동 속도가 준다. 회복 물약이 도망칠 틈을 만든다
- 소환수도 함께 마시는 물약 (플라스크 접미사 of the Acolyte, Grants Life Recovery to Minions) · 내가 체력 물약을 마시면 → 소환수도 그만큼 회복한다
- 저주를 씻는 물약 (플라스크 접미사 of Warding, Removes Curses on use) · 쓰면 → 걸린 저주가 사라진다
- 오른쪽 끝 플라스크는 늘 켜져 있다 (Foulborn 속성, Rightmost Magic Utility Flasks constantly apply their Flask Effects to you) · 오른쪽 끝 몇 칸의 마법 보조 플라스크가 → 마시지 않아도 계속 듣는다. 칸의 순서가 의미를 갖는다
- 물약으로 체력 회복과 지혈 (Charm 속성 of the Pathfinder) · 어떤 플라스크든 쓰면 → 체력의 일부를 되찾거나 출혈이 멈춘다. 상태이상에 걸린 적을 죽이면 플라스크 충전이 더 찬다
- 플라스크 충전을 덜 받고 효과를 키우기 (제작대 속성, 20% reduced Flask Charges gained / Flasks applied to you have increased Effect) · 충전이 느려지는 대신 → 플라스크 효과가 커진다
- 플라스크 없이 센 틴크처 (Runegraft of the Imbued) · 어떤 플라스크의 효과도 받지 않는 동안 → 틴크처 효과가 커진다. 두 소모품 가운데 하나를 고르게 한다
- 마나 물약이 체력도 (Runegraft of Quaffing) · 마나 플라스크의 회복이 줄어드는 대신 → 시간에 걸쳐 차는 마나만큼 체력도 찬다
- 약병을 함께 던지기 (Crucible 속성, WeaponTreeSkillPoisonousConcoctionExplosiveConcoction) · 플라스크 충전을 재료로 던지는 스킬이 유황 플라스크도 함께 쓰면 → 그것으로 죽인 적이 확률로 터진다. 어떤 물약을 들고 다닐지가 공격 구성에 들어온다

## 20. 피해를 대신 받거나 줄이는 수단

검색어: 막기, 회피, 방어도, 보호막, 억제, 반사, 면역

- 맞은 피해를 마나로 되돌리기 (타락 아이템 속성, ManaOnLifeLostCorrupted) · 받은 피해의 일부가 → 시간을 두고 마나로 돌아온다. 맞는 것이 비용을 대준다
- 마나가 먼저 받는 피해 (타락 아이템 속성, DamageTakenFromManaBeforeLifeCorruption) · 받는 피해의 일부가 → 체력 대신 마나에서 빠진다
- 물리 피해를 다른 속성으로 바꿔 받기 (타락 아이템 속성, V2PhysicalDamageTakenAsFireCorrupted) · 맞은 물리 피해의 일부가 → 화염, 냉기, 번개, 카오스 피해로 바뀐다. 그 속성의 저항으로 줄일 수 있게 된다
- 특정 상태이상과 바닥에 면역 (타락 아이템 속성, Cannot be Ignited, Unaffected by Shocked Ground) · 점화, 중독, 출혈, 실명, 밀려남이나 불타는 땅, 얼어붙은 땅, 감전 땅을 → 하나씩 골라 무시한다
- 흡수 차단 (타락 아이템 속성, Enemies Cannot Leech Life From you) · 적이 나를 때려도 → 내게서 체력을 빨아 가지 못한다
- 오염된 피 면역 (Delve 속성, Corrupted Blood cannot be inflicted on you) · 맞을수록 쌓이는 지속 피해 하나만 콕 집어 → 걸리지 않게 한다
- 방어도 두 배 판정 (Delve 속성, 20% chance to Defend with 200% of Armour) · 맞는 순간 확률로 → 방어도를 두 배로 쳐서 계산한다
- 피해를 체력으로 되돌리기 (Eldritch 내재 속성, Damage taken Recouped as Life) · 받은 피해의 일부가 → 몇 초에 걸쳐 체력으로 돌아온다. 화염, 냉기, 번개, 물리 가운데 하나만 되돌리는 판본도 있다
- 반사 피해 막기 (Shaper·Elder·Hunter 속성, prevent Reflected Elemental Damage, reduced Reflected Physical Damage) · 내 피해가 되돌아올 때 → 대부분이나 전부를 막는다. 반사 지도를 돌 수 있느냐가 이 한 줄에 걸린다. 덜 받는다고 적힌 판본과 막는다고 적힌 판본이 함께 있다
- 카오스 피해가 보호막을 뚫지 못하게 (Esh·Foulborn 속성, Chaos Damage taken does not bypass Energy Shield while not on Low Life) · 원래 카오스 피해는 에너지 보호막을 지나쳐 체력을 깎는데 체력이 낮지 않으면 → 보호막이 막아 준다. 변종은 마나가 낮지 않을 때를 조건으로 삼는다
- 피해를 되돌릴 수 없다 (Foulborn 속성, Damage cannot be Reflected) · 내 피해는 → 어떤 반사에도 되돌아오지 않는다
- 물리 피해를 마나로 받기 (Foulborn 속성, 30% of Physical Damage is taken from Mana before Life) · 물리 피해만 일부를 → 체력보다 마나에서 먼저 깎는다
- 느려지는 데 하한 (Foulborn 속성, Your Action Speed is at least 90% of base value) · 무엇에 걸리든 → 행동 속도가 거의 그대로다
- 이식물이 대신 맞아 주는 버프 (Graft 속성, Preserving Stillness, Heart of Flame) · 이식물이 켠 막이 → 정해진 양이나 비율만큼 피해를 나 대신 받는다. 속성은 그 몫을 늘린다
- 흡수하는 동안 면역 (Charm 속성 of the Slayer) · 체력을 빨아들이는 중이면 → 기절하지 않거나 출혈의 영향을 받지 않는다. 계속 때리는 것이 방어가 된다
- 내 행동에 따라 아군까지 막기 (Charm 속성 of the Guardian) · 최근에 공격했으면 공격 막기, 주문을 썼으면 주문 막기 확률이 → 나와 가까운 아군 모두에게 붙는다. 쓴 행동의 종류가 받는 방어의 종류를 정한다
- 치명타 피해는 반사되지 않는다 (Charm 속성 of the Assassin) · 내 피해가 되돌아오는 상황에서도 치명타로 낸 피해는 → 돌아오지 않는다
- 위험해지면 폭주 (Charm 속성 Champion's, Gain Adrenaline when you reach Low Life) · 체력이 낮은 구간으로 떨어지는 순간 → 4초 동안 여러 능력이 크게 오른다
- 막은 타격에는 기절하지 않는다 (Charm 속성 of the Gladiator, of the Champion) · 막아 낸 공격이나 요새화 상태에서는 → 기절에 끊기지 않는다
- 이동 속도의 바닥 (Charm 속성 Juggernaut's) · 무엇에 걸려도 → 이동 속도가 기본값 밑으로 내려가지 않는다
- 보호막이 가득하면 억제가 강해진다 (Charm 속성 of the Trickster) · 에너지 보호막이 꽉 차 있으면 주문 억제가 더 많이 막고, 억제했을 때 확률로 → 보호막 재충전이 시작된다
- 맞은 피해를 빨아들이는 물약 (제작대 플라스크 속성, 15% of Damage Taken from Hits is Leeched as Life during Effect) · 플라스크가 듣는 동안 → 맞은 피해의 일부가 체력으로 돌아온다. 반사 피해를 절반쯤 막는 물약 속성도 있다
- 관통당하지 않는 저항 (Necropolis 속성, Fire Resistance cannot be Penetrated) · 정해진 원소 하나는 → 적의 저항 관통이 듣지 않는다
- 근접에 약하고 투사체에 강한 회피 (Keystone Tattoo 속성, Evasion Rating is Doubled against Projectile Attacks / 25% less against Melee Attacks) · 투사체에는 회피가 두 배가 되고 → 근접 공격에는 줄어든다
- 유령 장막 세 장 (Keystone Tattoo 속성, Every 2 seconds, gain a Ghost Shroud) · 2초마다 하나씩 셋까지 쌓이는 장막이 맞을 때마다 하나 사라지며 → 회피에 비례해 보호막을 채운다. 대신 보호막이 회피 수치를 넘지 못한다. 띄엄띄엄 맞으면 강하고 몰아 맞으면 약하다
- 막은 물리 피해가 보호막 재생으로 (Keystone Tattoo 속성, Physical Damage prevented from Hits Recently is Regenerated as Energy Shield / Cannot Recover Energy Shield to above Armour) · 방어도로 줄인 피해가 클수록 → 보호막이 빨리 찬다. 보호막은 방어도 수치를 넘지 못한다
- 회피를 전부 방어도로 (Keystone Tattoo 속성, Converts all Evasion Rating to Armour) · 회피 수치가 모두 → 방어도로 바뀌고 민첩도 회피를 주지 않는다. 확률로 피하던 것을 확실히 줄이는 것으로 바꾼다
- 막기는 두 배, 막아도 아프다 (Keystone Tattoo 속성, Chance to Block is doubled / You take 65% of Damage from Blocked Hits) · 막기 확률이 두 배가 되는 대신 → 막아도 피해의 65%를 받는다. 크게 막는 도박을 자주 조금 막는 안정으로 바꾼다
- 넘친 공격 막기를 주문 막기로 (Keystone Tattoo 속성, Chance to Block Spell Damage for each 1% Overcapped Chance to Block Attack Damage) · 상한을 넘긴 공격 막기 1%마다 주문 막기가 2% 오르는 대신 → 두 막기의 상한이 모두 10% 내려간다
- 두 배 방어도와 낮은 천장 (Keystone Tattoo 속성, 100% chance to Defend with 200% of Armour / Maximum Damage Reduction for any Damage Type is 50%) · 방어도가 늘 두 배로 계산되는 대신 → 어떤 피해도 절반 넘게 줄이지 못한다
- 끊기지 않는 재충전 (Keystone Tattoo 속성, Energy Shield Recharge is not interrupted by Damage if Recharge began Recently / 40% less Recharge Rate) · 막 시작된 보호막 재충전은 맞아도 이어지는 대신 → 차는 속도가 크게 느리다
- 보호막 재충전이 체력을 채운다 (Keystone Tattoo 속성, Energy Shield Recharge instead applies to Life) · 쉬면 차오르는 보호막의 규칙이 → 체력으로 옮겨 간다. 대신 체력 재생과 흡수 회복 상한은 절반이 된다
- 체력 재생이 보호막을 채운다 (Keystone Tattoo 속성, Life Regeneration is applied to Energy Shield instead) · 체력을 채우던 재생이 → 보호막에만 들어간다
- 연달아 맞으면 약해지는 갑옷 (Keystone Tattoo 속성, 20% less Attack Damage taken if you haven't been Hit by an Attack Recently) · 한동안 공격에 안 맞았으면 피해를 덜 받고, 방금 맞았으면 피해를 더 받되 회피가 오른다 → 첫 한 방에 강하고 연타에 약하다
- 주문 억제를 완전 회피로 (Keystone Tattoo 속성, instead apply to Chance to Dodge Spell Hits at 50% of their value) · 주문 피해를 줄이던 능력의 절반이 → 주문을 통째로 피할 확률로 바뀐다. 상한은 75%다
- 능력치의 기본 보너스 바꾸기 (Keystone Tattoo 속성, Dexterity provides no inherent bonus to Evasion Rating, Intelligence provides no inherent bonus to Energy Shield) · 민첩이 회피 대신 주문 억제를, 지능이 보호막 대신 상태이상 지속 감소를 → 준다
- 체력 1, 카오스 면역 (Keystone Tattoo 속성, Maximum Life becomes 1, Immune to Chaos Damage) · 최대 체력이 1이 되는 대신 → 카오스 피해를 전혀 받지 않는다. 보호막만 믿고 싸운다
- 회피를 버리고 기절 면역 (Keystone Tattoo 속성, Cannot Evade enemy Attacks / Cannot be Stunned) · 적의 공격을 절대 피하지 못하는 대신 → 기절하지 않는다
- 마나가 피해의 40%를 받는다 (Keystone Tattoo 속성, 40% of Damage is taken from Mana before Life) · 받는 피해의 큰 몫이 → 마나에서 먼저 빠진다. 마나가 제2의 체력이 된다
- 치명타로 맞은 피해를 되돌리기 (Runegraft of Restitching) · 치명타에 맞으면 → 그 피해의 40%가 시간을 두고 체력으로 돌아온다
- 막 시작된 지속 피해는 절반 (Keystone Tattoo 속성, Take 50% less Damage over Time if you've started taking Damage over Time in the past second / 100% more Duration of Ailments on you) · 지속 피해를 받기 시작한 지 1초 안이면 절반만 받는 대신 → 내게 걸린 상태이상이 두 배 오래간다. 짧게 들락거리면 이득이고 오래 서 있으면 손해다
- 재충전을 버리고 흡수로 채우는 보호막 (Keystone Tattoo 속성, Cannot Recharge Energy Shield / Leech Energy Shield instead of Life) · 쉬어서 차는 보호막이 사라지고 → 때려서 빨아들인 것이 체력 대신 보호막을 두 배 상한으로 채운다
- 한 번 기절하면 잠시 면역 (Viscera 속성, Greater Golemic Stone) · 기절했거나 기절시킬 타격을 막은 뒤 2초 동안 → 다시 기절하지 않는다. 연속 기절로 죽는 일을 막는다
- 기절시킨 타격의 피해를 되찾기 (Viscera 속성, Greater Justicar's Helm) · 나를 기절시킨 타격으로 받은 피해의 일부가 → 체력으로 돌아온다
- 소환수가 먼저 맞아 준다 (Viscera 속성, Greater Ornate Torso) · 내가 맞을 피해의 일부가 → 소환수의 체력에서 먼저 빠진다
- 투사체 막기를 두 번 굴리기 (Viscera 속성, Greater Armoured Leg) · 투사체 공격을 막을 때 → 두 번 굴려 하나만 성공해도 막는다
- 원소 피해를 한 종류로 모아 받기 (Viscera 속성, Greater Solar Shield, Greater Crescent Blade, Searing Exarch's Descry) · 다른 원소로 맞은 피해의 일부가 → 화염이나 냉기로 바뀐다. 한 저항만 높게 올려도 버틴다
- 지속 물리 피해를 카오스로 (Viscera 속성, Greater Chaos Golem's Core) · 출혈처럼 시간에 걸친 물리 피해의 일부가 → 카오스 피해로 바뀐다

## 21. 아이템의 속성을 얻고 지키고 바꾸는 방법

검색어: 제작, 타락, 영향력, 잠금, 변이, 문신

- 바알 오브로 붙는 타락 속성 (타락 아이템 속성, ModCorrupted) · 타락시킨 장비에 → 평소 그 부위에 붙지 않는 속성이 붙는다. 저항 최대치, 소켓 젬 레벨, 스킬 부여, 특성 나무의 큰 특성까지 섞여 있다
- 같은 속성의 세 단계 조건 (Eldritch 내재 속성, EldritchImplicit, UniquePresence, PinnaclePresence) · 속성마다 언제나, 고유 적 근처, 최고 보스 근처의 세 판본이 있어 → 고르게 쓸지 보스전에 걸지 정하게 한다
- 영향력 속성 (Shaper, Elder, Crusader, Redeemer, Hunter, Warlord) · 엔드게임 세력의 힘이 깃든 장비에만 → 그 세력의 이름이 붙은 속성이 나온다. 이름이 Shaper's, of the Hunt처럼 출신을 알려 준다
- 승급된 영향력 속성 (Elevated Shaper's, of the Elevated Hunt) · 영향력 속성을 한 단계 올리면 → 원래 효과가 커지고 관련된 두 번째 줄이 덧붙는다. 레벨만 주던 줄에 품질이나 면역이 더해진다
- 변이된 고유 장비 (Foulborn 속성, MutatedUnique) · 정해진 능력을 가진 고유 장비가 변이하면 → 원래 줄 대신 새 규칙 하나가 들어간다. 이름 붙은 장비를 다른 용도로 쓰게 만들고 벌칙만 남은 결과도 있다
- 몸에 이식한 별도 스킬 (Graft 속성, Skills used by this Graft) · 이식물은 스스로 스킬을 쓰는 장비이고 속성도 → 그 이식물이 쓰는 스킬에만 듣는다. 이름 붙은 스킬(Violent Desire, Call the Pyre 등)마다 전용 속성이 있다
- 속성 절반을 잠그고 다시 굴리기 (제작대 속성, 1 Prefix Modifier cannot be changed, Suffix Modifiers cannot be changed) · 이 줄이 붙어 있으면 다음 제작 때 앞쪽이나 뒤쪽 속성이 → 바뀌지 않고 보존된다. 좋은 절반을 지키며 나머지만 다시 굴린다. 하나, 둘, 전부를 지키는 세 단계가 있다
- 나올 속성의 종류를 막기 (제작대 속성, Cannot roll Attack Modifiers, Cannot roll Caster Modifiers) · 이 줄이 붙은 장비에는 → 공격용이나 주문용 속성이 새로 붙지 않는다. 뽑기 통에서 원치 않는 것을 미리 뺀다
- 제작 속성을 셋까지 (제작대 속성, Can have up to 3 Crafted Modifiers) · 원래 하나인 직접 제작 속성을 → 세 개까지 붙일 수 있다. 대신 이 줄 자체가 한 자리를 먹는다
- 장막에 가려진 속성 (장막 속성, ModVeiled, Catarina's, of the Order) · 배신자 조직의 이름이 붙은 속성은 → 그들을 상대해 얻는 별도 줄기다. 같은 이름 아래 이득만 있는 판본과 벌칙이 섞인 판본이 함께 있다
- 근접 무기 전용 물약 (틴크처 속성, of Overpowering, of Elimination, of Pouring) · 켜 둔 동안 근접 무기 공격에만 → 저항 관통, 체력 낮은 적 추가 피해, 처치 시 플라스크 충전, 맞힐 때 회복이 붙는다
- 악명 높은 용병의 속성 (용병 속성, Infamous, of Infamy) · 용병에게서 온 장비에 → 특정 스킬이나 보조 젬 하나를 콕 집어 규칙을 바꾸는 줄이 붙는다
- 타락해야 켜지는 합성 속성 (Synthesis 속성, if Corrupted) · 장비가 타락한 상태면 → 체력, 피해, 속도, 저항, 저주 면역이 켜진다. 되돌릴 수 없는 도박을 한 뒤에야 값을 한다
- 문신으로 특성을 덮어쓰기 (Tattoo 속성, Limited to 1 Keystone Tattoo) · 특성 나무에서 이미 찍은 칸에 문신을 새기면 → 원래 효과 대신 문신의 규칙이 들어간다. 강한 종류는 하나씩만 새길 수 있다
- 이웃 특성 수를 따지는 문신 (Tattoo 조건, Requires that no more than 1 adjacent Passive Skills to be allocated, Requires at least 7 adjacent Passive Skills to be allocated) · 새길 칸 옆의 찍힌 특성이 하나 이하이거나 일곱 이상이어야 → 문신을 쓸 수 있다. 외진 끝이나 빽빽한 묶음을 일부러 만든다
- 왼손의 이식 룬 (Runegraft 속성, Runegraft of the Sinistral, Runegraft of the Gauche) · 보조 손 무기의 공격 속도를 올리거나 → 보조 손 타격이 적의 원소 저항을 거꾸로 치게 한다. 양손 무기를 똑같이 보지 않게 된다
- 무기에서 자라는 작은 나무 (Crucible 속성, WeaponTree) · 무기와 방패마다 고유한 작은 특성 나무가 있어 → 쓰면서 갈림길의 특성을 골라 연다. 한 줄에 이득과 손해가 짝지어진 것이 많다
- 장비의 다른 줄을 키우는 특성 (Crucible 속성, Explicit Life Modifier magnitudes, Implicit Modifier magnitudes) · 이 무기에 붙은 체력, 속도, 치명타, 저항 같은 정해진 종류의 속성이나 내재 속성만 → 값이 커진다. 이미 붙은 속성에 맞춰 고르게 한다
- 방패의 다른 수치를 무기로 (Crucible 속성, WeaponTreeSkillShieldCrushSpectralShieldThrowUniqueHelmet) · 방어도나 회피로 피해를 얻던 방패 공격이 → 방패의 에너지 보호막으로 번개 피해를 얻는다. 쓸 방패가 완전히 달라진다
- 고유 장비 한 점에 묶인 능력 (Vestigial 속성, Divergent) · 343줄이 저마다 고유 장비의 이름과 짝지어져 있고 → 내부 이름에 그 장비를 대표하는 능력 하나가 적혀 있다. 문장으로 된 설명은 자료에 없다
- 몬스터의 몸 조각이 주는 능력 (Viscera 속성, Lesser Scorched Arm, Greater Scorched Arm) · 쓰러뜨린 몬스터의 머리, 팔, 다리 같은 조각마다 → 그 몬스터다운 능력 하나가 붙는다. 작은 것과 보통 것은 같은 능력의 크기만 다르고, 큰 것(Greater)은 규칙이 다른 효과로 바뀌는 일이 많다

## 22. 장비가 젬, 소켓, 특성 나무를 다시 쓴다

검색어: 소켓, 젬 레벨, 보조 젬, 특성 나무, 보석, 다른 장비 조건

- 큰 특성을 장비로 얻기 (타락 아이템 속성, Resolute Technique, Glancing Blows, Point Blank, Versatile Combatant, Unwavering Stance) · 타락한 장비를 입으면 → 특성 나무에서 찍어야 하는 규칙 변경 특성을 장비가 대신 준다. 장점과 함께 그 특성의 단점도 따라온다
- 스킬을 주는 장비 (타락 아이템 속성, Grants Level 23 Zealotry, Grants Level 21 Hatred) · 입고 있는 동안 → 젬이 없어도 오라나 저주를 쓸 수 있다. 젬 자리를 아낀다
- 보조 젬이 들어 있는 장비 (타락 아이템 속성, Socketed Gems are Supported by) · 이 장비에 꽂은 젬은 → 보조 젬을 따로 꽂지 않아도 그 효과를 받는다. 연쇄, 갈래, 근접 확산, 기절 시 시전, 치명타 시 시전 등이 있다
- 특정 꼬리표의 소켓 젬 레벨 (타락 아이템 속성, +2 to Level of Socketed Curse Gems) · 저주, 오라, 함성, 함정, 소환수, 지속시간처럼 꼬리표가 맞는 젬을 이 장비에 꽂으면 → 레벨이 오른다. 어느 젬을 어느 부위에 꽂을지 고르게 한다
- 소켓 스킬 비용 배율 (타락 아이템 속성, SocketedSkillsManaMultiplierCorrupted) · 이 장비에 꽂은 스킬만 → 비용과 예약이 조금 싸진다
- 심연 소켓 (Delve 속성, Has 1 Abyssal Socket) · 장비에 → 전용 보석을 끼우는 특별한 구멍이 생긴다. 붙은 속성 자체가 다른 속성을 넣을 자리가 된다
- 소켓에 꽂은 스킬만 세지는 장비 (Delve 속성, Socketed Skills deal more Spell Damage, Socketed Attacks have -15 to Total Mana Cost) · 이 장비에 꽂은 스킬에만 → 큰 피해, 속도, 비용 할인이 붙는다. 주력 스킬의 자리를 이 장비로 옮기게 한다
- 보조 젬과 능력치가 한 줄에 (Shaper·Elder 속성, Socketed Gems are Supported by Level 20 Spell Echo Support / increased Cast Speed) · 속성 하나로 → 소켓 젬에 보조 젬 효과가 붙고 어울리는 능력치도 함께 오른다. 소켓 수보다 많은 보조를 받는 셈이다
- 큰 특성을 주는 접미사 (of the Sentinel 속성, Ghost Dance, Iron Will, Elemental Equilibrium) · 희귀 장비의 속성 한 줄로 → 특성 나무의 규칙 변경 특성을 얻는다
- 큰 특성이 딸린 마나 (Elevated Elder 속성, Transfiguration of Mind) · 최대 마나 증가와 함께 → 마나 보너스가 피해에도 적용되는 특성이 붙는다
- 소켓 보석의 효과를 키우는 장비 (Abyssal 속성, increased Effect of Socketed Rare Murderous Eye Jewels) · 심연 소켓에 끼운 정해진 종류와 등급의 보석만 → 효과가 훨씬 커진다. 희귀 등급용과 마법 등급용이 따로 있다
- 소켓 젬만 빠르게 하거나 예약을 깎기 (Essence·Hunter 속성, Socketed Gems have 16% more Attack and Cast Speed, Socketed Gems have increased Reservation Efficiency) · 이 장비에 꽂은 젬만 → 곱으로 빨라지거나 예약이 싸지거나 지속 피해가 커진다
- 기절해도 끊기지 않는 소켓 공격 (Elevated Conquest 속성, Ignore Stuns while using Socketed Attack Skills) · 이 장비에 꽂은 공격을 쓰는 동안 → 기절에 끊기지 않고 비용도 크게 줄어든다
- 젬 하나만 꽂았을 때 레벨 폭증 (Essence 속성, +6 to Level of Socketed Gems while there is a single Gem Socketed in this Item) · 이 장비에 젬을 딱 하나만 꽂으면 → 그 젬 레벨이 크게 오른다. 보조 젬 자리를 전부 버리는 대가다
- 다른 장비를 비워야 커지는 방어 (Essence·Foulborn 속성, increased Global Defences if there are no Defence Modifiers on other Equipped Items) · 나머지 장비에 방어 속성이 하나도 없으면 → 이 장비 하나가 큰 방어를 준다. 한 부위에 방어를 몰고 나머지는 다른 데 쓰게 한다
- 반지 자리에 따라 다른 효과 (Essence·Foulborn 속성, Left ring slot, Right ring slot) · 왼손에 끼느냐 오른손에 끼느냐에 따라 → 주문 봉인 수나 충격파 횟수, 회피나 방어도처럼 다른 효과가 켜진다
- 비용이 0인 이동 스킬 (Shaper 속성, Socketed Movement Skills Cost no Mana) · 이 장비에 꽂은 이동 스킬은 → 마나를 쓰지 않는다
- 큰 특성 접미사 모음 (of the Sentinel 속성, Hex Master, Elemental Overload, Minion Instability, Eldritch Battery, Avatar of Fire, Blood Magic, Vaal Pact) · 이름 접미사가 같은 한 묶음에서 → 특성 나무의 큰 특성 가운데 하나가 나온다. 서른 개 가까운 규칙 변경이 장비 한 줄로 돌아다닌다
- 타락한 장비가 없어야 켜지는 방어 (Foulborn 속성, if no Equipped Items are Corrupted) · 입은 장비 가운데 타락한 것이 하나도 없으면 → 체력이 보호막으로도 쌓이거나 체력 재생이 보호막에도 듣는다. 타락 보너스를 전부 포기하는 조건이다
- 소켓이 전부 빨강일 때 (Foulborn 속성, You have Immortal Ambition while all Socketed Gems are Red, Recouped as Life per Socketed Red Gem) · 꽂은 젬이 모두 빨간색이면 → 큰 특성을 얻는다. 빨간 젬 수만큼 피해를 체력으로 되돌리는 판본도 있다
- 능력치 요구 무시 (Foulborn 속성, Ignore Attribute Requirements of Socketed Gems) · 이 장비에 꽂은 젬은 → 힘, 민첩, 지능이 모자라도 쓸 수 있다. 파란 소켓의 젬만 무시하는 판본도 있다
- 특성 나무의 범위를 다시 쓰는 보석 (Foulborn 속성, Allocated Notable Passive Skills in Radius grant nothing, Grants all bonuses of Unallocated Notable Passive Skills in Radius) · 보석 둘레의 특성 가운데 찍은 큰 특성은 효과가 사라지고 찍지 않은 것은 공짜로 준다 → 큰 특성을 일부러 피해서 길을 짜게 된다
- 작은 특성만 두 배 (Foulborn 속성, 100% increased Effect of non-Keystone Passive Skills in Radius / Notable Passive Skills in Radius grant nothing) · 둘레의 큰 특성은 꺼지고 → 작은 특성의 효과가 두 배가 된다
- 이어지지 않은 큰 특성 찍기 (Foulborn 속성, Keystone Passive Skills in Radius can be Allocated without being connected to your tree) · 보석 둘레의 규칙 변경 특성은 → 길을 잇지 않고도 찍을 수 있다
- 저항 특성이 다른 것도 준다 (Foulborn 속성, Passives granting Lightning Resistance in Radius also grant increased Maximum Energy Shield) · 보석 둘레의 저항 특성이 → 체력, 마나, 보호막이나 카오스 피해 전환까지 함께 준다
- 둘레 특성 개수에 따른 조건 (Foulborn 속성, With Small Passives Allocated in Radius, If no Notables Allocated in Radius, you gain 1 of its Modifiers) · 보석 둘레에 작은 특성을 정해진 만큼 찍거나 큰 특성을 하나도 찍지 않으면 → 희귀 몬스터를 죽일 때 그 능력을 20초 동안 빼앗는다
- 꽂은 젬 색깔 수만큼 (Graft 타락 속성, for each Green Skill Gem you have socketed) · 장비 전체에 꽂은 초록 젬이나 파란 젬이 많을수록 → 쿨다운이나 상태이상 효과가 좋아진다. 젬의 색 구성이 능력치가 된다
- 무기와 자세에 묶인 보석 (Jewel 속성, while Dual Wielding, while holding a Shield, while wielding a Staff) · 특성 나무에 끼우는 보석은 → 특정 무기나 방패를 들었을 때만 듣는 피해, 속도, 치명타, 막기를 준다. 무기를 바꾸면 보석도 갈아야 한다
- 다른 전직의 능력 조각을 담은 보석 (Jewel Charm 속성, Deadeye's, of the Slayer, Necromancer's) · 보석의 속성 이름이 직업 전직 이름으로 되어 있고 → 그 전직의 대표 능력을 작은 값으로 빌려 준다. 다른 직업의 규칙을 섞어 쓰게 한다
- 특성 나무에 가지를 덧붙이는 보석 (Cluster Jewel 속성, 1 Added Passive Skill is) · 보석을 끼우면 특성 나무 끝에 새 가지가 자라고 속성에 이름이 적힌 큰 특성이 → 그 가지에 놓인다. 나무의 일부를 아이템으로 제작하는 셈이다
- 가지의 작은 특성마다 덧붙는 능력 (Cluster Jewel 속성, Added Small Passive Skills also grant) · 새 가지의 작은 특성 하나하나에 → 체력, 저항, 속도 같은 작은 값이 붙는다. 가지에 작은 특성이 많을수록 이득이 곱해진다. 작은 특성의 효과 자체를 키우는 줄(Potent)도 있다
- 어떤 색 젬이든 소켓 보너스 (Necropolis 속성, Gems Socketed always have the Quality bonus from Socket Colour) · 소켓 색과 젬 색이 맞아야 받는 품질 보너스를 → 언제나 받는다
- 요구 능력치가 없는 장비 (Necropolis 속성, Has no Attribute Requirements) · 이 장비는 → 누구나 낄 수 있다
- 소켓이 하나 생기는 장비 (Synthesis 속성, Has 1 Socket) · 원래 소켓이 없는 부위에도 → 젬을 꽂을 구멍이 하나 생긴다
- 장갑을 키우고 신발을 깎기 (Runegraft of the Bound) · 장갑의 모든 능력이 커지고 → 신발의 능력은 그만큼 줄어든다. 어느 부위에 좋은 물건을 둘지 바뀐다
- 이어지지 않은 소켓마다 피해 (Runegraft of the Jeweller) · 양손 무기의 소켓이 서로 이어져 있지 않을수록 → 피해가 커진다. 원래 이으려고 애쓰던 것을 거꾸로 만든다
- 모든 보조 젬 레벨 (Runegraft of Gemcraft) · 특별 등급이 아닌 보조 젬은 → 어디에 꽂혀 있든 레벨이 하나 오른다
- 떨어진 큰 특성 얻기 (Crucible 속성, WeaponTreeNotableDaggerBackstabbing, WeaponTreeNotableShieldDeflection) · 무기에 적힌 특성 나무의 특성 하나를 → 길을 잇지 않고 얻는다. 대신 치명타나 막기를 조금 잃는다
- 신발을 비우고 장갑을 키우기 (Viscera 속성, Scholar's Leg, Smouldering Leg) · 장갑이나 신발 한 부위의 능력이 커지고 → 큰 조각은 다른 부위를 크게 깎는 대신 더 크게 키운다
- 신화 보스의 머리가 주는 큰 특성 (Viscera 속성, Sirus' Head, Purifier's Head) · 보스의 머리를 쓰면 → 체력, 마나, 보호막 보너스가 피해에도 적용되는 특성 같은 규칙 변경 특성을 얻는다

## 23. 싸움과 상관없는 속성도 섞여 있다

검색어: 낚시, 판매, 금화, 정보, 농담

- 타락한 물고기 (타락 아이템 속성, V2CanCatchCorruptFishCorrupted) · 낚싯대에 붙으면 → 타락한 물고기를 낚을 수 있다. 전투와 상관없는 속성이 장비 속성 목록에 섞여 있다
- 비싸게 팔리는 아이템 (Delve 속성, DoubleModSellPrice1) · 전투 능력 대신 → 상점에 팔 때 값이 크게 오르는 속성이 자리를 차지한다
- 낚싯대 전용 속성 (낚시 속성, Rhoa Feather Lure, Karui Stone Hook, Fishing Pool Consumption) · 낚싯대에는 미끼, 바늘, 낚싯줄 강도, 낚는 거리, 낚시터가 줄어드는 정도를 정하는 → 전용 속성이 붙는다. Foulborn 쪽에도 특별한 미끼와 물고기 소원 강화가 있다
- 미니맵에 뜨는 강한 적 (Foulborn 속성, Rare and Unique Enemies within 120 metres have Minimap Icons) · 멀리 있는 희귀와 고유 적이 → 지도에 표시된다. 전투력 대신 정보를 준다
- 몸이 작아진다 (타락 보석 속성, reduced Character Size) · 끼면 → 캐릭터가 1% 작아진다. 능력과 거의 상관없는 겉모습 속성이다
- 보호막으로 밝히는 시야 (제작대 속성, Light Radius is based on Energy Shield instead of Life) · 체력이 줄면 시야가 좁아지던 것이 → 에너지 보호막을 기준으로 바뀐다. 전투력과 무관한 편의 속성이다
- 낚시만 망치는 벌칙 (Scourge 속성, Cannot Fish while standing in Water, Fish Rot upon being Caught) · 물에 들어가면 낚시를 못 하거나 잡은 물고기가 썩는다 → 벌칙과 이득이 모두 낚시 안에서 끝나는 줄도 있다. 낮에 잡은 물고기가 커지는 이득 줄이 짝이다
- 팔면 화폐가 나오는 특성 (Crucible 속성, WeaponTreeSellNodeDivineOrb, WeaponTreeSellNodeDouble) · 전투력 대신 이 아이템을 상점에 팔 때 → 정해진 제작 화폐가 더 나온다. 판매 특성을 두 배로 만드는 특성도 있다. 무기를 쓸지 돈으로 바꿀지 고른다
- 진실을 말하는 물고기 (Crucible 낚시 속성, WeaponTreeFishingFishAlwaysTellTruthWithThisRod, WeaponTreeFishingGhastlyFishermanSpawnsBehindYou, WeaponTreeFishingValakoAidPerStormyDay) · 낚싯대의 나무에서는 물고기가 거짓말을 못 하거나, 유령 어부가 늘 등 뒤에 나타나거나, 폭풍 치는 날마다 신의 도움이 커진다 → 뜻이 숨겨진 농담과 비밀을 능력처럼 적어 둔다. 옛 장화가 덜 걸리게 하는 줄도 있다
- 처치하면 동전 소나기 (Viscera 속성, Smuggler's Hand) · 적을 죽일 때 가끔 → 금화가 쏟아진다. 감정 두루마리를 더 떨어뜨리는 조각도 있다

## 24. 지도에 붙는 속성이 빌드를 가린다

검색어: 지도, 던전, 난이도 조절, 금지 조건

- Vaal이 사는 지역 (Delve 지도 속성, Area is inhabited by the Vaal) · 지역의 몬스터 종족이 정해지고 → 떨어지는 아이템이 확률로 타락한 채 나온다. 타락한 아이템은 보통 더 손볼 수 없어 득실이 섞인다
- 침입한 보스를 부르는 지도 속성 (Kirac 속성, Area is inhabited by an additional Invasion Boss) · 지역에 → 원래 없던 보스가 하나 더 들어온다
- 지도 속성의 기본 구조 (지도 속성, ModMap) · 지도에 속성이 붙을수록 → 그 지역이 위험해진다. 몬스터를 강하게 하는 줄과 플레이어를 약하게 하는 줄로 나뉘고, 자기 빌드가 견디는 줄을 골라 들어가게 된다
- 회복을 없애는 지도 (지도 속성, Players cannot Regenerate Life, Mana or Energy Shield) · 이 지도에서는 → 체력, 마나, 에너지 보호막이 저절로 차지 않는다. 재생에 기댄 사람은 아예 들어갈 수 없다
- 피해가 되돌아오는 지도 (지도 속성, Monsters reflect Physical Damage, Monsters reflect Elemental Damage) · 몬스터를 때리면 → 그 피해의 일부가 나에게 돌아온다. 피해가 클수록 위험해 강한 사람이 자기 공격에 죽는다
- 흡수가 막히는 지도 (지도 속성, Monsters cannot be Leeched from) · 때려서 체력을 되찾는 방식이 → 통하지 않는다
- 저항 상한을 깎는 지도 (지도 속성, Players have minus to all maximum Resistances) · 저항을 아무리 쌓아도 → 상한 자체가 낮아져 원소 피해가 훨씬 아프다. 장비로 메울 수 없다
- 저주가 안 통하는 지도 (지도 속성, Monsters are Hexproof, less effect of Curses on Monsters) · 몬스터에게 → 저주가 걸리지 않거나 약하게 걸린다
- 느려지지도 도발되지도 않는 몬스터 (지도 속성, Monsters cannot be Taunted, Monsters' Action Speed cannot be modified to below Base Value) · 몬스터에게 → 도발, 감속, 냉각 같은 통제가 듣지 않는다. 기절하지 않는 몬스터가 체력까지 많아지는 줄도 있다
- 통제 수단을 하나씩 막는 지도 (지도 속성, Players cannot inflict Exposure, Monsters have chance to Avoid Elemental Ailments, chance to avoid Poison, Impale, and Bleeding) · 저항 노출, 원소 상태이상, 중독과 꿰뚫기를 → 막거나 피한다. 특정 피해 방식만 골라 무력하게 만든다
- 버프가 빨리 꺼지는 지도 (지도 속성, Buffs on Players expire faster) · 내게 걸린 이로운 효과가 → 더 빨리 사라진다. 물약과 버프를 돌리는 박자가 깨진다
- 플레이어 수치를 곱으로 깎는 지도 (지도 속성, less Area of Effect, less Cooldown Recovery Rate, less Accuracy Rating, reduced Flask Charges, less Recovery Rate) · 범위, 쿨다운, 명중, 오라 효과, 플라스크 충전, 회복 속도 가운데 하나가 → 줄어든다
- 맞으면 점점 약해지는 지도 (지도 속성, Monsters Inflict Withered on Hit) · 몬스터에게 맞을 때마다 → 카오스 피해를 더 받는 중첩이 쌓이고, 몬스터는 카오스 피해까지 추가로 준다
- 무조건 불타는 지도 (지도 속성, All Monster Damage from Hits always Ignites) · 피해 종류와 상관없이 맞으면 → 반드시 불이 붙는다
- 보스만 강해지는 지도 (지도 속성, Unique Boss deals increased Damage, Unique Boss has increased Life) · 잡몹은 그대로 두고 → 끝의 보스만 피해와 속도, 또는 체력과 범위가 커진다

## 25. 켜 둔 오라에 따라 능력이 달라지는 보석, Watcher's Eye

검색어: Watcher's Eye, 오라 조건, 단일 오라

- 켠 오라가 속성을 정하는 보석 (Watcher's Eye) · 속성마다 오라 이름이 적혀 있고 그 오라의 영향을 받는 동안에만 → 능력이 켜진다. 보석이 오라 하나를 전혀 다른 것으로 키우므로, 켜 둔 오라에 맞는 줄을 찾거나 줄에 맞춰 오라를 바꾸게 된다
- 오라 하나만 허락하는 판본 (Watcher's Eye, Aura Skills other than Anger are Disabled) · 이름이 적힌 오라 말고는 모두 꺼지는 대신 → 내 오라가 나에게 크게 세지고 그 오라만의 특별한 규칙이 하나 붙는다. 여럿을 켜던 습관을 하나에 거는 선택으로 바꾼다
- 방어도 오라에 막기와 치명타 방어 (Watcher's Eye, Determination) · Determination이 켜져 있으면 → 물리 감소, 공격 막기, 치명타 추가 피해 감소, 물리 반사 방지, 방어도 가운데 하나를 얻는다. 방어도가 못 막는 구멍을 하나씩 메운다
- 회피 오라에 실명 되갚기 (Watcher's Eye, Grace) · Grace가 켜져 있으면 → 나를 맞힌 적이 확률로 눈이 멀거나, 공격을 피할 확률, 주문 억제, 이동 속도가 오른다. 한 번 맞으면 다음은 빗나가게 만든다
- 보호막 오라에 빠른 재충전 (Watcher's Eye, Discipline) · Discipline이 켜져 있으면 → 보호막 재충전이 일찍 시작되거나, 매초 차거나, 맞힐 때마다 차거나, 주문 막기를 얻는다. 쉬어서 채울지 때려서 채울지 고른다
- 번개 오라에 마나와 보호막 흡수 (Watcher's Eye, Wrath) · Wrath가 켜져 있으면 → 번개 피해가 마나나 보호막으로 돌아오거나, 저항을 뚫거나, 물리가 번개로 바뀌거나, 치명타 확률이 오른다. 공격 오라가 생존 수단을 겸한다
- 화염 오라에 체력 흡수와 치명타 피해 (Watcher's Eye, Anger) · Anger가 켜져 있으면 → 화염 피해의 일부가 체력으로 돌아오거나, 치명타 피해가 커지거나, 물리가 화염으로 바뀌거나, 저항을 뚫는다
- 냉기 오라에 기본 치명타 확률 (Watcher's Eye, Hatred) · Hatred가 켜져 있으면 → 기본 치명타 확률 자체가 더해지거나, 고정 냉기 피해, 전환, 저항 관통을 얻는다
- 재생 오라가 흡수와 물약까지 (Watcher's Eye, Vitality) · Vitality가 켜져 있으면 → 피해의 일부가 체력으로 돌아오거나, 맞힐 때 체력을 얻거나, 물약 회복과 회복 속도가 커진다. 값싼 오라 하나가 회복 방식 전부의 자리가 된다
- 마나 오라로 비용과 방어를 함께 (Watcher's Eye, Clarity) · Clarity가 켜져 있으면 → 스킬 비용이 고정량만큼 줄거나, 피해를 마나로 먼저 받거나, 받은 피해가 마나로 돌아오거나, 최대 마나의 일부가 보호막으로도 쌓인다
- 스킬을 쓰면 가끔 마나 뭉치 (Watcher's Eye, Clarity) · Clarity가 켜진 채 스킬을 쓸 때 확률로 → 최대 마나의 10%가 돌아온다. 자주 쓸수록 이득이다
- 속도 오라에 통과와 디버프 단축 (Watcher's Eye, Haste) · Haste가 켜져 있으면 → 늘 적의 몸을 뚫고 지나가거나, 처치할 때 폭주하거나, 이동 스킬 쿨다운이 빨리 돌거나, 해로운 효과가 빨리 끝난다
- 순수 오라 셋의 피해 모아 받기 (Watcher's Eye, Purity of Fire, Purity of Ice, Purity of Lightning) · 저항 오라 하나를 켜면 다른 두 원소로 받을 피해의 일부가 → 그 오라의 원소로 바뀐다. 가장 높은 저항으로 나머지를 막는다. 물리 피해를 그 원소로 받는 줄도 있다
- 순수 오라의 완전 면역 (Watcher's Eye, Immune to Ignite while affected by Purity of Fire, Immune to Freeze, Immune to Shock) · 짝이 맞는 순수 오라를 켜면 → 점화, 빙결, 감전에 아예 걸리지 않는다. 같은 원소의 바닥, 저주, 반사까지 막는 줄이 따로 있다
- 종합 저항 오라에 카오스 저항 (Watcher's Eye, Purity of Elements) · Purity of Elements가 켜져 있으면 → 이 오라가 원래 다루지 않는 카오스 저항이 크게 오르거나, 원소 저항 상한이 오르거나, 물리 피해가 한 원소로 바뀐다
- 명중 오라에 플라스크 충전 (Watcher's Eye, Precision) · Precision이 켜져 있으면 → 치명타마다 플라스크가 차거나, 실명하지 않거나, 공격 속도와 치명타 피해가 오른다
- 물리 오라에 꿰뚫기와 두 배 피해 (Watcher's Eye, Pride) · Pride를 쓰는 동안 → 꿰뚫기를 걸 확률이 생기거나, 꿰뚫기가 두 번 더 남거나, 맞은 적이 위협에 빠지거나, 가끔 두 배로 친다
- 지속 피해 오라에 중독과 출혈 무시 (Watcher's Eye, Malevolence) · Malevolence가 켜져 있으면 → 내가 거는 지속 피해가 빨라지거나 세지고, 나는 중독이나 출혈의 영향을 받지 않는다. 회복 속도를 올리는 줄도 있다
- 주문 오라가 신성한 땅을 무기로 (Watcher's Eye, Zealotry) · Zealotry가 켜져 있으면 → 내가 만든 신성한 땅 위의 적이 피해를 더 받거나, 그 적에게 치명타가 잘 터지거나, 땅을 만들 때 주문 강화 버프를 얻는다. 적을 땅 위에 세워 두게 한다
- 오라가 저주 하나를 막는다 (Watcher's Eye, Unaffected by Vulnerability while affected by Determination) · 오라마다 짝지어진 저주 하나가 정해져 있어 → 그 오라를 켜면 해당 저주가 듣지 않는다. 방어도 오라는 물리 취약, 회피 오라는 약화, 속도 오라는 감속 저주를 맡는다
- 하나만 켤 때의 충전 상한 (Watcher's Eye 단일 오라 판본, Determination, Discipline, Grace) · 방어 오라 하나만 켜면 → 인내, 권능, 광분 충전의 최대치가 각각 하나 오른다
- 하나만 켤 때의 확정 상태이상 (Watcher's Eye 단일 오라 판본, Anger, Hatred, Wrath) · 공격 오라 하나만 켜면 → 화염은 저항 감소, 냉기는 치명타 취약, 번개는 적 피해 감소를 언제나 건다
- 하나만 켤 때의 저주와 폭발 (Watcher's Eye 단일 오라 판본, Malevolence, Pride, Zealotry) · 지속 피해 오라는 저주를 하나 더 걸게 하고, 물리 오라는 처치한 적을 확률로 터뜨리고, 주문 오라는 나를 저주의 영향에서 뺀다 → 오라 하나가 빌드의 중심 규칙이 된다
- 하나만 켤 때 맞으면 몰아서 회복 (Watcher's Eye 단일 오라 판본, Vitality) · 재생 오라만 켜 두고 맞으면 → 1초 동안 체력의 15%가 찬다
- 하나만 켤 때의 나머지 보상 (Watcher's Eye 단일 오라 판본, Clarity, Haste, Precision, Purity of Fire) · 마나 오라는 주문 강화 버프를 거의 두 배로, 속도 오라는 모든 행동 속도를, 명중 오라는 치명타 확률을 곱으로 올리고, 순수 오라는 다른 원소 피해의 30%를 자기 원소로 돌린다 → 켜지 못한 오라 여럿의 몫을 한 줄이 대신한다
- 쇠뇌병 소환 전용 줄 (Summoned Arbalists, 자료에는 Watcher's Eye 묶음에 들어 있음) · 오라와 상관없이 소환한 쇠뇌병에게만 → 관통, 갈래, 연쇄, 셋으로 쪼개짐, 추가 투사체, 피해 종류의 완전 전환, 저항 노출과 상태이상이 붙는다. 같은 소환수 하나를 여러 방향으로 바꾸는 묶음이다

## 26. 세력별 장비 수를 맞추는 보석, Bound by Destiny

검색어: Bound by Destiny, 세트 효과, 수량 조건, 영향력

- 세력별 장비 수를 맞추는 보석 (Bound by Destiny) · 한 세력의 영향력이 깃든 장비를 둘, 넷, 여섯 개 입어야 → 그 단계의 능력이 켜진다. 장비마다 좋은 속성을 고르는 일과 세력의 수를 맞추는 일이 부딪친다. 이름이 정해진 세트가 아니라 출신으로 세트를 만든다
- 여섯 개의 보상은 규칙을 바꾼다 (Bound by Destiny, if 6 Hunter Items are Equipped) · 둘일 때는 면역이나 비율 보너스, 넷일 때는 저항 상한과 충전 획득, 여섯이면 → 충전 상한, 젬 레벨, 추가 저주나 투사체처럼 큰 보상이 온다. 여섯을 모으면 다른 세력은 거의 못 쓴다
- Elder 장비를 모으면 (Bound by Destiny, Elder) · 둘이면 최대 체력, 가까운 적이 주문 피해를 더 받는 상태, 물리 피해의 보호막 흡수 → 넷이면 물리 반사를 전혀 받지 않거나 공격 막기 상한이 오르고, 여섯이면 기절하지 않거나 모든 물리 젬 레벨이 오른다
- Shaper 장비를 모으면 (Bound by Destiny, Shaper) · 둘이면 쿨다운과 최대 마나, 원소 피해의 보호막 흡수 → 넷이면 원소 반사를 전혀 받지 않거나 주문 막기 상한이 오르고, 여섯이면 물리 피해의 일부를 세 원소 모두로 더 주거나 보조 젬 레벨이 오른다
- Hunter 장비를 모으면 (Bound by Destiny, Hunter) · 둘이면 4초마다 체력의 35%를 1초 동안 되찾거나 중독을 무시하거나 투사체가 둘 더 뚫고 → 여섯이면 저주를 하나 더 걸거나 투사체를 하나 더 쏜다
- Warlord 장비를 모으면 (Bound by Destiny, Warlord) · 둘이면 가까운 적이 공격 피해를 더 받고 넷이면 맞는 동안 매초 인내 충전이 쌓이고 → 여섯이면 근접 타격마다 요새화되거나 인내 충전 상한이 오른다. 맞으며 버티는 쪽으로 모인다
- Redeemer 장비를 모으면 (Bound by Destiny, Redeemer) · 둘이면 가까운 적이 눈이 멀고 넷이면 맞힐 때 확률로 광분 충전을 얻고 → 여섯이면 얼지 않거나 광분 충전 상한이 오른다
- Crusader 장비를 모으면 (Bound by Destiny, Crusader) · 둘이면 멈춰 섰을 때 신성한 땅이 깔리고 넷이면 맞힐 때 확률로 권능 충전을 얻고 → 여섯이면 막아 낸 물리 피해의 일부가 보호막 재생으로 돌아오거나 권능 충전 상한이 오른다
- 넷부터 물리를 원소로 받기 (Bound by Destiny, if 4 Warlord Items are Equipped) · 세력마다 맡은 원소가 있어 넷을 입으면 → 물리 피해의 일부가 화염, 냉기, 번개로 바뀌거나 원소 피해의 일부가 카오스로 바뀐다. 같은 단계에서 그 원소의 저항 상한도 오를 수 있다

## 27. 조건 없는 수치 속성 묶음

검색어: 단순 수치, 기본 속성

- 단순 피해 증가 묶음 (거의 모든 묶음) · 조건 없이 → 물리, 화염, 냉기, 번개, 카오스 피해가 고정량이나 비율로 오른다. 공격용, 주문용, 활용, 무기 종류별 줄이 따로 있다
- 단순 방어 수치 묶음 (거의 모든 묶음) · 조건 없이 → 체력, 마나, 에너지 보호막, 방어도, 회피, 수호막, 원소와 카오스 저항이 오른다. 둘을 함께 올리는 혼합 줄도 많다
- 속도와 치명타 묶음 (일반·영향력·보석 속성) · 조건 없이 → 공격, 시전, 이동 속도와 치명타 확률, 배율, 명중이 오른다
- 흡수와 회복 묶음 (타락·Delve·Eldritch·일반 속성) · 때리거나 죽이거나 가만히 있어도 → 체력, 마나, 보호막이 돌아온다
- 적의 저항 깎기 묶음 (영향력·타락·Synthesis 속성, Penetrates Resistance) · 때릴 때 → 적의 저항 일부를 없는 셈 친다. 이 무기의 공격에만 듣는 것과 모든 피해에 듣는 것이 나뉜다
- 상태이상 확률, 시간, 세기 묶음 (Eldritch·일반·보석 속성) · 점화, 빙결, 감전, 중독, 출혈, 꿰뚫기를 → 더 자주, 더 오래, 더 세게 건다. 거꾸로 내가 걸릴 확률이나 시간을 줄이는 짝도 있다
- 젬 레벨과 품질 묶음 (영향력·Synthesis·Crucible 속성) · 소켓에 꽂은 젬이나 종류가 맞는 모든 젬의 → 레벨이나 품질이 오른다. 색, 속성, 꼬리표마다 줄이 따로 있다
- 소환수, 토템, 함정, 지뢰, 낙인 수치 묶음 (영향력·보석·Crucible 속성) · 해당 설치물이나 소환수의 → 피해, 체력, 속도, 최대 수가 오른다
- 아이템과 경험치 묶음 (타락·일반 속성) · 적을 잡을 때 → 떨어지는 아이템의 양이나 희귀도, 금화, 경험치가 늘어난다
