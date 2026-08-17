# Artifact 1 — Complete entry‑point enumeration

Every externally‑reachable function (public/external, fallback/receive, proxy‑exposed, callbacks) across every in‑scope contract, built mechanically from the source (verified) or the recovered ABI (unverified→`recovered/`). For each: its guard and a one‑line reason it is not exploitable — or a pointer to `AUDIT/03-FINDINGS.md`.

Guards observed empirically by simulating each state‑changing function from an unprivileged address (`0x…DeaDBeef`) against live state — see `recovered/_simulation_results.json`.

Conventions: **EOA/priv** = privileged party using legitimate power (out of scope per brief). **role** = gated by a mapping the owner/Safe controls. **open** = anyone may call.

---

## 1. CDaoToken (TARGET) — `0xa9d33E…` (verified)
ERC20 (OZ v5.5.0) + Ownable + custom honeypot in `_update`.

| Fn | Guard | Reason not exploitable (by an unprivileged attacker) |
|---|---|---|
| `transfer/transferFrom/approve/increase…` | open (ERC20) | Standard OZ ERC20; `_update` hook adds honeypot rules (below). No mint, no arbitrary‑from. |
| `_update` (hook on every transfer) | logic | If `from==pair1`&!wl → revert unless `transferStatus` (BUY switch); if `to==pair1`&!wl → burns `sellRatio` to dead (SELL tax). Moves value only **to dead**, never to a caller. No theft primitive. |
| `name/symbol/decimals/totalSupply/balanceOf/allowance/whitelist/…` | view | Read‑only. |
| `addWhitelist/removeWhitelist` | `onlyOwner` (EOA) | Owner‑only; whitelisting is a privileged switch. |
| `setTargetPool` | `onlyOwner` | Privileged; sets which pool the honeypot applies to. |
| `setTransferState` | `onlyOwner` | Privileged BUY on/off switch (currently **false** = buys disabled). |
| `setSellRates` | `onlyOwner` | Privileged; **no upper bound** (see Observation O‑4). |
| `transferGovernance` | `onlyOwner` | Privileged. |
| `setTargetRatio` | `onlyGovernance` (=RBS proxy) | Only the RBS proxy can call; RBS impl exposes no path to it (dormant). |
| `balancePool` | `onlyGovernance` (=RBS proxy) | Same; and it only burns pool CDAO→dead + `sync()` (raises price). Dormant + non‑theft. |
| **mint** | — | **Does not exist post‑construction.** Supply fixed at 180,000,000. Confirmed: `mint(...)` reverts. No inflation surface on CDAO. |

## 2. Pro Token — `0x8d6574…` (verified)
Same honeypot shape as CDAO, plus a treasury‑gated mint. `owner` is renounced to `dead` → all `onlyOwner` setters are **frozen**.

