import LeanVerify.Transitions
namespace LeanVerify
def klaus_hasselmann_aiCurvePrice (supply : Nat) : Nat :=
  klaus_hasselmann_aiInitialPrice + klaus_hasselmann_aiSlope * supply
end LeanVerify
