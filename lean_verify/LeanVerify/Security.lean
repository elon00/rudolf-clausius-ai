import LeanVerify.Invariants
namespace LeanVerify
theorem rudolf_clausius_ai_curve_price_nonzero (supply : Nat) :
    rudolf_clausius_aiCurvePrice supply > 0 := by
  unfold rudolf_clausius_aiCurvePrice rudolf_clausius_aiInitialPrice
  omega

theorem rudolf_clausius_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : rudolf_clausius_aiDisburse st caller amt = none := by
  simp [rudolf_clausius_aiDisburse, hAuth]

theorem rudolf_clausius_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : rudolf_clausius_aiDisburse st caller amt = none := by
  unfold rudolf_clausius_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
