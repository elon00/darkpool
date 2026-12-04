import LeanVerify.Correctness
namespace LeanVerify
def darkpoolInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (darkpoolMint darkpoolInit 2 (2 * darkpoolUnitCostWei)).isSome = true := by decide
example : darkpoolMint { darkpoolInit with locked := 2 } 1 darkpoolUnitCostWei = none := by decide
example : darkpoolAcceptOwner darkpoolInit 0 = none := by decide
end LeanVerify
