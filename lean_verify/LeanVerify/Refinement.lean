import LeanVerify.Correctness
namespace LeanVerify
def boston_quadruped_teleopInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (boston_quadruped_teleopMint boston_quadruped_teleopInit 2 (2 * boston_quadruped_teleopUnitCostWei)).isSome = true := by decide
example : boston_quadruped_teleopMint { boston_quadruped_teleopInit with locked := 2 } 1 boston_quadruped_teleopUnitCostWei = none := by decide
example : boston_quadruped_teleopAcceptOwner boston_quadruped_teleopInit 0 = none := by decide
end LeanVerify
