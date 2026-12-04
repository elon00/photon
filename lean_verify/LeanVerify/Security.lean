import LeanVerify.Invariants
namespace LeanVerify
theorem photon_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : photonMint st amt val = none := by
  simp [photonMint, hLock]

theorem photon_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * photonUnitCostWei) : photonMint st amt val = none := by
  unfold photonMint
  simp [Nat.not_le_of_lt hUnder]

theorem photon_zero_owner_rejected (st : ContractState) :
    photonAcceptOwner st 0 = none := by
  simp [photonAcceptOwner]
end LeanVerify
