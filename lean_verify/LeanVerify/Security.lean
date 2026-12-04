import LeanVerify.Invariants
namespace LeanVerify
theorem synap_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : synapMint st amt val = none := by
  simp [synapMint, hLock]

theorem synap_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * synapUnitCostWei) : synapMint st amt val = none := by
  unfold synapMint
  simp [Nat.not_le_of_lt hUnder]

theorem synap_zero_owner_rejected (st : ContractState) :
    synapAcceptOwner st 0 = none := by
  simp [synapAcceptOwner]
end LeanVerify
