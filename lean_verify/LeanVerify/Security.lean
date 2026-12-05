import LeanVerify.Invariants
namespace LeanVerify
theorem krypton_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : krypton_lensMint st amt val = none := by
  simp [krypton_lensMint, hLock]

theorem krypton_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * krypton_lensUnitCostWei) : krypton_lensMint st amt val = none := by
  unfold krypton_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem krypton_lens_zero_owner_rejected (st : ContractState) :
    krypton_lensAcceptOwner st 0 = none := by
  simp [krypton_lensAcceptOwner]
end LeanVerify
