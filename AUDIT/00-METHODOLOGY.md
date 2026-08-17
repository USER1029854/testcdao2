# Methodology, scope & what was verifiable

## Scope
The target `CDaoToken` and every contract reachable from its trust graph in both directions (`GRAPH.md`): the Pro token, both PancakeSwap pairs, the CryptoTreasury and its RBS/bond/staking/fee/referral satellites, the Gnosis Safe authority spine, and the canonical infra (PancakeSwap, USDT, Safe). Chain: BSC (56), snapshot block 116,448,361.

## Threat model
Unprivileged, hostile, well‑resourced adversary: flash loans, unlimited addresses, atomic multi‑step and cross‑tx sequences, hostile‑but‑standards‑compliant tokens, extreme inputs, unlimited patience. Two finding classes: (1) **economic** — must be disproportionate and roughly stake‑independent; (2) **unauthorized access** — a closed path opened, qualifying at any size. Excluded: front‑running/ordering/sandwich, reliance on other users acting mid‑exploit, and privileged parties using legitimate powers (these are captured separately in `04-OFFCHAIN-AND-TRUST.md`).

## How the code was obtained
- Verified source pulled via Etherscan V2 `getsourcecode` (works for BSC on this key even though the `proxy`/`account` modules are gated). Proxies resolved to implementations via the ERC‑1967 slots read over public BSC RPC. → `contracts/`.
- **8 unverified value‑path contracts recovered** three ways each (→ `recovered/`):
  1. **Decompiled** with two independent decompilers — **heimdall** `v0.9.2` (`heimdall/decompiled.sol` + `abi.json`) and **sevm** (`*.sevm.sol`).
  2. **Constants extracted** from runtime bytecode (`tools/constants.py`): every PUSH20 (addresses) and PUSH32 (hashes/words), classified (ERC‑1967/OZ slots, ASCII strings, role/event hashes). Result: **no embedded authority address and no key‑like secret** in any of them — only event topics, role ids, and SafeMath/FixedPoint strings.
  3. **Simulated** — every state‑changing function called from an unprivileged address (`0x…DeaDBeef`) against live state, revert reasons decoded (`tools/sim2.py`, `recovered/_simulation_results.json`). This established each real guard empirically (Ownable vs AccessControl vs custom operator gate vs open).
- Function selectors resolved via 4byte (`recovered/_selector_names.json`) — this is what identified the cluster as an OlympusDAO fork (BondDepository / StakingDistributor / StandardBondingCalculator selectors).

## The "guard's secret" check (explicit)
Because a simulation‑clean, access‑control‑clean function can still be wide open if its guard is a public constant, every recovered contract's bytecode was scanned for (a) `ecrecover`/signature verification, (b) hardcoded addresses used as trusted signers, (c) 32‑byte words that could be keys. **None found** — the apparent `ecrecover` hits were `PUSH1 0x01` adjacent to unrelated CALLs (false positives), and the only embedded address is the Pro token inside the bond calculator (expected). The system's guards are all identity/role/state based, so simulation is a valid guard test here.

## What was fully verifiable vs not
- **Verifiable:** all live authority/config state (read directly over RPC, `state/`); byte‑identity of shared building blocks vs upstream (`integrity/`); which functions revert for an unprivileged caller (simulated); embedded constants; the graph shape.
- **Bounded by decompilation** (see `UNRESOLVED.md`): exact arithmetic inside the recovered bond/staking/registry contracts (e.g. the precise `profit` argument the reserve bond passes to `destroyBondReserve`, the reason `maxPayout()` reverts, whether reserve‑bond deposits are live). Behavior was cross‑checked across two decompilers + live view calls + simulation, but a fork replay would be needed to confirm the O‑1 money‑printer's live reachability end‑to‑end.
- **Off‑chain (not verifiable from chain):** the referral/bind policy, the staking pool's off‑chain assumptions, and the `_profit`/bond‑term values chosen by the operators. See `04-OFFCHAIN-AND-TRUST.md`.

## Reproducibility
Every step is scripted in `tools/` (RPC helper, source fetcher, constant extractor, decompiler drivers, 4byte resolver, simulator, integrity checker). Raw bytecode is in `bytecode/`; raw API dumps in `scratchpad/` are intentionally not committed.
