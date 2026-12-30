# Teorema #983 de MILO (`f1_16`)

## Español

**Exclusión exacta del bloque 16 de la Fórmula 1 ($j \in [160, 169]$) en la franja aislada $N_* \le 6\,034\,536$ del sector $17 \mid m_G$**

- **Autor:** Guillermo Antonio Rojas Avilés — MILO (Honda, Tolima, Colombia) · https://cuadradosmagicos3x3.com/
- **Identificador Lean 4:** `CuadradosMagicos3x3.Nivel3.Seccion8_55.CierreAislado6M.f1_16`
- **Fuente en MILO:** `FORMAL_N3/CierreAislado6M_8_55.lean` (línea 220)
- **Verificación formal:** Lean 4.36.0 puro (sin Mathlib), `EXIT_CODE = 0`, `0 sorry`, `0 sorryAx`, sin `native_decide`, `0` axiomas en `f1_16` (sin `Classical.choice`), auditado independientemente con SymPy.

### Enunciado matemático

En la Sección 8.55 del Nivel 3 ($N_3$) de MILO, el **Teorema #983** certifica $\mathrm{f1Libre}(160, 10) = \mathrm{true}$, cerrando exhaustivamente el bloque 16 ($160 \le j \le 169$, $g(j) \in [93\,281, 99\,221]$) de la Fórmula 1 en la franja aislada $1 \le N_* \le 6\,034\,536$: en $j = 161$ se activa $17 \mid g(161) = 93\,925$, y entre los $2\,003$ candidatos $K$ de los nueve valores coprimos con $17$, $2\,002$ caen en la criba cuadrática de 15 módulos `pasaQR6M` y el único sobreviviente ($j = 163$, $g = 95\,225$, $K = 24\,451$, $L_1^2 = 3\,687\,138\,016$) produce $N_* = 14\,826\,953 > 6\,034\,536$.

### Delimitación honesta del alcance

Este paquete cierra incondicionalmente el bloque 16 ($160 \le j \le 169$) de la Fórmula 1 en la franja aislada $N_* \le 6\,034\,536$. No cierra por sí solo los demás bloques de la Sección 8.55, el cierre global de $N_3$ ni el problema $9/9$ para $\omega(E) \ge 4$.

---

## English

**Exact Exclusion of Block 16 of Formula 1 ($j \in [160, 169]$) in the Isolated Band $N_* \le 6\,034\,536$ of Sector $17 \mid m_G$**

- **Author:** Guillermo Antonio Rojas Avilés — MILO (Honda, Tolima, Colombia) · https://cuadradosmagicos3x3.com/
- **Lean 4 identifier:** `CuadradosMagicos3x3.Nivel3.Seccion8_55.CierreAislado6M.f1_16`
- **MILO source:** `FORMAL_N3/CierreAislado6M_8_55.lean` (line 220)
- **Formal verification:** Pure Lean 4.36.0 (no Mathlib), `EXIT_CODE = 0`, `0 sorry`, `0 sorryAx`, no `native_decide`, `0` axioms on `f1_16` (no `Classical.choice`), independently audited in SymPy.

### Mathematical Statement

In Section 8.55 of Level 3 ($N_3$) of MILO, **Theorem #983** certifies $\mathrm{f1Libre}(160, 10) = \mathrm{true}$, exhaustively closing Block 16 ($160 \le j \le 169$, $g(j) \in [93\,281, 99\,221]$) of Formula 1 in the isolated band $1 \le N_* \le 6\,034\,536$: at $j = 161$ one has $17 \mid g(161) = 93\,925$, and among all $2\,003$ candidates $K$ of the nine remaining values, $2\,002$ fail the 15-modulus quadratic residue sieve `pasaQR6M` while the unique survivor ($j = 163$, $g = 95\,225$, $K = 24\,451$, $L_1^2 = 3\,687\,138\,016$) yields $N_* = 14\,826\,953 > 6\,034\,536$.

### Honest Scope Delimitation

This package unconditionally closes Block 16 ($160 \le j \le 169$) of Formula 1 in the isolated band $N_* \le 6\,034\,536$. It does not by itself close the remaining blocks of Section 8.55, global $N_3$, or the general $9/9$ problem for $\omega(E) \ge 4$.

---

## Contenido del paquete (12 archivos canónicos)

1. `Articulo_Cientifico_Teorema_983.pdf` y `Articulo_Cientifico_Teorema_983.tex`
2. `Demostracion_Completa_Teorema_983.pdf` y `Demostracion_Completa_Teorema_983.tex`
3. `Teorema983F116.lean` y `Teorema983F116Verificado.lean`
4. `README.md`, `VERIFICACION_FINAL_LEAN.txt`, `verificacion_lean_registro.txt`
5. `lakefile.lean`, `lake-manifest.json`, `lean-toolchain`
