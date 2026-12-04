import LeanVerify.Invariants
namespace LeanVerify
theorem stablex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : stablexMint st amt val = none := by
  simp [stablexMint, hLock]

theorem stablex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * stablexUnitCostWei) : stablexMint st amt val = none := by
  unfold stablexMint
  simp [Nat.not_le_of_lt hUnder]

theorem stablex_zero_owner_rejected (st : ContractState) :
    stablexAcceptOwner st 0 = none := by
  simp [stablexAcceptOwner]
end LeanVerify
