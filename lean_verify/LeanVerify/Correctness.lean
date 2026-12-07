import LeanVerify.Security
namespace LeanVerify
theorem boston_quadruped_teleop_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : boston_quadruped_teleopMint st amt val = some st') :
    st'.totalSupply <= boston_quadruped_teleopMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold boston_quadruped_teleopMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem boston_quadruped_teleop_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : boston_quadruped_teleopMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold boston_quadruped_teleopMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
