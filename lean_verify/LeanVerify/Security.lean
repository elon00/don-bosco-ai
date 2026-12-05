import LeanVerify.Invariants
namespace LeanVerify
theorem don_bosco_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : don_bosco_aiMint st amt val = none := by
  simp [don_bosco_aiMint, hLock]

theorem don_bosco_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * don_bosco_aiUnitCostWei) : don_bosco_aiMint st amt val = none := by
  unfold don_bosco_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem don_bosco_ai_zero_owner_rejected (st : ContractState) :
    don_bosco_aiAcceptOwner st 0 = none := by
  simp [don_bosco_aiAcceptOwner]
end LeanVerify
