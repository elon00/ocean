import LeanVerify.Invariants
namespace LeanVerify
theorem ocean_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : oceanMint st amt val = none := by
  simp [oceanMint, hLock]

theorem ocean_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * oceanUnitCostWei) : oceanMint st amt val = none := by
  unfold oceanMint
  simp [Nat.not_le_of_lt hUnder]

theorem ocean_zero_owner_rejected (st : ContractState) :
    oceanAcceptOwner st 0 = none := by
  simp [oceanAcceptOwner]
end LeanVerify
