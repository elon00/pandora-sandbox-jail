import LeanVerify.State
namespace LeanVerify
def pandora_sandbox_jailMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * pandora_sandbox_jailUnitCostWei then none
  else if st.totalSupply + amount > pandora_sandbox_jailMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def pandora_sandbox_jailAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
