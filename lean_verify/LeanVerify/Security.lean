import LeanVerify.Invariants
namespace LeanVerify
theorem cryptopkg_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cryptopkg_kitMint st amt val = none := by
  simp [cryptopkg_kitMint, hLock]

theorem cryptopkg_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cryptopkg_kitUnitCostWei) : cryptopkg_kitMint st amt val = none := by
  unfold cryptopkg_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem cryptopkg_kit_zero_owner_rejected (st : ContractState) :
    cryptopkg_kitAcceptOwner st 0 = none := by
  simp [cryptopkg_kitAcceptOwner]
end LeanVerify
