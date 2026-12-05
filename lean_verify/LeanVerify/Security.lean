import LeanVerify.Invariants
namespace LeanVerify
theorem hashkey_insurance_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hashkey_insurance_aiMint st amt val = none := by
  simp [hashkey_insurance_aiMint, hLock]

theorem hashkey_insurance_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hashkey_insurance_aiUnitCostWei) : hashkey_insurance_aiMint st amt val = none := by
  unfold hashkey_insurance_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem hashkey_insurance_ai_zero_owner_rejected (st : ContractState) :
    hashkey_insurance_aiAcceptOwner st 0 = none := by
  simp [hashkey_insurance_aiAcceptOwner]
end LeanVerify
