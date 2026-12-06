import LeanVerify.State
namespace LeanVerify
def boston_quadruped_teleopMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * boston_quadruped_teleopUnitCostWei then none
  else if st.totalSupply + amount > boston_quadruped_teleopMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def boston_quadruped_teleopAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
