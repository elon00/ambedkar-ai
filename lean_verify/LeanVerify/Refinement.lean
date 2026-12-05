import LeanVerify.Correctness
namespace LeanVerify
def ambedkar_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ambedkar_aiMint ambedkar_aiInit 2 (2 * ambedkar_aiUnitCostWei)).isSome = true := by decide
example : ambedkar_aiMint { ambedkar_aiInit with locked := 2 } 1 ambedkar_aiUnitCostWei = none := by decide
example : ambedkar_aiAcceptOwner ambedkar_aiInit 0 = none := by decide
end LeanVerify
