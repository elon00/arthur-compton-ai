import LeanVerify.Transitions
namespace LeanVerify
def arthur_compton_aiCurvePrice (supply : Nat) : Nat :=
  arthur_compton_aiInitialPrice + arthur_compton_aiSlope * supply
end LeanVerify
