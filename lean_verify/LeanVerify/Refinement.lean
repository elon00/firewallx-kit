import LeanVerify.Correctness
namespace LeanVerify
def firewallx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (firewallx_kitMint firewallx_kitInit 2 (2 * firewallx_kitUnitCostWei)).isSome = true := by decide
example : firewallx_kitMint { firewallx_kitInit with locked := 2 } 1 firewallx_kitUnitCostWei = none := by decide
example : firewallx_kitAcceptOwner firewallx_kitInit 0 = none := by decide
end LeanVerify
