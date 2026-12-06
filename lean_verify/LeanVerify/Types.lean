-- Grounded in boston-quadruped-teleop (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def boston_quadruped_teleopUnitCostWei : Nat := 100000
def boston_quadruped_teleopMaxCap : Nat := 10000
def boston_quadruped_teleopDecimals : Nat := 18
inductive BostonQuadrupedTeleopErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
