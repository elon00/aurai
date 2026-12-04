import LeanVerify.Invariants
namespace LeanVerify
theorem aurai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : auraiMint st amt val = none := by
  simp [auraiMint, hLock]

theorem aurai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * auraiUnitCostWei) : auraiMint st amt val = none := by
  unfold auraiMint
  simp [Nat.not_le_of_lt hUnder]

theorem aurai_zero_owner_rejected (st : ContractState) :
    auraiAcceptOwner st 0 = none := by
  simp [auraiAcceptOwner]
end LeanVerify
