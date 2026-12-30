# Wavetime II: Three-Dimensional ADM Dynamics, Multipole Weave Mitosis, Twisted-Torus Topology, Shared-Strand Nonlocality, and Cofinite-Tail Recovery

[![Preprint DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25810956.svg)](https://doi.org/10.5281/zenodo.25810956)
[![Software DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25810761.svg)](https://doi.org/10.5281/zenodo.25810761)

Companion archive for **Enrique Nelson** (2026), containing the 122-page single-column preprint PDF, canonical manuscript source, reproducible vector figures, self-contained arXiv LaTeX source, standalone Lean 4 (`v4.36.0`) formalization (`WavetimeP2`), and complete four-kernel verification records.

## Repository Contents

- `Draft.pdf` — 122-page single-column preprint PDF (typeset with Rxiv-Maker `rxiv_maker_style.cls`; `20` figures, `21` tables, `0` overfull boxes, `0` shrunk display equations).
- `Draft.md` — Canonical master manuscript source (1,907-character abstract; `20/20` figures and `21/21` tables cited in prose).
- `figures/` — Reproducible vector PDF and 300-DPI PNG figures (`fig01`–`fig20`, two per main section).
- `arxiv-source/` — Self-contained LaTeX package (`Draft.tex`, `rxiv_maker_style.cls`, `03_REFERENCES.bib`, `README.txt`, `RXIV-MAKER-LICENSE.txt`, and `FIGURES/fig01`–`fig20.pdf`) ready to compile in three `pdflatex -no-shell-escape` passes without network access.
- `lean/` — Standalone Lean 4 (`v4.36.0`) development with pinned Mathlib (`fc4f59e577feb1a4956671bc04ac18aaaf8cd842`):
  - `WavetimeP2.lean` — Root import module (10 lines)
  - `WavetimeP2/Part01.lean` — Static vacuum, Lichnerowicz/tick collapse, Branch G, dipole & mitosis no-go (588 lines; 21 pubT, 0 privT, 24 pubD, 0 privD, 21 `#print axioms`)
  - `WavetimeP2/Part02.lean` — 3D ADM variations, FRW & spin-2 TT action, `S^3` Seeley–DeWitt `a_0/a_1/a_2` (1,515 lines; 42 pubT, 4 privT, 19 pubD, 0 privD, 41 `#print axioms`)
  - `WavetimeP2/Part03.lean` — Relative tick transport, AB 12-neighbour shell (`4 δ_ij`), primal–dual Ollivier–Ricci curvature (805 lines; 46 pubT, 6 privT, 40 pubD, 0 privD, 26 `#print axioms`)
  - `WavetimeP2/Part04.lean` — Multipole mitosis free energy, `w_eff = -1 + δ/3`, Buchert shear backreaction (549 lines; 14 pubT, 0 privT, 17 pubD, 0 privD, 14 `#print axioms`)
  - `WavetimeP2/Part05.lean` — UV-floored Branch G, tidal Love matching, birefringence tracking, Clausius–Raychaudhuri closure (346 lines; 15 pubT, 0 privT, 15 pubD, 0 privD, 15 `#print axioms`)
  - `WavetimeP2/Part06.lean` — Pure-integer exterior algebra CAR and Pauli exclusion (316 lines; 14 pubT, 0 privT, 3 pubD, 0 privD, 14 `#print axioms`)
  - `WavetimeP2/Part07.lean` — Closed-weave neutrality, `SL_2(ℤ)` monodromy, cyclotomic twist norms, algebraic `E_5` uniqueness (592 lines; 25 pubT, 8 privT, 25 pubD, 0 privD, 25 `#print axioms`)
  - `WavetimeP2/Part08.lean` — `E_5` ↔ AB-mesh `6_3` closure, CMB `mod 6` selection, Bowen–York, Bianchi-I, discrete harmonic limit (1,221 lines; 48 pubT, 2 privT, 29 pubD, 0 privD, 22 `#print axioms`)
  - `WavetimeP2/Part09.lean` — Non-propagative shared-strand nonlocality, CHSH/Tsirelson, double-slit/eraser, angle-universal Werner threshold, Bloch purity (788 lines; 41 pubT, 3 privT, 29 pubD, 0 privD, 41 `#print axioms`)
  - `WavetimeP2/TailRecovery.lean` — Cofinite-tail recovery, Cauchy Gram positive-definiteness, arbitrary-`d` Löwdin `IsometricCode d`, explicit `d=2` witness (999 lines; 30 pubT, 16 privT, 14 pubD, 4 privD, 24 `#print axioms`)
  - `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`
- `tools/` — Reproducible figure generator (`make_figures.py`) and Rxiv-Maker manuscript/PDF build scripts (`prepare_manuscript.py`, `build_rxiv.py`, `build.sh`, `preprint-template.tex`).
- `checker/` & `Audit-Final-Checker.md` — Four-kernel verification scripts (`MainDual.lean`, `run_checkers.sh`, `verify.sh`, `inventory.py`, `statements.py`) and complete verification records (`lake-build.log`, `nanoda.log`, `conleche.log`, `conron.log`, `negative-controls.log`, `inventory.json`, `inventory.log`, `statements.json`, `statements.log`, `sources.sha256`, `export.err`, `export.sha256`, `sorry.log`).
- `LICENSE`, `CITATION.cff`, `.gitignore` — Dual licensing (CC BY 4.0 for prose/figures, MIT for Lean/scripts) and citation metadata formatted for GitHub–Zenodo archiving.

## Verification & Reproduction

### 1. Build and check the Lean 4 library (requires `leanprover/lean4:v4.36.0`)

```bash
cd lean
lake exe cache get
lake build WavetimeP2
cd ..
bash checker/verify.sh
```

The `WavetimeP2` export (`534,574,668` bytes, `959` exported project constants selected with `--prefix=WavetimeP2`, `65,218` total transitive closure declarations; `10` core modules / `11` `.lean` files, `7,719` core lines, `554` declarations: `296` public theorems/lemmas, `39` private helper lemmas, `215` public defs/structs/inductives, `4` private defs, `243` `#print axioms` checks) passed four independent kernels with zero `sorry` and axioms strictly confined to `{propext, Classical.choice, Quot.sound}`:

- **Lean 4 C++ kernel (`v4.36.0`):** `Build completed successfully (18272 jobs)`, exit `0`
- **`nanoda` (`0.4.32`, Rust):** `Checked 65218 declarations with no errors` (`30.65 s`, `726,596 KiB` max RSS, exit `0`)
- **`con-leche --verified` (Lean FRO):** `accepted 62957 declarations (--verified)` (`66,263` environment constants, `91.52 s`, `831,784 KiB` max RSS, exit `0`)
- **`con-ron --verified` (verified Rust port of `con-leche`):** `accepted 62957 declarations (--verified)` (`66,263` environment constants, `101.85 s`, `1,640,288 KiB` max RSS, exit `0`)

Negative controls (`Sorry`, `Native`, `Axiom`, and `Tampered`) are rejected or declined by all three external kernels, while the unmodified `Tamper` baseline is accepted by all three. See `checker/negative-controls.log` and `Audit-Final-Checker.md` for full details.

### 2. Run the full external multi-kernel re-check

```bash
bash checker/run_checkers.sh
```

### 3. Rebuild figures and PDF

```bash
python3 tools/make_figures.py
# PDF compilation requires rxiv-maker Python package + pdflatex (see tools/build.sh)
```

## Companion Papers

- **Hexagonal Mesh (`Nelson, 2026a`):** *Dimensionless Invariants and Convergence on a Close-Packed Hexagonal Mesh* — Preprint: [10.5281/zenodo.25659781](https://doi.org/10.5281/zenodo.25659781) · Software archive: [10.5281/zenodo.25659631](https://doi.org/10.5281/zenodo.25659631).
- **Elementary Particles (`Nelson, 2026b`):** *Derivation of the Standard Model Mass Spectrum from Strands, α, G and the Heat-Kernel Charge Cost* — Preprint: [10.5281/zenodo.25713191](https://doi.org/10.5281/zenodo.25713191) · Software archive: [10.5281/zenodo.25713013](https://doi.org/10.5281/zenodo.25713013).
- **Wavetime I (`Nelson, 2026c`):** *Wavetime: Local Tick Dynamics, General Relativity, Black Holes, Weave Coupling, and Cosmology Without a Time Dimension* — Preprint: [10.5281/zenodo.25770418](https://doi.org/10.5281/zenodo.25770418) · Software archive: [10.5281/zenodo.25770221](https://doi.org/10.5281/zenodo.25770221).

## License

- **Manuscript & figures (`Draft.pdf`, `Draft.md`, `figures/`, `arxiv-source/`):** Creative Commons Attribution 4.0 International (CC BY 4.0).
- **Lean 4 formalization and verification scripts (`lean/`, `tools/`, `checker/`):** MIT License (see `LICENSE`).

## Citation

Use GitHub's **Cite this repository** button (backed by `CITATION.cff`).
