import LeanVerify.Transitions
namespace LeanVerify
def rudolf_clausius_aiCurvePrice (supply : Nat) : Nat :=
  rudolf_clausius_aiInitialPrice + rudolf_clausius_aiSlope * supply
end LeanVerify
