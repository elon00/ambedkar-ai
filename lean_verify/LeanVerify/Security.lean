import LeanVerify.Invariants
namespace LeanVerify
theorem ambedkar_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ambedkar_aiMint st amt val = none := by
  simp [ambedkar_aiMint, hLock]

theorem ambedkar_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ambedkar_aiUnitCostWei) : ambedkar_aiMint st amt val = none := by
  unfold ambedkar_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem ambedkar_ai_zero_owner_rejected (st : ContractState) :
    ambedkar_aiAcceptOwner st 0 = none := by
  simp [ambedkar_aiAcceptOwner]
end LeanVerify
