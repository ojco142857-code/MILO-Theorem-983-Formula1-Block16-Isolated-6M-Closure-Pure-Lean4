import Teorema983F116

/-!
# Verificación estructural del Teorema #983 de MILO (`f1_16`)
Núcleo puro de Lean 4.36.0 (sin Mathlib), 0 `sorry`, 0 `sorryAx`, sin `native_decide`.
-/

namespace MILO.Teorema983

open CuadradosMagicos3x3.Nivel3.Seccion8_55.CierreAislado6M

/-- Teorema #983 del Índice Maestro de MILO (`f1_16`). -/
theorem teorema_983_f1_16 : f1Libre 160 10 = true := f1_16

/-- Lema auxiliar de corrección universal de `allRange`. -/
theorem allRange_sound : ∀ (n a : Nat) (f : Nat → Bool),
    allRange a n f = true → ∀ x, a ≤ x → x < a + n → f x = true
  | 0, _, _, _, _, h1, h2 => by omega
  | n + 1, a, f, h, x, h1, h2 => by
    simp only [allRange, Bool.and_eq_true] at h
    by_cases hax : x = a
    · subst hax; exact h.1
    · exact allRange_sound n (a + 1) f h.2 x (by omega) (by omega)

/-- Motor 1: puente universal del bloque `f1_16` a todo `j ∈ [160, 169]`. -/
theorem motor1_bloque_j_160_169 :
    ∀ j : Nat, 160 ≤ j → j < 170 →
      gLibre6M ((83521 + (2 * j + 1) * (2 * j + 1)) / 2) = true := by
  intro j h1 h2
  exact allRange_sound 10 160
    (fun k => gLibre6M ((83521 + (2 * k + 1) * (2 * k + 1)) / 2))
    f1_16 j h1 h2

private theorem sq_mod_sound (m : Nat) (hm : 0 < m) (f : Nat → Bool)
    (hmod : ∀ x, f x = f (x % m))
    (hfin : ∀ r : Fin m, f (r.1 * r.1) = true) (L : Nat) :
    f (L * L) = true := by
  rw [hmod (L * L), Nat.mul_mod, ← hmod ((L % m) * (L % m))]
  exact hfin ⟨L % m, Nat.mod_lt L hm⟩

/-- Motor 2: corrección universal de la criba `pasaQR6M` sobre todo cuadrado perfecto `L^2`. -/
theorem motor2_pasaQR6M_sound (L : Nat) : pasaQR6M (L * L) = true := by
  have h16 : esSq16 (L * L) = true := sq_mod_sound 16 (by decide) esSq16 (fun _ => by simp [esSq16]) (by decide) L
  have h9  : esSq9  (L * L) = true := sq_mod_sound 9  (by decide) esSq9  (fun _ => by simp [esSq9])  (by decide) L
  have h5  : esSq5  (L * L) = true := sq_mod_sound 5  (by decide) esSq5  (fun _ => by simp [esSq5])  (by decide) L
  have h7  : esSq7  (L * L) = true := sq_mod_sound 7  (by decide) esSq7  (fun _ => by simp [esSq7])  (by decide) L
  have h11 : esSq11 (L * L) = true := sq_mod_sound 11 (by decide) esSq11 (fun _ => by simp [esSq11]) (by decide) L
  have h13 : esSq13 (L * L) = true := sq_mod_sound 13 (by decide) esSq13 (fun _ => by simp [esSq13]) (by decide) L
  have h19 : esSq19 (L * L) = true := sq_mod_sound 19 (by decide) esSq19 (fun _ => by simp [esSq19]) (by decide) L
  have h23 : esSq23 (L * L) = true := sq_mod_sound 23 (by decide) esSq23 (fun _ => by simp [esSq23]) (by decide) L
  have h29 : esSq29 (L * L) = true := sq_mod_sound 29 (by decide) esSq29 (fun _ => by simp [esSq29]) (by decide) L
  have h31 : esSq31 (L * L) = true := sq_mod_sound 31 (by decide) esSq31 (fun _ => by simp [esSq31]) (by decide) L
  have h37 : esSq37 (L * L) = true := sq_mod_sound 37 (by decide) esSq37 (fun _ => by simp [esSq37]) (by decide) L
  have h41 : esSq41 (L * L) = true := sq_mod_sound 41 (by decide) esSq41 (fun _ => by simp [esSq41]) (by decide) L
  have h43 : esSq43 (L * L) = true := sq_mod_sound 43 (by decide) esSq43 (fun _ => by simp [esSq43]) (by decide) L
  have h47 : esSq47 (L * L) = true := sq_mod_sound 47 (by decide) esSq47 (fun _ => by simp [esSq47]) (by decide) L
  have h53 : esSq53 (L * L) = true := sq_mod_sound 53 (by decide) esSq53 (fun _ => by simp [esSq53]) (by decide) L
  simp [pasaQR6M, h16, h9, h5, h7, h11, h13, h19, h23, h29, h31, h37, h41, h43, h47, h53]

/-- Motor 3: clasificación exacta del bloque `j ∈ [160, 169]`: `j = 161` satisface `17 ∣ g(161) = 93925`, y los 9 restantes son impares, coprimos con 17 y en `[93281, 99221] ⊆ [1, 125282]`. -/
theorem motor3_clasificacion_bloque_160_169 :
    (83521 + (2 * 161 + 1) * (2 * 161 + 1)) / 2 = 93925 ∧
    93925 % 17 = 0 ∧
    allRange 160 10 (fun j =>
      let g := (83521 + (2 * j + 1) * (2 * j + 1)) / 2
      (g % 2 == 1) && (93281 <= g) && (g <= 99221) && (g <= 125282) &&
      ((j == 161) || (g % 17 != 0))) = true := by
  decide

/-- Motor 4: testigo aritmético exacto del único sobreviviente de `pasaQR6M` en el bloque (`j = 163`, `g = 95225`, `c = 228`, `q = 84`, `K = 24451`, `L1^2 = 3687138016`, `N_* = 14826953 > 6034536`). -/
theorem motor4_testigo_sobreviviente_j163 :
    (83521 + (2 * 163 + 1) * (2 * 163 + 1)) / 2 = 95225 ∧
    (228 * 95225) % 289 = 175 ∧
    175 + 289 * 84 = 24451 ∧
    95225 * 95225 - 9 * 24451 * 24451 = 3687138016 ∧
    pasaQR6M 3687138016 = true ∧
    (95225 * 95225 - 8 * 24451 * 24451) / 289 = 14826953 ∧
    6034536 < 14826953 ∧
    parLibre6M 95225 (95225 * 95225) 175 84 = true := by
  decide

/-- Teorema Maestro del Teorema #983 de MILO. -/
theorem teorema_maestro_983 :
    f1Libre 160 10 = true ∧
    (∀ j : Nat, 160 ≤ j → j < 170 →
      gLibre6M ((83521 + (2 * j + 1) * (2 * j + 1)) / 2) = true) ∧
    (∀ L : Nat, pasaQR6M (L * L) = true) ∧
    93925 % 17 = 0 ∧
    pasaQR6M 3687138016 = true ∧
    6034536 < 14826953 := by
  exact ⟨teorema_983_f1_16, motor1_bloque_j_160_169, motor2_pasaQR6M_sound,
         by decide, by decide, by decide⟩

#print axioms teorema_983_f1_16
#print axioms motor1_bloque_j_160_169
#print axioms motor2_pasaQR6M_sound
#print axioms motor3_clasificacion_bloque_160_169
#print axioms motor4_testigo_sobreviviente_j163
#print axioms teorema_maestro_983

end MILO.Teorema983
