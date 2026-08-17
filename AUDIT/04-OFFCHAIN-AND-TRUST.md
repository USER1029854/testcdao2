# Off‑chain components & centralization (the real risk surface)

The brief excludes privileged‑party misuse from "findings," but the target's safety is **dominated** by it. An auditor must weigh these explicitly; a clean unprivileged result does **not** mean the system is safe to hold.

## Privileged powers that can take CDAO/Pro value at will
| Holder | Type | Power | Effect on the target |
|---|---|---|---|
| `0xe561…4a59` | EOA | `RBSControl.owner` | Can `swap` the **59.16M CDAO** RBS holds into pair1 **tax‑free** (RBS is CDAO‑whitelisted) — the exact "separate contract permitted to sell the token cheaply" pattern, here key‑controlled. Can also `mint` Pro via the Treasury and add/remove liquidity. Also owns the ProxyAdmins of the fee‑receiver and all bond depositories (can upgrade them). |
| `0xb9a393…1ea5` | EOA | `CDAO.owner` | Flip `transferStatus` (buys on/off — currently **off**), set `sellRatio` with **no cap** (freeze sells), whitelist/de‑whitelist, repoint `targetPool`, hand off `governance`. Full honeypot control. |
| `0x7d38aB…C623` | EOA | Pro governance operator + Pro‑gov ProxyAdmin owner | Pro `balancePool`/`setSellRates`/`setFeeReceiver`, and can **upgrade** Pro‑gov logic. |
| `0x8533e14c…` | EOA | Bond/staking config owner | Sets bond terms (incl. the sub‑par reserve‑bond price behind O‑1) and staking recipients. |
| Safe `0x912008…` | 19‑of‑32 multisig | `Treasury.owner` + ProxyAdmin owner of RBS/Treasury/reward‑manager | **Grants the Treasury roles that mint Pro** (`toggle`), and can upgrade the Treasury, RBS, and distributor implementations — i.e. can rewrite what "mint," "governance," and CDAO's dormant `balancePool` do. The ultimate authority. |
| `0x79ddd42d…` | EOA | Referral‑registry owner | Controls the bind root and `setStatus` pause behind the bond gate. |

**Net:** CDAO holders are fully trusting these keys. Any one of the EOAs, or the Safe, can materially move value: dump 59M CDAO, freeze sells, mint Pro to dilute the pool, or upgrade a proxy to arbitrary logic. Note CDAO's `governance` (`balancePool`/`setTargetRatio`) is presently **dormant** only because the current RBS implementation exposes no call into it — a Safe upgrade re‑arms it.

## Off‑chain components in the trust path (no bytecode to read)
1. **Referral/"bind" policy (`base` registry #22).** On‑chain it is self‑service, but its *intended* meaning (who is allowed to bond, referral rewards, the `9e0b54ee` timestamp/deadline and `a0cb8ea3` address it stores) is an operator policy. If it is meant as an allowlist, its on‑chain openness (O‑1) contradicts the intent; if it is meant as open registration, then the reserve‑bond economics (O‑1) are the exposure. Either way the *decision* is off‑chain.
2. **Bond term / `profit` selection.** The economic safety of every mint depends on operator‑chosen `bondPrice`/terms and, in the RBS `mint` path, the `_profit` argument. These are inputs, not invariants — the contracts will mint whatever the (privileged) terms say. The reserve‑bond sub‑par price (O‑1) is exactly such a value.
3. **Staking pool / sPro (`0xc0021e08…`/`0xdfe1308f…`).** The bonds stake payouts into a staking system not fully resolved here (`UNRESOLVED.md`); its rebase/reward policy and any keeper that calls `distribute()` are off‑chain‑driven.
4. **This is not a bridge.** No cross‑chain messaging, validator set, or external deposit‑crediting oracle is in the graph — the byte‑identical clone check (pair1≡pair2, 12 ProxyAdmins) and the single‑chain deployment were confirmed. So the "off‑chain honesty" question reduces to the operator‑key trust above, not to bridge validators.

## What would change the verdict
If any privileged key is compromised or malicious, the target is drainable through legitimate functions immediately — this is the realistic threat for this system, above any unprivileged exploit. The one unprivileged item worth a fork re‑test is O‑1.
