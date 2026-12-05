import LeanVerify.Invariants
namespace LeanVerify
theorem tbillx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tbillxMint st amt val = none := by
  simp [tbillxMint, hLock]

theorem tbillx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tbillxUnitCostWei) : tbillxMint st amt val = none := by
  unfold tbillxMint
  simp [Nat.not_le_of_lt hUnder]

theorem tbillx_zero_owner_rejected (st : ContractState) :
    tbillxAcceptOwner st 0 = none := by
  simp [tbillxAcceptOwner]
end LeanVerify
