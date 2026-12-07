import LeanVerify.Invariants
namespace LeanVerify
theorem pandora_sandbox_jail_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pandora_sandbox_jailMint st amt val = none := by
  simp [pandora_sandbox_jailMint, hLock]

theorem pandora_sandbox_jail_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pandora_sandbox_jailUnitCostWei) : pandora_sandbox_jailMint st amt val = none := by
  unfold pandora_sandbox_jailMint
  simp [Nat.not_le_of_lt hUnder]

theorem pandora_sandbox_jail_zero_owner_rejected (st : ContractState) :
    pandora_sandbox_jailAcceptOwner st 0 = none := by
  simp [pandora_sandbox_jailAcceptOwner]
end LeanVerify
