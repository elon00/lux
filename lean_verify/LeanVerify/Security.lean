import LeanVerify.Invariants
namespace LeanVerify
theorem lux_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : luxMint st amt val = none := by
  simp [luxMint, hLock]

theorem lux_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * luxUnitCostWei) : luxMint st amt val = none := by
  unfold luxMint
  simp [Nat.not_le_of_lt hUnder]

theorem lux_zero_owner_rejected (st : ContractState) :
    luxAcceptOwner st 0 = none := by
  simp [luxAcceptOwner]
end LeanVerify
