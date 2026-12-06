import LeanVerify.Invariants
namespace LeanVerify
theorem boston_quadruped_teleop_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : boston_quadruped_teleopMint st amt val = none := by
  simp [boston_quadruped_teleopMint, hLock]

theorem boston_quadruped_teleop_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * boston_quadruped_teleopUnitCostWei) : boston_quadruped_teleopMint st amt val = none := by
  unfold boston_quadruped_teleopMint
  simp [Nat.not_le_of_lt hUnder]

theorem boston_quadruped_teleop_zero_owner_rejected (st : ContractState) :
    boston_quadruped_teleopAcceptOwner st 0 = none := by
  simp [boston_quadruped_teleopAcceptOwner]
end LeanVerify
