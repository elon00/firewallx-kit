import LeanVerify.Invariants
namespace LeanVerify
theorem firewallx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : firewallx_kitMint st amt val = none := by
  simp [firewallx_kitMint, hLock]

theorem firewallx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * firewallx_kitUnitCostWei) : firewallx_kitMint st amt val = none := by
  unfold firewallx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem firewallx_kit_zero_owner_rejected (st : ContractState) :
    firewallx_kitAcceptOwner st 0 = none := by
  simp [firewallx_kitAcceptOwner]
end LeanVerify
