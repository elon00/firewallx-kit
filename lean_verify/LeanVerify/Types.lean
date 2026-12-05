-- Grounded in firewallx-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def firewallx_kitUnitCostWei : Nat := 100000
def firewallx_kitMaxCap : Nat := 10000
def firewallx_kitDecimals : Nat := 18
inductive FirewallxKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
