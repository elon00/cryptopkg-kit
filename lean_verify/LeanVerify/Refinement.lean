import LeanVerify.Correctness
namespace LeanVerify
def cryptopkg_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cryptopkg_kitMint cryptopkg_kitInit 2 (2 * cryptopkg_kitUnitCostWei)).isSome = true := by decide
example : cryptopkg_kitMint { cryptopkg_kitInit with locked := 2 } 1 cryptopkg_kitUnitCostWei = none := by decide
example : cryptopkg_kitAcceptOwner cryptopkg_kitInit 0 = none := by decide
end LeanVerify
