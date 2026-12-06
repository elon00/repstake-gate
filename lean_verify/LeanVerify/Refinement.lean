import LeanVerify.Correctness
namespace LeanVerify
def repstake_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (repstake_gateMint repstake_gateInit 2 (2 * repstake_gateUnitCostWei)).isSome = true := by decide
example : repstake_gateMint { repstake_gateInit with locked := 2 } 1 repstake_gateUnitCostWei = none := by decide
example : repstake_gateAcceptOwner repstake_gateInit 0 = none := by decide
end LeanVerify
