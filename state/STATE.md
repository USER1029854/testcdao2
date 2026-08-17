# Live authority & configuration state

Chain BSC (56) · block **116448361** · unix 1786962502

## CDaoToken (target)

- owner (EOA): `0xb9a393eea994f8c876e4d8d3cdbc6c8c72221ea5` · governance: `0xc2d8595fe8d904a8665059d68a6fa2467df09a13` · targetPool(pair1): `0x86ac451a0c0bcac5b74116ae90832e89e9c630df`
- **transferStatus = False** (buys DISABLED — honeypot active) · sellRatio = 28.0% (burned to dead) · targetRatio = 2.0%
- cooldown 3600s · lastBalanceTime 0 · totalSupply 180,000,000 CDAO · **mintable: NO (mint only in constructor; supply fixed 180,000,000)**
- whitelist: owner=True, governance/RBS=True

## Pro Token

- owner: `0x000000000000000000000000000000000000dead (renounced=dead)` · governance: `0x96079ef9b7630a55608a3d4b90733ac56434a5ff` · **minter(treasury): `0xf9074b5c035c961443373f78a6344e5adc61d314`** · feeReceiver: `0x543302e9d9411e563ad8266ceef2a85b66050832` · targetPool(pair2): `0x63844bd4bfad910b1643713302a1cc1ed20d50c3`
- transferStatus = True · sellRatio = 2.5% (to feeReceiver) · targetRatio = 5.0% · totalSupply 10,807,583 Pro · mintable: YES by treasury only

## RBSControl (CDAO.governance) — proxy→impl

- proxy `0xc2d8595fe8d904a8665059d68a6fa2467df09a13` → impl `0xD50Eda29d59B207d6FbA31b4CFC1eFC76276e888` · ProxyAdmin `0xD290BD0810F075E0b6128e9d3A08948DFC985B66` · **owner (EOA) `0xe561346babe61050f04b6756c303c1c9777e4a59`**
- swapRouter `0x10ed43c718714eb63d5aa57b78b54704e256024e` · pair(pair2) `0x63844bd4bfad910b1643713302a1cc1ed20d50c3` · treasury `0xf9074b5c035c961443373f78a6344e5adc61d314` · usd(USDT) `0x55d398326f99059ff775485246999027b3197955`
- **holdings: 59,163,213 CDAO · 4,211,715 USDT · 325,671 Pro**

## CryptoTreasury (Pro minter) — proxy→impl

- proxy `0xf9074b5c035c961443373f78a6344e5adc61d314` → impl `0xE6fa68BA6c32F2C18C52380277B563C89847B901` · ProxyAdmin `0x98b3534f128a131FB5D1C48749f8c93fd65553c4` · **owner (Safe 19/32) `0x912008f7f56650bfcba8102cdcd8abd889769997`**
- rbs `0xc2d8595fe8d904a8665059d68a6fa2467df09a13` · proToken `0x8d65744527f55d0b2338350912d5c99a81ddf0e2` · usd `0x55d398326f99059ff775485246999027b3197955`
- totalReserves 11,671,558 (Pro-value) · proSupplied 10,807,583 · excessReserves 863,975 · **Treasury USDT on hand 2,200,400** (see O-3)

## Pools

- pair1_CDAO_Pro `0x86ac451a0c0bcac5b74116ae90832e89e9c630df`: CDAO=1,517,397 / Pro=98,119
- pair2_USDT_Pro `0x63844bd4bfad910b1643713302a1cc1ed20d50c3`: USDT=44,696,461 / Pro=742,733

## Privileged keys (see AUDIT/04)

- bond_staking_config_owner_EOA: `0x8533e14caea7c622a1dc69b9eb5f0e47b79ce6a7`
- rbs_owner_EOA: `0xe561346babe61050f04b6756c303c1c9777e4a59`
- treasury_owner_Safe: `0x912008f7f56650bfcba8102cdcd8abd889769997 (19/32)`
- cdao_owner_EOA: `0xb9a393eea994f8c876e4d8d3cdbc6c8c72221ea5`
- progov_operator_EOA: `0x7d38AB50190106e77F382F360268Ea2Ac233C623`

## Bond configuration (live)

- Reserve bonds ×3 (`0xd337641…`,`0xc56d5f…`,`0xaa0442…`): principle=**Pro**, bondPrice=90/85/90→ see O-1
- Liquidity bonds ×4 (`0x941d4d…`,`0x59df35…`,`0x7365cf…`,`0x510e84…`): principle=**pair2 LP**, bondPriceInUSD≈$58.88 (market $60.17)
- Treasury roles — reserveDepositors: 3 · liquidityDepositors: 4 · reward/reserveManager: 1 · reserveTokens=[USDT,Pro] · liquidityTokens=[pair2]
