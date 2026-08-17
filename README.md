# CDAO Token — Security Audit Repository (BSC)

**Target:** `CDaoToken` (CDAO) — `0xa9d33E9203E7d4B9EA8f37Eca73CFe810C5d7cD0`
**Chain:** BNB Smart Chain (chainid 56)
**Snapshot:** block **116,448,361** (2026‑08‑17, `state/live_state.json`)
**Status of code:** target + most of the graph is source‑verified; **8 unverified contracts in the value path were recovered** (decompiled + constants + simulated — see `recovered/`).

This repository is a self‑contained package for an auditor to reason about CDAO's security without a block explorer. It contains the full source of the target and everything reachable from it (proxies resolved to implementations), recovered behavior for every unverified contract in the value path, the live authority/configuration state, upstream‑integrity checks, and an explicit list of what remains unresolved.

---

## 1. What CDAO actually is

CDAO is **not** a standalone token — it is the DAO/governance token of a small **OlympusDAO (OHM) fork** on BSC. Value flows through five layers:

```
        USDT (reserve, canonical BSC-USD)
          │  bond / mint
          ▼
   CryptoTreasury  ──mints──▶  Pro Token ("Pro")   ◀── the reserve/OHM-analog token
   (Olympus Treasury)             │
          ▲                       ├── pair2  USDT/Pro   (PancakeSwap V2, ~44.7M USDT)  ← where the money is
          │ roles                 └── pair1  CDAO/Pro   (PancakeSwap V2)               ← where CDAO is priced
   Bond depositories,                    ▲
   Staking distributor                   │ prices against Pro
          │                              │
          ▼                         CDaoToken (CDAO)  ← THE TARGET
   RBSControl (range-bound-stability manager, holds 59M CDAO + 4.2M USDT)
```

- **CDAO** (target): a fixed‑supply (180,000,000) honeypot‑style ERC20. Buys from its pool can be switched off; sells are taxed (burned). It trades only against **Pro**, not against USDT.
- **Pro**: an OHM‑analog token, **mintable only by the Treasury**, trading against USDT in `pair2` (which holds ~44.7M USDT — the real value at stake).
- **CryptoTreasury**: an Olympus treasury fork that mints Pro against deposits (USDT reserves and LP bonds).
- **Bond depositories / staking**: Olympus BondDepository + StakingDistributor forks that can trigger Pro minting (role‑gated on the Treasury).
- **RBSControl**: a manager holding 59M CDAO and 4.2M USDT that can swap/add/remove liquidity and mint Pro (all owner‑gated).

CDAO's own security therefore depends on: (a) CDAO's own transfer/honeypot code, (b) the Pro token and its pool, (c) the Treasury that mints Pro, and (d) everything that can mint Pro or move the pools. All of it is mapped here.

## 2. How to navigate this repo

| Path | What it is |
|---|---|
| `GRAPH.md` | The full trust graph (every address, both directions) and where each contract's code lives in this repo. |
| `contracts/` | Verified source of the target and every reached contract, each as real compilable files. Proxies resolved to implementations. |
| `recovered/` | For each **unverified** value‑path contract: heimdall + sevm decompilation, evmole structure, extracted constants, resolved selectors, and unprivileged‑caller simulation. Index: `recovered/README.md`. |
| `bytecode/` | Raw `eth_getCode` runtime bytecode for every contract + `_codehashes.json` (byte‑identity clusters). |
| `state/` | Live authority + configuration snapshot (`live_state.json`, `STATE.md`). |
| `integrity/` | Byte‑for‑byte checks of shared building blocks (OpenZeppelin, PancakeSwap, Safe) against real upstream. |
| `AUDIT/` | The audit itself (see below). |
| `UNRESOLVED.md` | **Prominent list of what could not be fully resolved**, each with what it might hide. |
| `tools/` | Every script used, for reproducibility. |

### The audit (`AUDIT/`)
- `AUDIT/00-METHODOLOGY.md` — scope, threat model, what was and wasn't verifiable.
- `AUDIT/01-ENTRYPOINTS.md` — **Artifact 1:** complete enumeration of every externally‑reachable entry point in every in‑scope contract, with its guard and a one‑line reason it is/isn't exploitable.
- `AUDIT/02-STATE-DEPENDENCY-MAP.md` — **Artifact 2:** what each function writes, what reads it, and every composition/sequence/repetition case examined.
- `AUDIT/03-FINDINGS.md` — findings, observations that did not survive rebuttal (with the rebuttal), and the honest verdict.
- `AUDIT/04-OFFCHAIN-AND-TRUST.md` — off‑chain components, centralization/privileged powers, and trust assumptions.

## 3. One‑paragraph verdict

No unprivileged, disproportionate economic drain and no unauthorized‑access‑to‑closed‑funds bug survived rebuttal in the readable value path. **No ECDSA/hash/secret guard and no hardcoded signer key exists in any of the 8 recovered contracts** (checked mechanically). The dominant, and severe, risk is **centralization**: a handful of EOAs and one 19‑of‑32 Safe can mint Pro at will (Treasury roles), sell the 59M treasury‑held CDAO into the pool tax‑free (RBSControl is whitelisted), flip CDAO's buy/sell honeypot switches, and upgrade every logic contract in the system — all via *legitimate* powers, hence excluded from "findings" but decisive for the target's safety. One genuine **configuration anomaly** (reserve bonds whose principle is Pro itself, priced below par → net Pro inflation, reachable by any self‑bound address) is documented in full in `AUDIT/03-FINDINGS.md`; it did not survive the economic bar (profit scales with capital, ~405‑day vesting, uncertain live cap) and is reported as an observation, not a confirmed critical. See `AUDIT/03-FINDINGS.md` for the complete reasoning and `UNRESOLVED.md` for the residual uncertainty from decompilation.
