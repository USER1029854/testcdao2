# Findings & verdict

**Scope:** CDAO and everything that bears on its security (the whole Pro/Treasury/bond/RBS OHM‑fork). **Adversary:** hostile, unprivileged, well‑resourced (flash loans, many addresses, atomic multi‑step, patience). **Excluded per brief:** ordering/front‑running/sandwich, other users trading mid‑exploit, and a privileged party using its *own* legitimate powers.

## Verdict

**No qualifying vulnerability survived rebuttal.** No unprivileged path produces a disproportionate, stake‑independent economic gain, and no fund‑moving function with a missing/defeatable guard on a *closed* path was found. No hardcoded signer/secret exists in any recovered contract.

This is a **not‑a‑clean‑result‑but‑complete** outcome: the surface was exhausted (`01-ENTRYPOINTS.md`) and the compositions worked (`02-STATE-DEPENDENCY-MAP.md`). The one substantial anomaly (O‑1) is documented with its rebuttal so a reviewer can re‑test it against a fork. The **dominant real risk is centralization**, detailed in `04-OFFCHAIN-AND-TRUST.md`.

---

## O‑1 (Observation, did not clear the bar) — Reserve bonds mint Pro‑for‑Pro above par → net inflation, reachable by any self‑bound address

**Where.** Reserve BondDepository #18 (`0x03a05f1b` impl; live at `0xd337641…`, `0xc56d5f…`, `0xaa0442…`), composing with `CryptoTreasury.destroyBondReserve` (`contracts/treasury-impl-CryptoTreasury_0xe6fa68/src/Treasury.sol:175`) and the `base` referral registry (#22).

**Mechanism (confirmed).**
- All three reserve bonds have `principle() == Pro` (the very token the Treasury mints) and `bondPrice() ∈ {80,85,90}` on a base of 100.
- `payoutFor(value) = value·100/bondPrice` — empirically confirmed (`payoutFor(1e9)=1.111e9`). With `value = treasury.valueOf(Pro, amount) = amount` (Pro is a 9‑dec reserve token), a deposit of `N` Pro computes a payout of **1.11–1.25·N Pro**.
- The bond routes to `treasury.destroyBondReserve(Pro, N, profit)`, which **burns `N` Pro to dead and mints `profit` Pro** to the bond (then staked/vested to the depositor). Net supply change per cycle: `+ (payout − N) > 0`.
- The deposit's only caller gate is `base.isBind(depositor)`; `base.bind(referrer)` is public and **`bind(owner)` from an arbitrary address succeeds in simulation** — so the gate is self‑clearable.

**Why it does NOT qualify (the rebuttal — each independently sufficient):**
1. **Profit scales linearly with capital.** Deposit `N` Pro → net `+0.11…0.25·N` Pro. The brief excludes gains that "merely scale with capital or position." A fixed‑rate return is aggressive tokenomics, not a disproportionate exploit.
2. **~405‑day vesting.** `terms.vestingTerm ≈ 34,992,000 s`; the payout is staked and released linearly, so it is neither atomic nor risk‑free — Pro price can (and, if many exploit, will) fall over the vesting window.
3. **Live enablement unconfirmed.** `maxPayout()` **reverts** on all three reserve bonds, and `isBind` is currently true only for the registry owner (no outside address has ever bonded). Deposits may be capped/disabled by the same revert the caller would hit after the bind gate; this could not be confirmed without a fork.
4. **It is intended‑by‑design registration, not a defeated access control.** `base` is a *referral* system; public self‑binding is how such systems work. The bond is meant to be open to bound users. So this is not "a closed path with a defeatable guard" — it is an economically‑misconfigured but intentionally‑open mechanism.

**What it still means for the auditor.** `principle == payout token` with `bondPrice < 100` is almost certainly a **misconfiguration** (a reserve bond should take USDT, like the LP bond takes LP). If a fork shows `maxPayout>0` and deposits succeed, this becomes a live inflation faucet that dilutes Pro's backing and is ultimately extractable through pair2's 44.7M USDT — worth re‑testing with state. Minimal fix: set reserve‑bond `principle` to USDT (or set `bondPrice ≥ 100` and disable Pro as a reserve token), or leave `maxPayout=0`. Confidence is bounded by decompilation (`UNRESOLVED.md`).

## O‑2 (checked, not a finding) — Liquidity bonds price ≈ market
LP bonds (#19) sell Pro for the USDT/Pro LP at `bondPriceInUSD ≈ $58.88` vs spot `$60.17` — a ~2% discount that scales with capital. LP valued by the k‑based StandardBondingCalculator (manipulation‑resistant to reserve skew; C‑1). Normal bond behavior; no disproportionate or stake‑independent gain.

## O‑3 (config flag) — `totalReserves` accounting diverges from real holdings
`Treasury.totalReserves = 11.67M` (Pro‑value) and `excessReserves = 0.86M`, but the Treasury actually holds only **2.2M USDT** (plus 4.2M USDT in RBS). `valueOf(USDT)=amount·1e9/1e18` treats **1 USDT = 1 Pro (par)**, so 10.8M Pro "should" need ~10.8M USDT of backing at par; on‑hand USDT is ~6.4M. The market ignores this because pair2 prices Pro at ~$60 (far above par). Consequence: `excessReserves` (which caps `mintRewards`) is an *accounting* figure, not real cash; a privileged `auditReserves()` would lower `totalReserves` toward real balances. Not attacker‑exploitable, but the "backing" is weaker than the numbers imply — flag for the auditor.

## O‑4 (config flag) — `CDAO.setSellRates` has no upper bound
Unlike Pro (`≤3000`), `CDAO.setSellRates` accepts any value; setting `sellRatio ≥ base_100 (10000)` makes every non‑whitelisted sell revert (`InvalidRatio`) — an owner‑only hard honeypot. Privileged (excluded), but a latent rug switch worth noting alongside the currently‑active buy‑lock (`transferStatus=false`).

## Checked and cleared (no finding)
- **Hardcoded signer / secret in bytecode:** none. All 8 recovered contracts use storage‑based Ownable/AccessControl/operator gates; no `ecrecover`‑against‑a‑constant, no embedded key, no signature scheme (mechanically scanned — `recovered/`, `AUDIT/00-METHODOLOGY.md`). This directly closes the "separate contract holding a secret key" class.
- **CDAO mintability:** none — supply fixed at construction; `mint(...)` reverts.
- **Pro minter:** single, correct gate (`msg.sender==treasury`); Treasury mint paths all role‑gated to Safe‑controlled sets.
- **Reentrancy / callback interleave:** no transfer hooks on any value token (C‑6).
- **Spot‑price mint manipulation:** Treasury never mints against a spot AMM price (C‑8).
- **Self‑granting a Treasury role / staking recipient:** impossible (`onlyOwner`).
- **`distribute()` (public):** pays only pre‑registered recipients (C‑4).
- **Proxy upgrade by attacker:** impossible (`OwnableUnauthorizedAccount`, simulated).
