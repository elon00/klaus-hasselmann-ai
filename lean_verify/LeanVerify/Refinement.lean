import LeanVerify.Correctness
namespace LeanVerify
def klaus_hasselmann_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (klaus_hasselmann_aiDisburse klaus_hasselmann_aiInitReserve 7 200).isSome = true := by decide
example : klaus_hasselmann_aiDisburse klaus_hasselmann_aiInitReserve 9 200 = none := by decide
example : klaus_hasselmann_aiDisburse klaus_hasselmann_aiInitReserve 7 600 = none := by decide
end LeanVerify
