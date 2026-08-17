# Integrity checks — shared building blocks vs real upstream

Checked against upstream repos/known addresses, **not** against copies shipped with the project (a doctored baseline would blind a diff‑based review). Data: `oz_v5.5.0_check.json`, `bytecode/_codehashes.json`.

## OpenZeppelin (source, byte‑for‑byte vs GitHub tags)
- **Non‑upgradeable set (token, proxies, ProxyAdmin, ERC20/Ownable/SafeERC20/…): 22/22 files IDENTICAL to OZ `v5.5.0`.** Includes `proxy/transparent/ProxyAdmin.sol` and `TransparentUpgradeableProxy.sol` — so the proxy/admin machinery is authentic OZ.
- **Upgradeable set (used by RBSControl & CryptoTreasury): authentic but older point releases** — `OwnableUpgradeable.sol` and `ContextUpgradeable.sol` match `v5.4.0`; `Initializable.sol` matches the `v5.0.x–v5.2.x` line (header says v5.0.0; the only deltas vs newer tags are a version‑string comment, a doc typo `reininitialization`, and an import path). **No logic tampering** — every delta is comment/whitespace/import only.
- Conclusion: **no doctored OZ baseline.** A diff‑based review of the project's own contracts against OZ is trustworthy.

## PancakeSwap / USDT / Safe (canonical by address + bytecode identity)
| Contract | Address | Check |
|---|---|---|
| PancakeFactory V2 | `0xca143ce32fe78f1f7019d7d551a6402fc5350c73` | The canonical BSC PancakeSwap V2 factory address; source verified as `PancakeFactory` (0.5.16). |
| PancakeRouter V2 | `0x10ed43c718714eb63d5aa57b78b54704e256024e` | Canonical BSC router; verified `PancakeRouter`. |
| USDT (BSC‑USD) | `0x55d398326f99059ff775485246999027b3197955` | Canonical Binance‑Peg BSC‑USD; verified `BEP20USDT`. |
| pair1 CDAO/Pro & pair2 USDT/Pro | `0x86ac45…` / `0x63844b…` | **Byte‑identical to each other** (codehash `60e4bcb1…`), both `factory()==PancakeFactory`, and `getPair(token0,token1)` returns the same address → genuine factory‑created V2 pairs, not look‑alikes. |
| Safe L2 singleton | `0x29fcB43b46531BcA003ddC8FCB67FFE91900C762` | Canonical Safe **v1.4.1** L2 singleton address; verified `SafeL2`. Proxy `0x912008…` points its slot‑0 to this singleton. |

## Byte‑identity clusters (in‑project, `bytecode/_codehashes.json`)
- **12 ProxyAdmins are byte‑identical** (codehash `d6d2b1d0…`, 879B) → a single recovery (`recovered/proxyadmin/`) covers all of: the governance/RBS, Treasury, Pro‑gov, fee‑receiver, 3 reserve‑bond, 4 liquidity‑bond, and reward‑manager admins.
- **pair1 ≡ pair2** (codehash `60e4bcb1…`).
- The 3 reserve‑bond proxies share impl `0x03a05f1b`; the 4 liquidity‑bond proxies share impl `0xa394dcc7` → one recovery each.

## Verdict
No shared building block was quietly altered. The only non‑standard code in the system is the project's own contracts (target, Pro, RBS, Treasury, bonds, staking, registry), all of which are in `contracts/` (verified) or `recovered/` (recovered).
