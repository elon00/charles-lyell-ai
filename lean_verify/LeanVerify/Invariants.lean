import LeanVerify.Transitions
namespace LeanVerify
def charles_lyell_aiCurvePrice (supply : Nat) : Nat :=
  charles_lyell_aiInitialPrice + charles_lyell_aiSlope * supply
end LeanVerify
