# CDAO Trust Graph — every address, both directions

Resolved from the target outward (dependencies) and inward (authorities) until the graph stopped growing. Chain: BSC (56). Snapshot block 116,448,361.

Legend: **V**=source‑verified (in `contracts/`), **R**=unverified→recovered (in `recovered/`), **canonical**=well‑known infra.

## Contract inventory

| # | Role | Address | Code | Where in repo |
|---|---|---|---|---|
| 1 | **CDaoToken (TARGET)** | `0xa9d33E9203E7d4B9EA8f37Eca73CFe810C5d7cD0` | V | `contracts/target/` |
| 2 | Pro Token (pool counterparty; OHM‑analog) | `0x8d65744527f55d0b2338350912d5c99a81ddf0e2` | V | `contracts/pro-token_0x8d6574/` |
| 3 | pair1 CDAO/Pro (PancakeSwap V2) | `0x86ac451a0c0bcac5b74116ae90832e89e9c630df` | V | `contracts/pancake-pair_targetPool_0x86ac45/` |
| 4 | pair2 USDT/Pro (PancakeSwap V2, ~44.7M USDT) | `0x63844bd4bfad910b1643713302a1cc1ed20d50c3` | V | `contracts/pancake-pair2-usdt-pro_0x63844b/` |
| 5 | PancakeFactory V2 | `0xca143ce32fe78f1f7019d7d551a6402fc5350c73` | V/canonical | `contracts/pancake-factory_0xca143c/` |
| 6 | PancakeRouter V2 | `0x10ed43c718714eb63d5aa57b78b54704e256024e` | V/canonical | `contracts/pancake-router_0x10ed43/` |
| 7 | USDT (Binance‑Peg BSC‑USD) | `0x55d398326f99059ff775485246999027b3197955` | V/canonical | `contracts/usdt_0x55d398/` |
| 8 | RBS/governance **proxy** (CDAO.governance) | `0xc2d8595fe8d904a8665059d68a6fa2467df09a13` | V | `contracts/governance-proxy_0xc2d859/` |
| 9 | RBSControl **impl** (behind #8) | `0xD50Eda29d59B207d6FbA31b4CFC1eFC76276e888` | V | `contracts/governance-impl-RBSControl_0xd50eda/` |
| 10 | Treasury **proxy** (Pro minter) | `0xf9074b5c035c961443373f78a6344e5adc61d314` | V | `contracts/treasury-proxy_0xf9074b/` |
| 11 | CryptoTreasury **impl** (behind #10) | `0xE6fa68BA6c32F2C18C52380277B563C89847B901` | V | `contracts/treasury-impl-CryptoTreasury_0xe6fa68/` |
| 12 | Pro‑governance **proxy** (Pro.governance) | `0x96079ef9b7630a55608a3d4b90733ac56434a5ff` | V | `contracts/pro-governance-proxy_0x96079e/` |
| 13 | **Pro‑governance impl** (behind #12) | `0xFdbf6F706e3f01a5152c1C0D2Be337E03DD36229` | **R** | `recovered/progov_impl/` |
| 14 | Gnosis Safe **proxy** (19/32) — top authority | `0x912008f7f56650bfcba8102cdcd8abd889769997` | V | `contracts/safe-proxy_0x912008/` |
| 15 | Safe L2 singleton v1.4.1 | `0x29fcB43b46531BcA003ddC8FCB67FFE91900C762` | V/canonical | `contracts/safe-singleton_0x29fcb4/` |
| 16 | **OZ ProxyAdmin** (×12 byte‑identical) | `0xd290bd…` +11 others | **R** | `recovered/proxyadmin/` |
| 17 | **StandardBondingCalculator** (LP valuation) | `0xeeb3cab4496deea75dbc005b9eb675e03cda5584` | **R** | `recovered/bondCalculator/` |
| 18 | **Reserve BondDepository impl** (×3 proxies) | `0x03a05f1b78c075fd506d2ec38b5020cf571d5ace` | **R** | `recovered/reserveDepositor_impl/` |
| 19 | **Liquidity BondDepository impl** (×4 proxies) | `0xa394dcc7433809b313948616a768591324318364` | **R** | `recovered/liquidityDepositor_impl/` |
| 20 | **StakingDistributor / manager impl** | `0x62e52600d544deb350cf5564e6f1abb67213bec3` | **R** | `recovered/manager_impl/` |
| 21 | **Fee‑receiver / processor impl** (Pro sell‑tax sink) | `0x171053da360c7f23508194397dc17de9995680e6` | **R** | `recovered/feeReceiver_impl/` |
| 22 | **Referral/"bind" registry impl** (bond gate) | `0x553CD3E003aA726Dc1Eac6E584aEd3CCEa06c9f8` | **R** | `recovered/base_registry/` |
| 23 | sPro / staking pool (referenced by bonds) | `0xdfe1308f…` / `0xc0021e08…` | see UNRESOLVED | `UNRESOLVED.md` |

## Outward (what the target leans on)
- **CDaoToken** stores/uses: `targetPool`=pair1 (#3), `governance`=RBS proxy (#8), `deadAddress` (burn), `owner` EOA. It reads pair1 and calls `pair1.sync()`.
- **pair1** → token0 = Pro (#2), token1 = CDAO; factory = PancakeFactory (#5).
- **Pro** stores/uses: `treasury`=Treasury proxy (#10, its only minter), `governance`=Pro‑gov proxy (#12), `feeReceiver` (#21), `targetPool`=pair2 (#4).
- **pair2** → token0 = USDT (#7), token1 = Pro; factory = PancakeFactory (#5).
- **RBSControl** (#9) stores/uses: `swapRouter`=PancakeRouter (#6), `pair`=pair2 (#4), `treasury`=Treasury (#10/#11), `usd`=USDT (#7); hardcodes Pro (#2).
- **CryptoTreasury** (#11) stores/uses: `proToken`=Pro (#2), `usd`=USDT (#7), reserveTokens=[USDT,Pro], liquidityTokens=[pair2], `bondCalculator`=StandardBondingCalculator (#17), and the role sets (#18–#20).
- **Bond depositories** (#18/#19) reach: Treasury (#10), Pro (#2), USDT/LP, PancakeRouter, StakingPool (#23), and the **bind registry** (#22) as a deposit gate.

## Inward (what holds power over the target)
- **CDAO.owner** = EOA `0xb9a393…1ea5` → whitelist, targetPool, transferState, sellRates, governance. (Whitelisted; bypasses honeypot.)
- **CDAO.governance** = RBS proxy (#8) → `setTargetRatio`, `balancePool`. RBS impl (#9) currently exposes **no** call into these (dormant unless Safe upgrades #9).
- **RBSControl.owner** = EOA `0xe561…4a59` → swap/add/remove liquidity/mint on 59M CDAO + 4.2M USDT; also owner of the ProxyAdmins for #21 and #18/#19 (can upgrade them).
- **Pro.governance operator** = EOA `0x7d38aB…C623` → Pro `balancePool`/`setSellRates`/`setFeeReceiver`; also owner of #12's ProxyAdmin (can upgrade Pro‑gov).
- **Treasury.owner** = Safe (#14, 19/32) → grants/revokes every Treasury role (who may mint Pro); also owner of the ProxyAdmins for the RBS proxy, Treasury proxy, and reward‑manager.
- **Bond/staking config owner** = EOA `0x8533e14c…` → bond terms, adjustments, staking recipients on #18/#19/#20.
- **Bind registry owner** = EOA `0x79ddd42d…` → the only currently‑bound address; controls the referral root and `setStatus` pause.

Full live values: `state/live_state.json`. ProxyAdmin owners & the 12‑clone cluster: `bytecode/_codehashes.json`, `state/STATE.md`.
