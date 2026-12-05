-- Grounded in hashkey-insurance-ai (contracts/HashKeyParametricInsurance.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hashkey_insurance_aiUnitCostWei : Nat := 100000
def hashkey_insurance_aiMaxCap : Nat := 10000
def hashkey_insurance_aiDecimals : Nat := 9
inductive HashkeyInsuranceAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
