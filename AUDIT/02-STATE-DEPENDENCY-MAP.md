# Artifact 2 — State‑dependency map & composition analysis

For each piece of state that a value‑moving function trusts: what writes it, what reads it, whether an attacker can write‑then‑read within reach, and the compositions/sequences/repetition cases examined. The point of this pass is the *combinations* — no single function below is individually broken; this checks whether two correct‑looking ones compose into an exploit.

## A. State → writers → readers

| State | Written by | Read by (that acts on it) | Attacker can move the writer first? |
|---|---|---|---|
| `CDAO.transferStatus` / `sellRatio` / `targetPool` / `whitelist` | CDAO owner (EOA) | `CDAO._update` (every transfer) | No — all `onlyOwner`. |
| `CDAO.governance`, `targetRatio`, `lastBalanceTime` | owner / governance | `balancePool` | No — owner/governance only; balancePool dormant. |
| `Pro.transferStatus/sellRatio/feeReceiver` | Pro governance (frozen owner / gov EOA) | `Pro._update`, `balancePool` | No. |
| **`Pro.totalSupply`** | `Treasury._permissionMint` (mint), `_update` burns | pair1/pair2 pricing; `Treasury.supplied()`, `excessReserves()`, `valueOf` | **Only via Treasury mint paths, all role‑gated** (see B). |
| **`pair2` reserves (USDT/Pro)** | anyone via `swap`/`mint`/`burn`/`sync`; `Pro.balancePool` burns Pro | Pro market price; `RBS.getTokenPrice`; `bondCalculator.valuation`; LP bond price | Yes — reserves are attacker‑movable (that's an AMM). See C. |
| **`pair1` reserves (CDAO/Pro)** | anyone via swap; `CDAO.balancePool` burns CDAO | CDAO market price | Yes (AMM). CDAO buys currently disabled (transferStatus=false). |
| `Treasury.totalReserves` | every deposit/`destroy` (`+=value`), `auditReserves` (reset) | `excessReserves()` → caps `mintRewards` | Writer is role‑gated; `auditReserves` owner‑only. |
| `Treasury.isReserveDepositor/isLiquidityDepositor/isRewardManager/isReserveToken` | `Treasury.queue`+`toggle` (`onlyOwner`) | the mint gates in B | **No — owner (Safe) only.** This is the root gate on all minting. |
| `base.isBind[user]` / referrer | `base.bind` (open, valid referrer) | bond `deposit` gate | **Yes — self‑service** (see O‑1). |
| bond `terms` (controlVariable/…) → `bondPrice` | bond owner (EOA) `setBondTerms/setAdjustment` | `deposit` payout | No — owner only. But note bondPrice is *derived from* debt (attacker‑influenced via own deposits) — see C. |
| Staking `recipients`/adjustments | distributor owner (EOA) | `distribute()` | No — owner only. |

## B. The Pro‑mint gate (the one thing that protects the 44.7M USDT)

Pro is the only inflatable token, and pair2 (44.7M USDT) is priced off Pro. So the invariant that protects honest USDT holders is: **Pro can only be minted by the Treasury, and only for callers holding a Treasury role, and only backed by value actually delivered.**

```
Pro.mint  ← only Treasury (Pro checks msg.sender==treasury)
Treasury._permissionMint ← internal, reached only by:
   depositStableReserve  (rbs || isReserveDepositor)   mints value−profit
   depositBondReserve    (isLiquidityDepositor)          mints value−profit, burns LP
   destroyBondReserve    (isReserveDepositor)             mints profit, burns principle
   mintRewards           (isRewardManager, ≤excessReserves)
```

All four require a role set **only** by `Treasury.toggle` (`onlyOwner` = 19/32 Safe). An unprivileged attacker cannot enter any of these sets. The **only** unprivileged reach into this gate is *through* a bond contract that already holds the role — i.e. the public `deposit()` on #18/#19. Those were the focus of composition analysis (C).

## C. Compositions, sequences, and repetition examined

**C‑1 — Flash‑manipulate pair2, then bond LP cheap (liquidity bond).**
Sequence: flash‑borrow USDT → skew pair2 → `liquidityBond.deposit(LP)` priced by `bondCalculator.valuation(pair2)` → unwind.
The StandardBondingCalculator values LP by `2·sqrt(reserveUSDT·reservePro)·markdown` (k‑based, *not* spot‑ratio based), which is deliberately manipulation‑resistant to reserve skews that preserve k, and a flash swap changes the ratio but the LP's k‑value moves only with real liquidity added/removed. Net: skewing reserves does not inflate the LP's computed valuation enough to profit, and the deposited LP is really worth what you paid. Live LP bond price ($58.88) ≈ market ($60.17). **No profit.** (Caveat: bondCalculator is decompiled; the k‑formula was confirmed structurally, not line‑for‑line — `UNRESOLVED.md`.)

**C‑2 — Split one bond into many (repetition / directional rounding).**
`payoutFor(value)=value·100/bondPrice` is linear; `bondPrice` rises with `debtRatio` which rises as you bond. N small bonds each see a *slightly lower* bondPrice than one large bond (debt accrues between them), so splitting yields marginally *more* payout — but bounded by `maxDebt`/`maxPayout` per tx and by debt‑decay timing, and the per‑unit edge is sub‑percent. For the **liquidity** bond this only narrows the ~2% discount toward market; not disproportionate. Computed: not profitable beyond the intended discount. For the **reserve** bond the linear payout is the O‑1 issue, independent of splitting.

**C‑3 — Bind → reserve‑bond Pro → receive >1× Pro → dump into pair2 (the money‑printer path).**
Sequence: `base.bind(owner)` (self‑register) → `reserveBond.deposit(Pro)` → over vesting, `redeem` → sell Pro into pair2 for USDT. Each cycle the reserve bond mints `payoutFor(value)=value·100/bondPrice` = 1.11–1.25× the deposited Pro (bondPrice 80–90 < 100, principle==payout==Pro). This is the strongest candidate; its full trace and why it did **not** clear the bar are in `AUDIT/03-FINDINGS.md` O‑1 (profit scales with capital; ~405‑day vesting; `maxPayout()` reverts → live cap/enablement unconfirmed; it is aggressive‑inflation yield gated by an intentionally‑open referral registration, not a defeated guard on a closed path).

**C‑4 — distribute() then bond, or mintRewards inflation.**
`distribute()` is public but pays only pre‑registered recipients (attacker can't self‑register — `onlyOwner`). It advances `epoch` and can mint up to `excessReserves`. Calling it repeatedly does nothing before the epoch boundary (`nextEpochBlock` gate) and never pays a non‑recipient. `excessReserves=totalReserves−supplied` — an attacker can raise `totalReserves` only by depositing real value. **No caller‑controlled payout.**

**C‑5 — CDAO honeypot interplay with the pool.**
`CDAO._update` reads `targetPool/whitelist/transferStatus/sellRatio`; only owner writes them. An attacker cannot flip `transferStatus` to escape the buy‑lock, nor whitelist themselves to dodge the 28% sell tax. The tax burns to dead (no recipient to game). `balancePool` (governance) burns pool CDAO→dead and `sync()`s — raising CDAO price — and is dormant besides. No attacker‑reachable write feeds a value‑moving read here.

**C‑6 — Reentrancy / callback interleave.**
Value tokens (CDAO, Pro, USDT) are plain ERC20 with no transfer hooks; Pancake LP has none; no ERC777/1363 callback is honored in any deposit/redeem path. Treasury mint→stake and bond deposit→treasury are internal sequential calls with no external callback between the balance write and its read. **No reentrancy interleave available.**

**C‑7 — Proxy/upgrade seams.**
Every impl is behind a Transparent proxy whose upgrade is `onlyProxyAdmin`→`onlyOwner`. The dormant CDAO `balancePool`/`setTargetRatio` (governance) and any future Pro‑mint behavior can be *activated* only by a privileged upgrade. An unprivileged attacker cannot upgrade anything (simulated: `OwnableUnauthorizedAccount`). This is a centralization lever, not an attacker path.

**C‑8 — Cross‑contract price trust.**
`RBS.getTokenPrice`/`getAmountForPair` read spot reserves and are used only inside `onlyOwner` RBS functions — an attacker cannot invoke them to move value. The Treasury never reads a spot AMM price for minting (it uses `valueOf` on fixed decimals for reserves, and the k‑based calculator for LP). So the classic "borrow → distort reserve → mint against spot price" pattern has **no unprivileged reader to feed** on the mint side.

## D. Summary of the dependency pass
The mint gate (B) is closed to unprivileged callers except through bond `deposit`. The compositions (C) that route through bonds either price at ≈market (liquidity bond, C‑1/C‑2) or hit the O‑1 reserve‑bond anomaly, which fails the economic bar. No write‑then‑read pair, repetition case, boundary cross, or callback interleave produced a disproportionate, stake‑independent gain or reached funds behind a guard that should have been closed. Residual uncertainty (all from decompiled contracts) is listed in `UNRESOLVED.md`.
