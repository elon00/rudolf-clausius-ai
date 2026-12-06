import LeanVerify.Correctness
namespace LeanVerify
def rudolf_clausius_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (rudolf_clausius_aiDisburse rudolf_clausius_aiInitReserve 7 200).isSome = true := by decide
example : rudolf_clausius_aiDisburse rudolf_clausius_aiInitReserve 9 200 = none := by decide
example : rudolf_clausius_aiDisburse rudolf_clausius_aiInitReserve 7 600 = none := by decide
end LeanVerify
