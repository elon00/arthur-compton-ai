import LeanVerify.Correctness
namespace LeanVerify
def arthur_compton_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (arthur_compton_aiDisburse arthur_compton_aiInitReserve 7 200).isSome = true := by decide
example : arthur_compton_aiDisburse arthur_compton_aiInitReserve 9 200 = none := by decide
example : arthur_compton_aiDisburse arthur_compton_aiInitReserve 7 600 = none := by decide
end LeanVerify
