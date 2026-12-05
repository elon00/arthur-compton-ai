import LeanVerify.Invariants
namespace LeanVerify
theorem arthur_compton_ai_curve_price_nonzero (supply : Nat) :
    arthur_compton_aiCurvePrice supply > 0 := by
  unfold arthur_compton_aiCurvePrice arthur_compton_aiInitialPrice
  omega

theorem arthur_compton_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : arthur_compton_aiDisburse st caller amt = none := by
  simp [arthur_compton_aiDisburse, hAuth]

theorem arthur_compton_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : arthur_compton_aiDisburse st caller amt = none := by
  unfold arthur_compton_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
