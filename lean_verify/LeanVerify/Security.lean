import LeanVerify.Invariants
namespace LeanVerify
theorem charles_lyell_ai_curve_price_nonzero (supply : Nat) :
    charles_lyell_aiCurvePrice supply > 0 := by
  unfold charles_lyell_aiCurvePrice charles_lyell_aiInitialPrice
  omega

theorem charles_lyell_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : charles_lyell_aiDisburse st caller amt = none := by
  simp [charles_lyell_aiDisburse, hAuth]

theorem charles_lyell_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : charles_lyell_aiDisburse st caller amt = none := by
  unfold charles_lyell_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
