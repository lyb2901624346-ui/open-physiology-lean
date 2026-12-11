-- A synthetic arithmetic rule for checking the Rust-Lean integration.
-- It has no medical interpretation.
def evaluateSum (left right : Option Int) : Option Int :=
  match left, right with
  | some a, some b => some (a + b)
  | _, _ => none

theorem missingLeft (right : Option Int) :
    evaluateSum none right = none := by
  rfl

theorem missingRight (left : Option Int) :
    evaluateSum left none = none := by
  cases left <;> rfl

theorem completeInputs (left right : Int) :
    evaluateSum (some left) (some right) = some (left + right) := by
  rfl

theorem resultRequiresBoth (left right : Option Int) (value : Int)
    (h : evaluateSum left right = some value) :
    ∃ a b : Int, left = some a ∧ right = some b := by
  cases left <;> cases right <;> simp [evaluateSum] at *
