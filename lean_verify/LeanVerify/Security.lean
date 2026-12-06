import LeanVerify.Invariants
namespace LeanVerify
theorem whispr_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : whispr_kitMint st amt val = none := by
  simp [whispr_kitMint, hLock]

theorem whispr_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * whispr_kitUnitCostWei) : whispr_kitMint st amt val = none := by
  unfold whispr_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem whispr_kit_zero_owner_rejected (st : ContractState) :
    whispr_kitAcceptOwner st 0 = none := by
  simp [whispr_kitAcceptOwner]
end LeanVerify
