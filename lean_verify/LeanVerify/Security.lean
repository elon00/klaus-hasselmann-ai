import LeanVerify.Invariants
namespace LeanVerify
theorem klaus_hasselmann_ai_curve_price_nonzero (supply : Nat) :
    klaus_hasselmann_aiCurvePrice supply > 0 := by
  unfold klaus_hasselmann_aiCurvePrice klaus_hasselmann_aiInitialPrice
  omega

theorem klaus_hasselmann_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : klaus_hasselmann_aiDisburse st caller amt = none := by
  simp [klaus_hasselmann_aiDisburse, hAuth]

theorem klaus_hasselmann_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : klaus_hasselmann_aiDisburse st caller amt = none := by
  unfold klaus_hasselmann_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
