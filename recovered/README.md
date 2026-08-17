# Recovered behavior — the 8 unverified value‑path contracts

Each folder holds three first‑class recovery artifacts (per `AUDIT/00-METHODOLOGY.md`):
`heimdall/decompiled.sol` + `heimdall/abi.json` (heimdall v0.9.2), `*.sevm.sol` (sevm, independent decompiler), `*.evmole.json` + `*.structure.txt` (selectors/args/mutability/storage), plus constants (inside evmole.json) and simulated guards (`_simulation_results.json`).

| Folder | Contract | Live address(es) | Role | Guard (simulated) |
|---|---|---|---|---|
| `progov_impl/` | Pro‑governance logic | impl `0xFdbf6F70…` (proxy `0x96079e…`) | wraps Pro `balancePool`/`setSellRates` | operator EOA + Ownable |
| `bondCalculator/` | StandardBondingCalculator | `0xeeb3cab4…` | LP valuation for bonds | view‑only (no auth surface) |
| `reserveDepositor_impl/` | Reserve BondDepository | `0x03a05f1b…` (×3 proxies) | bond **Pro**→mint Pro (**O‑1**) | `deposit` open after self‑bind; config `onlyOwner` |
| `liquidityDepositor_impl/` | Liquidity BondDepository | `0xa394dcc7…` (×4 proxies) | bond **LP**→mint Pro @≈market | `deposit` open after self‑bind; config `onlyOwner` |
| `manager_impl/` | StakingDistributor | `0x62e52600…` | mint Pro rewards to recipients | `distribute()` open (no caller payout); config `onlyOwner` |
| `feeReceiver_impl/` | Fee processor | `0x171053da…` | Pro sell‑tax sink | AccessControl |
| `proxyadmin/` | OZ ProxyAdmin (×12 identical) | `0xd290bd…` +11 | upgrade proxies | `onlyOwner` |
| `base_registry/` | Referral / "bind" registry | impl `0x553CD3…` (proxy `0x081797fe…`) | bond deposit gate | `bind()` open; admin `onlyOwner` |

Key selector map: `_selector_names.json` (4byte). Simulation of every state‑changing fn from an unprivileged caller: `_simulation_results.json`. Extracted constants confirm **no hardcoded signer/secret** in any of the above (only event/role hashes + SafeMath strings).