| Fn | Guard | Reason |
|---|---|---|
| `transfer/transferFrom/approve/…`, `_update` | open / logic | As CDAO but sell tax goes to `feeReceiver` (#21), not dead. `transferStatus`=true (buys enabled). |
| `mint(to,amount)` | `msg.sender==treasury` | **Only** the Treasury proxy (#10) can mint Pro. Single, correct minter gate. Attacker cannot become the treasury (frozen; `setTreasury` is `onlyOwner`, owner renounced). |
| `addWhitelist/removeWhitelist/setTargetPool/setTreasury/setTargetRatio/setTransferState/transferGovernance` | `onlyOwner` = dead | **Frozen forever** (owner renounced). Cannot be called by anyone. |
| `setFeeReceiver/setSellRates` | `onlyGovernance` (=Pro‑gov proxy #12) | Only the Pro‑gov operator EOA path; privileged. `setSellRates` capped ≤3000 (30%). |
| `balancePool` | `onlyGovernance` | Burns pool Pro→dead + `sync()`; privileged, non‑theft. |

## 3. RBSControl impl — `0xD50Eda…` (behind proxy #8, verified)
Holds 59.16M CDAO + 4.21M USDT + 0.33M Pro.

| Fn | Guard | Reason |
|---|---|---|
| `initialize` | `initializer` | Already initialized; re‑init reverts (`InvalidInitialization`, simulated). |
| `getAmountsIn/Out, getTokenPrice, getAmountForPair, estimateLiquidity*, quote, calculateLiquidityAmount` | view/pure | Read‑only. |
| `swap(path,in,outMin,deadline)` | `onlyOwner` (EOA `0xe561`) | Can dump the 59M CDAO tax‑free (RBS is whitelisted). **Privileged** — the "sell the token cheaply" power, but owner‑gated → out of scope. See `04-OFFCHAIN-AND-TRUST.md`. |
| `addLiquidity/removeLiquidity/burnLP/burnCPLP` | `onlyOwner` | Privileged AMM management. |
| `mint(usd,profit)` | `onlyOwner` | Calls `treasury.depositStableReserve`; privileged. Bounded ≤200k/tx, 30‑min cadence, and requires RBS Pro balance <20k. |

## 4. CryptoTreasury impl — `0xE6fa68…` (behind proxy #10, verified)
The **only** minter of Pro. Every mint path is role‑gated.

| Fn | Guard | Reason |
|---|---|---|
| `initialize` | `initializer` | Initialized; re‑init reverts. |
| `setRbsContract` | `onlyOwner` (Safe) | Privileged. |
| `depositStableReserve(token,amt,profit)` | `onlyUnauthorized` = `rbs \|\| isReserveDepositor[sender]` | Mints `value−profit` Pro to caller. Callable only by RBS or a reserve‑depositor bond (roles). Unprivileged EOA is not in either set → cannot call. |
| `depositBondReserve(token,amt,profit)` | `isLiquidityToken && isLiquidityDepositor[sender]` | Role‑gated to the LP bond contracts. |
| `destroyBondReserve(token,amt,profit)` | `isReserveToken && isReserveDepositor[sender]` | Role‑gated. Burns `amt`, mints `profit`. Reachable only *through* a reserve bond (#18) — see Observation O‑1. |
| `mintRewards(recipient,amt)` | `isRewardManager[sender]` && `amt≤excessReserves()` | Role‑gated to the distributor (#20). |
| `auditReserves` | `onlyOwner` | Recomputes `totalReserves` from real balances (privileged, would *lower* it — see O‑3). |
| `queue/toggle` | `onlyOwner` | Add/activate roles; the sole way to become a depositor/manager/reserve‑token. Owner = Safe. |
| `valueOf/supplied/excessReserves` | view | Read‑only. `valueOf` uses fixed token decimals (USDT 18, Pro 9) — not attacker‑movable. |

## 5. Transparent proxies #8/#10/#12 — `0xc2d859…`,`0xf9074b…`,`0x96079e…` (verified)
| Path | Guard | Reason |
|---|---|---|
| `fallback` → `delegatecall(impl)` | open | Delegates to the impl above; all impl guards apply. |
| admin path (`upgradeToAndCall`) | `msg.sender == immutable ProxyAdmin` | Only the ProxyAdmin (#16) may upgrade; anyone else falls through to the impl. |
| `receive` | open | Accepts BNB (none held). |

## 6. OZ ProxyAdmin (#16, ×12 identical) — `recovered/proxyadmin/`
| Fn | Guard | Reason |
|---|---|---|
| `upgradeAndCall(proxy,impl,data)` | `onlyOwner` | Simulated: unprivileged → `OwnableUnauthorizedAccount`. Owner is the Safe or an EOA (per proxy). Privileged. |
| `transferOwnership/renounceOwnership` | `onlyOwner` | Simulated revert for unprivileged. |
| `owner/UPGRADE_INTERFACE_VERSION` | view | Read‑only. Bytecode identical to OZ ProxyAdmin v5; no constants/secrets (see `recovered/proxyadmin/`). |

## 7. Pro‑governance impl (#13, recovered) — `recovered/progov_impl/`
Wraps Pro's `onlyGovernance` functions. Slots: 0=Pro, 1=operator EOA, 2=EOA.

| Fn (selector) | Guard (simulated) | Reason |
|---|---|---|
| `260fbfb9` (balancePool wrapper) | `msg.sender == slot1` (operator EOA) → else `0x094c1ba4` | Calls `Pro.balancePool()`; operator‑gated. Privileged, non‑theft. |
| `updateFeeRatio(uint256)` (`55ebc363`) | operator‑gated (`0x094c1ba4`) | Calls `Pro.setSellRates`; privileged. |
| `9a799e0f/aa3ec930` (address setters) | `onlyOwner` → `OwnableUnauthorizedAccount` | Privileged. |
| `initialize` | `initializer` → `InvalidInitialization` | Initialized. |
| `owner/transferOwnership/renounceOwnership` | Ownable | Privileged. |
| views `1282331a/3130f95b/79fafc69` | view | Read‑only. |

## 8. Reserve BondDepository (#18, ×3) — `recovered/reserveDepositor_impl/`  •  principle = **Pro**, bondPrice 80/85/90
| Fn (selector) | Guard (simulated) | Reason |
|---|---|---|
| `deposit(…)` (`fad3cc4b`) | `base.isBind(depositor)` (`0x2e118f56` if not) + price/cap checks | **Open after self‑binding.** Routes to `treasury.destroyBondReserve` → mints `payoutFor(value)`=1.11–1.25× the deposited Pro. **See Observation O‑1** (did not survive economic bar). |
| `redeem(depositor,…)` (`1e9a6950`) | business logic (`0x71498370`) | Releases vested payout to the bond's recorded depositor; standard Olympus vesting. Cannot claim another user's bond (indexed by recipient). |
| `setContract/initializeBondTerms/setBondTerms/setAdjustment/…` | `onlyOwner` (EOA `0x8533e14c`) → `OwnableUnauthorizedAccount` | Privileged bond‑term config. |
| `bondPrice/payoutFor/terms/pendingPayoutFor/percentVestedFor/…` | view | Read‑only. |

## 9. Liquidity BondDepository (#19, ×4) — `recovered/liquidityDepositor_impl/`  •  principle = **pair2 LP**, priced ≈ market ($58.88 vs $60.17)
| Fn (selector) | Guard (simulated) | Reason |
|---|---|---|
| `deposit(…)` (`8dbdbe6d`/`fad3cc4b`) | bind gate + price/cap (`0x5e23f093`) | Bonds LP → mints Pro at ≈ market via `depositBondReserve`. ~2% discount = normal bond, scales with capital → no finding (O‑2). |
| `redeem` (`4458a14c`) | business logic | Vested release; standard. |
| `setBondTerms/setAdjustment/setContract/initialize*` | `onlyOwner` → `OwnableUnauthorizedAccount` | Privileged. |
| pricing views | view | Read‑only; LP valued by StandardBondingCalculator (#17). |

## 10. StakingDistributor / manager (#20, recovered) — `recovered/manager_impl/`
| Fn (selector) | Guard (simulated) | Reason |
|---|---|---|
| `distribute()` (`e4fc6b6d`) | **open** (SUCCESS in sim) | Standard Olympus epoch distribute; mints Pro rewards only to pre‑registered `recipients` (attacker is not one) up to `excessReserves`. No caller‑controlled payout. |
| `setAdjustment/addRecipient/removeRecipient/…` | `onlyOwner` (EOA `0x8533e14c`) → `OwnableUnauthorizedAccount` | Privileged. Recipients cannot be self‑added. |
| `nextRewardAt/nextRewardFor/info/…` | view | Read‑only. |

## 11. Fee‑receiver / processor (#21, recovered) — `recovered/feeReceiver_impl/`  •  receives Pro sell‑tax
| Fn (selector) | Guard (simulated) | Reason |
|---|---|---|
| `exec()` (`c1c0e9c4`) | `Unauthorized` for unprivileged | Swaps/distributes collected Pro fees; role‑gated. |
| `addReceiver/removeReceiver/setThreshold/grantRole/revokeRole` | AccessControl (`AccessControlUnauthorizedAccount`) | Role‑gated (DEFAULT_ADMIN_ROLE). |
| `initialize` | `InvalidInitialization` | Initialized. |
| `receivers/threshold/swapRouter/hasRole/…` | view | Read‑only. |

## 12. StandardBondingCalculator (#17, recovered) — `recovered/bondCalculator/`
| Fn | Guard | Reason |
|---|---|---|
| `valuation/markdown/getKValue/getTotalValue` | **view/pure only** | No state, no auth surface. Values LP as `2·sqrt(k)·markdown` (standard Olympus). Constants are only SafeMath/FixedPoint error strings (see `recovered/bondCalculator/`). Used by the Treasury to price LP bonds; a wrong valuation would mis‑price LP bonds, but the live LP bond price ≈ market (O‑2). |

## 13. Referral / "bind" registry (#22, recovered) — `recovered/base_registry/`
| Fn (selector) | Guard | Reason |
|---|---|---|
| `bind(referrer)` (`81bac14f`) | **open**, referrer must already be bound (else `0xca40dfa3`) | Self‑service registration: `bind(owner)` from an arbitrary address **succeeds** (simulated). This makes the bond `isBind` gate self‑clearable — it is registration, not access control (see O‑1 rebuttal). |
| `update(user)` (`1c1b8772`) | `isCaller[sender]` | Only registered caller contracts. |
| `setCaller/setStatus/transferOwnership/renounceOwnership` | `onlyOwner` (EOA `0x79ddd42d`) | Privileged. |
| `isBind/isValid/getReferrer/userInfo/…` | view | Read‑only. |

## 14. Canonical infra (verified by address + upstream bytecode — `integrity/`)
| Contract | Entry points | Reason |
|---|---|---|
| PancakePair #3/#4 | `swap/mint/burn/skim/sync/transfer/approve/permit` | Byte‑identical PancakeSwap V2 pair (k‑invariant enforced in `swap`; `skim/sync` are standard). #3 ≡ #4 bytecode. Standard AMM. |
| PancakeFactory #5 | `createPair`, `setFeeTo*` | Canonical; `setFeeTo*` gated to `feeToSetter`. |
| PancakeRouter #6 | swap/add/remove liquidity helpers | Canonical, stateless router. |
| USDT #7 | ERC20 + owner mint/`getOwner` | Canonical Binance‑Peg BSC‑USD; owned by Binance, out of scope. |
| Safe proxy/singleton #14/#15 | `execTransaction`, owner mgmt | Canonical Safe 1.4.1; `execTransaction` requires 19/32 signatures. |

**Coverage note:** every externally‑reachable function above is accounted for. The only functions callable by an unprivileged attacker that *move value* are: the two bond `deposit` paths (#8/#9, gated by self‑service binding, analyzed in O‑1/O‑2), `distribute()` (#10, no caller payout), and the AMM `swap` on the canonical pairs. Everything else is view, `onlyOwner`/`onlyGovernance`/role‑gated, `initializer`‑spent, or frozen (Pro's renounced owner).
