# UNRESOLVED — what could not be fully closed, and what each might hide

Everything in the value path was recovered to *behavior* (decompilation + constants + simulation). What remains is residual uncertainty, almost all of it the inherent limit of reading decompiled bytecode rather than source. None of it is an un‑obtained contract — every reachable contract's code (as source or as recovered behavior) is in this repo.

## Bounded by decompilation (the 8 recovered contracts, `recovered/`)
1. **Reserve BondDepository `deposit` exact accounting (O‑1).** Confirmed: `principle=Pro`, `payoutFor=value·100/bondPrice` (1.11–1.25×), routes to `treasury.destroyBondReserve` (burn principle + mint `profit`), and the `isBind` gate is self‑clearable. *Not* confirmed from bytecode alone: the precise `profit` argument passed, and **why `maxPayout()` reverts** (could disable deposits entirely). **Might hide:** either a live Pro‑inflation faucet or a dead/capped bond. Resolve with a mainnet‑fork replay of `bind→deposit→redeem`.
2. **StandardBondingCalculator k‑formula (`0xeeb3cab4`).** Structurally matches Olympus `2·sqrt(k)·markdown`; not verified line‑for‑line. **Might hide:** a non‑standard LP valuation that mis‑prices LP bonds. Mitigant: live LP bond price ≈ market (O‑2).
3. **`base` registry semantics (`0x553CD3`).** `bind(referrer)` succeeds from an arbitrary address in simulation, but the full bit‑flag logic (`storage_map_b` flags, the `9e0b54ee` deadline, `3d9b4c6a`/`isValid`) is decompiled. **Might hide:** additional constraints (a deadline that has passed, a referrer‑must‑be‑active rule) that further gate or fully close binding. 
4. **Fee‑receiver `exec()` swap routing (`0x171053da`).** AccessControl‑gated (confirmed). The swap/distribution math and its receiver list are decompiled, not source. **Might hide:** where Pro sell‑tax proceeds ultimately go (a privileged sink).
5. **StakingDistributor reward math (`0x62e52600`).** `distribute()` is open and pays pre‑registered recipients only (confirmed). Exact reward rate is decompiled. **Might hide:** a higher‑than‑expected inflation schedule (privileged recipients only; not attacker‑reachable).
6. **Pro‑gov impl setters (`0xFdbf6F70`).** balancePool/updateFeeRatio operator‑gates confirmed by simulation; the two address setters and slot‑2 use are decompiled. **Might hide:** nothing value‑bearing (Pro's `onlyGovernance` surface is small), but not 100% source‑confirmed.
7. **OZ ProxyAdmin (×12, `0xd290bd…`).** Source `ProxyAdmin.sol` in the tree is byte‑identical to OZ v5.5.0 upstream and the runtime is identical across 12 deployments with matching selectors and simulated `onlyOwner` guards — but it was **not recompiled** to a byte match (no solc in env). **Might hide:** effectively nothing (standard contract), but stated for honesty.

## Not fully expanded (out of the target's direct value path)
8. **Staking pool / sPro (`0xc0021e08…`, `0xdfe1308f…`).** Referenced by the bonds as the stake destination; not decompiled/simulated here. **Might hide:** the rebase/withdrawal policy for bonded Pro. Reachable only via the bond `deposit` paths already analyzed; does not add an unprivileged reach into the Treasury mint gate.
9. **Gnosis Safe's 32 owners.** All enumerated (`state/`), several are themselves contracts (possibly nested Safes). Not individually expanded — the Safe is the terminal 19/32 authority; no single owner is decisive. **Might hide:** the human/threshold structure behind the multisig (governance, not code).

## Not applicable
- **No off‑chain bridge/oracle/validator** is in the graph (single‑chain BSC deployment). The off‑chain trust that *does* exist is operator‑key/policy, covered in `AUDIT/04-OFFCHAIN-AND-TRUST.md`.
- **No hardcoded signer/secret** was found in any bytecode (this was checked, not skipped — `AUDIT/00-METHODOLOGY.md`).
