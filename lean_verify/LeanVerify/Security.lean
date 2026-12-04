import LeanVerify.Invariants
namespace LeanVerify
theorem compnd_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : compndMint st amt val = none := by
  simp [compndMint, hLock]

theorem compnd_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * compndUnitCostWei) : compndMint st amt val = none := by
  unfold compndMint
  simp [Nat.not_le_of_lt hUnder]

theorem compnd_zero_owner_rejected (st : ContractState) :
    compndAcceptOwner st 0 = none := by
  simp [compndAcceptOwner]
end LeanVerify
