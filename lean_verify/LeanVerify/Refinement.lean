import LeanVerify.Correctness
namespace LeanVerify
def hashkey_insurance_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hashkey_insurance_aiMint hashkey_insurance_aiInit 2 (2 * hashkey_insurance_aiUnitCostWei)).isSome = true := by decide
example : hashkey_insurance_aiMint { hashkey_insurance_aiInit with locked := 2 } 1 hashkey_insurance_aiUnitCostWei = none := by decide
example : hashkey_insurance_aiAcceptOwner hashkey_insurance_aiInit 0 = none := by decide
end LeanVerify
