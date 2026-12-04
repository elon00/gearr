import LeanVerify.Invariants
namespace LeanVerify
theorem gearr_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : gearrMint st amt val = none := by
  simp [gearrMint, hLock]

theorem gearr_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * gearrUnitCostWei) : gearrMint st amt val = none := by
  unfold gearrMint
  simp [Nat.not_le_of_lt hUnder]

theorem gearr_zero_owner_rejected (st : ContractState) :
    gearrAcceptOwner st 0 = none := by
  simp [gearrAcceptOwner]
end LeanVerify
