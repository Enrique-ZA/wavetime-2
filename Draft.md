---
title: "Wavetime II: Three-Dimensional ADM Dynamics, Multipole Weave Mitosis, Twisted-Torus Topology, Shared-Strand Nonlocality, and Cofinite-Tail Recovery"
author: "Enrique Nelson"
email: "enriquenelson@proton.me"
date: "December 2026"
---

# Abstract

Wavetime II extends the machine-checked kinematic baseline of Paper 1 (Nelson, 2026c) to three-dimensional ADM dynamics, multipole weave mitosis, compact flat-torus topology, shared-strand quantum nonlocality, and cofinite-tail horizon recovery, without a fourth time dimension. The Lean 4 library `WavetimeP2` (10 core modules, 7,719 lines; 554 declarations: 296 public theorems and lemmas, 39 private helper lemmas, 215 public definitions/structures/abbreviations/inductives, and 4 private definitions; 243 `#print axioms` checks; zero `sorry`, `admit`, `native_decide`, or custom axioms; 18,272 Lake build jobs on Lean `v4.36.0`) formalizes ten results. Static vacuum geometry collapses to two harmonic fields, derives Branch G and Brill–Lindquist mitosis, and proves conformally flat dipole and mitosis no-go theorems. Tick and shift variations recover the ADM constraints, FRW and TT reductions, exact 3D Seeley–DeWitt coefficients on $S^3(r)$, Gray–Vanhecke ball-volume defects, AB hexagonal contact geometry, and Ollivier–Ricci curvature. Mitosis yields a wave-speed floor and Buchert backreaction with shear; UV-floored Branch G supports finite-cutoff tidal Love matching, anisotropic birefringence tracking, and Clausius–Raychaudhuri closure. Pure-integer exterior operators satisfy fermionic CAR; flat-torus monodromy and cyclotomic twist norms select the chiral twisted hexagonal 3-torus $E_5$, with CMB selection, Bowen–York data, Kasner shear, and harmonic bridge. Shared-strand updates separate propagative from non-propagative dynamics, reproducing no-signaling, CHSH/Tsirelson violation, Werner swapping and angle-universal thresholds, double-slit duality, and the delayed-choice eraser, while shifted Vandermonde, Cauchy–Gram, and Löwdin orthonormalization yield general-$d$ isometric $\ell^2(\mathbb{N})$ radiation codes robust to arbitrary finite erasures. Four kernels verify the export.

**Keywords:** Wavetime; three-dimensional ADM dynamics; Lichnerowicz–tick reduction; multipole weave mitosis; heat-kernel coefficients; Ollivier–Ricci curvature; Buchert backreaction; tidal Love numbers; cosmic birefringence; pure-integer CAR algebra; twisted hexagonal 3-torus $E_5$; shared-strand nonlocality; Bell–CHSH inequality; delayed-choice eraser; cofinite-tail recovery; Lean 4 formal verification.

---

# Introduction

## From kinematic baseline to three-dimensional weave dynamics

Paper 1 (Nelson, 2026c) established a machine-checked kinematic and phenomenological baseline for **Wavetime**: a framework in which time is not a fourth coordinate dimension of a Lorentzian block manifold, but a local discrete update count (*tick*) $n \in \mathbb{N}$ on a three-dimensional *weave* of neighbouring patches carrying oscillating strands. Starting from four minimal weave assumptions, Paper 1 proved discrete light cones, exact 3D continuum convergence to flat and variable-tick wave operators, weak-field and strong-field General Relativity benchmarks, black-hole thermodynamics, maximal deadbeat coupling, and cosmological expansion identities—while simultaneously using explicit no-go theorems to prove where purely scalar local ticks fail (zero $u^3$ perihelion precession, $7/6$ quadrupole excess, vanishing shear viscosity, and conformal ambiguity).

Yet Paper 1 deliberately left open a coherent suite of dynamical, topological, and quantum-nonlocal questions (§9.2 of Nelson, 2026c):

1. **Eliminating conformal ambiguity and deriving Branch G:** Because causal reachability alone fixes geometry only up to a local conformal rescaling (Malament, 1977), Paper 1 adopted the isotropic self-feedback cost $m_{\mathrm{iso}}(u) = 2u/(1-u)$ without deriving it from three-dimensional vacuum field equations, nor did it prove formally why dipole and quadrupole excitations force the weave out of static conformal flatness.
2. **Three-dimensional ADM kinetics, spectral geometry, and synthetic curvature:** Paper 1 did not derive the ADM Hamiltonian and momentum constraints from local tick and shift variations, verify the exact three-dimensional heat-kernel Seeley–DeWitt coefficients $a_0, a_1, a_2$ on curved spatial slices, or link optical tick transport to discrete optimal-transport (Ollivier–Ricci) curvature and the exact 12-neighbour hexagonal mesh geometry of Nelson (2026a).
3. **Multipole mitosis, anisotropic shear backreaction, and UV-floored horizons:** Paper 1 modeled isotropic monopole cells without anisotropic shear in Buchert averaging, left finite-cutoff tidal Love numbers and anisotropic birefringence tracking unformalized, and did not verify a pure-integer fermionic algebra directly on a finite weave.
4. **Global shape of the three-dimensional weavespace:** Paper 1 treated the spatial weave abstractly without testing which compact orientable three-manifolds satisfy flatness, hexagonal AB-mesh closure, chirality, and a unique torsion-free global winding cycle—or connecting that topology to concrete initial-data families (Bowen–York spin, Bianchi-I shear) and the discrete-to-continuum harmonic limit.
5. **Entanglement and arbitrary finite radiation erasures:** Paper 1's local light cone correctly bounds propagative wave signals, but leaves unaddressed how entangled knots sharing topological strands exhibit Bell violations and double-slit/eraser complementarity without violating local no-signaling—and its canonical delta code for AMPS interior recovery concentrates logical information on the first $d$ modes, failing completely if those finitely many modes are erased.

This manuscript (**Wavetime II**, formalized as the Lean 4 library `WavetimeP2`) resolves all ten mathematical parts of this sequel systematically. Throughout, time never enters as a fourth spacetime coordinate: all differential geometry, heat-kernel asymptotics, monodromy, shear evolution, and quantum correlations live on a three-dimensional weave equipped with local discrete ticks.

## Propagative ticks versus non-propagative shared-strand updates

A central conceptual clarification introduced in Paper 2 (Section 9, `WavetimeP2/Part09.lean`) sharpens the operational meaning of Paper 1's discrete light cone by separating two fundamentally distinct classes of updates on the three-dimensional weave:

1. **Propagative updates** (waves, moving knots, and classical messages) traverse intermediate weave patches step by step and are strictly bounded by at most one neighbour step per tick ($v \le c_{\mathrm{eff}} \le c$), obeying Paper 1's local light-cone theorems (`Wavetime.light_cone`, `Wavetime.waveStep_light_cone`).
2. **Non-propagative shared-strand updates** occur when two spatially separated knots (for example, two entangled electrons across weavespace) share a topological strand or strands of the weave. Because no wave traverses the intervening patches and no time coordinate separates the strand's endpoints, updating one endpoint enforces a zero-tick, purely spatial consistency update across the shared strand—genuine action at a distance with *zero propagation* and exact invariance of all local single-site marginals ($1/2$).

Treating a non-propagative shared-strand update as "superluminal" is a category error, because speed is defined only for propagative traversal of intermediate patches. This distinction reconciles the apparent tension between local weave causality and quantum nonlocality: it reproduces singlet non-separability, CHSH violation up to the universal Tsirelson bound $2\sqrt{2}$, Englert–Greenberger–Yasin duality $V^2 + D^2 = 1$, and delayed-choice quantum-eraser fringe recovery with zero retrocausality, zero conscious-observer postulate, and zero violation of local no-signaling.

## Architecture and roadmap of the manuscript

Table 1 summarizes the ten self-contained sections of this paper and their exact correspondence to the ten Lean 4 modules of `WavetimeP2`. To preserve every internal cross-reference verbatim, Sections 1–10 mirror `Part01.lean`–`Part09.lean` and `TailRecovery.lean` one-to-one.

| Section | Lean 4 Module | Core Mathematical & Physical Content | Flagship Verified Declarations |
| :---: | :--- | :--- | :--- |
| **1** | `Part01.lean` | Conformally flat 3D weave metric, Lichnerowicz–tick linearization, exact Schwarzschild Branch G, Brill–Lindquist mitosis, dipole/mitosis no-go theorems | `conformal3D_ricciScalar_eq`, `static_vacuum_residual_master_identity`, `schwarzschild_from_two_harmonic_fields`, `conformallyFlat_dipole_noGo`, `conformallyFlat_mitosis_noGo` |
| **2** | `Part02.lean` | ADM multipole kinetics, variational Hamiltonian/momentum constraints, FRW and spin-2 TT reductions, exact 3D heat-kernel coefficients on $S^3(r)$ | `adm_hamiltonian_from_tick_variation`, `adm_momentum_from_shift_variation`, `tt_wave_action_from_adm_linearization`, `heatKernel3D_S3_seeley_dewitt_a0_a1`, `heatKernel3D_S3_seeley_dewitt_a2` |
| **3** | `Part03.lean` | Relative-tick optical transport, Gray–Vanhecke ball-volume defects, 10-mode cell geometry with AB 12-neighbour shell ($4\delta_{ij}$), primal–dual Ollivier–Ricci curvature | `hexStarContact_second_moment`, `weaveCell_multipole_10modes`, `finite_coupling_cost_ge_dual`, `ollivierRicci_signed_examples`, `tickWeighted_K3_curvature_strict_decreasing` |
| **4** | `Part04.lean` | Variational monopole/multipole mitosis, wave-speed floor, $w_{\mathrm{eff}} = -1 + \delta/3$ containment drift, Buchert backreaction with shear | `mitosis_lightSpeed_floor`, `imperfect_containment_w_eff`, `axial_mitosis_reduces_quadrupole_variance`, `buchert_backreaction_with_shear`, `buchert_shear_pos_iff` |
| **5** | `Part05.lean` | UV-floored Branch G horizon lapse, static tidal Love matching, anisotropic birefringence tracking, Clausius–Raychaudhuri horizon closure | `branchG_uvFloored_pos_everywhere`, `branchG_uvFloored_horizon_floor`, `tidal_matching_2x2`, `tidal_love_number_zero_vs_uv`, `birefringence_anisotropic_multipole_tracking`, `jacobson_clausius_raychaudhuri_einstein` |
| **6** | `Part06.lean` | Pure-integer ($\mathbb{Z}$) exterior algebra, creation/annihilation operators, fermionic CAR and Pauli exclusion without continuum fields | `L_anticomm`, `D_anticomm`, `CAR_identity`, `pauli_exclusion`, `integer_CAR_exterior_algebra` |
| **7** | `Part07.lean` | Closed-weave Laplacian/winding neutrality, `pos(P,Q)` filtration neutrality, flat-torus $\mathrm{SL}_2(\mathbb{Z})$ monodromy, cyclotomic twist norms, $E_5$ shape filter | `closedFlatMatterMustExpand`, `pos_charge_neutral_closed`, `monodromy_determinants`, `cyclotomic_twist_norms`, `flatTorus_unique_E5_algebraic`, `weaveShape_unique_torsionFree` |
| **8** | `Part08.lean` | AB hexagonal $6_3$ screw closure, $E_5$/$E_4$ CMB selection rules, Bowen–York $\ell=1$ data, Bianchi-I Kasner shear, dipole routing, harmonic bridge | `abMesh_63_screw_closure`, `E5_mode_selection_mod6`, `E4_mode_selection_mod3`, `bowenYorkK_divergence_free`, `bianchiI_shear_evolution_from_euler_lagrange`, `discrete_harmonic_bridge_tendsto` |
| **9** | `Part09.lean` | Zero-tick shared-strand nonlocality, singlet non-separability, exact no-signaling, CHSH/Tsirelson bounds, Werner swapping, reduced Bloch purity, double-slit duality, delayed-choice eraser | `sharedStrand_incompat_with_zeroTick_local`, `strand_no_signaling_A`, `chsh_strand_tsirelson_bound`, `werner_violates_bell_iff`, `werner_chsh_violable_iff`, `reducedBloch_purity_identity`, `wavetime_doubleSlit_eraser_summary` |
| **10** | `TailRecovery.lean` | Cofinite-tail interior recovery in $\ell^2(\mathbb{N})$, canonical-code fragility no-go, shifted Vandermonde decoder, general-$d$ Löwdin and $d=2$ orthonormal witnesses | `canonicalCode_erased_by_finite_set`, `shiftedVandermonde_det_ne_zero`, `expTail_cofinite_recovery`, `mixedCode_cofinite_recovery`, `tailIsometricCode_cofinite_recovery`, `tailIsometricCode2_cofinite_recovery` |

*Table 1: Structural roadmap linking Sections 1–10 of this manuscript directly to the ten core Lean 4 modules of `WavetimeP2` (plus the 10-line root import module `WavetimeP2.lean`).*

## Epistemic discipline, companion papers, and units convention

Following Paper 1 (§1.2 of Nelson, 2026c), every statement in this paper belongs to one of four strictly separated epistemic categories:

1. **Adopted definitions, ansätze, and structures** (such as the conformally flat jet ansatz $\gamma_{ij} = \psi^4\delta_{ij}$, the UV floor parameter $\varepsilon > 0$, the discrete candidate-topology filter predicates, or the `IsometricCode` structure);
2. **External physical inputs and companion benchmarks**, specifically:
   - the dimensionless three-dimensional close-packed hexagonal AB-mesh geometry and invariants of Nelson (2026a; doi:10.5281/zenodo.25659781, software doi:10.5281/zenodo.25659631), including the exact 12-neighbour shell used in Sections 3, 7, and 8;
   - the elementary-particle strand mass formula $m(N_s) = m_0 |N_s + \delta_{\mathrm{slip}}(N_s)|$ of Nelson (2026b; doi:10.5281/zenodo.25713191, software doi:10.5281/zenodo.25713013), taken strictly as an external mass-bookkeeping input where physical masses are referenced; and
   - the discrete weave, local tick, Branch L/G, horizon, and cosmological baseline of Paper 1 (Nelson, 2026c; doi:10.5281/zenodo.25770418, software doi:10.5281/zenodo.25770221);
3. **Unconditional derived theorems**, proved inside Lean 4 over `WavetimeP2` without `sorry`, `admit`, `native_decide`, or custom axioms; and
4. **Proved no-go and negative theorems**, which establish sharp mathematical obstructions (such as conformally flat dipole/mitosis failure, incompatibility of shared-strand updates with zero-tick local factorization, and fragility of finite-support radiation codes).

*Units convention:* Because `WavetimeP2` spans differential geometry, discrete optimal transport, pure-integer algebra, topology, and complex $\ell^2(\mathbb{N})$ linear algebra, each section explicitly states its local convention in its opening subsection: geometric units ($G = c = 1$) in Section 1 and Section 5 §§5.2–5.3 (with explicit $G, \hbar$ restored in Clausius–Raychaudhuri closure); $c = 1$ with explicit $G, \Lambda, \rho, p$ in Section 2; dimensionless lattice/graph units with edge scale $h > 0$ in Section 3; explicit $G, c, \rho, \kappa$ in Section 4; and purely algebraic/dimensionless units in Sections 6–10 (with spatial index conventions restated in Section 8.1.1 and discrete radiation-mode indexing restated in Section 10.1.1).

---

# 1. Conformally Flat 3D Weave Geometry, the Static Vacuum Identity, Multipole Mitosis, and No-Go Theorems

## 1.1 Motivation, Context, and Overview of Results

Paper 1 (Nelson, 2026c, §§3.5 and 9.2) established a machine-checked kinematic and phenomenological baseline for physics without a fourth coordinate time dimension, yet left an explicit dynamical gap: causal reachability alone (`Wavetime.Reach`, `Wavetime.light_cone`) fixes the geometry of a space only up to an arbitrary local conformal rescaling (the Riemannian analogue of Malament's conformal ambiguity of light cones; Malament, 1977). In weak-field phenomenology, modifying the local scalar tick rate $\tau(m) = (1+m)^{-1}$ without spatial stretch ($\gamma = 0$) fails Mercury's perihelion precession identically (`Wavetime.u3Coeff_zero`) and misses solar light deflection by a factor of two (`Wavetime.light_deflection_rad_one_x`). Conversely, in isotropic Schwarzschild coordinates, Paper 1 proved algebraically that the rational self-feedback mass cost `Wavetime.massCostIsotropic`, $m_{\mathrm{iso}}(u) = 2u/(1-u)$ (solving $m = 2u + u\,m$), reproduces General Relativity's clock factor $\tau = \sqrt{1-2x} = (1-u)/(1+u)$ identically (`Wavetime.tick_massCostIsotropic_eq_geodesic`), but it adopted that relation without deriving either the spatial conformal factor $\psi$ or the local tick lapse $\tau$ from three-dimensional vacuum field equations.

In the Arnowitt–Deser–Misner (ADM) $3+1$ formulation of General Relativity (Arnowitt, Deser, and Misner, 1962), a *static* vacuum configuration ($\partial_t \gamma_{ij} = 0$, shift $\beta^i = 0$, extrinsic curvature $K_{ij} = 0$, energy density $\rho = 0$, cosmological term $\Lambda = 0$) decouples completely into purely three-dimensional geometric equations on the spatial slice $(\mathcal{M}^3, \gamma_{ij})$ coupled to the lapse function—identified in Wavetime with the local tick rate $\tau$:
$$
R^{(3)}_{ij} - \frac{1}{\tau}\nabla^{(3)}_i\nabla^{(3)}_j \tau = 0,
\qquad
R^{(3)}_\gamma = 0,
\qquad
\Delta_\gamma \tau = 0.
$$
No fourth spacetime coordinate enters anywhere in this system: the nine symmetric equations $\mathcal{S}_{ij} := \tau R^{(3)}_{ij} - \nabla^{(3)}_i\nabla^{(3)}_j \tau = 0$ govern the coupling between intrinsic 3D weave curvature $R^{(3)}_{ij}$ and the second covariant variation of the local tick rate $\tau$, while the scalar trace of $\mathcal{S}_{ij} = 0$ reduces to $\Delta_\gamma \tau = \tau R^{(3)}_\gamma = 0$ whenever the Hamiltonian constraint $R^{(3)}_\gamma = 0$ holds.

The static vacuum sector developed here lives on a conformally flat 3D weave $\gamma_{ij} = \psi^4\delta_{ij}$ and is formulated directly in Cartesian coordinates to avoid spherical coordinate singularities; its formal counterpart is `WavetimeP2/Part01.lean` (24 definitions and 21 verified theorems — 45 public declarations in total — zero `sorry`, strictly standard axioms). Four principal results emerge:

1. **Exact linearization of the two scalar equations (Lichnerowicz–tick reduction).** Through the uniquely three-dimensional conformal exponent $4 = 4/(d-2)$ at $d = 3$, the nonlinear gradient-squared terms cancel identically in the Ricci scalar, giving $R^{(3)}_\gamma = -8\psi^{-5}\Delta\psi$ (`WavetimeP2.conformal3D_ricciScalar_eq`). Together with the curved-Laplacian identity $\Delta_\gamma\tau = \psi^{-5}\bigl(\Delta(\psi\tau) - \tau\Delta\psi\bigr)$ (`WavetimeP2.conformal3D_laplacian_tick_eq`), the two nonlinear scalar constraints collapse to a pair of *linear* 3D Euclidean Laplace equations: $\Delta\psi = 0$ and $\Delta(\psi\tau) = 0$.
2. **The master static-vacuum residual identity.** Setting $\psi = 1 + u$ and $\tau = (1 - u)/(1 + u)$ for any harmonic potential jet ($\Delta u = 0$, $u_{ij} = u_{ji}$), the entire static vacuum tensor reduces to a single quadratic expression (`WavetimeP2.static_vacuum_residual_master_identity`):
   $$
   \mathcal{S}_{ij} = \frac{2}{(1+u)^2}\left(u\,u_{ij} - 3u_i u_j + |\nabla u|^2\delta_{ij}\right),
   $$
   which is automatically traceless ($\sum_{i=0}^2 \mathcal{S}_{ii} = 0$) yet imposes five sharp traceless rigidity constraints on the harmonic potential.
3. **Exact nonlinear Schwarzschild and derivation of Paper 1's Branch G.** For the $\ell = 0$ monopole $u_{\mathrm{Schw}}(r) = M/(2r)$, all nine components of $\mathcal{S}_{ij}$ vanish identically (`WavetimeP2.schwarzschild_from_two_harmonic_fields`), and the resulting tick rate $\tau(u) = (1-u)/(1+u) = (1 + 2u/(1-u))^{-1}$ (`WavetimeP2.tickFromU_eq_massCost_form`) derives Paper 1's isotropic self-feedback calibration (`Wavetime.massCostIsotropic`) directly from two linear 3D harmonic fields.
4. **Brill–Lindquist monopole mitosis and conformally flat no-go theorems.** Because $\Delta$ is linear, superposing two equal half-monopoles at $(0, 0, \pm d/2)$ (symmetric *monopole mitosis*) conserves total monopole strength ($\ell = 0$), cancels the dipole identically ($\ell = 1$), and turns on an exact quadrupole ($\ell = 2$) with opposite signs along the axis ($+Md^2/4$) and equator ($-Md^2/8$) (`WavetimeP2.mitosis_twoMonopole_dipole_vanishes_quadrupole_nonzero`, `WavetimeP2.mitosis_equator_quadrupole`). Crucially, both a harmonic $\ell = 1$ dipole (`WavetimeP2.conformallyFlat_dipole_noGo`: $\mathcal{S}_{22} = -4p^2 \neq 0$) and symmetric $\ell = 0 \to \ell = 2$ mitosis (`WavetimeP2.conformallyFlat_mitosis_noGo`: $\mathcal{S}_{22} > 0$, $\mathcal{S}_{00} < 0$) violate the static vacuum tensor equation on *every* conformally flat 3-weave—proving rigorously that higher multipoles force the 3D weave out of static conformal flatness, necessitating the shift swirl $\beta^i$, extrinsic curvature $K_{ij}$, and spin-2 transverse-traceless (TT) shear developed in subsequent sections.

### 1.1.1 Units, Notation, and Elementary Asymptotic Lemma

Throughout this section we adopt geometric units ($G = c = 1$), matching `WavetimeGR/Part08.lean` (Paper 1, §3.5), so mass and length share the same dimension and the local tick rate $\tau$ is dimensionless. The formal counterpart to this section is `Part01.lean` (namespace `WavetimeP2`), whose declarations are stated here in standard mathematical notation. We write the coordinate index set as $I = \{0, 1, 2\}$, so that a sum over `Fin 3` is written $\sum_{k=0}^2$. Unless stated otherwise, repeated free indices are not summed unless an explicit summation sign is present. The Euclidean squared norm of a vector or gradient is written $|\nabla u|^2 := \sum_{k=0}^2 u_k^2$. The Kronecker symbol is
$$
\delta_{ij}=\begin{cases}1,&i=j,\\0,&i\neq j,\end{cases}
$$
and a scalar $\psi\in\mathbb R$ is assumed nonzero whenever inverses of $\psi$ occur.

**Formalization convention (jet-level algebra).** All differential-geometric operators in `Part01.lean` operate directly on explicit algebraic 1-jets and 2-jets $(\psi, \psi_i, \psi_{ij})$ and $(\tau, \tau_i, \tau_{ij})$ at an arbitrary point $x \in \mathbb{R}^3$, assuming Hessian symmetry $\psi_{ij} = \psi_{ji}$ (the Schwarz integrability condition for $C^2$ fields). This separates exact tensor algebra from coordinate-chart smoothness assumptions. The direct continuum-limit verification connecting discrete lattice finite differences of the monopole potential to the Hessian $\psi_{ij}$ is established in Part 08 (`WavetimeP2.discrete_harmonic_bridge_tendsto`).

**Declaration `tendsto_one_div_sq_atTop`.**
$$
\lim_{z\to+\infty}\frac{1}{z^2}=0.
$$
*Proof and comment.* This is the basic real-variable limit used below when extracting the far-field multipole behaviour. Since $z \mapsto z^2$ tends to $+\infty$ as $z \to +\infty$ and $w \mapsto w^{-1}$ tends to $0$ as $w \to +\infty$, composition yields $(z^2)^{-1} \to 0$, i.e., $1/z^2 \to 0$. $\square$

---

## 1.2 Conformally Flat 3D Weave Metric and Levi-Civita Connection

On a $d$-dimensional Riemannian manifold ($d \ge 3$), the unique conformal rescaling exponent that eliminates all quadratic first-derivative terms $|\nabla\psi|^2$ from the scalar curvature is the critical Yamabe exponent $p = \frac{4}{d-2}$, under which $R^{(d)}(\psi^{4/(d-2)}\delta) = -\frac{4(d-1)}{d-2}\,\psi^{-(d+2)/(d-2)}\,\Delta\psi$ (Lichnerowicz, 1944; Yamabe, 1960). In $d = 3$ spatial dimensions—the dimension of the close-packed hexagonal AB weave (Nelson, 2026a, Table 2)—this fixes uniquely $p = 4$, coefficient $4(d-1)/(d-2) = 8$, and prefactor exponent $-(d+2)/(d-2) = -5$.

**Declaration `delta3`.**
$$
\delta_{ij}:=\begin{cases}1,&i=j,\\0,&i\neq j.\end{cases}
$$

**Declaration `conformalMetric3D`.**
For $\psi\in\mathbb R$ and $i,j\in I$,
$$
\gamma_{ij}:=\psi^4\,\delta_{ij}.
$$
Thus $\gamma=\psi^4\,(dx_0^2+dx_1^2+dx_2^2)$ is the conformally flat metric with conformal factor $\psi^4$. In an asymptotically flat exterior region we take $\psi > 0$ with $\psi(x) \to 1$ as $|x| \to \infty$, so that $\gamma_{ij}$ is positive-definite everywhere and carries volume element $\sqrt{\gamma} = \psi^6$. Notice that unlike four-dimensional Lorentzian spacetime, the spatial weave metric is strictly elliptic (positive-definite) everywhere; no Wick rotation is required.

**Declaration `conformalMetricInv3D`.**
$$
\gamma^{ij}:=\psi^{-4}\,\delta_{ij}=(\psi^4)^{-1}\delta_{ij}.
$$
*Comment.* When $\psi\neq0$, this is the inverse matrix of $\gamma_{ij}$, since
$$
\sum_{k=0}^2 \gamma^{ik}\gamma_{kj}
= \sum_{k=0}^2 (\psi^{-4}\delta_{ik})(\psi^4\delta_{kj})
= \psi^{-4}\psi^4\sum_{k=0}^2\delta_{ik}\delta_{kj}
= \delta^i_j.
$$

**Declaration `conformalChristoffel3D_fromMetric`.**
Writing $\psi_i:=\partial_i\psi$, this is the raw Christoffel formula obtained directly from the metric:
$$
\Gamma^k{}_{ij}{}^{\mathrm{metric}}
=\frac12\sum_{\ell=0}^2\gamma^{k\ell}
\left(
4\psi^3\psi_i\delta_{j\ell}
+4\psi^3\psi_j\delta_{i\ell}
-4\psi^3\psi_\ell\delta_{ij}
\right).
$$
*Comment.* This is the standard torsion-free, metric-compatible Levi-Civita connection
$$
\Gamma^k{}_{ij}=\frac12\gamma^{k\ell}
\left(\partial_i\gamma_{j\ell}+\partial_j\gamma_{i\ell}
-\partial_\ell\gamma_{ij}\right)
$$
specialized to $\gamma_{ij}=\psi^4\delta_{ij}$, using $\partial_i\gamma_{j\ell} = \partial_i(\psi^4)\delta_{j\ell} = 4\psi^3\psi_i\delta_{j\ell}$.

**Declaration `conformalChristoffel3D`.**
$$
\Gamma^k{}_{ij}
:=\frac{2}{\psi}
\left(
\delta^k_i\,\psi_j+\delta^k_j\,\psi_i-\delta_{ij}\,\psi_k
\right).
$$
For brevity set
$$
A^k{}_{ij}:=\delta^k_i\psi_j+\delta^k_j\psi_i-\delta_{ij}\psi_k,
\qquad
\Gamma^k{}_{ij}=\frac{2}{\psi}A^k{}_{ij}.
$$
Observe that $A^k{}_{ij}$ is manifestly symmetric in its lower indices ($A^k{}_{ij} = A^k{}_{ji}$), reflecting the torsion-free character of the connection.

**Theorem `conformalChristoffel3D_eq_formula`.**
For $\psi\neq0$,
$$
\Gamma^k{}_{ij}{}^{\mathrm{metric}}
=
\frac{2}{\psi}
\left(
\delta^k_i\psi_j+\delta^k_j\psi_i-\delta_{ij}\psi_k
\right).
$$
*Proof and comment.* Substituting $\gamma^{k\ell}=\psi^{-4}\delta^{k\ell}$ into the raw metric-derivative formula and factoring out $\frac{1}{2}\cdot 4\psi^3 = 2\psi^3$ yields
$$
\Gamma^k{}_{ij}{}^{\mathrm{metric}}
= \frac{1}{2}\sum_{\ell=0}^2 \psi^{-4}\delta^{k\ell}\cdot 4\psi^3
  \bigl(\delta_{j\ell}\psi_i + \delta_{i\ell}\psi_j - \delta_{ij}\psi_\ell\bigr)
= \frac{2\psi^3}{\psi^4}
  \bigl(\delta_{jk}\psi_i + \delta_{ik}\psi_j - \delta_{ij}\psi_k\bigr)
= \frac{2}{\psi}A^k{}_{ij},
$$
since $\delta_{ik} = \delta^k_i$, $\delta_{jk} = \delta^k_j$, and $\psi^3/\psi^4 = \psi^{-1}$ for $\psi \neq 0$. The Lean proof verifies all $3^3 = 27$ component identities over the finite index type $I = \{0, 1, 2\}$ by direct expansion and field simplification. $\square$

---

## 1.3 Intrinsic 3D Ricci Curvature and Exact Lichnerowicz Cancellation

The Weyl tensor vanishes identically in three dimensions, so the full Riemann curvature tensor of a 3D spatial weave is completely determined algebraically by its symmetric Ricci tensor $R_{ij}$ and scalar curvature $R^{(3)}_\gamma$. We compute $R_{ij}$ directly from the coordinate definition in terms of the Christoffel symbols $\Gamma^k{}_{ij} = (2/\psi)A^k{}_{ij}$ and their derivatives.

**Declaration `conformalRicci3D`.**
In terms of $\psi_i=\partial_i\psi$, $\psi_{ij}=\partial_i\partial_j\psi$, and
$$
A^k{}_{ij}:=\delta^k_i\psi_j+\delta^k_j\psi_i-\delta_{ij}\psi_k,
$$
the Ricci tensor components are
$$
\begin{aligned}
R_{ij}
={}&\sum_{k=0}^2\left[
-\frac{2}{\psi^2}\psi_k A^k{}_{ij}
+\frac{2}{\psi}\left(
\delta^k_i\psi_{kj}+\delta^k_j\psi_{ki}-\delta_{ij}\psi_{kk}
\right)
\right] \\
&-\sum_{k=0}^2\left[
-\frac{2}{\psi^2}\psi_j A^k{}_{ik}
+\frac{2}{\psi}\left(
\delta^k_i\psi_{kj}+\delta^k_k\psi_{ij}-\delta_{ik}\psi_{kj}
\right)
\right] \\
&+\sum_{k,\ell=0}^2
\left(\frac{2}{\psi}A^k{}_{k\ell}\right)
\left(\frac{2}{\psi}A^\ell{}_{ij}\right) \\
&-\sum_{k,\ell=0}^2
\left(\frac{2}{\psi}A^k{}_{j\ell}\right)
\left(\frac{2}{\psi}A^\ell{}_{ik}\right).
\end{aligned}
$$
*Comment.* This is the exact coordinate expression (using the Einstein summation convention over the repeated index $\ell$ in the quadratic terms)
$$
R_{ij}
=\sum_{k=0}^2\left(
\partial_k\Gamma^k{}_{ij}-\partial_j\Gamma^k{}_{ik}
+\Gamma^k{}_{k\ell}\Gamma^\ell{}_{ij}
-\Gamma^k{}_{j\ell}\Gamma^\ell{}_{ik}
\right)
$$
(equivalently, writing out the $\ell$-sum explicitly: $\sum_{k=0}^2(\partial_k\Gamma^k{}_{ij} - \partial_j\Gamma^k{}_{ik}) + \sum_{k,\ell=0}^2(\Gamma^k{}_{k\ell}\Gamma^\ell{}_{ij} - \Gamma^k{}_{j\ell}\Gamma^\ell{}_{ik})$) with the Christoffel components above. The four sums correspond directly to applying the product and chain rules to $\Gamma^k{}_{ij} = (2/\psi)A^k{}_{ij}$, using $\partial_k(2\psi^{-1}) = -2\psi^{-2}\psi_k$ and $\partial_k A^k{}_{ij} = \delta^k_i\psi_{kj} + \delta^k_j\psi_{ki} - \delta_{ij}\psi_{kk}$ (and analogously for $\partial_j\Gamma^k{}_{ik}$).

**Theorem `conformalRicci3D_eq`.**
Assume $\psi\neq0$ and $\psi_{ij}=\psi_{ji}$ for all $i,j$. Then
$$
R_{ij}
=
-\frac{2}{\psi}\psi_{ij}
+\frac{6}{\psi^2}\psi_i\psi_j
-\left(
\frac{2}{\psi}\sum_{k=0}^2\psi_{kk}
+\frac{2}{\psi^2}\sum_{k=0}^2\psi_k^2
\right)\delta_{ij}.
$$
*Proof and comment.* This is the standard Ricci tensor of a conformally flat 3-metric $\gamma_{ij} = \psi^4\delta_{ij}$ (cf. Wald, 1984, App. D). Evaluating the four sums separately using the trace identity $\sum_{k=0}^2 \delta^k_k = 3$ and the contraction
$$
\sum_{k=0}^2 A^k{}_{ik}
= \sum_{k=0}^2\bigl(\delta^k_i\psi_k + \delta^k_k\psi_i - \delta_{ik}\psi_k\bigr)
= \psi_i + 3\psi_i - \psi_i = 3\psi_i
$$
(matching $\sum_k \Gamma^k{}_{ik} = \partial_i\ln\sqrt{\gamma} = \partial_i\ln(\psi^6) = 6\psi^{-1}\psi_i$), we obtain:
1. *First sum ($\partial_k\Gamma^k{}_{ij}$):* Since $\sum_k \psi_k A^k{}_{ij} = 2\psi_i\psi_j - |\nabla\psi|^2\delta_{ij}$ and $\psi_{ij} = \psi_{ji}$,
   $$
   \sum_{k=0}^2 \partial_k\Gamma^k{}_{ij}
   = \frac{4}{\psi}\psi_{ij}
     - \frac{4}{\psi^2}\psi_i\psi_j
     - \frac{2}{\psi}\Delta\psi\,\delta_{ij}
     + \frac{2}{\psi^2}|\nabla\psi|^2\delta_{ij}.
   $$
2. *Second sum ($-\partial_j\Gamma^k{}_{ik}$):* Differentiating $-(6/\psi)\psi_i$ with respect to $x_j$ gives
   $$
   -\sum_{k=0}^2 \partial_j\Gamma^k{}_{ik}
   = -\frac{6}{\psi}\psi_{ij}
     + \frac{6}{\psi^2}\psi_i\psi_j.
   $$
   (In the explicit expanded definition, $\delta^k_i\psi_{kj} - \delta_{ik}\psi_{kj} = 0$ identically, leaving only $\delta^k_k\psi_{ij} = 3\psi_{ij}$.)
3. *Third sum ($\Gamma^k{}_{k\ell}\Gamma^\ell{}_{ij}$):* Using $\sum_k A^k{}_{k\ell} = 3\psi_\ell$,
   $$
   \sum_{k,\ell=0}^2 \Gamma^k{}_{k\ell}\Gamma^\ell{}_{ij}
   = \frac{12}{\psi^2}\sum_{\ell=0}^2 \psi_\ell A^\ell{}_{ij}
   = \frac{24}{\psi^2}\psi_i\psi_j
     - \frac{12}{\psi^2}|\nabla\psi|^2\delta_{ij}.
   $$
4. *Fourth sum ($-\Gamma^k{}_{j\ell}\Gamma^\ell{}_{ik}$):* Expanding the product of the three terms of $A^k{}_{j\ell}$ against $A^\ell{}_{ik}$ gives
   $$
   \begin{aligned}
   \sum_{k,\ell=0}^2 A^k{}_{j\ell}A^\ell{}_{ik}
   &= \underbrace{\bigl(2\psi_i\psi_j - |\nabla\psi|^2\delta_{ij}\bigr)}_{\text{from }\delta^k_j\psi_\ell}
     + \underbrace{3\psi_i\psi_j}_{\text{from }\delta^k_\ell\psi_j}
     + \underbrace{\bigl(-|\nabla\psi|^2\delta_{ij} - \psi_i\psi_j + \psi_i\psi_j\bigr)}_{\text{from }-\delta_{j\ell}\psi_k} \\
   &= 5\psi_i\psi_j - 2|\nabla\psi|^2\delta_{ij},
   \end{aligned}
   $$
   so that
   $$
   -\sum_{k,\ell=0}^2 \Gamma^k{}_{j\ell}\Gamma^\ell{}_{ik}
   = -\frac{20}{\psi^2}\psi_i\psi_j
     + \frac{8}{\psi^2}|\nabla\psi|^2\delta_{ij}.
   $$

Collecting coefficients across all four sums yields $(4 - 6)/\psi = -2/\psi$ on $\psi_{ij}$, $(-4 + 6 + 24 - 20)/\psi^2 = +6/\psi^2$ on $\psi_i\psi_j$, $-2/\psi$ on $\Delta\psi\,\delta_{ij}$, and $(2 - 12 + 8)/\psi^2 = -2/\psi^2$ on $|\nabla\psi|^2\delta_{ij}$, reproducing the theorem statement identically. Note in particular that $R_{ij} = R_{ji}$ is automatically symmetric whenever $\psi_{ij} = \psi_{ji}$. The Lean proof checks all $9$ matrix components directly from `conformalRicci3D` using $\psi_{01}=\psi_{10}$, $\psi_{02}=\psi_{20}$, and $\psi_{12}=\psi_{21}$. $\square$

**Declaration `conformalRicciScalar3D`.**
$$
R^{(3)}_\gamma:=\sum_{i,j=0}^2\gamma^{ij}R_{ij}.
$$

**Theorem `conformal3D_ricciScalar_eq`.**
If $\psi\neq0$ and $\psi_{ij}=\psi_{ji}$, then
$$
R^{(3)}_\gamma
=
-8\,\psi^{-5}\sum_{k=0}^2\psi_{kk}.
$$
*Proof and comment.* Equivalently, $R^{(3)}(\psi^4\delta) = -8\psi^{-5}\Delta\psi$, where $\Delta = \sum_{k=0}^2\partial_k^2$ is the flat Euclidean Laplacian. Taking the flat trace of `conformalRicci3D_eq` and using $\sum_{i=0}^2 \delta_{ii} = 3$,
$$
\begin{aligned}
\sum_{i=0}^2 R_{ii}
&= -\frac{2}{\psi}\Delta\psi
   + \frac{6}{\psi^2}|\nabla\psi|^2
   - 3\left(\frac{2}{\psi}\Delta\psi + \frac{2}{\psi^2}|\nabla\psi|^2\right) \\
&= -\frac{8}{\psi}\Delta\psi
   + \frac{6 - 6}{\psi^2}|\nabla\psi|^2
 = -\frac{8}{\psi}\Delta\psi.
\end{aligned}
$$
Multiplying by $\gamma^{ii} = \psi^{-4}$ yields $R^{(3)}_\gamma = -8\psi^{-5}\Delta\psi$. $\square$

*Physical significance.* This exact $6 - 6 = 0$ cancellation is the 3D Lichnerowicz identity (Lichnerowicz, 1944; York, 1973). On a time-symmetric (or static) vacuum slice ($K_{ij} = 0$, $\rho = 0$, $\Lambda = 0$), the nonlinear ADM Hamiltonian constraint $R^{(3)}_\gamma = 0$ collapses—without any weak-field approximation—to the **linear 3D Euclidean Laplace equation** $\Delta\psi = 0$. In terms of the synthetic geometry of Part 03 (`WavetimeP2.ballVolume_S3_ricciScalar_defect`, `WavetimeP2.ballVolume_H3_ricciScalar_defect`), a harmonic conformal factor $\Delta\psi = 0$ is precisely the condition that the leading $O(r^2)$ ball-volume defect $-R^{(3)}_\gamma r^2 / 30$ vanishes identically, even while directional sectional curvatures remain nonzero. Moreover, when positive matter density is present on a time-symmetric slice ($R^{(3)}_\gamma = 16\pi\rho \ge 0$), the negative sign on $-8\psi^{-5}\Delta\psi$ yields $\Delta\psi = -2\pi\psi^5\rho \le 0$, so positive mass density makes $\psi$ superharmonic and causes $\psi$ to peak upward ($\psi = 1 + M/(2r) > 1$) around localized sources.

---

## 1.4 Curved-Weave Covariant Hessian and Tick Laplacian

To couple the intrinsic spatial geometry $\gamma_{ij}$ to the local tick rate $\tau$ without introducing a fourth coordinate dimension, we compute the covariant Hessian $(\nabla\nabla\tau)_{ij}$ and Laplace–Beltrami operator $\Delta_\gamma\tau$ on the conformally flat weave.

**Declaration `conformalCovHessian3D`.**
For a scalar $\tau$ with jet $(\tau_i,\tau_{ij})$,
$$
(\nabla\nabla\tau)_{ij}
:=\tau_{ij}-\sum_{k=0}^2\Gamma^k{}_{ij}\tau_k.
$$
Because $\Gamma^k{}_{ij} = \Gamma^k{}_{ji}$, the covariant Hessian is symmetric whenever $\tau_{ij} = \tau_{ji}$.

**Declaration `curvedLaplacian3D`.**
$$
\Delta_\gamma\tau
:=\sum_{i,j=0}^2\gamma^{ij}(\nabla\nabla\tau)_{ij}.
$$

**Theorem `curvedLaplacian3D_eq`.**
Assume $\psi\neq0$ and $\tau_{ij}=\tau_{ji}$. Then
$$
\Delta_\gamma\tau
=
\psi^{-4}\sum_{i=0}^2\tau_{ii}
+2\psi^{-5}\sum_{i=0}^2\tau_i\psi_i.
$$
*Proof and comment.* Contract the index tensor $A^k{}_{ij}$ over $i = j$:
$$
\sum_{i=0}^2 A^k{}_{ii}
= \sum_{i=0}^2\bigl(\delta^k_i\psi_i + \delta^k_i\psi_i - \delta_{ii}\psi_k\bigr)
= 2\psi_k - 3\psi_k = -\psi_k.
$$
Hence $\sum_{i=0}^2 \Gamma^k{}_{ii} = -\frac{2}{\psi}\psi_k$. Substituting $\gamma^{ij} = \psi^{-4}\delta_{ij}$ into `curvedLaplacian3D` gives
$$
\Delta_\gamma\tau
= \psi^{-4}\sum_{i=0}^2\left(\tau_{ii} - \sum_{k=0}^2\Gamma^k{}_{ii}\tau_k\right)
= \psi^{-4}\sum_{i=0}^2\tau_{ii} - \psi^{-4}\sum_{k=0}^2\left(-\frac{2}{\psi}\psi_k\right)\tau_k
= \psi^{-4}\sum_{i=0}^2\tau_{ii} + 2\psi^{-5}\sum_{i=0}^2\tau_i\psi_i.
$$
Equivalently, since $\sqrt{\gamma} = \psi^6$ and $\sqrt{\gamma}\,\gamma^{ij} = \psi^2\delta_{ij}$, this agrees identically with the coordinate-invariant Laplace–Beltrami divergence form:
$$
\frac{1}{\sqrt{\gamma}}\sum_{i,j=0}^2\partial_i\bigl(\sqrt{\gamma}\,\gamma^{ij}\partial_j\tau\bigr)
= \psi^{-6}\sum_{i=0}^2\partial_i\bigl(\psi^2\tau_i\bigr)
= \psi^{-6}\sum_{i=0}^2\bigl(\psi^2\tau_{ii} + 2\psi\psi_i\tau_i\bigr)
= \psi^{-4}\Delta\tau + 2\psi^{-5}\nabla\tau\cdot\nabla\psi.
$$
The hypothesis $\tau_{ij} = \tau_{ji}$ is retained in the Lean signature to mirror the symmetry assumption on $C^2$ scalar fields (the cross terms cancel identically upon contracting against the diagonal inverse metric $\gamma^{ij}$). $\square$

**Theorem `conformal3D_laplacian_tick_eq`.**
Assume $\psi\neq0$ and $\tau_{ij}=\tau_{ji}$. Then
$$
\Delta_\gamma\tau
=
\psi^{-5}\left[
\sum_{i=0}^2\left(
\psi\tau_{ii}+2\tau_i\psi_i+\tau\psi_{ii}
\right)
-\tau\sum_{i=0}^2\psi_{ii}
\right].
$$
*Proof and comment.* By the Leibniz rule, the flat Euclidean Laplacian of the product $\psi\tau$ expands as
$$
\Delta(\psi\tau)
= \sum_{i=0}^2 \partial_i(\psi\tau_i + \tau\psi_i)
= \sum_{i=0}^2 \bigl(\psi\tau_{ii} + 2\tau_i\psi_i + \tau\psi_{ii}\bigr).
$$
Subtracting $\tau\Delta\psi = \tau\sum_{i=0}^2\psi_{ii}$ cancels the $\tau\psi_{ii}$ term, leaving $\psi\sum_i\tau_{ii} + 2\sum_i\tau_i\psi_i$; multiplying by $\psi^{-5}$ recovers `curvedLaplacian3D_eq` verbatim. Thus
$$
\Delta_\gamma\tau
=
\psi^{-5}\bigl(\Delta(\psi\tau)-\tau\Delta\psi\bigr).
$$
$\square$

*Two-harmonic-field reduction.* Combining `conformal3D_ricciScalar_eq` and `conformal3D_laplacian_tick_eq`, the coupled nonlinear scalar static-vacuum system
$$
R^{(3)}_\gamma = 0 \quad\text{and}\quad \Delta_\gamma\tau = 0 \qquad (\psi \neq 0)
$$
is **strictly equivalent** to the decoupled pair of *linear* 3D Euclidean Laplace equations
$$
\Delta\psi = 0, \qquad \Delta(\psi\tau) = 0.
$$
Asymptotic flatness requires $\psi(x) \to 1$ and $\tau(x) \to 1$ (hence $\psi(x)\tau(x) \to 1$) as $|x| \to \infty$. The simplest symmetric choice linking the two linear harmonic fields is to write $\psi = 1 + u$ and $\psi\tau = 1 - u$ for a single harmonic potential $u$ satisfying $\Delta u = 0$ and $u(x) \to 0$ as $|x| \to \infty$. (Physically, the opposite signs reflect the fact that mass-energy stretches space upward, $\psi > 1$, while slowing local clocks downward, $\tau < 1$, with equal and opposite $O(u)$ Newtonian couplings.)

---

## 1.5 The Master Static-Vacuum Residual Identity

Solving the two scalar equations $\Delta\psi = 0$ and $\Delta(\psi\tau) = 0$ guarantees only that the trace of $\tau R_{ij} - (\nabla\nabla\tau)_{ij}$ vanishes. To test whether a harmonic potential $u$ yields a *true* static vacuum solution of Einstein's equations, all nine components of the symmetric tensor residual $\mathcal{S}_{ij} = \tau R_{ij} - (\nabla\nabla\tau)_{ij}$ must vanish.

**Declaration `tickFromU`.**
$$
\tau(u):=\frac{1-u}{1+u}.
$$
The denominator $1+u$ is assumed nonzero whenever this expression is differentiated or used in the vacuum identity. On the physical exterior domain $0 \le u < 1$, we have $0 < \tau(u) \le 1$, with $\tau(0) = 1$ in empty flat weave and $\tau(u) \to 0^+$ as $u \to 1^-$.

**Declaration `dTickFromU`.**
$$
\frac{\partial\tau}{\partial u_i}(u;\,du)
:=-\frac{2}{(1+u)^2}\,du_i.
$$
*Check.* Writing $\tau(u) = \frac{1-u}{1+u} = -1 + \frac{2}{1+u}$, the first partial derivative is $\partial_i\tau = -\frac{2}{(1+u)^2}u_i$.

**Declaration `ddTickFromU`.**
$$
\frac{\partial^2\tau}{\partial u_i\partial u_j}(u;\,du,ddu)
:=
-\frac{2}{(1+u)^2}\,ddu_{ij}
+\frac{4}{(1+u)^3}\,du_i\,du_j.
$$
*Check.* Differentiating $\partial_i\tau = -2(1+u)^{-2}u_i$ with respect to $x_j$ yields $-2(1+u)^{-2}u_{ij} + 4(1+u)^{-3}u_i u_j$, which is symmetric whenever $u_{ij} = u_{ji}$.

**Declaration `staticVacuumResidual`.**
For a potential $u$ with jet $(u_i,u_{ij})$,
$$
\mathcal S_{ij}(u)
:=
\tau(u)\,R_{ij}\bigl(\psi=1+u,\ d\psi=du,\ dd\psi=ddu\bigr)
-(\nabla\nabla\tau)_{ij}.
$$
Thus $\mathcal S_{ij}=0$ is the static vacuum equation $\tau R_{ij}=\nabla_i\nabla_j\tau$. Note that for $\psi = 1 + u$, we have $\psi_i = u_i$ and $\psi_{ij} = u_{ij}$.

**Theorem `static_vacuum_residual_master_identity`.**
Let $\psi=1+u$, assume $1+u\neq0$, $u_{ij}=u_{ji}$, and $\sum_{k=0}^2 u_{kk}=0$. Then for every $i,j\in I$,
$$
\mathcal S_{ij}
=
\frac{2}{(1+u)^2}\left(
u\,u_{ij}
-3\,u_i u_j
+\left(\sum_{k=0}^2 u_k^2\right)\delta_{ij}
\right).
$$
*Proof.* Using $\psi = 1 + u$, $\psi_i = u_i$, $\psi_{ij} = u_{ij}$, and $\Delta u = \sum_{k=0}^2 u_{kk} = 0$, Theorem `conformalRicci3D_eq` simplifies the Ricci term to
$$
\tau(u)\,R_{ij}
= \frac{1-u}{1+u}\left(
    -\frac{2}{1+u}u_{ij}
    +\frac{6}{(1+u)^2}u_i u_j
    -\frac{2}{(1+u)^2}|\nabla u|^2\delta_{ij}
  \right)
= \frac{-2(1-u)}{(1+u)^2}u_{ij}
  +\frac{6(1-u)}{(1+u)^3}u_i u_j
  -\frac{2(1-u)}{(1+u)^3}|\nabla u|^2\delta_{ij}.
$$
For the covariant Hessian term, substituting $\Gamma^k{}_{ij} = \frac{2}{1+u}A^k{}_{ij}$ and $\tau_k = -\frac{2}{(1+u)^2}u_k$ gives
$$
-\sum_{k=0}^2 \Gamma^k{}_{ij}\tau_k
= \frac{4}{(1+u)^3}\sum_{k=0}^2 A^k{}_{ij} u_k
= \frac{4}{(1+u)^3}\bigl(2u_i u_j - |\nabla u|^2\delta_{ij}\bigr).
$$
Adding `ddTickFromU` produces
$$
(\nabla\nabla\tau)_{ij}
= -\frac{2}{(1+u)^2}u_{ij}
  +\frac{12}{(1+u)^3}u_i u_j
  -\frac{4}{(1+u)^3}|\nabla u|^2\delta_{ij}.
$$
Subtracting $(\nabla\nabla\tau)_{ij}$ from $\tau(u)R_{ij}$ yields the three exact coefficient cancellations:
$$
\begin{aligned}
\text{coeff}(u_{ij}):&\quad \frac{-2(1-u) + 2}{(1+u)^2} = \frac{2u}{(1+u)^2}, \\
\text{coeff}(u_i u_j):&\quad \frac{6(1-u) - 12}{(1+u)^3} = \frac{-6(1+u)}{(1+u)^3} = \frac{-6}{(1+u)^2}, \\
\text{coeff}(|\nabla u|^2\delta_{ij}):&\quad \frac{-2(1-u) + 4}{(1+u)^3} = \frac{2(1+u)}{(1+u)^3} = \frac{2}{(1+u)^2}.
\end{aligned}
$$
Factoring out $2/(1+u)^2$ gives the master identity. $\square$

*Automatic tracelessness and the five-component rigidity wall.* Summing the master identity over $i = j \in \{0, 1, 2\}$ gives
$$
\sum_{i=0}^2 \mathcal{S}_{ii}
= \frac{2}{(1+u)^2}\left(
    u\sum_{i=0}^2 u_{ii}
    - 3\sum_{i=0}^2 u_i^2
    + 3\sum_{k=0}^2 u_k^2
  \right)
= \frac{2u}{(1+u)^2}\,\Delta u = 0
$$
whenever $\Delta u = 0$. (Equivalently, this confirms $\Delta_\gamma\tau = \tau R^{(3)}_\gamma = 0$ directly on the trace.) Consequently, *every* harmonic potential $u$ automatically satisfies the trace of $\mathcal{S}_{ij} = 0$, while the five independent traceless symmetric components of the nonlinear PDE
$$
u\,u_{ij} - 3u_i u_j + |\nabla u|^2\delta_{ij} = 0
$$
impose a severe geometric rigidity constraint. Notice that the bracket is homogeneous of degree $2$ in $u$, so its *zero locus* is invariant under nonzero constant rescalings $u \mapsto \lambda u$ (when $\lambda \neq 0$ and $1+\lambda u \neq 0$): thus whether a harmonic potential solves the conformally flat static vacuum equations depends purely on its *shape*, not its amplitude.

---

## 1.6 Schwarzschild Monopole and Derivation of Paper 1's Branch G

We now evaluate the master identity on the unique spherically symmetric, asymptotically decaying fundamental solution of $\Delta u = 0$ in $\mathbb{R}^3 \setminus \{0\}$.

**Declaration `schwU`.**
$$
u_{\mathrm{Schw}}(r):=\frac{M}{2r}.
$$
Here $M$ is the ADM mass in geometric units ($G = c = 1$); the factor of $1/2$ matches the standard isotropic Schwarzschild radius $r_S = 2M$, located at $r = M/2$ where $u_{\mathrm{Schw}} = 1$.

**Declaration `schwDU`.**
$$
(u_{\mathrm{Schw}})_i(x)
:=-\frac{M}{2}\,\frac{x_i}{r^3}.
$$

**Declaration `schwDDU`.**
$$
(u_{\mathrm{Schw}})_{ij}(x)
:=
\frac{M}{2}\,
\frac{3x_i x_j-r^2\delta_{ij}}{r^5}.
$$
*Comment.* These are the exact value, gradient, and Hessian of the Cartesian monopole potential $u = M/(2r)$, where $r > 0$ and $r^2 = \sum_{k=0}^2 x_k^2$: indeed $\partial_i(r^{-1}) = -x_i r^{-3}$ and $\partial_j(-x_i r^{-3}) = -\delta_{ij}r^{-3} + 3x_i x_j r^{-5} = (3x_i x_j - r^2\delta_{ij})r^{-5}$.

**Theorem `schwDDU_symm`.**
$$
(u_{\mathrm{Schw}})_{ij}=(u_{\mathrm{Schw}})_{ji}
\qquad\text{for all }i,j.
$$
*Proof.* Immediate from commutativity of real multiplication ($x_i x_j = x_j x_i$) and symmetry of $\delta_{ij}$. $\square$

**Theorem `schw_laplace_zero`.**
Assume $r\neq0$ and $\sum_{k=0}^2 x_k^2=r^2$. Then
$$
\sum_{k=0}^2 (u_{\mathrm{Schw}})_{kk}=0.
$$
*Proof and comment.* Expanding the trace gives
$$
\sum_{k=0}^2(u_{\mathrm{Schw}})_{kk}
=\frac{M}{2r^5}\left(3\sum_{k=0}^2x_k^2-3r^2\right)=0.
$$
Indeed, substituting $\sum_{k=0}^2 x_k^2 = r^2$ gives $3r^2 - 3r^2 = 0$. $\square$

**Theorem `schwarzschild_from_two_harmonic_fields`.**
Assume $r\neq0$, $\sum_{k=0}^2 x_k^2=r^2$, and $1+\frac{M}{2r}\neq0$. Then for all $i,j\in I$,
$$
\mathcal S_{ij}
\left(
u_{\mathrm{Schw}},
(u_{\mathrm{Schw}})_i,
(u_{\mathrm{Schw}})_{ij}
\right)=0.
$$
Equivalently, $\tau R_{ij}=\nabla_i\nabla_j\tau$ identically for the Schwarzschild conformal factor $\psi=1+u_{\mathrm{Schw}}$.

*Proof.* By Theorems `schwDDU_symm` and `schw_laplace_zero`, the master identity `static_vacuum_residual_master_identity` applies. Computing the squared gradient norm using $\sum_{k=0}^2 x_k^2 = r^2$,
$$
\sum_{k=0}^2 (u_{\mathrm{Schw}})_k^2
= \frac{M^2}{4r^6}\sum_{k=0}^2 x_k^2
= \frac{M^2}{4r^4}.
$$
Substituting $u_{\mathrm{Schw}}$, $(u_{\mathrm{Schw}})_i$, $(u_{\mathrm{Schw}})_{ij}$, and $|\nabla u_{\mathrm{Schw}}|^2$ into the quadrupole expression
$$
u\,u_{ij}-3u_i u_j+\left(\sum_k u_k^2\right)\delta_{ij}
$$
gives
$$
\begin{aligned}
u\,u_{ij} - 3u_i u_j + |\nabla u|^2\delta_{ij}
&= \frac{M^2}{4r^6}\bigl(3x_i x_j - r^2\delta_{ij}\bigr)
   - 3\cdot\frac{M^2}{4r^6}x_i x_j
   + \frac{M^2}{4r^6}r^2\delta_{ij} \\
&= \frac{M^2}{4r^6}\Bigl((3 - 3)x_i x_j + (-1 + 1)r^2\delta_{ij}\Bigr)
 = 0
\end{aligned}
$$
for all nine index pairs $(i, j) \in I \times I$. $\square$

*Physical identification with the full Schwarzschild geometry.* On the exterior region $r > M/2$ ($0 < u < 1$), defining the areal radial coordinate $r_{\mathrm{areal}} := r(1 + M/(2r))^2 = r(1+u)^2$ yields the exact isotropic Schwarzschild 3-metric and lapse:
$$
\gamma_{ij} = \left(1 + \frac{M}{2r}\right)^4 \delta_{ij},
\qquad
\tau = \frac{1 - M/(2r)}{1 + M/(2r)} = \sqrt{1 - \frac{2M}{r_{\mathrm{areal}}}}.
$$
At $r = M/2$ ($u = 1$), $r_{\mathrm{areal}} = 2M = r_S$ and $\tau = 0$. (Part 05 proves that introducing a UV floor $\varepsilon > 0$ via $m_{\mathrm{reg}}(u,\varepsilon) = 2u/\sqrt{(1-u)^2 + \varepsilon^2}$ keeps $\tau_{\mathrm{reg}} > 0$ everywhere—with horizon floor $\varepsilon/(2+\varepsilon)$—while matching Schwarzschild to $O(\varepsilon^2)$ throughout the exterior; see `WavetimeP2.branchG_uvFloored_matches_schwarzschild_sqrt`, `WavetimeP2.branchG_uvFloored_pos_everywhere`, `WavetimeP2.branchG_uvFloored_horizon_floor`, and `WavetimeP2.branchG_uvFloored_exterior_error`.) Note also that the discrete 6-point lattice Laplacian of $u_{\mathrm{Schw}} = M/(2r)$ converges to $0$ as the lattice spacing $h \to 0$ for every $x \neq 0$ (`WavetimeP2.discrete_harmonic_bridge_tendsto`, Part 08).

**Theorem `tickFromU_eq_massCost_form`.**
If $1+u\neq0$ and $1-u\neq0$, then
$$
\frac{1-u}{1+u}
=
\left(1+\frac{2u}{1-u}\right)^{-1}.
$$
*Proof and comment.* Algebraically,
$$
1+\frac{2u}{1-u}=\frac{1+u}{1-u}.
$$
(Explicitly, $1 + \frac{2u}{1-u} = \frac{(1-u)+2u}{1-u} = \frac{1+u}{1-u}$, whose reciprocal is $(1-u)/(1+u)$.) This establishes the exact derivation of Paper 1's **Branch G** local tick law (Nelson, 2026c, §3.5): recalling $\tau(m) = (1+m)^{-1}$, setting $m_{\mathrm{iso}}(u) = 2u/(1-u)$—the exact solution to the linear self-feedback equation $m_{\mathrm{iso}} = 2u + u\,m_{\mathrm{iso}}$ (`Wavetime.massCostIsotropic_fixedPoint`)—yields $\tau(m_{\mathrm{iso}}(u)) = (1-u)/(1+u) = \tau(u)$ (`Wavetime.tick_massCostIsotropic_eq_geodesic`). In contrast to Paper 1's un-iterated linear branch (Branch L, $m = M/r_{\mathrm{areal}} = 2u/(1+u)^2$), which omits the self-feedback term $u\,m$ and exceeds Branch G by $2u^2(3+u)/[(1+u)(u^2+4u+1)] > 0$ (`Wavetime.strongField_linear_sub_isotropic`, $>1\%$ at $M/r_{\mathrm{areal}} = 0.1$, `Wavetime.strong_field_distinguishes`), Branch G emerges *without any ansatz for $m_{\mathrm{iso}}$* as the ratio of two linear 3D harmonic fields $\psi\tau = 1 - u$ and $\psi = 1 + u$ solving the static vacuum Einstein equations. $\square$

Figure 1 visualizes the two harmonic fields that reconstruct Branch G and tracks the resulting lapse and conformal factor across the isotropic compactness range.

---

![](figures/fig01_branchG_schwarzschild.pdf)

*Figure 1: Static harmonic Schwarzschild solution (`WavetimeP2.schwarzschild_from_two_harmonic_fields`, `tickFromU_eq_massCost_form`). (a) Branch G local tick lapse $\tau=(1-u)/(1+u)$ and conformal factor $\psi=1+u$ compared with Paper 1's Branch L lapse $\tau_{\mathrm{L}}=(1+M/r_{\mathrm{S}})^{-1}$. (b) Nonlinear self-feedback mass cost $m_{\mathrm{iso}}(u)=2u/(1-u)$ solving $m_{\mathrm{iso}}=2u+u\,m_{\mathrm{iso}}$ versus weak-field linear $2u$.*

## 1.7 Brill–Lindquist Monopole Mitosis and Far-Field Multipoles

Because the 3D Euclidean Laplace equation $\Delta\psi = 0$ is linear, arbitrary multi-monopole superpositions (Brill–Lindquist initial data; Brill and Lindquist, 1963)
$$
u(\mathbf{x}) = \sum_{a} \frac{M_a}{|\mathbf{x} - \mathbf{x}_a|}
$$
automatically satisfy the vacuum Hamiltonian constraint $R^{(3)}_\gamma = 0$ and curved tick equilibrium $\Delta_\gamma\tau = 0$. In Wavetime, the elementary dynamical transition of an overloaded weave cell is **symmetric monopole mitosis** (Part 04, `WavetimeP2.axial_vs_isotropic_mitosis_beats_quadrupole`; Part 08, `WavetimeP2.mitosis_iterated_halts`, `WavetimeP2.mitosis_iterated_speed_floor`), in which a single monopole of strength $M$ divides into two equal daughter monopoles of strength $M/2$ displaced symmetrically to $\mathbf{x}_\pm = (0, 0, \pm d/2)$.

> **Normalization convention note.** In Section 1.6 (`schwU`), $M$ denotes the ADM mass parameter entering as $u = M/(2r)$ (so $u \sim M/(2r)$ as $r \to \infty$). In Sections 1.7 and 1.8.2 (`mitAxisU`, `mitEquatorU`, `mitosisMidU`), to keep the algebra free of redundant factors of $2$, $M$ denotes the **total harmonic monopole strength** (so each daughter pole carries strength $M/2$ and $u \sim M/r$ as $r \to \infty$; when identifying with $\psi = 1 + u$ in geometric units, $M = M_{\mathrm{ADM}}/2$).

Recall the axial Legendre expansion of two equal poles at $(0, 0, \pm d/2)$ for $r > |d|/2$:
$$
u(r, \theta)
= \frac{M}{2}\sum_{\ell=0}^\infty \left(\frac{d}{2r}\right)^\ell \frac{1 + (-1)^\ell}{r}\,P_\ell(\cos\theta)
= \frac{M}{r} + \frac{M d^2}{4 r^3}\,P_2(\cos\theta) + O(r^{-5}),
$$
where $P_2(\cos\theta) = \frac{1}{2}(3\cos^2\theta - 1)$. All odd multipoles ($\ell = 1, 3, 5, \ldots$) vanish identically by reflection symmetry $z \mapsto -z$. Below we formalize the exact axial remainder and both the axial ($\theta = 0$, $P_2(1) = +1$) and equatorial ($\theta = \pi/2$, $P_2(0) = -1/2$) quadrupole limits.

### 1.7.1 Axis Potential

**Declaration `mitAxisU`.**
$$
u_{\mathrm{axis}}(z)
:=
\frac{M}{2}\left(
\frac{1}{z-d/2}+\frac{1}{z+d/2}
\right).
$$
This is the axial two-monopole potential $u(0, 0, z)$ of symmetric mitosis for $z > |d|/2$.

**Theorem `mitosis_axis_remainder`.**
For $z>|d|/2$,
$$
u_{\mathrm{axis}}(z)-\frac{M}{z}
=
\frac{M d^2}{4z\left(z^2-d^2/4\right)}.
$$
*Proof and comment.* Combining over the common denominator $z^2 - d^2/4 = (z-d/2)(z+d/2)$ (nonzero since $z > |d|/2$ implies $z > 0$ and $z^2 > d^2/4$),
$$
u_{\mathrm{axis}}(z) - \frac{M}{z}
= \frac{M}{2}\cdot\frac{2z}{z^2 - d^2/4} - \frac{M}{z}
= \frac{Mz^2 - M(z^2 - d^2/4)}{z(z^2 - d^2/4)}
= \frac{Md^2}{4z(z^2 - d^2/4)}.
$$
This is an exact algebraic identity, not merely an asymptotic expansion. It shows that the $\ell = 0$ monopole $M/z$ is conserved and the $\ell = 1$ dipole term cancels identically along the axis; the first correction is purely quadrupolar. $\square$

**Theorem `mitosis_twoMonopole_dipole_vanishes`.**
$$
\lim_{z\to+\infty}z^2\left(u_{\mathrm{axis}}(z)-\frac{M}{z}\right)=0.
$$
*Proof and comment.* For $z > |d|/2$, applying `mitosis_axis_remainder` yields
$$
z^2\left(u_{\mathrm{axis}}(z) - \frac{M}{z}\right)
= \frac{Md^2}{4}\cdot\frac{1}{z}\cdot\left(1 - \frac{d^2}{4z^2}\right)^{-1}.
$$
By `tendsto_one_div_sq_atTop`, $1 - d^2/(4z^2) \to 1$, so its inverse tends to $1$, while $1/z \to 0$; their product therefore tends to $0$. $\square$

**Theorem `mitosis_twoMonopole_quadrupole_nonzero`.**
$$
\lim_{z\to+\infty}z^3\left(u_{\mathrm{axis}}(z)-\frac{M}{z}\right)
=\frac{M d^2}{4}.
$$
*Proof and comment.* Multiplying the exact remainder by $z^3$ cancels the leading $1/z$ factor, giving
$$
z^3\left(u_{\mathrm{axis}}(z) - \frac{M}{z}\right)
= \frac{Md^2}{4}\left(1 - \frac{d^2}{4z^2}\right)^{-1}
\xrightarrow{z\to+\infty} \frac{Md^2}{4}.
$$
Thus the leading nonvanishing multipole is the positive axial quadrupole $Md^2/(4z^3)$ (for $M > 0, d \neq 0$). $\square$

**Theorem `mitosis_twoMonopole_dipole_vanishes_quadrupole_nonzero`.**
$$
\begin{aligned}
&\lim_{z\to+\infty}z^2\left(u_{\mathrm{axis}}(z)-\frac{M}{z}\right)=0,\\
&\lim_{z\to+\infty}z^3\left(u_{\mathrm{axis}}(z)-\frac{M}{z}\right)=\frac{M d^2}{4}.
\end{aligned}
$$
*Comment.* This packages the two preceding asymptotic limits into a single statement: symmetric two-monopole mitosis preserves total monopole strength $M$, annihilates the dipole ($\ell = 1$), and immediately excites the nonzero axial quadrupole ($\ell = 2$).

### 1.7.2 Equatorial Potential

**Declaration `mitEquatorU`.**
$$
u_{\mathrm{eq}}(\rho)
:=
\frac{M}{\sqrt{\rho^2+d^2/4}}.
$$
Along the equatorial plane $z = 0$ at cylindrical radius $\rho = \sqrt{x^2 + y^2}$, both daughter poles at $(0, 0, \pm d/2)$ sit at identical Euclidean distance $\sqrt{\rho^2 + d^2/4}$, so their sum equals $M/\sqrt{\rho^2 + d^2/4}$.

**Theorem `mitosis_equator_quadrupole`.**
If $d\neq0$, then
$$
\lim_{\rho\to+\infty}\rho^3\left(
u_{\mathrm{eq}}(\rho)-\frac{M}{\rho}
\right)
=
-\frac{M d^2}{8}.
$$
*Proof and comment.* For $\rho > 0$, multiplying numerator and denominator by the conjugate $\rho + \sqrt{\rho^2 + d^2/4}$ yields the exact algebraic identity
$$
\begin{aligned}
\rho^3\left(\frac{M}{\sqrt{\rho^2 + d^2/4}} - \frac{M}{\rho}\right)
&= \frac{M\rho^2\bigl(\rho - \sqrt{\rho^2 + d^2/4}\bigr)}{\sqrt{\rho^2 + d^2/4}}
 = \frac{-M\rho^2(d^2/4)}{\sqrt{\rho^2 + d^2/4}\bigl(\rho + \sqrt{\rho^2 + d^2/4}\bigr)} \\
&= -\frac{Md^2}{4}\left[
     \frac{\sqrt{\rho^2 + d^2/4}}{\rho}\left(1 + \frac{\sqrt{\rho^2 + d^2/4}}{\rho}\right)
   \right]^{-1}.
\end{aligned}
$$
By `tendsto_one_div_sq_atTop` and continuity of the square root, $\sqrt{\rho^2 + d^2/4}/\rho = \sqrt{1 + d^2/(4\rho^2)} \to 1$ as $\rho \to +\infty$, so the bracketed factor tends to $1\cdot(1+1) = 2$, yielding the limit $-(Md^2/4)\cdot(1/2) = -Md^2/8$. Equivalently, expanding asymptotically gives
$$
u_{\mathrm{eq}}(\rho)-\frac{M}{\rho}
=
-\frac{M d^2}{8\rho^3}+O(\rho^{-5}),
$$
so the equatorial quadrupole carries the opposite sign to the axial coefficient $+Md^2/4$. $\square$

*Physical contrast: positive-mass mitosis ($\ell = 2$) versus signed-winding pair creation ($\ell = 1$).* The exact $-2 : 1$ ratio between the axial coefficient $+Md^2/4$ and equatorial coefficient $-Md^2/8$ matches $P_2(1) : P_2(0) = 1 : (-1/2)$ identically, confirming a pure $\ell = 2$ quadrupole. Physically, because gravitational mass cost is nonnegative, splitting a positive mass $M \to M/2 + M/2$ preserves $\ell = 0$, cancels $\ell = 1$ (echoing the absence of gravitational dipole radiation; cf. `Wavetime.dipolePower_eq_zero`), and starts at $\ell = 2$ quadrupole order. By contrast, when a neutral region splits into an *opposite-sign* winding pair $0 \to (+N) + (-N)$ at $(0, 0, \pm d/2)$ (proved in Part 08, `WavetimeP2.signed_winding_dipole_limit`), the $\ell = 0$ monopole cancels identically and the $\ell = 1$ dipole turns on immediately ($z^2 u_\pm(z) \to Nd$). The sign structure of the conserved topological charge ($\mathbb{R}_{\ge 0}$ mass cost vs. $\mathbb{Z}$-signed winding) therefore dictates the lowest radiating multipole order.

---

## 1.8 Conformally Flat Static-Vacuum No-Go Theorems

Sections 1.3–1.4 proved that *every* harmonic potential $u$ ($\Delta u = 0$) solves both scalar static-vacuum constraints ($R^{(3)}_\gamma = 0$ and $\Delta_\gamma\tau = 0$), and Section 1.6 proved that the $\ell = 0$ monopole solves all nine components of $\mathcal{S}_{ij} = 0$. We now prove two sharp **no-go theorems** demonstrating that higher multipoles—both an $\ell = 1$ harmonic dipole and the $\ell = 0 \to \ell = 2$ symmetric mitosis configuration—*fail* the full static-vacuum tensor equation $\tau R_{ij} = \nabla_i\nabla_j\tau$ on any conformally flat 3-weave.

### 1.8.1 Dipole Jet at $(1,0,0)$

Consider the axisymmetric $\ell = 1$ harmonic dipole potential $u(x_0, x_1, x_2) = p\,x_2 / r^3$ with $r = \sqrt{x_0^2 + x_1^2 + x_2^2}$ and dipole moment $p \in \mathbb{R}$. Computing its Cartesian first and second partial derivatives away from the origin gives:
$$
\begin{aligned}
\partial_0 u &= -\frac{3px_0 x_2}{r^5}, &
\partial_1 u &= -\frac{3px_1 x_2}{r^5}, &
\partial_2 u &= \frac{p(r^2 - 3x_2^2)}{r^5}, \\
\partial_0\partial_2 u &= \frac{p(-3x_0 r^2 + 15 x_0 x_2^2)}{r^7}, &
\partial_1\partial_2 u &= \frac{p(-3x_1 r^2 + 15 x_1 x_2^2)}{r^7}, &
\partial_2^2 u &= \frac{p(-9x_2 r^2 + 15 x_2^3)}{r^7}, \\
\partial_0^2 u &= \frac{p(-3x_2 r^2 + 15 x_0^2 x_2)}{r^7}, &
\partial_1^2 u &= \frac{p(-3x_2 r^2 + 15 x_1^2 x_2)}{r^7}, &
\partial_0\partial_1 u &= \frac{15px_0 x_1 x_2}{r^7}.
\end{aligned}
$$
Evaluating at the equatorial unit point $x = (1, 0, 0)$ (where $r = 1$, $x_0 = 1$, $x_1 = x_2 = 0$) yields $u = 0$, $\nabla u = (0, 0, p)$, $\partial_0\partial_2 u = \partial_2\partial_0 u = -3p$, and all remaining second derivatives equal to zero.

**Declarations `dipoleU`, `dipoleDU`, `dipoleDDU`.**
For a parameter $p\in\mathbb R$,
$$
u:=0,\qquad
u_i:=(0,0,p),
$$
and
$$
u_{ij}:=
\begin{cases}
-3p,&(i,j)\in\{(0,2),(2,0)\},\\
0,&\text{otherwise}.
\end{cases}
$$
*Comment.* These are the exact value, gradient, and Hessian at the point $(1,0,0)$ of the harmonic dipole potential $u = p x_2 / r^3$ with $r = |x|$.

**Theorem `dipole_laplace`.**
$$
\sum_{k=0}^2 u_{kk}=0.
$$
*Proof and comment.* All three diagonal entries $u_{00}, u_{11}, u_{22}$ vanish, and the Hessian is manifestly symmetric ($u_{02} = u_{20} = -3p$). Hence by Sections 1.3 and 1.4, this dipole jet satisfies both $R^{(3)}_\gamma = 0$ and $\Delta_\gamma\tau = 0$. $\square$

**Theorem `conformallyFlat_dipole_noGo`.**
For $p\neq0$,
$$
\mathcal S_{22}
=
-4p^2\neq0.
$$
*Proof and comment.* Since $u = 0$, we have $1 + u = 1 \neq 0$, $u\,u_{ij} = 0$, and $|\nabla u|^2 = p^2$. Applying `static_vacuum_residual_master_identity` yields $\mathcal{S}_{ij} = 2(-3u_i u_j + p^2\delta_{ij})$:
$$
\mathcal{S}_{22} = 2\bigl(-3p^2 + p^2\bigr) = -4p^2 \neq 0 \qquad (p \neq 0).
$$
As a consistency check on automatic tracelessness, $\mathcal{S}_{00} = \mathcal{S}_{11} = 2(0 + p^2) = +2p^2$ and all off-diagonal components vanish, so $\sum_{i=0}^2 \mathcal{S}_{ii} = 2p^2 + 2p^2 - 4p^2 = 0$. Therefore, although the dipole jet is strictly harmonic ($R^{(3)}_\gamma = 0$ and $\Delta_\gamma\tau = 0$), the full static vacuum tensor residual fails to vanish at $(1, 0, 0)$ for every nonzero $p$: an $\ell = 1$ harmonic dipole cannot exist as a conformally flat static vacuum geometry. (Notice that the prefactor $2/(1+u)^2 = 2$ in the master identity multiplies $-3p^2 + p^2 = -2p^2$ to yield the exact residual $-4p^2$.) $\square$

### 1.8.2 Midpoint Jet of Symmetric Mitosis

Consider now the exact symmetric two-monopole mitosis potential of Section 1.7,
$$
u(x_0, x_1, x_2)
= \frac{M}{2}\left(
    \frac{1}{|\mathbf{x} - \mathbf{a}_+|}
    + \frac{1}{|\mathbf{x} - \mathbf{a}_-|}
  \right),
\qquad \mathbf{a}_\pm = \left(0, 0, \pm\frac{d}{2}\right),
$$
with $M > 0$ and separation $d > 0$, evaluated at the symmetry midpoint $\mathbf{x} = (0, 0, 0)$. For each daughter pole of strength $s = M/2$, the displacement vector $\mathbf{r}_\pm = \mathbf{0} - \mathbf{a}_\pm = (0, 0, \mp d/2)$ has length $|\mathbf{r}_\pm| = d/2$. Thus:
- *Potential value:* each pole contributes $s/(d/2) = M/d$, summing to $u(0) = 2M/d$.
- *Gradient:* the individual gradients $-s\mathbf{r}_\pm / (d/2)^3$ are equal and opposite, cancelling to $\nabla u(0) = 0$.
- *Hessian:* each pole contributes $s\bigl(3 r_{\pm,i} r_{\pm,j} - (d/2)^2\delta_{ij}\bigr)/(d/2)^5$, giving $s\cdot 2(d/2)^{-3} = 8M/d^3$ for $i = j = 2$, $-s(d/2)^{-3} = -4M/d^3$ for $i = j \in \{0, 1\}$, and $0$ off-diagonal; summing the two equal poles yields $\mathrm{diag}(-8M/d^3, -8M/d^3, 16M/d^3)$.

**Declarations `mitosisMidU`, `mitosisMidDU`, `mitosisMidDDU`.**
At the midpoint of the two-monopole configuration,
$$
u(0,0,0):=\frac{2M}{d},
\qquad
u_i:=0,
$$
and
$$
u_{ij}:=
\begin{cases}
\dfrac{16M}{d^3},&i=j=2,\\[6pt]
-\dfrac{8M}{d^3},&i=j\in\{0,1\},\\[6pt]
0,&i\neq j.
\end{cases}
$$
*Comment.* The gradient vanishes by reflection symmetry $(x_0, x_1, x_2) \mapsto (-x_0, -x_1, -x_2)$, while the Hessian is diagonal and traceless.

**Theorem `mitosisMid_symm`.**
$$
u_{ij}=u_{ji}\qquad\text{for all }i,j.
$$

**Theorem `mitosisMid_laplace`.**
$$
\sum_{k=0}^2 u_{kk}
=
-\frac{8M}{d^3}-\frac{8M}{d^3}+\frac{16M}{d^3}
=0.
$$

**Theorem `conformallyFlat_mitosis_noGo`.**
Assume $M>0$ and $d>0$. Then
$$
\mathcal S_{22}\neq0
\qquad\text{and}\qquad
\mathcal S_{00}\neq0.
$$
*Proof and comment.* Since $M > 0$ and $d > 0$, we have $1 + u(0) = 1 + 2M/d > 1 > 0$. Because $u_i = 0$, both the $-3u_i u_j$ and $|\nabla u|^2\delta_{ij}$ terms in `static_vacuum_residual_master_identity` vanish identically, leaving $\mathcal{S}_{ij} = \frac{2}{(1+u)^2}\,u\,u_{ij}$:
$$
\mathcal S_{22}
=
\frac{2}{(1+2M/d)^2}\cdot\frac{2M}{d}\cdot\frac{16M}{d^3}>0,
$$
$$
\mathcal S_{00}
=
\frac{2}{(1+2M/d)^2}\cdot\frac{2M}{d}\cdot\left(-\frac{8M}{d^3}\right)<0.
$$
Simplifying these closed forms gives $\mathcal{S}_{22} = \frac{64 M^2}{d^2(d + 2M)^2} > 0$ and $\mathcal{S}_{00} = -\frac{32 M^2}{d^2(d + 2M)^2} < 0$.
(By axial symmetry $\mathcal{S}_{11} = \mathcal{S}_{00}$, and all off-diagonal entries vanish, confirming the trace $\mathcal{S}_{00} + \mathcal{S}_{11} + \mathcal{S}_{22} = 0$.) Exact conformally flat static vacuum is therefore impossible for a symmetric two-monopole (mitosis) configuration, even though the midpoint data satisfy both scalar harmonic equations ($R^{(3)}_\gamma = 0$ and $\Delta_\gamma\tau = 0$). In the Brill–Lindquist interpretation (Brill and Lindquist, 1963), this nonvanishing residual reflects the physical fact that two separated black holes cannot remain instantaneously static and conformally flat without either an external strut/stress balancing their attraction or time-dependent evolution of the spatial metric.

### 1.8.3 Structural Role of the No-Go Theorems in Paper 2

Taken together, `conformallyFlat_dipole_noGo` and `conformallyFlat_mitosis_noGo` form the logical hinge linking the static sector of Part 01 to the full dynamical ADM theory of Parts 02–08 (and mirror the no-go discipline of Paper 1, §9, where `Wavetime.u3Coeff_zero`, `Wavetime.total_power_ne_tensor`, and `Wavetime.no_tick_observable_is_shear_response` proved precisely which structures scalar ticks alone could not supply):

- **Static conformal flatness suffices strictly for $\ell = 0$:** The isotropic Schwarzschild monopole (`schwarzschild_from_two_harmonic_fields`) satisfies all nine equations $\mathcal{S}_{ij} = 0$ simultaneously and recovers Branch G (`tickFromU_eq_massCost_form`).
- **Any $\ell = 1$ dipole or $\ell = 0 \to \ell = 2$ mitosis breaks static conformal flatness:** Because the five traceless components of $\mathcal{S}_{ij}$ cannot vanish for either harmonic configuration, a 3D weave undergoing mitosis or carrying dipole/spin structure is mathematically forced to activate non-conformally-flat spatial shear, dynamical extrinsic curvature $K_{ij}$, and shift swirl $\beta^i$:
  - the **$\ell = 0$ vs. $\ell = 1, 2$ ADM kinetic split** $K_{ij}K^{ij} - K^2 = -\frac{2}{3}K^2 + \tilde{K}_{ij}\tilde{K}^{ij}$ and full tick/shift variation (`WavetimeP2.adm_kinetic_multipole_split`, `WavetimeP2.adm_hamiltonian_from_tick_variation`, `WavetimeP2.adm_momentum_from_shift_variation`, `WavetimeP2.tt_wave_action_from_adm_linearization`, Part 02);
  - the **$\ell = 1$ Bowen–York spin solution** of the ADM Momentum constraint (`WavetimeP2.bowenYorkK_divergence_free`, Part 08); and
  - **anisotropic / directional mitosis** that sheds $\ell = 2$ quadrupole stress into expanding weave cells and radiation (`WavetimeP2.axial_vs_isotropic_mitosis_beats_quadrupole`, Part 04).

Figure 2 illustrates how Brill–Lindquist two-monopole mitosis cancels the dipole while generating the quadrupole obstruction that anchors both conformally flat no-go theorems.

---

![](figures/fig02_mitosis_nogo.pdf)

*Figure 2: Brill–Lindquist two-monopole mitosis and conformally flat no-go theorems (`WavetimeP2.mitosis_twoMonopole_dipole_vanishes_quadrupole_nonzero`, `conformallyFlat_mitosis_noGo`, `conformallyFlat_dipole_noGo`). (a) Meridian contour map of $u_{\mathrm{mit}}(x,z)$ showing opposite-sign axial ($+Md^2/4$) and equatorial ($-Md^2/8$) quadrupole lobes. (b) Nonvanishing traceless static-vacuum residual components $\mathcal{S}_{22}>0$ and $\mathcal{S}_{00}<0$ along the symmetry axis (with trace identically zero).*

## 1.9 Formalization Crosswalk, Epistemic Boundaries, and Axiom Audit

### 1.9.1 Declaration Crosswalk and Epistemic Ledger

Table 2 summarizes every major result in `WavetimeP2/Part01.lean` alongside its explicit hypotheses and epistemic status, following the strict four-category boundary of Paper 1 (Nelson, 2026c, §1.2 and Table 4).

| Result / Concept | Qualified Declaration (`WavetimeP2.*`) | Key Hypotheses | Epistemic Status |
| :--- | :--- | :--- | :--- |
| Elementary far-field decay | `tendsto_one_div_sq_atTop` | None | Unconditional lemma |
| 3D metric, inverse & $\Gamma^k{}_{ij}$ | `delta3`, `conformalMetric3D`, `conformalMetricInv3D`, `conformalChristoffel3D_fromMetric`, `conformalChristoffel3D` | $\psi \neq 0$ for inverses | Adopted definitions |
| Conformal Christoffel identity | `conformalChristoffel3D_eq_formula` | $\psi \neq 0$ | Derived theorem |
| Ricci tensor & scalar defs | `conformalRicci3D`, `conformalRicciScalar3D` | $\psi \neq 0$ | Adopted definitions |
| Closed-form conformal Ricci | `conformalRicci3D_eq` | $\psi \neq 0$, $\psi_{ij} = \psi_{ji}$ | Derived theorem |
| 3D Lichnerowicz cancellation | `conformal3D_ricciScalar_eq` | $\psi \neq 0$, $\psi_{ij} = \psi_{ji}$ | Derived theorem |
| Covariant Hessian & $\Delta_\gamma\tau$ | `conformalCovHessian3D`, `curvedLaplacian3D`, `curvedLaplacian3D_eq` | $\psi \neq 0$, $\tau_{ij} = \tau_{ji}$ | Defs + derived theorem |
| Tick Laplacian reduction | `conformal3D_laplacian_tick_eq` | $\psi \neq 0$, $\tau_{ij} = \tau_{ji}$ | Derived theorem |
| Static vacuum jet & residual | `tickFromU`, `dTickFromU`, `ddTickFromU`, `staticVacuumResidual` | $1+u \neq 0$ | Adopted definitions |
| Master static-vacuum identity | `static_vacuum_residual_master_identity` | $1+u \neq 0$, $u_{ij} = u_{ji}$, $\Delta u = 0$ | Derived theorem |
| Schwarzschild monopole jet | `schwU`, `schwDU`, `schwDDU`, `schwDDU_symm`, `schw_laplace_zero` | $r \neq 0$, $\sum x_k^2 = r^2$ | Defs + derived lemmas |
| Exact Schwarzschild vacuum | `schwarzschild_from_two_harmonic_fields` | $r \neq 0$, $\sum x_k^2 = r^2$, $1+M/(2r)\neq 0$ | Derived theorem |
| Branch G mass-cost identity | `tickFromU_eq_massCost_form` | $1+u \neq 0$, $1-u \neq 0$ | Derived theorem |
| Axis mitosis & multipoles | `mitAxisU`, `mitosis_axis_remainder`, `mitosis_twoMonopole_dipole_vanishes`, `mitosis_twoMonopole_quadrupole_nonzero`, `mitosis_twoMonopole_dipole_vanishes_quadrupole_nonzero` | $z > \lvert d\rvert/2$ for exact remainder | Derived theorems |
| Equatorial mitosis quadrupole | `mitEquatorU`, `mitosis_equator_quadrupole` | $d \neq 0$ | Derived theorem |
| Dipole jet & no-go | `dipoleU`, `dipoleDU`, `dipoleDDU`, `dipole_laplace`, `conformallyFlat_dipole_noGo` | $p \neq 0$ | Jet eval + proved no-go |
| Midpoint mitosis jet & no-go | `mitosisMidU`, `mitosisMidDU`, `mitosisMidDDU`, `mitosisMid_symm`, `mitosisMid_laplace`, `conformallyFlat_mitosis_noGo` | $M > 0$, $d > 0$ | Jet eval + proved no-go |

*Table 2: Complete crosswalk of the 45 public declarations (24 definitions and 21 theorems) in `WavetimeP2/Part01.lean`.*

### 1.9.2 Explicit Epistemic Boundaries

1. **Algebraic jets versus smooth differential calculus:** `Part01.lean` formalizes the exact Cartesian tensor algebra at the level of supplied 1-jets and 2-jets (`dψ`, `ddψ`, `dτ`, `ddτ`, `du`, `ddu`) under the Hessian symmetry hypothesis. That those jets equal the analytic partial derivatives of $u_{\mathrm{Schw}} = M/(2r)$, $u_{\mathrm{dip}} = px_2/r^3$, and the two-monopole mitosis potential $u_{\mathrm{mit}}$ is checked explicitly in prose in §§1.6 and 8 above, while `Part08.lean` supplies formal `HasDerivAt` / Taylor limits for the discrete Laplacian (`WavetimeP2.discrete_harmonic_bridge_tendsto`).
2. **Coordinate-domain scope:** `schwarzschild_from_two_harmonic_fields` holds wherever $r \neq 0$ and $1 + M/(2r) \neq 0$. The physical exterior Schwarzschild patch with positive tick rate $\tau > 0$ is $r > M/2$ ($0 < u < 1$, areal radius $r_{\mathrm{areal}} > 2M$). Resolution of the horizon limit $u \to 1$ via a finite UV floor is treated in Part 05 (`WavetimeP2.branchG_uvFloored_pos_everywhere`), and Birkhoff uniqueness / general non-conformally-flat static metrics lie outside `Part01.lean`.
3. **Normalization of $M$:** As documented in Section 1.7, `schwU` uses the ADM mass convention $u = M/(2r)$, whereas `mitAxisU`, `mitEquatorU`, and `mitosisMidU` parameterize total harmonic monopole strength directly as $u \sim M/r$.
4. **Pointwise versus global no-go:** `conformallyFlat_dipole_noGo` and `conformallyFlat_mitosis_noGo` prove failure of the static vacuum tensor equation at the explicit witness points $(1, 0, 0)$ and $(0, 0, 0)$, respectively; exhibiting a single nonzero component suffices logically to disprove global conformal flatness of static vacuum for each configuration.

### 1.9.3 Axiom Audit

The Lean file `WavetimeP2/Part01.lean` concludes with `#print axioms` checks for all 21 principal theorems:
`tendsto_one_div_sq_atTop`, `conformalChristoffel3D_eq_formula`, `conformalRicci3D_eq`, `conformal3D_ricciScalar_eq`, `curvedLaplacian3D_eq`, `conformal3D_laplacian_tick_eq`, `static_vacuum_residual_master_identity`, `schwDDU_symm`, `schw_laplace_zero`, `schwarzschild_from_two_harmonic_fields`, `tickFromU_eq_massCost_form`, `mitosis_axis_remainder`, `mitosis_twoMonopole_dipole_vanishes`, `mitosis_twoMonopole_quadrupole_nonzero`, `mitosis_twoMonopole_dipole_vanishes_quadrupole_nonzero`, `mitosis_equator_quadrupole`, `dipole_laplace`, `conformallyFlat_dipole_noGo`, `mitosisMid_symm`, `mitosisMid_laplace`, and `conformallyFlat_mitosis_noGo`.

All of these declarations are verified without `sorry`, `admit`, custom axioms, `native_decide`, `unsafe`, or `partial`, and depend transitively only on the three standard Lean 4 logical axioms (`propext`, `Classical.choice`, `Quot.sound`).

---

# 2. ADM Multipole Kinetics, Variational Constraints, FRW/TT Reductions, and Heat-Kernel Coefficients on $S^3(r)$

## 2.1 Motivation, the 3+0+Tick ADM Dictionary, and Overview of Results

The conformally flat no-go theorems proved in Part 01 (`WavetimeP2.conformallyFlat_dipole_noGo`, `WavetimeP2.conformallyFlat_mitosis_noGo`) establish that static conformal flatness ($\gamma_{ij} = \psi^4\delta_{ij}$, $K_{ij} = 0$, $\beta^i = 0$) suffices strictly for the spherically symmetric $\ell = 0$ Schwarzschild monopole (`WavetimeP2.schwarzschild_from_two_harmonic_fields`). The moment a three-dimensional weave carries an $\ell = 1$ dipole or undergoes $\ell = 0 \to \ell = 2$ symmetric mitosis, the five traceless components of $\tau R^{(3)}_{ij} - \nabla^{(3)}_i\nabla^{(3)}_j\tau = 0$ fail to vanish. A complete gravitational theory on the 3D weave must therefore incorporate *dynamical* spatial deformation (extrinsic curvature $K_{ij}$), spatial flow/swirl (shift vector $\beta^i$), and a dynamical action that supplies both the cell-creation ground energy $\rho_{\mathrm{cell}}$ and the 3D Einstein–Hilbert curvature stiffness $1/(16\pi G)$—all without promoting time to a fourth coordinate dimension.

The Arnowitt–Deser–Misner (ADM) formulation of General Relativity (Arnowitt, Deser, and Misner, 1962; DeWitt, 1967; York, 1973) provides the exact mathematical bridge. Even in standard relativity, the Einstein–Hilbert action is already equivalent to the dynamics of a positive-definite three-dimensional spatial metric $\gamma_{ij}$ driven by a scalar clock-rate field (lapse $N$) and a spatial vector flow (shift $\beta^i$). Under the Wavetime dictionary, these quantities map one-to-one onto objects already present on the 3D weave (Nelson, 2026c, §§2–3, 6.4, and 8). Table 3 collects the dictionary on the three-dimensional weave:

| ADM / 3D-Geometrodynamics Quantity | Wavetime Object | Physical Role on the 3D Weave |
| :--- | :--- | :--- |
| 3D spatial metric $\gamma_{ij}$ | Curved/stretched 3D weave | Spatial distances, lensing, quadrupole shear ($\gamma_{ij}$ positive-definite) |
| Lapse function $N(x)$ | Local tick rate $\tau(x) = (1+m)^{-1}$ | Proper ticks per background tick (local clock slowing) |
| Shift vector $\beta^i(x)$ | Weave flow / swirl | Frame-dragging ($\ell = 1$ dipole) and horizon inflow |
| Extrinsic curvature $K_{ij} = \frac{1}{2\tau}(\dot{\gamma}_{ij} - \nabla_i\beta_j - \nabla_j\beta_i)$ | One-tick weave deformation rate | Isotropic expansion ($K$, $\ell = 0$) + swirl/shear ($\tilde{K}_{ij}$, $\ell = 1, 2$) |
| Volume stiffness $\Lambda_{\mathrm{cell}}$ & curvature stiffness $(16\pi G)^{-1}$ | 3D heat-kernel $a_0$ & $a_1$ | Monopole cell-creation cost and 3D Einstein–Hilbert stiffness |

*Table 3: Exact correspondence between 3+1 ADM geometrodynamics and 3+0+tick Wavetime variables. No fourth coordinate time dimension is required; $\dot{\gamma}_{ij}$ denotes differentiation with respect to the directed evolution parameter (tick count).*

Pairing the spatial heat-kernel potential ($a_0$ and $a_1$) with the one-tick kinetic cost of deforming the weave yields the 3D weave action
$$
S_{\mathrm{weave}}[\gamma, \tau, \beta]
= \frac{1}{16\pi G}\int dn\,d^3x\,\sqrt{\gamma}\,\tau\,
  \Bigl(K_{ij}K^{ij} - K^2 + R^{(3)} - 2\Lambda\Bigr)
  - \int dn\,d^3x\,\sqrt{\gamma}\,\tau\,\rho.
$$
The formal counterpart to this section is the Lean 4 module `WavetimeP2/Part02.lean` (**19 public definitions, 42 public theorems/lemmas, and 4 private helper lemmas — 65 declarations in total**, with 41 explicit `#print axioms` checks, zero `sorry`, and strictly standard axioms). Five connected pillars are established:

1. **Sign-flipped ADM multipole kinetic split (§2.2).** Both in an orthonormal frame (`WavetimeP2.adm_kinetic_multipole_split`) and on an arbitrary nondegenerate diagonal metric (`WavetimeP2.adm_kinetic_multipole_split_diag`), the kinetic combination splits orthogonally into $K_{ij}K^{ij} - K^2 = -\frac{2}{3}K^2 + \tilde{K}_{ij}\tilde{K}^{ij}$: the $\ell = 0$ isotropic monopole expansion term is nonpositive while the $\ell = 1, 2$ traceless shear term is nonnegative.
2. **Variational Hamiltonian constraint from local tick variation (§2.3).** Differentiating the ADM Lagrangian density with respect to $\tau$ proves that stationarity $\partial L/\partial\tau = 0$ is equivalent to the exact Hamiltonian constraint $R^{(3)} + K^2 - K_{ij}K^{ij} = 16\pi G\rho + 2\Lambda$ (`WavetimeP2.adm_hamiltonian_from_tick_variation`).
3. **Variational momentum constraint on finite closed weaves (§2.4).** Exact finite-domain summation by parts over shift bijections $\sigma_i : G \simeq G$ (`WavetimeP2.sum_by_parts_equiv`) eliminates all boundary terms automatically and proves that shift variation $\delta S/\delta\beta = 0$ is equivalent to the discrete momentum constraint $\sum_i (\operatorname{div}\pi)_{ij}(x) = 8\pi G_0 J_j(x)$ (`WavetimeP2.adm_momentum_from_shift_variation`).
4. **FRW and spin-2 TT reductions (§§2.5–2.6).** Specializing to a flat FRW weave derives both the Friedmann constraint and the Raychaudhuri acceleration equation via explicit `HasDerivAt` variations of `frwLagrangian` (closing Paper 1 §9.2 item 5 for homogeneous cosmology), while linearizing around $\gamma_{ij} = \delta_{ij} + h_{ij}^{\mathrm{TT}}$ recovers Paper 1's exact spin-2 wave action $\frac{1}{16\pi G}[\frac{1}{2}(\dot{h}_+^2 + \dot{h}_\times^2) - \frac{1}{2}(h_{+z}^2 + h_{\times z}^2)]$ (`WavetimeP2.tt_wave_action_from_adm_linearization`).
5. **Unconditional 3D Seeley–DeWitt coefficients $a_0$, $a_1$, and $a_2$ on round $S^3(r)$ (§§2.7–2.9).** Using the exact spherical-harmonic spectrum $\lambda_k = k(k+2)/r^2$ with degeneracy $(k+1)^2$, Jacobi/Poisson theta symmetry, termwise differentiation, and explicit geometric tail bounds, the normalized heat trace satisfies $a_0 = 1$, $a_1 = R^{(3)}/6 = 1/r^2$, and $a_2 = 1/(2r^4) = (R^{(3)})^2/72$ unconditionally (`WavetimeP2.heatKernel3D_S3_seeley_dewitt_a0_a1`, `WavetimeP2.heatKernel3D_S3_seeley_dewitt_a2`).

### 2.1.1 Units and Notation Conventions

In §§2.2–2.6 we work in units where $c = 1$ while keeping Newton's constant $G$, the cosmological term $\Lambda$, energy density $\rho$, and pressure $p$ explicit (matching Nelson, 2026c, §8.2). In §§2.7–2.9 the heat-trace parameter $\varepsilon$ has dimension of length squared (same as $r^2$), so $\varepsilon/r^2$ and $\theta(t)$ are dimensionless.

In the formalization of `Part02.lean` (namespace `WavetimeP2`), coordinates range over $I=\{0,1,2\}$; a sum over the Lean type `Fin 3` is written $\sum_{i=0}^2$. We write $\delta_{ij}$ for the Kronecker symbol (imported from `Part01.lean` as `delta3`) and, for a field strength scalar $X$, use $X^2$ for the square of $X$.

---

## 2.2 ADM Kinetic Multipole Split

The kinetic term $K_{ij}K^{ij} - K^2$ in the ADM action is the quadratic form of the DeWitt superspace metric $G^{ijk\ell} = \frac{1}{2}(\gamma^{ik}\gamma^{j\ell} + \gamma^{i\ell}\gamma^{jk}) - \gamma^{ij}\gamma^{k\ell}$ (DeWitt, 1967). Unlike an ordinary field theory whose kinetic energy is positive-definite, $G^{ijk\ell}$ has indefinite (Lorentzian-like) signature on the space of 3-metrics: the pure conformal volume-expansion mode ($\ell = 0$) carries the **opposite sign** from the five volume-preserving shear modes ($\ell = 1, 2$). Decomposing $K_{ij}$ into its trace and traceless parts (York, 1973) makes this sign structure explicit.

### 2.2.1 Orthonormal-Frame Version

**Declaration `tr3`.**
$$
\operatorname{tr}_3 K:=\sum_{i=0}^2 K_{ii}.
$$

**Declaration `norm3`.**
$$
\|K\|_3^2:=\sum_{i,j=0}^2 K_{ij}^2.
$$

**Declaration `traceless3`.**
$$
\widetilde K_{ij}:=K_{ij}-\frac13(\operatorname{tr}_3 K)\,\delta_{ij}.
$$
Observe that $\widetilde K_{ij}$ is identically traceless:
$$
\sum_{i=0}^2 \widetilde K_{ii}
= \sum_{i=0}^2 K_{ii} - \frac{1}{3}(\operatorname{tr}_3 K)\sum_{i=0}^2 \delta_{ii}
= \operatorname{tr}_3 K - \operatorname{tr}_3 K = 0.
$$

**Declaration `shearNorm3`.**
$$
\|\widetilde K\|_3^2:=\sum_{i,j=0}^2 \widetilde K_{ij}^2.
$$

**Theorem `adm_kinetic_multipole_split`.**
$$
\|K\|_3^2-(\operatorname{tr}_3 K)^2
=
-\frac23(\operatorname{tr}_3 K)^2+\|\widetilde K\|_3^2.
$$
*Proof and comment.* Expanding $\|\widetilde K\|_3^2$ and using $\sum_{i,j=0}^2 \delta_{ij}^2 = \sum_{i=0}^2 1 = 3$ together with $\sum_{i,j=0}^2 K_{ij}\delta_{ij} = \operatorname{tr}_3 K$,
$$
\begin{aligned}
\|\widetilde K\|_3^2
&= \sum_{i,j=0}^2\left(K_{ij} - \frac{1}{3}(\operatorname{tr}_3 K)\delta_{ij}\right)^2 \\
&= \|K\|_3^2 - \frac{2}{3}(\operatorname{tr}_3 K)\sum_{i,j=0}^2 K_{ij}\delta_{ij}
   + \frac{1}{9}(\operatorname{tr}_3 K)^2\sum_{i,j=0}^2 \delta_{ij}^2 \\
&= \|K\|_3^2 - \frac{2}{3}(\operatorname{tr}_3 K)^2 + \frac{1}{3}(\operatorname{tr}_3 K)^2
 = \|K\|_3^2 - \frac{1}{3}(\operatorname{tr}_3 K)^2.
\end{aligned}
$$
Equivalently, $\|K\|_3^2 = \frac{1}{3}(\operatorname{tr}_3 K)^2 + \|\widetilde K\|_3^2$ (exact Pythagorean orthogonality, since the cross term vanishes). Subtracting $(\operatorname{tr}_3 K)^2$ from both sides yields $\left(\frac{1}{3} - 1\right)(\operatorname{tr}_3 K)^2 + \|\widetilde K\|_3^2 = -\frac{2}{3}(\operatorname{tr}_3 K)^2 + \|\widetilde K\|_3^2$. Note that this algebraic identity requires no symmetry hypothesis on $K$. It identifies the sign-flipped $\ell=0$ and $\ell=1,2$ pieces of the ADM kinetic term: the monopole contribution is nonpositive, while the shear contribution is nonnegative. $\square$

### 2.2.2 Diagonal-Metric Version

In cosmological and anisotropic applications—such as flat FRW ($\gamma_{ij} = a^2\delta_{ij}$) and Bianchi-I weaves ($\gamma_{ij} = \operatorname{diag}(a_0^2, a_1^2, a_2^2)$, Part 08)—the 3-metric is diagonal with entries $g_i := \gamma_{ii} \neq 0$ and inverse $\gamma^{ij} = g_i^{-1}\delta_{ij}$.

**Declaration `metricTraceDiag`.**
For a diagonal metric $\gamma_{ij}=\operatorname{diag}(g_0,g_1,g_2)$,
$$
\operatorname{tr}_g K:=\sum_{i=0}^2 \frac{K_{ii}}{g_i}.
$$

**Declaration `metricKnormDiag`.**
$$
\|K\|_g^2:=\sum_{i,j=0}^2 \frac{K_{ij}^2}{g_i g_j}.
$$
*(Note: in components with $\gamma^{ij} = g_i^{-1}\delta_{ij}$, $K_{ij}K^{ij} = \sum_{i,j,k,\ell}\gamma^{ik}\gamma^{j\ell}K_{ij}K_{k\ell} = \sum_{i,j} K_{ij}^2 / (g_i g_j)$ for any matrix $K$, matching `metricKnormDiag` verbatim.)*

**Declaration `tracelessDiag`.**
$$
\widetilde K^{(g)}_{ij}
:=
K_{ij}
-\frac13\,g_i\delta_{ij}\,\operatorname{tr}_g K.
$$
This is manifestly $g$-traceless whenever $g_i \neq 0$ for all $i$:
$$
\sum_{i=0}^2 \frac{\widetilde K^{(g)}_{ii}}{g_i}
= \sum_{i=0}^2 \frac{K_{ii}}{g_i}
  - \frac{1}{3}(\operatorname{tr}_g K)\sum_{i=0}^2 \frac{g_i}{g_i}
= \operatorname{tr}_g K - \operatorname{tr}_g K = 0.
$$

**Declaration `shearNormDiag`.**
$$
\|\widetilde K^{(g)}\|_g^2
:=
\sum_{i,j=0}^2
\frac{(\widetilde K^{(g)}_{ij})^2}{g_i g_j}.
$$

**Theorem `adm_kinetic_multipole_split_diag`.**
Assume $g_i\neq0$ for $i=0,1,2$. Then
$$
\|K\|_g^2-(\operatorname{tr}_g K)^2
=
-\frac23(\operatorname{tr}_g K)^2
+\|\widetilde K^{(g)}\|_g^2.
$$
*Proof and comment.* Expanding $\|\widetilde K^{(g)}\|_g^2$ and using $\sum_{i,j} g_i\delta_{ij} K_{ij}/(g_i g_j) = \sum_i K_{ii}/g_i = \operatorname{tr}_g K$ and $\sum_{i,j} (g_i\delta_{ij})^2/(g_i g_j) = \sum_i 1 = 3$,
$$
\begin{aligned}
\|\widetilde K^{(g)}\|_g^2
&= \|K\|_g^2
   - \frac{2}{3}(\operatorname{tr}_g K)\sum_{i=0}^2\frac{K_{ii}}{g_i}
   + \frac{1}{9}(\operatorname{tr}_g K)^2\sum_{i=0}^2 1 \\
&= \|K\|_g^2 - \frac{1}{3}(\operatorname{tr}_g K)^2.
\end{aligned}
$$
Subtracting $\frac{2}{3}(\operatorname{tr}_g K)^2$ yields the diagonal-metric decomposition. In Lean, the proof expands the finite sums, clears denominators using $g_i g_j$ and $g_0 g_1 g_2$, and closes by polynomial normalization. $\square$

**Theorem `shearNormDiag_nonneg`.**
If $g_i>0$ for all $i$, then
$$
0\le \|\widetilde K^{(g)}\|_g^2.
$$
*Proof and comment.* Since the spatial weave metric is strictly positive-definite ($g_i > 0$), every summand $(\widetilde K^{(g)}_{ij})^2 / (g_i g_j)$ is a nonnegative square divided by a strictly positive product $g_i g_j$. $\square$

**Theorem `monopoleKinetic_nonpos`.**
For every $K_{\mathrm{tr}}\in\mathbb R$,
$$
-\frac23\,K_{\mathrm{tr}}^2\le0.
$$
*Proof and comment.* Immediate from $K_{\mathrm{tr}}^2 \ge 0$. $\square$

*Structural consequence.* Substituting `adm_kinetic_multipole_split_diag` into the ADM Hamiltonian constraint ($R^{(3)} + K^2 - K_{ij}K^{ij} = 16\pi G\rho + 2\Lambda$) flips the signs to
$$
R^{(3)} + \frac{2}{3}K^2 = \|\widetilde K^{(g)}\|_g^2 + 16\pi G\rho + 2\Lambda.
$$
Thus the $\ell = 0$ expansion squared $+\frac{2}{3}K^2$ balances the positive matter energy density $\rho$, cell-creation constant $\Lambda$, and positive-definite $\ell = 1, 2$ shear energy $\|\widetilde K^{(g)}\|_g^2$. This exact inequality powers both the closed flat expansion theorem of Part 07 (`WavetimeP2.closedFlatMatterMustExpand`) and the anisotropic Kasner constraint of Part 08 (`WavetimeP2.bianchiI_kasner_constraint`, `WavetimeP2.bianchiI_shear_evolution_from_euler_lagrange`).

---

## 2.3 ADM Tick Variation and the Hamiltonian Constraint

Because the extrinsic curvature $K_{ij} = \frac{1}{2\tau}(\dot{\gamma}_{ij} - \nabla_i\beta_j - \nabla_j\beta_i) =: \frac{1}{2\tau}E_{ij}$ scales inversely with the local tick rate $\tau$ (with the metric velocity/Lie-derivative tensor $E_{ij}$ strictly independent of $\tau$), the kinetic term $\tau(K_{ij}K^{ij} - K^2) = \frac{1}{4\tau}(E_{ij}E^{ij} - E^2)$ scales as $\tau^{-1}$, whereas the spatial curvature, cosmological, and matter terms scale linearly as $\tau$. That opposite $\tau$-scaling turns the local tick rate into a non-dynamical Lagrange multiplier whose stationarity condition generates the Hamiltonian constraint directly.

**Declaration `admLagrangian`.**
For scalar variables $(\sqrt\gamma,G,R,\Lambda,\rho,E_{ij}E^{ij},E^2,\tau)$,
$$
L(\tau)
:=
\frac{\sqrt\gamma}{16\pi G}
\left[
\frac{1}{4\tau}\bigl(E_{ij}E^{ij}-E^2\bigr)
+\tau\bigl(R-2\Lambda\bigr)
\right]
-\tau\sqrt\gamma\,\rho.
$$
*Comment.* This is the ADM Lagrangian density as a function of the tick $\tau$, with $K_{ij}=E_{ij}/(2\tau)$ and $E_{ij}$ taken to be $\tau$-independent. Here $E := \gamma^{ij}E_{ij}$ and $E_{ij}E^{ij} := \gamma^{ik}\gamma^{j\ell}E_{ij}E_{k\ell}$, so $(E_{ij}E^{ij} - E^2)/(4\tau^2) = K_{ij}K^{ij} - K^2$.

**Theorem `admLagrangian_hasDerivAt`.**
If $\tau\neq0$, then
$$
\frac{d}{d\tau}L(\tau)
=
\frac{\sqrt\gamma}{16\pi G}
\left(
-\frac{E_{ij}E^{ij}-E^2}{4\tau^2}
+R-2\Lambda
\right)
-\sqrt\gamma\,\rho.
$$
*Proof and comment.* Applying the elementary derivatives $\frac{d}{d\tau}(A/\tau) = -A/\tau^2$ (with $A = (E_{ij}E^{ij}-E^2)/4$) and $\frac{d}{d\tau}(\tau) = 1$ to the $1/\tau$, $\tau$, and $\tau\rho$ terms yields the stated exact `HasDerivAt` certificate. Notice how differentiating $\tau^{-1}$ reverses the sign in front of the kinetic invariant $K_{ij}K^{ij} - K^2$. $\square$

**Theorem `adm_hamiltonian_from_tick_variation`.**
Assume $\tau\neq0$, $\sqrt\gamma\neq0$, and $G\neq0$. Then
$$
\left.\frac{d}{d\tau}L(\tau)\right|_{\tau}
=0
\iff
R-\frac{E_{ij}E^{ij}-E^2}{4\tau^2}
=
16\pi G\,\rho+2\Lambda.
$$
*Proof and comment.* By uniqueness of the derivative (`admLagrangian_hasDerivAt`), the condition `HasDerivAt L 0 τ` holds if and only if
$$
\frac{\sqrt\gamma}{16\pi G}\left(-\frac{E_{ij}E^{ij}-E^2}{4\tau^2} + R - 2\Lambda\right) - \sqrt\gamma\,\rho = 0.
$$
Since $\sqrt\gamma \neq 0$, $G \neq 0$, and $\pi \neq 0$, dividing by $\sqrt\gamma / (16\pi G)$ and moving $2\Lambda + 16\pi G\rho$ to the right-hand side gives the exact equivalence. Since $K_{ij}K^{ij}-K^2=(E_{ij}E^{ij}-E^2)/(4\tau^2)$, the right-hand equation is the Hamiltonian constraint
$$
R+K^2-K_{ij}K^{ij}=16\pi G\,\rho+2\Lambda.
$$
Thus stationarity of the tick action is equivalent to the ADM Hamiltonian constraint—without introducing any time-coordinate component $G_{00}$ of a 4D Einstein tensor. Notice also the physical requirement $\tau \neq 0$: in Wavetime's nonnegative mass-cost regime, $\tau(m) = (1+m)^{-1} > 0$ holds everywhere, and the UV-floored Branch G regulator of Part 05 (`WavetimeP2.branchG_uvFloored_pos_everywhere`) preserves $\tau > 0$ even across horizons. $\square$

---

## 2.4 Momentum Constraint from Shift Variation

In continuum ADM gravity, varying the shift vector $\beta^i$ shifts $E_{ij} = \dot{\gamma}_{ij} - \nabla_i\beta_j - \nabla_j\beta_i$ by $\delta E_{ij} = -(\nabla_i\delta\beta_j + \nabla_j\delta\beta_i)$, pairing the variation against the symmetric canonical momentum density $\pi^{ij} := \sqrt{\gamma}(K^{ij} - \gamma^{ij}K)$:
$$
\delta_\beta S_{\mathrm{grav}}
= -\frac{1}{16\pi G}\int d^3x\,\pi^{ij}\bigl(\nabla_i\delta\beta_j + \nabla_j\delta\beta_i\bigr)
= \frac{1}{8\pi G}\int d^3x\,\bigl(\nabla_i\pi^{ij}\bigr)\delta\beta_j,
$$
where the boundary term vanishes either by asymptotic falloff or by compactness. On a finite closed 3D weave (such as the periodic torus $T^3$ or the twisted hexagonal 3-torus $E_5$ of Part 07), spatial shifts act as genuine bijections $\sigma_i : G \simeq G$ on the finite patch set $G$, and summation by parts kills every boundary contribution identically (mirroring `WavetimeP2.closedWeaveLaplacian_sum_zero` in Part 07).

**Theorem `sum_by_parts_equiv`.**
Let $G$ be a finite type, let $\sigma:G\simeq G$ be a bijection, and let $f,g:G\to\mathbb R$. Then
$$
\sum_{x\in G} f(x)\bigl(g(\sigma x)-g(x)\bigr)
=
\sum_{x\in G}\bigl(f(\sigma^{-1}x)-f(x)\bigr)g(x).
$$
*Proof and comment.* Expanding the left-hand side into two finite sums and reindexing the first sum via the bijection $y = \sigma x$ (so $x = \sigma^{-1}y$) gives
$$
\sum_{x\in G} f(x)g(\sigma x) - \sum_{x\in G} f(x)g(x)
= \sum_{y\in G} f(\sigma^{-1}y)g(y) - \sum_{x\in G} f(x)g(x)
= \sum_{x\in G}\bigl(f(\sigma^{-1}x) - f(x)\bigr)g(x).
$$
No boundary terms survive because $\sigma$ is a bijection of the finite domain $G$. Notice that the operator $f \mapsto f(\sigma^{-1}x) - f(x)$ is the negative adjoint (backward difference) of the forward difference $g \mapsto g(\sigma x) - g(x)$. $\square$

**Declaration `momVariation`.**
For a shift derivative data set $\sigma=(\sigma_i)_{i=0}^2$ with each $\sigma_i:G\simeq G$ and a symmetric momentum density $\pi_{ij}(x)$,
$$
\begin{aligned}
\operatorname{momVar}(\delta\beta)
:={}&\sum_{i,j=0}^2\sum_{x\in G}\pi_{ij}(x)\\
&\qquad\cdot
\Bigl[
\bigl(\delta\beta_j(\sigma_i x)-\delta\beta_j(x)\bigr)
+\bigl(\delta\beta_i(\sigma_j x)-\delta\beta_i(x)\bigr)
\Bigr].
\end{aligned}
$$
*(Note on sign convention: writing the coefficient of $\operatorname{momVar}(\delta\beta)$ as $+\frac{1}{16\pi G_0}$ absorbs the sign of $\delta E_{ij} = -(\nabla_i\delta\beta_j + \nabla_j\delta\beta_i)$ and the adjoint minus sign of the backward difference into the definition of $\pi_{ij}$ and $J_j$, yielding the exact positive relation $\operatorname{div}\pi = 8\pi G_0 J$.)*

**Declaration `divPi`.**
$$
(\operatorname{div}\pi)_{ij}(x)
:=
\pi_{ij}(\sigma_i^{-1}x)-\pi_{ij}(x).
$$
In the continuum limit along a lattice direction $e_i$ of spacing $h$, dividing by $h$ recovers $-\partial_i\pi_{ij}(x)$ (with the sign matched to `momVariation` above).

**Theorem `momVariation_eq_two_div`.**
If $\pi_{ij}(x)=\pi_{ji}(x)$ for all $i,j,x$, then
$$
\operatorname{momVar}(\delta\beta)
=
2\sum_{x\in G}\sum_{j=0}^2
\left(\sum_{i=0}^2(\operatorname{div}\pi)_{ij}(x)\right)
\delta\beta_j(x).
$$
*Proof and comment.* Split `momVariation` into two triple sums over $(i, j, x)$. In the second sum, relabel $i \leftrightarrow j$ and invoke symmetry $\pi_{ji}(x) = \pi_{ij}(x)$ to prove it equals the first sum identically, producing a factor of $2$. Applying `sum_by_parts_equiv` to $\sigma_i$ for each fixed $(i, j)$ converts $\delta\beta_j(\sigma_i x) - \delta\beta_j(x)$ into $(\operatorname{div}\pi)_{ij}(x)\delta\beta_j(x)$; reordering the finite sums via Fubini's rule and factoring out $\delta\beta_j(x)$ yields the result. $\square$

**Theorem `adm_momentum_from_shift_variation`.**
Assume $G_0\neq0$. Then, for every shift variation $\delta\beta$,
$$
\frac{1}{16\pi G_0}\operatorname{momVar}(\delta\beta)
-\sum_{x\in G}\sum_{j=0}^2 J_j(x)\delta\beta_j(x)=0
$$
holds if and only if
$$
\sum_{i=0}^2(\operatorname{div}\pi)_{ij}(x)
=
8\pi G_0\,J_j(x)
\qquad\text{for every }j,x.
$$
*Proof and comment.* For the forward implication, fix any index $j_0 \in I$ and patch $x_0 \in G$ and choose the localized Kronecker-delta test variation $\delta\beta_j(x) = \delta_{j j_0}\delta_{x x_0}$. By `momVariation_eq_two_div`, the variational equation collapses to
$$
\frac{2}{16\pi G_0}\sum_{i=0}^2(\operatorname{div}\pi)_{i j_0}(x_0) - J_{j_0}(x_0) = 0,
$$
which simplifies (since $G_0 \neq 0$ and $\pi \neq 0$) to $\sum_i(\operatorname{div}\pi)_{i j_0}(x_0) = 8\pi G_0 J_{j_0}(x_0)$. Conversely, substituting the pointwise constraint into `momVariation_eq_two_div` cancels $\frac{2}{16\pi G_0}\cdot 8\pi G_0 = 1$ identically against the matter-current term for every $\delta\beta$. This is the discrete momentum constraint
$$
\nabla_i\bigl(K^{ij}-\gamma^{ij}K\bigr)=8\pi G\,J^j
$$
in exact summation-by-parts form. (Note that the factor of $2$ from symmetrizing $\nabla_i\beta_j + \nabla_j\beta_i$ cancels the factor of $16$ in $(16\pi G)^{-1}$ to yield the exact Einstein coupling $8\pi G$.) On the continuum side, Part 08 verifies the explicit $\ell = 1$ Bowen–York spin solution of this constraint (`WavetimeP2.bowenYorkK_divergence_free`). $\square$

---

## 2.5 FRW Reduction

We now specialize the ADM action and Hamiltonian constraint of §§2.2–2.3 to a spatially flat, homogeneous, isotropic Friedmann–Robertson–Walker (FRW) weave with metric $\gamma_{ij} = a^2\delta_{ij}$ ($a \neq 0$, so $g_i = a^2$, $\sqrt{\gamma} = a^3$, $R^{(3)} = 0$, $\beta^i = 0$). Writing $H = \dot{a}/a$ (at unit tick $\tau = 1$), the time derivative is $\dot{\gamma}_{ij} = 2a\dot{a}\delta_{ij} = 2Ha^2\delta_{ij}$, giving extrinsic curvature $K_{ij} = -\frac{1}{2\tau}\dot{\gamma}_{ij} = -(a\dot{a}/\tau)\delta_{ij}$ (matching Paper 1's cosmology convention; cf. Nelson, 2026c, §8.2, closing Paper 1 §9.2 item 5 for homogeneous FRW dynamics).

**Declaration `frwKij`.**
$$
K_{ij}:=-H\,a^2\,\delta_{ij}.
$$
*Comment.* This is the extrinsic curvature of the flat FRW slice with scale factor $a$ and Hubble rate $H$, in the convention $K_{ij}=-H\gamma_{ij}=-Ha^2\delta_{ij}$. (The overall minus sign follows the standard ADM convention $K_{ij} = -\frac{1}{2\tau}\dot{\gamma}_{ij}$, so that expanding space $H > 0$ corresponds to negative trace $K = -3H < 0$; since only $K^2$ and $K_{ij}K^{ij}$ enter the Hamiltonian constraint, the sign cancels out.)

**Theorem `frw_friedmann_from_adm_variation`.**
For $a\neq0$,
$$
0+(\operatorname{tr}_g K)^2-\|K\|_g^2
=
16\pi G\,\rho+2\Lambda,
\qquad g_i=a^2,
$$
is equivalent to
$$
H^2=\frac{8\pi G\,\rho}{3}+\frac{\Lambda}{3}.
$$
*Proof and comment.* Computing the diagonal-metric trace and norm for $g_i = a^2 \neq 0$,
$$
\operatorname{tr}_g K = \sum_{i=0}^2 \frac{-H a^2}{a^2} = -3H,
\qquad
\|K\|_g^2 = \sum_{i=0}^2 \frac{(-H a^2)^2}{a^4} = 3H^2.
$$
Thus the left-hand side of the flat Hamiltonian constraint ($R^{(3)} = 0$) evaluates to $9H^2 - 3H^2 = 6H^2$ (matching the $\ell = 0$ coefficient $\frac{2}{3}K^2 = \frac{2}{3}(-3H)^2 = 6H^2$ from `adm_kinetic_multipole_split_diag`, since $\widetilde K^{(g)}_{ij} = 0$ identically). Dividing $6H^2 = 16\pi G\rho + 2\Lambda$ by $6$ gives the exact Friedmann equation with the cosmological constant (directly deriving `Wavetime.weaveScaleFactor_friedmann_eq` from the ADM action). $\square$

**Declaration `frwLagrangian`.**
$$
L(a,\dot a,\tau)
:=
\frac{1}{16\pi G}
\left(
-6a\frac{\dot a^2}{\tau}
-2\Lambda\tau a^3
\right).
$$
*Derivation from `admLagrangian`.* Setting $E_{ij} = -2a\dot{a}\delta_{ij}$ and $g_i = a^2$ gives $E_{ij}E^{ij} = 3(2a\dot{a})^2/a^4 = 12\dot{a}^2/a^2$ and $E = -6\dot{a}/a$, so $E_{ij}E^{ij} - E^2 = -24\dot{a}^2/a^2$. Substituting $\sqrt{\gamma} = a^3$ and $R^{(3)} = 0$ into the gravitational part of `admLagrangian` yields
$$
\frac{a^3}{16\pi G}\left[\frac{1}{4\tau}\left(-\frac{24\dot{a}^2}{a^2}\right) - 2\Lambda\tau\right]
= \frac{1}{16\pi G}\left(-6a\frac{\dot{a}^2}{\tau} - 2\Lambda\tau a^3\right),
$$
matching `frwLagrangian` exactly (the minisuperspace Einstein–Hilbert Lagrangian).

**Theorem `frwLagrangian_hasDerivAt_a`.**
For $G\neq0$ and $\tau\neq0$,
$$
\frac{\partial L}{\partial a}
=
\frac{1}{16\pi G}
\left(
-\frac{6\dot a^2}{\tau}
-6\Lambda\tau a^2
\right).
$$

**Theorem `frwLagrangian_hasDerivAt_adot`.**
For $G\neq0$ and $\tau\neq0$,
$$
\frac{\partial L}{\partial \dot a}
=
\frac{1}{16\pi G}
\left(
-\frac{12a\dot a}{\tau}
\right).
$$

**Theorem `frwLagrangian_euler_lagrange_pieces`.**
For $G\neq0$, put $v=\dot a$ and evaluate at $\tau=1$. Then
$$
\left.\frac{\partial L}{\partial a}\right|_{\tau=1}
=
\frac{1}{16\pi G}\bigl(-6v^2-6\Lambda a^2\bigr),
$$
$$
\left.\frac{\partial L}{\partial v}\right|_{\tau=1}
=
\frac{1}{16\pi G}\bigl(-12av\bigr).
$$
*Assembly of the Euler–Lagrange equation.* Taking the total tick-derivative of $\partial L/\partial v|_{\tau=1}$ gives $\frac{d}{dt}(-12av) = -12v^2 - 12a\,\mathrm{acc}$, where $\mathrm{acc} = \ddot{a}$. Subtracting $\partial L/\partial a|_{\tau=1}$ produces
$$
\frac{d}{dt}\!\left(\frac{\partial L}{\partial v}\right) - \frac{\partial L}{\partial a}
= \frac{1}{16\pi G}\Bigl[(-12v^2 - 12a\,\mathrm{acc}) - (-6v^2 - 6\Lambda a^2)\Bigr]
= -\frac{6}{16\pi G}(v^2 + 2a\,\mathrm{acc}) + \frac{6\Lambda}{16\pi G}a^2.
$$
For an isotropic perfect-fluid matter Lagrangian $L_m(a) = -\rho(a)a^3$, the adiabatic first law $d(\rho a^3) = -p\,d(a^3) = -3a^2 p\,da$ gives $\partial L_m/\partial a = +3a^2 p$, so the full Euler–Lagrange equation $\frac{d}{dt}(\partial L/\partial v) - \partial L/\partial a - \partial L_m/\partial a = 0$ reproduces the exact hypothesis `hEL` of the theorem below.

**Theorem `frw_accel_from_euler_lagrange`.**
Assume $G>0$, $a>0$, the Friedmann relation
$$
\frac{v^2}{a^2}
=
\frac{8\pi G\rho}{3}+\frac{\Lambda}{3},
$$
and the Euler–Lagrange condition
$$
-\frac{6}{16\pi G}\bigl(v^2+2a\,\mathrm{acc}\bigr)
+\frac{6\Lambda}{16\pi G}a^2
-3a^2p
=0.
$$
Then
$$
\frac{\mathrm{acc}}{a}
=
\frac{\Lambda}{3}
-\frac{4\pi G}{3}(\rho+3p).
$$
*Proof and comment.* Dividing `hEL` by $a^2$ and multiplying by $16\pi G/6 = 8\pi G/3$ yields
$$
\frac{v^2}{a^2} + 2\frac{\mathrm{acc}}{a} = \Lambda - 8\pi G p.
$$
Substituting the Friedmann relation for $v^2/a^2$ gives
$$
2\frac{\mathrm{acc}}{a}
= \left(\Lambda - \frac{\Lambda}{3}\right) - \frac{8\pi G}{3}\rho - 8\pi G p
= \frac{2\Lambda}{3} - \frac{8\pi G}{3}(\rho + 3p),
$$
and dividing by $2$ recovers the exact Raychaudhuri acceleration equation $\ddot{a}/a = \Lambda/3 - (4\pi G/3)(\rho + 3p)$ (`Wavetime.weaveAccel` in Paper 1, §8.2; in the inhomogeneous patch-averaging setting of Part 04, `WavetimeP2.buchert_backreaction_with_shear` extends this to include variance and $\ell = 2$ shear backreaction). Note that for vacuum cell creation ($\rho = \rho_{\mathrm{cell}}, p = -\rho_{\mathrm{cell}}$, `Wavetime.monopoleCell_eos_neg_one`, `WavetimeP2.mitosis_chemicalPotential_eos_neg_one`), $\rho + 3p = -2\rho_{\mathrm{cell}}$, giving positive acceleration $+\frac{8\pi G}{3}\rho_{\mathrm{cell}}$. $\square$

---

## 2.6 TT Wave-Action Reduction

We now linearize the ADM action around flat 3D weavespace ($\gamma_{ij} = \delta_{ij} + h_{ij}$, $\tau = 1$, $\beta^i = 0$, $\rho = 0$, $\Lambda = 0$) for a transverse-traceless (TT) gravitational wave propagating along the $z$-axis ($x_2$). Recall from Paper 1 (`Wavetime.tt_at_z_decompose`; Nelson, 2026c, §3.4) that every symmetric, traceless, $z$-transverse $3\times 3$ matrix decomposes uniquely into the two spin-2 polarizations $h_+$ and $h_\times$.

**Declaration `ttH`.**
For polarizations $h_+,h_\times$, the transverse-traceless matrix is
$$
h_{ij}
:=
\begin{pmatrix}
h_+ & h_\times & 0\\
h_\times & -h_+ & 0\\
0 & 0 & 0
\end{pmatrix}.
$$
Equivalently, in components,
$$
h_{00}=h_+,\qquad h_{11}=-h_+,\qquad h_{01}=h_{10}=h_\times,
$$
all other entries vanish. Note that $h_{ij}$ is manifestly symmetric ($h_{ij} = h_{ji}$).

**Theorem `ttH_trace_zero`.**
$$
\sum_{i=0}^2 h_{ii}=h_+-h_+=0.
$$
*Comment.* Because $K_{ij} = \frac{1}{2}\dot{h}_{ij}$ inherits tracelessness ($K = 0$), the negative-sign $\ell = 0$ monopole kinetic term $-\frac{2}{3}K^2$ in `adm_kinetic_multipole_split` vanishes identically; pure TT waves live entirely in the positive-definite $\ell = 2$ shear sector.

**Theorem `ttH_transverse`.**
$$
h_{i2}=0\qquad\text{for every }i\in I.
$$
Thus $h_{ij}$ is transverse in the $z$-direction (and by symmetry $h_{2i} = 0$ as well, ensuring $\partial_i h_{ij} = 0$ for any plane wave depending only on $z = x_2$).

**Theorem `tt_kinetic_contraction`.**
If $K_{ij}=\frac12 h_{ij}(\dot h_+,\dot h_\times)$, then
$$
\sum_{i,j=0}^2 K_{ij}^2
=
\frac12\bigl(\dot h_+^2+\dot h_\times^2\bigr).
$$
*Proof and comment.* Expanding the nine matrix entries of `ttH` gives $\sum_{i,j} h_{ij}^2 = h_+^2 + (-h_+)^2 + h_\times^2 + h_\times^2 = 2(h_+^2 + h_\times^2)$. Multiplying by $(1/2)^2 = 1/4$ yields $\frac{1}{2}(\dot{h}_+^2 + \dot{h}_\times^2)$. $\square$

**Theorem `tt_gradient_contraction`.**
For spatial derivatives $h_{+z},h_{\times z}$,
$$
\frac14\sum_{i,j=0}^2 \bigl(h_{ij}(h_{+z},h_{\times z})\bigr)^2
=
\frac12\bigl(h_{+z}^2+h_{\times z}^2\bigr).
$$
*Proof and comment.* By the same Frobenius norm identity $\sum_{i,j} h_{ij}(h_{+z}, h_{\times z})^2 = 2(h_{+z}^2 + h_{\times z}^2)$, multiplying by $1/4$ yields $\frac{1}{2}(h_{+z}^2 + h_{\times z}^2)$. (Recall that in linearized General Relativity, expanding $\sqrt{\gamma}\,R^{(3)}$ to quadratic order in a $z$-propagating TT mode $\gamma_{ij} = \delta_{ij} + h_{ij}^{\mathrm{TT}}(z)$ yields $-\frac{1}{4}\sum_{i,j}(\partial_z h_{ij})^2 + \partial_z^2(h_+^2 + h_\times^2)$; integrating over a closed or asymptotically flat 3-slice drops the exact total derivative and leaves $-\frac{1}{4}\int\sum_{i,j}(\partial_z h_{ij})^2\,d^3x$.) $\square$

**Theorem `tt_wave_action_from_adm_linearization`.**
$$
\begin{aligned}
&\sum_{i,j=0}^2
\left(\frac12 ttH(\dot h_+,\dot h_\times)_{ij}\right)^2
-\frac14\sum_{i,j=0}^2 ttH(h_{+z},h_{\times z})_{ij}^2\\
&\qquad=
\frac12\bigl(\dot h_+^2+\dot h_\times^2\bigr)
-\frac12\bigl(h_{+z}^2+h_{\times z}^2\bigr).
\end{aligned}
$$
*Comment.* Therefore the quadratic ADM action of a TT mode reduces to the spin-2 wave action
$$
\frac{1}{16\pi G}
\left[
\frac12(\dot h_+^2+\dot h_\times^2)
-\frac12(h_{+z}^2+h_{\times z}^2)
\right].
$$
This recovers Paper 1's exact adopted spin-2 action density (`Wavetime.ttActionDensity`; Nelson, 2026c, §6.4) directly from the linearized 3D ADM weave action—fixing the universal stiffness $1/(16\pi G)$ that drives both gravitational-wave propagation at speed $c = 1$ and the horizon shear viscosity ratio $\eta/s = 1/(4\pi)$ (`Wavetime.etaOverS_from_stress`). It also directly answers Paper 1's scalar shear no-go theorem (`Wavetime.no_tick_observable_is_shear_response`): the spin-2 wave sector arises from the traceless $\ell = 2$ metric perturbation $h_{ij}^{\mathrm{TT}}$, never from the scalar tick $\tau$.

Figure 3 displays the ADM multipole kinetic split and the variational reductions that recover the Hamiltonian constraint, momentum constraint, and spin-2 wave action.

---

![](figures/fig03_adm_multipole_kinetics.pdf)

*Figure 3: Three-dimensional ADM multipole kinetics and variational reductions (`WavetimeP2/Part02.lean`). (a) Signature split of $\mathcal{K}_{\mathrm{ADM}}=\|\tilde{K}\|^2-\frac{2}{3}K^2$ separating the negative-definite monopole expansion cone from the positive-definite traceless shear cone. (b) Schematic of tick ($\delta/\delta\tau$) and shift ($\delta/\delta\beta^i$) variations yielding the Hamiltonian/momentum constraints and their FRW and spin-2 TT wave-action reductions.*

## 2.7 Theta Functions and the Round-Sphere Heat Trace

To derive both the cell-creation ground energy $\rho_{\mathrm{cell}}$ and the 3D Einstein–Hilbert curvature stiffness $1/(16\pi G)$ from a single spectral object on the weave, we examine the short-tick heat trace $\operatorname{Tr}(e^{-\varepsilon\Delta_\gamma})$ of the Laplace–Beltrami operator (the continuum limit of `Wavetime.massCostDiffuseStep`). On a closed 3-manifold $(\mathcal{M}^3, \gamma)$ of volume $\operatorname{Vol}(\mathcal{M}^3)$, the Seeley–DeWitt (Minakshisundaram–Pleijel) asymptotic expansion reads (Minakshisundaram and Pleijel, 1949; Seeley, 1967; Vassilevich, 2003):
$$
\frac{(4\pi\varepsilon)^{3/2}}{\operatorname{Vol}(\mathcal{M}^3)}\,\operatorname{Tr}\!\left(e^{-\varepsilon\Delta_\gamma}\right)
\;\sim\;
a_0 + a_1\,\varepsilon + a_2\,\varepsilon^2 + O(\varepsilon^3)
\qquad (\varepsilon \downarrow 0),
$$
with universal geometric coefficients $a_0 = 1$, $a_1 = R^{(3)}/6$, and $a_2 = \frac{1}{360}\bigl(5R^2 - 2R_{ij}R^{ij} + 2R_{ijk\ell}R^{ijk\ell} + 12\Delta R\bigr)$ (averaged over $\mathcal{M}^3$).

To give a completely **unconditional, self-contained Lean 4 proof** without appealing to general Riemannian parametrix machinery, `Part02.lean` treats the round 3-sphere $S^3(r)$ of radius $r > 0$ (Berger, Gauduchon, and Mazet, 1971), which has:
- volume $\operatorname{Vol}(S^3(r)) = 2\pi^2 r^3$,
- constant sectional curvature $K = 1/r^2$, Ricci tensor $R^{(3)}_{ij} = (2/r^2)\gamma_{ij}$, and scalar curvature $R^{(3)} = 6/r^2$ (matching `WavetimeP2.ballVolume_S3_ricciScalar_defect` in Part 03),
- exact Laplace–Beltrami eigenvalues $\lambda_k = k(k+2)/r^2$ ($k = 0, 1, 2, \ldots$) with spherical-harmonic degeneracy $d_k = (k+1)^2$.

The exact Jacobi theta identity converts this spectral sum directly into a manifestly convergent small-$\varepsilon$ expansion with exponentially small remainders.

**Declaration `thetaGauss`.**
$$
\theta(t):=\sum_{n\in\mathbb Z} e^{-\pi t n^2}.
$$

**Declaration `thetaWeighted`.**
$$
\theta_2(t):=\sum_{n\in\mathbb Z} n^2 e^{-\pi t n^2}.
$$

**Theorem `summable_thetaGauss`.**
For $t>0$, the series defining $\theta(t)$ is summable.

**Theorem `summable_thetaWeighted`.**
For $t>0$, the series defining $\theta_2(t)$ is summable.
*(In Lean, both summability proofs appeal directly to Mathlib's `HurwitzKernelBounds.summable_f_int` at weights $0$ and $2$.)*

**Theorem `thetaGauss_hasDerivAt`.**
For $t>0$,
$$
\theta'(t)=-\pi\,\theta_2(t).
$$
*Proof and comment.* On the open half-line $s = (t/2, \infty)$ containing $t$, every term obeys the uniform integrable bound $\lvert -\pi n^2 e^{-\pi y n^2}\rvert \le \pi n^2 e^{-\pi(t/2)n^2}$, which is summable by `summable_thetaWeighted` at $t/2 > 0$. Term-by-term differentiation (`hasDerivAt_tsum_of_isPreconnected`) yields the exact weighted theta sum. $\square$

**Theorem `thetaGauss_symm`.**
For $a>0$,
$$
\theta(a)=a^{-1/2}\theta\!\left(\frac1a\right).
$$
This is the classical Jacobi/Poisson theta functional equation (invoked directly from Mathlib's Poisson-summation theorem `Real.tsum_exp_neg_mul_int_sq`). It swaps the ultraviolet regime ($a \downarrow 0$, slow convergence) for the infrared regime ($1/a \to +\infty$, super-exponential convergence).

**Theorem `thetaWeighted_functional`.**
For $a>0$,
$$
\theta_2(a)
=
\frac{1}{2\pi}\,a^{-3/2}\,\theta\!\left(\frac1a\right)
-a^{-5/2}\,\theta_2\!\left(\frac1a\right).
$$
*Proof and comment.* Differentiate the functional identity $\theta(a) = a^{-1/2}\theta(1/a)$ with respect to $a > 0$ using the product and chain rules together with `thetaGauss_hasDerivAt`:
$$
-\pi\,\theta_2(a)
= -\frac{1}{2}a^{-3/2}\theta(1/a)
  + a^{-1/2}\bigl(-\pi\,\theta_2(1/a)\bigr)\bigl(-a^{-2}\bigr)
= -\frac{1}{2}a^{-3/2}\theta(1/a)
  + \pi\,a^{-5/2}\theta_2(1/a).
$$
Dividing both sides by $-\pi$ yields the stated weighted functional equation. Notice that the two leading powers $a^{-3/2}$ and $a^{-5/2}$ match the exact 3D heat-kernel scaling $(4\pi\varepsilon)^{-3/2}$. $\square$

**Theorem `thetaWeighted_eq_two_mul_tsum_nat`.**
For $c>0$,
$$
\theta_2\!\left(\frac{c}{\pi}\right)
=
2\sum_{n=0}^{\infty}(n+1)^2 e^{-c(n+1)^2}.
$$
*Proof and comment.* The summand $n^2 e^{-c n^2}$ is even in $n \in \mathbb{Z}$ and vanishes at $n = 0$; splitting $\mathbb{Z} = \{0\} \cup \mathbb{N}_+ \cup (-\mathbb{N}_+)$ and shifting $m = n + 1$ gives twice the positive-index sum. $\square$

**Declaration `heatZ3S3`.**
For radius $r$ and heat parameter $\varepsilon$,
$$
Z_{S^3}(r,\varepsilon)
:=
\sum_{k=0}^{\infty}(k+1)^2
\exp\!\left(
-\frac{\varepsilon\,k(k+2)}{r^2}
\right).
$$
*Comment.* This is the heat trace $\operatorname{Tr}(e^{-\varepsilon\Delta_{S^3(r)}})$ of the round $3$-sphere of radius $r$. The $(k+1)^2$ multiplicity is the dimension of the space of spherical harmonics of degree $k$ on $S^3$ (the difference $\binom{k+3}{3} - \binom{k+1}{3} = (k+1)^2$ of homogeneous harmonic polynomials of degree $k$ in $\mathbb{R}^4$).

**Theorem `heatZ3S3_spectral_identity`.**
For $r\neq0$ and $\varepsilon>0$,
$$
Z_{S^3}(r,\varepsilon)
=
\frac12 e^{\varepsilon/r^2}\,
\theta_2\!\left(\frac{\varepsilon}{\pi r^2}\right).
$$
*Proof and comment.* Completing the square in the eigenvalue exponent gives $k(k+2) = (k+1)^2 - 1$, so
$$
\exp\!\left(-\frac{\varepsilon k(k+2)}{r^2}\right)
= e^{\varepsilon/r^2}\exp\!\left(-\frac{\varepsilon}{r^2}(k+1)^2\right).
$$
Factoring $e^{\varepsilon/r^2}$ outside the series and applying `thetaWeighted_eq_two_mul_tsum_nat` with $c = \varepsilon/r^2 > 0$ yields the exact identity. $\square$

**Theorem `thetaGauss_eq_one_add_two_mul_tsum_nat`.**
For $c>0$,
$$
\theta\!\left(\frac{c}{\pi}\right)
=
1+2\sum_{n=0}^{\infty}e^{-c(n+1)^2}.
$$
*Proof.* As above, $e^{-c n^2}$ is even in $n \in \mathbb{Z}$ with $n = 0$ term equal to $1$. $\square$

---

## 2.8 Exponential Decay Bounds for Theta Functions

To rigorously send $\varepsilon \downarrow 0$ (i.e., $t = \pi r^2/\varepsilon \to +\infty$) and kill all $\varepsilon^{-1}$ and $\varepsilon^{-2}$ prefactors in the $a_1$ and $a_2$ difference quotients, we replace the super-exponential Gaussian tails $e^{-\pi t (n+1)^2}$ with explicit geometric majorants using $(n+1)^2 \ge n+1$.

**Declaration `thetaDecayC`.**
$$
C_\theta:=\frac{2\bigl(1+e^{-\pi}\bigr)}{\bigl(1-e^{-\pi}\bigr)^3}.
$$

**Theorem `thetaWeighted_le_decay`.**
For $t\ge1$,
$$
\theta_2(t)\le C_\theta\,e^{-\pi t}.
$$
*Proof and comment.* Writing $q = e^{-\pi t} \in (0, e^{-\pi}] \subset (0, 1)$, the inequality $(n+1)^2 \ge n+1$ for $n \in \mathbb{N}$ implies $e^{-\pi t(n+1)^2} \le q^{n+1}$. Therefore,
$$
\sum_{n=0}^\infty (n+1)^2 e^{-\pi t(n+1)^2}
\le \sum_{n=0}^\infty (n+1)^2 q^{n+1}
= \frac{q(1+q)}{(1-q)^3},
$$
where the closed-form geometric evaluation follows from applying $(q\frac{d}{dq})^2$ to $\sum_{m=0}^\infty q^m = (1-q)^{-1}$ (in Lean, via Mathlib's Stirling-number formula `tsum_pow_mul_geometric_of_norm_lt_one`). Since $q \le q_0 := e^{-\pi} < 1$, we have $1 + q \le 1 + q_0$ and $(1-q)^{-3} \le (1-q_0)^{-3}$, so multiplying by $2$ yields $\theta_2(t) \le C_\theta\,q = C_\theta e^{-\pi t}$. $\square$

**Theorem `thetaGauss_ge_one`.**
For $t>0$,
$$
1\le \theta(t).
$$
*Comment.* The $n=0$ term equals $1$ and all remaining terms in `thetaGauss_eq_one_add_two_mul_tsum_nat` are nonnegative.

**Theorem `thetaGauss_le_one_add`.**
For $t\ge1$,
$$
\theta(t)
\le
1+2\,\frac{e^{-\pi t}}{1-e^{-\pi t}}.
$$
*Proof.* With $q = e^{-\pi t} < 1$, bounding $e^{-\pi t(n+1)^2} \le q^{n+1}$ yields $\sum_{n=0}^\infty q^{n+1} = q/(1-q)$. $\square$

**Theorem `tendsto_thetaGauss_atTop`.**
$$
\lim_{t\to+\infty}\theta(t)=1.
$$
*Comment.* The two preceding bounds squeeze $\theta(t)$ between $1$ and $1 + 2e^{-\pi t}/(1-e^{-\pi t}) \to 1$.

**Theorem `thetaWeighted_nonneg`.**
$$
\theta_2(t)\ge0\qquad\text{for all }t\in\mathbb R.
$$

**Theorem `tendsto_thetaWeighted_atTop`.**
$$
\lim_{t\to+\infty}\theta_2(t)=0.
$$
*Comment.* Combine `thetaWeighted_nonneg` with `thetaWeighted_le_decay` ($\theta_2(t) \le C_\theta e^{-\pi t} \to 0$ for $t \ge 1$).

**Theorem `tendsto_div_r2_nhdsGT_zero`.**
For $r>0$,
$$
\lim_{\varepsilon\downarrow0}\frac{\varepsilon}{r^2}=0,
\qquad\text{with positivity preserved for }\varepsilon>0.
$$

**Theorem `tendsto_exp_div_r2_sub_one_div`.**
For $r>0$,
$$
\lim_{\varepsilon\downarrow0}
\frac{e^{\varepsilon/r^2}-1}{\varepsilon}
=
\frac{1}{r^2}.
$$
*Comment.* Writing $\frac{e^{\varepsilon/r^2}-1}{\varepsilon} = \frac{e^{\varepsilon/r^2}-1}{\varepsilon/r^2}\cdot\frac{1}{r^2}$ and substituting $x = \varepsilon/r^2 \downarrow 0$ reduces the limit directly to $\exp'(0) = 1$.

**Declaration `thetaGaussDecayC`.**
$$
C_{\theta,0}:=\frac{2}{1-e^{-\pi}}.
$$

**Theorem `thetaGauss_sub_one_le_decay`.**
For $t\ge1$,
$$
\theta(t)-1\le C_{\theta,0}\,e^{-\pi t}.
$$
*Proof.* From `thetaGauss_le_one_add`, $\theta(t) - 1 \le 2q/(1-q) \le 2q/(1-e^{-\pi}) = C_{\theta,0}\,e^{-\pi t}$ since $q = e^{-\pi t} \le e^{-\pi} < 1$. $\square$

**Theorem `tendsto_t_mul_thetaWeighted`.**
$$
\lim_{t\to+\infty}t\,\theta_2(t)=0.
$$

**Theorem `tendsto_t2_mul_thetaWeighted`.**
$$
\lim_{t\to+\infty}t^2\,\theta_2(t)=0.
$$
*Comment.* Both limits follow by squeezing against $C_\theta t^m e^{-\pi t} \to 0$ for $m = 1, 2$ (`tendsto_rpow_mul_exp_neg_mul_atTop_nhds_zero`).

---

## 2.9 Heat-Kernel Coefficients on the Round 3-Sphere

Substituting the spectral identity and weighted theta functional equation into the local heat-kernel normalization $(4\pi\varepsilon)^{3/2}/\operatorname{Vol}(S^3(r))$ isolates the entire perturbative expansion inside the single prefactor $e^{\varepsilon/r^2}$, with all non-perturbative wrapping corrections suppressed exponentially like $e^{-\pi^2 r^2/\varepsilon}$.

**Private lemma `heat_coef1`.**
For $r>0$ and $\varepsilon>0$,
$$
\frac{(4\pi\varepsilon)^{3/2}}{2\pi^2r^3}
\cdot
\frac12\cdot\frac{1}{2\pi}
\left(\frac{\varepsilon}{\pi r^2}\right)^{-3/2}
=1.
$$
*Proof and comment.* Combining the two $3/2$-powers gives $\bigl(\frac{4\pi\varepsilon}{\varepsilon/(\pi r^2)}\bigr)^{3/2} = (4\pi^2 r^2)^{3/2} = 8\pi^3 r^3$, which cancels the denominator $(2\pi^2 r^3)(2)(2\pi) = 8\pi^3 r^3$ identically. This is the exact algebraic normalization converting the theta-function representation into the standard local heat-kernel normalization $(4\pi\varepsilon)^{-3/2}$. $\square$

**Private lemma `heat_coef2`.**
For $r>0$ and $\varepsilon>0$,
$$
\frac{(4\pi\varepsilon)^{3/2}}{2\pi^2r^3}
\cdot
\frac12
\left(\frac{\varepsilon}{\pi r^2}\right)^{-5/2}
=
2\pi\,\frac{\pi r^2}{\varepsilon}.
$$
*Proof and comment.* Rewriting $(\varepsilon/(\pi r^2))^{-5/2} = \pi^{5/2} r^5 \varepsilon^{-5/2}$ and $(4\pi\varepsilon)^{3/2} = 8\pi^{3/2}\varepsilon^{3/2}$, the powers combine to $\frac{8\pi^4 r^5 \varepsilon^{-1}}{4\pi^2 r^3} = 2\pi^2 r^2/\varepsilon = 2\pi(\pi r^2/\varepsilon)$. $\square$

**Theorem `heatKernel_scaled_eq`.**
For $r>0$ and $\varepsilon>0$,
$$
\frac{(4\pi\varepsilon)^{3/2}}{2\pi^2r^3}\,Z_{S^3}(r,\varepsilon)
=
e^{\varepsilon/r^2}
\left[
\theta\!\left(\frac{\pi r^2}{\varepsilon}\right)
-
2\pi\,\frac{\pi r^2}{\varepsilon}\,
\theta_2\!\left(\frac{\pi r^2}{\varepsilon}\right)
\right].
$$
*Proof and comment.* Apply `heatZ3S3_spectral_identity`, replace $\theta_2(\varepsilon/(\pi r^2))$ via `thetaWeighted_functional`, and simplify the two prefactors with `heat_coef1` and `heat_coef2`. Remarkably, this is an **exact** identity for all $r > 0, \varepsilon > 0$—not an asymptotic approximation. $\square$

**Theorem `heatKernel3D_S3_seeley_dewitt_a0_a1`.**
For $r>0$,
$$
\lim_{\varepsilon\downarrow0}
\frac{(4\pi\varepsilon)^{3/2}}{2\pi^2r^3}\,Z_{S^3}(r,\varepsilon)
=1,
$$
and
$$
\lim_{\varepsilon\downarrow0}
\frac{
\dfrac{(4\pi\varepsilon)^{3/2}}{2\pi^2r^3}\,Z_{S^3}(r,\varepsilon)-1
}{\varepsilon}
=
\frac{1}{r^2}.
$$
*Proof and comment.* Set $t(\varepsilon) = \pi r^2/\varepsilon$, so $t(\varepsilon) \to +\infty$ as $\varepsilon \downarrow 0$. Let $B(\varepsilon) := \theta(t(\varepsilon)) - 2\pi\,t(\varepsilon)\,\theta_2(t(\varepsilon))$. By `tendsto_thetaGauss_atTop` and `tendsto_t_mul_thetaWeighted`, $B(\varepsilon) \to 1$, while $e^{\varepsilon/r^2} \to 1$; by `heatKernel_scaled_eq`, their product tends to $1$, proving $a_0 = 1$.

For $a_1$, decompose the difference quotient via `heatKernel_scaled_eq` as
$$
\frac{e^{\varepsilon/r^2}B(\varepsilon) - 1}{\varepsilon}
= \frac{e^{\varepsilon/r^2} - 1}{\varepsilon}\,B(\varepsilon)
  + \frac{\theta(t(\varepsilon)) - 1}{\varepsilon}
  - \frac{2\pi\,t(\varepsilon)\,\theta_2(t(\varepsilon))}{\varepsilon}.
$$
The first term tends to $(1/r^2)\cdot 1 = 1/r^2$ by `tendsto_exp_div_r2_sub_one_div`. Using `thetaGauss_sub_one_le_decay` and $1/\varepsilon = t(\varepsilon)/(\pi r^2)$, the second term is squeezed between $0$ and $\frac{C_{\theta,0}}{\pi r^2}\,t(\varepsilon)e^{-\pi t(\varepsilon)} \to 0$. Similarly, the third term equals $\frac{2}{r^2}\,t(\varepsilon)^2\theta_2(t(\varepsilon)) \to 0$ by `tendsto_t2_mul_thetaWeighted`. Hence the limit equals $1/r^2$. These are the unconditional heat-kernel coefficients
$$
a_0=1,\qquad
a_1=\frac{R^{(3)}}{6}=\frac{1}{r^2}
$$
on the round $3$-sphere, where $R^{(3)}=6/r^2$. $\square$

**Lemma `tendsto_exp_sub_one_sub_div_sq`.**
$$
\lim_{x\downarrow0}\frac{e^x-1-x}{x^2}=\frac12.
$$
*Proof and comment.* By the second-order Taylor theorem for $\exp$ at $0$ (`taylor_isLittleO_univ`), $e^x - (1 + x + x^2/2) = o(x^2)$ as $x \to 0$; dividing by $x^2$ and adding $1/2$ yields the stated right-hand limit. $\square$

**Private lemma `tendsto_theta_sub_one_div_eps2`.**
For $r>0$,
$$
\lim_{\varepsilon\downarrow0}
\frac{\theta(\pi r^2/\varepsilon)-1}{\varepsilon^2}
=0.
$$
*Proof.* Using $1/\varepsilon^2 = t(\varepsilon)^2/(\pi^2 r^4)$ and `thetaGauss_sub_one_le_decay`, the quotient is squeezed between $0$ and $\frac{C_{\theta,0}}{\pi^2 r^4}\,t(\varepsilon)^2 e^{-\pi t(\varepsilon)} \to 0$. $\square$

**Private lemma `tendsto_t_thetaWeighted_div_eps2`.**
For $r>0$,
$$
\lim_{\varepsilon\downarrow0}
\frac{2\pi\,(\pi r^2/\varepsilon)\,
\theta_2(\pi r^2/\varepsilon)}{\varepsilon^2}
=0.
$$
*Proof.* Similarly, using `thetaWeighted_le_decay` and $1/\varepsilon^2 = t(\varepsilon)^2/(\pi^2 r^4)$, the quotient is squeezed between $0$ and $\frac{2\pi C_\theta}{\pi^2 r^4}\,t(\varepsilon)^3 e^{-\pi t(\varepsilon)} \to 0$. $\square$

**Theorem `heatKernel3D_S3_seeley_dewitt_a2`.**
For $r>0$,
$$
\lim_{\varepsilon\downarrow0}
\frac{
\dfrac{(4\pi\varepsilon)^{3/2}}{2\pi^2r^3}\,Z_{S^3}(r,\varepsilon)
-1-\dfrac{\varepsilon}{r^2}
}{\varepsilon^2}
=
\frac{1}{2r^4}.
$$
*Proof and comment.* By `heatKernel_scaled_eq`, decompose the second-order quotient as
$$
\frac{e^{\varepsilon/r^2}B(\varepsilon) - 1 - \varepsilon/r^2}{\varepsilon^2}
= \frac{e^{\varepsilon/r^2} - 1 - \varepsilon/r^2}{\varepsilon^2}
  + e^{\varepsilon/r^2}\frac{\theta(t(\varepsilon)) - 1}{\varepsilon^2}
  - e^{\varepsilon/r^2}\frac{2\pi\,t(\varepsilon)\,\theta_2(t(\varepsilon))}{\varepsilon^2}.
$$
The second and third terms tend to $1\cdot 0 = 0$ by `tendsto_theta_sub_one_div_eps2` and `tendsto_t_thetaWeighted_div_eps2`, while setting $x = \varepsilon/r^2$ in `tendsto_exp_sub_one_sub_div_sq` gives $\frac{e^x - 1 - x}{x^2}\cdot\frac{1}{r^4} \to \frac{1}{2r^4}$. This gives the second Seeley–DeWitt coefficient
$$
a_2=\frac{1}{2r^4}
$$
for the round $3$-sphere. Together with the previous theorem it identifies the heat-trace expansion
$$
\frac{(4\pi\varepsilon)^{3/2}}{2\pi^2r^3}\,Z_{S^3}(r,\varepsilon)
=
1+\frac{\varepsilon}{r^2}
+\frac{\varepsilon^2}{2r^4}
+O(\varepsilon^3).
$$
$\square$

*Independent cross-check against general 3D Seeley–DeWitt invariants.* On a round 3-sphere of radius $r$, $R^{(3)} = 6/r^2$, $R_{ij}R^{ij} = 3(2/r^2)^2 = 12/r^4$, $R_{ijk\ell}R^{ijk\ell} = 2d(d-1)/r^4 = 12/r^4$, and $\Delta R^{(3)} = 0$. Substituting into the universal formula (Vassilevich, 2003, §4) confirms:
$$
a_2
= \frac{1}{360}\bigl(5 R^2 - 2 R_{ij}R^{ij} + 2 R_{ijk\ell}R^{ijk\ell} + 12\Delta R\bigr)
= \frac{1}{360}\left(\frac{180 - 24 + 24 + 0}{r^4}\right)
= \frac{1}{2r^4}
= \frac{(R^{(3)})^2}{72}.
$$
(In fact, since every closed geodesic wrapping term is $O(e^{-\pi^2 r^2/\varepsilon})$, the perturbative asymptotic series to *all* orders in $\varepsilon$ on $S^3(r)$ is literally the Taylor series of $e^{\varepsilon/r^2}$: $a_n = \frac{1}{n!r^{2n}}$)

*Triple unification across the Wavetime program.* One single spectral trace $\operatorname{Tr}(e^{-\varepsilon\Delta_\gamma})$ simultaneously supplies all three physical scales of Wavetime:
- **$a_0 = 1$ (volume term):** constant ground-state energy per unit 3D weave volume $\rho_{\mathrm{cell}}\int\sqrt{\gamma}\,d^3x$, acting as the chemical potential of weave-cell mitosis with $p = -\rho_{\mathrm{cell}}$, $w = -1$ (Part 04, `WavetimeP2.mitosis_chemicalPotential_eos_neg_one`; Paper 1 `Wavetime.monopoleCell_eos_neg_one`).
- **$a_1 = R^{(3)}/6$ (linear curvature term):** the 3D Einstein–Hilbert spatial curvature stiffness $\frac{1}{16\pi G}\int\sqrt{\gamma}\,R^{(3)}\,d^3x$ appearing in §§2.3–2.6 above, linking $G^{-1}$ to the UV cutoff $\varepsilon \sim \ell_P^2$ and providing the 3D-flux context for $M_{\mathrm{Pl}}^* = M_{\mathrm{Pl}}/\sqrt{8\pi}$ (Nelson, 2026b; Part 08, `WavetimeP2.ep_mpl_star_flux_relation`).
- **$a_2 = 1/(2r^4)$ (quadratic curvature term):** fourth-order / quadratic-curvature UV stiffness suppressed as $(\ell_P/r)^2$ in exterior fields (keeping Branch G intact) yet dominating at Planck curvature to motivate the finite-core UV tick floor of Part 05 (`WavetimeP2.branchG_uvFloored_pos_everywhere`).

Figure 4 compares the exact round-$S^3(r)$ heat-kernel coefficients with their scaled large- and small-curvature asymptotics.

---

![](figures/fig04_heat_kernel_s3.pdf)

*Figure 4: Exact three-dimensional heat-kernel Seeley–DeWitt expansion on the round 3-sphere $S^3(r)$ (`WavetimeP2.heatKernel3D_S3_seeley_dewitt_a0_a1`, `heatKernel3D_S3_seeley_dewitt_a2`). (a) Scaled heat trace $(4\pi t)^{3/2}\mathrm{Tr}(e^{t\Delta})/\mathrm{Vol}(S^3)$ versus dimensionless heat parameter $s=t/r^2$ against truncations through $a_0$, $a_1$, and $a_2$. (b) Log-log convergence to $a_1 r^2=1$ and $a_2 r^4=1/2$ with $O(s)$ remainder.*

## 2.10 Formalization Crosswalk, Epistemic Boundaries, and Axiom Audit

### 2.10.1 Declaration Crosswalk and Epistemic Ledger

Table 4 maps all **65 declarations** (19 public definitions, 42 public theorems/lemmas, and 4 private helper lemmas) of `WavetimeP2/Part02.lean` to their formal hypotheses and epistemic status, maintaining the four-category discipline of Paper 1 (Nelson, 2026c, Table 4).

| Group | Qualified Declarations (`WavetimeP2.*`) | Key Hypotheses | Epistemic Status |
| :--- | :--- | :--- | :--- |
| Orthonormal kinetic defs | `tr3`, `norm3`, `traceless3`, `shearNorm3` | None | Adopted definitions |
| Orthonormal kinetic split | `adm_kinetic_multipole_split`, `monopoleKinetic_nonpos` | None | Derived theorems |
| Diagonal kinetic defs | `metricTraceDiag`, `metricKnormDiag`, `tracelessDiag`, `shearNormDiag` | None | Adopted definitions |
| Diagonal kinetic split | `adm_kinetic_multipole_split_diag`, `shearNormDiag_nonneg` | $g_i \neq 0$ (split); $g_i > 0$ (nonneg) | Derived theorems |
| ADM tick Lagrangian | `admLagrangian`, `admLagrangian_hasDerivAt`, `adm_hamiltonian_from_tick_variation` | $\tau \neq 0$; $\sqrt{\gamma}, G \neq 0$ (iff) | Def + derived theorems |
| Shift summation by parts | `sum_by_parts_equiv` | Finite $G$, bijection $\sigma : G \simeq G$ | Derived theorem |
| Momentum variation defs | `momVariation`, `divPi` | Finite $G$, bijections $\sigma_i$ | Adopted definitions |
| Discrete momentum constraint | `momVariation_eq_two_div`, `adm_momentum_from_shift_variation` | $\pi_{ij} = \pi_{ji}$; $G_0 \neq 0$ (iff) | Derived theorems |
| FRW Hamiltonian reduction | `frwKij`, `frw_friedmann_from_adm_variation` | $a \neq 0$ | Def + derived theorem |
| FRW Lagrangian & EL pieces | `frwLagrangian`, `frwLagrangian_hasDerivAt_a`, `frwLagrangian_hasDerivAt_adot`, `frwLagrangian_euler_lagrange_pieces` | $G \neq 0$; $\tau \neq 0$ (for `HasDerivAt`) | Def + derived theorems |
| FRW acceleration equation | `frw_accel_from_euler_lagrange` | $G, a > 0$, Friedmann, `hEL` | Derived theorem |
| TT matrix & properties | `ttH`, `ttH_trace_zero`, `ttH_transverse` | None | Def + derived theorems |
| TT wave-action reduction | `tt_kinetic_contraction`, `tt_gradient_contraction`, `tt_wave_action_from_adm_linearization` | None | Derived theorems |
| Jacobi theta definitions | `thetaGauss`, `thetaWeighted`, `heatZ3S3` | None | Adopted definitions |
| Theta summability & symmetry | `summable_thetaGauss`, `summable_thetaWeighted`, `thetaGauss_hasDerivAt`, `thetaGauss_symm`, `thetaWeighted_functional` | $t > 0$ / $a > 0$ | Derived theorems |
| Positive-index & $S^3$ identities | `thetaWeighted_eq_two_mul_tsum_nat`, `heatZ3S3_spectral_identity`, `thetaGauss_eq_one_add_two_mul_tsum_nat` | $c > 0$; $r \neq 0, \varepsilon > 0$ ($Z_{S^3}$) | Derived theorems |
| Tail constants & decay bounds | `thetaDecayC`, `thetaGaussDecayC`, `thetaWeighted_le_decay`, `thetaGauss_ge_one`, `thetaGauss_le_one_add`, `thetaWeighted_nonneg`, `thetaGauss_sub_one_le_decay` | $t \ge 1$ ($t > 0$ for $\ge 1$; all $t$ for $\ge 0$) | Defs + derived theorems |
| Theta & $\exp$ asymptotics | `tendsto_thetaGauss_atTop`, `tendsto_thetaWeighted_atTop`, `tendsto_div_r2_nhdsGT_zero`, `tendsto_exp_div_r2_sub_one_div`, `tendsto_t_mul_thetaWeighted`, `tendsto_t2_mul_thetaWeighted`, `tendsto_exp_sub_one_sub_div_sq` | $r > 0$ where $r$ appears | Derived theorems/lemma |
| Private heat-kernel helpers | `heat_coef1`, `heat_coef2`, `tendsto_theta_sub_one_div_eps2`, `tendsto_t_thetaWeighted_div_eps2` | $r > 0$; $\varepsilon > 0$ (coefs) | Private helper lemmas |
| Exact scaled $S^3$ heat trace | `heatKernel_scaled_eq` | $r > 0$, $\varepsilon > 0$ | Derived theorem |
| Seeley–DeWitt $a_0, a_1, a_2$ | `heatKernel3D_S3_seeley_dewitt_a0_a1`, `heatKernel3D_S3_seeley_dewitt_a2` | $r > 0$ | Unconditional theorems |

*Table 4: Complete crosswalk of all 65 declarations (19 public definitions, 42 public theorems/lemmas, and 4 private helper lemmas) in `WavetimeP2/Part02.lean`.*

### 2.10.2 Explicit Epistemic Boundaries

1. **Pointwise $\tau$-variation versus infinite-dimensional functional calculus:** `adm_hamiltonian_from_tick_variation` formalizes pointwise stationarity of the algebraic ADM Lagrangian density with respect to $\tau$ (holding $E_{ij}$ fixed). Because $\tau$ enters without derivatives, this matches the pointwise Euler–Lagrange equation $\delta S/\delta\tau(x) = 0$ identically.
2. **Finite closed-weave shift bijections:** `adm_momentum_from_shift_variation` assumes a finite patch type $G$ with three bijective shift maps $\sigma_i : G \simeq G$ (realized directly on periodic closed 3-tori such as $T^3$ and the $E_5$ twisted hexagonal 3-torus of Part 07, `WavetimeP2.R_E5_sub_one_surjective`). Continuum covariant divergence $\nabla_i(K^{ij} - \gamma^{ij}K)$ with non-trivial Christoffel symbols and non-compact asymptotic boundary integrals are not formalized in `Part02.lean`.
3. **FRW Euler–Lagrange assembly:** `frwLagrangian_euler_lagrange_pieces` certifies the exact partial derivatives $\partial L/\partial a$ and $\partial L/\partial\dot{a}$ at $\tau = 1$, while `frw_accel_from_euler_lagrange` takes the assembled Euler–Lagrange equation `hEL` (including the pressure work term $-3a^2 p$) as a hypothesis.
4. **TT linearized spatial curvature:** `tt_gradient_contraction` and `tt_wave_action_from_adm_linearization` evaluate the algebraic contractions of the quadratic ADM integrand $\frac{1}{4}(\partial_z h_{ij}^{\mathrm{TT}})^2$ and $(\frac{1}{2}\dot{h}_{ij}^{\mathrm{TT}})^2$; deriving the quadratic spatial Ricci integral $-\frac{1}{4}\int (\partial_k h_{ij}^{\mathrm{TT}})^2\,d^3x$ from the general metric variation and integration by parts is stated in prose as a standard linearized-GR input.
5. **Heat-kernel manifold scope:** `heatKernel3D_S3_seeley_dewitt_a0_a1` and `heatKernel3D_S3_seeley_dewitt_a2` are proved unconditionally for the round 3-sphere $S^3(r)$ (using the known spherical-harmonic spectrum $\lambda_k = k(k+2)/r^2$ with multiplicity $(k+1)^2$). Extending the formal proof to arbitrary closed curved 3-manifolds (including the general $R_{ij}R^{ij}$ and $R_{ijk\ell}R^{ijk\ell}$ invariants in $a_2$) lies outside `Part02.lean`, and tying the UV parameter $\varepsilon$ quantitatively to $\ell_P^2$ remains a physical identification (cf. Nelson, 2026c, §9.2).

### 2.10.3 Axiom Audit

The Lean file `WavetimeP2/Part02.lean` closes with **41 explicit `#print axioms` checks** covering:
`adm_kinetic_multipole_split`, `adm_kinetic_multipole_split_diag`, `shearNormDiag_nonneg`, `monopoleKinetic_nonpos`, `admLagrangian_hasDerivAt`, `adm_hamiltonian_from_tick_variation`, `sum_by_parts_equiv`, `momVariation_eq_two_div`, `adm_momentum_from_shift_variation`, `frw_friedmann_from_adm_variation`, `frwLagrangian_hasDerivAt_a`, `frwLagrangian_hasDerivAt_adot`, `frwLagrangian_euler_lagrange_pieces`, `frw_accel_from_euler_lagrange`, `ttH_trace_zero`, `ttH_transverse`, `tt_kinetic_contraction`, `tt_gradient_contraction`, `tt_wave_action_from_adm_linearization`, `summable_thetaGauss`, `summable_thetaWeighted`, `thetaGauss_hasDerivAt`, `thetaGauss_symm`, `thetaWeighted_functional`, `thetaWeighted_eq_two_mul_tsum_nat`, `heatZ3S3_spectral_identity`, `thetaGauss_eq_one_add_two_mul_tsum_nat`, `thetaWeighted_le_decay`, `thetaGauss_ge_one`, `thetaGauss_le_one_add`, `tendsto_thetaGauss_atTop`, `thetaWeighted_nonneg`, `tendsto_thetaWeighted_atTop`, `tendsto_div_r2_nhdsGT_zero`, `tendsto_exp_div_r2_sub_one_div`, `thetaGauss_sub_one_le_decay`, `tendsto_t_mul_thetaWeighted`, `tendsto_t2_mul_thetaWeighted`, `heatKernel_scaled_eq`, `heatKernel3D_S3_seeley_dewitt_a2`, and `heatKernel3D_S3_seeley_dewitt_a0_a1`.

*(The auxiliary public lemma `tendsto_exp_sub_one_sub_div_sq` and the four private helper lemmas `heat_coef1`, `heat_coef2`, `tendsto_theta_sub_one_div_eps2`, and `tendsto_t_thetaWeighted_div_eps2` are invoked directly inside `heatKernel_scaled_eq` and `heatKernel3D_S3_seeley_dewitt_a2`, so their axiom dependencies are checked transitively.)* All 41 printed declarations are proved without `sorry`, `admit`, custom axioms, `native_decide`, `unsafe`, or `partial`, and depend transitively only on the three standard Lean 4 logical axioms (`propext`, `Classical.choice`, `Quot.sound`).

---

# 3. Relative-Tick Transport, Ball-Volume Defects, Weave-Cell Modes, and Ollivier–Ricci Curvature

## 3.1 Motivation, Synthetic 3D Curvature, and Overview of Results

Parts 01 and 02 established the *continuum* 3D geometrodynamics of the Wavetime program: the exact two-field Schwarzschild reduction and conformally flat no-go theorems for $\ell = 1, 2$ deformations (Part 01, `WavetimeP2.conformal3D_ricciScalar_eq`, `WavetimeP2.schw_laplace_zero`), followed by the sign-flipped ADM multipole kinetic split, variational Hamiltonian and momentum constraints, FRW/TT reductions, and the unconditional 3D Seeley–DeWitt heat-kernel expansion $a_0, a_1, a_2$ on round $S^3(r)$ (Part 02, `WavetimeP2.adm_kinetic_multipole_split`, `WavetimeP2.heatKernel3D_S3_seeley_dewitt_a0_a1`). Yet the underlying Wavetime substrate is *not* a smooth differentiable manifold given a priori—it is a discrete, three-dimensional network of weave cells whose local tick rate $\tau(p) = (1 + m(p))^{-1}$ governs communication and diffusion across edges (Nelson, 2026c, §§2, 6, 8). To bridge discrete combinatorial topology to smooth 3D Riemannian curvature without smuggling in a fourth coordinate time dimension, one needs *synthetic* curvature diagnostics defined purely from distances, transport costs, and local contact shells.

A subtle geometric distinction arises immediately. Standard $\mathrm{CAT}(0)$ metric geometry (Bridson and Haefliger, 1999) characterizes *non-positive* curvature by triangle-comparison thinning—an essential framework for flat and hyperbolic regimes, as well as geometric complexity functionals, yet too rigid to capture *positive* Ricci curvature produced by localized mass concentrations on a 3D weave. By contrast, **coarse Ollivier–Ricci curvature** (Ollivier, 2009; Lin, Lu, and Yau, 2011) compares the $1$-Wasserstein optimal-transport distance $W_1(\mu_p, \mu_q)$ between local one-step diffusion measures to the base edge length $d(p, q)$ via $\kappa(p, q) = 1 - W_1(\mu_p, \mu_q)/d(p, q)$. On a discrete weave, the one-step diffusion measure is precisely the mass-cost diffusion kernel `massCostDiffuseStep` introduced in Paper 1 (Nelson, 2026c, `massCostDiffuseStep_eq_convex`), which slows transitions into heavy cells in direct proportion to $\tau(p)$. Ollivier–Ricci curvature therefore naturally realizes all three curvature signs—positive ($\kappa > 0$, gravitating/focusing), zero ($\kappa = 0$, flat/Euclidean), and negative ($\kappa < 0$, void/hyperbolic)—within a single metric-measure formalism that requires neither local coordinates nor smooth Christoffel symbols.

The formal counterpart to this section is the Lean 4 module `WavetimeP2/Part03.lean` (**1 structure, 39 public definitions, 46 public theorems/lemmas, and 6 private helper lemmas — 92 declarations in total**, with 26 explicit `#print axioms` checks, zero `sorry`, and strictly standard axioms). Four connected pillars are established:

1. **Relative-tick cochain and multiplicative transport cocycle (§3.2).** Differences $(d_0 n)(p,q) = n(q) - n(p)$ define a shift-invariant, antisymmetric $1$-cochain whose exponential weight $W_z(p,q) = \exp(-z(d_0 n)(p,q))$ satisfies the exact multiplicative cocycle law with trivial holonomy around every closed triangle (`WavetimeP2.relativeTickTransport_cocycle`, `WavetimeP2.relativeTickTransport_cycle_trivial`). This isolates the exact ($H^1 = 0$) sector of relative tick-rate rescaling from the non-exact topological holonomy ($H^1(E_5;\mathbb{Z}) \cong \mathbb{Z}$) required for cosmic birefringence (Part 07, `WavetimeP2.R_E5_sub_one_surjective`; Nelson, 2026c, `birefringence_one_winding`).
2. **Exact geodesic ball-volume defects on round $S^3(a)$ and $H^3(a)$ (§3.3).** Fifth-order Taylor cancellation of the exact geodesic-ball volumes yields the universal Gray–Vanhecke scalar-curvature defect coefficient $R^{(3)}/30 = \pm 1/(5a^2)$ (`WavetimeP2.ballVolume_S3_ricciScalar_defect`, `WavetimeP2.ballVolume_H3_ricciScalar_defect`), fixing the continuum sign and normalization of positive versus negative 3D Ricci curvature.
3. **Multicomponent weave-cell modes and exact AB hexagonal contact geometry (§3.4).** Algebraic trace/traceless splitting of symmetric $3\times 3$ matrices, explicit basis independence of the $6$ symmetric and $10$ ADM weave-cell modes, and exact $\mathbb{Q}(\sqrt{2},\sqrt{3})$ coordinates for the $12$ unit-neighbour vectors of the close-packed AB hexagonal mesh (Nelson, 2026a, §3.1) prove zero net dipole and exact $\mathrm{SO}(3)$-isotropic second moments $2\delta_{ij}$ (cubic star) and $4\delta_{ij}$ (AB hexagonal shell) (`WavetimeP2.weaveCell_multipole_10modes`).
4. **Finite Kantorovich duality, signed Ollivier–Ricci curvature, and tick-slowed $K_3$ curvature (§§3.5–3.7).** Proving the finite Kantorovich weak-duality inequality $D_f(\mu,\nu) \le C_d(\pi)$ (`WavetimeP2.finite_coupling_cost_ge_dual`) allows exact primal–dual optimality certificates for $C_6$ ($\kappa = 0$), $K_3$ ($\kappa = +3/4$), and the double-star tree $S(2,2)$ ($\kappa = -1/2$), demonstrating all three sign regimes (`WavetimeP2.ollivierRicci_signed_examples`). Introducing the optical edge length $d_{h,m}(p,q) = h\bigl(1 + (m(p)+m(q))/2\bigr)$ shows first that a trivial two-site graph collapses to $\kappa = 0$ (`WavetimeP2.tickWeighted_curvature`), and then establishes a genuine same-edge $(0,1)$ tick-slowed $K_3$ family with exact curvature $\kappa_h(t) = (t+3)/(4(1+t))$ that decreases strictly from $3/4$ at $t=0$ through $1/2$ at $t=1$ toward $1/4$ as $t\to\infty$ (`WavetimeP2.tickK3Curvature_eq`, `WavetimeP2.tickWeighted_K3_curvature_strict_decreasing`).

### 3.1.1 Units and Notation Conventions

Throughout this section we work in dimensionless lattice/graph units where the optical edge scale $h > 0$ carries spatial length, the local mass parameter $m(p) \ge 0$ (and $t \ge 0$ in §3.7) is dimensionless (matching Nelson, 2026c, §2, where $\tau = (1+m)^{-1}$), and the curvature scale $a > 0$ on $S^3(a)$ and $H^3(a)$ carries spatial length so that $R^{(3)} = \pm 6/a^2$ has dimension $[\text{length}]^{-2}$. In §3.2, the cochain field $n : P \to \mathbb{R}$ and spectral/scaling parameter $z \in \mathbb{R}$ are dimensionless.

In the formalization of `Part03.lean` (namespace `WavetimeP2`), spatial coordinates range over $I=\{0,1,2\}$; finite sums over `Fin 3`, `Fin 6`, `Fin 10`, or `Fin 12` are written with explicit index ranges. We denote the graph/optical metric by $d$, primal transport couplings by $\pi$, dual $1$-Lipschitz Kantorovich potentials by $f$, and the Ollivier–Ricci curvature by $\kappa = \operatorname{Oll}(\ell, W_1) = 1 - W_1/\ell$.

---

## 3.2 Relative-Tick Cochain and Transport Cocycle

On a discrete weave without an external global clock coordinate, only *relative* tick differences between patches $p, q \in P$ can be physically observable (Nelson, 2026c, §2, `tick`). Treating the tick-potential assignment $n : P \to \mathbb{R}$ as a simplicial $0$-cochain on the complete pair groupoid of $P$ immediately makes global clock-shift invariance a statement about coboundaries: $d_0 n$ lies in $\operatorname{im}(d_0) = B^1$, so its exterior difference $d_1(d_0 n)$ vanishes identically.

**Declaration `relativeTickCochain`.**
For $n:P\to\mathbb R$ and $p,q\in P$,
$$
(d_0 n)(p,q):=n(q)-n(p).
$$
*Interpretation.* If $n(p)$ records the logarithmic tick count (or integer tick offset) at site $p$, then $(d_0 n)(p,q)$ measures the relative lag accumulated in traversing the directed edge $p \to q$.

**Declaration `relativeTickTransport`.**
For $z\in\mathbb R$,
$$
W_z(p,q):=\exp\!\bigl(-z\,(d_0 n)(p,q)\bigr)
=\exp\!\bigl(-z\,(n(q)-n(p))\bigr).
$$
*Comment.* $W_z$ is the transport weight generated by the relative tick cochain $d_0n$. Under the multiplicative-dilation reading $\mu \mapsto e^{zn}$ (connecting additivity of logarithmic tick depth to multiplicative rescaling $\mu/t$ of a filtration, as in Part 07's `pos_charge_neutral_closed`), $W_z(p,q) = e^{z n(p)} / e^{z n(q)}$ is precisely the ratio of endpoint scale factors. Note that for $z > 0$, transporting toward a patch of higher tick potential ($n(q) > n(p)$) is exponentially damped, matching the qualitative suppression of transitions into deeper gravitational wells.

**Theorem `relativeTickCochain_invariant_shift`.**
For any constant $C\in\mathbb R$,
$$
d_0(n+C)(p,q)=d_0n(p,q).
$$
*Proof and comment.* By direct cancellation, $(n(q) + C) - (n(p) + C) = n(q) - n(p)$. Adding a global constant to the tick function leaves relative differences—and hence every transport weight $W_z(p,q)$—unchanged. This is the discrete gauge symmetry expressing the absence of an absolute origin for tick count. $\square$

**Theorem `relativeTickCochain_antisymm`.**
$$
d_0 n(p,q)=-d_0 n(q,p).
$$
*Proof.* $n(q) - n(p) = -(n(p) - n(q))$. Reversing edge orientation flips the sign of the relative lag. $\square$

**Theorem `relativeTickTransport_cocycle`.**
$$
W_z(p,q)\,W_z(q,r)=W_z(p,r).
$$
*Proof and comment.* The exponents add:
$$
-z(n(q)-n(p))-z(n(r)-n(q))=-z(n(r)-n(p)).
$$
Applying `Real.exp_add` immediately converts this additive telescoping identity (the $1$-cocycle condition $d_1(d_0 n)(p,q,r) = 0$) into the multiplicative groupoid homomorphism law $W_z(p,q)\,W_z(q,r) = W_z(p,r)$. $\square$

**Theorem `relativeTickTransport_antisymm`.**
$$
W_z(p,q)\,W_z(q,p)=1.
$$
*Proof.* Setting $r = p$ in `relativeTickTransport_cocycle` (or summing the opposite exponents to $0$) gives $\exp(0) = 1$, so $W_z(q,p) = W_z(p,q)^{-1}$. $\square$

**Theorem `relativeTickTransport_cycle_trivial`.**
$$
W_z(p,q)\,W_z(q,r)\,W_z(r,p)=1.
$$
*Proof.* Applying `relativeTickTransport_cocycle` to the first two factors gives $W_z(p,r)\,W_z(r,p)$, which equals $1$ by `relativeTickTransport_antisymm`. $\square$

**Theorem `relativeTickTransport_self`.**
$$
W_z(p,p)=1.
$$
*Proof.* $W_z(p,p) = \exp(-z(n(p)-n(p))) = \exp(0) = 1$. $\square$

Thus $W_z$ is a multiplicative cocycle with trivial holonomy around every closed cycle.

*Topological contrast with global winding holonomy.* Because $W_z$ is exact ($d_0 n \in B^1$), its multiplicative holonomy around *every* loop—contractible or non-contractible—is $1$. This isolates a sharp structural separation inside the Wavetime framework:
- **Exact tick rescalings ($B^1$):** carry zero holonomy, preserve global shift invariance, and correspond purely to local scalar clock-rate potentials ($n(p)$). On any finite closed weave, the divergence of an antisymmetric flux also sums to zero (Part 07, `WavetimeP2.closedWinding_sum_zero`; cf. `WavetimeP2.pos_charge_neutral_closed`).
- **Non-exact global twists ($H^1(M;\mathbb{Z}) \neq 0$):** cannot be written as $d_0 n$ for any single-valued function $n : P \to \mathbb{R}$. On the unique torsion-free flat chiral candidate $E_5$ (Part 07, `WavetimeP2.weaveShape_unique_torsionFree`, `WavetimeP2.monodromy_determinants`, `WavetimeP2.cyclotomic_twist_norms`), $H^1(E_5;\mathbb{Z}) \cong \mathbb{Z}$ provides exactly one non-trivial closed winding class—the topological carrier for quantized cosmic birefringence (Nelson, 2026c, `birefringence_one_winding`; Part 08, `WavetimeP2.E5_mode_selection_mod6`).

---

## 3.3 Exact Ball-Volume Defect on Round $S^3$ and $H^3$

Before formulating synthetic curvature on finite graphs, it is essential to pin down the exact continuum benchmark relating local volume distortion to the 3D Ricci scalar $R^{(3)}$. In a Riemannian $d$-manifold $(M, g)$, the Gray–Vanhecke expansion (Gray and Vanhecke, 1979) of the volume of a small geodesic ball $B_r(p)$ around any point $p \in M$ reads
$$
\frac{\operatorname{Vol}_g(B_r(p))}{\omega_d\,r^d}
= 1 - \frac{R^{(d)}(p)}{6(d+2)}\,r^2 + O(r^4),
$$
where $\omega_d = \pi^{d/2}/\Gamma(d/2 + 1)$ is the Euclidean unit-ball volume. At $d = 3$, $\omega_3 = \frac{4}{3}\pi$ and $6(d+2) = 30$, so the leading fractional volume defect $1 - \operatorname{Vol}_g(B_r)/(\frac{4}{3}\pi r^3)$ is universally $\frac{R^{(3)}}{30}r^2$. The two constant-curvature 3D model spaces—the round 3-sphere $S^3(a)$ of radius $a$ ($R^{(3)} = +6/a^2$) and hyperbolic 3-space $H^3(a)$ of curvature scale $a$ ($R^{(3)} = -6/a^2$)—allow completely elementary closed-form verification of this coefficient via geodesic polar integration.

### 3.3.1 Closed-Form Geodesic-Ball Volumes

On $S^3(a)$, the round metric in geodesic polar coordinates $(\rho, \theta, \phi)$ centered at any point is $ds^2 = d\rho^2 + a^2\sin^2(\rho/a)\,d\Omega_2^2$. Integrating the sphere area element $4\pi a^2 \sin^2(\rho/a)$ from $0$ to $r$ (for $0 \le r \le \pi a$) yields
$$
\operatorname{Vol}_{S^3}(a,r)
= 4\pi a^2 \int_0^r \sin^2\!\left(\frac{\rho}{a}\right)d\rho
= 2\pi a^2 \int_0^r \left(1 - \cos\!\left(\frac{2\rho}{a}\right)\right)d\rho
= 2\pi a^3 \left(\frac{r}{a} - \frac{1}{2}\sin\!\left(\frac{2r}{a}\right)\right).
$$
Notice that at $r = \pi a$ this recovers the total volume $\operatorname{Vol}(S^3(a)) = 2\pi^2 a^3$, matching the normalization factor used in Part 02's heat trace (`WavetimeP2.heatKernel3D_S3_seeley_dewitt_a0_a1`). Analogously, on $H^3(a)$ with metric $ds^2 = d\rho^2 + a^2\sinh^2(\rho/a)\,d\Omega_2^2$, integrating $4\pi a^2\sinh^2(\rho/a) = 2\pi a^2(\cosh(2\rho/a)-1)$ yields the hyperbolic formula.

**Declaration `ballVolS3`.**
$$
\operatorname{Vol}_{S^3}(a,r)
:=
2\pi a^3
\left(
\frac{r}{a}-\frac12\sin\!\left(\frac{2r}{a}\right)
\right).
$$
*Comment.* This is the volume of a geodesic ball of radius $r$ on the round $3$-sphere of radius $a$.

**Declaration `ballVolH3`.**
$$
\operatorname{Vol}_{H^3}(a,r)
:=
2\pi a^3
\left(
\frac12\sinh\!\left(\frac{2r}{a}\right)-\frac{r}{a}
\right).
$$
*Comment.* This is the corresponding geodesic-ball volume on hyperbolic $3$-space of curvature scale $a$.

### 3.3.2 Fifth-Order Taylor Limits and Private Helper Lemmas

Dividing the ball-volume defect by $r^2$ produces a $0/0$ indeterminate form whose numerator starts at order $(r/a)^5$: the $O(x)$ term cancels against $r/a$, and the $O(x^3)$ term reproduces the Euclidean ball volume $\frac{4}{3}\pi r^3$. Isolating the coefficient of $x^5$ therefore requires the fifth-order Taylor expansion with $o(y^6)$ remainder (since both $\sin$ and $\sinh$ are odd functions, the $y^6$ term vanishes identically).

**Private lemma `sin_taylor_littleO`.**
As $y\to0$,
$$
\sin y-\left(y-\frac{y^3}{6}+\frac{y^5}{120}\right)
=o(y^6).
$$

**Private lemma `sinh_taylor_littleO`.**
As $y\to0$,
$$
\sinh y-\left(y+\frac{y^3}{6}+\frac{y^5}{120}\right)
=o(y^6).
$$

**Private lemma `tendsto_error_div_x5`.**
If $f(x)=o(x^6)$ as $x\to0$, then
$$
\lim_{x\downarrow0}\frac{f(x)}{x^5}=0.
$$
*Proof sketch.* Since $f(x)/x^6 \to 0$ and $x \to 0$ as $x\downarrow 0$, writing $f(x)/x^5 = x \cdot (f(x)/x^6)$ yields limit $0 \cdot 0 = 0$. $\square$

**Private lemma `tendsto_fracS3`.**
$$
\lim_{x\downarrow0}
\frac{x^3-\frac32 x+\frac34\sin(2x)}{x^5}
=
\frac15.
$$
*Proof and comment.* Substituting $y = 2x$ into `sin_taylor_littleO` gives
$$
\frac{3}{4}\sin(2x)
= \frac{3}{4}\left(2x - \frac{8x^3}{6} + \frac{32x^5}{120} + o(x^6)\right)
= \frac{3}{2}x - x^3 + \frac{1}{5}x^5 + o(x^6).
$$
Adding $x^3 - \frac{3}{2}x$ cancels both the linear and cubic terms identically, leaving $\frac{1}{5}x^5 + o(x^6)$. Dividing by $x^5$ and invoking `tendsto_error_div_x5` gives the exact limit $\frac{1}{5}$. $\square$

**Private lemma `tendsto_fracH3`.**
$$
\lim_{x\downarrow0}
\frac{x^3+\frac32 x-\frac34\sinh(2x)}{x^5}
=
-\frac15.
$$
*Proof.* Substituting $y = 2x$ into `sinh_taylor_littleO` gives
$$
-\frac{3}{4}\sinh(2x)
= -\frac{3}{4}\left(2x + \frac{8x^3}{6} + \frac{32x^5}{120} + o(x^6)\right)
= -\frac{3}{2}x - x^3 - \frac{1}{5}x^5 + o(x^6).
$$
Adding $x^3 + \frac{3}{2}x$ leaves $-\frac{1}{5}x^5 + o(x^6)$; dividing by $x^5$ yields $-\frac{1}{5}$. $\square$

**Private lemma `tendsto_div_pos_nhdsGT_zero`.**
For $c>0$,
$$
\lim_{r\downarrow0}\frac{r}{c}=0,
\qquad\text{with positivity preserved for }r>0.
$$
*Comment.* This supplies the filter composition $r \downarrow 0 \implies x = r/a \downarrow 0$ for the main theorems below.

### 3.3.3 Scalar-Curvature Defect Theorems

**Theorem `ballVolume_S3_ricciScalar_defect`.**
For $a>0$,
$$
\lim_{r\downarrow0}
\frac{
1-\dfrac{\operatorname{Vol}_{S^3}(a,r)}{\frac43\pi r^3}
}{r^2}
=
\frac{6/a^2}{30}
=
\frac{1}{5a^2}.
$$
*Proof and comment.* Setting $x = r/a > 0$, we compute
$$
1 - \frac{2\pi a^3\bigl(x - \frac{1}{2}\sin(2x)\bigr)}{\frac{4}{3}\pi a^3 x^3}
= 1 - \frac{\frac{3}{2}x - \frac{3}{4}\sin(2x)}{x^3}
= \frac{x^3 - \frac{3}{2}x + \frac{3}{4}\sin(2x)}{x^3}.
$$
Dividing by $r^2 = a^2 x^2$ yields $\frac{1}{a^2}\cdot\frac{x^3 - \frac{3}{2}x + \frac{3}{4}\sin(2x)}{x^5}$. Composing `tendsto_fracS3` with `tendsto_div_pos_nhdsGT_zero` gives $\frac{1}{5a^2} = \frac{6/a^2}{30}$. The leading $r^2$ deviation of the ball volume from Euclidean volume measures the scalar curvature: for the round $3$-sphere, $R^{(3)}=6/a^2$, and positive curvature produces a *volume deficit* relative to Euclidean $\mathbb{R}^3$. The coefficient $1/30$ is the universal small-ball coefficient at $d = 3$. $\square$

**Theorem `ballVolume_H3_ricciScalar_defect`.**
For $a>0$,
$$
\lim_{r\downarrow0}
\frac{
1-\dfrac{\operatorname{Vol}_{H^3}(a,r)}{\frac43\pi r^3}
}{r^2}
=
\frac{-6/a^2}{30}
=
-\frac{1}{5a^2}.
$$
*Proof and comment.* Identically, setting $x = r/a > 0$ transforms the quotient into $\frac{1}{a^2}\cdot\frac{x^3 + \frac{3}{2}x - \frac{3}{4}\sinh(2x)}{x^5}$, which converges to $-\frac{1}{5a^2} = \frac{-6/a^2}{30}$ by `tendsto_fracH3`. Here $R^{(3)}=-6/a^2$, so the defect has the opposite sign: negative curvature produces a *volume excess* relative to Euclidean $\mathbb{R}^3$. $\square$

*Physical reading on the 3D weave.* By the ADM Hamiltonian constraint (Part 02, `WavetimeP2.adm_hamiltonian_from_tick_variation`), a static patch ($K_{ij} = 0$, $\Lambda = 0$) satisfies $R^{(3)} = 16\pi G\rho$. Hence positive local energy density ($\rho > 0$) induces positive 3D scalar curvature ($R^{(3)} > 0$) and a geodesic-ball *volume deficit* ($\operatorname{Vol}(B_r) < \frac{4}{3}\pi r^3$), while underdense cosmic voids ($\Omega_k > 0$, negative spatial curvature $R^{(3)} < 0$, cf. Part 04 `WavetimeP2.buchert_backreaction_with_shear`) exhibit a geodesic-ball *volume excess*. This exact sign matches the Ollivier–Ricci curvature convention of §3.5: positive curvature ($\kappa > 0$) corresponds to geodesic focusing / volume deficit, zero ($\kappa = 0$) to flatness, and negative ($\kappa < 0$) to geodesic spreading / volume excess.

---

## 3.4 Multicomponent Weave-Cell Modes and Exact AB Hexagonal Contact Geometry

Paper 1 (Nelson, 2026c, §8.2, `no_tick_observable_is_shear_response`) proved that a single scalar weave-cell density (monopole $\ell = 0$) cannot generate the spin-2 transverse-traceless (TT) shear response required for gravitational waves, tidal deformation, or anisotropic backreaction. Extending the cell description to the full multipole hierarchy $\ell \in \{0, 1, 2\}$ requires two algebraic ingredients on the 3D weave: (i) a basis-independent decomposition of the $10$ ADM weave-cell degrees of freedom into trace, vector, and symmetric traceless sectors, and (ii) discrete neighbour contact shells whose first moment vanishes (no built-in dipole drift) and whose second moment is *strictly isotropic* ($\propto \delta_{ij}$), ensuring that continuum lattice averages converge to $\mathrm{SO}(3)$-invariant tensors rather than anisotropic crystal artifacts.

### 3.4.1 Trace–Traceless Decomposition and Symmetric Matrix Basis

**Declaration `kronecker3`.**
$$
\delta_{ij}:=\begin{cases}1,&i=j,\\0,&i\neq j.\end{cases}
$$

**Declaration `trace3`.**
$$
\operatorname{tr}_3 M:=M_{00}+M_{11}+M_{22}.
$$

**Declaration `tracelessPart`.**
$$
\operatorname{tf} M_{ij}
:=
M_{ij}-\frac{\operatorname{tr}_3 M}{3}\,\delta_{ij}.
$$
*(Note that `kronecker3`, `trace3`, and `tracelessPart` provide the self-contained Part 03 copies matching `delta3`, `tr3`, and `traceless3` in Parts 01–02.)*

**Theorem `symmetric_trace_traceless_decomp`.**
For every real $3\times3$ matrix $M$,
$$
M_{ij}=\frac{\operatorname{tr}_3 M}{3}\,\delta_{ij}+\operatorname{tf}M_{ij},
\qquad
\sum_{i=0}^2 \operatorname{tf}M_{ii}=0.
$$
*Proof and comment.* The additive identity holds by definition of `tracelessPart`, and the trace vanishes because $\sum_{i=0}^2 \delta_{ii} = 3$. This is the irreducible $\mathrm{SO}(3)$ decomposition of a matrix into its isotropic trace part ($\ell = 0$, dimension $1$) and its traceless part (dimension $5$ when restricted to symmetric matrices, carrying $\ell = 2$). $\square$

**Declaration `symmetric3Basis`.**
The six-element basis of symmetric $3\times3$ matrices is
$$
\begin{aligned}
B_0&=E_{00},&
B_1&=E_{11},&
B_2&=E_{22},\\
B_3&=E_{01}+E_{10},&
B_4&=E_{02}+E_{20},&
B_5&=E_{12}+E_{21}.
\end{aligned}
$$

**Theorem `symmetric3Basis_linearIndependent`.**
The family $\{B_0,\dots,B_5\}$ is linearly independent over $\mathbb R$.
*Proof.* Evaluating $\sum_{k=0}^5 c_k B_k = 0$ at the six independent entries $(0,0)$, $(1,1)$, $(2,2)$, $(0,1)$, $(0,2)$, and $(1,2)$ directly forces $c_0 = c_1 = c_2 = c_3 = c_4 = c_5 = 0$. $\square$

**Theorem `symmetric3Basis_span`.**
If $M_{ij}=M_{ji}$ for all $i,j$, then there exist coefficients $c_k$ such that
$$
M_{ij}=\sum_{k=0}^5 c_k\,(B_k)_{ij}.
$$
*Proof.* Take $(c_0, c_1, c_2, c_3, c_4, c_5) = (M_{00}, M_{11}, M_{22}, M_{01}, M_{02}, M_{12})$ and check all $9$ matrix entries using $M_{ij} = M_{ji}$. Hence the six $B_k$ form a basis of $\operatorname{Sym}^2(\mathbb{R}^3)$, proving $\dim \operatorname{Sym}^2(\mathbb{R}^3) = 6$. $\square$

**Declaration `weaveCellModeBasis`.**
$$
(e_k)_{l}:=\delta_{kl},\qquad k,l\in\{0,\dots,9\},
$$
the standard coordinate basis of $\mathbb R^{10}$.

### 3.4.2 Contact Shells: Cubic Star and Exact AB Close-Packed Hexagonal Mesh

To sample spatial gradients and second derivatives isotropically on a discrete 3D weave, a cell communicates with a finite shell of unit-length contact vectors $\{v_k\}_{k=0}^{Z-1} \subset S^2$. Two canonical shells are formalized: the $Z = 6$ simple cubic star and the $Z = 12$ close-packed AB hexagonal (HCP) mesh shell of Nelson, 2026a (§3.1, Proposition 3).

**Declaration `cubicStarContact`.**
The six cubic-star contact vectors are
$$
v^{(c)}_0=e_0,\quad
v^{(c)}_1=-e_0,\quad
v^{(c)}_2=e_1,\quad
v^{(c)}_3=-e_1,\quad
v^{(c)}_4=e_2,\quad
v^{(c)}_5=-e_2.
$$

**Declaration `hexStarContact`.**
The twelve unit-neighbour vectors of the close-packed AB hexagonal mesh, indexed by $k=0,\dots,11$, are
$$
\begin{aligned}
v^{(h)}_0&=(1,0,0),&
v^{(h)}_1&=\left(\tfrac12,\tfrac{\sqrt3}{2},0\right),&
v^{(h)}_2&=\left(-\tfrac12,\tfrac{\sqrt3}{2},0\right),\\
v^{(h)}_3&=(-1,0,0),&
v^{(h)}_4&=\left(-\tfrac12,-\tfrac{\sqrt3}{2},0\right),&
v^{(h)}_5&=\left(\tfrac12,-\tfrac{\sqrt3}{2},0\right),\\
v^{(h)}_6&=\left(\tfrac12,\tfrac{\sqrt3}{6},\tfrac{\sqrt6}{3}\right),&
v^{(h)}_7&=\left(-\tfrac12,\tfrac{\sqrt3}{6},\tfrac{\sqrt6}{3}\right),&
v^{(h)}_8&=\left(0,-\tfrac{\sqrt3}{3},\tfrac{\sqrt6}{3}\right),\\
v^{(h)}_9&=\left(\tfrac12,\tfrac{\sqrt3}{6},-\tfrac{\sqrt6}{3}\right),&
v^{(h)}_{10}&=\left(-\tfrac12,\tfrac{\sqrt3}{6},-\tfrac{\sqrt6}{3}\right),&
v^{(h)}_{11}&=\left(0,-\tfrac{\sqrt3}{3},-\tfrac{\sqrt6}{3}\right).
\end{aligned}
$$
*Geometric structure and connection to Nelson, 2026a and $E_5$.* All twelve vectors have exact Euclidean length $1$ and coordinates in the biquadratic number field $\mathbb{Q}(\sqrt{2}, \sqrt{3})$ (since $\sqrt{6} = \sqrt{2}\sqrt{3}$). Geometrically, $v^{(h)}_0, \dots, v^{(h)}_5$ form the six in-plane basal hexagonal neighbours (which coincide identically with the exact orbit of the $E_5$ $60^\circ$ screw monodromy matrix $R_{E_5}$, as formalized in Part 08, `WavetimeP2.R_E5_orbit_eq_basalSeed` and `WavetimeP2.abMesh_63_screw_closure`), while $v^{(h)}_6, v^{(h)}_7, v^{(h)}_8$ and $v^{(h)}_9, v^{(h)}_{10}, v^{(h)}_{11}$ are the two eclipsed equilateral triangles of three neighbours each in the adjacent $B$-layers at height $z = \pm \sqrt{6}/3 = \pm\sqrt{2/3}$ (yielding the ideal HCP layer ratio $c/a = 2\sqrt{2/3}$). Note that because the upper and lower $B$-layer triangles sit directly above one another ($z \mapsto -z$ reflection symmetry rather than inversion $v \mapsto -v$), the AB shell is *non-centrosymmetric* in $3$D—yet it still preserves exact dipole cancellation and full quadratic isotropy

**Lemma `sqrt3_sq`.**
$$
(\sqrt3)^2=3.
$$

**Lemma `sqrt6_sq`.**
$$
(\sqrt6)^2=6.
$$
*Comment.* These two algebraic rewrite lemmas eliminate square roots identically during the exact second-moment checks for `hexStarContact`.

**Lemma `cubicStarContact_sum_zero`.**
For every $i\in I$,
$$
\sum_{k=0}^5 v^{(c)}_{k,i}=0.
$$

**Lemma `cubicStarContact_second_moment`.**
For every $i,j\in I$,
$$
\sum_{k=0}^5 v^{(c)}_{k,i}v^{(c)}_{k,j}
=
2\,\delta_{ij}.
$$
*Proof.* Opposite pairs $(\pm e_m)$ contribute $2 e_{m,i} e_{m,j}$, and summing over $m = 0, 1, 2$ gives $2\delta_{ij}$. $\square$

**Lemma `hexStarContact_sum_zero`.**
For every $i\in I$,
$$
\sum_{k=0}^{11} v^{(h)}_{k,i}=0.
$$
*Proof.* In $x$: basal sum $1 + \frac{1}{2} - \frac{1}{2} - 1 - \frac{1}{2} + \frac{1}{2} = 0$, upper triangle $\frac{1}{2} - \frac{1}{2} + 0 = 0$, lower triangle $\frac{1}{2} - \frac{1}{2} + 0 = 0$. In $y$: basal pairs cancel identically, and each $B$-layer triangle sums to $\frac{\sqrt{3}}{6} + \frac{\sqrt{3}}{6} - \frac{\sqrt{3}}{3} = 0$. In $z$: upper $+3\frac{\sqrt{6}}{3}$ cancels lower $-3\frac{\sqrt{6}}{3}$. $\square$

**Lemma `hexStarContact_second_moment`.**
For every $i,j\in I$,
$$
\sum_{k=0}^{11} v^{(h)}_{k,i}v^{(h)}_{k,j}
=
4\,\delta_{ij}.
$$
*Proof.* Computing each component directly with $(\sqrt{3})^2 = 3$ and $(\sqrt{6})^2 = 6$:
- Diagonal $(0,0)$: basal $2(1) + 4(\frac{1}{4}) = 3$, plus $B$-layers $4(\frac{1}{4}) = 1$; total $= 4$.
- Diagonal $(1,1)$: basal $4(\frac{3}{4}) = 3$, plus $B$-layers $4(\frac{3}{36}) + 2(\frac{3}{9}) = \frac{1}{3} + \frac{2}{3} = 1$; total $= 4$.
- Diagonal $(2,2)$: basal $0$, plus $B$-layers $6(\frac{6}{9}) = 4$; total $= 4$.
- Off-diagonal $(0,1)$: basal pairs contribute $0$; in each $B$-layer, $\frac{1}{2}\cdot\frac{\sqrt{3}}{6} + (-\frac{1}{2})\cdot\frac{\sqrt{3}}{6} + 0 = 0$.
- Off-diagonal $(0,2)$ and $(1,2)$: the $z \mapsto -z$ symmetry cancels the upper and lower $B$-layer contributions identically. $\square$

*Comment.* Both contact shells are isotropic up to their exact coordination weight $Z/d$: $6/3 = 2$ for the cubic star and $12/3 = 4$ for the hexagonal close-packed AB shell. (Note that any unit-norm isotropic shell in $\mathbb{R}^d$ necessarily satisfies $\sum_{k=0}^{Z-1} v_{k,i} v_{k,j} = \frac{Z}{d}\delta_{ij}$, since taking the trace over $i = j$ gives $\sum_{k=0}^{Z-1} \|v_k\|^2 = Z$.) Consequently, for any smooth scalar field $\phi$, the discrete stencil average satisfies
$$
\frac{1}{Z}\sum_{k=0}^{Z-1}\phi(x + h v_k)
= \phi(x) + \frac{h^2}{2d}\,\Delta\phi(x) + O(h^3)
= \phi(x) + \frac{h^2}{6}\,\Delta\phi(x) + O(h^3)
$$
for *both* shells (with the AB mesh providing twice the directional sampling density of the cubic star, natural $6_3$ screw closure under $R_{E_5}$, and the close-packed geometry of Nelson, 2026a; compare Part 08, `WavetimeP2.discrete_harmonic_bridge_tendsto`). Note that *fourth*-order isotropy is not needed for second-order elliptic operators like the 3D Laplacian or the Ollivier–Ricci limit.

### 3.4.3 Unified 10-Mode Multipole Count

**Theorem `weaveCell_multipole_10modes`.**
The following all hold:
$$
\begin{aligned}
&\forall M,\quad
M_{ij}=\frac{\operatorname{tr}_3 M}{3}\delta_{ij}+\operatorname{tf}M_{ij}
\ \text{ and }\
\sum_{i=0}^2\operatorname{tf}M_{ii}=0,\\
&\{B_0,\dots,B_5\}\ \text{is linearly independent},\\
&\{e_0,\dots,e_9\}\ \text{is linearly independent},\\
&\sum_{k=0}^5 v^{(c)}_{k,i}=0
\quad\text{and}\quad
\sum_{k=0}^{11} v^{(h)}_{k,i}=0
\quad\text{for all }i,\\
&\sum_{k=0}^5 v^{(c)}_{k,i}v^{(c)}_{k,j}=2\delta_{ij},\\
&\sum_{k=0}^{11} v^{(h)}_{k,i}v^{(h)}_{k,j}=4\delta_{ij}.
\end{aligned}
$$
*Comment.* Together these identities encode the $1+3+1+5=10$ ADM mode count: one scale factor, three momentum components, one trace/shear degree, and five symmetric traceless modes, with the isotropic contact moments supporting the multipole interpretation. Table 5 summarizes how the ten modes organize by $\mathrm{SO}(3)$ multipole rank and connect directly to the other modules of `WavetimeP2`.

| Sector | Count | $\mathrm{SO}(3)$ Rank ($\ell$) | Algebraic / Geometric Representative | Role in Wavetime Paper 2 |
| :--- | :---: | :---: | :--- | :--- |
| Tick / lapse rate | $1$ | $\ell = 0$ (scalar) | $\tau(p) = (1+m(p))^{-1}$ | Local clock slowing & Hamiltonian constraint (Part 02) |
| Shift / swirl flow | $3$ | $\ell = 1$ (vector) | $\beta^i(p)$, momentum $J_i$ | Frame-dragging & Bowen–York spin (Part 08, `bowenYorkK_divergence_free`) |
| Isotropic expansion | $1$ | $\ell = 0$ (trace) | $\frac{1}{3}(\operatorname{tr}_3 K)\delta_{ij}$ | Mitosis volume cost & FRW Hubble flow (Parts 02, 04) |
| Anisotropic shear / TT | $5$ | $\ell = 2$ (sym. traceless) | $\operatorname{tf} K_{ij}$, $\operatorname{tf} \gamma_{ij}$ | Gravitational waves, Kasner shear, backreaction (Parts 02, 04, 08) |
| **Total** | **$10$** | **$1+3+1+5$** | `weaveCellModeBasis` ($\mathbb{R}^{10}$) | Complete cell-level ADM kinematical state |

*Table 5: Multipole organization of the $10 = 1 + 3 + 1 + 5$ ADM weave-cell degrees of freedom codified in `WavetimeP2.weaveCell_multipole_10modes` (compare the $6 = 1 + 5$ decomposition of symmetric $3\times 3$ tensors in `symmetric3Basis`).*

Figure 5 shows the 12-neighbour AB hexagonal contact shell together with the Gray–Vanhecke ball-volume defect that identifies the scalar curvature coefficient.

---

![](figures/fig05_ab_shell_10modes.pdf)

*Figure 5: Exact AB hexagonal contact shell and Gray–Vanhecke ball-volume defect (`WavetimeP2.hexStarContact_second_moment`, `weaveCell_multipole_10modes`). (a) Three-dimensional projection of the 12 unit neighbours (6 basal $A$-layer, 3 upper and 3 lower $B$-layer) with isotropic second moment $4\delta_{ij}$. (b) Geodesic ball-volume ratio $V_B(r)/V_{\mathrm{Eucl}}(r)=1-(R^{(3)}/30)r^2$ for positive, zero, and negative scalar curvature, with inset showing the $10=1+3+1+5$ ADM weave-cell mode decomposition.*

## 3.5 Finite Optimal Transport and Ollivier–Ricci Curvature

On a weighted metric graph $(V, d)$ carrying a Markov transition kernel $p \mapsto \mu_p$, the **Ollivier–Ricci curvature** (Ollivier, 2009) of an edge $(p, q)$ with $d(p, q) > 0$ is
$$
\kappa_{\mathrm{OR}}(p, q) := 1 - \frac{W_1(\mu_p, \mu_q)}{d(p, q)},
$$
where $W_1(\mu, \nu) = \inf_{\pi \in \Pi(\mu, \nu)} \sum_{x,y \in V} \pi(x, y)\,d(x, y)$ is the $1$-Wasserstein (earth-mover's) distance (Villani, 2009). In the continuum limit of a smooth $d$-manifold $(M, \gamma)$ where $\mu_p$ is the uniform measure on a geodesic ball of small radius $h$, Ollivier (2009, Proposition 6) proved that for unit tangent vector $\hat{e}$ pointing from $p$ to $q$,
$$
\kappa_{\mathrm{OR}}(p, q) = \frac{h^2}{2(d+2)}\,\operatorname{Ric}^{(d)}(\hat{e}, \hat{e}) + O(h^3)
= \frac{h^2}{10}\,\operatorname{Ric}^{(3)}(\hat{e}, \hat{e}) + O(h^3)
\qquad (d = 3),
$$
while for a lazy walk staying at $p$ with probability $\alpha_{\mathrm{lazy}}$ and stepping uniformly onto the geodesic sphere of radius $h$ with probability $1 - \alpha_{\mathrm{lazy}}$, the prefactor is $\frac{(1 - \alpha_{\mathrm{lazy}})h^2}{2d} = \frac{(1 - \alpha_{\mathrm{lazy}})h^2}{6}$.
Notice how this pairs with the scalar-curvature ball-volume defect of §3.3: averaging $\operatorname{Ric}^{(3)}(\hat{e}, \hat{e})$ over an isotropic contact shell (`cubicStarContact` or `hexStarContact`, where $\frac{1}{Z}\sum_k \hat{e}_k^i \hat{e}_k^j = \frac{1}{3}\delta^{ij}$) yields $\frac{1}{3}R^{(3)}$. Thus synthetic transport curvature on the weave reproduces directional Ricci curvature *before* averaging, and scalar curvature *after* averaging over the $12$ AB neighbours.

To certify exact values of $W_1(\mu, \nu)$ in Lean without invoking heavy linear-programming solvers, it suffices to prove **finite Kantorovich weak duality**: exhibiting one feasible primal coupling $\pi$ and one $1$-Lipschitz dual potential $f$ with $C_d(\pi) = D_f(\mu, \nu)$ simultaneously certifies both the upper bound and the matching lower bound across *every* possible coupling $\pi' \in \Pi(\mu, \nu)$.

**Structure `FiniteCoupling`.**
A finite coupling of measures $\mu,\nu:V\to\mathbb R$ on a finite type $V$ is a matrix $\pi:V\times V\to\mathbb R$ satisfying
$$
\sum_{q\in V}\pi(p,q)=\mu(p),\qquad
\sum_{p\in V}\pi(p,q)=\nu(q),\qquad
\pi(p,q)\ge0.
$$

**Declaration `finiteTransportCost`.**
$$
C_d(\pi):=\sum_{p,q\in V}\pi(p,q)\,d(p,q).
$$

**Declaration `finiteDualValue`.**
$$
D_f(\mu,\nu):=\sum_{p\in V}f(p)\bigl(\mu(p)-\nu(p)\bigr).
$$

**Declaration `finiteLipschitz1`.**
$$
f\ \text{is $1$-Lipschitz}
\quad\Longleftrightarrow\quad
|f(p)-f(q)|\le d(p,q)\ \ \forall p,q\in V.
$$

**Theorem `finite_coupling_cost_ge_dual`.**
If $\pi$ is a finite coupling of $\mu,\nu$ and $f$ is $1$-Lipschitz for $d$, then
$$
D_f(\mu,\nu)\le C_d(\pi).
$$
*Proof and comment.* Substituting the row and column marginal identities $\mu(p) = \sum_{q\in V}\pi(p,q)$ and $\nu(q) = \sum_{p\in V}\pi(p,q)$ into $D_f(\mu, \nu)$ and exchanging the finite sums gives
$$
\begin{aligned}
D_f(\mu,\nu)
&= \sum_{p\in V} f(p)\sum_{q\in V}\pi(p,q)
   - \sum_{q\in V} f(q)\sum_{p\in V}\pi(p,q) \\
&= \sum_{p,q\in V} \pi(p,q)\,\bigl(f(p) - f(q)\bigr) \\
&\le \sum_{p,q\in V} \pi(p,q)\,|f(p) - f(q)|
 \le \sum_{p,q\in V} \pi(p,q)\,d(p,q)
 = C_d(\pi),
\end{aligned}
$$
where the final inequality uses $\pi(p,q) \ge 0$ and the $1$-Lipschitz bound $|f(p)-f(q)| \le d(p,q)$. This is the finite Kantorovich dual inequality. Consequently, if a coupling is found whose cost equals the dual value of a $1$-Lipschitz test function (exact complementary slackness: $f(p) - f(q) = d(p,q)$ on $\operatorname{supp}\pi$), it is globally optimal over all couplings. $\square$

### 3.5.1 Flat Six-Cycle $C_6$ ($\kappa = 0$)

The six-cycle $C_6$ models a discrete flat $1$-dimensional circle (analogous to a zero-curvature lattice edge with no shared triangles and no branching). For adjacent vertices $0$ and $1$, the lazy random-walk measures $\mu_{C_6,0}, \mu_{C_6,1}$ stay put with probability $1/3$ and hop to each neighbour with probability $1/3$.

**Declarations `cycle6Dist`, `muC6_0`, `muC6_1`, `piC6`, `fC6`.**
On the cyclic graph $C_6$ with vertices $0,\dots,5$,
$$
d_{C_6}(i,j):=\min\bigl((i+6-j)\bmod6,\ (j+6-i)\bmod6\bigr).
$$
The measures and coupling are
$$
\mu_{C_6,0}=\frac13(\delta_0+\delta_1+\delta_5),\qquad
\mu_{C_6,1}=\frac13(\delta_0+\delta_1+\delta_2),
$$
$$
\pi_{C_6}=\frac13\bigl(\delta_{(0,0)}+\delta_{(1,1)}+\delta_{(5,2)}\bigr).
$$
A $1$-Lipschitz test function is
$$
f_{C_6}(0)=2,\quad f_{C_6}(1)=1,\quad f_{C_6}(2)=0,\quad
f_{C_6}(3)=1,\quad f_{C_6}(4)=2,\quad f_{C_6}(5)=3.
$$
*Complementary slackness check.* The shared mass $\frac{1}{3}$ on $0$ and $\frac{1}{3}$ on $1$ stays put at cost $0$, while the remaining mass $\frac{1}{3}$ moves from vertex $5$ to vertex $2$ across distance $d_{C_6}(5,2) = 3$, giving cost $\frac{1}{3}\cdot 3 = 1$. On the dual side, $f_{C_6}(5) - f_{C_6}(2) = 3 - 0 = 3 = d_{C_6}(5,2)$ is tight, while every adjacent step around $C_6$ changes $f_{C_6}$ by $\pm 1$, ensuring $|f_{C_6}(i)-f_{C_6}(j)| \le d_{C_6}(i,j)$.

**Lemmas `coupling_C6`, `cost_C6`, `lipschitz_fC6`, `dual_C6`.**
The above data satisfy
$$
\operatorname{FiniteCoupling}(\mu_{C_6,0},\mu_{C_6,1},\pi_{C_6}),
\qquad
C_{d_{C_6}}(\pi_{C_6})=1,
$$
$$
f_{C_6}\ \text{is $1$-Lipschitz},
\qquad
D_{f_{C_6}}(\mu_{C_6,0},\mu_{C_6,1})=1.
$$

**Lemma `optimalCost_C6`.**
$$
C_{d_{C_6}}(\pi_{C_6})=1
\quad\text{and}\quad
\forall \pi\ \text{coupling},\quad 1\le C_{d_{C_6}}(\pi).
$$
*Proof.* Direct application of `finite_coupling_cost_ge_dual` to `lipschitz_fC6` and `dual_C6`. Thus the optimal transport cost on $C_6$ is exactly $W_1 = 1$, and $\kappa_{\mathrm{OR}}(0,1) = 1 - 1/1 = 0$. $\square$

### 3.5.2 Complete Graph $K_3$ ($\kappa = +3/4 > 0$)

The triangle $K_3$ is the minimal discrete graph with positive curvature: the two endpoints $0$ and $1$ share a common neighbour $2$, so their lazy random-walk neighbourhoods overlap heavily and transport requires moving only a small fraction of mass.

**Declarations `k3Dist`, `muK3_0`, `muK3_1`, `piK3`, `fK3`.**
On the complete graph with three vertices,
$$
d_{K_3}(i,j)=\begin{cases}0,&i=j,\\1,&i\neq j,\end{cases}
$$
$$
\mu_{K_3,0}=\frac12\delta_0+\frac14\delta_1+\frac14\delta_2,
\qquad
\mu_{K_3,1}=\frac14\delta_0+\frac12\delta_1+\frac14\delta_2,
$$
$$
\pi_{K_3}=\frac14\bigl(
\delta_{(0,0)}+\delta_{(1,1)}+\delta_{(2,2)}+\delta_{(0,1)}
\bigr),
$$
and
$$
f_{K_3}(0)=1,\qquad f_{K_3}(1)=f_{K_3}(2)=0.
$$
*Note on the laziness weight.* With laziness $\alpha = 1/2$ and uniform hopping probability $1/4$ to each of the two other vertices, $\mu_{K_3,0} - \mu_{K_3,1} = \frac{1}{4}(\delta_0 - \delta_1)$, so moving $\frac{1}{4}$ mass across $d_{K_3}(0,1) = 1$ yields $W_1 = 1/4$ and $\kappa_{\mathrm{OR}}(0,1) = 1 - 1/4 = +3/4$. (The same triangle with a tick-slowed mass placed on vertex $1$ will be deformed continuously in §3.7.)

**Lemmas `coupling_K3`, `cost_K3`, `lipschitz_fK3`, `dual_K3`.**
$$
\operatorname{FiniteCoupling}(\mu_{K_3,0},\mu_{K_3,1},\pi_{K_3}),
\qquad
C_{d_{K_3}}(\pi_{K_3})=\frac14,
$$
$$
f_{K_3}\ \text{is $1$-Lipschitz},
\qquad
D_{f_{K_3}}(\mu_{K_3,0},\mu_{K_3,1})=\frac14.
$$

**Lemma `optimalCost_K3`.**
$$
C_{d_{K_3}}(\pi_{K_3})=\frac14
\quad\text{and}\quad
\forall \pi\ \text{coupling},\quad \frac14\le C_{d_{K_3}}(\pi).
$$
*Proof.* Direct application of `finite_coupling_cost_ge_dual` to `lipschitz_fK3` and `dual_K3`. $\square$

### 3.5.3 Double-Star Tree $S(2,2)$ ($\kappa = -1/2 < 0$)

The double-star tree $S(2,2)$ models negative (hyperbolic, branching) curvature: traversing the central bridge $(0,1)$ separates the two leaves $\{2,3\}$ attached to $0$ from the two leaves $\{4,5\}$ attached to $1$ across graph distance $3$, forcing the optimal transport plan to pay more than the edge length $d(0,1) = 1$.

**Declarations `treeDist`, `muS2_0`, `muS2_1`, `piS2`, `fS2`.**
On the tree with central vertices $0,1$, leaves $2,3$ attached to $0$, and leaves $4,5$ attached to $1$, $d_{S_2}$ is the graph distance. The measures and coupling are
$$
\mu_{S_2,0}=\frac14(\delta_0+\delta_1+\delta_2+\delta_3),
\qquad
\mu_{S_2,1}=\frac14(\delta_0+\delta_1+\delta_4+\delta_5),
$$
$$
\pi_{S_2}=\frac14\bigl(
\delta_{(0,0)}+\delta_{(1,1)}+\delta_{(2,4)}+\delta_{(3,5)}
\bigr).
$$
The test function is
$$
f_{S_2}(0)=2,\quad f_{S_2}(1)=1,\quad f_{S_2}(2)=3,\quad
f_{S_2}(3)=3,\quad f_{S_2}(4)=f_{S_2}(5)=0.
$$
*Complementary slackness check.* Both leaf transports $(2\to 4)$ and $(3\to 5)$ traverse the unique 3-edge path through $(0,1)$, costing $\frac{1}{4}\cdot 3 + \frac{1}{4}\cdot 3 = \frac{3}{2}$, while $f_{S_2}(2) - f_{S_2}(4) = f_{S_2}(3) - f_{S_2}(5) = 3 = d_{S_2}(2,4) = d_{S_2}(3,5)$.

**Lemmas `coupling_S2`, `cost_S2`, `lipschitz_fS2`, `dual_S2`.**
$$
\operatorname{FiniteCoupling}(\mu_{S_2,0},\mu_{S_2,1},\pi_{S_2}),
\qquad
C_{d_{S_2}}(\pi_{S_2})=\frac32,
$$
$$
f_{S_2}\ \text{is $1$-Lipschitz},
\qquad
D_{f_{S_2}}(\mu_{S_2,0},\mu_{S_2,1})=\frac32.
$$

**Lemma `optimalCost_S2`.**
$$
C_{d_{S_2}}(\pi_{S_2})=\frac32
\quad\text{and}\quad
\forall \pi\ \text{coupling},\quad \frac32\le C_{d_{S_2}}(\pi).
$$
*Proof.* Direct application of `finite_coupling_cost_ge_dual` to `lipschitz_fS2` and `dual_S2`. $\square$

### 3.5.4 Signed Curvature Examples

**Declaration `ollivierCurvature`.**
For edge length $\ell$ and Wasserstein distance $W_1$,
$$
\kappa:=\operatorname{Oll}(\ell,W_1):=1-\frac{W_1}{\ell}.
$$

**Theorem `ollivierRicci_signed_examples`.**
$$
\operatorname{Oll}(1,1)=0,\qquad
\operatorname{Oll}\!\left(1,\frac14\right)>0,\qquad
\operatorname{Oll}\!\left(1,\frac32\right)<0.
$$
*Comment.* In `Part03.lean`, `ollivierRicci_signed_examples` evaluates `ollivierCurvature` directly on the *computed* optimal transport costs `finiteTransportCost cycle6Dist piC6`, `finiteTransportCost k3Dist piK3`, and `finiteTransportCost treeDist piS2` (rather than literal numerals), rewritten via `optimalCost_C6`, `optimalCost_K3`, and `optimalCost_S2`. The flat six-cycle has curvature $0$, the complete graph $K_3$ has positive curvature $1-1/4=3/4$, and the double-star tree has curvature $1-3/2=-1/2$. Thus the finite-graph optimal transport definitions exhibit all three sign regimes—going strictly beyond $\mathrm{CAT}(0)$ non-positive curvature to capture positive gravitational focusing as well as flat and hyperbolic patches.

---

## 3.6 Tick-Weighted Optical-Distance Example

In Wavetime (Nelson, 2026c, §2), a mass distribution $m(p) \ge 0$ slows the local tick rate to $\tau(p) = (1 + m(p))^{-1}$ and stretches the effective optical path length of an edge $(p, q)$ of bare spacing $h$ to the midpoint optical distance $d_h^m(p,q) = h\bigl(1 + \frac{m(p)+m(q)}{2}\bigr)$. Before coupling this optical metric to a triangle with competing paths (§3.7), we record a degenerate sanity check on a two-vertex graph: if the *only* available transport is from $0$ to $1$ directly across the edge $(0,1)$, the metric factor cancels identically between numerator and denominator.

**Declaration `tickOpticalDist`.**
For a parameter $h$ and a local mass function $m:\{0,1\}\to\mathbb R$,
$$
d_h^m(p,q):=
\begin{cases}
0,&p=q,\\[4pt]
h\left(1+\dfrac{m(p)+m(q)}{2}\right),&p\neq q.
\end{cases}
$$

**Declarations `tickMu0`, `tickMu1`, `tickPi`.**
$$
\mu_0=\delta_0,\qquad \mu_1=\delta_1,\qquad
\pi=\delta_{(0,1)}.
$$

**Lemma `coupling_tickWeighted`.**
$$
\operatorname{FiniteCoupling}(\mu_0,\mu_1,\pi).
$$

**Lemma `cost_tickWeighted`.**
$$
C_{d_h^m}(\pi)
=
h\left(1+\frac{m(0)+m(1)}{2}\right).
$$

**Theorem `tickWeighted_curvature`.**
If
$$
h\left(1+\frac{m(0)+m(1)}{2}\right)\neq0,
$$
then
$$
\operatorname{Oll}\!\left(d_h^m(0,1),\,C_{d_h^m}(\pi)\right)=0.
$$
*Comment.* On the two-point graph the normalized edge length $d_h^m(0,1)$ and the transport cost $C_{d_h^m}(\pi)$ coincide, so the edge-normalized curvature vanishes identically: pure uniform rescaling of a single isolated edge cannot create synthetic curvature. (Crucially, normalizing by the *actual* optical distance $d_h^m(0,1)$ rather than bare $h$ eliminates any coordinate-gauge artifact.) Non-trivial mass-dependent curvature therefore requires at least three vertices and a non-trivial tick-slowed diffusion kernel, which we construct next.

---

## 3.7 Genuine Tick-Weighted $K_3$ Curvature Example

To produce a genuine, gauge-invariant dependence of Ollivier–Ricci curvature on the Wavetime local mass cost $m$, we combine three ingredients on the triangle $K_3$ with vertices $\{0, 1, 2\}$ and edge $(0, 1)$:
1. the three-site optical metric $d_{h,m}$ with bare spacing $h > 0$;
2. a mass parameter $t \ge 0$ concentrated on vertex $1$, slowing its local tick rate to $\tau_t(1) = (1 + t)^{-1}$ while keeping $\tau_t(0) = \tau_t(2) = 1$;
3. the tick-slowed transition measure $\mu_{K_3}^{\mathrm{tick}}$ obtained by scaling the off-diagonal escape probabilities out of vertex $1$ by $\tau_t(1) = (1+t)^{-1}$ (and conserving total probability by raising the staying probability at vertex $1$ to $1 - \frac{1}{2(1+t)}$).

This models Paper 1's `massCostDiffuseStep` directly on a finite graph: a heavy cell traps more probability mass in place while leaving the light neighbour's distribution $\mu_{K_3,0}$ fixed.

**Declaration `tickOpticalDist3`.**
For a parameter $h$ and mass function $m:\{0,1,2\}\to\mathbb R$,
$$
d_{h,m}(p,q):=
\begin{cases}
0,&p=q,\\[4pt]
h\left(1+\dfrac{m(p)+m(q)}{2}\right),&p\neq q.
\end{cases}
$$

**Declaration `tickMass`.**
$$
m_t(i):=\begin{cases}t,&i=1,\\0,&i\in\{0,2\}.\end{cases}
$$
*Edge lengths for $m_t$.* The two edges incident on the heavy vertex $1$ are stretched equally, while the opposite edge $(0,2)$ remains at bare length:
$$
d_{h,m_t}(0,1) = d_{h,m_t}(2,1) = h\left(1 + \frac{t}{2}\right),
\qquad
d_{h,m_t}(0,2) = h.
$$
Because $t \ge 0$ and $h > 0$, $d_{h,m_t}(0,2) = h \le h(1 + t/2) = d_{h,m_t}(0,1) = d_{h,m_t}(2,1)$, so $d_{h,m_t}$ satisfies the triangle inequality on all triples (with $d(0,2) < d(0,1)+d(2,1) = h(2+t)$ strictly for all $t \ge 0$, and $d(0,1) = h(1+t/2) < h + h(1+t/2) = d(0,2) + d(2,1)$ strictly for all $t \ge 0$).

**Declaration `muK3_tick`.**
The tick-slowed measure on $K_3$ is
$$
\mu_{K_3}^{\mathrm{tick}}(i)
=
\begin{cases}
1-\dfrac{1}{2(1+t)},&i=1,\\[8pt]
\dfrac{1}{4(1+t)},&i=0,2.
\end{cases}
$$
*Consistency check at $t = 0$.* At $t = 0$, $\mu_{K_3}^{\mathrm{tick}} = (\frac{1}{4}, \frac{1}{2}, \frac{1}{4}) = \mu_{K_3,1}$ identically, recovering the unweighted $K_3$ benchmark of §3.5.2. For all $t \ge 0$, the total probability is $\frac{1}{4(1+t)} + \bigl(1 - \frac{1}{2(1+t)}\bigr) + \frac{1}{4(1+t)} = 1$, and as $t \to \infty$ (infinite tick slowing / trapped cell) $\mu_{K_3}^{\mathrm{tick}} \to \delta_1$.

**Declaration `piK3Tick`.**
The corresponding coupling is
$$
\pi_{K_3}^{\mathrm{tick}}
=
\frac{1}{4(1+t)}\delta_{(0,0)}
+\frac{2t+1}{4(1+t)}\delta_{(0,1)}
+\frac14\delta_{(1,1)}
+\frac{t}{4(1+t)}\delta_{(2,1)}
+\frac{1}{4(1+t)}\delta_{(2,2)}.
$$

**Lemma `coupling_tickK3`.**
If $t\ge0$, then
$$
\operatorname{FiniteCoupling}(\mu_{K_3,0},\mu_{K_3}^{\mathrm{tick}},\pi_{K_3}^{\mathrm{tick}}).
$$
*Proof.* Every entry is manifestly nonnegative for $t \ge 0$. Checking the row marginals against $\mu_{K_3,0} = (\frac{1}{2}, \frac{1}{4}, \frac{1}{4})$:
- row $0$: $\frac{1}{4(1+t)} + \frac{2t+1}{4(1+t)} = \frac{2t+2}{4(1+t)} = \frac{1}{2}$;
- row $1$: $\frac{1}{4}$;
- row $2$: $\frac{t}{4(1+t)} + \frac{1}{4(1+t)} = \frac{t+1}{4(1+t)} = \frac{1}{4}$.
Checking the column marginals against $\mu_{K_3}^{\mathrm{tick}}$:
- col $0$: $\frac{1}{4(1+t)}$;
- col $1$: $\frac{2t+1}{4(1+t)} + \frac{1}{4} + \frac{t}{4(1+t)} = \frac{4t+2}{4(1+t)} = 1 - \frac{1}{2(1+t)}$;
- col $2$: $\frac{1}{4(1+t)}$. $\square$

**Lemma `cost_tickK3`.**
$$
C_{d_{h,m_t}}\!\left(\pi_{K_3}^{\mathrm{tick}}\right)
=
\frac{3t+1}{4(1+t)}\,d_{h,m_t}(0,1).
$$
*Proof.* Only the two off-diagonal entries $(0,1)$ and $(2,1)$ incur nonzero cost, and since $d_{h,m_t}(2,1) = d_{h,m_t}(0,1)$,
$$
C_{d_{h,m_t}}\!\left(\pi_{K_3}^{\mathrm{tick}}\right)
= \left(\frac{2t+1}{4(1+t)} + \frac{t}{4(1+t)}\right)d_{h,m_t}(0,1)
= \frac{3t+1}{4(1+t)}\,d_{h,m_t}(0,1).
$$
*(Note that in explicit terms this equals $\frac{h(t+2)(3t+1)}{8(1+t)}$, which grows linearly with $t$ as $t\to\infty$.)* $\square$

**Lemma `lipschitz_tickK3_dist1`.**
For $h>0$ and $t\ge0$, the function
$$
p\longmapsto d_{h,m_t}(p,1)
$$
is $1$-Lipschitz with respect to $d_{h,m_t}$.
*Proof.* Explicitly, $f(0) = f(2) = d_{h,m_t}(0,1) = h(1 + t/2)$ and $f(1) = 0$. Checking all nine pairs $(p,q)$: $|f(0)-f(2)| = 0 \le h = d_{h,m_t}(0,2)$, $|f(0)-f(1)| = d_{h,m_t}(0,1)$, and $|f(2)-f(1)| = d_{h,m_t}(2,1)$, with diagonal pairs trivial. $\square$

**Lemma `dual_tickK3`.**
For $t\ge0$,
$$
D_{\,d_{h,m_t}(\cdot,1)}(\mu_{K_3,0},\mu_{K_3}^{\mathrm{tick}})
=
\frac{3t+1}{4(1+t)}\,d_{h,m_t}(0,1).
$$
*Proof.* Since $f(1) = 0$ and $f(0) = f(2) = d_{h,m_t}(0,1)$,
$$
\begin{aligned}
D_f(\mu_{K_3,0}, \mu_{K_3}^{\mathrm{tick}})
&= d_{h,m_t}(0,1)\left[\left(\frac{1}{2} - \frac{1}{4(1+t)}\right) + \left(\frac{1}{4} - \frac{1}{4(1+t)}\right)\right] \\
&= d_{h,m_t}(0,1)\left(\frac{3}{4} - \frac{1}{2(1+t)}\right)
 = \frac{3t+1}{4(1+t)}\,d_{h,m_t}(0,1).
\end{aligned}
$$
$\square$

**Lemma `optimalCost_tickK3`.**
For $h>0$ and $t\ge0$,
$$
C_{d_{h,m_t}}\!\left(\pi_{K_3}^{\mathrm{tick}}\right)
=
\frac{3t+1}{4(1+t)}\,d_{h,m_t}(0,1),
$$
and for every coupling $\pi$ of $\mu_{K_3,0}$ and $\mu_{K_3}^{\mathrm{tick}}$,
$$
\frac{3t+1}{4(1+t)}\,d_{h,m_t}(0,1)
\le
C_{d_{h,m_t}}(\pi).
$$
*Proof.* Immediate from `cost_tickK3`, `dual_tickK3`, `lipschitz_tickK3_dist1`, and `finite_coupling_cost_ge_dual`. $\square$

**Declaration `tickK3Curvature`.**
$$
\kappa_h(t)
:=
\operatorname{Oll}\!\left(
d_{h,m_t}(0,1),\,
C_{d_{h,m_t}}\!\left(\pi_{K_3}^{\mathrm{tick}}\right)
\right).
$$

**Theorem `tickK3Curvature_eq`.**
For $h>0$ and $t\ge0$,
$$
\kappa_h(t)=\frac{t+3}{4(1+t)}.
$$
*Proof and comment.* Since $h > 0$ and $t \ge 0$, $d_{h,m_t}(0,1) = h(1+t/2) > 0$, so the optical edge length cancels *exactly* in the ratio $C/d_{h,m_t}(0,1) = (3t+1)/(4(1+t))$. Subtracting from $1$ gives
$$
1-\frac{3t+1}{4(1+t)}
=\frac{t+3}{4(1+t)}.
$$
Equivalently, $\kappa_h(t) = \frac{1}{4} + \frac{1}{2(1+t)}$. Crucially, $\kappa_h(t)$ is *strictly independent of the lattice spacing $h$* (scale invariance) while retaining a genuine, non-trivial dependence on the dimensionless tick-slowing parameter $t$. $\square$

**Theorem `tickWeighted_K3_curvature_strict_decreasing`.**
For $h>0$, $0\le t<t'$,
$$
\kappa_h(t')<\kappa_h(t).
$$
*Proof and comment.* Using the partial-fraction decomposition $\kappa_h(t) = \frac{1}{4} + \frac{1}{2(1+t)}$ (whose derivative is $\kappa_h'(t) = -\frac{1}{2(1+t)^2} < 0$), for $0 \le t < t'$ we have $0 < 1 + t < 1 + t'$ and hence $\frac{1}{2(1+t')} < \frac{1}{2(1+t)}$. Thus the tick-weighted curvature decreases strictly with the local mass parameter $t$, reflecting the fact that pinning more probability mass onto vertex $1$ forces a larger fraction of $\mu_{K_3,0}$ to be transported across the full optical distance to reach it. $\square$

**Theorem `tickWeighted_K3_curvature_values`.**
For $h>0$,
$$
\kappa_h(0)=\frac34,\qquad
\kappa_h(1)=\frac12.
$$
*Comment.* At $t = 0$ the formula smoothly recovers the unweighted $K_3$ curvature $+3/4$ (§3.5.2); at $t = 1$ (local tick rate halved, $\tau = 1/2$) the curvature drops to $+1/2$; and in the extreme trapping limit $t \to \infty$ ($\tau \to 0$), $\kappa_h(t) \downarrow +1/4 > 0$ (the remaining shared probability $\frac{1}{4}$ already resting on vertex $1$ keeps the triangle strictly positively curved).

*(Physical remark on interpretation.)* Notice why $\kappa_h(t)$ decreases here as $t$ increases on vertex $1$ while remaining strictly positive: in this minimal one-sided test, vertex $1$'s kernel is pinned ($\mu_{K_3}^{\mathrm{tick}} \to \delta_1$) while vertex $0$'s kernel stays unperturbed ($\mu_{K_3,0}$), measuring the *asymmetric trapping cost* of transporting mass from a light neighbour into a clock-slowed cell. In a continuum gravitational limit, both endpoint kernels respond symmetrically to the full spatial metric $\gamma_{ij}$ and optical distance, recovering $\kappa_{\mathrm{OR}} \sim \frac{h^2}{10}\operatorname{Ric}^{(3)}(\hat{e},\hat{e})$ (for uniform balls of radius $h$).

Figure 6 charts the primal–dual Ollivier–Ricci curvatures of finite and tick-weighted graphs, including the monotone response of the $K_3$ edge to local tick slowing.

---

![](figures/fig06_ollivier_ricci_graphs.pdf)

*Figure 6: Primal–dual verified Ollivier–Ricci curvature on finite and tick-weighted graphs (`WavetimeP2.ollivierRicci_signed_examples`, `tickK3Curvature_eq`, `tickWeighted_K3_curvature_strict_decreasing`). (a) Exact Wasserstein costs $W_1$ and curvatures $\kappa$ for $K_3$ ($+3/4$), $C_6$ ($0$), and double-star $S(2,2)$ ($-1/2$). (b) Tick-weighted $K_3$ curvature $\kappa_{\mathrm{tick}}(0,1;t)=(t+3)/(4(1+t))$ strictly decreasing with local mass cost $t$ at vertex $1$.*

## 3.8 Formalization Crosswalk, Epistemic Boundaries, and Axiom Audit

### 3.8.1 Declaration Crosswalk and Epistemic Ledger

Table 6 maps all **92 declarations** (1 structure, 39 public definitions, 46 public theorems/lemmas, and 6 private helper lemmas) of `WavetimeP2/Part03.lean` to their formal hypotheses and epistemic status, maintaining the four-category discipline of Paper 1 (Nelson, 2026c, Table 4).

| Group | Qualified Declarations (`WavetimeP2.*`) | Key Hypotheses | Epistemic Status |
| :--- | :--- | :--- | :--- |
| Relative-tick defs | `relativeTickCochain`, `relativeTickTransport` | None | Adopted definitions |
| Tick cochain & cocycle | `relativeTickCochain_invariant_shift`, `relativeTickCochain_antisymm`, `relativeTickTransport_cocycle`, `relativeTickTransport_antisymm`, `relativeTickTransport_cycle_trivial`, `relativeTickTransport_self` | None | Derived theorems |
| Ball-volume defs | `ballVolS3`, `ballVolH3` | None | Adopted definitions |
| Private Taylor/limit helpers | `sin_taylor_littleO`, `sinh_taylor_littleO`, `tendsto_error_div_x5`, `tendsto_fracS3`, `tendsto_fracH3`, `tendsto_div_pos_nhdsGT_zero` | $c > 0$ (last lemma) | Private helper lemmas |
| Ball-volume curvature defects | `ballVolume_S3_ricciScalar_defect`, `ballVolume_H3_ricciScalar_defect` | $a > 0$ | Derived theorems |
| Matrix & mode defs | `kronecker3`, `trace3`, `tracelessPart`, `symmetric3Basis`, `weaveCellModeBasis` | None | Adopted definitions |
| Trace–traceless & basis | `symmetric_trace_traceless_decomp`, `symmetric3Basis_linearIndependent`, `symmetric3Basis_span` | $M_{ij}=M_{ji}$ (span) | Derived theorems |
| Contact-shell defs & roots | `cubicStarContact`, `hexStarContact`, `sqrt3_sq`, `sqrt6_sq` | None | Defs + derived lemmas |
| Contact-shell moments & 10 modes | `cubicStarContact_sum_zero`, `cubicStarContact_second_moment`, `hexStarContact_sum_zero`, `hexStarContact_second_moment`, `weaveCell_multipole_10modes` | None | Derived lemmas/theorem |
| Finite OT framework | `FiniteCoupling`, `finiteTransportCost`, `finiteDualValue`, `finiteLipschitz1`, `finite_coupling_cost_ge_dual` | Finite $V$, coupling, $1$-Lip | Struct, defs + theorem |
| Flat six-cycle $C_6$ | `cycle6Dist`, `muC6_0`, `muC6_1`, `piC6`, `fC6`, `coupling_C6`, `cost_C6`, `lipschitz_fC6`, `dual_C6`, `optimalCost_C6` | None | Defs + derived lemmas |
| Complete graph $K_3$ | `k3Dist`, `muK3_0`, `muK3_1`, `piK3`, `fK3`, `coupling_K3`, `cost_K3`, `lipschitz_fK3`, `dual_K3`, `optimalCost_K3` | None | Defs + derived lemmas |
| Double-star tree $S(2,2)$ | `treeDist`, `muS2_0`, `muS2_1`, `piS2`, `fS2`, `coupling_S2`, `cost_S2`, `lipschitz_fS2`, `dual_S2`, `optimalCost_S2` | None | Defs + derived lemmas |
| Curvature def & signed trio | `ollivierCurvature`, `ollivierRicci_signed_examples` | None | Def + derived theorem |
| Two-site tick optical example | `tickOpticalDist`, `tickMu0`, `tickMu1`, `tickPi`, `coupling_tickWeighted`, `cost_tickWeighted`, `tickWeighted_curvature` | $h(1+(m(0)+m(1))/2) \neq 0$ (thm) | Defs + derived lemmas/thm |
| Tick-weighted $K_3$ defs | `tickOpticalDist3`, `tickMass`, `muK3_tick`, `piK3Tick`, `tickK3Curvature` | None | Adopted definitions |
| Tick-weighted $K_3$ theorems | `coupling_tickK3`, `cost_tickK3`, `lipschitz_tickK3_dist1`, `dual_tickK3`, `optimalCost_tickK3`, `tickK3Curvature_eq`, `tickWeighted_K3_curvature_strict_decreasing`, `tickWeighted_K3_curvature_values` | $t \ge 0$ (`coupling`, `dual`); $h > 0, t \ge 0$ (`lip`, `opt`, `eq`, `dec`); $h > 0$ (`values`) | Derived lemmas/theorems |

*Table 6: Complete crosswalk of all 92 declarations (1 structure, 39 public definitions, 46 public theorems/lemmas, and 6 private helper lemmas) in `WavetimeP2/Part03.lean`.*

### 3.8.2 Explicit Epistemic Boundaries

1. **Exactness of `relativeTickTransport` versus global winding:** `relativeTickTransport_cycle_trivial` proves trivial holonomy around closed loops for exact coboundaries $d_0 n$. Non-trivial global holonomy (e.g. $H^1(E_5;\mathbb{Z}) \cong \mathbb{Z}$ for cosmic birefringence) requires non-exact $1$-cocycles formalized in Part 07 (`WavetimeP2.R_E5_sub_one_surjective`), not `relativeTickCochain`.
2. **Ball-volume defect scope:** `ballVolume_S3_ricciScalar_defect` and `ballVolume_H3_ricciScalar_defect` prove the Gray–Vanhecke small-ball coefficient $R^{(3)}/30$ for the two constant-curvature 3D model spaces $S^3(a)$ and $H^3(a)$ using their closed-form volumes. Proving the asymptotic expansion on an arbitrary inhomogeneous Riemannian 3-manifold lies outside `Part03.lean`.
3. **Continuum Ollivier–Ricci limit:** The asymptotic relation $\kappa_{\mathrm{OR}}(p,q) = \frac{h^2}{10}\operatorname{Ric}^{(3)}(\hat{e},\hat{e}) + O(h^3)$ (and its lazy spherical-shell counterpart) is cited from Ollivier (2009) as continuum motivation. `Part03.lean` formally proves finite Kantorovich weak duality and exact values on the discrete models $C_6$, $K_3$, $S(2,2)$, the two-site graph, and the one-sided tick-slowed $K_3$ family; it does *not* formalize a full discrete-to-continuum convergence theorem for $W_1$ on sequences of curved hexagonal meshes.
4. **One-sided tick-slowing model:** In §3.7, only vertex $1$ carries mass $t$ while $\mu_{K_3,0}$ is held fixed, cleanly isolating a scale-invariant, strictly decreasing finite-graph curvature response $\kappa_h(t) = (t+3)/(4(1+t))$ on edge $(0,1)$. Note that `tickK3Curvature` uses the exact same-edge optical distance $d_{h,m_t}(0,1)$ and the certified optimal coupling cost $C_{d_{h,m_t}}(\pi_{K_3}^{\mathrm{tick}})$ (`optimalCost_tickK3`), resolving the normalization subtlety highlighted in §3.6.
5. **Mode basis versus dynamical evolution:** `weaveCell_multipole_10modes` certifies the algebraic mode decomposition ($1 + 3 + 1 + 5 = 10$) and the exact first and second contact-shell moments ($2\delta_{ij}$ and $4\delta_{ij}$). Dynamical coupling of the AB hexagonal shell to the ADM equations and the $E_5$ screw-closure selection rules are treated in Parts 02, 07, and 08 (`WavetimeP2.abMesh_63_screw_closure`, `WavetimeP2.bianchiI_kasner_constraint`, `WavetimeP2.discrete_harmonic_bridge_tendsto`).

### 3.8.3 Axiom Audit

The Lean file `WavetimeP2/Part03.lean` closes with **26 explicit `#print axioms` checks** covering:
`relativeTickCochain_invariant_shift`, `relativeTickCochain_antisymm`, `relativeTickTransport_cocycle`, `relativeTickTransport_antisymm`, `relativeTickTransport_cycle_trivial`, `relativeTickTransport_self`, `ballVolume_S3_ricciScalar_defect`, `ballVolume_H3_ricciScalar_defect`, `symmetric_trace_traceless_decomp`, `symmetric3Basis_linearIndependent`, `symmetric3Basis_span`, `cubicStarContact_sum_zero`, `cubicStarContact_second_moment`, `hexStarContact_sum_zero`, `hexStarContact_second_moment`, `finite_coupling_cost_ge_dual`, `optimalCost_C6`, `optimalCost_K3`, `optimalCost_S2`, `weaveCell_multipole_10modes`, `tickWeighted_curvature`, `optimalCost_tickK3`, `tickK3Curvature_eq`, `tickWeighted_K3_curvature_strict_decreasing`, `tickWeighted_K3_curvature_values`, and `ollivierRicci_signed_examples`.

*(The 20 auxiliary public lemmas—`sqrt3_sq`, `sqrt6_sq`, `coupling_C6`, `cost_C6`, `lipschitz_fC6`, `dual_C6`, `coupling_K3`, `cost_K3`, `lipschitz_fK3`, `dual_K3`, `coupling_S2`, `cost_S2`, `lipschitz_fS2`, `dual_S2`, `coupling_tickWeighted`, `cost_tickWeighted`, `coupling_tickK3`, `cost_tickK3`, `lipschitz_tickK3_dist1`, and `dual_tickK3`—plus the 6 private helper lemmas—`sin_taylor_littleO`, `sinh_taylor_littleO`, `tendsto_error_div_x5`, `tendsto_fracS3`, `tendsto_fracH3`, and `tendsto_div_pos_nhdsGT_zero`—are invoked inside those 26 printed theorems, so their axiom dependencies are checked transitively.)* All 26 printed declarations compile cleanly without `sorry`, `admit`, custom axioms, `native_decide`, `unsafe`, or `partial`, and depend transitively only on the three standard Lean 4 logical axioms (`propext`, `Classical.choice`, `Quot.sound`).

---

# 4. Variational Monopole and Multipole Weave Mitosis, the Wave-Speed Floor, and Buchert Backreaction with Shear

## 4.1 Motivation, Variational Mitosis, and Overview of Results

Paper 1 (Nelson, 2026c, §§8.2–8.4) introduced expanding monopole-contained weave cells and inhomogeneous cosmological averaging, establishing three foundational results: (i) constant-density cell creation obeys the vacuum equation of state $p = -\rho_{\mathrm{cell}}$, $w = -1$ (`Wavetime.monopoleCell_eos_neg_one`), while scale-drifting containment shifts $w_{\mathrm{eff}}$ away from $-1$ (`Wavetime.imperfectContainment_eos`, breaking the $\Lambda\mathrm{CDM}$ degeneracy `Wavetime.weaveExpansion_hubble_degeneracy`); (ii) regulated cell division prevents light from halting (`Wavetime.expandingWeave_lightSpeed_floor`, contrasting with `Wavetime.staticWeave_lightSpeed_tendsto_zero`); and (iii) volume averaging over patches with different local expansion rates produces positive kinematic backreaction $2\operatorname{Var}_V(H)$ (`Wavetime.macroAccel_eq_avg_add_two_var`, `Wavetime.macroAccel_with_monopoleCell`).

Yet Paper 1 (§9.2) left four crisp dynamical gaps open—gaps sharpened further by the earlier sections of this paper:

1. **Why do weave cells divide?** Paper 1 postulated a regulation rule keeping local mass cost $m \le m_{\mathrm{crit}}$ without deriving the critical threshold from an energy principle. Here we pair the $a_0 = 1$ heat-kernel volume creation energy $\rho_{\mathrm{cell}} V$ (Part 02, `WavetimeP2.heatKernel3D_S3_seeley_dewitt_a0_a1`) with a congestion penalty $\kappa Q^2/V$ and prove both the unique continuous equilibrium volume $V_*$ and the exact discrete doubling threshold $Q/V > \sqrt{2\rho/\kappa}$, yielding an unconditional, strictly positive covariant wave-speed floor.
2. **What happens to higher multipoles?** Part 01 proved that splitting a single $\ell = 0$ monopole into two half-monopoles preserves total mass, cancels the $\ell = 1$ dipole identically, and necessarily turns on an $\ell = 2$ quadrupole that violates static conformal flatness (`WavetimeP2.mitosis_twoMonopole_dipole_vanishes_quadrupole_nonzero`, `WavetimeP2.conformallyFlat_mitosis_noGo`). Part 02 (`WavetimeP2.adm_kinetic_multipole_split`) and Part 03 (`WavetimeP2.weaveCell_multipole_10modes`) isolated the corresponding $1+3+1+5 = 10$ ADM weave-cell modes. Here we show that exterior $\ell$-pole energy scales as $V^{-(2\ell+1)/3}$—so higher multipoles diverge strictly faster under compression—and formulate *anisotropic/axial mitosis*, proving exact thresholds under which splitting along the overloaded axis beats isotropic splitting and strictly reduces quadrupole shear variance (*dynamical isotropization*).
3. **How does imperfect containment shift dark energy?** We derive $w = -1$ directly from $E_{\mathrm{vac}} = \rho_{\mathrm{cell}} V$ via the adiabatic first law and formalize the power-law drift $\rho_{\mathrm{cell}}(a) = \rho_0 a^{-\delta} \implies w_{\mathrm{eff}} = -1 + \delta/3$ cleanly as a single-line differentiable derivation.
4. **Does anisotropic $\ell = 2$ shear undo kinematic backreaction?** Paper 1's finite-patch averaging assumed purely isotropic local volumes $V_p = a_p^3$ (omitting shear $\sigma_p$). Here we prove the full finite-patch Buchert backreaction identity *including* anisotropic shear $-2\langle\sigma^2\rangle_V$, yielding the exact sign criterion $Q_D > 0 \iff 3\operatorname{Var}_V(H) > \langle\sigma^2\rangle_V$.

The formal counterpart to this section is the Lean 4 module `WavetimeP2/Part04.lean` (**17 public definitions and 14 public theorems — 31 declarations in total**, with 0 private helper lemmas, 14 explicit `#print axioms` checks, zero `sorry`, and strictly standard axioms). Four connected pillars are established:

1. **Variational cell free energy, mitosis threshold, and covariant wave-speed floor (§§4.2–4.4).** Minimizing $F(V;\rho,\kappa,Q) = \rho V + \kappa Q^2/V$ fixes the unique global minimum $V_* = Q\sqrt{\kappa/\rho}$ (`WavetimeP2.cellFreeEnergy_unique_min`), triggers discrete doubling $V \mapsto 2V$ iff $Q/V > \sqrt{2\rho/\kappa}$ (`WavetimeP2.mitosis_threshold_iff`), and enforces the unconditional wave-speed floor $c_{\mathrm{eff}} \ge c/(1 + \sqrt{2\rho/\kappa}) > 0$ (`WavetimeP2.mitosis_lightSpeed_floor`).
2. **Vacuum equation of state and imperfect containment (§4.5).** Differentiating $E_{\mathrm{vac}} = \rho V$ proves $p = -\rho$, $w = -1$ without postulating a separate dark-energy fluid (`WavetimeP2.mitosis_chemicalPotential_eos_neg_one`), while $\rho(a) = \rho_0 a^{-\delta}$ shifts the effective equation of state to $w_{\mathrm{eff}} = -1 + \delta/3$ (`WavetimeP2.imperfect_containment_w_eff`).
3. **Multipole energy hierarchy and anisotropic/axial mitosis (§§4.6–4.7).** Exterior energy $E_\ell(V) = C V^{-(2\ell+1)/3}$ drives higher multipoles to dominate under compression (`WavetimeP2.multipole_exterior_energy_scaling`); axial doubling along the overloaded $z$-axis pays the same $+\rho V$ creation cost as isotropic $2^{1/3}$ splitting (`WavetimeP2.mitosis_both_double_volume`), beats isotropic splitting above a sharp squared-load fraction $\frac{4}{3}(1 - 2^{-2/3}) \approx 49.34\%$ (`WavetimeP2.axial_vs_isotropic_mitosis_beats_quadrupole`), and strictly reduces quadrupole shear variance (`WavetimeP2.axial_mitosis_reduces_quadrupole_variance`).
4. **Finite-patch Buchert backreaction with shear (§4.8).** Summing the local irrotational Raychaudhuri volume equation yields $\ddot{a}_D/a_D = -\frac{4\pi G}{3}\langle\rho\rangle_V + \Lambda_{\mathrm{tot}}/3$ with $\Lambda_{\mathrm{tot}} = 8\pi G\langle\rho_{\mathrm{cell}}\rangle_V + 6\operatorname{Var}_V(H) - 2\langle\sigma^2\rangle_V$ (`WavetimeP2.buchert_backreaction_with_shear`), positive kinematic backreaction iff $3\operatorname{Var}_V(H) > \langle\sigma^2\rangle_V$ (`WavetimeP2.buchert_shear_pos_iff`).

### 4.1.1 Units and Notation Conventions

Throughout §§4.2–4.8 we keep Newton's constant $G$, bare light speed $c$, volume creation density $\rho$ (written $\rho_{\mathrm{cell}}$ where distinguished from matter density $\rho$), congestion stiffness $\kappa$, conserved cell load/charge $Q$, and cell volume $V$ explicit; in §4.5 and §4.8 we adopt standard cosmological units where $c = 1$ so that mass density and energy density coincide (matching Nelson, 2026c, §8.2, and Part 02, §2.2). The local mass cost $m \ge 0$ and regulated congestion load $Q/V$ are dimensionless.

Notice a deliberate division of labor between `Part04.lean` and `Part08.lean`: here `mitosisStep` proves *single-step* regulation for $m \le 2 m_{\mathrm{crit}}$ and stability of the subcritical fixed region $m \le m_{\mathrm{crit}}$; the *iterated* multi-step halting theorem for an arbitrary initial load $m_0 \ge 0$ (and arbitrary positive volume) is formalized in Part 08 (`WavetimeP2.mitosisVolume_pos`, `WavetimeP2.mitosis_iterated_halts`, `WavetimeP2.mitosis_iterated_speed_floor`).

In the formalization of `Part04.lean` (namespace `WavetimeP2`), finite-patch sums range over an arbitrary `Fintype P`, and volumes, axes, and physical stiffness parameters are taken in their positive domains unless stated otherwise.

---

## 4.2 Tick and Light-Speed Conventions

We begin by recording the local tick rate and effective wave speed imported from Paper 1 (Nelson, 2026c, §2, `Wavetime.tick` and `Wavetime.lightSpeed`). On a 3D weave without a fourth coordinate time dimension, a positive local mass cost $m \ge 0$ slows the local update rate and proportionally reduces the local signal speed, equivalent to an effective optical refractive index $n_{\mathrm{opt}} = 1 + m$.

**Declaration `tick`.**
$$
\tau(m):=\frac{1}{1+m}.
$$

**Declaration `lightSpeed`.**
$$
c_{\mathrm{eff}}(c,m):=c\,\tau(m)=\frac{c}{1+m}.
$$
*Comment.* This is the local wave speed obtained by multiplying the bare speed $c$ by the Wavetime tick rate $\tau(m)$. In a *static*, unregulated weave where local mass cost $m$ grows without bound near a massive concentration, $c_{\mathrm{eff}}(c, m) \to 0$ (`Wavetime.staticWeave_lightSpeed_tendsto_zero`). In contrast, once the weave is allowed to regulate local congestion through cell mitosis (§§4.3–4.4) or UV flooring (Part 05, `WavetimeP2.branchG_uvFloored_pos_everywhere`), $m$ stays bounded above and $c_{\mathrm{eff}}$ retains a strictly positive lower bound (`Wavetime.expandingWeave_lightSpeed_floor`).

---

## 4.3 Cell Free Energy and the Mitosis Threshold

Why does a weave cell divide instead of packing arbitrarily large mass cost $m$ into a single fixed volume? The simplest variational model pits two competing energies against each other:
- **Volume creation energy $\rho V$** (with $\rho = \rho_{\mathrm{cell}} > 0$): the ground-state cost of instantiating a cell of 3-volume $V$, supplied microscopically by the $a_0 = 1$ leading term of the 3D heat-kernel expansion (Part 02, `WavetimeP2.heatKernel3D_S3_seeley_dewitt_a0_a1`). Larger volume costs more energy.
- **Congestion / confinement energy $\kappa Q^2/V$** (with stiffness $\kappa > 0$ and conserved cell load $Q > 0$): the energetic penalty of crowding load $Q$ into volume $V$. Smaller volume costs more energy.

Their sum forms a strictly convex competition on $(0, \infty)$—directly analogous to a 3D bag model balancing vacuum volume pressure against interior field/congestion pressure—with a unique equilibrium volume and an exact discrete mitosis threshold.

**Declaration `cellFreeEnergy`.**
$$
F(V;\rho,\kappa,Q):=\rho V+\frac{\kappa Q^2}{V}.
$$

**Theorem `cellFreeEnergy_hasDerivAt`.**
If $V\neq0$, then
$$
\frac{\partial F}{\partial V}
=
\rho-\frac{\kappa Q^2}{V^2}.
$$
*Proof and comment.* Applying linearity of differentiation and the reciprocal rule $\frac{d}{dV}(V^{-1}) = -V^{-2}$ immediately gives $\rho - \kappa Q^2/V^2$. Setting $\partial F/\partial V = 0$ on $V > 0$ gives $\rho = \kappa Q^2/V^2$, i.e. $V^2 = \kappa Q^2/\rho$, which singles out the unique positive critical point below. $\square$

**Declaration `criticalVolume`.**
$$
V_*(\rho,\kappa,Q):=Q\sqrt{\frac{\kappa}{\rho}}.
$$
*Equipartition at equilibrium.* Evaluating the two terms at $V = V_*$ yields $\rho V_* = Q\sqrt{\kappa\rho}$ and $\kappa Q^2/V_* = Q\sqrt{\kappa\rho}$: the continuous equilibrium satisfies exact energy equipartition with minimum free energy $F(V_*) = 2Q\sqrt{\kappa\rho}$ and equilibrium congestion density $Q/V_* = \sqrt{\rho/\kappa}$.

**Theorem `cellFreeEnergy_unique_min`.**
Assume $\rho>0$, $\kappa>0$, and $Q>0$. Then for every $V>0$,
$$
F(V_*)\le F(V),
$$
and equality holds if and only if $V=V_*$.
*Proof and comment.* Using the algebraic identity $\kappa Q^2 = \rho V_*^2$ (since $V_*^2 = \kappa Q^2/\rho$), we complete the square directly over the positive denominator $V$:
$$
F(V)-F(V_*)=\frac{\rho(V-V_*)^2}{V}\ge0,
$$
Because $\rho > 0$ and $V > 0$, this difference is strictly positive whenever $V \neq V_*$ and vanishes if and only if $(V - V_*)^2 = 0$, i.e. $V = V_*$. Thus $V_*$ is the unique global minimum on $(0,\infty)$ (a global AM–GM inequality with exact rigidity). $\square$

In a discrete weave whose elementary division process is **volume doubling** ($V \mapsto 2V$ at fixed conserved load $Q$), a cell does not relax continuously along $V$—it splits when doubling strictly lowers its free energy.

**Theorem `mitosis_threshold_iff`.**
Assume $\rho>0$, $\kappa>0$, $Q>0$, and $V>0$. Then
$$
F(2V)<F(V)
\iff
\sqrt{\frac{2\rho}{\kappa}}<\frac{Q}{V}.
$$
*Proof and comment.* The exact discrete free-energy difference is
$$
F(2V)-F(V)
=
\frac{2\rho V^2-\kappa Q^2}{2V},
$$
Since $2V > 0$, we have $F(2V) < F(V) \iff 2\rho V^2 < \kappa Q^2$. Dividing by $\kappa V^2 > 0$ gives $2\rho/\kappa < (Q/V)^2$, and taking the positive square root (with $Q/V > 0$) yields $\sqrt{2\rho/\kappa} < Q/V$. Notice the clean factor-of-$\sqrt{2}$ geometric-mean relation between the continuous and discrete thresholds:
$$
\left(\frac{Q}{V}\right)_{\mathrm{mitosis}} = \sqrt{\frac{2\rho}{\kappa}} = \sqrt{2}\,\left(\frac{Q}{V_*}\right),
\qquad\text{equivalently}\qquad
V < \frac{V_*}{\sqrt{2}}.
$$
Thus discrete doubling fires once compression drives the cell past $V_*/\sqrt{2}$ (lowering its energy from $F(V)$ to $F(2V)$), straddling the continuous equilibrium $V_*$ in exact analogy with a discrete hysteretic regulator: when $V = V_*/\sqrt{2}$, doubling jumps the cell to $2V = \sqrt{2}\,V_*$, where $F(\sqrt{2}\,V_*) = F(V_*/\sqrt{2}) = \frac{3}{\sqrt{2}}Q\sqrt{\kappa\rho}$ by exact symmetry. $\square$

---

## 4.4 The Unconditional Covariant Light-Speed Floor

Identifying a cell's dimensionless mass cost with its congestion density $m := Q/V$ converts the discrete mitosis rule $V \mapsto 2V$ (at fixed $Q$) directly into the halving map $m \mapsto m/2$ whenever $m$ exceeds the critical threshold $m_{\mathrm{crit}} := \sqrt{2\rho/\kappa}$. Because $m$ is strictly regulated from above, the local wave speed $c_{\mathrm{eff}}(c, m) = c/(1+m)$ is bounded uniformly away from zero—closing Paper 1's light-stopping concern on the dynamical weave without invoking an ad hoc cutoff.

**Declaration `mitosisStep`.**
$$
\operatorname{mitosisStep}(m,m_{\mathrm{crit}})
:=
\begin{cases}
m/2,&m_{\mathrm{crit}}<m,\\
m,&m\le m_{\mathrm{crit}}.
\end{cases}
$$

**Theorem `mitosisStep_below_crit`.**
If $m_{\mathrm{crit}}>0$ and $m\le2m_{\mathrm{crit}}$, then
$$
\operatorname{mitosisStep}(m,m_{\mathrm{crit}})\le m_{\mathrm{crit}}.
$$
*Proof and comment.* If $m_{\mathrm{crit}} < m$, then $\operatorname{mitosisStep}(m, m_{\mathrm{crit}}) = m/2 \le m_{\mathrm{crit}}$ because $m \le 2m_{\mathrm{crit}}$; if $m \le m_{\mathrm{crit}}$, the step returns $m \le m_{\mathrm{crit}}$ unchanged. Thus one regulation step halves an over-critical mass cost and otherwise leaves it unchanged. $\square$

**Theorem `mitosisStep_fixed_of_le_crit`.**
If $m\le m_{\mathrm{crit}}$, then
$$
\operatorname{mitosisStep}(m,m_{\mathrm{crit}})=m.
$$
*Comment.* Thus the subcritical region $[0, m_{\mathrm{crit}}]$ is a pointwise fixed set of the regulation rule: once a cell has divided enough times to fall into $[0, m_{\mathrm{crit}}]$, mitosis stops automatically. (If a cell starts with extreme overload $m_0 > 2m_{\mathrm{crit}}$, repeating `mitosisStep` strictly halves $m$ at every tick and enters $[0, m_{\mathrm{crit}}]$ in finitely many steps $k \le \lceil\log_2(m_0/m_{\mathrm{crit}})\rceil$, as formally verified in Part 08, `WavetimeP2.mitosis_iterated_halts`, `WavetimeP2.mitosis_iterated_speed_floor`.)

**Theorem `mitosis_lightSpeed_floor`.**
Assume $c>0$, $\rho>0$, $\kappa>0$,
$$
m_{\mathrm{crit}}=\sqrt{\frac{2\rho}{\kappa}},
$$
and $0\le m\le m_{\mathrm{crit}}$. Then
$$
c_{\mathrm{eff}}(c,m)\ge \frac{c}{1+\sqrt{2\rho/\kappa}},
\qquad
0<\frac{c}{1+\sqrt{2\rho/\kappa}}.
$$
*Proof and comment.* Since $m \mapsto 1/(1+m)$ is strictly decreasing on $[0, \infty)$ and $0 < 1 + m \le 1 + m_{\mathrm{crit}}$, multiplying by $c > 0$ yields
$$
\frac{c}{1+m}\ge\frac{c}{1+m_{\mathrm{crit}}},
$$
and strict positivity follows from $c > 0$ and $\sqrt{2\rho/\kappa} > 0$. So the regulated weave has a strictly positive, universal lower bound on its effective wave speed fixed purely by the ratio $\rho/\kappa$ of the $a_0$ creation density to the congestion stiffness—with no fine-tuning or coordinate-time hypothesis required. $\square$

*(Connection to Paper 1 and Part 05.)* In the exterior strong-field regime around a black hole, the UV-floored Branch G mass cost $m_{\mathrm{reg}}(u, \varepsilon)$ of Part 05 (`WavetimeP2.branchG_uvFloored_pos_everywhere`) provides the complementary geometric realization of a finite tick floor $\tau_{\mathrm{reg}} \ge \varepsilon/(2+\varepsilon) > 0$. Both mechanisms eliminate infinite-slowdown singularities: `mitosis_lightSpeed_floor` in the cellular congestion/cosmological regime, and `branchG_uvFloored_pos_everywhere` in the static black-hole interior.

---

## 4.5 Vacuum Equation of State and Imperfect Containment

A central conceptual claim of Wavetime (Nelson, 2026c, §8.2) is that late-epoch cosmic acceleration does *not* require postulating an exotic dark-energy fluid: whenever space expands by spawning new weave cells at a constant ground-state energy density $\rho = \rho_{\mathrm{cell}}$, the thermodynamic first law $dE_{\mathrm{vac}} + p\,dV = 0$ forces negative pressure $p = -\rho_{\mathrm{cell}}$. If instead containment is *imperfect*—allowing the ground-state density per cell to drift gently with the scale factor as $\rho(a) = \rho_0 a^{-\delta}$—the effective equation-of-state parameter shifts cleanly to $w_{\mathrm{eff}} = -1 + \delta/3$, turning $\delta$ into a direct observational discriminator against rigid $\Lambda\mathrm{CDM}$ ($\delta = 0$).

**Declaration `vacuumEnergy`.**
$$
E_{\mathrm{vac}}(\rho,V):=\rho V.
$$
*Link to Part 02.* As established in Part 02 (§§2.7–2.9, `WavetimeP2.heatKernel3D_S3_seeley_dewitt_a0_a1`), the leading $a_0 = 1$ coefficient of the 3D heat-kernel trace supplies exactly this volume-proportional ground energy $\rho_{\mathrm{cell}}\int\sqrt{\gamma}\,d^3x$.

**Theorem `mitosis_chemicalPotential_eos_neg_one`.**
If $\rho\neq0$, then
$$
\frac{\partial E_{\mathrm{vac}}}{\partial V}=\rho,
\qquad
-\frac{\partial E_{\mathrm{vac}}}{\partial V}=-\rho,
\qquad
\frac{-\partial_V E_{\mathrm{vac}}}{\rho}=-1.
$$
*Proof and comment.* Since $V \mapsto \rho V$ is linear with derivative $\rho$, the adiabatic first law $dE_{\mathrm{vac}} = -p\,dV$ gives the vacuum pressure $p = -\partial E_{\mathrm{vac}}/\partial V = -\rho$, and dividing by $\rho \neq 0$ yields $w = p/\rho = -1$. In thermodynamic language, $\rho_{\mathrm{cell}}$ acts precisely as the *chemical potential* per unit newly created 3-volume (upgrading `Wavetime.monopoleCell_eos_neg_one` directly in terms of `deriv`). $\square$

**Theorem `imperfect_containment_w_eff`.**
Let
$$
\rho(a):=\rho_0\,a^{-\delta},\qquad
E(a):=\rho(a)\,a^3,\qquad
p(a):=-\frac{1}{3a^2}\frac{dE}{da}.
$$
If $\rho_0>0$ and $a>0$, then
$$
\frac{p(a)}{\rho(a)}=-1+\frac{\delta}{3}.
$$
*Proof and comment.* Because $V(a) = a^3$ implies $dV/da = 3a^2$, the adiabatic pressure is $p = -dE/dV = -(3a^2)^{-1}\,dE/da$. Differentiating $E(a) = \rho_0 a^{3-\delta}$ via the product rule and power rule gives
$$
E'(a)=\rho(a)a^2(3-\delta),
$$
so
$$
p(a)=-\frac{\rho(a)(3-\delta)}{3},
$$
and dividing by $\rho(a) > 0$ yields the effective equation-of-state parameter $w_{\mathrm{eff}}=-1+\delta/3$. $\square$

*Observational implications (Paper 1 §8.2 & §9.2).* This identity matches Paper 1's `Wavetime.imperfectContainment_eos` and clarifies the three empirical regimes:
- **$\delta = 0$ (exact containment):** $w_{\mathrm{eff}} = -1$ identically, reproducing the cosmological-constant expansion history (`Wavetime.weaveExpansion_hubble_degeneracy`, proving that background expansion alone cannot distinguish exact-containment weave mitosis from $\Lambda\mathrm{CDM}$).
- **$\delta > 0$ (diluting containment):** $w_{\mathrm{eff}} = -1 + \delta/3 > -1$ (quintessence-like thawing/drifting effective dark energy, yielding $w_{\mathrm{eff}} = 0$ for dust at $\delta = 3$ and $w_{\mathrm{eff}} = +1/3$ for radiation at $\delta = 4$ as consistency checks).
- **$\delta < 0$ (hardening containment):** $w_{\mathrm{eff}} = -1 + \delta/3 < -1$ (phantom-like effective equation of state without introducing a wrong-sign kinetic ghost field).

Hence precision measurements of $w(z)$ (e.g. DESI BAO, Euclid, and Type Ia supernovae) directly constrain the containment-drift exponent $\delta$.

Figure 7 plots the variational cell free energy, the mitosis threshold, and the containment drift of the effective equation of state.

---

![](figures/fig07_mitosis_free_energy.pdf)

*Figure 7: Variational weave-cell free energy and containment equation of state (`WavetimeP2.cellFreeEnergy_unique_min`, `mitosis_lightSpeed_floor`, `imperfect_containment_w_eff`). (a) Cell free energy $F(V)=\rho V+\kappa Q^2/(2V)$ exhibiting unique minima $V^*=Q\sqrt{\kappa/(2\rho)}$ and the mitosis threshold enforcing $c_{\mathrm{eff}}\ge c/(1+m_{\mathrm{crit}})$. (b) Effective equation of state $w_{\mathrm{eff}}=-1+\delta/3$ showing exact $\Lambda$CDM degeneracy at $\delta=0$ and the acceleration boundary $w=-1/3$.*

## 4.6 Multipole Energy Hierarchy

The isotropic free energy $F(V) = \rho V + \kappa Q^2/V$ in §4.3 captures only the simplest monopole-like congestion penalty. What happens when a weave cell carries *higher* multipole moments—such as the $\ell = 1$ dipole swirl or $\ell = 2$ quadrupole deformation forced by monopole mitosis (Part 01, `WavetimeP2.mitosis_twoMonopole_dipole_vanishes_quadrupole_nonzero`, `WavetimeP2.conformallyFlat_mitosis_noGo`) and encoded in the 10-mode ADM cell decomposition (Part 03, `WavetimeP2.weaveCell_multipole_10modes`)?

In three spatial dimensions, a static exterior $\ell$-pole potential decays with radius as $\phi_\ell(r) \propto Q_\ell / r^{\ell+1}$ (with gradient $|\nabla\phi_\ell| \propto Q_\ell / r^{\ell+2}$). Integrating the exterior gradient energy density outside a cell of characteristic radius $R \sim V^{1/3}$ gives
$$
E_\ell(R) \propto \int_R^\infty |\nabla\phi_\ell|^2\,r^2\,dr
\propto Q_\ell^2 \int_R^\infty r^{-2\ell - 2}\,dr
= \frac{Q_\ell^2}{2\ell + 1}\,R^{-(2\ell + 1)}
\propto C_\ell\,V^{-(2\ell + 1)/3}.
$$
The first three multipole scalings are therefore:
- **$\ell = 0$ (monopole / Coulomb-Newtonian):** $E_0(V) \propto V^{-1/3}$,
- **$\ell = 1$ (dipole / twist swirl):** $E_1(V) \propto V^{-1}$ (note that the phenomenological congestion term $\kappa Q^2/V$ in §4.3 carries precisely this $V^{-1}$ scaling),
- **$\ell = 2$ (quadrupole / shear deformation):** $E_2(V) \propto V^{-5/3}$.

**Declaration `multipoleEnergy`.**
$$
E_\ell(V):=C\,V^{-(2\ell+1)/3}.
$$

**Theorem `multipole_exterior_energy_scaling`.**
Assume $C_1>0$, $C_2>0$, and $\ell_1<\ell_2$. Then
$$
\lim_{V\downarrow0}\frac{E_{\ell_2}(V)}{E_{\ell_1}(V)}=+\infty.
$$
*Proof and comment.* For every $V > 0$, combining the exponents yields
$$
\frac{C_2}{C_1}
V^{-2(\ell_2-\ell_1)/3},
$$
whose exponent $-2(\ell_2 - \ell_1)/3$ is strictly negative whenever $\ell_1 < \ell_2$ (for example, $E_2/E_0 \propto V^{-4/3}$ and $E_2/E_1 \propto V^{-2/3}$). Multiplying by the positive ratio $C_2/C_1 > 0$ gives divergence to $+\infty$ as $V \downarrow 0$. Physically, *higher multipoles blow up strictly faster under compression*: even a small $\ell = 2$ quadrupole or $\ell = 1$ dipole seed inevitably overtakes the $\ell = 0$ monopole contribution as a cell contracts, forcing anisotropic stress relief before purely isotropic compression can proceed. $\square$

---

## 4.7 Anisotropic and Axial Mitosis (Dynamical Isotropization)

Because higher multipole / anisotropic congestion energies diverge faster under compression (§4.6), a cell carrying unequal directional loads $(Q_x, Q_y, Q_z)$ across principal axes $(a_x, a_y, a_z)$ faces a genuine *choice* of how to double its volume $V = a_x a_y a_z$:
- **Isotropic mitosis** rescales all three axes uniformly by $2^{1/3}$;
- **Axial mitosis** doubles *only* the most overloaded axis (taken without loss of generality to be $z$), leaving $a_x$ and $a_y$ fixed.

Both moves double the 3-volume and therefore pay the exact same $a_0$ creation cost $+\rho V$, so the winner is determined purely by which split releases more directional congestion energy

**Declaration `anisoFreeEnergy`.**
$$
F_{\mathrm{aniso}}
(\rho,\kappa;a_x,a_y,a_z;Q_x,Q_y,Q_z)
:=
\rho\,a_xa_ya_z
+\kappa\left(
\frac{Q_x^2}{a_x^2}
+\frac{Q_y^2}{a_y^2}
+\frac{Q_z^2}{a_z^2}
\right).
$$
*Remark on scaling.* Writing the directional congestion loads as $q_i := Q_i/a_i$ ($i \in \{x, y, z\}$), the congestion term is $\kappa(q_x^2 + q_y^2 + q_z^2)$, which scales homogeneously as $V^{-2/3}$ under uniform rescaling ($a_i \mapsto \lambda a_i$, $V \mapsto \lambda^3 V$)—and notice that the $q_i$ drop by a factor of $1/2$ along a doubled axis (so $q_z^2 \mapsto q_z^2/4$, saving $\frac{3}{4}\kappa q_z^2$) versus by $2^{-1/3}$ along all axes under isotropic splitting (so $q_i^2 \mapsto 2^{-2/3}q_i^2$, saving $(1 - 2^{-2/3})\kappa\sum_i q_i^2$).

**Declaration `isoMitosis`.**
$$
\operatorname{isoMitosis}(a_x,a_y,a_z)
:=
\left(
a_x\,2^{1/3},\,
a_y\,2^{1/3},\,
a_z\,2^{1/3}
\right).
$$

**Declaration `axialMitosis`.**
$$
\operatorname{axialMitosis}(a_x,a_y,a_z)
:=(a_x,a_y,2a_z).
$$

**Theorem `mitosis_both_double_volume`.**
$$
\det\operatorname{isoMitosis}(a_x,a_y,a_z)
=
2a_xa_ya_z,
\qquad
\det\operatorname{axialMitosis}(a_x,a_y,a_z)
=
2a_xa_ya_z.
$$
*Proof and comment.* Here $\det(a_x', a_y', a_z')$ denotes the volume product $a_x' a_y' a_z'$ (equivalently, the determinant of $\operatorname{diag}(a_x', a_y', a_z')$). Since $(2^{1/3})^3 = 2$, isotropic splitting scales all axes uniformly by $2^{1/3}$, while axial splitting doubles the $z$-axis; both double the cell volume and therefore pay the exact same $a_0$ creation cost $+\rho V$. $\square$

**Theorem `axial_vs_isotropic_mitosis_beats_quadrupole`.**
Assume $\kappa>0$ and $a_x,a_y,a_z>0$. Then
$$
\begin{aligned}
&F_{\mathrm{aniso}}(\operatorname{axial})
<F_{\mathrm{aniso}}(\operatorname{iso})\\
&\quad\Longleftrightarrow\quad
\left(\frac34-\left(1-2^{-2/3}\right)\right)\left(\frac{Q_z}{a_z}\right)^2
>
\left(1-2^{-2/3}\right)
\left(\left(\frac{Q_x}{a_x}\right)^2+\left(\frac{Q_y}{a_y}\right)^2\right),
\end{aligned}
$$
and
$$
F_{\mathrm{aniso}}(\operatorname{axial})
<
F_{\mathrm{aniso}}(a_x,a_y,a_z)
\iff
\rho\,a_xa_ya_z
<
\frac34\,\kappa\left(\frac{Q_z}{a_z}\right)^2.
$$
*Proof and comment.* Set $s := 2^{-2/3} \approx 0.62996$ and $q_i := Q_i/a_i$. Because both moves pay the identical creation energy $2\rho a_x a_y a_z$, their difference cancels $\rho V$ identically:
$$
F_{\mathrm{aniso}}(\operatorname{axial}) - F_{\mathrm{aniso}}(\operatorname{iso})
= \kappa\Bigl[\bigl(1 - s\bigr)(q_x^2 + q_y^2) + \bigl(\tfrac{1}{4} - s\bigr)q_z^2\Bigr].
$$
Since $\kappa > 0$ and $\frac{1}{4} - s = -\bigl(\frac{3}{4} - (1 - s)\bigr)$, this difference is negative if and only if the first stated inequality holds. For the second equivalence, subtracting the unsplit energy cancels $\kappa(q_x^2 + q_y^2)$ and leaves $\rho a_x a_y a_z - \frac{3}{4}\kappa q_z^2 < 0$, stating that axial mitosis beats doing nothing precisely when the creation cost is smaller than the $z$-congestion reduction $\frac{3}{4}\kappa q_z^2$. $\square$

*Exact numerical threshold.* Numerically, $1 - 2^{-2/3} \approx 0.37004$ and $\frac{3}{4} - (1 - 2^{-2/3}) = 2^{-2/3} - \frac{1}{4} \approx 0.37996$. Dividing gives the sharp directional dominance ratio:
$$
\frac{q_z^2}{q_x^2 + q_y^2}
> \frac{1 - 2^{-2/3}}{2^{-2/3} - 1/4} \approx 0.9739
\qquad\Longleftrightarrow\qquad
\frac{q_z^2}{q_x^2 + q_y^2 + q_z^2}
> \frac{4}{3}\bigl(1 - 2^{-2/3}\bigr) \approx 0.4934.
$$
In words: whenever a single axis carries more than **$49.34\%$** of the total squared congestion load, axial mitosis strictly beats isotropic mitosis at identical creation cost. Conversely, for an isotropic cell ($q_x = q_y = q_z$), the ratio is $1/2 < 0.9739$ (share $33.33\% < 49.34\%$), so isotropic mitosis wins cleanly. Table 7 summarizes the comparison.

| Property | Isotropic Mitosis (`isoMitosis`) | Axial Mitosis along $z$ (`axialMitosis`) |
| :--- | :--- | :--- |
| Axis scaling $(a_x, a_y, a_z) \mapsto$ | $(2^{1/3}a_x,\, 2^{1/3}a_y,\, 2^{1/3}a_z)$ | $(a_x,\, a_y,\, 2a_z)$ |
| Volume factor $V'/V$ | $2$ | $2$ |
| $a_0$ creation cost $\Delta(\rho V)$ | $+\rho V$ | $+\rho V$ |
| Congestion factor per axis $(q_x^2, q_y^2, q_z^2)$ | $(2^{-2/3},\, 2^{-2/3},\, 2^{-2/3}) \approx 0.630$ each | $(1,\, 1,\, \tfrac{1}{4}) = (1,\, 1,\, 0.25)$ |
| Energy released $\Delta F_{\mathrm{cong}}$ | $-(1 - 2^{-2/3})\kappa(q_x^2+q_y^2+q_z^2)$ | $-\frac{3}{4}\kappa q_z^2$ |
| Preferred regime | Isotropic / balanced loads ($q_z^2/\sum q_i^2 < 0.4934$) | Overloaded / sheared $z$-axis ($q_z^2/\sum q_i^2 > 0.4934$) |
| Effect on quadrupole variance | Scales $\operatorname{QV}$ by $2^{-2/3}$ (keeps anisotropy ratio) | Strictly *lowers* $\operatorname{QV}$ when $q_z > \frac{6}{5}\bar{q}$ |

*Table 7: Head-to-head comparison of isotropic versus axial volume-doubling mitosis at identical $a_0$ creation cost $+\rho V$ (`WavetimeP2.mitosis_both_double_volume`, `WavetimeP2.axial_vs_isotropic_mitosis_beats_quadrupole`, `WavetimeP2.axial_mitosis_reduces_quadrupole_variance`).*

To quantify how axial splitting drives the cell back toward isotropy, we introduce the exact quadrupole shear variance of the directional loads $(q_x, q_y, q_z)$.

**Declaration `quadrupoleVariance`.**
For directional loads $(q_x,q_y,q_z)$ with mean
$$
\bar q:=\frac{q_x+q_y+q_z}{3},
$$
$$
\operatorname{QV}(q_x,q_y,q_z)
:=
(q_x-\bar q)^2+(q_y-\bar q)^2+(q_z-\bar q)^2.
$$
*(Note that $\operatorname{QV}(q_x, q_y, q_z) = 0 \iff q_x = q_y = q_z$, and equals the Frobenius norm squared $\operatorname{tr}\bigl((\operatorname{tf} Q)^2\bigr)$ of the traceless diagonal tensor $\operatorname{tf}\operatorname{diag}(q_x, q_y, q_z)$ from Parts 02–03)*

**Theorem `axial_mitosis_reduces_quadrupole_variance`.**
Assume $q_z>0$ and
$$
q_z\ge\frac{2(q_x+q_y+q_z)}{3}.
$$
Then
$$
\operatorname{QV}\!\left(q_x,q_y,\frac{q_z}{2}\right)
<
\operatorname{QV}(q_x,q_y,q_z).
$$
*Proof and comment.* Expanding both sums of squares yields the exact algebraic identity
$$
\operatorname{QV}(q_x,q_y,q_z)
-\operatorname{QV}\!\left(q_x,q_y,\frac{q_z}{2}\right)
=
\frac{q_z\bigl(5q_z-2(q_x+q_y+q_z)\bigr)}{6}>0
$$
under the stated hypothesis. Rewriting $2(q_x + q_y + q_z) = 6\bar{q}$ reveals that the exact necessary and sufficient condition (for $q_z > 0$) is $q_z > \frac{6}{5}\bar{q}$ (equivalently $3q_z > 2(q_x + q_y)$); the theorem's stronger sufficient hypothesis $q_z \ge 2\bar{q}$ ensures $5q_z - 6\bar{q} = 2q_z + 3(q_z - 2\bar{q}) \ge 2q_z > 0$ unconditionally for *all* real $q_x, q_y$ (without any sign restriction on the transverse loads). $\square$

*Physical takeaway: dynamical isotropization.* Together, `multipole_exterior_energy_scaling`, `axial_vs_isotropic_mitosis_beats_quadrupole`, and `axial_mitosis_reduces_quadrupole_variance` establish a self-regulating feedback loop on the 3D weave: anisotropic compression amplifies quadrupole load, which triggers preferential axial mitosis along the overloaded direction, which both relieves the excess free energy and strictly reduces quadrupole variance—driving strongly sheared patches dynamically back toward FRW isotropy (connecting naturally to the Bianchi-I shear/Kasner constraint in Part 08, `WavetimeP2.bianchiI_kasner_constraint`, and the expansion theorem for closed flat matter-filled weaves in Part 07, `WavetimeP2.closedFlatMatterMustExpand`).

---

## 4.8 Finite-Patch Buchert Backreaction with Shear

We now aggregate the local dynamics of a finite collection $P$ of expanding weave cells into an effective macroscopic scale factor $a_D := D^{1/3}$, where $D = \sum_{p \in P} V_p$ is the total domain 3-volume. This directly upgrades Paper 1's shear-free patch-averaging theorem (Nelson, 2026c, §8.4, `Wavetime.macroAccel_with_monopoleCell`, which assumed isotropic cells $V_p = a_p^3$ with $\sigma_p = 0$) to include the local anisotropic $\ell = 2$ shear scalar $\sigma_p^2$ of Buchert (2000).

Let $P$ be a finite set of cells.

**Declaration `domainVolume`.**
$$
D:=\sum_{p\in P}V_p.
$$

**Declaration `volumeAvg`.**
$$
\langle f\rangle_V
:=
\frac{\sum_{p\in P}V_p\,f_p}{\sum_{p\in P}V_p}.
$$

**Declaration `volumeVar`.**
$$
\operatorname{Var}_V(f)
:=
\langle f^2\rangle_V-\langle f\rangle_V^2.
$$
*(Note that whenever $V_p \ge 0$ and $D > 0$, $\operatorname{Var}_V(f) = \langle(f - \langle f\rangle_V)^2\rangle_V \ge 0$, matching `Wavetime.volumeVar_nonneg` and `Wavetime.volumeVar_eq_sum_sq` in Paper 1.)*

**Declaration `qLocal`.**
$$
q_p
:=
-\frac{4\pi G}{3}\rho_p
+\frac{8\pi G}{3}\rho_{\mathrm{cell},p}.
$$
*Derivation from the effective source term.* Combining pressureless matter ($\rho_p$, $p_p = 0$) with the ground-state weave-cell vacuum ($\rho_{\mathrm{cell},p}$, $p_{\mathrm{cell},p} = -\rho_{\mathrm{cell},p}$ from §4.5) gives the active gravitational density
$$
\rho_p^{\mathrm{eff}} + 3p_p^{\mathrm{eff}} = \rho_p + (\rho_{\mathrm{cell},p} - 3\rho_{\mathrm{cell},p}) = \rho_p - 2\rho_{\mathrm{cell},p}.
$$
Multiplying by $-4\pi G/3$ yields precisely $q_p = -\frac{4\pi G}{3}\rho_p + \frac{8\pi G}{3}\rho_{\mathrm{cell},p}$ (matching Paper 1's `Wavetime.macroAccel_with_monopoleCell` and Part 02's FRW acceleration equation `WavetimeP2.frw_accel_from_euler_lagrange`).

**Declaration `buchertLambda`.**
$$
\Lambda_{\mathrm{tot}}
:=
8\pi G\langle\rho_{\mathrm{cell}}\rangle_V
+6\operatorname{Var}_V(H)
-2\langle\sigma^2\rangle_V.
$$

**Declaration `buchertKinematic`.**
$$
Q_D:=6\operatorname{Var}_V(H)-2\langle\sigma^2\rangle_V.
$$
*Exact match to Buchert (2000, Eq. 11).* Writing the local volume expansion scalar as $\theta_p = \dot{V}_p/V_p = 3H_p$ and adopting the standard general-relativistic shear scalar $\sigma^2 := \frac{1}{2}\sigma_{ij}\sigma^{ij}$ (Ehlers, 1961; Ellis, 1971; Buchert, 2000), Buchert's kinematic backreaction is
$$
Q_D = \frac{2}{3}\operatorname{Var}_V(\theta) - 2\langle\sigma^2\rangle_V
= \frac{2}{3}\bigl(9\operatorname{Var}_V(H)\bigr) - 2\langle\sigma^2\rangle_V
= 6\operatorname{Var}_V(H) - 2\langle\sigma^2\rangle_V,
$$
and $\Lambda_{\mathrm{tot}} = 8\pi G\langle\rho_{\mathrm{cell}}\rangle_V + Q_D$.

### 4.8.1 Derivation of the Local Volume Equation from Raychaudhuri

For an irrotational ($\omega_p = 0$) congruence of geodesic fluid elements with expansion scalar $\theta_p = \dot{V}_p/V_p = 3H_p$ and shear scalar $\sigma_p^2 = \frac{1}{2}\sigma_{ij}\sigma^{ij}$, the Raychaudhuri (1955) equation reads (Wald, 1984, §9.2):
$$
\dot{\theta}_p + \frac{1}{3}\theta_p^2 + 2\sigma_p^2 = -4\pi G\bigl(\rho_p^{\mathrm{eff}} + 3p_p^{\mathrm{eff}}\bigr) = 3q_p.
$$
*(Note: the Lean docstring of `buchert_backreaction_with_shear` loosely calls this the "Rayleigh equation"; the physical equation is the irrotational **Raychaudhuri** equation.)* Since $\dot{V}_p = \theta_p V_p$, differentiating once more gives $\ddot{V}_p = (\dot{\theta}_p + \theta_p^2)V_p$. Eliminating $\dot{\theta}_p$ via Raychaudhuri yields the exact local volume hypothesis used in the theorem below:
$$
\ddot{V}_p = \left(\frac{2}{3}\theta_p^2 - 2\sigma_p^2 + 3q_p\right)V_p
= \bigl(3q_p + 6H_p^2 - 2\sigma_p^2\bigr)V_p.
$$
Likewise, for the effective macroscopic scale factor $a_D := D^{1/3}$ satisfying $\dot{D}/D = 3\dot{a}_D/a_D = 3\langle H\rangle_V$, differentiating twice yields
$$
\frac{\ddot{a}_D}{a_D}
= \frac{d}{dt}\!\left(\frac{\dot{D}}{3D}\right) + \left(\frac{\dot{D}}{3D}\right)^2
= \frac{\ddot{D}}{3D} - 3\langle H\rangle_V^2 + \langle H\rangle_V^2
= \frac{\sum_{p\in P}\ddot{V}_p}{3D} - 2\langle H\rangle_V^2.
$$

**Theorem `buchert_backreaction_with_shear`.**
Assume $D=\sum_pV_p\neq0$ and that the local Rayleigh equation holds:
$$
\ddot V_p
=
\bigl(3q_p+6H_p^2-2\sigma_p^2\bigr)V_p
\qquad\text{for all }p\in P.
$$
Then
$$
\frac{\sum_{p\in P}\ddot V_p}{3D}
-2\langle H\rangle_V^2
=
-\frac{4\pi G}{3}\langle\rho\rangle_V
+\frac{\Lambda_{\mathrm{tot}}}{3}.
$$
*Proof and comment.* Summing the local volume equation over $p \in P$, substituting $q_p = -\frac{4\pi G}{3}\rho_p + \frac{8\pi G}{3}\rho_{\mathrm{cell},p}$, and dividing by $3D$ gives
$$
\frac{\sum_p\ddot V_p}{3D}
=
-\frac{4\pi G}{3}\langle\rho\rangle_V
+\frac{8\pi G}{3}\langle\rho_{\mathrm{cell}}\rangle_V
+2\langle H^2\rangle_V
-\frac23\langle\sigma^2\rangle_V.
$$
Subtracting $2\langle H\rangle_V^2$ from both sides and using the variance identity $\langle H^2\rangle_V - \langle H\rangle_V^2 = \operatorname{Var}_V(H)$ yields
$$
\frac{\sum_{p\in P}\ddot{V}_p}{3D} - 2\langle H\rangle_V^2
= -\frac{4\pi G}{3}\langle\rho\rangle_V
  + \frac{8\pi G\langle\rho_{\mathrm{cell}}\rangle_V + 6\operatorname{Var}_V(H) - 2\langle\sigma^2\rangle_V}{3}
= -\frac{4\pi G}{3}\langle\rho\rangle_V + \frac{\Lambda_{\mathrm{tot}}}{3}.
$$
Notice that this closes the exact gap flagged in Paper 1 (§8.4): setting $\sigma_p = 0$ recovers Paper 1's shear-free law (`Wavetime.macroAccel_with_monopoleCell`), where kinematic backreaction $2\operatorname{Var}_V(H) = Q_D/3 \ge 0$ is strictly nonnegative for inhomogeneous expansion; turning on anisotropic $\ell = 2$ shear introduces the exact competing drag $-2\langle\sigma^2\rangle_V/3$. $\square$

**Theorem `buchert_shear_pos_iff`.**
$$
Q_D>0
\iff
3\operatorname{Var}_V(H)>\langle\sigma^2\rangle_V.
$$
*Proof and comment.* Expanding $Q_D = 6\operatorname{Var}_V(H) - 2\langle\sigma^2\rangle_V > 0$ and dividing by $2$ gives $3\operatorname{Var}_V(H) > \langle\sigma^2\rangle_V$. Thus the kinematic backreaction is positive—contributing an *accelerating* effective cosmological term alongside the $a_0$ cell-creation density $8\pi G\langle\rho_{\mathrm{cell}}\rangle_V$—precisely when the void–filament variance of the local Hubble rate dominates one-third of the volume-averaged squared shear. Notice how this links back to §4.7: dynamical isotropization via axial mitosis reduces local anisotropy/shear, tending to suppress $\langle\sigma^2\rangle_V$ relative to the macroscale void–filament variance $\operatorname{Var}_V(H)$. $\square$

Figure 8 maps the finite-patch Buchert phase plane and marks the region where variance-driven acceleration dominates anisotropic shear.

---

![](figures/fig08_buchert_shear_phase.pdf)

*Figure 8: Finite-patch Buchert backreaction with anisotropic shear (`WavetimeP2.buchert_backreaction_with_shear`, `buchert_shear_pos_iff`). (a) Phase plane $(\mathrm{Var}_V(H),\langle\sigma^2\rangle_V)$ partitioned by the exact threshold $\langle\sigma^2\rangle_V=3\,\mathrm{Var}_V(H)$ separating apparent acceleration ($\mathcal{Q}_{\mathcal{D}}>0$) from shear deceleration. (b) Normalized two-region void–filament backreaction versus void volume fraction $f_v$ across four shear levels, peaking at $f_v=1/2$.*

## 4.9 Formalization Crosswalk, Epistemic Boundaries, and Axiom Audit

### 4.9.1 Declaration Crosswalk and Epistemic Ledger

Table 8 maps all **31 declarations** (**17 public definitions and 14 public theorems**, zero private helpers) of `WavetimeP2/Part04.lean` to their formal hypotheses and epistemic status, maintaining the four-category discipline of Paper 1 (Nelson, 2026c, Table 4).

| Group | Qualified Declarations (`WavetimeP2.*`) | Key Hypotheses | Epistemic Status |
| :--- | :--- | :--- | :--- |
| Tick & wave-speed defs | `tick`, `lightSpeed` | None | Adopted definitions (Paper 1) |
| Cell free-energy defs | `cellFreeEnergy`, `criticalVolume` | None | Adopted definitions |
| Cell minimization & threshold | `cellFreeEnergy_hasDerivAt`, `cellFreeEnergy_unique_min`, `mitosis_threshold_iff` | $V \neq 0$ (deriv); $\rho, \kappa, Q > 0$ (min, + $V>0$ iff) | Derived theorems |
| Mitosis regulation def | `mitosisStep` | None | Adopted definition |
| Regulation & speed floor | `mitosisStep_below_crit`, `mitosisStep_fixed_of_le_crit`, `mitosis_lightSpeed_floor` | $m_{\mathrm{crit}} > 0, m \le 2m_{\mathrm{crit}}$; $m \le m_{\mathrm{crit}}$; $c, \rho, \kappa > 0, 0 \le m \le m_{\mathrm{crit}}$ | Derived theorems |
| Vacuum EOS & drift | `vacuumEnergy`, `mitosis_chemicalPotential_eos_neg_one`, `imperfect_containment_w_eff` | $\rho \neq 0$ (`neg_one`); $\rho_0, a > 0$ (`w_eff`) | Def + derived theorems |
| Multipole energy scaling | `multipoleEnergy`, `multipole_exterior_energy_scaling` | $C_1, C_2 > 0, \ell_1 < \ell_2$ | Def + derived theorem |
| Anisotropic mitosis defs | `anisoFreeEnergy`, `isoMitosis`, `axialMitosis`, `quadrupoleVariance` | None | Adopted definitions |
| Anisotropic mitosis theorems | `mitosis_both_double_volume`, `axial_vs_isotropic_mitosis_beats_quadrupole`, `axial_mitosis_reduces_quadrupole_variance` | None (vol); $\kappa, a_x, a_y, a_z > 0$ (beats); $q_z > 0, q_z \ge 2\bar{q}$ (var) | Derived theorems |
| Buchert averaging defs | `domainVolume`, `volumeAvg`, `volumeVar`, `qLocal`, `buchertLambda`, `buchertKinematic` | Finite `P` (where summed) | Adopted definitions |
| Buchert shear theorems | `buchert_backreaction_with_shear`, `buchert_shear_pos_iff` | $D \neq 0$, local Raychaudhuri eq. (with shear); none (iff) | Derived theorems |

*Table 8: Complete crosswalk of all 31 declarations (17 public definitions and 14 public theorems) in `WavetimeP2/Part04.lean`.*

### 4.9.2 Explicit Epistemic Boundaries

1. **Phenomenological congestion term:** While the volume creation cost $\rho_{\mathrm{cell}} V$ is anchored directly in the $a_0 = 1$ coefficient of the 3D heat-kernel expansion (Part 02, `WavetimeP2.heatKernel3D_S3_seeley_dewitt_a0_a1`), the congestion stiffness $\kappa Q^2/V$ (and its anisotropic analogue $\kappa\sum_i Q_i^2/a_i^2$) is adopted as an effective cellular confinement potential. Deriving $\kappa$ quantitatively from microscopic strand/mesh dynamics lies outside `Part04.lean` (cf. Nelson, 2026b).
2. **Single-step versus iterated mitosis halting:** `Part04.lean` proves single-step regulation (`mitosisStep_below_crit`) under $m \le 2m_{\mathrm{crit}}$ and invariance of $[0, m_{\mathrm{crit}}]$ (`mitosisStep_fixed_of_le_crit`). The general iterated halting theorem for arbitrary initial overload $m_0 \ge 0$ is formally established separately in Part 08 (`WavetimeP2.mitosisVolume_pos`, `WavetimeP2.mitosis_iterated_halts`, `WavetimeP2.mitosis_iterated_speed_floor`).
3. **Phenomenological containment-drift exponent $\delta$:** `imperfect_containment_w_eff` derives $w_{\mathrm{eff}} = -1 + \delta/3$ *given* the power-law ansatz $\rho(a) = \rho_0 a^{-\delta}$. Calculating $\delta$ from first principles (or bounding it against DESI/Euclid observations) remains open, matching Paper 1's epistemic boundary (Nelson, 2026c, §9.2).
4. **Idealized cuboidal axes versus AB hexagonal geometry:** Section 4.7 models anisotropic cells via orthogonal axes $(a_x, a_y, a_z)$ and discrete $z$-doubling. Extending axial mitosis to non-orthogonal deformations of the close-packed 12-neighbour AB hexagonal mesh (Parts 03, 07, 08) is left for future work.
5. **Scope of the finite-patch Buchert theorem:** `buchert_backreaction_with_shear` is an exact finite-domain algebraic identity conditioned on the local irrotational ($\omega_p = 0$) Raychaudhuri volume equation with $\sigma^2 = \frac{1}{2}\sigma_{ij}\sigma^{ij}$. It establishes the exact sign competition $3\operatorname{Var}_V(H) > \langle\sigma^2\rangle_V$, but does *not* claim that astrophysical $Q_D$ alone quantitatively accounts for the observed dark-energy density $\Omega_\Lambda \approx 0.7$ without the $a_0$ cell-creation term $8\pi G\langle\rho_{\mathrm{cell}}\rangle_V$ (nor does it include vorticity $\omega_p^2$ or spatial boundary flux terms from cell-to-cell mitosis).

### 4.9.3 Axiom Audit

The Lean file `WavetimeP2/Part04.lean` closes with **14 explicit `#print axioms` checks** covering every public theorem:
`cellFreeEnergy_hasDerivAt`, `cellFreeEnergy_unique_min`, `mitosis_threshold_iff`, `mitosisStep_below_crit`, `mitosisStep_fixed_of_le_crit`, `mitosis_lightSpeed_floor`, `mitosis_chemicalPotential_eos_neg_one`, `imperfect_containment_w_eff`, `multipole_exterior_energy_scaling`, `mitosis_both_double_volume`, `axial_vs_isotropic_mitosis_beats_quadrupole`, `axial_mitosis_reduces_quadrupole_variance`, `buchert_backreaction_with_shear`, and `buchert_shear_pos_iff`.

All 14 printed theorems compile cleanly without `sorry`, `admit`, custom axioms, `native_decide`, `unsafe`, or `partial`, and depend transitively only on the three standard Lean 4 logical axioms (`propext`, `Classical.choice`, `Quot.sound`).

---

# 5. UV-Floored Branch G, Static Tidal Love Numbers, Anisotropic Birefringence, and Clausius–Raychaudhuri Closure

## 5.1 Motivation, Horizon Regularization, Observational Discriminators, and Overview

With the continuum 3D geometrodynamics (Parts 01–02), discrete synthetic curvature and AB hexagonal contact geometry (Part 03), and variational weave-cell mitosis with full Buchert shear (Part 04) in place, this section turns directly to **strong-field regularization, empirical discriminators, and an independent thermodynamic cross-check** of the Einstein equations. Four open threads from Paper 1 (Nelson, 2026c, §§3, 5, 7, and 9.2) are resolved or sharpened here:

1. **Resolving Paper 1's Branch L vs. Branch G strong-field dilemma (§5.2).** In Part 01 (`WavetimeP2.schwarzschild_from_two_harmonic_fields`, `WavetimeP2.tickFromU_eq_massCost_form`), two linear 3D harmonic equations derive the exact isotropic Schwarzschild lapse $\tau(u) = (1 - u)/(1 + u)$, reproducing Paper 1's Branch G (`Wavetime.massCostIsotropic`, `Wavetime.one_sub_two_areal_eq_isotropicLapse_sq`). Outside the horizon ($0 \le u < 1$), Branch G agrees *identically* with General Relativity; yet at $u = 1$ its denominator $1 - u$ vanishes ($\tau \to 0$) and for $u > 1$ it flips sign. Paper 1's Branch L avoids the sign flip, but differs by more than $1\%$ in the strong-field exterior. Motivated by the quadratic-curvature $a_2$ UV stiffness (Part 02, `WavetimeP2.heatKernel3D_S3_seeley_dewitt_a2`) and the cellular wave-speed floor (Part 04, `WavetimeP2.mitosis_lightSpeed_floor`), we introduce the **UV-floored Branch G regulator** $m_{\mathrm{reg}}(u, \varepsilon) = 2u/\sqrt{(1-u)^2 + \varepsilon^2}$ and prove that it keeps $0 < \tau_{\mathrm{reg}} \le 1$ *everywhere* ($u \ge 0$), leaves a strictly positive horizon floor $\varepsilon/(2+\varepsilon)$, and reproduces Schwarzschild at $u = 1/10$ ($r \approx 6.05 M$, right near the ISCO) to better than $10^{-9}$ for $\varepsilon \le 10^{-5}$.
2. **Turning the finite UV core into a gravitational-wave observable (§5.3).** A classical Schwarzschild black hole has a strictly vanishing static $\ell = 2$ tidal Love number ($k_2 = 0$; Hinderer, 2008; Binnington and Poisson, 2009; Damour and Nagar, 2009). Replacing the singular horizon with a finite UV weave boundary at $r_0 > 2M$ permits a nonzero decaying mode ($D \neq 0$) in the static polar $\ell = 2$ perturbation system (Cardoso et al., 2017). We verify that $H_{\mathrm{int}}(r) = r^2 - 2Mr$ solves the exact Schwarzschild tidal ODE, solve the $2 \times 2$ Cramer matching system against the asymptotic $r^{-3}$ decaying mode, and prove $D \neq 0$ for any finite inner boundary data $(H_0, H_0') = (1, 0)$.
3. **Extending cosmic birefringence to anisotropic multipole tracking (§5.4).** Paper 1 (Nelson, 2026c, §7, `Wavetime.birefringence_one_winding`, `Wavetime.beta_half_alpha_deg_bounds`) derived the monopole cosmic birefringence relation $\beta_0 = \alpha_0 / 2 \approx 0.209^\circ$ from a single winding cycle—identified topologically in Parts 07–08 with $H^1(E_5; \mathbb{Z}) \cong \mathbb{Z}$ (`WavetimeP2.R_E5_sub_one_surjective`, `WavetimeP2.E5_mode_selection_mod6`). Here we show that the same half-winding law predicts exact $1:1$ fractional multipole tracking $\beta_\ell / \beta_0 = \alpha_\ell / \alpha_0$ and an exact $1/4$ angular power-spectrum scaling $C_\ell^{\beta\beta} = \frac{1}{4}C_\ell^{\alpha\alpha}$ across every multipole $\ell$.
4. **Independent Jacobson–Clausius–Raychaudhuri closure (§5.5).** Alongside the ADM variational derivation of Einstein's equations (Part 02), Jacobson (1995) showed that $\delta Q = T_{\mathrm{U}}\,dS$ on local Rindler horizons yields $R_{kk} = 8\pi G T_{kk}$. Including the Bekenstein–Hawking entropy density (`Wavetime.bekensteinHawkingEntropy_eq`) and the KSS membrane shear viscosity $\eta/s = \hbar/(4\pi)$ (`Wavetime.eta_over_s_kss_of_perfect_absorption`), we verify algebraically that the internal viscous entropy term cancels the Raychaudhuri shear identically and closes to $R_{kk} = 8\pi G T_{kk}$ for all null vectors $k^a$.

The formal counterpart to this section is the Lean 4 module `WavetimeP2/Part05.lean` (**15 public definitions and 15 public theorems — 30 declarations in total**, with 0 private helper lemmas, 15 explicit `#print axioms` checks, zero `sorry`, and strictly standard axioms).

### 5.1.1 Units and Notation Conventions

In §§5.2–5.3 we work in geometric units ($c = 1$, $G = 1$ in the Schwarzschild function $f(r) = 1 - 2M/r$), writing the dimensionless isotropic compactness as
$$
u := \frac{M}{2 r_{\mathrm{iso}}},
\qquad
r_{\mathrm{Schw}} = r_{\mathrm{iso}}(1 + u)^2 = \frac{M}{2u}(1 + u)^2,
$$
so that the classical Schwarzschild horizon $r_{\mathrm{Schw}} = 2M$ sits at $u = 1$ (and $u = 1/10$ corresponds to $r_{\mathrm{Schw}} = \frac{121}{20}M = 6.05M$). In §5.4, the fine-structure coupling $\alpha$ (and its multipole coefficients $\alpha_\ell$) and rotation angle $\beta$ are written in consistent angular/dimensionless units matching Paper 1 (`Wavetime.birefringenceAngle`, where $\beta = \alpha/2$ rad). In §5.5, we restore Newton's constant $G$ and $\hbar$ explicitly while setting $c = k_B = 1$, so that $s = 1/(4G\hbar)$, $\eta/s = \hbar/(4\pi)$, $\eta = 1/(16\pi G)$, and $T_{\mathrm{U}} = \hbar\kappa/(2\pi)$.

---

## 5.2 UV-Floored Branch G

In isotropic coordinates, Paper 1's Branch G mass cost is $m_G(u) = 2u/(1-u)$, giving the exact exterior lapse $\tau_G(u) = (1 + m_G(u))^{-1} = (1-u)/(1+u)$. Regularizing the vanishing denominator $(1-u)$ in quadrature by a dimensionless UV parameter $\varepsilon > 0$—smoothly smoothing the horizon pole over width $\Delta u \sim \varepsilon$ without introducing any piecewise branch cut—yields UV-floored Branch G.

**Definitions `branchGm` and `branchGtau`.**
For $u\in\mathbb R$ and $\varepsilon>0$,
$$
m_{\mathrm{reg}}(u,\varepsilon)
:=
\frac{2u}{\sqrt{(1-u)^2+\varepsilon^2}},
$$
$$
\tau_{\mathrm{reg}}(u,\varepsilon)
:=
\frac{1}{1+m_{\mathrm{reg}}(u,\varepsilon)}.
$$
*Algebraic form.* Writing $A := \sqrt{(1-u)^2 + \varepsilon^2}$, we have $A > 0$ for every $u \in \mathbb{R}$ and $\varepsilon > 0$, and
$$
\tau_{\mathrm{reg}}(u, \varepsilon) = \frac{A}{A + 2u}.
$$
At $u = 0$ (asymptotic spatial infinity), $m_{\mathrm{reg}}(0, \varepsilon) = 0$ and $\tau_{\mathrm{reg}}(0, \varepsilon) = 1$ exactly; as $u \to +\infty$ (deep interior), $A \sim u$, so $m_{\mathrm{reg}}(u, \varepsilon) \to 2$ and $\tau_{\mathrm{reg}}(u, \varepsilon) \to 1/3$ strictly positive. *(Note: in physical applications with $\varepsilon \ll 1$, $\tau_{\mathrm{reg}}$ attains its exact global minimum at $u_* = 1 + \varepsilon^2$ and never vanishes or flips sign anywhere on $[0, \infty)$.)*

**Theorem `branchG_uvFloored_pos_everywhere`.**
If $u\ge0$ and $\varepsilon>0$, then
$$
0<\tau_{\mathrm{reg}}(u,\varepsilon)\le1.
$$
*Proof and comment.* The denominator $\sqrt{(1-u)^2+\varepsilon^2}$ is strictly positive for all $u \in \mathbb{R}$ and $\varepsilon > 0$, so $m_{\mathrm{reg}}(u, \varepsilon) \ge 0$ for $u \ge 0$ and $1 + m_{\mathrm{reg}}(u, \varepsilon) \ge 1$; taking reciprocals gives $0 < \tau_{\mathrm{reg}}(u, \varepsilon) \le 1$. Thus the lapse remains strictly positive and subluminal everywhere, including on and inside the classical horizon $u \ge 1$. $\square$

**Theorem `branchG_uvFloored_horizon_floor`.**
For $\varepsilon>0$,
$$
\tau_{\mathrm{reg}}(1,\varepsilon)=\frac{\varepsilon}{2+\varepsilon}.
$$
*Proof and comment.* At the unregulated horizon $u=1$, $\sqrt{(1-1)^2 + \varepsilon^2} = \varepsilon$, so $m_{\mathrm{reg}}(1, \varepsilon) = 2/\varepsilon$ and $\tau_{\mathrm{reg}}(1, \varepsilon) = (1 + 2/\varepsilon)^{-1} = \varepsilon/(2+\varepsilon) > 0$. The regulator replaces the vanishing denominator by $\varepsilon$, leaving a finite, strictly positive tick floor (directly paralleling Part 04's cellular floor `WavetimeP2.mitosis_lightSpeed_floor`). $\square$

**Theorem `branchG_uvFloored_exterior_error`.**
If $u\ge0$, $u<1$, and $\varepsilon>0$, then
$$
\left|
\tau_{\mathrm{reg}}(u,\varepsilon)-\frac{1-u}{1+u}
\right|
\le
\frac{u\,\varepsilon^2}{(1-u)^2}.
$$
*Proof and comment.* Set $A = \sqrt{(1-u)^2 + \varepsilon^2}$. Because $0 \le u < 1$, we have $1 - u > 0$ and $A \ge 1 - u$. Rewriting the difference using $\tau_{\mathrm{reg}}(u, \varepsilon) = A/(A + 2u)$ gives
$$
\tau_{\mathrm{reg}}(u, \varepsilon) - \frac{1-u}{1+u}
= \frac{2u\bigl(A - (1-u)\bigr)}{(A + 2u)(1+u)}
= \frac{2u\,\varepsilon^2}{\bigl(A + (1-u)\bigr)(A + 2u)(1+u)} \ge 0,
$$
where the second equality multiplies numerator and denominator by $A + (1-u)$ and uses $A^2 - (1-u)^2 = \varepsilon^2$. Bounding $A + (1-u) \ge 2(1-u)$ and $(A + 2u)(1+u) \ge A + 2u \ge 1 - u$ yields the clean uniform upper bound $\frac{u\,\varepsilon^2}{(1-u)^2}$. This gives a quantitative $O(\varepsilon^2)$ recovery of the unregulated exterior branch $u\mapsto(1-u)/(1+u)$. (For small $\varepsilon$, the exact leading expansion is $\frac{u\varepsilon^2}{(1-u)(1+u)^2} + O(\varepsilon^4)$.) The estimate becomes singular as $u\to1^-$, where the UV floor is active. $\square$

**Theorem `branchG_uvFloored_numeric_certificate`.**
If $0<\varepsilon\le10^{-5}$, then
$$
\left|
\tau_{\mathrm{reg}}\!\left(\frac1{10},\varepsilon\right)
-\frac9{11}
\right|
<10^{-9}.
$$
*Proof and comment.* At $u = 1/10$ ($r_{\mathrm{Schw}} = \frac{121}{20}M = 6.05M$, right near the Schwarzschild ISCO at $6M$), the unregulated value is $(1 - 1/10)/(1 + 1/10) = 9/11$. Substituting $u = 1/10$ and $\varepsilon \le 10^{-5}$ into `branchG_uvFloored_exterior_error` yields
$$
\left|\tau_{\mathrm{reg}}\!\left(\frac{1}{10}, \varepsilon\right) - \frac{9}{11}\right|
\le \frac{(1/10)\cdot (10^{-5})^2}{(9/10)^2}
= \frac{10^{-9}}{81}
\approx 1.235 \times 10^{-11}
< 10^{-9}.
$$
(For comparison, the actual deviation at $\varepsilon = 10^{-5}$ is $\approx 9.18 \times 10^{-12}$.) This clears Paper 1's $1\%$ exterior strong-field tolerance by more than nine orders of magnitude while simultaneously regularizing the horizon. $\square$

**Theorem `branchG_uvFloored_matches_schwarzschild_sqrt`.**
If $u\ge0$ and $u<1$, then
$$
\tau_{\mathrm{reg}}(u,0)
=
\sqrt{1-\frac{4u}{(1+u)^2}}.
$$
*Proof and comment.* With $\varepsilon=0$ and $0 \le u < 1$, we have $\sqrt{(1-u)^2} = 1 - u$ and hence
$$
\tau_{\mathrm{reg}}(u,0)=\frac{1-u}{1+u},
$$
and the identity follows from
$$
1-\frac{4u}{(1+u)^2}
=
\left(\frac{1-u}{1+u}\right)^2.
$$
Since $r_{\mathrm{Schw}} = r_{\mathrm{iso}}(1+u)^2$ gives $\frac{2M}{r_{\mathrm{Schw}}} = \frac{4u}{(1+u)^2}$, the right-hand side is identically the exact Schwarzschild lapse $\sqrt{1 - 2M/r_{\mathrm{Schw}}}$ (matching `Wavetime.one_sub_two_areal_eq_isotropicLapse_sq` and Part 01's `WavetimeP2.tickFromU_eq_massCost_form`). $\square$

Table 9 summarizes how UV-floored Branch G resolves the tension between Paper 1's unregulated Branch G and Branch L.

| Model | Exterior accuracy ($u = 1/10$, $r \approx 6.05M$) | Horizon ($u = 1$) | Interior ($u > 1$) | Static $\ell = 2$ Love signal |
| :--- | :--- | :--- | :--- | :--- |
| Unregulated Branch G ($\varepsilon = 0$) | Exact ($0$ error vs. Schwarzschild) | $\tau = 0$ (singular $m_G$) | $\tau < 0$ (sign flip) | $k_2 = 0$ (classical horizon) |
| Paper 1 Branch L | $> 1\%$ strong-field deviation | $\tau > 0$ (finite) | $\tau > 0$ (no flip) | Potentially nonzero |
| **UV-floored Branch G ($\varepsilon > 0$)** | **$< 10^{-9}$ for $\varepsilon \le 10^{-5}$ ($O(\varepsilon^2)$)** | **$\tau = \varepsilon/(2+\varepsilon) > 0$** | **$0 < \tau \le 1$ everywhere** | **$D \neq 0$ at finite $r_0 > 2M$ (§5.3)** |

*Table 9: Resolution of Paper 1's strong-field Branch L vs. Branch G dilemma via `WavetimeP2.branchGm` and `WavetimeP2.branchGtau`.*

---

## 5.3 Static Tidal Love Number and UV Matching

A defining gravitational-wave signature of classical four-dimensional vacuum black holes is that their static $\ell = 2$ tidal Love number vanishes identically ($k_2 = 0$; Hinderer, 2008; Binnington and Poisson, 2009; Damour and Nagar, 2009). When a static polar quadrupole perturbation $H(r)$ satisfies the Schwarzschild master equation, one linearly independent solution is the polynomial $H_{\mathrm{int}}(r) = r^2 - 2Mr = r^2 f(r)$ (regular at $r = 2M$), while the second solution (proportional to the associated Legendre function $Q_2^2(r/M - 1)$) diverges logarithmically as $\ln f(r)$ at the horizon $r \to 2M^+$ and falls off as $r^{-3}$ asymptotically at large $r$. Regularity at a classical horizon forces the decaying-mode coefficient to vanish, yielding $k_2 = 0$. If instead the horizon is replaced by a UV-floored weave core at radius $r_0 > 2M$ (§5.2), the logarithmic singularity is cut off and a finite inner boundary condition $(H(r_0), H'(r_0)) = (H_0, H_0')$ generally induces a nonzero decaying mode ($D \neq 0$; Cardoso et al., 2017).

**Definitions `tidalF`, `tidalH`, and `tidalODE`.**
For $\ell=2$ static tidal perturbations,
$$
f(r):=1-\frac{2M}{r},
\qquad
H_{\mathrm{int}}(r):=r^2-2Mr=r^2f(r).
$$
The tidal ODE operator is
$$
\mathcal T_M[H](r)
:=
H''
+\left(
\frac2r+\frac{2M/r^2}{f(r)}
\right)H'
-\left(
\frac{6}{r^2f(r)}
+\frac{4M^2}{r^4f(r)^2}
\right)H.
$$
*Relation to the general $\ell$-pole polar equation.* For Schwarzschild $f(r) = 1 - 2M/r$, we have $f'(r) = 2M/r^2$ and $(f')^2 = 4M^2/r^4$; with $\ell = 2$, $\ell(\ell+1) = 6$, so $\mathcal{T}_M[H](r) = 0$ is precisely the standard static polar (even-parity, electric-type) Regge–Wheeler / Zerilli / Hinderer equation (Hinderer, 2008, Eq. 15)
$$
H'' + \left(\frac{2}{r} + \frac{f'}{f}\right)H' - \left(\frac{\ell(\ell+1)}{r^2 f} + \frac{(f')^2}{f^2}\right)H = 0.
$$

**Theorem `tidalH_hasDerivAt`.**
$$
\frac{d}{dr}\bigl(r^2-2Mr\bigr)=2r-2M.
$$

**Theorem `tidalH_deriv_hasDerivAt`.**
$$
\frac{d}{dr}\bigl(2r-2M\bigr)=2.
$$

**Theorem `tidalH_solves_ode`.**
If $M>0$ and $r>2M$, then
$$
\mathcal T_M[H_{\mathrm{int}}](r)=0.
$$
*Proof and comment.* For $r > 2M > 0$, both $r \neq 0$ and $f(r) = 1 - 2M/r \neq 0$. Substituting $H = r^2 - 2Mr$, $H' = 2r - 2M$, and $H'' = 2$ and clearing the denominator $r^4 f(r)^2 = r^2(r - 2M)^2$ yields an exact polynomial cancellation:
$$
\begin{aligned}
r^2(r-2M)^2\,\mathcal{T}_M[H_{\mathrm{int}}](r)
&= 2r^2(r-2M)^2 + \bigl(2r(r-2M)^2 + 2Mr(r-2M)\bigr)(2r-2M) \\
&\quad - \bigl(6r^2(r-2M) + 4M^2 r\bigr)(r-2M) = 0.
\end{aligned}
$$
Thus $H_{\mathrm{int}}(r)=r^2-2Mr$ is the exact growing static $\ell=2$ tidal solution outside the Schwarzschild horizon. $\square$

### 5.3.1 Boundary Matching Against the Asymptotic Decaying Mode

To illustrate cleanly how a finite inner UV boundary at $r_0 > 2M$ excites a nonzero decaying mode, `Part05.lean` solves the $2 \times 2$ matching system formed by the growing mode $H_{\mathrm{int}}(r) = r^2 - 2Mr$ (derivative $2r - 2M$) and the asymptotic decaying mode $r^{-3}$ (derivative $-3r^{-4}$).

**Definitions `tidalMatchingDet`, `tidalGrowingCoeff`, and `tidalDecayingCoeff`.**
At matching radius $r_0$,
$$
\Delta_{\mathrm{tidal}}(M,r_0)
:=
H_{\mathrm{int}}(r_0)\left(-\frac{3}{r_0^4}\right)
-(2r_0-2M)\frac{1}{r_0^3}.
$$
For boundary data $(H_0,H_0')$, the coefficients of the growing mode $r^2-2Mr$ and decaying mode $r^{-3}$ are
$$
G(M,r_0,H_0,H_0')
:=
\frac{
H_0\left(-3/r_0^4\right)-H_0'\left(1/r_0^3\right)
}{
\Delta_{\mathrm{tidal}}(M,r_0)
},
$$
$$
D(M,r_0,H_0,H_0')
:=
\frac{
H_{\mathrm{int}}(r_0)H_0'-(2r_0-2M)H_0
}{
\Delta_{\mathrm{tidal}}(M,r_0)
}.
$$
*Simplified determinant.* Expanding $H_{\mathrm{int}}(r_0) = r_0^2 - 2Mr_0$ simplifies the Wronskian determinant cleanly to
$$
\Delta_{\mathrm{tidal}}(M, r_0)
= -\frac{3(r_0 - 2M) + (2r_0 - 2M)}{r_0^3}
= -\frac{5r_0 - 8M}{r_0^3}.
$$

**Theorem `tidalMatchingDet_ne_zero`.**
If $M>0$ and $r_0>2M$, then
$$
\Delta_{\mathrm{tidal}}(M,r_0)\neq0.
$$
*Proof and comment.* For $r_0 > 2M > 0$, both $r_0^2 - 2Mr_0 = r_0(r_0 - 2M) > 0$ and $2r_0 - 2M > 0$ (equivalently $5r_0 - 8M > 2M > 0$), so $\Delta_{\mathrm{tidal}}(M, r_0) < 0$ strictly. $\square$

**Theorem `tidal_matching_2x2`.**
If $\Delta_{\mathrm{tidal}}(M,r_0)\neq0$, then
$$
H_{\mathrm{int}}(r_0)\,G+\frac{1}{r_0^3}\,D=H_0,
$$
$$
(2r_0-2M)\,G-\frac{3}{r_0^4}\,D=H_0'.
$$
*Proof and comment.* Direct verification of Cramer's rule for the $2\times2$ boundary-matching matrix $\begin{pmatrix}H_{\mathrm{int}}(r_0) & r_0^{-3} \\ 2r_0 - 2M & -3r_0^{-4}\end{pmatrix}$ between the growing mode $H_{\mathrm{int}}=r^2-2Mr$ and the decaying mode $r^{-3}$. $\square$

**Definition `tidalLoveNumber`.**
For boundary data $(H_0,H_0')=(1,0)$,
$$
\mathcal L_{\mathrm{tidal}}(M,r_0)
:=
\frac{D(M,r_0,1,0)}{G(M,r_0,1,0)}.
$$

**Theorem `tidalLoveNumber_eq`.**
If $M>0$ and $r_0>2M$, then
$$
\mathcal L_{\mathrm{tidal}}(M,r_0)
=
\frac{2(r_0-M)r_0^4}{3}.
$$
*Proof and comment.* Evaluating the Cramer formulas at the Neumann boundary data $(H_0, H_0') = (1, 0)$ yields
$$
G(M, r_0, 1, 0) = \frac{3}{r_0(5r_0 - 8M)},
\qquad
D(M, r_0, 1, 0) = \frac{2(r_0 - M)r_0^3}{5r_0 - 8M}.
$$
Taking the ratio cancels $\Delta_{\mathrm{tidal}}(M, r_0) = -(5r_0 - 8M)/r_0^3$ identically and gives $\mathcal{L}_{\mathrm{tidal}}(M, r_0) = \frac{2(r_0 - M)r_0^4}{3}$. (In geometric units, $D/G$ carries dimension $[r_0]^5$, so the dimensionless scaling factor is $\mathcal{L}_{\mathrm{tidal}}/r_0^5 = \frac{2}{3}(1 - M/r_0)$.) $\square$

**Theorem `tidal_love_number_zero_vs_uv`.**
If $M>0$ and $r_0>2M$, then
$$
\mathcal T_M[H_{\mathrm{int}}](r_0)=0,
\qquad
H_{\mathrm{int}}'(r_0)=2r_0-2M,
\qquad
D(M,r_0,1,0)\neq0.
$$
*Comment.* This combines the exact exterior ODE solution (for which classical horizon regularity sets $D = 0$, $k_2 = 0$) with the nonvanishing decaying-mode coefficient forced by a finite Neumann UV boundary at $r_0 > 2M$. *(Important caveat: replacing the asymptotic $r^{-3}$ mode with the exact Schwarzschild decaying solution $Q_2^2(r/M - 1)$ introduces the well-known logarithmic suppression $k_2 \propto \bigl|\ln(r_0/(2M) - 1)\bigr|^{-1}$ as $r_0 \to 2M^+$ [Cardoso et al., 2017], while preserving the qualitative discriminant: $k_2 = 0$ for a classical GR horizon versus $k_2 \neq 0$ for a finite UV core.)*

Figure 9 contrasts the UV-regularized Branch G lapse with the singular horizon and shows the finite-cutoff static tidal matching.

---

![](figures/fig09_uv_branchG_tidal.pdf)

*Figure 9: UV-floored Branch G horizon lapse and static $\ell=2$ tidal matching (`WavetimeP2.branchG_uvFloored_pos_everywhere`, `branchG_uvFloored_horizon_floor`, `tidalLoveNumber_eq`). (a) Regularized lapse $\tau_{\mathrm{UV}}(u,\varepsilon)=(1+2u/\sqrt{(1-u)^2+\varepsilon^2})^{-1}$ remaining strictly positive at $u=1$ with floor $\varepsilon/(2+\varepsilon)$ and matching classical GR as $\varepsilon\to 0$. (b) Static $\ell=2$ growing mode $H(r)=r(r-2M)$ and unnormalized bare Love response $k_2^{\mathrm{bare}}(r_0)=\frac{2}{3}(r_0-M)r_0^4$.*

## 5.4 Anisotropic Birefringence and Multipole Tracking

In Paper 1 (Nelson, 2026c, §7, `Wavetime.birefringence_one_winding`, `Wavetime.birefringenceAngle`), a single quantized topological winding cycle relates the cosmic birefringence angle $\beta$ directly to the fine-structure coupling via $\beta = \alpha/2$ (yielding $\beta \approx 0.209^\circ$, compatible with Planck/WMAP/ACT/Eskilt/Lonappan polarization analyses; see `Wavetime.beta_half_alpha_deg_bounds`). In Parts 07–08, the compact weavespace shape filter identifies the unique torsion-free flat chiral candidate $E_5$ whose homology $H^1(E_5; \mathbb{Z}) \cong \mathbb{Z}$ carries exactly one free winding cycle (`WavetimeP2.R_E5_sub_one_surjective`, `WavetimeP2.E5_mode_selection_mod6`).

If the effective coupling exhibits small spatial or directional variations across the celestial sphere, $\alpha(\hat{n}) = \sum_{\ell m}\alpha_{\ell m} Y_{\ell m}(\hat{n})$, then the *topological* half-winding relation $\beta(\hat{n}) = \alpha(\hat{n})/2$ imposes a rigid, parameter-free consistency test linking anisotropic cosmic birefringence directly to anisotropic $\alpha(\hat{n})$ across every multipole $\ell$.

**Definitions `birefringenceBeta` and `birefringencePowerSpectrum`.**
$$
\beta(\alpha):=\frac{\alpha}{2},
\qquad
P(\alpha^2):=\frac{\alpha^2}{4}
\quad\text{(written as $C_{aa}/4$ in Lean).}
$$

**Definition `multipoleAveragePowerSpectrum`.**
For a multipole sequence $\alpha:\mathbb N\to\mathbb R$,
$$
\overline P_N
:=
\frac{1}{N}
\sum_{\ell=0}^{N-1}
P(\alpha_\ell^2)
=
\frac{1}{N}
\sum_{\ell=0}^{N-1}\frac{\alpha_\ell^2}{4}.
$$

**Theorem `multipoleAveragePowerSpectrum_eq`.**
For every sequence $\alpha$ and every $N$,
$$
\overline P_N
=
\frac14\left(
\frac{\sum_{\ell=0}^{N-1}\alpha_\ell^2}{N}
\right).
$$
*Proof and comment.* Factoring the constant $1/4$ out of the finite sum commutes with division by $N$ identically. (Note that in Lean, $0/0 = 0$, so the identity holds even for $N = 0$.) $\square$

**Theorem `birefringence_anisotropic_multipole_tracking`.**
If $\alpha_0\neq0$, then
$$
\frac{\beta(\alpha_\ell)}{\beta(\alpha_0)}
=
\frac{\alpha_\ell}{\alpha_0},
\qquad
P(\alpha_\ell^2)=\frac14\alpha_\ell^2.
$$
*Comment.* The directional birefringence scales linearly with the anisotropic multipole coefficient ($1:1$ fractional tracking across every multipole $\ell$), and its angular power spectrum $C_\ell^{\beta\beta}$ is identically one quarter of $C_\ell^{\alpha\alpha}$. This provides a sharp observational discriminator against generic axion-like pseudoscalar fields: in an axion scenario, fluctuations $\delta\beta(\hat{n})$ are independent of spatial variations in $\alpha(\hat{n})$, whereas in Wavetime any topological modulation of $\beta$ must track $\alpha$ multipole by multipole with ratio $1:1$ in amplitude and $1:4$ in power.

---

## 5.5 Jacobson–Clausius–Raychaudhuri Closure

Parts 01 and 02 derived the static and dynamical Einstein equations from a 3D variational principle (local tick variation and shift summation by parts). As an *independent* consistency check, Jacobson (1995) showed that Einstein's field equations also emerge as a thermodynamic equation of state $\delta Q = T_{\mathrm{U}}\,dS$ applied to local Rindler horizons—with Chirco and Liberati (2010) verifying explicitly that the dissipative shear term in the null Raychaudhuri equation is canceled exactly by the internal entropy production of a membrane with KSS viscosity $\eta/s = \hbar/(4\pi)$ (Damour, 1978; Price and Thorne, 1986; Kovtun, Son, and Starinets, 2005).

On an initially expansion-free ($\theta(0) = 0$) local Rindler horizon patch of cross-sectional area $A$ generated by an affine null vector $k^a$ with parameter $\lambda$, writing $\sigma^2 := \sigma_{ab}\sigma^{ab}$ and $R_{kk} := R_{ab}k^a k^b$, the null Raychaudhuri equation gives
$$
\frac{d\theta}{d\lambda} = -\frac{1}{2}\theta^2 - \sigma^2 - R_{kk}
\quad\Longrightarrow\quad
\theta(\lambda) = -\lambda(R_{kk} + \sigma^2) + O(\lambda^2).
$$
Integrating $\frac{dA}{d\lambda} = \theta A$ from $0$ to $\lambda$ yields the area change $\Delta A = -\frac{1}{2}A\lambda^2(R_{kk} + \sigma^2)$ to leading order in $\lambda$.

**Definition `raychaudhuriDeltaArea`.**
$$
\Delta A
:=
-\frac{A\lambda^2}{2}\bigl(R+\sigma^2\bigr).
$$

**Definition `bekensteinHawkingDeltaS`.**
$$
\Delta S
:=
\frac{\Delta A}{4G\hbar}.
$$
*(Matching Paper 1's area law `Wavetime.bekensteinHawkingEntropy_eq`, fixing the entropy density $s = \frac{1}{4G\hbar}$.)*

**Definition `unruhTemperature`.**
$$
T_{\mathrm{U}}
:=
\frac{\hbar\kappa}{2\pi}.
$$
*(Where $\kappa$ is the horizon surface gravity / Rindler boost acceleration in units $c = k_B = 1$.)*

*Origin of the internal viscous entropy term.* Pairing the Bekenstein–Hawking entropy density $s = \frac{1}{4G\hbar}$ with the KSS horizon viscosity ratio $\eta/s = \frac{\hbar}{4\pi}$ (derived in Paper 1 from perfect TT absorption, `Wavetime.eta_over_s_kss_of_perfect_absorption`) fixes the horizon shear viscosity to $\eta = \frac{1}{16\pi G}$ (Damour, 1978). Integrating the membrane viscous dissipation rate $2\eta\sigma_{ab}\sigma^{ab}$ weighted by the affine boost factor $\kappa\lambda'$ over $[0, \lambda]$ and dividing by $T_{\mathrm{U}} = \frac{\hbar\kappa}{2\pi}$ yields the exact internal entropy production
$$
\Delta S_{\mathrm{visc}}
= \frac{1}{T_{\mathrm{U}}}\int_0^\lambda (2\eta\sigma^2)(\kappa\lambda')\,A\,d\lambda'
= \frac{\eta\kappa A\lambda^2\sigma^2}{T_{\mathrm{U}}}
= \frac{A\lambda^2\sigma^2}{8G\hbar}.
$$
Meanwhile, the integrated null energy flux across the horizon patch is
$$
\delta Q = -\int_0^\lambda (\kappa\lambda')\,T_{kk}\,A\,d\lambda' = -\frac{A\lambda^2\kappa T_{kk}}{2}.
$$
*(Note the sign convention: positive inward matter flux $T_{kk} > 0$ focuses the null congruence, yielding $\Delta A < 0$ and $\Delta S_{\mathrm{BH}} < 0$ for the past-directed/outward-facing boost balance $\delta Q = T_{\mathrm{U}}(\Delta S_{\mathrm{BH}} + \Delta S_{\mathrm{visc}})$, matching Jacobson, 1995, and Chirco and Liberati, 2010.)*

**Theorem `jacobson_clausius_raychaudhuri_einstein`.**
Assume $G,\hbar,\kappa,A,\lambda\neq0$ and suppose the integrated Clausius relation
$$
T_{\mathrm{U}}\left(
\Delta S\!\left(G,\hbar,\Delta A(R_{kk},\sigma^2,A,\lambda)\right)
+\frac{A\lambda^2\sigma^2}{8G\hbar}
\right)
=
-\frac{A\lambda^2\kappa T_{kk}}{2}.
$$
Then
$$
R_{kk}=8\pi G\,T_{kk}.
$$
*Proof and comment.* Substituting $\Delta A = -\frac{1}{2}A\lambda^2(R_{kk} + \sigma^2)$ into $\Delta S = \Delta A/(4G\hbar)$ yields $-\frac{A\lambda^2 R_{kk}}{8G\hbar} - \frac{A\lambda^2\sigma^2}{8G\hbar}$. Adding the KSS viscous entropy production $+\frac{A\lambda^2\sigma^2}{8G\hbar}$ cancels the shear contribution *identically*, leaving
$$
\frac{\hbar\kappa}{2\pi}\left(-\frac{A\lambda^2 R_{kk}}{8G\hbar}\right)
= -\frac{A\lambda^2\kappa R_{kk}}{16\pi G}
= -\frac{A\lambda^2\kappa T_{kk}}{2}.
$$
Canceling the nonzero common factor $-A\lambda^2\kappa/2$ (since $G, \hbar, \kappa, A, \lambda \neq 0$) immediately yields $R_{kk} = 8\pi G T_{kk}$. (Because this holds for every null vector $k^a$, adding a multiple of the metric $g_{ab}$—which satisfies $g_{ab}k^a k^b = 0$—and applying the contracted Bianchi identity recovers the full Einstein equation $G_{ab} + \Lambda g_{ab} = 8\pi G T_{ab}$ in the standard continuum argument; Jacobson, 1995.) Together with Part 02's variational ADM derivation and Part 08's 3D flux context (`WavetimeP2.ep_mpl_star_flux_relation`), plus the cofinite-tail horizon unitarity theorem (`WavetimeP2.mixedCode_cofinite_recovery`, `WavetimeP2.tailIsometricCode2_cofinite_recovery`), the Einstein–horizon sector closes consistently from two independent mathematical routes. $\square$

Figure 10 displays the linear anisotropic birefringence scaling and the independent Clausius–Raychaudhuri closure of the horizon gravitational equation.

---

![](figures/fig10_birefringence_clausius.pdf)

*Figure 10: Anisotropic birefringence scaling and Clausius–Raychaudhuri closure (`WavetimeP2.birefringence_anisotropic_multipole_tracking`, `jacobson_clausius_raychaudhuri_einstein`). (a) Exact $1:1$ linear tracking of $\beta(\alpha_\ell)/\beta(\alpha_0)$ and $1:4$ power-spectrum scaling $C_\ell^{\beta\beta}/\alpha_0^2=\frac{1}{4}(\alpha_\ell/\alpha_0)^2$. (b) Thermodynamic balance combining Unruh temperature, Bekenstein–Hawking entropy, Raychaudhuri area change, and shear dissipation to yield $R_{kk}=8\pi G T_{kk}$.*

## 5.6 Formalization Crosswalk, Epistemic Boundaries, and Axiom Audit

### 5.6.1 Declaration Crosswalk and Epistemic Ledger

Table 10 maps all **30 declarations** (**15 public definitions and 15 public theorems**, zero private helpers) of `WavetimeP2/Part05.lean` to their formal hypotheses and epistemic status, maintaining the four-category discipline of Paper 1 (Nelson, 2026c, Table 4).

| Group | Qualified Declarations (`WavetimeP2.*`) | Key Hypotheses | Epistemic Status |
| :--- | :--- | :--- | :--- |
| UV-floored Branch G defs | `branchGm`, `branchGtau` | None | Adopted definitions |
| UV-floored Branch G theorems | `branchG_uvFloored_pos_everywhere`, `branchG_uvFloored_horizon_floor`, `branchG_uvFloored_exterior_error`, `branchG_uvFloored_numeric_certificate`, `branchG_uvFloored_matches_schwarzschild_sqrt` | $u \ge 0, \varepsilon > 0$ (`pos`); $\varepsilon > 0$ (`floor`); $+ u<1$ (`err`); $0<\varepsilon\le 10^{-5}$ (`cert`); $0\le u<1$ (`sqrt`) | Derived theorems |
| Tidal ODE defs | `tidalF`, `tidalH`, `tidalODE` | None | Adopted definitions |
| Tidal ODE solution | `tidalH_hasDerivAt`, `tidalH_deriv_hasDerivAt`, `tidalH_solves_ode` | None (derivs); $M > 0, r > 2M$ (ODE) | Derived theorems |
| Tidal matching defs | `tidalMatchingDet`, `tidalGrowingCoeff`, `tidalDecayingCoeff`, `tidalLoveNumber` | None | Adopted definitions |
| Tidal matching & Love theorems | `tidalMatchingDet_ne_zero`, `tidal_matching_2x2`, `tidalLoveNumber_eq`, `tidal_love_number_zero_vs_uv` | $M>0, r_0>2M$ (`det`, `eq`, `zero_vs_uv`); $\Delta_{\mathrm{tidal}}\neq 0$ (`2x2`) | Derived theorems |
| Birefringence defs | `birefringenceBeta`, `birefringencePowerSpectrum`, `multipoleAveragePowerSpectrum` | None | Adopted definitions |
| Birefringence tracking | `multipoleAveragePowerSpectrum_eq`, `birefringence_anisotropic_multipole_tracking` | None (`avg`); $\alpha_0 \neq 0$ (`tracking`) | Derived theorems |
| Jacobson thermodynamic defs | `raychaudhuriDeltaArea`, `bekensteinHawkingDeltaS`, `unruhTemperature` | None | Adopted definitions |
| Clausius–Raychaudhuri closure | `jacobson_clausius_raychaudhuri_einstein` | $G,\hbar,\kappa,A,\lambda \neq 0$, `hClausius` | Derived theorem |

*Table 10: Complete crosswalk of all 30 declarations (15 public definitions and 15 public theorems) in `WavetimeP2/Part05.lean`.*

### 5.6.2 Explicit Epistemic Boundaries

1. **Phenomenological UV regulator $\varepsilon$:** `branchGm` and `branchGtau` smooth the horizon pole $1 - u$ via a positive parameter $\varepsilon$ (motivated by the $a_2$ UV stiffness of Part 02 and the Planck scale $\varepsilon \sim \ell_P/r_s$). Deriving the exact functional profile of the UV core from a non-perturbative weave equation of motion lies outside `Part05.lean`. Note also that $\tau_{\mathrm{reg}}$ bounds the lapse cleanly on $[0, \infty)$ ($0 < \tau_{\mathrm{reg}} \le 1$), while verifying full curvature-invariant finiteness (e.g. Kretschmann scalar $R_{\mu\nu\rho\sigma}R^{\mu\nu\rho\sigma}$) for the regularized interior metric is not formalized here.
2. **Asymptotic $r^{-3}$ basis in tidal matching:** `tidalH_solves_ode` proves exact satisfaction of the static polar $\ell = 2$ Schwarzschild perturbation ODE for $H_{\mathrm{int}}(r) = r^2 - 2Mr$. In `tidalMatchingDet`, `tidal_matching_2x2`, and `tidalLoveNumber_eq`, the second basis function is the *asymptotic* decaying mode $r^{-3}$ rather than the exact associated Legendre function $Q_2^2(r/M - 1)$. Using the exact $Q_2^2$ mode preserves the qualitative signature $k_2 \neq 0$ for $r_0 > 2M$ versus $k_2 = 0$ at $r_0 = 2M$, while replacing the polynomial scaling $\frac{2}{3}(1-M/r_0)$ with the logarithmic suppression $k_2 \propto \lvert\ln(r_0/(2M) - 1)\rvert^{-1}$ near the horizon (Cardoso et al., 2017).
3. **Observational status of anisotropic birefringence:** `birefringence_anisotropic_multipole_tracking` derives the exact algebraic consequence of $\beta = \alpha/2$ for multipole variations $\alpha_\ell$. It does *not* claim that nonzero higher multipoles $\alpha_\ell$ ($\ell \ge 1$) have been observed; rather, it states a sharp falsifiable prediction ($1:1$ amplitude ratio, $1:4$ power ratio) should anisotropic birefringence or spatial $\alpha$-variations be detected.
4. **Integrated Clausius relation to full tensorial Einstein equation:** `jacobson_clausius_raychaudhuri_einstein` proves the exact algebraic cancellation of $\sigma^2$ and reduction to $R_{kk} = 8\pi G T_{kk}$ assuming the integrated Clausius relation with KSS viscous entropy production $\frac{A\lambda^2\sigma^2}{8G\hbar}$. Promoting $R_{ab}k^a k^b = 8\pi G T_{ab}k^a k^b$ for all null vectors $k^a$ to the full tensorial equation $G_{ab} + \Lambda g_{ab} = 8\pi G T_{ab}$ via local conservation $\nabla^a T_{ab} = 0$ and the contracted Bianchi identity is standard differential geometry cited in prose (Jacobson, 1995), not formalized in `Part05.lean`.

### 5.6.3 Axiom Audit

The Lean file `WavetimeP2/Part05.lean` closes with **15 explicit `#print axioms` checks** covering every public theorem:
`branchG_uvFloored_matches_schwarzschild_sqrt`, `branchG_uvFloored_pos_everywhere`, `branchG_uvFloored_horizon_floor`, `branchG_uvFloored_exterior_error`, `branchG_uvFloored_numeric_certificate`, `tidalH_hasDerivAt`, `tidalH_deriv_hasDerivAt`, `tidalH_solves_ode`, `tidalMatchingDet_ne_zero`, `tidal_matching_2x2`, `tidalLoveNumber_eq`, `tidal_love_number_zero_vs_uv`, `multipoleAveragePowerSpectrum_eq`, `birefringence_anisotropic_multipole_tracking`, and `jacobson_clausius_raychaudhuri_einstein`.

All 15 printed theorems compile cleanly without `sorry`, `admit`, custom axioms, `native_decide`, `unsafe`, or `partial`, and depend transitively only on the three standard Lean 4 logical axioms (`propext`, `Classical.choice`, `Quot.sound`).

---

# 6. Canonical Anticommutation Relations and the Pure-Integer Exterior Algebra

## 6.1 Motivation, Fermionic Algebra Without Hilbert Space, and Overview

In Paper 1 (Nelson, 2026c, §4.2), the supporting algebraic module for the black-hole spectrum (`WavetimeBH/Part07.lean`) demonstrated that the **bosonic** canonical commutation relations (CCR) require neither a complex Hilbert space nor an analytic completion: the real polynomial ring $\mathbb{R}[X]$ equipped with `Wavetime.modeAnnih` ($p \mapsto p'$) and `Wavetime.modeCreate` ($p \mapsto Xp$) already satisfies $[a, a^\dagger] = 1$, $[N, a] = -a$, $[N, a^\dagger] = a^\dagger$, and unique constant vacuum (`Wavetime.mode_commutator`, `Wavetime.modeNumber_comm_annih`, `Wavetime.modeNumber_comm_create`, `Wavetime.mode_vacuum_unique`).

A natural structural question remained open: *does the **fermionic** counterpart—the $n$-mode Canonical Anticommutation Relations (CAR) and Pauli exclusion principle—likewise exist purely algebraically, even over the bare integers $\mathbb{Z}$, without complex numbers $\mathbb{C}$, inner-product completions, or background spacetime coordinates?* Answering this affirmatively connects the algebraic quantum layer directly to the integer-valued topological invariants emphasized across the Wavetime program (Nelson, 2026a, Nelson, 2026b; Part 07, `WavetimeP2.closedWinding_sum_zero`, `WavetimeP2.pos_charge_neutral_closed`): fermion occupation numbers and Jordan–Wigner parity signs live natively in $\mathbb{Z}$. Only later, when modeling continuous Hawking-tail unitarity and AMPS-compatible isometric encoding (`TailRecovery.lean`, `WavetimeP2.canonicalCode_not_cofinite_injective`, `WavetimeP2.mixedCode_cofinite_recovery`, `WavetimeP2.tailIsometricCode2_cofinite_recovery`), are complex $\ell^2(\mathbb{N})$ amplitudes introduced.

Table 11 contrasts Paper 1's algebraic bosonic CCR with the pure-integer fermionic CAR formalized in `WavetimeP2/Part06.lean`.

| Feature | Paper 1: Bosonic CCR (`WavetimeBH/Part07`) | Paper 2 Part 06: Fermionic CAR (`WavetimeP2/Part06`) |
| :--- | :--- | :--- |
| Carrier module | Real polynomial ring $\mathbb{R}[X]$ | Free $\mathbb{Z}$-module $\mathbb{Z}^{\mathcal{P}(\{0,\dots,n-1\})} \cong \bigwedge(\mathbb{Z}^n)$ |
| Base ring | $\mathbb{R}$ | $\mathbb{Z}$ (pure integers; no $\mathbb{R}$ or $\mathbb{C}$) |
| Rank / dimension | Countably infinite (1 mode, $X^k$) | Finite rank $2^n$ (arbitrary $n \in \mathbb{N}$ modes) |
| Fundamental bracket | $[a, a^\dagger] = \operatorname{id}$ | $\{L_i, L_j\} = 0$, $\{D_i, D_j\} = 0$, $\{D_j, L_i\} = \delta_{ij}\operatorname{id}$ |
| Exclusion / occupation | Unbounded ($N X^k = k X^k$) | Binary ($L_i^2 = D_i^2 = 0$, $N_i(\delta_T) = \mathbf{1}_{i\in T}\,\delta_T$) |
| Hilbert space / completion? | None | None |

*Table 11: Algebraic parallel between Paper 1's Hilbert-space-free bosonic CCR (Nelson, 2026c, §4.2) and Paper 2 Part 06's pure-integer $n$-mode fermionic CAR exterior algebra.*

The formal counterpart to this section is the Lean 4 module `WavetimeP2/Part06.lean` (**3 public definitions, 7 public lemmas, and 7 public theorems — 17 declarations in total**, with 0 private helper lemmas, 14 explicit `#print axioms` checks, zero `sorry`, and strictly standard axioms).

### 6.1.1 Notation and Module Conventions

For $n\in\mathbb N$, we work on the free $\mathbb Z$-module of functions $v:\mathcal P(\{0,\dots,n-1\})\to\mathbb Z$, i.e. on the exterior algebra of a rank-$n$ module. For a subset $S\subseteq\{0,\dots,n-1\}$ and $i\in\{0,\dots,n-1\}$, define the ordering sign
$$
\epsilon_i(S):=(-1)^{|\{k\in S: k<i\}|}
$$
—this is `carSign i S` in the Lean source.

Concretely, identifying each indicator function $\delta_T$ ($\delta_T(S) = 1$ if $S = T$, else $0$) with the ordered exterior wedge product $e_T := e_{i_1} \wedge \cdots \wedge e_{i_k} \in \bigwedge^k(\mathbb{Z}^n)$ for $T = \{i_1 < \cdots < i_k\}$, the sign $\epsilon_i(S)$ is precisely the parity $(-1)^m$ accumulated when moving the $i$-th basis generator $e_i$ past the $m = \lvert\{k \in S : k < i\}\rvert$ occupied modes ordered strictly before $i$ (Jordan and Wigner, 1928).

---

## 6.2 Sign Lemmas (Jordan–Wigner Parity Combinatorics)

Every anticommutation relation in the fermionic exterior algebra reduces to elementary parity bookkeeping for $\epsilon_i(S)$ under single-element insertion and deletion. Because we work over $\mathbb{Z}$ (with no division by $2$), every sign identity below holds by exact trichotomy on the total order of `Fin n`.

**Declaration `carSign`.**
$$
\epsilon_i(S):=(-1)^{\left|S\cap\{k:k<i\}\right|}.
$$
*Remark.* Clearly $\epsilon_i(S) \in \{+1, -1\}$ and $\epsilon_i(S)^2 = 1$ for all $i, S$.

**Lemma `filter_lt_insert`.**
For all $i,j$ and $S$,
$$
\{k\in S\cup\{j\}:k<i\}
=
\begin{cases}
\{j\}\cup\{k\in S:k<i\},&j<i,\\[4pt]
\{k\in S:k<i\},&j\ge i.
\end{cases}
$$
*Proof.* An element $k$ belongs to $(S\cup\{j\}) \cap \{k : k < i\}$ iff either $k = j < i$ or $k \in S$ with $k < i$, yielding `Finset.filter_insert`. $\square$

**Lemma `carSign_insert_lt`.**
$$
\epsilon_i(S\cup\{j\})
=
\begin{cases}
-1,&j<i\ \text{and}\ j\notin S,\\
1,&\text{otherwise},
\end{cases}
\ \epsilon_i(S).
$$
Equivalently,
$$
\epsilon_i(S\cup\{j\})
=
\bigl(\mathbf 1_{\{j<i,\ j\notin S\}}(-1)
+\mathbf 1_{\{\neg(j<i,\ j\notin S)\}}(+1)\bigr)\epsilon_i(S).
$$
*Proof.* By `filter_lt_insert`, if $j \ge i$ then the filtered set is unchanged (factor $+1$). If $j < i$ and $j \in S$, then $j$ already belongs to the filtered set, so inserting it changes nothing (factor $+1$). Only when $j < i$ and $j \notin S$ does the cardinality increase by exactly $1$, multiplying $(-1)^{\lvert\cdot\rvert}$ by $-1$. $\square$

**Lemma `carSign_erase_lt`.**
$$
\epsilon_i(S\setminus\{j\})
=
\begin{cases}
-1,&j<i\ \text{and}\ j\in S,\\
1,&\text{otherwise},
\end{cases}
\ \epsilon_i(S).
$$
*Proof.* If $j \notin S$, then $S\setminus\{j\} = S$ (factor $+1$). If $j \in S$, write $S = (S\setminus\{j\})\cup\{j\}$ with $j \notin S\setminus\{j\}$ and apply `carSign_insert_lt`: the sign flips iff $j < i$. $\square$

**Lemma `carSign_erase_ne`.**
If $i\neq j$ and $i,j\in S$, then
$$
\epsilon_i(S)\,\epsilon_j(S\setminus\{i\})
=
-\epsilon_j(S)\,\epsilon_i(S\setminus\{j\}).
$$
*Proof and comment.* Apply `carSign_erase_lt` to both $\epsilon_j(S\setminus\{i\})$ and $\epsilon_i(S\setminus\{j\})$. Since $i \neq j$ and both lie in $S$, trichotomy gives *exact* asymmetry:
- if $i < j$, then $\neg(j < i)$, so $\epsilon_j(S\setminus\{i\}) = -\epsilon_j(S)$ while $\epsilon_i(S\setminus\{j\}) = +\epsilon_i(S)$;
- if $j < i$, then $\neg(i < j)$, so $\epsilon_j(S\setminus\{i\}) = +\epsilon_j(S)$ while $\epsilon_i(S\setminus\{j\}) = -\epsilon_i(S)$.

In either case, the left-hand side equals $-\epsilon_i(S)\epsilon_j(S)$ and the right-hand side matches. This is the exact sign identity responsible for the anticommutation of distinct `carL` operators. $\square$

**Lemma `carSign_insert_other`.**
If $i\neq j$ and $i,j\notin S$, then
$$
\epsilon_i(S)\,\epsilon_j(S\cup\{i\})
=
-\epsilon_j(S)\,\epsilon_i(S\cup\{j\}).
$$
*Proof.* Dual to `carSign_erase_ne`: applying `carSign_insert_lt` to both factors when $i \neq j$ and $i, j \notin S$ flips exactly one factor by $-1$ regardless of whether $i < j$ or $j < i$. $\square$

**Lemma `carSign_erase_insert_ne`.**
If $i\neq j$, $i\in S$, and $j\notin S$, then
$$
\epsilon_j(S)\,\epsilon_i(S\cup\{j\})
+
\epsilon_i(S)\,\epsilon_j(S\setminus\{i\})
=0.
$$
*Proof.* Apply `carSign_insert_lt` to $\epsilon_i(S\cup\{j\})$ and `carSign_erase_lt` to $\epsilon_j(S\setminus\{i\})$. Since $i \in S$ and $j \notin S$ with $i \neq j$:
- if $i < j$, then the first term is $+\epsilon_j(S)\epsilon_i(S)$ and the second is $-\epsilon_i(S)\epsilon_j(S)$;
- if $j < i$, then the first term is $-\epsilon_j(S)\epsilon_i(S)$ and the second is $+\epsilon_i(S)\epsilon_j(S)$.

In both cases their sum vanishes identically over $\mathbb{Z}$. $\square$

**Lemma `carSign_erase_insert_same`.**
For every $i$ and $S$,
$$
\epsilon_i(S)\,\epsilon_i(S\setminus\{i\})=1.
$$
*Proof.* Since $i < i$ is false, `carSign_erase_lt` gives $\epsilon_i(S\setminus\{i\}) = \epsilon_i(S)$, so $\epsilon_i(S)\epsilon_i(S\setminus\{i\}) = \epsilon_i(S)^2 = \bigl((-1)^m\bigr)^2 = 1$. $\square$

---

## 6.3 Exterior Multiplication and Interior Contraction Operators

We now define the two $\mathbb{Z}$-linear endomorphism families `carL` ($L_i$) and `carD` ($D_i$) on the rank-$2^n$ free $\mathbb{Z}$-module $M_n := (\mathcal{P}(\{0,\dots,n-1\}) \to \mathbb{Z})$.

**Definition `carL`.**
The operator $L_i$ on $\mathbb Z$-valued functions of finite subsets is
$$
(L_i v)(S)
:=
\begin{cases}
\epsilon_i(S)\,v(S\setminus\{i\}),&i\in S,\\[4pt]
0,&i\notin S.
\end{cases}
$$
It is $\mathbb Z$-linear (preserving addition and $\mathbb{Z}$-scalar multiplication pointwise by distributivity and associativity).

**Definition `carD`.**
The adjoint operator $D_i$ on $\mathbb Z$-valued functions of finite subsets is
$$
(D_i v)(S)
:=
\begin{cases}
0,&i\in S,\\[4pt]
\epsilon_i(S)\,v(S\cup\{i\}),&i\notin S.
\end{cases}
$$
It is also $\mathbb Z$-linear.

### 6.3.1 Action on Basis States (Kets), Adjointness, and Coordinate-Pullback Duality

*Important precision note on creation vs. annihilation labels.* On a function $v(S)$, $(L_i v)(S)$ evaluates $v$ at the smaller subset $S\setminus\{i\}$ (a *pullback* contraction of coordinates), while $(D_i v)(S)$ evaluates $v$ at the larger subset $S\cup\{i\}$. However, when acting on the **exterior-algebra basis states (kets)** $\delta_T$ ($\delta_T(S) = 1$ iff $S = T$, representing $e_T \in \bigwedge^{\lvert T\rvert}(\mathbb{Z}^n)$), the grade shifts go in the *opposite* direction (just as $(a^\dagger v)_k = v_{k-1}$ shifts indices down on components while sending $|k-1\rangle \mapsto |k\rangle$):
- Evaluating $(L_i \delta_T)(S)$ yields a nonzero value iff $i \in S$ and $S\setminus\{i\} = T$, i.e. iff $i \notin T$ and $S = T\cup\{i\}$ (where $\epsilon_i(T\cup\{i\}) = \epsilon_i(T)$), so
  $$
  L_i(\delta_T) = \begin{cases} \epsilon_i(T)\,\delta_{T\cup\{i\}}, & i \notin T,\\ 0, & i \in T. \end{cases}
  $$
  Thus on basis states $\delta_T$, **$L_i$ is left exterior multiplication $e_i \wedge (\cdot)$ (fermionic creation $a_i^\dagger$)**, raising the grade $\lvert T\rvert \mapsto \lvert T\rvert + 1$ (e.g. $L_i(\delta_\emptyset) = \delta_{\{i\}}$).
- Evaluating $(D_i \delta_T)(S)$ yields a nonzero value iff $i \notin S$ and $S\cup\{i\} = T$, i.e. iff $i \in T$ and $S = T\setminus\{i\}$ (where $\epsilon_i(T\setminus\{i\}) = \epsilon_i(T)$), so
  $$
  D_i(\delta_T) = \begin{cases} \epsilon_i(T)\,\delta_{T\setminus\{i\}}, & i \in T,\\ 0, & i \notin T. \end{cases}
  $$
  Thus on basis states $\delta_T$, **$D_i$ is interior contraction/derivation $\iota_{e_i^*}$ (fermionic annihilation $a_i$)**, lowering the grade $\lvert T\rvert \mapsto \lvert T\rvert - 1$ (e.g. $D_i(\delta_\emptyset) = 0$).

Notice two immediate algebraic corollaries over $\mathbb{Z}$ (stated here as explanatory context, not separate Lean declarations):
1. **Exact $\mathbb{Z}$-adjointness:** Under the canonical symmetric $\mathbb{Z}$-bilinear pairing $\langle v, w\rangle := \sum_{S\subseteq\{0,\dots,n-1\}} v(S)w(S)$ (requiring no complex conjugation or Hilbert-space completion), the bijection $T \mapsto T\cup\{i\}$ yields $\langle L_i v, w\rangle = \langle v, D_i w\rangle$ identically.
2. **Occupation-number projector & particle–hole symmetry:** Setting $N_i := L_i D_i$ yields $N_i(\delta_T) = \mathbf{1}_{i\in T}\,\delta_T$, satisfying $N_i^2 = N_i$ (binary eigenvalues $0, 1$) and total fermion number $\sum_{i=0}^{n-1} N_i(\delta_T) = \lvert T\rvert\,\delta_T$. Moreover, the CAR algebra is completely symmetric under particle–hole (Hodge) duality $L_i \leftrightarrow D_i$.

Figure 11 presents the integer exterior-algebra operators and their three-mode matrix representation, including the anticommutation and Pauli-exclusion relations.

---

![](figures/fig11_integer_car_lattice.pdf)

*Figure 11: Pure-integer exterior algebra and matrix representation for three weave modes (`WavetimeP2.carSign_insert_lt`, `L_anticomm`, `CAR_identity`, `pauli_exclusion`). (a) Boolean-cube Hasse diagram of $\Lambda^\bullet(\mathbb{Z}^3)$ (rank $1+3+3+1=8$) with solid navy ($+1$) and dashed crimson ($-1$) creation-sign edges. (b) Exact integer matrices $L_1$ and $\{L_1,D_1\}=I_8$ over $\mathbb{Z}$ verifying $L_1^2=0$.*

## 6.4 Canonical Anticommutation Relations

**Theorem `L_anticomm`.**
For every $i,j\in\{0,\dots,n-1\}$,
$$
L_iL_j+L_jL_i=0.
$$
*Proof.* Fix $v \in M_n$ and $S \subseteq \{0,\dots,n-1\}$.
- If $i = j$: when $i \notin S$, both terms vanish immediately; when $i \in S$, each term evaluates $(L_i v)(S\setminus\{i\}) = 0$ because $i \notin S\setminus\{i\}$.
- If $i \neq j$: both terms vanish unless $i \in S$ and $j \in S$ (since erasing $i$ preserves membership of $j$ and vice versa). When $i, j \in S$, using $(S\setminus\{i\})\setminus\{j\} = (S\setminus\{j\})\setminus\{i\}$, the sum equals
  $$
  \Bigl(\epsilon_i(S)\epsilon_j(S\setminus\{i\}) + \epsilon_j(S)\epsilon_i(S\setminus\{j\})\Bigr)\,v\bigl((S\setminus\{j\})\setminus\{i\}\bigr) = 0
  $$
  by `carSign_erase_ne`. $\square$

**Theorem `D_anticomm`.**
For every $i,j$,
$$
D_iD_j+D_jD_i=0.
$$
*Proof.* Fix $v \in M_n$ and $S$.
- If $i = j$: when $i \in S$, both terms vanish; when $i \notin S$, each evaluates $(D_i v)(S\cup\{i\}) = 0$ because $i \in S\cup\{i\}$.
- If $i \neq j$: both terms vanish unless $i \notin S$ and $j \notin S$. In that case, using $(S\cup\{i\})\cup\{j\} = (S\cup\{j\})\cup\{i\}$, the sum equals
  $$
  \Bigl(\epsilon_i(S)\epsilon_j(S\cup\{i\}) + \epsilon_j(S)\epsilon_i(S\cup\{j\})\Bigr)\,v\bigl((S\cup\{j\})\cup\{i\}\bigr) = 0
  $$
  by `carSign_insert_other`. $\square$

**Theorem `CAR_identity`.**
For every $i,j$,
$$
D_jL_i+L_iD_j
=
\begin{cases}
\operatorname{id},&i=j,\\
0,&i\neq j.
\end{cases}
$$
Equivalently,
$$
\{D_j,L_i\}=\delta_{ij}\operatorname{id}.
$$
*Proof and comment.* Fix $v \in M_n$ and $S$.
- **Diagonal case ($i = j$):** The two summands partition all subsets $S$ cleanly by membership of $i$:
  - If $i \in S$, then $(D_i L_i v)(S) = 0$, while
    $$
    (L_i D_i v)(S) = \epsilon_i(S)\,\epsilon_i(S\setminus\{i\})\,v\bigl((S\setminus\{i\})\cup\{i\}\bigr) = 1 \cdot v(S) = v(S)
    $$
    by `carSign_erase_insert_same`.
  - If $i \notin S$, then $(L_i D_i v)(S) = 0$, while
    $$
    (D_i L_i v)(S) = \epsilon_i(S)\,\epsilon_i(S\cup\{i\})\,v\bigl((S\cup\{i\})\setminus\{i\}\bigr) = 1 \cdot v(S) = v(S)
    $$
    by `carSign_insert_lt` (since $\neg(i < i)$ gives $\epsilon_i(S\cup\{i\}) = \epsilon_i(S)$ and $\epsilon_i(S)^2 = 1$).
  Thus $(D_i L_i + L_i D_i)v = v$ identically
- **Off-diagonal case ($i \neq j$):** Three of the four membership branches vanish immediately: if $i \notin S, j \notin S$ then $L_i$ annihilates the first term and $i \notin S\cup\{j\}$ annihilates the second; if $i \in S, j \in S$ then $D_j$ annihilates the second term and $j \in S\setminus\{i\}$ annihilates the first; if $i \notin S, j \in S$ both outer operators return $0$. Only $(i \in S, j \notin S)$ survives, where $(S\cup\{j\})\setminus\{i\} = (S\setminus\{i\})\cup\{j\}$ and the sum evaluates to
  $$
  \Bigl(\epsilon_j(S)\epsilon_i(S\cup\{j\}) + \epsilon_i(S)\epsilon_j(S\setminus\{i\})\Bigr)\,v\bigl((S\setminus\{i\})\cup\{j\}\bigr) = 0
  $$
  by `carSign_erase_insert_ne`.

Together with the two anticommutation relations, this is the standard CAR algebra of fermions (Jordan and Wigner, 1928; Bratteli and Robinson, 1997): distinct creators anticommute, distinct annihilators anticommute, and a creator and annihilator have the canonical nonzero anticommutator only when their indices coincide. $\square$

*Algebraic corollary: integer Clifford / Majorana generators.* Over $\mathbb{Z}$ directly (with no $\mathrm{i}$ or $\mathbb{C}$ needed), defining $\gamma_i^+ := L_i + D_i$ and $\gamma_i^- := L_i - D_i$ gives immediate generators of the split Clifford algebra $\mathrm{Cl}_{n,n}(\mathbb{Z})$:
$$
\{\gamma_i^+, \gamma_j^+\} = 2\delta_{ij}\operatorname{id},
\qquad
\{\gamma_i^-, \gamma_j^-\} = -2\delta_{ij}\operatorname{id},
\qquad
\{\gamma_i^+, \gamma_j^-\} = 0.
$$
(Upon extending scalars to $\mathbb{C}$, replacing $\gamma_i^-$ with $\tilde{\gamma}_i^- := \mathrm{i}(L_i - D_i)$ turns these into the standard $2n$ Hermitian Majorana fermion operators satisfying $\{\gamma_a, \gamma_b\} = 2\delta_{ab}\operatorname{id}$.)

---

## 6.5 Pauli Exclusion and the Bundled Exterior-Algebra Statement

Because $2$ is not invertible in $\mathbb{Z}$ (or in characteristic-$2$ reductions $\mathbb{Z}/2\mathbb{Z}$), the nilpotency identities $L_i^2 = 0$ and $D_i^2 = 0$ should be proved *directly* rather than deduced from $2L_i^2 = 0$—and `Part06.lean` does exactly that.

**Theorem `L_pauli`.**
For every $i$,
$$
L_i^2=0.
$$
*Proof.* For any $v \in M_n$ and $S$: if $i \notin S$ then $(L_i(L_i v))(S) = 0$; if $i \in S$, it evaluates $(L_i v)(S\setminus\{i\}) = 0$ because $i \notin S\setminus\{i\}$. $\square$

**Theorem `D_pauli`.**
For every $i$,
$$
D_i^2=0.
$$
*Proof.* Dual to `L_pauli`: if $i \in S$ then $(D_i(D_i v))(S) = 0$; if $i \notin S$, it evaluates $(D_i v)(S\cup\{i\}) = 0$ because $i \in S\cup\{i\}$. $\square$

**Theorem `pauli_exclusion`.**
For every $i$,
$$
L_i^2=0\qquad\text{and}\qquad D_i^2=0.
$$
*Comment.* Applying the same exterior multiplication or interior contraction twice yields zero identically: no two fermions can occupy the same mode $i$ (Pauli, 1925). Because the proof avoids dividing by $2$, the exact same combinatorial argument remains valid over any commutative ring—even in characteristic $2$

**Theorem `integer_CAR_exterior_algebra`.**
For every $n$ and all $i,j\in\{0,\dots,n-1\}$,
$$
\begin{aligned}
&L_iL_j+L_jL_i=0,\\
&D_iD_j+D_jD_i=0,\\
&D_jL_i+L_iD_j=\delta_{ij}\operatorname{id},\\
&L_i^2=0\ \text{ and }\ D_i^2=0.
\end{aligned}
$$
*Comment.* This bundles the integer exterior-algebra CAR identities proved separately above into one canonical, universally quantified statement across all finite mode counts $n \in \mathbb{N}$—completing the pure-integer fermionic twin to Paper 1's Hilbert-space-free bosonic CCR (Nelson, 2026c, §4.2).

Figure 12 records the Jordan–Wigner sign table and the combinatorial parity structure behind the Hilbert-space-free fermionic construction.

---

![](figures/fig12_car_sign_table.pdf)

*Figure 12: Jordan–Wigner parity combinatorics and Hilbert-space-free particle statistics (`WavetimeP2.integer_CAR_exterior_algebra`). (a) Complete sign matrix $\mathrm{carSign}(i,S)=(-1)^{|\{k\in S:k<i\}|}$ for $i\in\{0,1,2,3\}$ across all 16 subsets $S\subseteq\{0,1,2,3\}$. (b) Structural comparison of Paper 1's bosonic CCR over $\mathbb{R}/\mathbb{C}$ and Paper 2's fermionic CAR over $\mathbb{Z}$.*

## 6.6 Formalization Crosswalk, Epistemic Boundaries, and Axiom Audit

### 6.6.1 Declaration Crosswalk and Epistemic Ledger

Table 12 maps all **17 declarations** (**3 public definitions, 7 public lemmas, and 7 public theorems**, zero private helpers) of `WavetimeP2/Part06.lean` to their formal hypotheses and epistemic status, maintaining the four-category discipline of Paper 1 (Nelson, 2026c, Table 4).

| Group | Qualified Declarations (`WavetimeP2.*`) | Key Hypotheses | Epistemic Status |
| :--- | :--- | :--- | :--- |
| Sign definition | `carSign` | Finite `n`, `i : Fin n`, `S : Finset (Fin n)` | Adopted definition |
| Single-step sign lemmas | `filter_lt_insert`, `carSign_insert_lt`, `carSign_erase_lt` | None | Derived lemmas |
| Pairwise sign lemmas | `carSign_erase_ne`, `carSign_insert_other`, `carSign_erase_insert_ne`, `carSign_erase_insert_same` | $i \neq j$ and matching memberships (first 3); none (last) | Derived lemmas |
| Exterior/CAR operators | `carL`, `carD` | None ($\mathbb{Z}$-linear maps) | Adopted definitions |
| Anticommutation & CAR | `L_anticomm`, `D_anticomm`, `CAR_identity` | Arbitrary $n \in \mathbb{N}$, $i, j \in \operatorname{Fin} n$ | Derived theorems |
| Pauli exclusion | `L_pauli`, `D_pauli`, `pauli_exclusion` | Arbitrary $n \in \mathbb{N}$, $i \in \operatorname{Fin} n$ | Derived theorems |
| Bundled CAR theorem | `integer_CAR_exterior_algebra` | Universal in $n, i, j$ | Derived theorem |

*Table 12: Complete crosswalk of all 17 declarations (3 public definitions, 7 public lemmas, and 7 public theorems) in `WavetimeP2/Part06.lean`.*

### 6.6.2 Explicit Epistemic Boundaries

1. **Finite-mode algebraic CAR versus relativistic QFT:** `Part06.lean` proves the complete finite-$n$ fermionic CAR exterior algebra and Pauli exclusion over $\mathbb{Z}$. It does *not* formalize relativistic Dirac spinors, the Lorentz-covariant spin–statistics theorem (Weyl, 1939; Peskin and Schroeder, 1995), interacting fermionic Lagrangians, or the infinite-mode $C^*$-CAR completion ($n \to \infty$; Bratteli and Robinson, 1997).
2. **Pure-integer layer versus Hilbert-space unitarity module:** Working over $\mathbb{Z}$ proves that fermionic statistics and Pauli exclusion are purely discrete combinatorial structures requiring no complex amplitudes or Hilbert space. By contrast, continuous AMPS-compatible Hawking-tail recovery (`TailRecovery.lean`, `WavetimeP2.mixedCode_cofinite_recovery`, `WavetimeP2.tailIsometricCode2_cofinite_recovery`) explicitly employs complex $\ell^2(\mathbb{N})$ amplitudes and orthonormal Gram–Schmidt codes.
3. **Basis-ket versus coordinate-pullback labeling:** As clarified in §6.3.1, on exterior-algebra basis states $\delta_T$, `carL` raises grade ($e_i \wedge \cdot$, creation) and `carD` lowers grade ($\iota_{e_i^*}$, annihilation), while on function values $v(S)$ `carL` evaluates at $S\setminus\{i\}$ and `carD` evaluates at $S\cup\{i\}$. Both readings satisfy the identical CAR algebra by particle–hole symmetry $L_i \leftrightarrow D_i$.
4. **Prose corollaries versus formalized theorems:** The basis-ket action formulas, exact $\mathbb{Z}$-adjointness $\langle L_i v, w\rangle = \langle v, D_i w\rangle$, occupation-number projector $N_i = L_i D_i$, and integer split Clifford generators $\gamma_i^\pm = L_i \pm D_i$ are recorded in §§6.3.1 and 6.4 as direct algebraic corollaries rather than separate Lean theorems in `Part06.lean`.

### 6.6.3 Axiom Audit

The Lean file `WavetimeP2/Part06.lean` closes with **14 explicit `#print axioms` checks** covering every public lemma and theorem:
`filter_lt_insert`, `carSign_insert_lt`, `carSign_erase_lt`, `carSign_erase_ne`, `carSign_insert_other`, `carSign_erase_insert_ne`, `carSign_erase_insert_same`, `L_anticomm`, `D_anticomm`, `CAR_identity`, `L_pauli`, `D_pauli`, `pauli_exclusion`, and `integer_CAR_exterior_algebra`.

*(The 3 public definitions `carSign`, `carL`, and `carD` are invoked directly inside those 14 printed declarations, so their axiom dependencies are checked transitively.)* All 14 printed lemmas and theorems compile cleanly without `sorry`, `admit`, custom axioms, `native_decide`, `unsafe`, or `partial`, and depend transitively only on the three standard Lean 4 logical axioms (`propext`, `Classical.choice`, `Quot.sound`).

---

# 7. Closed-Weave Neutrality, Flat-Torus Monodromy, Cyclotomic Norms, and Weave-Shape Filters

## 7.1 Motivation, Global Topology of 3D Weavespace, and Overview of Results

Every preceding module of this paper implicitly made contact with the *global* topology of the three-dimensional weave:
- **Boundary-free summation by parts:** Part 02's discrete momentum constraint (`WavetimeP2.sum_by_parts_equiv`, `WavetimeP2.adm_momentum_from_shift_variation`) requires a finite closed patch domain with bijective shift maps and no spatial boundary.
- **Finite total cell count for mitosis:** Part 04's variational cell mitosis and Buchert domain averaging operate on finite collections of cells (`Fintype P`) without requiring an infinite ambient container.
- **Non-exact global winding for cosmic birefringence:** Part 03 proved that relative-tick $1$-cochains (`WavetimeP2.relativeTickTransport_cycle_trivial`) are exact and therefore carry trivial loop holonomy around *every* closed cycle. To host a quantized primitive winding $\Delta\theta = 2\pi \implies \beta = \alpha/2$ (Paper 1, Nelson, 2026c, §7, `Wavetime.birefringence_one_winding`; Part 05, `WavetimeP2.birefringence_anisotropic_multipole_tracking`) without punching a boundary defect into space, the global 3-manifold $M$ must have nontrivial first homology ($b_1(M) \ge 1$).
- **Exact close-packed AB hexagonal contact shell:** Part 03 (`WavetimeP2.hexStarContact_second_moment`) adopted the 12-neighbour unit-vector shell in $\mathbb{Q}(\sqrt{2},\sqrt{3})$ from Nelson, 2026a (§3.1, Proposition 3).

This raises a decisive geometric question: *among compact, boundary-free 3-manifolds, which global shape simultaneously satisfies exact flatness ($R^{(3)} = 0$, consistent with Planck $|\Omega_k| < 0.004$), compatibility with the close-packed AB hexagonal mesh, intrinsic global chirality (parity violation built into space itself), and exactly one free global winding cycle ($b_1 = 1$)?*

Within Bieberbach's complete classification of compact orientable flat 3-manifolds ($E_1$–$E_6$; Bieberbach, 1911; Wolf, 2011; Thurston, 1997), the answer is remarkably sharp: the core filter isolates the twisted hexagonal 3-tori **$E_4$** ($120^\circ$ third-turn screw twist) and **$E_5$** ($60^\circ$ sixth-turn screw twist), and requiring zero stuck topological torsion ($H_1(M;\mathbb{Z}) \cong \mathbb{Z}$) uniquely selects **$E_5$**—not merely by table lookup, but *algebraically* via $\det(R_{E_5} - I) = 1$, explicit invertibility of $R_{E_5} - I \in \mathrm{GL}_2(\mathbb{Z})$, and the Eisenstein cyclotomic unit norm $\lvert\zeta_6 - 1\rvert^2 = 1$

The formal counterpart to this section is the Lean 4 module `WavetimeP2/Part07.lean` (**2 inductive types, 23 public definitions, 25 public theorems, and 8 private helper lemmas — 58 declarations in total**, with 25 explicit `#print axioms` checks, zero `sorry`, and strictly standard axioms). Five connected pillars are established:

1. **Closed-weave global neutrality (§7.2).** On any finite boundary-free weave, both the total symmetric graph Laplacian and the total divergence of any antisymmetric flow vanish identically (`WavetimeP2.closedWeaveLaplacian_sum_zero`, `WavetimeP2.closedWinding_sum_zero`), enforcing global $+N/-N$ winding/pair neutrality.
2. **Relative-position charge neutrality by discrete telescoping (§7.3).** Compactly supported two-filtration intersection tables $d_{ij} = \dim(P^i \cap Q^j)$ satisfy exact two-stage telescoping (`WavetimeP2.pos_charge_neutral_general`, `WavetimeP2.pos_charge_neutral_closed`) and multi-leg chain neutrality (`WavetimeP2.pos_charge_chain_telescope`, `WavetimeP2.pos_charge_chain_neutral_closed`)—the bare-form discrete-filtration twin of `closedWinding_sum_zero`.
3. **Closed flat matter must expand (§7.4).** Substituting $R^{(3)} = 0$ into the ADM Hamiltonian constraint proves that no closed flat 3-weave containing positive matter density ($\rho > 0$) can remain static ($K \equiv 0$) (`WavetimeP2.closedFlatMatterMustExpand`).
4. **Integer monodromy and cyclotomic norms for $E_1$–$E_5$ (§§7.5–7.6).** Explicit $\mathrm{SL}_2(\mathbb{Z})$ twist matrices prove the exact cyclic orders $(1, 2, 4, 3, 6)$ and transverse torsion determinants $(0, 4, 2, 3, 1)$, with explicit surjectivity of $R_{E_5} - I$ over $\mathbb{Z}$ ($H_1(E_5;\mathbb{Z}) \cong \mathbb{Z}$) versus non-surjectivity of $R_{E_4} - I$ ($H_1(E_4;\mathbb{Z}) \cong \mathbb{Z} \oplus \mathbb{Z}_3$), mirrored identically by the cyclotomic norms $\lvert\zeta_m - 1\rvert^2 \in \{0, 4, 3, 2, 1\}$, with `WavetimeP2.sl2_det_sub_one_eq_two_sub_trace` proving the general identity $(R-I).\det = 2-\operatorname{tr}R$ for every unimodular $R\in\mathrm{SL}_2(\mathbb{Z})$.
5. **Compact weavespace decision filter and cosmological fingerprints (§7.7).** Filtering six representative 3-manifolds ($T^3, E_4, E_5, S^1\times S^2, \Sigma_2\times S^1, \mathrm{Weeks}$) confirms that only $E_4, E_5$ pass all core criteria and only **$E_5$** survives the torsion-free condition (`WavetimeP2.weaveShape_survivors`, `WavetimeP2.weaveShape_unique_torsionFree`, `WavetimeP2.weaveShape_report`), together with the algebraic monodromy classification (`WavetimeP2.flatTorus_singleCycle_iff`, `WavetimeP2.flatTorus_chiral_iff`, `WavetimeP2.flatTorus_unique_torsionFree_monodromy`, `WavetimeP2.weaveShape_flat_table_matches_monodromy`) and its hexagonal/chirality refinement (`WavetimeP2.flatTorus_det_one`, `WavetimeP2.flatTorus_hexCompatible_iff`, `WavetimeP2.flatTorus_chiral_hex_iff`, `WavetimeP2.flatTorus_unique_E5_algebraic`).

### 7.1.1 Notation and Topological Conventions

Throughout §§7.2–7.4, $V$ denotes a finite set of weave vertices (`Fintype V`). For an orientable flat 3-torus $M_R$ constructed as the mapping torus of a transverse torus $T^2 = \mathbb{R}^2/\mathbb{Z}^2$ glued along the vertical screw direction via a monodromy matrix $R \in \mathrm{SL}_2(\mathbb{Z})$ (so $(x_\perp, z + L_z) \sim (R x_\perp, z)$), standard algebraic topology gives the abelianization (Hatcher, 2002; Wolf, 2011)
$$
H_1(M_R; \mathbb{Z}) \cong \mathbb{Z} \oplus \mathbb{Z}^2 / (R - I_2)\mathbb{Z}^2.
$$
Thus the first Betti number is $b_1(M_R) = 1$ whenever $\det(R - I_2) \neq 0$, with finite transverse torsion subgroup of exact order $\lvert\det(R - I_2)\rvert$; when $\det(R - I_2) = 0$ ($R = I_2$, untwisted $T^3$), $H_1(T^3;\mathbb{Z}) \cong \mathbb{Z}^3$ ($b_1 = 3$). *(Note: Bieberbach's sixth orientable compact flat 3-manifold, the Hantzsche–Wendt manifold $E_6$, is not a $T^2$ mapping torus; it has $H_1(E_6;\mathbb{Z}) \cong \mathbb{Z}_4 \oplus \mathbb{Z}_4$ with $b_1 = 0$, so it is automatically excluded by the single-cycle condition $b_1 = 1$.)*

---

## 7.2 Closed-Weave Global Identities

On a non-compact weave extending to spatial infinity, net flux or topological winding can escape through the boundary. On a *closed*, finite, boundary-free weave, exact pairwise cancellation forbids any net global imbalance.

**Declaration `weaveLaplacian`.**
For a finite vertex set $V$, an edge-weight kernel $w:V\times V\to\mathbb R$, and a field $\psi:V\to\mathbb R$,
$$
(\Delta_w\psi)(p):=\sum_{q\in V} w(p,q)\bigl(\psi(q)-\psi(p)\bigr).
$$

**Theorem `closedWeaveLaplacian_sum_zero`.**
If $w(p,q)=w(q,p)$ for all $p,q$, then
$$
\sum_{p\in V}(\Delta_w\psi)(p)=0.
$$
*Proof and comment.* Expanding the product splits the double sum into $\sum_{p,q} w(p,q)\psi(q) - \sum_{p,q} w(p,q)\psi(p)$. Exchanging dummy indices $p \leftrightarrow q$ in the second sum and using symmetry $w(q,p) = w(p,q)$ maps it identically onto the first, so the symmetric part cancels pairwise:
$$
\sum_{p,q}w(p,q)(\psi(q)-\psi(p))=0.
$$
This is the discrete Gauss divergence theorem on a closed manifold ($\int_M \Delta\psi\,dV = 0$): no closed weave can sustain a strictly positive source everywhere for a static harmonic potential. $\square$

**Declaration `edgeDivergence`.**
For a directed flow $J:V\times V\to\mathbb R$,
$$
(\operatorname{div}J)(p):=\sum_{q\in V}J(p,q).
$$

**Theorem `closedWinding_sum_zero`.**
If $J$ is antisymmetric, $J(q,p)=-J(p,q)$, then
$$
\sum_{p\in V}(\operatorname{div}J)(p)=0.
$$
*Proof and comment.* Reindexing the double sum swaps each pair $J(p,q)$ with $J(q,p) = -J(p,q)$, yielding $S = -S$ and hence $S = 0$ identically over $\mathbb{R}$. Physically, interpreting $(\operatorname{div} J)(p)$ as the signed knot/winding charge leaving patch $p$ forces **global signed winding neutrality**: on any closed weave, total net charge vanishes identically, so signed knots are necessarily created in globally cancelling $+N/-N$ pairs. $\square$

---

## 7.3 Relative-Position Charge Neutrality

The same boundary-cancellation principle applies to discrete integer *filtrations*, which record how two nested hierarchies $P^\bullet$ and $Q^\bullet$ intersect on a finite grid $d_{ij} = \dim(P^i \cap Q^j)$ (compare the relative-position multiplicity of two jet filtrations). Its discrete mixed difference $m_{ij}$ counts the net multiplicity shifting from filtration level $i$ to level $j$, and weighting by $(j - i)$ yields the total signed relative-position charge.

**Declaration `posM`.**
For an integer two-filtration data function $d:\mathbb N\to\mathbb N\to\mathbb Z$,
$$
m_{ij}:=d_{ij}-d_{i+1,j}-d_{i,j+1}+d_{i+1,j+1}.
$$
This is the discrete mixed difference of $d_{ij}$. *(Writing $A_j^{(i)} := d_{ij} - d_{i+1,j}$, notice that $m_{ij} = A_j^{(i)} - A_{j+1}^{(i)}$ is a difference of differences in the two grid directions.)*

**Private lemma `weighted_diff_sum`.**
For $N,i\in\mathbb N$ and $A:\mathbb N\to\mathbb Z$,
$$
\sum_{j=0}^{N-1}(j-i)(A_j-A_{j+1})
=
\sum_{j=0}^{N-1}A_j
-(i+1)A_0
-\bigl(N-1-i\bigr)A_N.
$$
*Proof.* Direct induction on $N$: the base case $N = 0$ reads $0 = 0$, and the inductive step adds $(N - i)(A_N - A_{N+1})$, which combines with $-(N - 1 - i)A_N$ to produce $+A_N - (N - i)A_{N+1}$. $\square$

**Private lemma `weighted_diff_sum_of_zero_boundary`.**
If $A_N=0$, then
$$
\sum_{j=0}^{N-1}(j-i)(A_j-A_{j+1})
=
\sum_{j=0}^{N-1}A_j-(i+1)A_0.
$$

**Private lemma `succ_weighted_diff_sum`.**
For $a:\mathbb N\to\mathbb Z$,
$$
\sum_{i=0}^{N-1}(i+1)(a_i-a_{i+1})
=
\sum_{i=0}^{N-1}a_i-Na_N.
$$
*Proof.* Discrete Abel summation (summation by parts) by induction on $N$: at each step, $(N+1)(a_N - a_{N+1}) - N a_N = a_N - (N+1)a_{N+1}$. $\square$

**Theorem `pos_charge_neutral_general`.**
Assume $d_{ij}=0$ whenever $N\le i$ or $N\le j$. Then
$$
\sum_{i=0}^{N-1}\sum_{j=0}^{N-1}(j-i)m_{ij}
=
\sum_{j=0}^{N-1}d_{0j}
-
\sum_{i=0}^{N-1}d_{i0}.
$$
*Proof and comment.* Setting $A_j = d_{ij} - d_{i+1,j}$ (which satisfies $A_N = 0$ by compact support) and applying `weighted_diff_sum_of_zero_boundary` to the inner $j$-sum gives
$$
\sum_{j=0}^{N-1}(j-i)m_{ij}
= \sum_{j=0}^{N-1}(d_{ij} - d_{i+1,j}) - (i+1)(d_{i0} - d_{i+1,0}).
$$
Summing over $i \in \{0, \dots, N-1\}$:
- exchanging sums in the first term telescopes each column to $d_{0j} - d_{Nj} = d_{0j}$;
- applying `succ_weighted_diff_sum` to the second term with $a_i = d_{i0}$ (and $a_N = d_{N0} = 0$) gives $\sum_{i=0}^{N-1} d_{i0}$.

Subtracting yields $\sum_{j=0}^{N-1} d_{0j} - \sum_{i=0}^{N-1} d_{i0}$. Thus telescoping along both filtration directions reduces the double sum strictly to its two initial boundary weights. $\square$

**Theorem `pos_charge_neutral_closed`.**
Under the same support condition, if additionally
$$
\sum_{j=0}^{N-1}d_{0j}
=
\sum_{i=0}^{N-1}d_{i0},
$$
then
$$
\sum_{i=0}^{N-1}\sum_{j=0}^{N-1}(j-i)m_{ij}=0.
$$
*Comment.* This is the closed-filtration analogue of `closedWinding_sum_zero`: whenever the initial and terminal filtration weights match, the total relative-position charge vanishes identically over $\mathbb{Z}$.

**Declaration `posLegCharge`.**
$$
\operatorname{posLegCharge}(N,d)
:=
\sum_{i=0}^{N-1}\sum_{j=0}^{N-1}(j-i)m_{ij}.
$$

**Theorem `pos_charge_chain_telescope`.**
Let $d_k$ be a family of filtrations satisfying
$$
d_{k,i,j}=0\quad\text{whenever }N\le i\text{ or }N\le j,
$$
and suppose adjacent legs are linked by
$$
\sum_{j=0}^{N-1}d_{k,0,j}
=
\sum_{i=0}^{N-1}d_{k+1,i,0}
\qquad(k+1<M).
$$
Then
$$
\sum_{k=0}^{M-1}\operatorname{posLegCharge}(N,d_k)
=
\begin{cases}
0,&M=0,\\[4pt]
\displaystyle
\sum_{j=0}^{N-1}d_{M-1,0,j}
-\sum_{i=0}^{N-1}d_{0,i,0},&M>0.
\end{cases}
$$
*Proof.* Induction on $M$ applying `pos_charge_neutral_general` to leg $M$ and cancelling the interior boundary $\sum_j d_{M-1,0,j} = \sum_i d_{M,i,0}$ via the linkage hypothesis. $\square$

**Theorem `pos_charge_chain_neutral_closed`.**
If in addition the left weight vanishes,
$$
\sum_{i=0}^{N-1}d_{0,i,0}=0,
$$
and either $M=0$ or the right weight vanishes,
$$
\sum_{j=0}^{N-1}d_{M-1,0,j}=0,
$$
then
$$
\sum_{k=0}^{M-1}\operatorname{posLegCharge}(N,d_k)=0.
$$
*Comment.* Along any finite chain of linked comparison legs whose outer endpoints vanish, the sum of all relative-position charges cancels to zero identically—the multi-leg closed-filtration counterpart of global winding neutrality.

---

## 7.4 Closed Flat Matter Must Expand

Combining flatness ($R^{(3)} = 0$, satisfied by all Bieberbach flat 3-tori $E_1$–$E_5$) with Part 02's ADM kinetic multipole split (`WavetimeP2.adm_kinetic_multipole_split`) and tick-variation Hamiltonian constraint (`WavetimeP2.adm_hamiltonian_from_tick_variation`),
$$
R^{(3)} + K^2 - K_{ij}K^{ij} = R^{(3)} + \frac{2}{3}K^2 - \tilde{K}_{ij}\tilde{K}^{ij} = 16\pi G\rho + 2\Lambda,
$$
immediately gives the flat-weave local constraint $\frac{2}{3}K^2 = \tilde{K}_{ij}\tilde{K}^{ij} + 16\pi G\rho + 2\Lambda$. (Note that unlike a positively curved 3-sphere $S^3$, where $R^{(3)} > 0$ can temporarily balance matter as in Einstein's static universe, a flat 3-torus has zero spatial curvature term to absorb $\rho > 0$)

**Theorem `closedFlatMatterMustExpand`.**
Let $V$ be finite and suppose functions $K,K_t^2,\rho,\Lambda,G:V\to\mathbb R$ satisfy the local Hamiltonian constraint
$$
\frac23 K(p)^2
=
K_t^2(p)+16\pi G(p)\rho(p)+2\Lambda(p)
\qquad\forall p\in V,
$$
with
$$
K_t^2(p)\ge0,\qquad \Lambda(p)\ge0,\qquad G(p)>0
$$
for all $p$, and with some $p$ having $\rho(p)>0$. Then there exists $p\in V$ such that
$$
K(p)\neq0.
$$
*Proof and comment.* Suppose for contradiction that $K(p) = 0$ for every $p \in V$. Evaluating the Hamiltonian constraint at a matter vertex $p_0$ with $\rho(p_0) > 0$ yields $0 = K_t^2(p_0) + 16\pi G(p_0)\rho(p_0) + 2\Lambda(p_0) > 0$ (since $K_t^2, \Lambda \ge 0$ and $16\pi G(p_0)\rho(p_0) > 0$), a contradiction. Hence a closed flat 3-weave containing positive matter density can *never* remain static: at least one patch must carry nonzero expansion or contraction scalar $K(p) \neq 0$ (driving dynamical expansion, and feeding the cell-mitosis and Buchert backreaction regime of Part 04). $\square$

---

## 7.5 Integer Monodromy of the Flat 3-Torus Twists

Among Bieberbach's six orientable compact flat 3-manifolds, the first five ($E_1$–$E_5$) are $T^2$-bundles (mapping tori) over $S^1$ specified by a finite-order integer monodromy matrix $R \in \mathrm{SL}_2(\mathbb{Z})$ acting on the transverse lattice $\mathbb{Z}^2$:
- **$E_1$ ($T^3$, $0^\circ$):** untwisted cubic/hexagonal periodic box,
- **$E_2$ ($180^\circ$):** half-turn screw twist,
- **$E_3$ ($90^\circ$):** quarter-turn screw twist (square lattice only),
- **$E_4$ ($120^\circ$):** third-turn screw twist (hexagonal lattice only),
- **$E_5$ ($60^\circ$):** sixth-turn screw twist (hexagonal lattice only).

By crystallographic restriction, a finite-order matrix in $\mathrm{SL}_2(\mathbb{Z})$ can only have order $1, 2, 3, 4,$ or $6$—corresponding precisely to $E_1$–$E_5$

**Definitions `R_E1`, `R_E2`, `R_E3`, `R_E4`, `R_E5`.**
$$
R_{E_1}:=I_2=
\begin{pmatrix}1&0\\0&1\end{pmatrix},
\qquad
R_{E_2}:=-I_2=
\begin{pmatrix}-1&0\\0&-1\end{pmatrix},
$$
$$
R_{E_3}:=
\begin{pmatrix}0&-1\\1&0\end{pmatrix},
\qquad
R_{E_4}:=
\begin{pmatrix}0&-1\\1&-1\end{pmatrix},
\qquad
R_{E_5}:=
\begin{pmatrix}0&-1\\1&1\end{pmatrix}.
$$
*(Note that $\operatorname{tr}(R_{E_k}) = (2, -2, 0, -1, 1)$ and $\det(R_{E_k}) = 1$ for all five matrices, confirming $R_{E_k} \in \mathrm{SL}_2(\mathbb{Z})$ and matching the standard crystallographic rotation traces $2\cos(2\pi/m)$ for $m = 1, 2, 4, 3, 6$.)*

**Theorem `monodromy_orders`.**
$$
R_{E_1}=1,\qquad
R_{E_2}^2=1,\qquad
R_{E_3}^4=1,\qquad
R_{E_4}^3=1,\qquad
R_{E_5}^6=1.
$$
*Comment.* Walking straight along the screw axis once identifies the transverse plane rotated by $2\pi/m$; one must traverse $m$ fundamental periods ($m = 6$ for $E_5$, $m = 3$ for $E_4$) to return with zero rotation.

**Theorem `monodromy_determinants`.**
$$
\det(R_{E_1}-I)=0,\quad
\det(R_{E_2}-I)=4,\quad
\det(R_{E_3}-I)=2,\quad
\det(R_{E_4}-I)=3,\quad
\det(R_{E_5}-I)=1.
$$
*Homological meaning.* Because $H_1(M_R; \mathbb{Z}) \cong \mathbb{Z} \oplus \mathbb{Z}^2/(R - I_2)\mathbb{Z}^2$, the absolute value $\lvert\det(R - I_2)\rvert$ equals the exact order of the transverse torsion subgroup whenever it is nonzero:
- $E_1$ ($T^3$): $H_1(E_1;\mathbb{Z}) \cong \mathbb{Z}^3$ ($b_1 = 3$),
- $E_2$ ($180^\circ$): $H_1(E_2;\mathbb{Z}) \cong \mathbb{Z} \oplus \mathbb{Z}_2 \oplus \mathbb{Z}_2$ (torsion order $4$),
- $E_3$ ($90^\circ$): $H_1(E_3;\mathbb{Z}) \cong \mathbb{Z} \oplus \mathbb{Z}_2$ (torsion order $2$),
- $E_4$ ($120^\circ$): $H_1(E_4;\mathbb{Z}) \cong \mathbb{Z} \oplus \mathbb{Z}_3$ (torsion order $3$),
- **$E_5$ ($60^\circ$): $H_1(E_5;\mathbb{Z}) \cong \mathbb{Z}$ (torsion order $1$ — pure single cycle).**

For every unimodular $R\in\mathrm{SL}_2(\mathbb{Z})$, `sl2_det_sub_one_eq_two_sub_trace` proves the exact translation between the torsion determinant and the crystallographic trace, $(R-I).\det = 2-\operatorname{tr}R$ (using $\det R=1$); hence the five admissible traces $(2,-2,0,-1,1)$ force the five transverse torsion orders $(0,4,2,3,1)$. The next two theorems prove the decisive torsion-free vs. $\mathbb{Z}_3$-torsion split *explicitly over $\mathbb{Z}$* (not merely via a determinant check).

**Theorem `R_E5_sub_one_surjective`.**
The map
$$
\mathbb Z^2\longrightarrow\mathbb Z^2,\qquad
v\longmapsto (R_{E_5}-I)v,
$$
is surjective.
*Proof and comment.* Explicitly,
$$
R_{E_5} - I_2 = \begin{pmatrix}-1 & -1\\ 1 & 0\end{pmatrix},
\qquad
(R_{E_5} - I_2)^{-1} = \begin{pmatrix}0 & 1\\ -1 & -1\end{pmatrix} \in \mathrm{GL}_2(\mathbb{Z}).
$$
Given any $w = (w_0, w_1) \in \mathbb{Z}^2$, setting $v = (w_1, -w_0 - w_1) \in \mathbb{Z}^2$ yields $(R_{E_5} - I_2)v = (-w_1 - (-w_0 - w_1),\, w_1) = (w_0, w_1)$. Hence $R_{E_5} - I_2 \in \mathrm{GL}_2(\mathbb{Z})$, the transverse quotient $\mathbb{Z}^2/(R_{E_5}-I)\mathbb{Z}^2$ vanishes identically, and $H_1(E_5;\mathbb{Z})\cong\mathbb{Z}$: every sideways loop in the hexagonal plane cancels out when slid across the $60^\circ$-twisted cap. $\square$

**Theorem `R_E4_sub_one_not_surjective`.**
The map
$$
\mathbb Z^2\longrightarrow\mathbb Z^2,\qquad
v\longmapsto (R_{E_4}-I)v,
$$
is not surjective.
*Proof and comment.* Explicitly, $R_{E_4} - I_2 = \begin{pmatrix}-1 & -1\\ 1 & -2\end{pmatrix}$. If $(R_{E_4} - I_2)v = (1, 0)$ for some $v = (v_0, v_1) \in \mathbb{Z}^2$, then $-v_0 - v_1 = 1$ and $v_0 - 2v_1 = 0$; adding the two equations yields $-3v_1 = 1$, which has no integer solution. Here $\det(R_{E_4}-I)=3$, so the transverse quotient is $\mathbb{Z}_3$ and $H_1(E_4;\mathbb{Z})\cong\mathbb{Z}\oplus\mathbb{Z}_3$: a single transverse loop is topologically stuck, though three copies cancel. $\square$

*Crystallographic alignment with the close-packed AB hexagonal mesh.* Remarkable convergence links `Part07.lean` directly to Nelson, 2026a (§3.1) and Part 08: $R_{E_5}$ preserves the Eisenstein hexagonal norm $q^2 + qr + r^2$ (`WavetimeP2.R_E5_preserves_hexNorm`), its orbit generates the exact 6-point basal seed $\mathcal{V}$ (`WavetimeP2.R_E5_orbit_eq_basalSeed`), **$E_5$ is the exact $6_3$ screw closure** of the ABAB hexagonal lattice in space group $P6_3/mmc$ mapping $A \leftrightarrow B$ (`WavetimeP2.abMesh_63_screw_closure`), while **$E_4$ is the $120^\circ$ even-layer ($A \to A$) closure** preserving the $A$-layer triangle (`WavetimeP2.abMesh_e4_preserves_A_layer`). Neither $E_4$ nor $E_5$ can be realized on a cubic lattice

---

## 7.6 Cyclotomic Norms of the Twist Roots

The torsion determinants $(0, 4, 2, 3, 1)$ of §7.5 admit an exact number-theoretic mirror in the cyclotomic fields $\mathbb{Q}(\zeta_m)$. Because the characteristic polynomial of $R_{E_k}$ splits over $\mathbb{C}$ into the conjugate pair of primitive $m$-th roots of unity $(\zeta_m, \bar{\zeta}_m)$ ($m \in \{1, 2, 4, 3, 6\}$), evaluating at $1$ immediately yields
$$
\det(R_{E_k} - I_2)
= (1 - \zeta_m)(1 - \bar{\zeta}_m)
= \lvert\zeta_m - 1\rvert^2
= N_{\mathbb{Q}(\zeta_m)/\mathbb{Q}}(\zeta_m - 1).
$$

**Private lemmas `sqrt3_sq'`, `sqrt3_cube'`, `sqrt3_pow4'`, `sqrt3_pow5'`, `sqrt3_pow6'`.**
$$
(\sqrt3)^2=3,\qquad
(\sqrt3)^3=3\sqrt3,\qquad
(\sqrt3)^4=9,
$$
$$
(\sqrt3)^5=9\sqrt3,\qquad
(\sqrt3)^6=27.
$$

**Definitions `cycZeta1`, `cycZeta2`, `cycZeta3`, `cycZeta4`, `cycZeta6`.**
$$
\zeta_1:=1,\qquad
\zeta_2:=-1,\qquad
\zeta_3:=-\frac12+\frac{\sqrt3}{2}i,
$$
$$
\zeta_4:=i,\qquad
\zeta_6:=\frac12+\frac{\sqrt3}{2}i.
$$

**Theorem `cyclotomic_twist_norms`.**
$$
|\zeta_1-1|^2=0,\quad
|\zeta_2-1|^2=4,\quad
|\zeta_3-1|^2=3,\quad
|\zeta_4-1|^2=2,\quad
|\zeta_6-1|^2=1.
$$
*Comment.* These are the exact integer norms of the cyclotomic differences matching `monodromy_determinants` one-for-one: $1$ for the $60^\circ$ twist $\zeta_6$ (since $\zeta_6 - 1 = -\frac{1}{2} + \frac{\sqrt{3}}{2}i = \zeta_3$ is a **unit** in the ring of Eisenstein integers $\mathbb{Z}[\zeta_6]$), $3$ for the ramified prime of $\mathbb{Q}(\sqrt{-3})$ above $3$ at $120^\circ$ ($E_4$), $2$ for the ramified prime $i - 1$ above $2$ in the Gaussian integers $\mathbb{Z}[i]$ ($E_3$), and $4$ at $180^\circ$ ($E_2$). Thus the unique torsion-freeness of $E_5$ is ultimately the fact that $\zeta_6 - 1$ is a cyclotomic unit

**Theorem `cyclotomic_orders`.**
$$
\zeta_1^1=1,\quad
\zeta_2^2=1,\quad
\zeta_3^3=1,\quad
\zeta_4^4=1,\quad
\zeta_6^6=1.
$$

Figure 13 collects the cyclotomic twist roots and the flat-torus monodromy determinants that distinguish the candidate weavespaces.

---

![](figures/fig13_monodromy_cyclotomic.pdf)

*Figure 13: Cyclotomic twist roots and flat 3-torus $\mathrm{SL}_2(\mathbb{Z})$ monodromy torsion (`WavetimeP2.cyclotomic_twist_norms`, `monodromy_determinants`, `R_E5_sub_one_surjective`). (a) Crystallographic roots $\zeta_1,\zeta_2,\zeta_3,\zeta_4,\zeta_6$ on the unit circle with chords $\zeta_k-1$ illustrating the unique unit norm $N(\zeta_6-1)=1$. (b) Transverse torsion order $\det(R_{E_k}-I)=0,4,2,3,1$ across $E_1$–$E_5$, isolating $E_5$ as the unique torsion-free twisted flat 3-torus.*

## 7.7 Candidate Compact 3D Weavespace Decision Table and Cosmological Fingerprints

We now encode the six representative compact 3-manifold candidates drawn from Thurston's three primary constant-curvature / product geometries—flat ($T^3, E_4, E_5$), spherical-product ($S^1 \times S^2$), and hyperbolic / negatively curved ($\Sigma_2 \times S^1$ thickened double torus, and the closed hyperbolic Weeks manifold)—and evaluate the global Wavetime filter.

**Inductive type `WeaveShape`.**
$$
\mathrm{WeaveShape}\in\{
T^3,\ E_4,\ E_5,\ S^1\times S^2,\ \Sigma_2\times S^1,\ \mathrm{Weeks}
\}.
$$

**Definitions `shapeFlat`, `shapeHexCompatible`, `shapeChiral`.**
$$
\begin{array}{c|cccccc}
s & T^3 & E_4 & E_5 & S^1\times S^2 & \Sigma_2\times S^1 & \mathrm{Weeks}\\ \hline
\operatorname{shapeFlat}(s)&1&1&1&0&0&0\\
\operatorname{shapeHexCompatible}(s)&1&1&1&0&0&0\\
\operatorname{shapeChiral}(s)&0&1&1&0&0&0
\end{array}
$$

**Definition `shapeB1`.**
$$
\operatorname{shapeB1}(T^3)=3,\quad
\operatorname{shapeB1}(E_4)=1,\quad
\operatorname{shapeB1}(E_5)=1,
$$
$$
\operatorname{shapeB1}(S^1\times S^2)=1,\quad
\operatorname{shapeB1}(\Sigma_2\times S^1)=5,\quad
\operatorname{shapeB1}(\mathrm{Weeks})=0.
$$

**Definition `shapeTorsionOrder`.**
$$
\operatorname{shapeTorsionOrder}(E_4)=3,\qquad
\operatorname{shapeTorsionOrder}(\mathrm{Weeks})=25,
$$
and this value is $1$ for $T^3,E_5,S^1\times S^2,\Sigma_2\times S^1$. *(In particular, the Weeks manifold [Weeks, 1985] has first homology $H_1(\mathrm{Weeks}; \mathbb{Z}) \cong \mathbb{Z}_5 \oplus \mathbb{Z}_5$, so its torsion subgroup has exact order $5 \times 5 = 25$ and $b_1 = 0$.)*

**Definitions `passesWeaveFilter`, `passesTorsionFreeFilter`.**
$$
\operatorname{passesWeaveFilter}(s)
:=
\operatorname{shapeFlat}(s)
\wedge\operatorname{shapeHexCompatible}(s)
\wedge\operatorname{shapeChiral}(s)
\wedge\bigl(\operatorname{shapeB1}(s)=1\bigr),
$$
$$
\operatorname{passesTorsionFreeFilter}(s)
:=
\operatorname{passesWeaveFilter}(s)
\wedge\bigl(\operatorname{shapeTorsionOrder}(s)=1\bigr).
$$

**Theorem `weaveShape_survivors`.**
For every $s\in\mathrm{WeaveShape}$,
$$
\operatorname{passesWeaveFilter}(s)=\mathrm{true}
\iff
s=E_4\ \text{or}\ s=E_5.
$$

**Theorem `weaveShape_unique_torsionFree`.**
For every $s\in\mathrm{WeaveShape}$,
$$
\operatorname{passesTorsionFreeFilter}(s)=\mathrm{true}
\iff
s=E_5.
$$

**Theorem `weaveShape_report`.**
$$
\begin{aligned}
&\operatorname{passesWeaveFilter}(E_4)=\mathrm{true},\\
&\operatorname{passesWeaveFilter}(E_5)=\mathrm{true},\\
&\operatorname{passesWeaveFilter}(T^3)=\mathrm{false},\\
&\operatorname{passesWeaveFilter}(S^1\times S^2)=\mathrm{false},\\
&\operatorname{passesWeaveFilter}(\Sigma_2\times S^1)=\mathrm{false},\\
&\operatorname{passesWeaveFilter}(\mathrm{Weeks})=\mathrm{false},\\
&\operatorname{passesTorsionFreeFilter}(E_5)=\mathrm{true},\\
&\operatorname{passesTorsionFreeFilter}(E_4)=\mathrm{false}.
\end{aligned}
$$
*Comment.* Only the twisted hexagonal tori $E_4$ and $E_5$ survive all core tests; imposing the pure single-cycle condition $H_1\cong\mathbb Z$ leaves only $E_5$.

The flat-torus rows of this filter are now proved directly from the monodromy algebra, not asserted as an independent lookup table. `FlatTorusClass` enumerates $E_1,\dots,E_5$ and `flatTorusMatrix` assigns each class its explicit matrix $R_{E_1},\dots,R_{E_5}$; `weaveShapeMonodromy` attaches the corresponding matrix to the three flat candidates in `WeaveShape`. The algebraic predicates are exactly the homology criteria
$$
R \mapsto \bigl(R^2 \neq I\bigr),\qquad
R \mapsto \bigl(\det(R-I)\neq 0\bigr),\qquad
R \mapsto \bigl(\det(R-I)=1\bigr).
$$
Three finite-case theorems prove `flatTorus_singleCycle_iff` ($\det(R-I)\neq 0 \iff c\neq E_1$), `flatTorus_chiral_iff` ($R^2\neq I \iff c\in\{E_3,E_4,E_5\}$), and `flatTorus_unique_torsionFree_monodromy` ($\det(R-I)=1 \iff c=E_5$). The bridge theorem `weaveShape_flat_table_matches_monodromy` then proves, for every flat shape $s$ with `weaveShapeMonodromy s = some R`, that the tabulated `shapeChiral`, `shapeB1`, and `shapeTorsionOrder` values agree with these matrix predicates.

A second algebraic refinement isolates the hexagonal and $E_5$ criteria directly from monodromy: `flatTorus_det_one` proves every cyclic monodromy class is unimodular; `flatTorus_hexCompatible_iff` proves sixfold hexagonal closure ($R^6=I$) exactly for $c\neq E_3$ (excluding the square-lattice quarter turn); `flatTorus_chiral_hex_iff` proves that sixfold closure plus chirality ($R^2\neq I$) isolates $c\in\{E_4,E_5\}$; and `flatTorus_unique_E5_algebraic` proves that adding torsion-freeness $(R-I).\det=1$ isolates $c=E_5$ uniquely. These are finite-case algebraic theorems over the explicit integer matrices, not independent table lookups.

Table 13 summarizes the geometry, homology, filter verdicts, and physical/CMB signatures across all six encoded candidates (plus Bieberbach's sixth orientable flat 3-manifold $E_6$ for completeness).

| Candidate $M$ | Curvature ($R^{(3)}$) | $H_1(M; \mathbb{Z})$ ($b_1$, $\lvert\mathrm{Tor}\rvert$) | Chiral? | Core Filter | Torsion-Free Filter | Key Physical / CMB Context |
| :--- | :--- | :--- | :---: | :---: | :---: | :--- |
| $T^3$ ($E_1$) | Flat ($0$) | $\mathbb{Z}^3$ ($3$, $1$) | No | Fail | Fail | Periodic box; needs extra parity-breaking field |
| $E_4$ ($120^\circ$ hex) | Flat ($0$) | $\mathbb{Z}\oplus\mathbb{Z}_3$ ($1$, $3$) | Yes | **Pass** | Fail | $A \to A$ hex closure; $\Delta m \equiv 0 \pmod 3$ |
| **$E_5$ ($60^\circ$ hex)** | **Flat ($0$)** | **$\mathbb{Z}$ ($1$, $1$)** | **Yes** | **Pass** | **Pass (unique)** | **$6_3$ AB closure; $\Delta m \equiv 0 \pmod 6$; pure axis** |
| $S^1 \times S^2$ | Anisotropic ($>0$ on $S^2$) | $\mathbb{Z}$ ($1$, $1$) | No | Fail | Fail | Kantowski–Sachs; not flat |
| $\Sigma_2 \times S^1$ | Anisotropic ($<0$ on $\Sigma_2$) | $\mathbb{Z}^5$ ($5$, $1$) | No | Fail | Fail | Thickened double torus; non-abelian $\pi_1$ |
| Weeks ($\mathbb{H}^3/\Gamma$) | Hyperbolic ($-6/a^2$) | $\mathbb{Z}_5^2$ ($0$, $25$) | No | Fail | Fail | Mostow-rigid; $b_1=0$ kills free global cycle |
| *$E_6$ (Hantzsche–Wendt)* | *Flat ($0$)* | *$\mathbb{Z}_4^2$ ($0$, $16$)* | *—* | *(Out: $b_1=0$)* | *(Out)* | *Remaining Bieberbach orientable flat 3-manifold* |

*Table 13: Complete comparison of the six candidates formalized in `WavetimeP2.WeaveShape` (plus Bieberbach's sixth orientable flat 3-manifold $E_6$ for classification completeness).*

### 7.7.1 Observational and Physical Implications of $E_5$

Living inside a compact $E_5$ ($60^\circ$ sixth-turn) twisted hexagonal 3-torus yields six concrete physical consequences directly tied to the rest of Paper 2:
1. **Locally flat and centerless, yet one global screw axis:** Every local patch is isometric to flat $\mathbb{R}^3$ with no edge or center, yet globally $b_1 = 1$ selects one preferred screw axis—qualitatively matching long-standing low-$\ell$ CMB quadrupole/octupole alignment and parity-asymmetry hints.
2. **Intrinsic global chirality for cosmic birefringence:** A $+60^\circ$ twist differs from $-60^\circ$, embedding handed parity breaking directly into space itself and giving a single non-exact $H^1(E_5;\mathbb{Z})\cong\mathbb{Z}$ winding carrier for $\beta = \alpha/2 \approx 0.209^\circ$ (`Wavetime.birefringence_one_winding`; `WavetimeP2.birefringence_anisotropic_multipole_tracking`).
3. **Six-fold harmonic mode selection:** Twisted boundary conditions $\psi(R_{E_5}\mathbf{x}_\perp, z + L_z) = \psi(\mathbf{x}_\perp, z)$ enforce off-diagonal CMB harmonic selection rules $\Delta m \equiv 0 \pmod 6$ (Part 08, `WavetimeP2.E5_mode_selection_mod6`), directly distinguishable from $E_4$'s $\Delta m \equiv 0 \pmod 3$ (`WavetimeP2.E4_mode_selection_mod3`) even when $L_z \gtrsim D_{\mathrm{LSS}}$ (no matching circles; COMPACT Collaboration, 2024).
4. **No stuck transverse torsion:** By `R_E5_sub_one_surjective` and `cyclotomic_twist_norms` ($\lvert\zeta_6 - 1\rvert^2 = 1$), every transverse loop in the hexagonal plane cancels across the twisted cap.
5. **Forced global neutrality and expansion:** Closedness forces $\sum (\operatorname{div} J) = 0$ (`closedWinding_sum_zero`), and flatness plus matter forces $K \neq 0$ somewhere (`closedFlatMatterMustExpand`).
6. **Where genus $\ge 2$ surfaces still appear locally:** Even inside a globally flat $E_5$ universe, the constant-density boundary surfaces separating underdense cosmic voids ($R^{(3)} < 0$) from overdense filaments ($R^{(3)} > 0$) in Part 04's inhomogeneous Buchert web are naturally high-genus surfaces ($\Sigma_2, \Sigma_3, \dots$).

Figure 14 summarizes the compact three-manifold filter and the filtration-neutrality checks that leave $E_5$ as the unique torsion-free survivor.

---

![](figures/fig14_weavespace_filter.pdf)

*Figure 14: Compact 3D weavespace selection and filtration charge neutrality (`WavetimeP2.weaveShape_survivors`, `weaveShape_unique_torsionFree`, `pos_charge_neutral_closed`). (a) Exact candidate filter table over all six `WeaveShape` manifolds; only $E_5$ satisfies flatness, hexagonal compatibility, chirality, $b_1=1$, and zero torsion simultaneously. (b) Illustrative $5\times 5$ compactly supported filtration showing exact telescoping cancellation $\sum_{i,j}(j-i)m_{ij}=0$.*

## 7.8 Formalization Crosswalk, Epistemic Boundaries, and Axiom Audit

### 7.8.1 Declaration Crosswalk and Epistemic Ledger

Table 14 maps all **58 declarations** (**2 inductive types, 23 public definitions, 25 public theorems, and 8 private helper lemmas**) of `WavetimeP2/Part07.lean` to their formal hypotheses and epistemic status, maintaining the four-category discipline of Paper 1 (Nelson, 2026c, Table 4).

| Group | Qualified Declarations (`WavetimeP2.*`) | Key Hypotheses | Epistemic Status |
| :--- | :--- | :--- | :--- |
| Closed-weave defs | `weaveLaplacian`, `edgeDivergence` | Finite `V` | Adopted definitions |
| Closed-weave neutralities | `closedWeaveLaplacian_sum_zero`, `closedWinding_sum_zero` | `w` symmetric; `J` antisymmetric | Derived theorems |
| Filtration defs | `posM`, `posLegCharge` | None | Adopted definitions |
| Private telescoping helpers | `weighted_diff_sum`, `weighted_diff_sum_of_zero_boundary`, `succ_weighted_diff_sum` | `A N = 0` (middle lemma) | Private helper lemmas |
| Position-charge theorems | `pos_charge_neutral_general`, `pos_charge_neutral_closed`, `pos_charge_chain_telescope`, `pos_charge_chain_neutral_closed` | Support $< N$; matching/linked weights | Derived theorems |
| Flat-matter expansion | `closedFlatMatterMustExpand` | Finite `V`, flat Hamiltonian, `Kt2, Λ ≥ 0`, `G > 0`, `∃ ρ > 0` | Derived theorem |
| Monodromy matrices | `R_E1`, `R_E2`, `R_E3`, `R_E4`, `R_E5` | None ($\mathrm{SL}_2(\mathbb{Z})$) | Adopted definitions |
| Monodromy theorems | `monodromy_orders`, `monodromy_determinants`, `sl2_det_sub_one_eq_two_sub_trace`, `R_E5_sub_one_surjective`, `R_E4_sub_one_not_surjective` | None | Derived theorems |
| Private $\sqrt{3}$ power lemmas | `sqrt3_sq'`, `sqrt3_cube'`, `sqrt3_pow4'`, `sqrt3_pow5'`, `sqrt3_pow6'` | None | Private helper lemmas |
| Cyclotomic roots & norms | `cycZeta1`, `cycZeta2`, `cycZeta3`, `cycZeta4`, `cycZeta6`, `cyclotomic_twist_norms`, `cyclotomic_orders` | None | Defs + derived theorems |
| Shape inductive & predicates | `WeaveShape`, `shapeFlat`, `shapeHexCompatible`, `shapeChiral`, `shapeB1`, `shapeTorsionOrder`, `passesWeaveFilter`, `passesTorsionFreeFilter` | None | Inductive + definitions |
| Shape filter theorems | `weaveShape_survivors`, `weaveShape_unique_torsionFree`, `weaveShape_report` | None | Derived theorems (`decide`) |
| Flat-torus monodromy table | `FlatTorusClass`, `flatTorusMatrix`, `weaveShapeMonodromy` | None | Inductive + definitions |
| Monodromy-filter theorems | `flatTorus_singleCycle_iff`, `flatTorus_chiral_iff`, `flatTorus_unique_torsionFree_monodromy`, `weaveShape_flat_table_matches_monodromy` | None | Derived theorems |
| Algebraic hexagonal/torsion refinement | `flatTorus_det_one`, `flatTorus_hexCompatible_iff`, `flatTorus_chiral_hex_iff`, `flatTorus_unique_E5_algebraic` | None | Derived theorems |

*Table 14: Complete crosswalk of all 58 declarations (2 inductive types, 23 public definitions, 25 public theorems, and 8 private helper lemmas) in `WavetimeP2/Part07.lean`.*

### 7.8.2 Explicit Epistemic Boundaries

1. **Decision-table scope versus Bieberbach/Thurston classification:** `weaveShape_survivors` and `weaveShape_unique_torsionFree` certify the Boolean filter over the six explicitly encoded candidates in `WeaveShape`. Exhausting all compact orientable flat 3-manifolds ($E_1$–$E_6$, with $E_6$ excluded by $b_1 = 0$) and citing the Weeks manifold homology $H_1(\mathrm{Weeks};\mathbb{Z})\cong\mathbb{Z}_5\oplus\mathbb{Z}_5$ rely on standard 3-manifold topology (Bieberbach, 1911; Weeks, 1985; Thurston, 1997; Wolf, 2011).
2. **Genuine algebraic homology proofs for $E_1$–$E_5$:** By contrast, `monodromy_orders`, `monodromy_determinants`, `R_E5_sub_one_surjective`, `R_E4_sub_one_not_surjective`, `cyclotomic_twist_norms`, and `cyclotomic_orders` are genuine algebraic theorems over $\mathbb{Z}$ and $\mathbb{C}$ (not table lookups). The mapping-torus isomorphism $H_1(M_R;\mathbb{Z})\cong\mathbb{Z}\oplus\mathbb{Z}^2/(R-I_2)\mathbb{Z}^2$ connecting those matrices to topological homology is cited from standard algebraic topology (Hatcher, 2002).
3. **Falsifiable topological candidate, not empirical detection:** `Part07.lean` establishes that $E_5$ is the unique torsion-free survivor under the adopted global-weave criteria; it does *not* claim that cosmic topology has been empirically detected. Constraining or detecting $E_5$ requires CMB circle/correlation searches (COMPACT Collaboration, 2024) targeting $\Delta m \equiv 0 \pmod 6$.
4. **Scope of `pos_charge_neutral_*`:** The relative-position telescoping theorems are proved purely as exact finite-support $\mathbb{Z}$-grid identities (providing a structural filtration twin to `closedWinding_sum_zero`) without invoking or asserting any external number-theoretic conjecture.

### 7.8.3 Axiom Audit

The Lean file `WavetimeP2/Part07.lean` closes with **25 explicit `#print axioms` checks** covering every public theorem:
`closedWeaveLaplacian_sum_zero`, `closedWinding_sum_zero`, `pos_charge_neutral_general`, `pos_charge_neutral_closed`, `pos_charge_chain_telescope`, `pos_charge_chain_neutral_closed`, `closedFlatMatterMustExpand`, `cyclotomic_twist_norms`, `cyclotomic_orders`, `monodromy_orders`, `monodromy_determinants`, `sl2_det_sub_one_eq_two_sub_trace`, `flatTorus_det_one`, `flatTorus_hexCompatible_iff`, `flatTorus_chiral_hex_iff`, `flatTorus_unique_E5_algebraic`, `flatTorus_singleCycle_iff`, `flatTorus_chiral_iff`, `flatTorus_unique_torsionFree_monodromy`, `R_E5_sub_one_surjective`, `R_E4_sub_one_not_surjective`, `weaveShape_survivors`, `weaveShape_unique_torsionFree`, `weaveShape_report`, and `weaveShape_flat_table_matches_monodromy`.

*(The 3 finite decision-table theorems—`weaveShape_survivors`, `weaveShape_unique_torsionFree`, and `weaveShape_report`—depend on zero axioms; the remaining 22 theorems, including the monodromy-filter and algebraic refinement results, depend transitively only on the three standard Lean 4 logical axioms `[propext, Classical.choice, Quot.sound]`. All 8 private helper lemmas are invoked inside those printed theorems and checked transitively.)* Zero `sorry`, `admit`, custom axioms, `native_decide`, `unsafe`, or `partial` appear anywhere in `Part07.lean`.

---

# 8. Hexagonal Screw Closure, Dipole Routing, Bowen–York Data, Bianchi-I Shear, and the Discrete Harmonic Bridge

## 8.1 Motivation, Cross-Module Closure Bridges, and Overview

With the continuum 3D gravity core (Parts 01–02), synthetic curvature and 10-mode AB hexagonal shell (Part 03), variational mitosis and Buchert shear (Part 04), horizon/observational closure (Part 05), pure-integer fermionic CAR (Part 06), and global $E_5$ weavespace topology (Part 07) all in place, `Part08.lean` serves as the **structural keystone** that closes the remaining analytic, crystallographic, and dynamical bridges across the entire paper and its three companion archives (Nelson, 2026a, 2026b, 2026c).

Table 15 maps each of the seven subsections of Part 08 directly to the earlier theorem or open gap it closes.

| Subsection | Core Formalized Result | Earlier Gap / Cross-Part Bridge Closed |
| :--- | :--- | :--- |
| §8.2 ($E_5$/$E_4$ AB closure) | `abMesh_63_screw_closure`, `R_E5_orbit_eq_basalSeed` | Links Part 07's $R_{E_5}$ directly to Nelson, 2026a §3.1 AB mesh ($P6_3/mmc$) |
| §8.3 (CMB mode selection) | `E5_mode_selection_mod6`, `E4_mode_selection_mod3` | Derives exact $\Delta m \equiv 0 \pmod 6$ vs. $\pmod 3$ selection rules |
| §8.4 (Dipole, routing, $M_{\mathrm{Pl}}^*$) | `signed_winding_dipole_limit`, `routing_budget_eq_tick`, `ep_mpl_star_flux_relation` | Links Part 07's $\pm N$ neutrality, Paper 1's $\tau(m)$, and Nelson, 2026b |
| §8.5 (Iterated mitosis) | `mitosis_iterated_halts`, `mitosis_iterated_speed_floor` | Upgrades Part 04's single-step `mitosisStep_below_crit` to arbitrary $m_0 > 0$ |
| §8.6 (Bowen–York $\ell = 1$) | `bowenYorkK_symmetric`, `_traceless`, `_divergence_free` | Supplies explicit spinning ADM initial data beyond Part 01's dipole no-go |
| §8.7 (Bianchi-I / Kasner) | `bianchiI_kasner_constraint`, `bianchiI_shear_evolution_from_euler_lagrange` | Supplies explicit $\ell = 2$ anisotropic shear dynamics beyond Part 02's FRW |
| §8.8 (Harmonic bridge) | `discrete_harmonic_bridge_tendsto` | Full punctured-neighborhood limit linking 6-point stencil to `schw_laplace_zero` |

*Table 15: Overview of the seven closure bridges formalized in `WavetimeP2/Part08.lean` across Parts 01–07 and companion papers Nelson, 2026a, 2026b, and 2026c.*

The formal counterpart to this section is the Lean 4 module `WavetimeP2/Part08.lean` (**29 public definitions [including the Prop-valued `normSq3_nonneg`], 48 public theorems/lemmas, and 2 private helper lemmas — 79 declarations in total**, with 22 explicit `#print axioms` checks, zero `sorry`, and strictly standard axioms).

### 8.1.1 Units and Notation Conventions

In the formalization of `Part08.lean` (namespace `WavetimeP2`), spatial coordinates are indexed by $0,1,2$ and $e_0,e_1,e_2$ denote the standard orthonormal basis of $\mathbb R^3$. Sections 8.2–8.3 adopt unit basal lattice spacing ($a_{\mathrm{lat}} = 1$, matching `hexStarContact` in Part 03 and Nelson, 2026a, §3.1). In §8.4, the reduced Planck mass $M_{\mathrm{Pl}}^*$ follows Nelson, 2026b, and $h \neq 0$ denotes a base spatial routing step. Sections 8.6–8.8 work in geometric units ($c = 1$), keeping the Schwarzschild mass parameter $M$, stencil spacing $h$, and spin vector $J$ explicit.

---

## 8.2 $E_5$ Screw Closure and AB-Mesh Crystallography

Part 07 proved algebraically that among orientable compact flat 3-manifolds, the twisted hexagonal 3-torus $E_5$ ($60^\circ$ twist, $R_{E_5}^6 = I$) is the unique torsion-free chiral single-cycle survivor (`WavetimeP2.weaveShape_unique_torsionFree`, `WavetimeP2.R_E5_sub_one_surjective`), with $E_4$ ($120^\circ$ twist, $R_{E_4}^3 = I$) as its $\mathbb{Z}_3$-torsion cousin (`WavetimeP2.R_E4_sub_one_not_surjective`). Here we prove directly from the exact Cartesian coordinates of the close-packed AB hexagonal (HCP) mesh (Nelson, 2026a, §3.1, Eq. (1)) that $E_5$ and $E_4$ are not merely *compatible* with the hexagonal lattice—they are its **exact crystallographic $6_3$ and $C_3$ screw closures** in space group $P6_3/mmc$

**Definition `hexNorm2`.**
For $v=(v_0,v_1)\in\mathbb Z^2$,
$$
N_{\mathrm{hex}}(v):=v_0^2+v_0v_1+v_1^2.
$$
*(This is the Eisenstein integer norm $\lvert v_0 + v_1\zeta_6\rvert^2$ on the hexagonal lattice $\mathbb{Z}[\zeta_6]$; note that $N_{\mathrm{hex}}(v) = 1$ selects precisely the six nearest basal neighbours.)*

**Theorem `R_E5_preserves_hexNorm`.**
$$
N_{\mathrm{hex}}(R_{E_5}v)=N_{\mathrm{hex}}(v).
$$
*Proof.* Since $R_{E_5} = \begin{pmatrix}0 & -1\\ 1 & 1\end{pmatrix}$ maps $(v_0, v_1) \mapsto (-v_1, v_0 + v_1)$, expanding directly yields
$$
(-v_1)^2 + (-v_1)(v_0 + v_1) + (v_0 + v_1)^2
= v_1^2 - v_0 v_1 - v_1^2 + v_0^2 + 2v_0 v_1 + v_1^2
= v_0^2 + v_0 v_1 + v_1^2.
$$
Thus $R_{E_5}$ is an exact lattice isometry of the hexagonal basal plane. $\square$

**Definition `basalSeedSix`.**
$$
\mathcal S_{\mathrm{basal}}
:=
\{(1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1)\}.
$$

**Theorem `R_E5_orbit_eq_basalSeed`.**
$$
\left\{(R_{E_5})^n(1,0):n\in\{0,1,2,3,4,5\}\right\}
=
\mathcal S_{\mathrm{basal}}.
$$
*Proof and comment.* Repeated multiplication sends $(1,0) \mapsto (0,1) \mapsto (-1,1) \mapsto (-1,0) \mapsto (0,-1) \mapsto (1,-1) \mapsto (1,0)$. In Cartesian coordinates, this 6-element orbit coincides identically with the six in-plane basal neighbours $v_0^{(h)}, \dots, v_5^{(h)}$ of `hexStarContact` (Part 03, `WavetimeP2.hexStarContact_second_moment`) and the exact basal seed of Nelson, 2026a (§3.1, Eq. (3)). $\square$

**Definition `abParity`.**
$$
\epsilon(k):=
\begin{cases}
0,&k\ \text{even},\\
1,&k\ \text{odd}.
\end{cases}
$$

**Definition `abPoint`.**
The AB close-packed site map $P(q,r,k)$ is
$$
P(q,r,k)
:=
\left(
q+\frac r2+\frac{\epsilon(k)}2,\
\frac{\sqrt3\,r}{2}+\frac{\sqrt3\,\epsilon(k)}{6},\
\frac{\sqrt6\,k}{3}
\right).
$$
*(Note that $k = 0$ puts $A$-layer sites in the basal plane $z = 0$, while $k = \pm 1$ shifts $B$-layer sites laterally by $(\frac{1}{2}, \frac{\sqrt{3}}{6})$ and vertically to $z = \pm\frac{\sqrt{6}}{3}$, reproducing the exact 12 unit-length neighbours of `hexStarContact` in Part 03 and ideal HCP ratio $c/a = 2\sqrt{2/3}$.)*

**Definitions `rot60`, `rot120`, `screwOffset`.**
$$
\operatorname{rot}_{60}(p)
=
\left(
\frac{p_0}{2}-\frac{\sqrt3\,p_1}{2},\
\frac{\sqrt3\,p_0}{2}+\frac{p_1}{2},\
p_2
\right),
$$
$$
\operatorname{rot}_{120}(p)
=
\left(
-\frac{p_0}{2}-\frac{\sqrt3\,p_1}{2},\
\frac{\sqrt3\,p_0}{2}-\frac{p_1}{2},\
p_2
\right),
$$
$$
s_{\mathrm{scr}}:=
\left(\frac12,\frac{\sqrt3}{6},\frac{\sqrt6}{3}\right).
$$

**Lemma `abParity_add_one`.**
$$
\epsilon(k+1)=1-\epsilon(k).
$$
*Comment.* Advancing one layer swaps $A \leftrightarrow B$ parity identically.

**Theorem `abMesh_63_screw_closure`.**
For all $q,r,k\in\mathbb Z$,
$$
P\!\left(-r,\ q+r+\epsilon(k),\ k+1\right)
=
\operatorname{rot}_{60}\bigl(P(q,r,k)\bigr)+s_{\mathrm{scr}}.
$$
*Proof and comment.* Using $(\sqrt{3})^2 = 3$ and $\epsilon(k+1) = 1 - \epsilon(k)$, both even ($A \to B$, $\epsilon(k) = 0$) and odd ($B \to A$, $\epsilon(k) = 1$) cases simplify component-by-component to the exact integer index transformation $(q, r, k) \mapsto (-r,\, q + r + \epsilon(k),\, k + 1)$—notice the linear part $(q, r) \mapsto (-r, q + r)$ is literally `R_E5`. This is the exact $6_3$ screw closure of the AB mesh in space group $P6_3/mmc$: a $60^\circ$ rotation combined with the half-period layer shift $s_{\mathrm{scr}}$ maps every AB lattice site identically onto another AB lattice site. $\square$

**Theorem `abMesh_e4_preserves_A_layer`.**
If $k$ is even, then
$$
P(-q-r,q,k)=\operatorname{rot}_{120}\bigl(P(q,r,k)\bigr).
$$
*Comment.* For even $k$ ($\epsilon(k) = 0$), the linear map $(q, r) \mapsto (-q - r, q)$ has matrix $\begin{pmatrix}-1 & -1\\ 1 & 0\end{pmatrix} = R_{E_5}^2$ (order $3$, the $+120^\circ$ rotation in the hexagonal lattice; conjugate in $\mathrm{GL}_2(\mathbb{Z})$ to $R_{E_4}$), realizing the $E_4$ $120^\circ$ screw closure restricted to the $A$-layers (with zero lateral offset needed).

---

## 8.3 CMB Harmonic Selection from Screw Symmetry

Consider a scalar perturbation mode $\psi(\rho, \phi, z) = e^{ik_z z} e^{im\phi} f(\rho)$ on a compact twisted hexagonal 3-torus aligned with the screw axis $z$. Single-valuedness under the deck transformation $(z, \phi) \mapsto (z + L_z, \phi + \Delta\phi_{\mathrm{twist}})$ imposes the phase-quantization rule $k_z L_z + m\,\Delta\phi_{\mathrm{twist}} \in 2\pi\mathbb{Z}$, with $\Delta\phi_{\mathrm{twist}} = \pi/3$ for $E_5$ ($60^\circ$) and $\Delta\phi_{\mathrm{twist}} = 2\pi/3$ for $E_4$ ($120^\circ$). Subtracting the quantization conditions for two modes $(m, m')$ sharing the same vertical wavevector $k_z$ eliminates $k_z L_z$ and directly yields the off-diagonal CMB harmonic selection rules searched for by the COMPACT Collaboration (Eskilt et al., 2024).

**Theorem `E5_mode_selection_mod6`.**
Suppose there exist $n,n'\in\mathbb Z$ such that
$$
k_zL_z+m\frac{\pi}{3}=2\pi n,
\qquad
k_zL_z+m'\frac{\pi}{3}=2\pi n'.
$$
Then there exists $q\in\mathbb Z$ such that
$$
m-m'=6q.
$$
*Proof.* Subtracting gives $(m - m')\frac{\pi}{3} = 2\pi(n - n')$; cancelling $\pi \neq 0$ and multiplying by $3$ yields $m - m' = 6(n - n')$, so $q = n - n' \in \mathbb{Z}$. Thus $60^\circ$ screw invariance forces $\Delta m\equiv0\pmod 6$ for modes with the same vertical wavevector. $\square$

**Theorem `E4_mode_selection_mod3`.**
Suppose there exist $n,n'\in\mathbb Z$ such that
$$
k_zL_z+m\frac{2\pi}{3}=2\pi n,
\qquad
k_zL_z+m'\frac{2\pi}{3}=2\pi n'.
$$
Then there exists $q\in\mathbb Z$ such that
$$
m-m'=3q.
$$
*Proof.* Subtracting gives $(m - m')\frac{2\pi}{3} = 2\pi(n - n')$, forcing $m - m' = 3(n - n')$. Thus $120^\circ$ screw invariance forces $\Delta m\equiv0\pmod 3$. $\square$

*Observational discriminant.* Even when the screw period $L_z$ exceeds the last-scattering diameter $D_{\mathrm{LSS}}$ (suppressing matched circles on the CMB sky), $E_5$ and $E_4$ still produce distinct harmonic-space off-diagonal correlation patterns along the screw axis ($\Delta m \equiv 0 \pmod 6$ vs. $\Delta m \equiv 0 \pmod 3$).

Figure 15 depicts the chiral $E_5$ screw closure on the AB hexagonal lattice and the resulting $\Delta m \equiv 0 \pmod 6$ CMB selection rule.

---

![](figures/fig15_e5_screw_cmb.pdf)

*Figure 15: Chiral $E_5$ screw closure on the AB hexagonal lattice and CMB multipole selection (`WavetimeP2.abMesh_63_screw_closure`, `E5_mode_selection_mod6`, `E4_mode_selection_mod3`). (a) Hexagonal-prism fundamental domain of $E_5$ with $+60^\circ$ chiral top-cap identification generated by $R_{E_5}$ ($R_{E_5}^6=I$). (b) Allowed off-diagonal spherical-harmonic correlation pairs $(m,m')$ distinguishing $E_5$ ($\Delta m\equiv 0\pmod 6$) from $E_4$ ($\Delta m\equiv 0\pmod 3$).*

## 8.4 Signed-Winding Dipole and Routing Flux

This short subsection connects three structural identities across Paper 1 (Nelson, 2026c), Nelson, 2026b, and Part 07:
1. By Part 07 (`WavetimeP2.closedWinding_sum_zero`), closedness forces signed knot/winding charges to appear in globally neutral $+N/-N$ pairs. Separated by $d$ along the $z$-axis, such a pair has zero $\ell = 0$ monopole moment and an exact leading $\ell = 1$ dipole moment $Nd$ (contrasting sharply with Part 01's same-sign $+M/2, +M/2$ mitosis pair, where the dipole vanished and the $\ell = 2$ quadrupole survived).
2. On a discrete routing weave where moving a spatial step $h$ incurs $h$ base hops plus $mh$ seam/winding overhead steps, the fraction of ticks advancing the signal is exactly Paper 1's local tick law $\tau(m) = (1+m)^{-1}$.
3. The reduced Planck mass $M_{\mathrm{Pl}}^* = M_{\mathrm{Pl}}/\sqrt{8\pi}$ appearing in the 3D-flux relation of Nelson, 2026b satisfies $8\pi(M_{\mathrm{Pl}}^*)^2 = M_{\mathrm{Pl}}^2$, tying directly to the $1/(16\pi G) = (M_{\mathrm{Pl}}^*)^2/2$ ADM stiffness of Part 02.

**Definition `signedWindingPotential`.**
$$
u_{N,d}(z):=\frac{N}{z-d/2}-\frac{N}{z+d/2}.
$$

**Theorem `signed_winding_dipole_limit`.**
$$
\lim_{z\to+\infty}z^2u_{N,d}(z)=Nd.
$$
*Proof and comment.* For $z > \lvert d\rvert/2 + 1$, combining fractions gives
$$
z^2 u_{N,d}(z) = \frac{Nd\,z^2}{z^2 - d^2/4}
= Nd\left(1 + \frac{d^2/4}{z^2 - d^2/4}\right) \longrightarrow Nd
\qquad (z \to +\infty).
$$
The $+N/-N$ pair has zero total monopole charge, so the leading far-field term is the $\ell=1$ dipole moment $Nd/z^2$. $\square$

**Definition `routingBudget`.**
$$
B(m,h):=\frac{h}{h+mh}.
$$

**Theorem `routing_budget_eq_tick`.**
If $h\neq0$, then
$$
B(m,h)=\frac{1}{1+m}=\tau(m).
$$
*Proof.* Cancelling $h \neq 0$ from numerator and denominator yields $(1 + m)^{-1} = \tau(m)$ directly (matching `Wavetime.tick` and Part 04's `tick`). $\square$

**Definition `mplStar`.**
$$
M_{\mathrm{Pl}}^*:=\frac{M_{\mathrm{Pl}}}{\sqrt{8\pi}}.
$$

**Theorem `ep_mpl_star_flux_relation`.**
$$
8\pi\bigl(M_{\mathrm{Pl}}^*\bigr)^2=M_{\mathrm{Pl}}^2.
$$
*Comment.* This fixes the $1/(16\pi G)$ ADM stiffness normalization through the reduced Planck mass (in natural units $\hbar = c = 1$, $G^{-1} = M_{\mathrm{Pl}}^2 = 8\pi(M_{\mathrm{Pl}}^*)^2$).

---

## 8.5 Iterated Multi-Tick Mitosis

Part 04 proved *single-step* mitosis regulation (`WavetimeP2.mitosisStep_below_crit`: if $m \le 2m_{\mathrm{crit}}$, one step yields $m \le m_{\mathrm{crit}}$) and the resulting covariant wave-speed floor (`WavetimeP2.mitosis_lightSpeed_floor`). Here we close the remaining multi-tick gap by proving that for *every* positive initial load $Q > 0$, critical threshold $m_{\mathrm{crit}} > 0$, and initial cell volume $V_0 > 0$—no matter how far above threshold—iterated volume doubling halts in finitely many ticks and permanently enforces $c_{\mathrm{eff}} \ge c/(1 + m_{\mathrm{crit}})$.

**Definition `mitosisVStep`.**
$$
\operatorname{mitosisVStep}(Q,m_{\mathrm{crit}},V)
:=
\begin{cases}
V,&Q\le m_{\mathrm{crit}}V,\\
2V,&Q>m_{\mathrm{crit}}V.
\end{cases}
$$

**Definition `mitosisVolume`.**
$$
V_0:=V_0,\qquad
V_{n+1}:=\operatorname{mitosisVStep}(Q,m_{\mathrm{crit}},V_n),
$$
written $V_n=\operatorname{mitosisVolume}(Q,m_{\mathrm{crit}},V_0,n)$.

**Theorem `mitosisVolume_succ`.**
$$
V_{n+1}=\operatorname{mitosisVStep}(Q,m_{\mathrm{crit}},V_n).
$$

**Theorem `mitosisVolume_pos`.**
If $V_0>0$, then $V_n>0$ for every $n$.
*Proof.* Simple induction on $n$: each step either preserves $V_n > 0$ or doubles it to $2V_n > 0$. $\square$

**Private lemma `nat_le_two_pow`.**
$$
n\le2^n\qquad(n\in\mathbb N).
$$

**Theorem `mitosis_iterated_halts`.**
Assume $Q>0$, $m_{\mathrm{crit}}>0$, and $V_0>0$. Then there exists $N\in\mathbb N$ such that
$$
Q\le m_{\mathrm{crit}}V_N
\qquad\text{and}\qquad
V_{N+1}=V_N.
$$
*Proof and comment.* By Archimedeanity of $\mathbb{R}$ and `nat_le_two_pow`, choose $N \in \mathbb{N}$ such that $Q/(m_{\mathrm{crit}}V_0) < N \le 2^N$. If mitosis never halted prior to step $N$, induction would give $V_N \ge 2^N V_0 > Q/m_{\mathrm{crit}}$, contradicting $Q > m_{\mathrm{crit}}V_N$. By well-ordering (`Nat.find`), there exists a least halting tick $N_0$ satisfying $Q \le m_{\mathrm{crit}}V_{N_0}$, and `mitosisVStep` immediately fixes $V_{N_0 + 1} = V_{N_0}$. $\square$

**Theorem `mitosis_iterated_speed_floor`.**
Assume $c>0$, $Q>0$, $m_{\mathrm{crit}}>0$, and $V_0>0$. Then there exists $N\in\mathbb N$ such that for all $n\ge N$,
$$
\frac{c}{1+m_{\mathrm{crit}}}
\le
\frac{c}{1+Q/V_n}.
$$
*Proof and comment.* Once `mitosis_iterated_halts` reaches $N$ with $Q \le m_{\mathrm{crit}}V_N$, induction shows $V_{N+d} = V_N$ for all $d \in \mathbb{N}$. Hence $Q/V_n \le m_{\mathrm{crit}}$ for all $n \ge N$, and monotonicity of $m \mapsto c/(1+m)$ yields the permanent covariant wave-speed floor $c/(1 + m_{\mathrm{crit}}) \le c/(1 + Q/V_n)$. $\square$

---

## 8.6 Bowen–York $\ell=1$ Spin Solution

Part 01 proved that a static conformally flat weave ($\gamma_{ij} = \psi^4\delta_{ij}$, $K_{ij} = 0$, $\beta^i = 0$) *cannot* host an $\ell = 1$ gravitomagnetic dipole (`WavetimeP2.conformallyFlat_dipole_noGo`, yielding residual $-4p^2 \neq 0$). To accommodate spin angular momentum $J \in \mathbb{R}^3$, the ADM extrinsic curvature $K_{ij}$ must turn on. The classic exact solution of the conformally flat vacuum **momentum constraint** is the **Bowen–York spinning tensor** (Bowen and York, 1980; York, 1973):
$$
K_{ij}^{\mathrm{BY}}(J, x) = \frac{3}{\|x\|_3^3}\bigl((J \times \hat{n})_i \hat{n}_j + (J \times \hat{n})_j \hat{n}_i\bigr),
\qquad \hat{n} := \frac{x}{\|x\|_3},
$$
which carries exact ADM angular momentum $J$ at spatial infinity and satisfies symmetry, tracelessness, and $\partial_i K_{ij}^{\mathrm{BY}} = 0$ identically on $\mathbb{R}^3 \setminus \{0\}$.

**Definitions `cross3`, `normSq3`, `stdBasis`.**
$$
a\times b
:=
\bigl(a_1b_2-a_2b_1,\ a_2b_0-a_0b_2,\ a_0b_1-a_1b_0\bigr),
$$
$$
\|x\|_3^2:=x_0^2+x_1^2+x_2^2,
\qquad
e_i:=(\delta_{0i},\delta_{1i},\delta_{2i}).
$$

**Definition `normSq3_nonneg`.**
$$
\|x\|_3^2\ge0.
$$

**Definitions `Kpart`, `dKpart`.**
$$
K_{ij}(J,x):=(J\times x)_i x_j+(J\times x)_j x_i,
$$
$$
(dK)_{ij}(J,x):=
\begin{cases}
2(J\times x)_i,&i=j,\\
(J\times e_i)_j x_i+(J\times x)_j,&i\ne j.
\end{cases}
$$
Here $K_{ij}$ is the Bowen–York conformal extrinsic-curvature tensor before radial scaling, and $(dK)_{ij} = \partial_i K_{ij}$ is its exact coordinate partial derivative (since $\partial_i (J\times x)_i = (J\times e_i)_i = 0$).

**Definition `bowenYorkK`.**
$$
K^{\mathrm{BY}}_{ij}(J,x)
:=
3\,\|x\|_3^{-5}\,K_{ij}(J,x)
=
3\bigl(\|x\|_3^2\bigr)^{-5/2}K_{ij}(J,x).
$$

**Theorem `bowenYorkK_symmetric`.**
$$
K^{\mathrm{BY}}_{ij}(J,x)=K^{\mathrm{BY}}_{ji}(J,x).
$$
*Proof.* Manifest symmetry of $(J\times x)_i x_j + (J\times x)_j x_i$ under $i \leftrightarrow j$. $\square$

**Theorem `bowenYorkK_traceless`.**
$$
\sum_{i=0}^2 K^{\mathrm{BY}}_{ii}(J,x)=0.
$$
*Proof.* Summing the diagonal gives $6\|x\|_3^{-5}\,(J\times x)\cdot x = 0$ identically by orthogonality of the cross product ($a \times b \perp b$). $\square$

**Lemma `hasDerivAt_quad`.**
For $a,b,c,x\in\mathbb R$,
$$
\frac{d}{dt}\bigl(at^2+bt+c\bigr)_{t=x}=2ax+b.
$$

**Lemma `hasDerivAt_Kpart_slice`.**
$$
\left.\frac{d}{dt}K_{ij}\bigl(J,x\ \text{with }x_i\mapsto t\bigr)\right|_{t=x_i}
=(dK)_{ij}(J,x).
$$
*Comment.* Verified explicitly across all $3 \times 3 = 9$ index pairs $(i, j)$ via `hasDerivAt_quad`.

**Lemma `hasDerivAt_normSq3_slice`.**
$$
\left.\frac{d}{dt}\bigl\|x\ \text{with }x_i\mapsto t\bigr\|_3^2\right|_{t=x_i}
=2x_i.
$$

**Lemma `hasDerivAt_bowenYorkK_slice`.**
Assume $\|x\|_3\neq0$. Then
$$
\left.\frac{d}{dt}K^{\mathrm{BY}}_{ij}(J,x\ \text{with }x_i\mapsto t)\right|_{t=x_i}
=
3\|x\|_3^{-7}
\left(
\|x\|_3^2\,(dK)_{ij}(J,x)-5x_iK_{ij}(J,x)
\right).
$$
*Proof.* Applying the chain rule to $\bigl(\|x\|_3^2\bigr)^{-5/2}$ gives $-\frac{5}{2}\bigl(\|x\|_3^2\bigr)^{-7/2}(2x_i) = -5 x_i \|x\|_3^{-7}$, and the product rule with `hasDerivAt_Kpart_slice` yields the stated expression. $\square$

**Theorem `bowenYorkK_divergence_free`.**
If $x\neq0$ and $j\in\{0,1,2\}$, then
$$
\sum_{i=0}^2
\left.
\frac{d}{dt}K^{\mathrm{BY}}_{ij}(J,x\ \text{with }x_i\mapsto t)
\right|_{t=x_i}
=0.
$$
*Proof and comment.* Factoring out $3\|x\|_3^{-7}$ leaves $\sum_{i=0}^2 \bigl(\|x\|_3^2(dK)_{ij} - 5 x_i K_{ij}\bigr)$. Note conceptually why this vanishes identically: $\sum_i (dK)_{ij} = 5(J\times x)_j$ (from $2(J\times x)_j$ at $i=j$, plus $\sum_{i\neq j}(J\times x)_j = 2(J\times x)_j$, plus $\sum_{i\neq j}(J\times e_i)_j x_i = (J\times x)_j$), while $\sum_i x_i K_{ij} = \|x\|_3^2(J\times x)_j + \bigl((J\times x)\cdot x\bigr)x_j = \|x\|_3^2(J\times x)_j$. Subtracting $5\|x\|_3^2(J\times x)_j - 5\|x\|_3^2(J\times x)_j = 0$ confirms the conformal Bowen–York momentum constraint in coordinate divergence form (Bowen and York, 1980). $\square$

---

## 8.7 Bianchi-I Shear and Kasner Constraint

Whereas §8.6 supplied the explicit $\ell = 1$ spinning ADM sector, this section supplies the explicit **$\ell = 2$ anisotropic shear sector** in cosmology: a spatially flat ($R^{(3)} = 0$) Bianchi-I weave with diagonal metric $\gamma_{ij} = \operatorname{diag}(e^{2b_0}, e^{2b_1}, e^{2b_2})$, directional Hubble rates $v_i = \dot{b}_i$, accelerations $a_i = \ddot{b}_i$, volume factor $\sqrt{\gamma} = e^{\sum_j b_j}$, mean expansion scalar $\theta = \sum_j v_j = 3\bar{v}$, and traceless shear $s_i = v_i - \bar{v}$ (Kasner, 1921; Misner, 1969; Wald, 1984). This directly generalizes Part 02's isotropic FRW `HasDerivAt` reduction (`WavetimeP2.frwLagrangian_hasDerivAt_a`) and connects to Part 04's Buchert shear term (`WavetimeP2.buchert_backreaction_with_shear`).

**Definitions `bianchiIH`, `bianchiIShear`, `bianchiIK`.**
$$
\bar v:=\frac{v_0+v_1+v_2}{3},\qquad
s_i:=v_i-\bar v,\qquad
K^{\mathrm{I}}_{ij}:=v_i\delta_{ij}.
$$

**Theorem `bianchiI_kasner_constraint`.**
$$
(\operatorname{tr}_3 K^{\mathrm{I}})^2-\|K^{\mathrm{I}}\|_3^2=0
\iff
\sum_{i=0}^2(v_i-\bar v)^2=6\bar v^2.
$$
*Proof and comment.* By Part 02's `adm_kinetic_multipole_split` (`K^2 - K_{ij}K^{ij} = \frac{2}{3}K^2 - \tilde{K}_{ij}\tilde{K}^{ij}`), setting $K = 3\bar{v}$ yields $\frac{2}{3}(9\bar{v}^2) - \sum_i s_i^2 = 6\bar{v}^2 - \sum_i s_i^2 = 0$. (Normalizing by $\theta = 3\bar{v}$ gives the classical Kasner exponents $p_i := v_i/\theta$ obeying $\sum p_i = 1$ and $\sum p_i^2 = 1$) $\square$

**Definition `bianchiILagrangian`.**
$$
L(b,v)
:=
e^{\sum_i b_i}
\left(
\left(\sum_i v_i\right)^2-\sum_i v_i^2
\right).
$$
*(This is the vacuum ADM kinetic Lagrangian $\sqrt{\gamma}(K^2 - K_{ij}K^{ij})$ up to the overall constant $-(16\pi G)^{-1}$ at lapse $\tau = 1$.)*

**Lemma `hasDerivAt_bianchi_sum_update`.**
$$
\left.\frac{d}{dt}\sum_j b_j(b_i\mapsto t)\right|_{t=b_i}=1.
$$

**Lemma `hasDerivAt_bianchi_kinetic_update`.**
$$
\left.\frac{d}{dt}
\left[
\left(\sum_j v_j(v_i\mapsto t)\right)^2
-\sum_j (v_j(v_i\mapsto t))^2
\right]\right|_{t=v_i}
=
2\sum_j v_j-2v_i.
$$

**Lemma `bianchiL_update_apply`.**
$$
L\bigl(b\text{ with }b_i\mapsto x,v\bigr)
=
e^{\sum_j b_j(b_i\mapsto x)}
\left(
\left(\sum_j v_j\right)^2-\sum_j v_j^2
\right).
$$

**Theorems `bianchiILagrangian_hasDerivAt_b` and `bianchiILagrangian_hasDerivAt_v`.**
$$
\partial_{b_i}L
=
e^{\sum_j b_j}
\left(
\left(\sum_j v_j\right)^2-\sum_j v_j^2
\right),
$$
$$
\partial_{v_i}L
=
e^{\sum_j b_j}
\left(
2\sum_j v_j-2v_i
\right).
$$
*Comment.* Forming the exact Euler–Lagrange equation $\frac{d}{dt}(\partial_{v_i} L) - \partial_{b_i} L = 0$ (using $\dot{b}_j = v_j$ and $\dot{v}_j = a_j$) directly produces the left-hand side of `bianchiI_EL_iff_residual` below.

**Definition `bianchiIEulerLagrangeResidual`.**
$$
R_i(v,a)
:=
2\left[
\left(\sum_j v_j\right)
\left(\sum_j v_j-v_i\right)
+\left(\sum_j a_j-a_i\right)
\right]
-\left(\left(\sum_j v_j\right)^2-\sum_j v_j^2\right).
$$

**Theorem `bianchiI_EL_iff_residual`.**
$$
2e^{\sum_j b_j}
\left[
\left(\sum_j v_j\right)
\left(\sum_j v_j-v_i\right)
+\left(\sum_j a_j-a_i\right)
\right]
-
e^{\sum_j b_j}
\left[
\left(\sum_j v_j\right)^2-\sum_j v_j^2
\right]
=0
$$
if and only if
$$
R_i(v,a)=0.
$$
*Proof.* Factor out the strictly positive volume factor $e^{\sum_j b_j} > 0$. $\square$

**Theorem `bianchiI_shear_evolution_from_euler_lagrange`.**
If $R_i(v,a)=0$ for every $i$, then for every $i$,
$$
\left(a_i-\frac{\sum_j a_j}{3}\right)
+
\left(\sum_j v_j\right)
\left(v_i-\frac{\sum_j v_j}{3}\right)
=0.
$$
*Proof and comment.* Taking the exact trace-free linear combination $\frac{1}{6}\sum_{j=0}^2 R_j(v,a) - \frac{1}{2}R_i(v,a) = 0$ cancels the isotropic quadratic term $\bigl((\sum v_j)^2 - \sum v_j^2\bigr)$ identically. In trace-free form, this is the shear evolution equation
$$
\dot s_i+\theta s_i=0
$$
for the Bianchi-I shear $s_i=v_i-\theta/3$, $\theta=\sum_j v_j$. Integrating immediately in continuum ticks gives $s_i(t) \propto e^{-\sum_j b_j(t)} = V(t)^{-1}$ (so $\sigma^2 \propto V^{-2} = a^{-6}$): anisotropic shear dilutes rapidly as the 3D weave expands, dynamically reinforcing the Buchert shear competition of Part 04 (`WavetimeP2.buchert_shear_pos_iff`). $\square$

---

## 8.8 Discrete-to-Continuum Harmonic Bridge

Part 01 established exact continuum harmonicity of the Schwarzschild monopole $u_M(x) = M/(2\|x\|)$ on $\mathbb{R}^3\setminus\{0\}$ (`WavetimeP2.schw_laplace_zero`). Here we close the discrete-to-continuum loop rigorously: applying the 6-point discrete weave stencil (`cubicStarContact` of Part 03) to $u_M(x)$ yields a discrete Laplacian $\Delta_h u_M(x)$ that converges to **$0$** in the full punctured-neighborhood limit $h \to 0, h \neq 0$ for every $x \neq 0$.

**Definitions `euclidNorm3`, `discreteSchwLaplacian`, `discreteDirectionCoeff`.**
$$
\|x\|:=\sqrt{\sum_{k=0}^2x_k^2},
$$
$$
\Delta_h u_M(x)
:=
\frac1{h^2}\sum_{i=0}^2
\left(
\frac{M}{2\|x+he_i\|}
+\frac{M}{2\|x-he_i\|}
-2\frac{M}{2\|x\|}
\right),
$$
$$
C_i(M,x)
:=
\frac M2\,
\frac{3x_i^2-\|x\|^2}{\|x\|^5}.
$$
*(Note that $C_i(M, x) = \partial_i^2 u_M(x)$ is the exact continuum second partial derivative along axis $i$.)*

**Theorem `discrete_harmonic_bridge_second_order`.**
If $\sum_kx_k^2\neq0$, then
$$
\sum_{i=0}^2 C_i(M,x)=0.
$$
*Proof and comment.* Summing the numerators gives $\sum_{i=0}^2 (3x_i^2 - \|x\|^2) = 3\|x\|^2 - 3\|x\|^2 = 0$. This is the coefficient of $h^2$ in the six-point discrete Laplacian of the Schwarzschild monopole; it vanishes identically, matching continuum harmonicity `WavetimeP2.schw_laplace_zero`. $\square$

### 8.8.1 Scalar Second-Order Taylor Expansion with Little-$o$ Remainder

To upgrade the coefficient cancellation above to the *true* analytic limit $\Delta_h u_M(x) \to 0$, we expand $s \mapsto (R + s)^{-1/2}$ around $s = 0$ (for $R = \|x\|_3^2 > 0$) with an explicit $o(s^2)$ remainder using Mathlib's `taylor_isLittleO`.

**Lemma `hasDerivAt_shift_rpow`.**
For $R>0$, $s>-R$,
$$
\frac{d}{dt}(R+t)^p\big|_{t=s}
=
p(R+s)^{p-1}.
$$

**Lemmas `iteratedDeriv_shift_rpow_zero`, `iteratedDeriv_one_shift_rpow`, `iteratedDeriv_two_shift_rpow`.**
$$
\left.\frac{d^0}{dt^0}(R+t)^p\right|_{0}=R^p,
$$
$$
\left.\frac{d}{dt}(R+t)^p\right|_{0}=pR^{p-1},
$$
$$
\left.\frac{d^2}{dt^2}(R+t)^p\right|_{0}
=p(p-1)R^{p-2}.
$$

**Lemma `eventually_deriv_shift_rpow`.**
The function $s\mapsto\frac{d}{ds}(R+s)^p$ equals $s\mapsto p(R+s)^{p-1}$ locally near $0$.

**Lemma `taylor_shift_rpow_two`.**
$$
T_2(R,p,0;s)
=
R^p+(pR^{p-1})s
+\frac12 p(p-1)R^{p-2}s^2.
$$

**Lemma `rpow_neg_half_taylor`.**
For $R>0$,
$$
(R+s)^{-1/2}
-\left(
R^{-1/2}
-\frac12R^{-3/2}s
+\frac38R^{-5/2}s^2
\right)
=o(s^2)
\qquad(s\to0).
$$
*Comment.* Substituting $p = -1/2$ into `taylor_shift_rpow_two` gives $\frac{1}{2}(-\frac{1}{2})(-\frac{3}{2}) = +\frac{3}{8}$.

**Definitions `taylorQ`, `taylorErr`.**
$$
Q_R(s):=R^{-1/2}-\frac12R^{-3/2}s+\frac38R^{-5/2}s^2,
$$
$$
E_R(s):=(R+s)^{-1/2}-Q_R(s).
$$

**Lemmas `taylorErr_div_sq_tendsto_zero`, `taylorErr_comp_div_h2_tendsto_zero`.**
$$
\lim_{s\to0}\frac{E_R(s)}{s^2}=0,
$$
$$
\lim_{h\ne0\to0}\frac{E_R(ch+h^2)}{h^2}=0.
$$
*Proof sketch.* Write $\frac{E_R(ch+h^2)}{h^2} = \frac{E_R(ch+h^2)}{(ch+h^2)^2}\cdot(c+h)^2 \to 0 \cdot c^2 = 0$ (handling the degenerate zeros of $ch + h^2$ explicitly by $E_R(0) = 0$). $\square$

### 8.8.2 Directional Second-Difference Limit and Main Bridge Theorem

**Lemma `q_second_diff_limit`.**
$$
\lim_{h\ne0\to0}
\frac{
Q_R(2\xi h+h^2)+Q_R(-2\xi h+h^2)-2Q_R(0)
}{h^2}
=
2\left(-\frac12R^{-3/2}\right)
+8\left(\frac38\right)R^{-5/2}\xi^2.
$$
*Proof.* The odd linear terms $\pm 2\xi h$ cancel identically, leaving $\bigl(-R^{-3/2} + 3\xi^2 R^{-5/2}\bigr)h^2 + \frac{3}{4}R^{-5/2}h^4$; dividing by $h^2$ and letting $h \to 0$ yields $-R^{-3/2} + 3\xi^2 R^{-5/2} = (3\xi^2 - R)/R^{5/2}$. $\square$

**Lemma `directional_second_diff_tendsto`.**
$$
\lim_{h\ne0\to0}
\frac M2\,
\frac{
(R+2\xi h+h^2)^{-1/2}
+(R-2\xi h+h^2)^{-1/2}
-2R^{-1/2}
}{h^2}
=
\frac M2\,\frac{3\xi^2-R}{R^{5/2}}.
$$
*Proof.* Combine `q_second_diff_limit` with `taylorErr_comp_div_h2_tendsto_zero` at $c = \pm 2\xi$. $\square$

**Lemmas `normSq3_pos_of_ne_zero`, `normSq3_update_plus`, `normSq3_update_minus`, `normSq3_eq_sum`.**
If $x\neq0$, then $\|x\|_3^2>0$; moreover,
$$
\|x\ \text{with }x_i\mapsto x_i+h\|_3^2
=
\|x\|_3^2+2x_ih+h^2,
$$
$$
\|x\ \text{with }x_i\mapsto x_i-h\|_3^2
=
\|x\|_3^2-2x_ih+h^2,
$$
$$
\|x\|_3^2=\sum_{k=0}^2x_k^2.
$$

**Lemmas `euclidNorm3_eq_sqrt_normSq3`, `div_sqrt_eq_rpow`.**
$$
\|x\|=\sqrt{\|x\|_3^2},
\qquad
\frac{M}{2\sqrt A}=\frac M2\,A^{-1/2}\quad(A>0).
$$

**Lemma `eventually_pos_shift`.**
For $R>0$,
$$
R+2ch+h^2>0
\quad\text{for all sufficiently small }h\neq0.
$$

**Theorem `discrete_harmonic_bridge_tendsto`.**
For every $M$ and every $x\neq0$,
$$
\lim_{\substack{h\to0\\h\neq0}}\Delta_h u_M(x)=0.
$$
*Proof and comment.* Fix $x \neq 0$ and set $R = \|x\|_3^2 > 0$. By `eventually_pos_shift`, for all sufficiently small $h \neq 0$ all six shifted denominators $\|x \pm h e_i\|_3^2 = R \pm 2x_i h + h^2$ remain strictly positive, allowing `div_sqrt_eq_rpow` to rewrite each summand as the exact 1D second difference in `directional_second_diff_tendsto`. Summing over $i = 0, 1, 2$ converges to $\sum_{i=0}^2 C_i(M, x) = 0$ by `discrete_harmonic_bridge_second_order`. This establishes the rigorous discrete-to-continuum bridge from the six-point weave stencil to the continuum harmonicity of the Schwarzschild monopole (`WavetimeP2.schw_laplace_zero`). $\square$

Figure 16 shows the Kasner constraint together with the discrete-to-continuum convergence of the harmonic bridge.

---

![](figures/fig16_bowenyork_bianchi_bridge.pdf)

*Figure 16: Bianchi-I Kasner constraint and discrete-to-continuum harmonic limit (`WavetimeP2.bianchiI_kasner_constraint`, `discrete_harmonic_bridge_tendsto`). (a) Projection of the Kasner circle $\sum p_i=\sum p_i^2=1$ onto $(p_1,p_2)$ marking the flat-space endpoints and the isotropic-pair point $(2/3,2/3,-1/3)$. (b) Log-log convergence of the 6-point discrete Laplacian $|\Delta_h^{\mathrm{6pt}}(M/(2r))|=O(h^2)\to 0$ at three off-origin evaluation points.*

## 8.9 Formalization Crosswalk, Epistemic Boundaries, and Axiom Audit

### 8.9.1 Declaration Crosswalk and Epistemic Ledger

Table 16 maps all **79 declarations** (**29 public definitions [including Prop-valued `normSq3_nonneg`], 48 public theorems/lemmas, and 2 private helper lemmas**) of `WavetimeP2/Part08.lean` to their formal hypotheses and epistemic status, maintaining the four-category discipline of Paper 1 (Nelson, 2026c, Table 4).

| Group | Qualified Declarations (`WavetimeP2.*`) | Key Hypotheses | Epistemic Status |
| :--- | :--- | :--- | :--- |
| AB-mesh & screw defs | `hexNorm2`, `basalSeedSix`, `abParity`, `abPoint`, `rot60`, `rot120`, `screwOffset` | None | Adopted definitions (Nelson, 2026a) |
| Screw-closure results | `R_E5_preserves_hexNorm`, `R_E5_orbit_eq_basalSeed`, `abParity_add_one` (priv.), `abMesh_63_screw_closure`, `abMesh_e4_preserves_A_layer` | `Even k` (last thm) | Derived theorems + priv. lemma |
| CMB mode selection | `E5_mode_selection_mod6`, `E4_mode_selection_mod3` | Screw phase quantization | Derived theorems |
| Dipole, routing, $M_{\mathrm{Pl}}^*$ | `signedWindingPotential`, `signed_winding_dipole_limit`, `routingBudget`, `routing_budget_eq_tick`, `mplStar`, `ep_mpl_star_flux_relation` | $h \neq 0$ (`routing`) | Defs + derived theorems |
| Iterated mitosis | `mitosisVStep`, `mitosisVolume`, `mitosisVolume_succ`, `mitosisVolume_pos`, `nat_le_two_pow` (priv.), `mitosis_iterated_halts`, `mitosis_iterated_speed_floor` | $V_0 > 0$; $Q, m_{\mathrm{crit}} > 0$ (+ $c > 0$ floor) | Defs, priv. lemma + theorems |
| Bowen–York defs | `cross3`, `normSq3`, `normSq3_nonneg` (Prop def), `Kpart`, `stdBasis`, `dKpart`, `bowenYorkK` | None | Adopted definitions |
| Bowen–York lemmas/thms | `bowenYorkK_symmetric`, `bowenYorkK_traceless`, `hasDerivAt_quad`, `hasDerivAt_Kpart_slice`, `hasDerivAt_normSq3_slice`, `hasDerivAt_bowenYorkK_slice`, `bowenYorkK_divergence_free` | $\lVert x\rVert_3 \neq 0$ (`slice`); $x \neq 0$ (`div_free`) | Derived lemmas/theorems |
| Bianchi-I / Kasner defs | `bianchiIH`, `bianchiIShear`, `bianchiIK`, `bianchiILagrangian`, `bianchiIEulerLagrangeResidual` | None | Adopted definitions |
| Bianchi-I lemmas/thms | `bianchiI_kasner_constraint`, `hasDerivAt_bianchi_sum_update`, `hasDerivAt_bianchi_kinetic_update`, `bianchiL_update_apply`, `bianchiILagrangian_hasDerivAt_b`, `bianchiILagrangian_hasDerivAt_v`, `bianchiI_EL_iff_residual`, `bianchiI_shear_evolution_from_euler_lagrange` | `hEL` (shear evol.) | Derived lemmas/theorems |
| Harmonic-bridge defs | `euclidNorm3`, `discreteSchwLaplacian`, `discreteDirectionCoeff`, `taylorQ`, `taylorErr` | None | Adopted definitions |
| Harmonic-bridge 2nd order | `discrete_harmonic_bridge_second_order` | $\sum x_k^2 \neq 0$ | Derived theorem |
| Taylor/limit helper lemmas | `hasDerivAt_shift_rpow`, `iteratedDeriv_shift_rpow_zero`, `iteratedDeriv_one_shift_rpow`, `eventually_deriv_shift_rpow`, `iteratedDeriv_two_shift_rpow`, `taylor_shift_rpow_two`, `rpow_neg_half_taylor`, `taylorErr_div_sq_tendsto_zero`, `taylorErr_comp_div_h2_tendsto_zero`, `q_second_diff_limit`, `directional_second_diff_tendsto` | $R > 0$, $s > -R$ (first) | Derived lemmas |
| Norm/positivity helpers | `normSq3_pos_of_ne_zero`, `normSq3_update_plus`, `normSq3_update_minus`, `normSq3_eq_sum`, `euclidNorm3_eq_sqrt_normSq3`, `div_sqrt_eq_rpow`, `eventually_pos_shift` | $x \neq 0$; $A > 0$; $R > 0$ | Derived lemmas |
| Harmonic-bridge limit | `discrete_harmonic_bridge_tendsto` | $x \neq 0$ | Derived theorem |

*Table 16: Complete crosswalk of all 79 declarations (29 public definitions, 48 public theorems/lemmas, and 2 private helper lemmas) in `WavetimeP2/Part08.lean`.*

### 8.9.2 Explicit Epistemic Boundaries

1. **Bowen–York conformal initial data versus full nonlinear Kerr:** `bowenYorkK_divergence_free` solves the exact vacuum conformal momentum constraint on flat $\mathbb{R}^3\setminus\{0\}$ (Bowen and York, 1980). Solving the coupled Lichnerowicz Hamiltonian equation for full nonlinear rotating black-hole slices (and reproducing the Kerr metric at $O(J^2)$) lies outside `Part08.lean`.
2. **Bianchi-I vacuum shear versus matter/radiation:** `bianchiI_shear_evolution_from_euler_lagrange` proves $\dot{s}_i + \theta s_i = 0$ from the algebraic vacuum Euler–Lagrange residual `hEL`; integrating $s_i \propto V^{-1}$ and coupling anisotropic stress tensors are standard continuum consequences noted in prose.
3. **6-point cubic stencil versus 12-point AB hexagonal stencil:** `discrete_harmonic_bridge_tendsto` establishes the full punctured-neighborhood limit for the 6-point cubic stencil (`cubicStarContact`, Part 03). Because the 12-neighbour AB hexagonal shell (`hexStarContact`, Part 03, `WavetimeP2.hexStarContact_second_moment`) shares the exact same isotropic second moment up to the coordination factor $4/2 = 2$, the identical Taylor-limit argument applies to the AB mesh (leaving explicit Lean transcription of the 12-point limit as straightforward future work).
4. **CMB harmonic selection rules versus full $a_{\ell m}$ covariance:** `E5_mode_selection_mod6` and `E4_mode_selection_mod3` prove the exact integer selection rules $\Delta m \equiv 0 \pmod 6$ / $\pmod 3$ implied by screw phase quantization; computing the full projected CMB correlation matrices on $E_5$ is cited from the COMPACT Collaboration (Eskilt et al., 2024, arXiv:2306.17112).

### 8.9.3 Axiom Audit

The Lean file `WavetimeP2/Part08.lean` contains **22 explicit `#print axioms` checks** (`bianchiILagrangian_hasDerivAt_b` and `bianchiILagrangian_hasDerivAt_v` mid-file, plus 20 at the close):
`bianchiILagrangian_hasDerivAt_b`, `bianchiILagrangian_hasDerivAt_v`, `discrete_harmonic_bridge_tendsto`, `discrete_harmonic_bridge_second_order`, `bowenYorkK_symmetric`, `bowenYorkK_traceless`, `bowenYorkK_divergence_free`, `bianchiI_kasner_constraint`, `bianchiI_EL_iff_residual`, `bianchiI_shear_evolution_from_euler_lagrange`, `R_E5_preserves_hexNorm`, `R_E5_orbit_eq_basalSeed`, `abMesh_63_screw_closure`, `abMesh_e4_preserves_A_layer`, `E5_mode_selection_mod6`, `E4_mode_selection_mod3`, `signed_winding_dipole_limit`, `routing_budget_eq_tick`, `ep_mpl_star_flux_relation`, `mitosisVolume_pos`, `mitosis_iterated_halts`, and `mitosis_iterated_speed_floor`.

*(The 25 auxiliary public lemmas, the Prop-valued definition `normSq3_nonneg`, and the 2 private helper lemmas `abParity_add_one` and `nat_le_two_pow` are invoked inside those 22 printed theorems and checked transitively.)* All 22 printed theorems compile cleanly without `sorry`, `admit`, custom axioms, `native_decide`, `unsafe`, or `partial`, and depend transitively only on the three standard Lean 4 logical axioms (`propext`, `Classical.choice`, `Quot.sound`).

---

# 9. Shared-Strand Nonlocality, Bell Violation, Double-Slit Complementarity, and the Delayed-Choice Eraser

## 9.1 Motivation, Propagative Locality vs. Non-Propagative Shared-Strand Action at a Distance, and Overview

In Paper 1 (Nelson, 2026c, §2), the discrete wave equation (`Wavetime.SatisfiesWavetimeEquation`) and every deterministic first-order patch-local rule were proved to obey an exact discrete light cone (`Wavetime.light_cone`, `Wavetime.waveStep_light_cone`): a perturbation traveling *across* the three-dimensional weave advances by at most one neighbour step per tick, enforcing a finite maximum propagation speed $v \le c_{\mathrm{eff}} \le c$.

It is a serious conceptual mistake, however, to paraphrase that propagation theorem as *"there is no action at a distance in Wavetime."* On a 3D weave without a background time coordinate, two physically distinct update classes coexist:

1. **Propagative weave updates (waves, moving knots, classical messages):** excitations move sequentially through intermediate weave patches, strictly bounded by $\le 1$ neighbour step per tick ($v \le c_{\mathrm{eff}} \le c$).
2. **Non-propagative shared-strand updates (entangled knots):** two localized knots (such as two electrons) sitting in arbitrarily distant patches $p_A$ and $p_B$ separated by graph distance $D \in \mathbb{N}$ can share a conserved topological weave strand. Because there is **no time coordinate separating $p_A$ from $p_B$**, updating the shared strand at endpoint $A$ immediately updates the conjugate endpoint $B$ in **zero ticks** as a single spatial constraint.

Crucially, describing a zero-tick shared-strand update as *"superluminal"* is a **category error**. *Superluminal* describes a propagative speed ($v = \Delta d/\Delta n > c$) across intermediate weave hops; here, nothing propagates between $p_A$ and $p_B$, so no propagation speed is involved. Instead, this is genuine **non-propagative action at a distance**—non-separable and violating the Bell–CHSH local bound up to Tsirelson's $2\sqrt{2} > 2$—while leaving every single-endpoint marginal identically $1/2$ (exact no-signaling), so Paper 1's light cone for classical propagative signals remains unbroken

Table 17 summarizes this core Wavetime distinction across all physical and experimental regimes covered in this section.

| Feature | Propagative Weave Update | Non-Propagative Shared-Strand Update |
| :--- | :--- | :--- |
| Physical carriers | Waves, moving knots, classical messages | Entangled knots sharing weave strand(s) |
| Tick cost | $\Delta n \ge D$ ticks ($\le 1$ hop/tick) | **$\Delta n = 0$ ticks** (purely spatial constraint) |
| Intermediate weave hops | Traverses every patch along a path | None ($0$ intermediate hops; non-propagative) |
| Dependence on separation $D$ | Speed bounded by $v \le c_{\mathrm{eff}} \le c$ | Strictly independent of $D \in \mathbb{N}$ (`sharedStrand_distance_independent`) |
| Separability / Bell–CHSH | Product / local bound $\lvert S\rvert \le 2$ | Non-separable ($\det s = 1$); $\lvert S\rvert = 2\sqrt{2} > 2$ |
| Single-endpoint marginals | May change upon signal arrival | Strictly invariant: $P_A = P_B = 1/2$ (exact no-signaling) |
| Double-slit / eraser role | Knot travels as wave across both slits | Measurement = strand tagging ($V^2+D^2=1$); eraser = $0$-tick correlation sort |

*Table 17: Fundamental distinction between local propagative dynamics (Paper 1, `Wavetime.light_cone`, `Wavetime.waveStep_light_cone`) and zero-tick non-propagative shared-strand updates formalized in `WavetimeP2/Part09.lean`.*

The formal counterpart to this section is the Lean 4 module `WavetimeP2/Part09.lean` (**29 public definitions, 41 public theorems, and 3 private helper lemmas — 73 declarations in total**, with 41 explicit `#print axioms` checks, zero `sorry`, and strictly standard axioms).

### 9.1.1 Notation Conventions

The code uses `Fin 2`, which is written as $I=\{0,1\}$; finite sums over `Bool` are written explicitly through the two values $\{\mathrm{true},\mathrm{false}\}$, mapped to spin outcomes $+1$ and $-1$ by `spinSign`. All orientation angles $\theta_A, \theta_B, \theta_{A'}, \theta_{B'}$, relative slit phases $\varphi$, and detector overlap phases $\alpha$ are real-valued radians.

---

## 9.2 Shared-Strand Zero-Tick Spatial Constraint

Echoing global topological neutrality on closed weaves (Part 07, `WavetimeP2.closedWinding_sum_zero`, `WavetimeP2.pos_charge_neutral_closed`), consider a single topological strand connecting two knots at patches $p_A$ and $p_B$ separated by an arbitrary finite graph distance $D \in \mathbb{N}$, carrying a conserved total integer charge/winding $Q_{\mathrm{tot}} = q_A + q_B$.

**Definition `strandConserved`.**
$$
\operatorname{StrandConserved}(q_A,q_B,Q_{\mathrm{tot}})
\quad:\Longleftrightarrow\quad
q_A+q_B=Q_{\mathrm{tot}}.
$$

**Definition `strandUpdateA`.**
$$
\operatorname{strandUpdateA}(q_A,q_B,\Delta)
:=
(q_A+\Delta,\ q_B-\Delta).
$$

**Definition `localZeroTickUpdateA`.**
$$
\operatorname{localZeroTickUpdateA}(q_A,q_B,\Delta)
:=
(q_A+\Delta,\ q_B).
$$

**Theorem `sharedStrand_zeroTick_update`.**
Assume $\operatorname{StrandConserved}(q_A,q_B,Q_{\mathrm{tot}})$. Then
$$
\operatorname{StrandConserved}
\bigl(\operatorname{strandUpdateA}(q_A,q_B,\Delta)_1,
\operatorname{strandUpdateA}(q_A,q_B,\Delta)_2,
Q_{\mathrm{tot}}\bigr),
$$
$$
\operatorname{strandUpdateA}(q_A,q_B,\Delta)_2=q_B-\Delta,
$$
and
$$
\Delta\neq0
\implies
\operatorname{strandUpdateA}(q_A,q_B,\Delta)_2\neq q_B.
$$
*Proof and comment.* By integer arithmetic, $(q_A + \Delta) + (q_B - \Delta) = q_A + q_B = Q_{\mathrm{tot}}$, and if $\Delta \neq 0$ then $q_B - \Delta \neq q_B$. Thus a nonzero shift at endpoint $A$ instantaneously updates the conjugate endpoint $B$ by $-\Delta$ while preserving the total strand charge. $\square$

**Theorem `sharedStrand_distance_independent`.**
For every separation $D\in\mathbb N$,
$$
\operatorname{StrandConserved}(q_A,q_B,Q_{\mathrm{tot}})
$$
implies
$$
\operatorname{StrandConserved}
\bigl(\operatorname{strandUpdateA}(q_A,q_B,\Delta)_1,
\operatorname{strandUpdateA}(q_A,q_B,\Delta)_2,
Q_{\mathrm{tot}}\bigr)
\land
\operatorname{strandUpdateA}(q_A,q_B,\Delta)_2=q_B-\Delta.
$$
*Comment.* The endpoint update is strictly independent of the spatial distance $D$ (even across the entire universe); it is a zero-tick spatial constraint on a shared strand, not a propagative process traversing $D$ hops.

**Theorem `sharedStrand_incompat_with_zeroTick_local`.**
For $D\ge1$, if $\operatorname{StrandConserved}(q_A,q_B,Q_{\mathrm{tot}})$ and $\Delta\neq0$, then
$$
\neg\operatorname{StrandConserved}
\bigl(\operatorname{localZeroTickUpdateA}(q_A,q_B,\Delta)_1,
\operatorname{localZeroTickUpdateA}(q_A,q_B,\Delta)_2,
Q_{\mathrm{tot}}\bigr).
$$
*Proof and comment.* If $(q_A + \Delta) + q_B = Q_{\mathrm{tot}} = q_A + q_B$, cancelling $q_A + q_B$ yields $\Delta = 0$, contradicting $\Delta \neq 0$. Thus a patch-local zero-tick update that leaves the distant endpoint unchanged cannot preserve the strand invariant under a nonzero shift at $A$—proving mathematically that Wavetime's zero-tick strand constraint is incompatible with purely patch-local bookkeeping at separation $D \ge 1$. $\square$

---

## 9.3 Two-Knot Singlet and Non-Separability

Linking directly to Part 06's pure-integer fermionic exterior algebra (`WavetimeP2.integer_CAR_exterior_algebra`, `WavetimeP2.L_anticomm`), the antisymmetric two-knot singlet state $e_0 \wedge e_1$ (corresponding to $L_0\delta_{\{1\}} - L_1\delta_{\{0\}}$ over $\mathbb{Z}$) is encoded by the $2\times 2$ antisymmetric integer amplitude table below.

**Definition `singletState`.**
$$
s(i,j)
:=
\begin{cases}
1,&i=0,\ j=1,\\
-1,&i=1,\ j=0,\\
0,&\text{otherwise}.
\end{cases}
$$
This is the integer amplitude table of the shared-strand singlet.

**Definition `singletStateR`.**
$$
s_{\mathbb R}(i,j):=s(i,j)\in\mathbb R.
$$

**Definition `isProductState`.**
$$
\operatorname{IsProduct}(\psi)
\quad:\Longleftrightarrow\quad
\exists\,u,v\in\mathbb R^2,\ \forall i,j\in I,\
\psi(i,j)=u(i)v(j).
$$

**Theorem `productState_det_zero`.**
If $\psi$ is a product state, then
$$
\psi(0,0)\psi(1,1)-\psi(0,1)\psi(1,0)=0.
$$
*Proof.* Substituting $\psi(i,j) = u(i)v(j)$ yields $u(0)v(0)u(1)v(1) - u(0)v(1)u(1)v(0) = 0$ identically by commutativity of $\mathbb{R}$. $\square$

**Theorem `singlet_not_productState`.**
$$
\neg\operatorname{IsProduct}(s_{\mathbb R}).
$$
*Proof and comment.* The determinant of the singlet table is
$$
s_{\mathbb R}(0,0)s_{\mathbb R}(1,1)
-s_{\mathbb R}(0,1)s_{\mathbb R}(1,0)
=0\cdot0-1\cdot(-1)=1\neq0,
$$
so the shared-strand singlet cannot factorize into independent local patch states $\phi(p_A)\phi(p_B)$ (compare the analogous rank-one factorization obstruction in Paper 1's AMPS analysis, `Wavetime.rank_one_factor_fin`). The two knots are intrinsically bound by their shared strand. $\square$

---

## 9.4 Shared-Strand Joint Distribution, Anti-Correlation, and No-Signaling

When endpoints $A$ and $B$ of a shared-strand singlet are queried along spatial twist/orientation angles $\theta_A, \theta_B \in \mathbb{R}$, rotational invariance of the antisymmetric singlet ensures that the joint probability depends purely on the *relative* angle $\theta_A - \theta_B$.

**Definition `spinSign`.**
$$
\sigma:\mathrm{Bool}\to\mathbb R,\qquad
\sigma(\mathrm{true})=1,\quad \sigma(\mathrm{false})=-1.
$$

**Definition `strandProb`.**
$$
P(\theta_A,\theta_B;a,b)
:=
\frac{1-\sigma(a)\sigma(b)\cos(\theta_A-\theta_B)}{4}.
$$

**Definition `strandCorr`.**
$$
C(\theta_A,\theta_B)
:=
\sum_{a}\sum_{b}
\sigma(a)\sigma(b)P(\theta_A,\theta_B;a,b).
$$

**Definitions `strandMarginalB`, `strandMarginalA`.**
$$
P_B(\theta_A,\theta_B;b)
:=
\sum_{a}P(\theta_A,\theta_B;a,b),
\qquad
P_A(\theta_A,\theta_B;a)
:=
\sum_{b}P(\theta_A,\theta_B;a,b).
$$

**Theorem `strandProb_nonneg`.**
$$
0\le P(\theta_A,\theta_B;a,b)
\qquad\text{for all }a,b,\theta_A,\theta_B.
$$
*Proof.* Since $\sigma(a)\sigma(b) \in \{+1, -1\}$ and $-1 \le \cos(\theta_A - \theta_B) \le 1$, the numerator $1 - \sigma(a)\sigma(b)\cos(\theta_A - \theta_B)$ lies in $[0, 2]$. $\square$

**Theorem `strandProb_sum_one`.**
$$
\sum_{a}\sum_{b}P(\theta_A,\theta_B;a,b)=1.
$$
*Proof.* Two pairs have $\sigma(a)\sigma(b) = +1$ and two have $\sigma(a)\sigma(b) = -1$, so the cosine terms cancel identically and the sum is $\frac{4}{4} = 1$. $\square$

**Theorem `strandCorr_eq_neg_cos`.**
$$
C(\theta_A,\theta_B)=-\cos(\theta_A-\theta_B).
$$
*Proof.* Writing out the four terms gives
$$
\frac{2\bigl(1 - \cos(\theta_A - \theta_B)\bigr) - 2\bigl(1 + \cos(\theta_A - \theta_B)\bigr)}{4}
= -\cos(\theta_A - \theta_B).
$$
$\square$

**Theorem `strandProb_matched_anticorrelated`.**
For every $\theta$,
$$
P(\theta,\theta;\mathrm{true},\mathrm{true})=0,
\qquad
P(\theta,\theta;\mathrm{false},\mathrm{false})=0,
$$
$$
P(\theta,\theta;\mathrm{true},\mathrm{false})=\frac12,
\qquad
P(\theta,\theta;\mathrm{false},\mathrm{true})=\frac12.
$$
*Comment.* At matched orientations ($\cos 0 = 1$), the shared-strand singlet is perfectly anti-correlated in zero ticks across arbitrary weave distance $D$: observing $+1$ at $A$ forces $-1$ at $B$ with certainty, and vice versa.

**Theorem `strand_no_signaling_B`.**
$$
P_B(\theta_A,\theta_B;b)=\frac12
\qquad\text{for every }\theta_A,\theta_B,b.
$$
*Proof.* Summing over $a \in \{\mathrm{true}, \mathrm{false}\}$ adds $\frac{1 - \sigma(b)\cos(\theta_A - \theta_B)}{4} + \frac{1 + \sigma(b)\cos(\theta_A - \theta_B)}{4} = \frac{1}{2}$: the marginal of endpoint $B$ is strictly independent of $\theta_A$. $\square$

**Theorem `strand_no_signaling_A`.**
$$
P_A(\theta_A,\theta_B;a)=\frac12
\qquad\text{for every }\theta_A,\theta_B,a.
$$
*Comment.* Symmetrically, the marginal of endpoint $A$ is strictly independent of $\theta_B$. Thus the shared-strand singlet exhibits **exact no-signaling** despite its zero-tick nonlocal correlations—guaranteeing complete harmony with Paper 1's local propagation light cone (`Wavetime.light_cone`, `Wavetime.waveStep_light_cone`).

---

## 9.5 CHSH Bound, Shared-Strand Violation, and Tsirelson Bound

To prove rigorously that no local-hidden-variable (LHV) patch assignment can mimic the zero-tick shared-strand singlet, we formalize the Clauser–Horne–Shimony–Holt (CHSH) inequality (Bell, 1964; Clauser, Horne, Shimony, and Holt, 1969), establish the exact violation $2\sqrt{2} > 2$, and prove the universal Tsirelson upper bound $\lvert S\rvert \le 2\sqrt{2}$ (Tsirelson, 1980) for the singlet correlator across all real angles.

**Definition `chshCombo`.**
$$
\operatorname{CHSH}(E;a,a',b,b')
:=
E(a,b)+E(a,b')+E(a',b)-E(a',b').
$$

**Theorem `chsh_det_local_bound`.**
For $A_0,A_1,B_0,B_1\in\mathbb R$ with
$$
|A_0|\le1,\quad |A_1|\le1,\quad |B_0|\le1,\quad |B_1|\le1,
$$
$$
|A_0B_0+A_0B_1+A_1B_0-A_1B_1|\le2.
$$
*Proof and comment.* Factoring gives $A_0(B_0 + B_1) + A_1(B_0 - B_1)$, bounded in magnitude by $\lvert B_0 + B_1\rvert + \lvert B_0 - B_1\rvert$ since $\lvert A_0\rvert, \lvert A_1\rvert \le 1$. Because $(1 \pm B_0 B_1)^2 - (B_0 \pm B_1)^2 = (1 - B_0^2)(1 - B_1^2) \ge 0$ and $1 \pm B_0 B_1 \ge 0$ for $\lvert B_0\rvert, \lvert B_1\rvert \le 1$, we obtain $\lvert B_0 + B_1\rvert \le 1 + B_0 B_1$ and $\lvert B_0 - B_1\rvert \le 1 - B_0 B_1$, summing to $(1 + B_0 B_1) + (1 - B_0 B_1) = 2$. $\square$

**Theorem `chsh_lhv_mixture_bound`.**
Let $\Lambda$ be finite, $w:\Lambda\to\mathbb R$ with $w(\lambda)\ge0$ and $\sum_\lambda w(\lambda)=1$, and let $A,B:\mathbb R\to\Lambda\to\mathbb R$ satisfy
$$
|A(x,\lambda)|\le1,\qquad |B(y,\lambda)|\le1.
$$
Define
$$
E_{\mathrm{LHV}}(x,y):=\sum_{\lambda}w(\lambda)A(x,\lambda)B(y,\lambda).
$$
Then for all $a,a',b,b'$,
$$
\bigl|\operatorname{CHSH}(E_{\mathrm{LHV}};a,a',b,b')\bigr|\le2.
$$
*Proof.* Pull the linear combination inside the $\lambda$-sum, apply the triangle inequality, bound each term by $2w(\lambda)$ via `chsh_det_local_bound`, and use $\sum_\lambda w(\lambda) = 1$. $\square$

**Theorem `chsh_strand_value`.**
$$
\operatorname{CHSH}
\left(
C;\ 0,\ \frac{\pi}{2},\ \frac{\pi}{4},\ -\frac{\pi}{4}
\right)
=
-2\sqrt2.
$$
*Proof.* Using $C(\theta_A, \theta_B) = -\cos(\theta_A - \theta_B)$, the four angles yield
$$
-\cos\!\left(-\tfrac{\pi}{4}\right) - \cos\!\left(\tfrac{\pi}{4}\right) - \cos\!\left(\tfrac{\pi}{4}\right) + \cos\!\left(\tfrac{3\pi}{4}\right)
= -\frac{\sqrt{2}}{2} - \frac{\sqrt{2}}{2} - \frac{\sqrt{2}}{2} - \frac{\sqrt{2}}{2}
= -2\sqrt{2}.
$$
$\square$

**Theorem `chsh_strand_violates_bell`.**
$$
\left|
\operatorname{CHSH}
\left(
C;\ 0,\ \frac{\pi}{2},\ \frac{\pi}{4},\ -\frac{\pi}{4}
\right)
\right|
=
2\sqrt2,
\qquad
2<2\sqrt2.
$$
*(Numerically, $2\sqrt{2} \approx 2.8284 > 2$.)*

**Theorem `strand_not_lhv`.**
There is no finite local-hidden-variable model $(w,A,B)$ on any finite type $\Lambda$ satisfying
$$
w(\lambda)\ge0,\quad \sum_\lambda w(\lambda)=1,\quad
|A(x,\lambda)|\le1,\quad |B(y,\lambda)|\le1
$$
such that
$$
C(x,y)=\sum_\lambda w(\lambda)A(x,\lambda)B(y,\lambda)
\qquad\text{for all }x,y\in\mathbb R.
$$
*Proof and comment.* The exact CHSH violation $2\sqrt2>2$ contradicts the finite LHV upper bound `chsh_lhv_mixture_bound`. Thus no pre-assigned local patch variables carried across the weave can reproduce shared-strand correlations. $\square$

### 9.5.1 Universal Tsirelson Upper Bound

**Private lemma `sqrt_sum_le_two_sqrt_two`.**
For $x,y\ge0$ with $x+y=4$,
$$
\sqrt x+\sqrt y\le2\sqrt2.
$$
*Proof.* Squaring gives $x + y + 2\sqrt{xy} \le 2(x + y) = 8 = (2\sqrt{2})^2$ via $(\sqrt{x} - \sqrt{y})^2 \ge 0$. $\square$

**Private lemma `abs_dot_le_sqrt`.**
For $a_0^2+a_1^2=1$,
$$
|a_0b_0+a_1b_1|\le\sqrt{b_0^2+b_1^2}.
$$
*Comment.* This is the elementary Cauchy–Schwarz bound in $\mathbb R^2$:
$$
(a_0b_0+a_1b_1)^2\le (a_0^2+a_1^2)(b_0^2+b_1^2).
$$

**Theorem `chsh_strand_tsirelson_bound`.**
For all $\theta_A,\theta_A',\theta_B,\theta_B'\in\mathbb R$,
$$
\left|
\operatorname{CHSH}
\bigl(C;\theta_A,\theta_A',\theta_B,\theta_B'\bigr)
\right|
\le2\sqrt2.
$$
*Proof and comment.* Writing $\hat{u}(\theta) := (\cos\theta, \sin\theta) \in S^1$, we have $C(x,y) = -\cos(x-y) = -\hat{u}(x)\cdot\hat{u}(y)$, so
$$
-\operatorname{CHSH}(C;\theta_A,\theta_A',\theta_B,\theta_B')
= \hat{u}(\theta_A)\cdot\bigl(\hat{u}(\theta_B)+\hat{u}(\theta_B')\bigr)
  + \hat{u}(\theta_A')\cdot\bigl(\hat{u}(\theta_B)-\hat{u}(\theta_B')\bigr).
$$
Applying `abs_dot_le_sqrt` to each term gives $\lvert\operatorname{CHSH}\rvert \le \sqrt{x} + \sqrt{y}$ where $x = \|\hat{u}(\theta_B) + \hat{u}(\theta_B')\|^2$ and $y = \|\hat{u}(\theta_B) - \hat{u}(\theta_B')\|^2$. By the parallelogram identity, $x + y = 2(\|\hat{u}(\theta_B)\|^2 + \|\hat{u}(\theta_B')\|^2) = 2(1 + 1) = 4$, so `sqrt_sum_le_two_sqrt_two` yields $\lvert\operatorname{CHSH}\rvert \le 2\sqrt{2}$ universally—showing that the canonical angles $(0, \pi/2, \pi/4, -\pi/4)$ saturate the Tsirelson bound exactly. $\square$

---

## 9.6 Bundled Propagation-versus-Strand Theorem

**Theorem `wavetime_propagation_vs_strand_nonlocality`.**
The conjunction
$$
\begin{aligned}
&\Bigl[\forall D:\mathbb N,\ 1\le D,\ \forall q_A,q_B,Q_{\mathrm{tot}},\Delta,\\
&\qquad
\operatorname{StrandConserved}(q_A,q_B,Q_{\mathrm{tot}})
\land \Delta\neq0
\implies
\neg\operatorname{StrandConserved}
\bigl(\operatorname{localZeroTickUpdateA}(q_A,q_B,\Delta)_1,\\
&\qquad\qquad\qquad\qquad
\operatorname{localZeroTickUpdateA}(q_A,q_B,\Delta)_2,
Q_{\mathrm{tot}}\bigr)\Bigr]\\
&\land \neg\operatorname{IsProduct}(s_{\mathbb R})\\
&\land
\left(
\left|
\operatorname{CHSH}
\left(C;0,\frac{\pi}{2},\frac{\pi}{4},-\frac{\pi}{4}\right)
\right|
=2\sqrt2
\land
2<2\sqrt2
\right)\\
&\land
\left(
\forall \theta_A,\theta_A',\theta_B,\theta_B',\
\left|\operatorname{CHSH}
(C;\theta_A,\theta_A',\theta_B,\theta_B')\right|
\le2\sqrt2
\right)\\
&\land
\left(
\forall\theta_A,\theta_B,a,\
P_A(\theta_A,\theta_B;a)=\frac12
\right)
\land
\left(
\forall\theta_A,\theta_B,b,\
P_B(\theta_A,\theta_B;b)=\frac12
\right).
\end{aligned}
$$
*Comment.* This single conjunction is the keystone statement of Part 09: **Wavetime simultaneously exhibits local propagative light cones (Paper 1) and genuine zero-tick non-propagative shared-strand action at a distance**, with zero contradiction because the single-endpoint marginals remain strictly $1/2$ (exact no-signaling, often called *peaceful coexistence* in quantum foundations; Shimony, 1984).

Figure 17 illustrates the corresponding formal construction.

---

![](figures/fig17_chsh_nonlocality.pdf)

*Figure 17: Propagative weave locality versus zero-tick shared-strand nonlocality (`WavetimeP2.wavetime_propagation_vs_strand_nonlocality`, `chsh_lhv_mixture_bound`, `chsh_strand_tsirelson_bound`, `werner_swapping_hensen_benchmark`). (a) Schematic contrasting local propagative light cones ($d\le n$ ticks) against a non-propagative shared topological strand connecting patches $A$ and $B$ with exact marginal invariance $1/2$. (b) CHSH parameter $|S_V(\theta)|=V|3\cos\theta-\cos 3\theta|$ for the ideal singlet ($V=1$, peak $2\sqrt{2}$), the noisy Werner swapping benchmark ($V=67/75$, $F=0.92$, peak $2.53$), and the exact Bell threshold ($V=1/\sqrt{2}$, peak $2.00$).*

## 9.7 Double-Slit Complementarity and Delayed-Choice Eraser

The exact same propagative vs. non-propagative split dissolves the popular *"conscious observer / retrocausal particle"* myth surrounding the double-slit experiment and the delayed-choice quantum eraser (Scully and Drühl, 1982; Kim et al., 2000):
- **Between source and screen (propagative):** a knot travels tick by tick through the 3D weave as a wave excitation across *both* slit paths, obeying Paper 1's light cone.
- **Measurement = shared-strand entanglement (no conscious observer):** placing a which-way detector at the slits simply couples the knot's path state to a detector/environment strand,
  $$
  |\Psi\rangle = \frac{1}{\sqrt{2}}\Bigl(|\psi_1\rangle|d_1\rangle + e^{i\varphi}|\psi_2\rangle|d_2\rangle\Bigr),
  $$
  with strand overlap $\langle d_1, d_2\rangle_2 = r e^{i\alpha}$, $r \in [0, 1]$. The knot does not "know it is watched"—its path amplitude becomes locked onto a shared-strand sector

### 9.7.1 Two-Path Shared-Strand Superposition

**Definition `normSq2`.**
For $u:I\to\mathbb C$,
$$
\|u\|_2^2:=|u(0)|^2+|u(1)|^2.
$$

**Definition `inner2`.**
$$
\langle u,v\rangle_2:=\overline{u(0)}\,v(0)+\overline{u(1)}\,v(1).
$$

**Definition `doubleSlitAmplitudeNormSq`.**
For normalized detector-strand states $d_1,d_2:I\to\mathbb C$ and relative slit phase $\varphi$,
$$
\mathcal A(d_1,d_2;\varphi)
:=
\frac{
|d_1(0)+e^{i\varphi}d_2(0)|^2
+
|d_1(1)+e^{i\varphi}d_2(1)|^2
}{4}.
$$

**Definition `doubleSlitProb`.**
$$
P_{\mathrm{slit}}(r,\alpha,\varphi)
:=
\frac{1+r\cos(\varphi+\alpha)}{2}.
$$

**Definition `fringeVisibility`.**
$$
\mathcal V(p_{\max},p_{\min})
:=
\frac{p_{\max}-p_{\min}}{p_{\max}+p_{\min}}.
$$

**Definition `pathDistinguishability`.**
$$
D(r):=\sqrt{1-r^2}.
$$

**Definitions `eraserProbPlus`, `eraserProbMinus`.**
$$
P_+(\varphi):=\frac{1+\cos\varphi}{2},
\qquad
P_-(\varphi):=\frac{1-\cos\varphi}{2}.
$$

**Private lemma `normSq_exp_I_mul`.**
$$
|e^{i\varphi}|^2=1.
$$

**Theorem `doubleSlit_from_strand_superposition`.**
If $\|d_1\|_2^2=\|d_2\|_2^2=1$, then
$$
\mathcal A(d_1,d_2;\varphi)
=
\frac{1+\operatorname{Re}\!\left(e^{i\varphi}\langle d_1,d_2\rangle_2\right)}{2}.
$$
*Proof and comment.* Expanding $\lvert d_1(k) + e^{i\varphi}d_2(k)\rvert^2 = \lvert d_1(k)\rvert^2 + \lvert e^{i\varphi}\rvert^2\lvert d_2(k)\rvert^2 + 2\operatorname{Re}\bigl(d_1(k)\overline{e^{i\varphi}d_2(k)}\bigr)$ for $k = 0, 1$, using `normSq_exp_I_mul` and $\operatorname{Re}(z) = \operatorname{Re}(\bar{z})$, and summing with $\|d_1\|_2^2 = \|d_2\|_2^2 = 1$ gives $\frac{2 + 2\operatorname{Re}(e^{i\varphi}\langle d_1, d_2\rangle_2)}{4}$. Writing $\langle d_1, d_2\rangle_2 = r e^{i\alpha}$ immediately yields $P_{\mathrm{slit}}(r, \alpha, \varphi) = \frac{1 + r\cos(\varphi + \alpha)}{2}$: screen interference is governed *entirely* by the shared-strand overlap. $\square$

**Theorem `doubleSlitProb_bounds`.**
If $0\le r\le1$, then
$$
0\le P_{\mathrm{slit}}(r,\alpha,\varphi)\le1.
$$

**Theorem `doubleSlit_visibility_eq_overlap`.**
$$
\mathcal V\!\left(
P_{\mathrm{slit}}(r,\alpha,-\alpha),
P_{\mathrm{slit}}(r,\alpha,\pi-\alpha)
\right)
=r.
$$
*Comment.* At $\varphi=-\alpha$ the phase is zero and $P=(1+r)/2$; at $\varphi=\pi-\alpha$ the phase is $\pi$ and $P=(1-r)/2$. Their difference over sum is $r/1 = r$.

**Theorem `englert_visibility_distinguishability_duality`.**
For $0\le r\le1$,
$$
\left(
\mathcal V\!\left(
P_{\mathrm{slit}}(r,\alpha,-\alpha),
P_{\mathrm{slit}}(r,\alpha,\pi-\alpha)
\right)
\right)^2
+
\left(\sqrt{1-r^2}\right)^2
=1.
$$
*Comment.* This is the exact **Englert–Greenberger–Yasin duality** $V^2 + D^2 = 1$ (Greenberger and Yasin, 1988; Englert, 1996) derived directly from the detector-strand overlap $r = \lvert\langle d_1, d_2\rangle_2\rvert$.

**Theorem `doubleSlit_wave_vs_particle_limits`.**
For every $\alpha$,
$$
\begin{aligned}
&\left(
\mathcal V(P_{\mathrm{slit}}(1,0,0),P_{\mathrm{slit}}(1,0,\pi))=1
\land D(1)=0
\land \forall\varphi,\
P_{\mathrm{slit}}(1,0,\varphi)=\frac{1+\cos\varphi}{2}
\right)\\
&\land
\left(
\mathcal V(P_{\mathrm{slit}}(0,\alpha,-\alpha),
P_{\mathrm{slit}}(0,\alpha,\pi-\alpha))=0
\land D(0)=1
\land \forall\varphi,\
P_{\mathrm{slit}}(0,\alpha,\varphi)=\frac12
\right).
\end{aligned}
$$
*Comment.* At $r=1$ (no strand tagging / identical detector states), full wave interference survives ($V=1, D=0$); at $r=0$ (orthogonal shared-strand tagging), interference vanishes instantly into the flat particle sum ($V=0, D=1$) without any conscious observer.

### 9.7.2 Delayed-Choice Quantum Eraser

In 4D coordinate spacetime, comparing a slit event at $t_1$ with a distant eraser choice at $t_2 > t_1$ tempts commentators to invoke backward-in-time causation. In 3D weavespace, there is **no time coordinate separating the shared strand's two endpoints**: projecting the partner strand onto the complementary diagonal basis $|\pm\rangle = \frac{1}{\sqrt{2}}(|d_1\rangle \pm |d_2\rangle)$ is simply a **zero-tick, non-propagative spatial correlation update** resolving two complementary fringe sub-ensembles

**Theorem `delayedChoice_eraser_fringe_recovery`.**
$$
\mathcal V(P_+(0),P_+(\pi))=1
\qquad\text{and}\qquad
\mathcal V(P_-(\pi),P_-(0))=1.
$$
*Comment.* Both complementary eraser sectors recover $100\%$ interference visibility ($V = 1$), shifted by $\pi$ relative to each other (peaks of $P_+$ fill troughs of $P_-$ identically).

**Theorem `delayedChoice_unconditional_flat`.**
For every $\varphi$,
$$
\frac12 P_+(\varphi)+\frac12 P_-(\varphi)=\frac12.
$$
*Proof and comment.* $\frac{1}{2}\cdot\frac{1+\cos\varphi}{2} + \frac{1}{2}\cdot\frac{1-\cos\varphi}{2} = \frac{1}{2}$ identically. Marginalizing over the eraser sectors leaves a strictly flat screen distribution: touching the distant partner strand never rewrites raw screen hits and sends no propagative signal—it simply resolves the shared-strand spatial correlation ($+$ vs. $-$ fringes) across arbitrary distance in zero ticks, with zero retrocausality. $\square$

**Theorem `wavetime_doubleSlit_eraser_summary`.**
The conjunction
$$
\begin{aligned}
&\left[
\forall r,\alpha,\ 0\le r\le1
\implies
\left(
\mathcal V(P_{\mathrm{slit}}(r,\alpha,-\alpha),
P_{\mathrm{slit}}(r,\alpha,\pi-\alpha))
\right)^2
+(D(r))^2=1
\right]\\
&\land
\left[
\forall\alpha,\
\left(
\mathcal V(P_{\mathrm{slit}}(1,0,0),P_{\mathrm{slit}}(1,0,\pi))=1
\land D(1)=0
\land \forall\varphi,\
P_{\mathrm{slit}}(1,0,\varphi)=\frac{1+\cos\varphi}{2}
\right)
\right.\\
&\qquad\qquad
\left.
\land
\left(
\mathcal V(P_{\mathrm{slit}}(0,\alpha,-\alpha),
P_{\mathrm{slit}}(0,\alpha,\pi-\alpha))=0
\land D(0)=1
\land \forall\varphi,\
P_{\mathrm{slit}}(0,\alpha,\varphi)=\frac12
\right)
\right]\\
&\land
\left(
\mathcal V(P_+(0),P_+(\pi))=1
\land
\mathcal V(P_-(\pi),P_-(0))=1
\right)\\
&\land
\left(
\forall\varphi,\
\frac12P_+(\varphi)+\frac12P_-(\varphi)=\frac12
\right).
\end{aligned}
$$
This bundles Englert–Greenberger–Yasin duality, the wave/particle limits, delayed-choice eraser fringe recovery, and unconditional flatness into one unified statement.

Figure 18 illustrates shared-strand double-slit complementarity and the delayed-choice eraser fringes recovered without retrocausality.

---

![](figures/fig18_doubleslit_eraser.pdf)

*Figure 18: Shared-strand double-slit duality and delayed-choice eraser (`WavetimeP2.englert_visibility_distinguishability_duality`, `delayedChoice_eraser_fringe_recovery`, `delayedChoice_unconditional_flat`). (a) Complementarity quarter-circle $V^2+D^2=1$ parameterized by strand overlap $r=|\langle d_1|d_2\rangle|$ connecting full-wave ($r=1$) and which-way ($r=0$) limits. (b) Complementary eraser sub-ensemble fringes $P_+(\phi)$ and $P_-(\phi)$ summing unconditionally to the flat distribution $1/2$.*

## 9.8 Noisy Werner Shared-Strand States, Entanglement Swapping, and Reduced Bloch Purity

Real long-distance shared-strand experiments (such as event-ready entanglement swapping between separated spins; Hensen et al., 2015) operate below unit visibility because of depolarizing noise along the strand network. Modeling isotropic noise via the **Werner mixture** (Werner, 1989) extends Sections 9.4–9.5 cleanly from ideal singlets to arbitrary visibility $V \in [0, 1]$, while tracing out endpoint $B$ establishes the exact **reduced single-knot Bloch purity** linking entanglement concurrence directly to vanishing local Bloch vectors (as seen at the origin of the Bloch ball in Dual Life's qubit representation).

**Definitions `wernerProb`, `wernerCorr`, `wernerMarginalA`, `wernerMarginalB`, and `wernerVisibilityOfFidelity`.**
For visibility $V \in \mathbb{R}$, orientation angles $\theta_A, \theta_B \in \mathbb{R}$, outcomes $a, b \in \{\mathrm{false}, \mathrm{true}\}$, and Bell-state fidelity $F \in \mathbb{R}$:
$$
P_V(\theta_A,\theta_B;a,b) := V\,P_{\mathrm{strand}}(\theta_A,\theta_B;a,b) + \frac{1 - V}{4},
$$
$$
E_V(\theta_A,\theta_B) := \sum_{a,b} \sigma(a)\sigma(b)\,P_V(\theta_A,\theta_B;a,b),
\qquad
V(F) := \frac{4F - 1}{3},
$$
with endpoint marginals $P_V^A(\theta_A,\theta_B;a) := \sum_b P_V(\theta_A,\theta_B;a,b)$ and $P_V^B(\theta_A,\theta_B;b) := \sum_a P_V(\theta_A,\theta_B;a,b)$.

**Theorems `wernerProb_nonneg`, `wernerProb_sum_one`, `werner_no_signaling_A`, and `werner_no_signaling_B`.**
For $0 \le V \le 1$, $P_V \ge 0$ everywhere; for all real $V, \theta_A, \theta_B$, $\sum_{a,b} P_V = 1$ and both single-endpoint marginals remain strictly invariant at
$$
P_V^A(\theta_A,\theta_B;a) = \frac{1}{2},
\qquad
P_V^B(\theta_A,\theta_B;b) = \frac{1}{2}.
$$
*Comment.* Depolarizing noise mixes the singlet with uniform white noise ($1/4$), preserving exact no-signaling identically.

**Theorems `wernerCorr_eq_neg_mul_cos`, `werner_chsh_value`, `werner_violates_bell_iff`, and `werner_swapping_hensen_benchmark`.**
For all $V, \theta_A, \theta_B \in \mathbb{R}$,
$$
E_V(\theta_A,\theta_B) = -V\cos(\theta_A - \theta_B),
$$
and at the canonical CHSH angle tuple $(0, \pi/2, \pi/4, -\pi/4)$,
$$
\operatorname{CHSH}(E_V; 0, \pi/2, \pi/4, -\pi/4) = -2\sqrt{2}\,V,
$$
which exceeds the finite-LHV bound $2$ **if and only if**
$$
2 < 2\sqrt{2}\,V \iff \frac{1}{\sqrt{2}} < V.
$$
In particular, at the event-ready entanglement-swapping fidelity $F = 92/100$ (Hensen et al., 2015),
$$
V\!\left(\frac{92}{100}\right) = \frac{67}{75} > \frac{1}{\sqrt{2}} \approx 0.7071,
\qquad
2\sqrt{2}\cdot\frac{67}{75} \approx 2.527 > 2,
$$
confirming strict Bell violation across swapped shared-strand links (cf. Figure 17(b)).

The angle-universal refinements `werner_chsh_factor`, `werner_tsirelson_bound`, `werner_chsh_no_violation_of_le`, and `werner_chsh_violable_iff` sharpen this threshold from the single canonical angle tuple to all real angles. First `werner_chsh_factor` factors visibility out of the CHSH combination, $\operatorname{CHSH}(E_V;\theta_A,\theta_A',\theta_B,\theta_B')=V\,\operatorname{CHSH}(C;\theta_A,\theta_A',\theta_B,\theta_B')$. Then `werner_tsirelson_bound` proves the angle-universal bound $\lvert\operatorname{CHSH}(E_V;\theta_A,\theta_A',\theta_B,\theta_B')\rvert\le 2\sqrt{2}\,V$ for every $V\ge0$ and every angle quadruple; `werner_chsh_no_violation_of_le` proves that no angle quadruple can violate the classical bound $2$ whenever $V\le 1/\sqrt{2}$; and `werner_chsh_violable_iff` proves the converse, namely that some angle quadruple yields $\lvert S\rvert>2$ if and only if $V>1/\sqrt{2}$.

**Definitions `twoKnotNormSq`, `twoKnotDet`, `reducedBlochX`, and `reducedBlochZ`.**
For any real two-knot amplitude matrix $\psi : \{0,1\}^2 \to \mathbb{R}$, define
$$
\|\psi\|^2 := \psi_{00}^2 + \psi_{01}^2 + \psi_{10}^2 + \psi_{11}^2,
\qquad
\det\psi := \psi_{00}\psi_{11} - \psi_{01}\psi_{10},
$$
and the reduced single-knot Bloch components of endpoint $A$ traced over endpoint $B$:
$$
r_x(\psi) := 2(\psi_{00}\psi_{10} + \psi_{01}\psi_{11}),
\qquad
r_z(\psi) := (\psi_{00}^2 + \psi_{01}^2) - (\psi_{10}^2 + \psi_{11}^2).
$$

**Theorems `reducedBloch_purity_identity`, `productState_reducedBloch_pure`, and `singlet_reducedBloch_zero`.**
For every real two-knot state $\psi$,
$$
r_x(\psi)^2 + r_z(\psi)^2 = \|\psi\|^4 - 4\,(\det\psi)^2.
$$
Consequently, every factorizable product state (`isProductState ψ`, where $\det\psi = 0$) lies on the pure surface $r_x^2 + r_z^2 = \|\psi\|^4$, whereas the maximally entangled shared-strand singlet (`singletStateR`) collapses strictly to the center of the Bloch ball:
$$
r_x(\psi_{\mathrm{sing}}) = 0,
\qquad
r_z(\psi_{\mathrm{sing}}) = 0.
$$
*Comment.* Locally at patch $A$ alone, an entangled endpoint exhibits zero directional polarization and maximally mixed marginals ($1/2$); all Bell-violating structure resides exclusively in the joint shared-strand determinant $\det\psi \neq 0$.

---

## 9.9 Formalization Crosswalk, Epistemic Boundaries, and Axiom Audit

### 9.9.1 Declaration Crosswalk and Epistemic Ledger

Table 18 maps all **73 declarations** (**29 public definitions, 41 public theorems, and 3 private helper lemmas**) of `WavetimeP2/Part09.lean` to their formal hypotheses and epistemic status, maintaining the four-category discipline of Paper 1 (Nelson, 2026c, Table 4).

| Group | Qualified Declarations (`WavetimeP2.*`) | Key Hypotheses | Epistemic Status |
| :--- | :--- | :--- | :--- |
| Shared-strand defs | `strandConserved`, `strandUpdateA`, `localZeroTickUpdateA` | None ($\mathbb{Z}$ charge) | Adopted definitions |
| Zero-tick strand theorems | `sharedStrand_zeroTick_update`, `sharedStrand_distance_independent`, `sharedStrand_incompat_with_zeroTick_local` | `strandConserved`; $D \ge 1, \Delta \neq 0$ (last) | Derived theorems |
| Singlet defs | `singletState`, `singletStateR`, `isProductState` | None | Adopted definitions |
| Non-separability theorems | `productState_det_zero`, `singlet_not_productState` | `isProductState ψ` (first) | Derived theorems |
| Distribution & marginal defs | `spinSign`, `strandProb`, `strandCorr`, `strandMarginalB`, `strandMarginalA` | None | Adopted definitions |
| Anti-corr. & no-signaling | `strandProb_nonneg`, `strandProb_sum_one`, `strandCorr_eq_neg_cos`, `strandProb_matched_anticorrelated`, `strand_no_signaling_B`, `strand_no_signaling_A` | None | Derived theorems |
| CHSH def & local bounds | `chshCombo`, `chsh_det_local_bound`, `chsh_lhv_mixture_bound` | $\lvert A_i\rvert, \lvert B_j\rvert \le 1$; finite $\Lambda$, weights | Def + derived theorems |
| Bell violation & no-LHV | `chsh_strand_value`, `chsh_strand_violates_bell`, `strand_not_lhv` | Finite LHV model (`not_lhv`) | Derived theorems |
| Tsirelson bound & helpers | `sqrt_sum_le_two_sqrt_two` (priv.), `abs_dot_le_sqrt` (priv.), `chsh_strand_tsirelson_bound` | $x,y\ge 0, x+y=4$; $a_0^2+a_1^2=1$; none | Priv. lemmas + theorem |
| Bundled nonlocality thm | `wavetime_propagation_vs_strand_nonlocality` | None | Derived theorem |
| Double-slit & eraser defs | `normSq2`, `inner2`, `doubleSlitAmplitudeNormSq`, `doubleSlitProb`, `fringeVisibility`, `pathDistinguishability`, `eraserProbPlus`, `eraserProbMinus` | None | Adopted definitions |
| Superposition & duality | `normSq_exp_I_mul` (priv.), `doubleSlit_from_strand_superposition`, `doubleSlitProb_bounds`, `doubleSlit_visibility_eq_overlap`, `englert_visibility_distinguishability_duality`, `doubleSlit_wave_vs_particle_limits` | $\lVert d_1\rVert_2^2=\lVert d_2\rVert_2^2=1$; $0 \le r \le 1$ | Priv. lemma + theorems |
| Eraser & summary theorems | `delayedChoice_eraser_fringe_recovery`, `delayedChoice_unconditional_flat`, `wavetime_doubleSlit_eraser_summary` | None | Derived theorems |
| Werner & Bloch defs | `wernerProb`, `wernerCorr`, `wernerMarginalA`, `wernerMarginalB`, `wernerVisibilityOfFidelity`, `twoKnotNormSq`, `twoKnotDet`, `reducedBlochX`, `reducedBlochZ` | None | Adopted definitions |
| Werner & Bloch theorems | `wernerProb_nonneg`, `wernerProb_sum_one`, `werner_no_signaling_A`, `werner_no_signaling_B`, `wernerCorr_eq_neg_mul_cos`, `werner_chsh_value`, `werner_violates_bell_iff`, `werner_chsh_factor`, `werner_tsirelson_bound`, `werner_chsh_no_violation_of_le`, `werner_chsh_violable_iff`, `werner_swapping_hensen_benchmark`, `reducedBloch_purity_identity`, `productState_reducedBloch_pure`, `singlet_reducedBloch_zero` | $0\le V\le 1$ (nonneg); `isProductState` (pure); else none | Derived theorems |

*Table 18: Complete crosswalk of all 73 declarations (29 public definitions, 41 public theorems, and 3 private helper lemmas) in `WavetimeP2/Part09.lean`.*

### 9.9.2 Explicit Epistemic Boundaries

1. **Adopted Born-rule probability formulas:** `strandProb`, `wernerProb`, and `doubleSlitAmplitudeNormSq` adopt the standard quantum singlet probability law, isotropic depolarizing Werner mixture, and Born-rule modulus-squared superposition rule. `Part09.lean` rigorously proves non-separability, exact no-signaling, CHSH violation up to Tsirelson, the visibility threshold $V > 1/\sqrt{2}$, reduced Bloch purity, $V^2 + D^2 = 1$ duality, and eraser flatness from those definitions; deriving the Born rule itself from microscopic weave-strand dynamics lies outside `Part09.lean`.
2. **Finite LHV space versus general measure spaces:** `chsh_lhv_mixture_bound` and `strand_not_lhv` quantify over all finite hidden-variable types `[Fintype Λ]`. Extending to arbitrary probability measure spaces $(\Lambda, \Sigma, \mu)$ is an immediate integration corollary resting on the identical pointwise bound `chsh_det_local_bound`.
3. **Correlator-specific Tsirelson bound:** `chsh_strand_tsirelson_bound` proves $\lvert S\rvert \le 2\sqrt{2}$ universally for the shared-strand singlet correlator $C(\theta_A, \theta_B) = -\cos(\theta_A - \theta_B)$ over all real angle quadruples. Proving the operator-theoretic Tsirelson bound for arbitrary Hilbert-space observables $\{A_i, B_j\}$ is standard quantum theory (Tsirelson, 1980).
4. **Two-knot shared strand versus multipartite black-hole recovery:** `Part09.lean` models two-knot entanglement, noisy Werner swapping, and two-path slit complementarity. Multipartite Hawking-radiation recovery after erasing any finite set $S$ of modes is formalized separately in `TailRecovery.lean` (`WavetimeP2.mixedCode_cofinite_recovery`, `WavetimeP2.tailIsometricCode2_cofinite_recovery`).

### 9.9.3 Axiom Audit

The Lean file `WavetimeP2/Part09.lean` closes with **41 explicit `#print axioms` checks** covering every public theorem:
`sharedStrand_zeroTick_update`, `sharedStrand_distance_independent`, `sharedStrand_incompat_with_zeroTick_local`, `productState_det_zero`, `singlet_not_productState`, `strandProb_nonneg`, `strandProb_sum_one`, `strandCorr_eq_neg_cos`, `strandProb_matched_anticorrelated`, `strand_no_signaling_B`, `strand_no_signaling_A`, `chsh_det_local_bound`, `chsh_lhv_mixture_bound`, `chsh_strand_value`, `chsh_strand_violates_bell`, `strand_not_lhv`, `chsh_strand_tsirelson_bound`, `wavetime_propagation_vs_strand_nonlocality`, `doubleSlit_from_strand_superposition`, `doubleSlitProb_bounds`, `doubleSlit_visibility_eq_overlap`, `englert_visibility_distinguishability_duality`, `doubleSlit_wave_vs_particle_limits`, `delayedChoice_eraser_fringe_recovery`, `delayedChoice_unconditional_flat`, `wavetime_doubleSlit_eraser_summary`, `wernerProb_nonneg`, `wernerProb_sum_one`, `werner_no_signaling_A`, `werner_no_signaling_B`, `wernerCorr_eq_neg_mul_cos`, `werner_chsh_value`, `werner_violates_bell_iff`, `werner_chsh_factor`, `werner_tsirelson_bound`, `werner_chsh_no_violation_of_le`, `werner_chsh_violable_iff`, `werner_swapping_hensen_benchmark`, `reducedBloch_purity_identity`, `productState_reducedBloch_pure`, and `singlet_reducedBloch_zero`.

*(The 3 pure-integer strand theorems—`sharedStrand_zeroTick_update`, `sharedStrand_distance_independent`, and `sharedStrand_incompat_with_zeroTick_local`—depend only on `[propext, Quot.sound]`; the remaining 38 theorems depend only on `[propext, Classical.choice, Quot.sound]`. All 3 private helper lemmas are invoked inside those printed theorems and checked transitively.)* Zero `sorry`, `admit`, custom axioms, `native_decide`, `unsafe`, or `partial` appear anywhere in `Part09.lean`.

---

# 10. Cofinite-Tail Interior Recovery, Exponential Radiation Modes, and the Explicit Two-Mode Witness

## 10.1 Motivation, AMPS Fragility, and the Cofinite-Tail Rigidity Principle

In Paper 1 (Nelson, 2026c, §6.3), the black-hole firewall analysis (`WavetimeBH/Part34.lean`) demonstrated that the AMPS monogamy contradiction (Almheiri, Marolf, Polchinski, and Sully, 2013; `Wavetime.amps_monogamy_continuum`, `Wavetime.amps_firewall_rank_continuum`) is avoided when the interior subsystem $A$ is embedded *isometrically* into the radiation space $R = \ell^2(\mathbb{N})$ (`Wavetime.IsometricCode`, `Wavetime.amps_resolved_by_isometric_encoding`; Almheiri, Dong, and Harlow, 2015) rather than residing in a factorized tensor product $\mathcal{H}_A \otimes \mathcal{H}_B \otimes \mathcal{H}_R$. However, the concrete witness used in Paper 1—the canonical delta code `Wavetime.canonicalIsometricCode` with $v_i(k) = \delta_{k,i}$—concentrates *all* interior information on the first $d$ radiation modes $\{0, \dots, d-1\}$. Consequently, erasing even that tiny finite set completely wipes out the logical interior state on the surviving radiation tail

A stronger rigidity principle—sharing the bare structural invariant of **Strong Multiplicity One** in automorphic representation theory (Jacquet and Shalika, 1981)—asks whether an isometric radiation code can allow **unique, explicit recovery of every logical interior state after erasing *any* finite set $S \subset \mathbb{N}$ of radiation modes** (whether 10 modes or a trillion). *Keeping the epistemic boundary sharp:* Strong Multiplicity One itself is a theorem about cuspidal automorphic representations of $\mathrm{GL}_n$ and Rankin–Selberg $L$-functions; here we transfer only the bare finite-erasure uniqueness pattern into complex $\ell^2(\mathbb{N})$ linear algebra and shifted Vandermonde matrices

Alongside Part 05's UV-floored horizon lapse (`WavetimeP2.branchG_uvFloored_pos_everywhere`), Part 06's pure-integer fermionic CAR (`WavetimeP2.integer_CAR_exterior_algebra`), and Part 09's two-knot shared-strand nonlocality (`WavetimeP2.wavetime_propagation_vs_strand_nonlocality`), `TailRecovery.lean` completes Paper 2's quantum-information and horizon-unitarity pillar. Table 19 compares the three radiation codes constructed in this section.

| Code Family | Support in $\mathbb{N}$ | In $\ell^2(\mathbb{N})$? | Exact AMPS Orthonormality? | Survives Arbitrary Finite Erasure $S$? | Explicit Decoder? |
| :--- | :--- | :---: | :---: | :---: | :---: |
| `canonicalCodeVec` ($v_i(k)=\delta_{k,i}$) | Finite ($\{0,\dots,d-1\}$) | Yes | Yes | **No** (wiped by $S = \{0,\dots,d-1\}$) | Fails on $\mathbb{N}\setminus S$ |
| `expTailCode` ($f_i(k)=r_i^k$, $0<r_i<1$) | Infinite (all $k\in\mathbb{N}$) | Yes | No (Cauchy Gram matrix) | **Yes** (any finite $S$) | `expTailDecoder` (shifted Vandermonde) |
| **`tailIsometricCode`** ($\mathrm{lowdinMatrix}\cdot f$) | **Infinite (all $k\in\mathbb{N}$)** | **Yes** | **Yes (`IsometricCode d`)** | **Yes (any finite $S$)** | **`expTailDecoder · T⁻¹`** |
| **`tailIsometricCode2`** ($T_2 f$, $d=2$) | **Infinite (all $k\in\mathbb{N}$)** | **Yes** | **Yes (`IsometricCode 2`)** | **Yes (any finite $S$)** | **`expTailDecoder · T₂⁻¹`** |

*Table 19: Structural comparison of Paper 1's canonical delta code against Paper 2's exponential-tail, general-$d$ Löwdin, and two-mode Gram–Schmidt orthonormalized radiation codes (`WavetimeP2/TailRecovery.lean`).*

The formal counterpart to this section is the Lean 4 module `WavetimeP2/TailRecovery.lean` (**1 structure, 13 public definitions, 30 public theorems, 4 private definitions, and 16 private helper lemmas — 64 declarations in total**, with 24 explicit `#print axioms` checks, zero `sorry`, and strictly standard axioms).

### 10.1.1 Hilbert-Space Notation

Here $\mathcal H=\ell^2(\mathbb N)$ with its standard complex inner product
$$
\langle \psi,\phi\rangle:=\sum_{k=0}^\infty \psi(k)\overline{\phi(k)}.
$$
Notice that this inner product is linear in the first slot and conjugate-linear in the second (matching Lean's `vec i k * star (vec i' k)`). Here $k \in \mathbb{N}$ indexes discrete radiation modes on the three-dimensional weave (emitted tick-by-tick); $\ell^2(\mathbb{N})$ is strictly a discrete mode-amplitude space and introduces no continuous time coordinate. Finite matrix-vector actions on logical row vectors $c = (c_0, \dots, c_{d-1}) \in \mathbb{C}^d$ are written as right multiplication $c W$ (matching Lean's `Matrix.vecMul`, `c ᵥ* W`), with components $(c W)_j = \sum_{i=0}^{d-1} c_i W_{ij}$.

---

## 10.2 Isometric radiation codes

**Structure `IsometricCode`.**
An `IsometricCode` of dimension $d$ consists of vectors
$$
v_0,\dots,v_{d-1}\in\ell^2(\mathbb N)
$$
such that for every $i$,
$$
\sum_{k=0}^\infty |v_i(k)|^2<\infty,
$$
and the family is orthonormal:
$$
\sum_{k=0}^\infty v_i(k)\overline{v_{i'}(k)}
=
\begin{cases}
1,&i=i',\\
0,&i\ne i'.
\end{cases}
$$
Thus $\{v_i\}$ is an isometric embedding of the $d$-level interior Hilbert space $\mathbb{C}^d$ into the continuum radiation space $\ell^2(\mathbb N)$ (matching Paper 1's `Wavetime.IsometricCode`). Orthonormality guarantees exact norm preservation $\|\mathcal{E}_V c\|_{\ell^2}^2 = \sum_{i=0}^{d-1} |c_i|^2$—i.e., unitarity of the interior-to-radiation encoding.

**Definition `encodeRadiation`.**
For a logical amplitude vector $c=(c_i)_{i=0}^{d-1}\in\mathbb C^d$ and code $V$,
$$
(\mathcal E_V c)(k):=\sum_{i=0}^{d-1} c_i\,v_i(k).
$$
This is the radiation profile produced by the interior state $c$.

---

## 10.3 Contrast no-go: the canonical delta code is fragile to finite erasure

We first formalize why a compactly supported isometric code fails cofinite-tail recovery completely.

**Definition `canonicalCodeVec`.**
$$
v^{\mathrm{can}}_{i}(k):=\delta_{k,i_{\mathrm{val}}}
=
\begin{cases}
1,&k=i,\\
0,&k\ne i.
\end{cases}
$$
This is the canonical code $v_i(k)=\delta_{k,i}$ in $\ell^2(\mathbb N)$ (used in Paper 1's `Wavetime.canonicalIsometricCode`).

**Theorem `canonicalCode_erased_by_finite_set`.**
For every $d$ and every logical state $c\in\mathbb C^d$,
$$
k\notin\{0,\dots,d-1\}
\implies
(\mathcal E_{v^{\mathrm{can}}}c)(k)=0.
$$
*Proof and comment.* Whenever $k \ge d$, we have $k \neq i$ for every $i \in \{0, \dots, d-1\}$, so every term in the encoding sum vanishes. Thus erasing the finite set $S=\{0,\dots,d-1\}$ annihilates all interior information on the surviving cofinite tail $\mathbb{N}\setminus S$. $\square$

**Theorem `canonicalCode_not_cofinite_injective`.**
If $d>0$, then there exist a finite set $S\subset\mathbb N$ and distinct states $c_1\ne c_2$ in $\mathbb C^d$ such that
$$
(\mathcal E_{v^{\mathrm{can}}}c_1)(k)
=
(\mathcal E_{v^{\mathrm{can}}}c_2)(k)
\qquad\text{for every }k\notin S.
$$
*Proof and comment.* Taking $S=\{0,\dots,d-1\}$, $c_1=(1,\dots,1)$ and $c_2=(0,\dots,0)$ (which differ at index $0$ since $d > 0$) yields identically $0$ on both sides outside $S$. Thus the canonical delta code fails cofinite-tail injectivity completely: if even the first $d$ early Hawking modes are lost, the interior state is irretrievable. $\square$

---

## 10.4 Exponential-tail modes in $\ell^2(\mathbb N)$

To ensure that *no* finite erasure can remove a logical state's fingerprint, each basis mode must have a non-vanishing tail across arbitrarily high mode numbers $k \in \mathbb{N}$ while remaining square-summable in $\ell^2(\mathbb{N})$. Real geometric progressions $f_i(k) = r_i^k$ with distinct decay rates $0 < r_i < 1$ are the simplest analytic realization.

**Definition `expTailCode`.**
For decay rates $r:\{0,\dots,d-1\}\to\mathbb R$,
$$
f_i(k):=(r_i)^{\,k}\in\mathbb C.
$$

**Theorem `expTailCode_summable_normSq`.**
If $0\le r_i<1$ for all $i$, then for each $i$,
$$
\sum_{k=0}^\infty |f_i(k)|^2=\sum_{k=0}^\infty (r_i^2)^k<\infty.
$$
*Proof and comment.* Since $0 \le r_i < 1$ implies $0 \le r_i^2 < 1$, the geometric series converges to $(1 - r_i^2)^{-1} < \infty$. Hence every exponential-tail mode lies in $\ell^2(\mathbb N)$. $\square$

**Theorem `expTailCode_inner`.**
For $0\le r_i,r_j<1$,
$$
\sum_{k=0}^\infty f_i(k)\overline{f_j(k)}
=
\frac{1}{1-r_i r_j},
$$
viewed as a real scalar embedded in $\mathbb C$.
*Comment.* The complex conjugation is trivial because the modes are real; the sum is a geometric series with ratio $r_i r_j\in[0,1)$. Notice that the Gram matrix $G_{ij} := \langle f_i, f_j\rangle = (1 - r_i r_j)^{-1}$ is a classical **Cauchy matrix** whenever the rates $r_i \in (0, 1)$ are distinct.

**Definition `cauchyGram`.** For $r:\mathrm{Fin}\,d\to\mathbb R$, define
$$
G_{ij}:=(\mathrm{cauchyGram}\ r)_{ij}=(1-r_i r_j)^{-1}.
$$

**Theorem `cauchyGram_quadForm_eq_tsum`.** For $0\le r_i<1$ and every $c:\mathrm{Fin}\,d\to\mathbb R$,
$$
\sum_{i,j} c_i c_j G_{ij}
=
\sum_{k=0}^{\infty}\left(\sum_i c_i r_i^k\right)^2,
\qquad
\operatorname{Summable}\Bigl(k\mapsto\Bigl(\sum_i c_i r_i^k\Bigr)^2\Bigr).
$$
Thus the quadratic form is the squared $\ell^2(\mathbb N)$ norm of the exponential combination.

**Theorem `cauchyGram_posDef`.** If $0<r_i<1$, the rates are pairwise distinct, and $c\neq 0$, then
$$
\sum_{i,j} c_i c_j G_{ij}>0.
$$
The proof identifies the quadratic form with a nonnegative `tsum`; if it vanished, every coefficient term $(\sum_i c_i r_i^k)^2$ would vanish, and cofinite-tail injectivity at $S=\varnothing$ would force $c=0$, a contradiction.

**Theorems `cauchyGram_mulVec_ne_zero`, `cauchyGram_det_ne_zero`, `cauchyGram_det_isUnit`, and `expTailCode_linearIndependent`.** Consequently the Gram matrix has trivial kernel, $(\mathrm{cauchyGram}\ r).d\!\neq 0$ with unit determinant, and the exponential-tail modes are linearly independent over $\mathbb C$ in $\ell^2(\mathbb N)$ for every finite dimension $d$. Section 10.8 upgrades this positive-definite Cauchy Gram construction to an explicit arbitrary-$d$ Löwdin orthonormal code (`tailIsometricCode`), with the $d=2$ Gram–Schmidt code retained as a computational witness.

Figure 19 compares the mode weights of the canonical delta code with the cofinite-tail isometric construction that survives arbitrary finite erasures.

---

![](figures/fig19_tail_codes_compare.pdf)

*Figure 19: Canonical delta code fragility versus cofinite-tail isometric encoding (`WavetimeP2.canonicalCode_erased_by_finite_set`, `tailIsometricCode2_cofinite_recovery`). (a) Mode weights $|v_i(k)|^2$ contrasting Paper 1's finite-support delta code against `tailIsometricCode2`'s infinite-support orthonormal modes ($r_0=1/2$, $r_1=1/3$). (b) Encoding-erasure-decoding pipeline showing exact logical recovery from any surviving consecutive window $\{M,M+1\}$ outside an arbitrary finite erased set $S$.*

## 10.5 Shifted Vandermonde nonsingularity

Sampling the $d$ exponential-tail modes on *any* consecutive $d$-mode window $\{M, M+1, \dots, M+d-1\}$ far out in the tail yields a row-scaled Vandermonde matrix whose determinant never vanishes.

**Definition `shiftedVandermonde`.**
For $M\in\mathbb N$, let $W_r(M)$ be the $d\times d$ complex matrix
$$
W_r(M)_{ij}:=(r_i)^{M+j},\qquad i,j\in\{0,\dots,d-1\}.
$$
This is the restriction matrix of the exponential-tail modes to the consecutive window $M,M+1,\dots,M+d-1$.

**Theorem `shiftedVandermonde_eq_diag_mul_vandermonde`.**
$$
W_r(M)
=
\operatorname{diag}\bigl(r_0^M,\dots,r_{d-1}^M\bigr)\,V(r),
$$
where $V(r)_{ij}=r_i^j$ is the ordinary Vandermonde matrix.
*Proof.* Direct entrywise factorization: $r_i^{M+j} = r_i^M \cdot r_i^j$. $\square$

**Theorem `shiftedVandermonde_det`.**
$$
\det W_r(M)
=
\left(\prod_{i=0}^{d-1} r_i^M\right)\det V(r).
$$
*Proof.* Multiplicativity of the determinant (`Matrix.det_mul`) together with `Matrix.det_diagonal`. $\square$

**Theorem `shiftedVandermonde_det_ne_zero`.**
If every $r_i\ne0$ and the map $i\mapsto r_i$ is injective, then for every $M\in\mathbb N$,
$$
\det W_r(M)\ne0.
$$
*Proof and comment.* Each diagonal factor $r_i^M$ is nonzero (since $r_i \neq 0$), and the classical Vandermonde determinant $\det V(r) = \prod_{0\le i < j < d}(r_j - r_i)$ is a nonzero product of pairwise differences (since $r$ is injective). Crucially, although the scaling factor $\prod_i r_i^M$ decays exponentially as $M \to \infty$, it remains *strictly nonzero* for every finite shift $M \in \mathbb{N}$. $\square$

---

## 10.6 Cofinite-tail recovery and uniqueness

Given *any* finite erased set $S \subset \mathbb{N}$, choosing the first window strictly past $\max(S)$ produces an explicit algebraic decoder that reads only $d$ surviving tail modes and reconstructs $c \in \mathbb{C}^d$ identically.

**Definition `tailStart`.**
$$
\operatorname{tailStart}(S):=\max(S)+1
$$
(with the Lean `Finset.sup id` convention for a finite set $S$; note that for the empty set $S = \emptyset$, Lean gives $\sup_{\emptyset}\mathrm{id} = 0$, so $\operatorname{tailStart}(\emptyset) = 1$, which still lies safely outside $\emptyset$).

**Theorem `tailStart_not_mem`.**
For every finite $S\subset\mathbb N$ and every $j\in\mathbb N$,
$$
\operatorname{tailStart}(S)+j\notin S.
$$
*Proof.* If $\operatorname{tailStart}(S) + j \in S$, then $\max(S) + 1 + j \le \max(S)$, impossible. $\square$

**Definition `expTailDecoder`.**
Let $\psi:\mathbb N\to\mathbb C$ be a radiation profile and let $S\subset\mathbb N$ be finite. Define the row vector of window samples
$$
\bigl(\psi(\operatorname{tailStart}(S)+0),\dots,\psi(\operatorname{tailStart}(S)+d-1)\bigr)
$$
and the explicit decoder
$$
\mathcal D_{r,S}(\psi)
:=
\bigl(\psi(\operatorname{tailStart}(S)+j)\bigr)_{j=0}^{d-1}
\,
W_r\bigl(\operatorname{tailStart}(S)\bigr)^{-1}.
$$

**Theorem `expTail_cofinite_recovery`.**
Assume $r_i\ne0$ for all $i$ and $r$ is injective. For every finite $S\subset\mathbb N$ and every $c\in\mathbb C^d$,
$$
\mathcal D_{r,S}\bigl(\mathcal E_{f}c\bigr)=c.
$$
*Proof and comment.* Letting $M := \operatorname{tailStart}(S)$, the window sample vector is
$$
(\mathcal{E}_f c)(M + j) = \sum_{i=0}^{d-1} c_i\,r_i^{M+j} = \bigl(c\,W_r(M)\bigr)_j.
$$
By `shiftedVandermonde_det_ne_zero`, $W_r(M)$ is invertible over $\mathbb{C}$, so right-multiplying by $W_r(M)^{-1}$ cancels $W_r(M)$ identically and returns $c$. The decoder reads *only* the $d$ surviving modes immediately after the largest erased index. $\square$

**Theorem `expTail_cofinite_injective`.**
Under the same assumptions, if two logical states $c_1,c_2$ produce identical radiation profiles outside $S$,
$$
(\mathcal E_f c_1)(k)=(\mathcal E_f c_2)(k)
\qquad\forall k\notin S,
$$
then $c_1=c_2$.
*Proof and comment.* By `tailStart_not_mem`, all $d$ window indices $\operatorname{tailStart}(S) + j$ lie outside $S$, so the two profiles produce the identical window vector and applying `expTailDecoder r S` yields $c_1 = c_2$ via `expTail_cofinite_recovery`. This is the constructive Strong Multiplicity One statement for exponential-tail codes. $\square$

---

## 10.7 Invariance under invertible linear mixing

Raw exponential modes $\{f_i\}$ are not orthogonal in $\ell^2(\mathbb{N})$. Fortunately, cofinite-tail recovery is completely invariant under *any* invertible linear mixing $g = T f$ ($T \in \mathrm{GL}_d(\mathbb{C})$)—so we can apply Gram–Schmidt orthonormalization to build an exact AMPS `IsometricCode d` while keeping finite-erasure recoverability completely intact

**Definition `mixedExpTailCode`.**
For a $d\times d$ complex matrix $T$ (such as a Gram–Schmidt orthonormalization),
$$
g_i(k):=\sum_{m=0}^{d-1} T_{im}\,f_m(k).
$$
Thus $g=Tf$ as vectors of mode profiles.

**Theorem `encodeRadiation_mixed`.**
For every $c\in\mathbb C^d$ and $k\in\mathbb N$,
$$
(\mathcal E_g c)(k)
=
(\mathcal E_f(cT))(k),
$$
where $cT$ denotes the row-vector product with components $(cT)_m=\sum_i c_iT_{im}$.
*Proof.* Expand the double sum and exchange the order of summation (`Finset.sum_comm`):
$$
\sum_{i=0}^{d-1} c_i \sum_{m=0}^{d-1} T_{im} f_m(k)
= \sum_{m=0}^{d-1} \left(\sum_{i=0}^{d-1} c_i T_{im}\right) f_m(k)
= \bigl(\mathcal{E}_f(cT)\bigr)(k).
$$
$\square$

**Theorem `mixedCode_cofinite_recovery`.**
If $T$ is invertible, then for every finite $S$ and every $c\in\mathbb C^d$,
$$
\mathcal D_{r,S}\bigl(\mathcal E_g c\bigr)\,T^{-1}=c.
$$
*Proof.* By `encodeRadiation_mixed` and `expTail_cofinite_recovery`, $\mathcal{D}_{r,S}(\mathcal{E}_g c) = \mathcal{D}_{r,S}(\mathcal{E}_f(cT)) = cT$; right-multiplying by $T^{-1}$ recovers $c$ identically. $\square$

**Theorem `mixedCode_cofinite_injective`.**
If $T$ is invertible and two states agree outside $S$ after encoding through $g=Tf$, then $c_1=c_2$.
*Comment.* Invertible linear mixing preserves cofinite-tail unique recovery; in particular, orthonormalizing the exponential-tail family into an `IsometricCode` does not destroy recoverability.

---

## 10.8 Arbitrary-dimensional Löwdin orthonormalization and the two-mode witness

The general-$d$ Gram structure is realized by a real positive-definite Löwdin inverse square root. `cauchyGram_isHermitian` proves that the real Cauchy Gram matrix is Hermitian, and `cauchyGram_posDef_matrix` packages the strict quadratic-form positivity of `cauchyGram_posDef` as matrix positive-definiteness. The private construction `lowdinOfHermitian` and its factorization `lowdinOfHermitian_gram` produce a real square root whose Gram product is the identity; specializing to the Cauchy Gram matrix yields the public matrix `lowdinMatrix` together with `lowdinMatrix_orthonormal_gram`,
$$
T G T^T = 1,
\qquad T := \operatorname{lowdinMatrix}(r),
$$
and `lowdinMatrix_det_isUnit`, proving that $T$ is invertible. Applying this matrix to the exponential-tail modes defines `tailIsometricCode`, which is a proved `IsometricCode d` for every finite $d$ and every injective rate map $r$ with $0<r_i<1$. The general-$d$ recovery and uniqueness results `tailIsometricCode_cofinite_recovery` and `tailIsometricCode_cofinite_injective` show that any finite erasure $S$ is repaired by the shifted Vandermonde decoder followed by $T^{-1}$. The explicit two-mode Gram–Schmidt code `tailIsometricCode2` below remains as a self-contained computational witness to the same construction.

### 10.8.1 Explicit two-mode specialization

We also construct an explicit, fully verified `IsometricCode 2` using the distinct decay rates $r_0 = 1/2$ and $r_1 = 1/3$.

**Definition `tailRates2`.**
On $i\in\{0,1\}$,
$$
r_0:=\frac12,\qquad r_1:=\frac13.
$$
*Exact Gram–Schmidt calculation.* By `expTailCode_inner`, the $2\times 2$ Cauchy Gram matrix is
$$
G = \begin{pmatrix} (1 - 1/4)^{-1} & (1 - 1/6)^{-1} \\ (1 - 1/6)^{-1} & (1 - 1/9)^{-1} \end{pmatrix}
  = \begin{pmatrix} 4/3 & 6/5 \\ 6/5 & 9/8 \end{pmatrix},
\qquad \det G = \frac{3}{2} - \frac{36}{25} = \frac{3}{50} > 0.
$$
Normalizing $f_0$ gives $v_0 = \frac{\sqrt{3}}{2} f_0$. Subtracting its projection from $f_1$ gives $u_1 = f_1 - \frac{6/5}{4/3}f_0 = f_1 - \frac{9}{10}f_0$, with squared norm
$$
\|u_1\|^2 = \frac{9}{8} - \left(\frac{9}{10}\right)^2\left(\frac{4}{3}\right)
= \frac{9}{8} - \frac{27}{25}
= \frac{9}{200},
\qquad \|u_1\|^{-1} = \frac{10\sqrt{2}}{3}.
$$
Hence $v_1 = \frac{10\sqrt{2}}{3}\bigl(f_1 - \frac{9}{10}f_0\bigr) = -3\sqrt{2}\,f_0 + \frac{10\sqrt{2}}{3}f_1$, satisfying $T_2 G T_2^T = I_2$ identically

**Definition `gramSchmidt2`.**
The triangular orthonormalization matrix is
$$
T_2:=
\begin{pmatrix}
\dfrac{\sqrt3}{2} & 0\\[8pt]
-3\sqrt2 & \dfrac{10\sqrt2}{3}
\end{pmatrix}.
$$

**Theorem `gramSchmidt2_det_isUnit`.**
The determinant of $T_2$ is nonzero (indeed $\det T_2=\frac{5\sqrt6}{3}$), so $T_2$ is invertible.

**Theorem `tailRates2_ne_zero`.**
$$
r_0\ne0,\qquad r_1\ne0.
$$

**Theorem `tailRates2_injective`.**
$$
r_0\ne r_1.
$$

**Private definition `gramSchmidt2Real`.**
The real entries of $T_2$ are
$$
(T_2^{\mathbb R})_{00}=\frac{\sqrt3}{2},\quad
(T_2^{\mathbb R})_{01}=0,\quad
(T_2^{\mathbb R})_{10}=-3\sqrt2,\quad
(T_2^{\mathbb R})_{11}=\frac{10\sqrt2}{3}.
$$

**Private definition `tailReal2`.**
$$
\operatorname{tailReal2}_i(k)
:=
\sum_{m=0}^1 (T_2^{\mathbb R})_{im}\,(r_m)^k.
$$

**Private lemma `mixedExpTail2_eq_ofReal`.**
$$
\operatorname{mixedExpTailCode}(T_2,r)_i(k)
=
\bigl(\operatorname{tailReal2}_i(k)\bigr)_{\mathbb C\in}.
$$
*(Here the subscript denotes the canonical real-to-complex coercion $\mathbb{R} \hookrightarrow \mathbb{C}$.)* Thus the complex orthonormalized modes are purely real-valued.

**Private lemmas `summable_real_geom_pair`, `tsum_real_geom_pair`.**
For $a,b\in\{0,1\}$,
$$
\sum_{k=0}^\infty (r_a r_b)^k
=
\frac{1}{1-r_a r_b}
$$
is absolutely summable (with ratios $1/4, 1/6, 1/6, 1/9 \in (0, 1)$).

**Private lemma `tailReal2_prod_expand`.**
$$
\operatorname{tailReal2}_i(k)\operatorname{tailReal2}_j(k)
=
\sum_{a=0}^1\sum_{b=0}^1
(T_2^{\mathbb R})_{ia}(T_2^{\mathbb R})_{jb}
(r_a r_b)^k.
$$

**Private lemma `tailReal2_summable_prod`.**
The sequence $k\mapsto\operatorname{tailReal2}_i(k)\operatorname{tailReal2}_j(k)$ is summable.

**Private lemma `tailReal2_tsum_prod`.**
$$
\sum_{k=0}^\infty
\operatorname{tailReal2}_i(k)\operatorname{tailReal2}_j(k)
=
\begin{cases}
1,&i=j,\\
0,&i\ne j.
\end{cases}
$$
*Comment.* Exchanging the infinite series with the finite $2 \times 2$ double sum and substituting `tsum_real_geom_pair` evaluates $(T_2 G T_2^T)_{ij} = \delta_{ij}$ using $(\sqrt{3})^2 = 3$ and $(\sqrt{2})^2 = 2$.

**Definition `tailIsometricCode2`.**
The explicit two-mode `IsometricCode 2` has code vectors
$$
v_i(k):=\operatorname{mixedExpTailCode}(T_2,r)_i(k),
\qquad i\in\{0,1\}.
$$
It satisfies both square summability (`tailReal2_summable_prod`) and exact orthonormality (`tailReal2_tsum_prod`).

**Theorem `tailIsometricCode2_cofinite_recovery`.**
For every finite $S\subset\mathbb N$ and every $c\in\mathbb C^2$,
$$
\mathcal D_{r,S}\bigl(\mathcal E_{v}c\bigr)T_2^{-1}=c.
$$
*Comment.* This is the headline combined AMPS-isometric + cofinite-tail recovery witness: `tailIsometricCode2` simultaneously satisfies Paper 1's isometric-encoding resolution of AMPS monogamy AND explicitly recovers every logical interior qubit from the surviving tail after erasing *any* finite set $S$ of Hawking radiation modes

**Theorem `tailIsometricCode2_cofinite_injective`.**
For every finite $S\subset\mathbb N$, if $c_1,c_2\in\mathbb C^2$ agree after encoding through $v$ on all $k\notin S$, then
$$
c_1=c_2.
$$

Figure 20 displays the shifted Vandermonde conditioning and deep-tail decoder that make the cofinite recovery explicit.

---

![](figures/fig20_vandermonde_conditioning.pdf)

*Figure 20: Shifted Vandermonde nonsingularity and deep-tail decoding (`WavetimeP2.shiftedVandermonde_det_ne_zero`, `tailIsometricCode2_cofinite_injective`). (a) Log-magnitude of the shifted Vandermonde determinant $\log_{10}|\det V_M(r_0,r_1)|$ versus window index $M$ for three rate pairs, strictly nonzero for all $M\in\mathbb{N}$. (b) Floating-point (FP64) reconstruction error $\|c_{\mathrm{rec}}-c\|_2$ across deep tail windows $M=0,\dots,16$ (exact zero algebraically over $\mathbb{C}$).*

## 10.9 Formalization Crosswalk, Epistemic Boundaries, and Axiom Audit

### 10.9.1 Declaration Crosswalk and Epistemic Ledger

Table 20 maps all **64 declarations** (**1 structure, 13 public definitions, 30 public theorems, 4 private definitions, and 16 private helper lemmas**) of `WavetimeP2/TailRecovery.lean` to their formal hypotheses and epistemic status, maintaining the four-category discipline of Paper 1 (Nelson, 2026c, Table 4).

| Group | Qualified Declarations (`WavetimeP2.*`) | Key Hypotheses | Epistemic Status |
| :--- | :--- | :--- | :--- |
| Isometric code core | `IsometricCode`, `encodeRadiation` | `d : ℕ` | Structure + definition |
| Canonical no-go | `canonicalCodeVec`, `canonicalCode_erased_by_finite_set`, `canonicalCode_not_cofinite_injective` | $d > 0$ (`not_inj`) | Def + derived theorems |
| Exponential-tail modes | `expTailCode`, `expTailCode_summable_normSq`, `expTailCode_inner` | $0 \le r_i < 1$ | Def + derived theorems |
| Cauchy Gram & independence | `cauchyGram`, `cauchyGram_quadForm_eq_tsum`, `cauchyGram_posDef`, `cauchyGram_isHermitian`, `cauchyGram_posDef_matrix`, `cauchyGram_mulVec_ne_zero`, `cauchyGram_det_ne_zero`, `cauchyGram_det_isUnit`, `expTailCode_linearIndependent` | $0<r_i<1$, `r` injective (`posDef`); otherwise stated | Def + derived theorems |
| Private Cauchy Gram helpers | `cauchyGram_term_summable`, `sumSquare_summable`, `sum_finset_tsum_swap` | None | Private helper lemmas |
| Löwdin Gram & general-$d$ code | `lowdinMatrix`, `lowdinMatrix_orthonormal_gram`, `lowdinMatrix_det_isUnit`, `tailIsometricCode`, `tailIsometricCode_cofinite_recovery`, `tailIsometricCode_cofinite_injective` | $0<r_i<1$, `r` injective | Defs + derived theorems |
| Private Löwdin and complex-sum helpers | `lowdinOfHermitian`, `lowdinOfHermitian_gram`, `lowdinReal`, `lowdinReal_gram`, `sum_finset_tsum_swap_complex`, `expTailCode_product_summable`, `mixedExpTailCode_product_summable`, `mixedExpTailCode_inner_eq`, `lowdinMatrix_gram_entry` | Integrable geometric tails; $0\le r_i<1$ | Private defs + lemmas |
| Shifted Vandermonde | `shiftedVandermonde`, `shiftedVandermonde_eq_diag_mul_vandermonde`, `shiftedVandermonde_det`, `shiftedVandermonde_det_ne_zero` | $r_i \neq 0$, `r` injective (`ne_zero`) | Def + derived theorems |
| Cofinite-tail decoder | `tailStart`, `tailStart_not_mem`, `expTailDecoder`, `expTail_cofinite_recovery`, `expTail_cofinite_injective` | Finite $S$; $r_i \neq 0$, `r` inj. | Defs + derived theorems |
| Linear-mixing invariance | `mixedExpTailCode`, `encodeRadiation_mixed`, `mixedCode_cofinite_recovery`, `mixedCode_cofinite_injective` | `IsUnit T.det`; $r_i \neq 0$, `r` inj. | Def + derived theorems |
| 2-mode witness setup | `tailRates2`, `gramSchmidt2`, `gramSchmidt2_det_isUnit`, `tailRates2_ne_zero`, `tailRates2_injective` | None | Defs + derived theorems |
| Private real helpers | `gramSchmidt2Real`, `tailReal2`, `mixedExpTail2_eq_ofReal`, `summable_real_geom_pair`, `tsum_real_geom_pair`, `tailReal2_prod_expand`, `tailReal2_summable_prod`, `tailReal2_tsum_prod` | None | Private defs + lemmas |
| Explicit witness & recovery | `tailIsometricCode2`, `tailIsometricCode2_cofinite_recovery`, `tailIsometricCode2_cofinite_injective` | Finite $S \subset \mathbb{N}$ | Def + derived theorems |

*Table 20: Complete crosswalk of all 64 declarations (1 structure, 13 public definitions, 30 public theorems, 4 private definitions, and 16 private helper lemmas) in `WavetimeP2/TailRecovery.lean`.*

### 10.9.2 Explicit Epistemic Boundaries

1. **Exact algebraic recovery versus exponential noise/decoding sensitivity:** Although $\det W_r(M) \neq 0$ guarantees exact *algebraic* recovery for every finite shift $M$, signal amplitudes decay as $r_i^M$ and the condition number of $W_r(M)^{-1}$ grows exponentially with $M$. In physical black-hole evaporation, extracting interior information purely from deep high-index (late-tick) Hawking tails is therefore exponentially fragile to noise—consistent with Hayden–Preskill scrambling and Harlow–Hayden decoding complexity (Hayden and Preskill, 2007; Harlow and Hayden, 2013; Page, 1993).
2. **Conceptual analogy to Strong Multiplicity One:** Strong Multiplicity One in the Langlands program (Jacquet and Shalika, 1981) governs cuspidal automorphic representations of $\mathrm{GL}_n$ and Rankin–Selberg $L$-functions. `TailRecovery.lean` makes no claim about automorphic forms; it formalizes solely the shared bare structural invariant (cofinite-tail uniqueness after discarding any finite set of local modes) within elementary $\ell^2(\mathbb{N})$ linear algebra.
3. **Arbitrary-$d$ Löwdin orthonormal code versus dynamical selection:** The general mixing-invariance recovery theorems (`mixedCode_cofinite_recovery`, `mixedCode_cofinite_injective`) hold for *arbitrary* finite dimension $d \in \mathbb{N}$ and any invertible matrix $T \in \mathrm{GL}_d(\mathbb{C})$. Positive-definiteness of the Cauchy Gram matrix, its nonsingularity and unit determinant, and linear independence of the exponential-tail modes are proved for every finite $d$ (`cauchyGram_posDef`, `cauchyGram_mulVec_ne_zero`, `cauchyGram_det_ne_zero`, `cauchyGram_det_isUnit`, `expTailCode_linearIndependent`). Moreover, `cauchyGram_isHermitian`, `cauchyGram_posDef_matrix`, `lowdinMatrix_orthonormal_gram`, and `lowdinMatrix_det_isUnit` supply an explicit real Löwdin orthonormalization matrix, so `tailIsometricCode` is a proved arbitrary-$d$ `IsometricCode` whose cofinite-tail recovery and uniqueness are established by `tailIsometricCode_cofinite_recovery` and `tailIsometricCode_cofinite_injective`; `tailIsometricCode2` remains the explicit $d=2$ computational cross-check. What remains open is the microscopic evaporation dynamics that select exponential-tail isometric codes during black-hole radiation.
4. **Finite versus infinite erasure:** Recovery requires the erased set $S \subset \mathbb{N}$ to be *finite* (`Finset ℕ`), ensuring that a consecutive $d$-mode tail window $\{M, \dots, M+d-1\}$ survives. Erasing an infinite set lacking any consecutive $d$-mode block lies outside the theorem hypotheses.

### 10.9.3 Axiom Audit

The Lean file `WavetimeP2/TailRecovery.lean` closes with **24 explicit `#print axioms` checks**:
`canonicalCode_erased_by_finite_set`, `canonicalCode_not_cofinite_injective`, `expTailCode_summable_normSq`, `expTailCode_inner`, `cauchyGram_quadForm_eq_tsum`, `cauchyGram_posDef`, `cauchyGram_mulVec_ne_zero`, `cauchyGram_det_ne_zero`, `cauchyGram_det_isUnit`, `cauchyGram_isHermitian`, `cauchyGram_posDef_matrix`, `lowdinMatrix_orthonormal_gram`, `lowdinMatrix_det_isUnit`, `tailIsometricCode_cofinite_recovery`, `tailIsometricCode_cofinite_injective`, `expTailCode_linearIndependent`, `shiftedVandermonde_det`, `shiftedVandermonde_det_ne_zero`, `expTail_cofinite_recovery`, `expTail_cofinite_injective`, `mixedCode_cofinite_recovery`, `mixedCode_cofinite_injective`, `tailIsometricCode2_cofinite_recovery`, and `tailIsometricCode2_cofinite_injective`.

*(The 6 auxiliary public theorems—`shiftedVandermonde_eq_diag_mul_vandermonde`, `tailStart_not_mem`, `encodeRadiation_mixed`, `gramSchmidt2_det_isUnit`, `tailRates2_ne_zero`, and `tailRates2_injective`—and all private declarations are invoked inside those printed theorems or their stated dependencies and checked transitively.)* Zero `sorry`, `admit`, custom axioms, `native_decide`, `unsafe`, or `partial` appear anywhere in `TailRecovery.lean`, and all printed theorems depend strictly on `[propext, Classical.choice, Quot.sound]`.

---

# Conclusion

## Synthesis: a unified three-dimensional weave architecture

Across ten self-contained Lean 4 modules (`WavetimeP2`), this paper advances the Wavetime programme from Paper 1's kinematic baseline (Nelson, 2026c) into a coherent three-dimensional dynamical, topological, and quantum-nonlocal mathematical framework—without ever introducing time as a fourth coordinate dimension. The results organize into four interlocking pillars:

1. **Three-dimensional vacuum, ADM dynamics, heat-kernel, and synthetic curvature (Sections 1–3).** In the static vacuum sector, the unique three-dimensional conformal exponent collapses the Lichnerowicz and tick-Laplacian constraints to linear Laplace equations ($\Delta\psi = 0$, $\Delta(\psi\tau) = 0$), deriving Schwarzschild Branch G from two harmonic fields while proving that $\ell = 1$ dipoles and symmetric Brill–Lindquist monopole mitosis ($\ell = 0 \to \ell = 2$) force the weave out of conformal flatness. Extending to full ADM variations recovers the Hamiltonian and momentum constraints, FRW and spin-2 TT wave actions, and exact three-dimensional Seeley–DeWitt heat-kernel coefficients ($a_0 = 1$, $a_1 = R^{(3)}/6$, $a_2 = R^{(3)\,2}/72$) on $S^3(r)$. At the discrete scale, optical tick transport connects directly to Gray–Vanhecke ball-volume defects, the exact 12-neighbour AB hexagonal shell ($4\delta_{ij}$), and primal–dual Ollivier–Ricci curvature on both unweighted and tick-weighted finite graphs.
2. **Multipole mitosis, shear backreaction, and UV-floored horizons (Sections 4–5).** Variational monopole and multipole mitosis enforces a strictly positive wave-speed floor and derives the containment equation of state $w_{\mathrm{eff}} = -1 + \delta/3$, while Buchert patch averaging with anisotropic shear proves that apparent macroscopic acceleration requires $3\operatorname{Var}_V(H) > \langle\sigma^2\rangle_V$. In the strong-field sector, UV-floored Branch G retains a strictly positive horizon lapse $\tau(1, \varepsilon) = \varepsilon/(2+\varepsilon)$ and matches Schwarzschild outside the horizon; finite-cutoff static tidal Love matching isolates a nonvanishing decaying coefficient (`tidalDecayingCoeff`); anisotropic birefringence tracks $\alpha_\ell/\alpha_0$ linearly with $C_\ell^{\beta\beta} = \alpha_\ell^2/4$; and Clausius–Raychaudhuri balance with explicit shear dissipation recovers $R_{kk} = 8\pi G T_{kk}$.
3. **Pure-integer fermionic algebra, twisted-torus weavespace topology, and initial-data bridges (Sections 6–8).** Without continuum fields or coordinate time, left exterior multiplication and interior contraction over $\mathbb{Z}$ realize exact fermionic canonical anticommutation relations and Pauli exclusion on any finite weave. Closed-weave neutrality forbids static matter-filled flat weaves, while integer $\mathrm{SL}_2(\mathbb{Z})$ monodromy, cyclotomic twist norms, and the explicit weavespace filter isolate the chiral sixth-turn twisted hexagonal 3-torus $E_5$ as the unique torsion-free single-cycle survivor ($H_1(E_5;\mathbb{Z}) \cong \mathbb{Z}$, $\det(R_{E_5}-I)=1$). Crucially, $E_5$ closes the exact AB hexagonal $6_3$ screw lattice of Nelson (2026a) and imposes off-diagonal CMB multipole selection $\Delta m \equiv 0 \pmod 6$ (versus $\pmod 3$ for $E_4$), complemented by divergence-free Bowen–York $\ell=1$ spin data, Bianchi-I Kasner shear evolution, dipole routing/mitosis halting, and the discrete-to-continuum harmonic limit (`discrete_harmonic_bridge_tendsto`).
4. **Non-propagative shared-strand nonlocality and cofinite-tail recovery (Sections 9–10).** Separating propagative tick evolution from non-propagative zero-tick shared-strand updates resolves the apparent conflict between finite weave light cones and quantum entanglement: two-knot singlet states violate the finite-LHV CHSH bound ($2 < 2\sqrt{2}$) up to the universal Tsirelson bound while keeping all local marginals identically equal to $1/2$. The same shared-strand coupling yields Englert–Greenberger–Yasin duality $V^2 + D^2 = 1$ and delayed-choice quantum-eraser fringe recovery without retrocausality or superluminal propagation. Finally, shifted Vandermonde inversion and Gram–Schmidt orthonormalization construct an explicit $\ell^2(\mathbb{N})$ isometric radiation code (`tailIsometricCode2`) that resolves AMPS monogamy while surviving arbitrary finite radiation-mode erasures—closing the fragility of Paper 1's canonical delta code.

## Falsifiable empirical discriminators

Paper 2 pairs its formal theorems with six concrete observational and structural discriminators separating the three-dimensional weave framework from rigid alternatives:

1. **UV-floored Branch G and static tidal Love numbers (Section 5):** A strictly positive UV floor $\varepsilon > 0$ enforces $\tau(1, \varepsilon) = \varepsilon/(2+\varepsilon) > 0$ at the Schwarzschild radius rather than $\tau \to 0$, and finite-cutoff static tidal matching (`tidal_love_number_zero_vs_uv`) admits a nonvanishing decaying coefficient—providing a clean strong-field test alongside Paper 1's clock and echo discriminators.
2. **Scale-dependent containment and Buchert shear competition (Section 4):** Any deviation from rigid $\Lambda$CDM shifts the effective equation of state to $w_{\mathrm{eff}} = -1 + \delta/3$, while inhomogeneous expansion produces positive apparent acceleration if and only if $3\operatorname{Var}_V(H) > \langle\sigma^2\rangle_V$, directly constraining void–filament variance and shear in precision BAO, supernova, and peculiar-velocity surveys.
3. **Anisotropic cosmic birefringence tracking (Section 5):** Alongside Paper 1's isotropic primitive winding $\beta(\alpha) = \alpha/2$, anisotropic multipole fluctuations satisfy exact $1:1$ linear tracking $\beta(\alpha_\ell)/\beta(\alpha_0) = \alpha_\ell/\alpha_0$ and the exact $1/4$ power-spectrum scaling $C_\ell^{\beta\beta} = \alpha_\ell^2/4$.
4. **Twisted hexagonal 3-torus $E_5$ CMB topology signature (Sections 7–8):** The chiral $60^\circ$ screw closure of $E_5$ forces off-diagonal CMB multipole correlation selection $\Delta m \equiv 0 \pmod 6$, cleanly distinguishing $E_5$ from the $E_4$ ($\pmod 3$) family and from the untwisted flat 3-torus $T^3$.
5. **Propagative light-cone versus non-propagative shared-strand correlations (Section 9):** Propagative waves and classical messages remain strictly sub-light-cone ($v \le c_{\mathrm{eff}} \le c$), while entangled knots sharing a weave strand produce exact local marginal invariance ($1/2$), CHSH saturation at $2\sqrt{2}$ (and noisy Werner violation iff $V > 1/\sqrt{2}$, verified at the swapping benchmark $F = 0.92 \Rightarrow V = 67/75$), zero reduced single-knot Bloch vector for the singlet, and $V^2 + D^2 = 1$ complementarity in double-slit and delayed-choice eraser experiments.
6. **Cofinite-tail radiation recovery (Section 10):** Unlike finite-support horizon encodings wiped out by erasing $d$ radiation modes, exponential-tail isometric encodings preserve unique interior decodability across arbitrary finite erasures $S \subset \mathbb{N}$.

## Remaining physical identification boundaries

Consistent with this paper's epistemic discipline, four physical identification problems remain open beyond the verified theorems of `WavetimeP2`:

1. **Microscopic origin of the UV horizon floor and tidal impedance:** Section 5 quantifies the consequences of $\varepsilon > 0$ and finite-cutoff boundary matching at $r_0 > 2M$, but deriving the physical value of $\varepsilon$ and the exact horizon tidal boundary condition from microscopic strand-knot energetics remains open.
2. **Full nonlinear discrete-to-continuum 3D ADM evolution:** Section 8 proves the exact continuum harmonic limit for the static monopole (`discrete_harmonic_bridge_tendsto`) and Section 2 derives the continuum ADM constraints and TT action; deriving the complete nonlinear time-stepped 3D ADM evolution directly from a dynamical hexagonal AB-weave update rule remains a target for subsequent work.
3. **Physical scale of $E_5$ and coupling to the particle spectrum:** Sections 7–8 select the topological shape $E_5$ and its dimensionless screw-closure rules, and Section 6 constructs pure-integer fermionic CAR on a finite weave; determining the physical fundamental-domain scale $L$ of $E_5$ (relative to the Hubble scale) and coupling the integer CAR operators dynamically to the external strand mass spectrum of Nelson (2026b) remain open.
4. **Dynamical mechanism selecting exponential-tail isometric codes:** Section 10 proves mixing-invariant cofinite-tail recovery for arbitrary $d \in \mathbb{N}$, positive-definiteness and nonsingularity of the Cauchy Gram matrix for arbitrary $d$, and linear independence of the exponential-tail modes, and constructs explicit arbitrary-$d$ Löwdin orthonormal codes (`tailIsometricCode`) with cofinite recovery and uniqueness; `tailIsometricCode2` remains the $d=2$ computational witness. Identifying the microscopic evaporation dynamics that select exponential-tail isometric codes during black-hole radiation remains open.

## Formal verification, scope, and reproducibility

Every formal claim in this manuscript corresponds to a verified Lean 4 declaration inside the `WavetimeP2` library summarized in Table 21.

| Module | Lines | Public Thms / Lemmas | Private Lemmas | Public Defs / Structs | Private Defs | Total Decls | `#print axioms` | `sorry` / Custom `axiom` |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| `WavetimeP2/Part01.lean` | 588 | 21 | 0 | 24 | 0 | 45 | 21 | 0 / 0 |
| `WavetimeP2/Part02.lean` | 1,515 | 42 | 4 | 19 | 0 | 65 | 41 | 0 / 0 |
| `WavetimeP2/Part03.lean` | 805 | 46 | 6 | 40 | 0 | 92 | 26 | 0 / 0 |
| `WavetimeP2/Part04.lean` | 549 | 14 | 0 | 17 | 0 | 31 | 14 | 0 / 0 |
| `WavetimeP2/Part05.lean` | 346 | 15 | 0 | 15 | 0 | 30 | 15 | 0 / 0 |
| `WavetimeP2/Part06.lean` | 316 | 14 | 0 | 3 | 0 | 17 | 14 | 0 / 0 |
| `WavetimeP2/Part07.lean` | 592 | 25 | 8 | 25 | 0 | 58 | 25 | 0 / 0 |
| `WavetimeP2/Part08.lean` | 1,221 | 48 | 2 | 29 | 0 | 79 | 22 | 0 / 0 |
| `WavetimeP2/Part09.lean` | 788 | 41 | 3 | 29 | 0 | 73 | 41 | 0 / 0 |
| `WavetimeP2/TailRecovery.lean` | 999 | 30 | 16 | 14 | 4 | 64 | 24 | 0 / 0 |
| **Core Modules Total** | **7,719** | **296** | **39** | **215** | **4** | **554** | **243** | **0 / 0** |

*Table 21: Verified Lean 4 inventory of the `WavetimeP2` formalization (plus the 10-line root import module `WavetimeP2.lean`, 11 `.lean` files total; public defs/structs column includes abbreviations, inductives, classes, and instances; full `lake build WavetimeP2` passes 18,272 jobs on Lean `v4.36.0`; lexical audit confirms zero `sorry`, `admit`, `native_decide`, custom `axiom`, `unsafe`, or `partial`).*

All ten core modules compile cleanly against Lean 4 (`v4.36.0`; de Moura and Ullrich, 2021) and Mathlib (Mathlib Community, 2020), audited via 243 explicit `#print axioms` commands confirming only Lean's three standard logical axioms (`propext`, `Classical.choice`, `Quot.sound`), with the three finite decision-table theorems in `WavetimeP2/Part07.lean` (`weaveShape_survivors`, `weaveShape_unique_torsionFree`, `weaveShape_report`) depending on zero axioms. No Lean files outside `WavetimeP2` were modified or required to verify the results of Paper 2 (Paper 1 declarations cited for context reside in the frozen archives of Nelson, 2026c).

**Independent four-kernel verification.** The full `WavetimeP2` library was exported from Lean `v4.36.0` and checked by four independent kernels on 30 December 2026: the Lean C++ kernel (`lake build WavetimeP2`, exit 0, 18,272 build jobs), `nanoda` 0.4.32 (checked 65,218 declarations, exit 0, 30.65 s, 726,596 KiB max RSS), `con-leche --verified` (accepted 62,957 declarations, exit 0, 91.52 s, 831,784 KiB max RSS), and `con-ron --verified` (accepted 62,957 declarations, exit 0, 101.85 s, 1,640,288 KiB max RSS). The export selected 959 constants from `WavetimeP2` modules (534,574,668-byte NDJSON, 42.01 s, 6,920,104 KiB max RSS). Five control cases were run: the `Sorry`, `Native`, `Axiom`, and `Tampered` export artifacts were rejected by all external checkers, while the unmodified `Tamper` baseline was accepted, confirming that the checkers are not trivially rejecting inputs. All exported proof terms were accepted with only `[propext, Classical.choice, Quot.sound]`.

---

# Typesetting acknowledgement

This manuscript is formatted for Rxiv-Maker, developed by Bruno M. Saraiva, Rita Carlota, António D. Brito, Iván Hidalgo-Cenalmor, Guillaume Jacquemet, and Ricardo Henriques. Citation: "Rxiv-Maker: an automated template engine for streamlined scientific publications," *Journal of Cell Science* (2026), doi:10.1242/jcs.265183 (Saraiva et al., 2026).

---

# About this manuscript

This paper (**Wavetime II**) is the dynamical, topological, and quantum-nonlocal sequel to *Wavetime: Local Tick Dynamics, General Relativity, Black Holes, Weave Coupling, and Cosmology Without a Time Dimension* (Nelson, 2026c; preprint doi:10.5281/zenodo.25770418, software archive doi:10.5281/zenodo.25770221). It builds directly on the dimensionless three-dimensional close-packed hexagonal mesh invariants of Nelson (2026a; preprint doi:10.5281/zenodo.25659781, software archive doi:10.5281/zenodo.25659631) and treats the elementary-particle strand mass spectrum of Nelson (2026b; preprint doi:10.5281/zenodo.25713191, software archive doi:10.5281/zenodo.25713013) strictly as an external input where physical mass bookkeeping is referenced. All ten formal sections correspond one-to-one with the Lean 4 modules in `WavetimeP2/`. The final library is independently checked by the Lean C++ kernel, `nanoda` 0.4.32, `con-leche --verified`, and `con-ron --verified`; all exported proof terms use only the standard Lean axioms, and the internal negative controls were rejected as expected.

## Use of generative AI

Generative AI assisted in drafting and refactoring the Lean 4 modules of `WavetimeP2` checked by the Lean 4 kernel, in expanding Sections 1–10 directly from the audited Lean source files, and in verifying declaration cross-references, bibliography deduplication, and formatting compliance. AI-generated prose is not a proof certificate; every mathematical claim rests on the accompanying `WavetimeP2` Lean 4 formalization, which contains zero `sorry`, zero `admit`, zero `native_decide`, zero custom axioms, zero `unsafe`, and zero `partial` declarations.

Kernel checking certifies that each Lean proof proves its Lean statement. It does not certify that a Lean statement says exactly what the corresponding sentence of natural-language prose says; translation between mathematical prose and formal syntax can lose or shift meaning, and a machine-checked formalization does not by itself validate a physical interpretation (Bastounis, Circelli, and Hansen, 2026). To keep prose and formal statements aligned, every major result is linked directly to its qualified `WavetimeP2` declaration name, adopted definitions and postulates are explicitly separated from derived theorems, and negative/no-go results are reported verbatim. Where any discrepancy between prose and a cited Lean declaration arises, the Lean declaration is what has been formally verified. Corrections will be made in revised versions of this preprint, and reports of discrepancies are welcome. The author takes full responsibility for the content of this work, including any errors that remain.

---

# References

- Almheiri, A., Dong, X., and Harlow, D. (2015). Bulk locality and quantum error correction in AdS/CFT. *Journal of High Energy Physics*, 2015(4), 163 (arXiv:1411.7041).
- Almheiri, A., Marolf, D., Polchinski, J., and Sully, J. (2013). Black holes: complementarity or firewalls? *Journal of High Energy Physics*, 2013(2), 062 (arXiv:1207.3123).
- Arnowitt, R., Deser, S., and Misner, C. W. (1962). The dynamics of general relativity. In L. Witten (ed.), *Gravitation: An Introduction to Current Research*, Wiley, 227–265 (arXiv:gr-qc/0405109).
- Bastounis, A., Circelli, F., and Hansen, A. C. (2026). Navier–Stokes lost in translation: Why Lean verification of AI autoformalisation does not guarantee correct natural language proofs. arXiv:2610.08144 [math.AP].
- Bell, J. S. (1964). On the Einstein Podolsky Rosen paradox. *Physics Physique Fizika*, 1(3), 195–200.
- Berger, M., Gauduchon, P., and Mazet, E. (1971). *Le spectre d'une variété riemannienne*. Lecture Notes in Mathematics 194, Springer-Verlag.
- Bieberbach, L. (1911). Über die Bewegungsgruppen der Euklidischen Räume (Erste Abhandlung). *Mathematische Annalen*, 70(3), 297–336.
- Binnington, T., and Poisson, E. (2009). Relativistic theory of tidal Love numbers. *Physical Review D*, 80(8), 084018 (arXiv:0908.4063).
- Bowen, J. M., and York, J. W., Jr. (1980). Time-asymmetric initial data for black holes and black-hole collisions. *Physical Review D*, 21(8), 2047–2056.
- Bratteli, O., and Robinson, D. W. (1997). *Operator Algebras and Quantum Statistical Mechanics 2: Equilibrium States. Models in Quantum Statistical Mechanics* (2nd ed.). Springer-Verlag.
- Bridson, M. R., and Haefliger, A. (1999). *Metric Spaces of Non-Positive Curvature*. Grundlehren der mathematischen Wissenschaften 319, Springer-Verlag.
- Brill, D. R., and Lindquist, R. W. (1963). Interaction energy in geometrostatics. *Physical Review*, 131(1), 471–476.
- Buchert, T. (2000). On average properties of inhomogeneous fluids in general relativity: I. Dust cosmologies. *General Relativity and Gravitation*, 32(1), 105–125 (arXiv:gr-qc/9906015).
- Cardoso, V., Franzin, E., Maselli, A., Pani, P., and Raposo, G. (2017). Testing strong-field gravity with tidal Love numbers. *Physical Review D*, 95(8), 084014 (arXiv:1701.01116).
- Chirco, G., and Liberati, S. (2010). Nonequilibrium thermodynamics of spacetime: the role of gravitational dissipation. *Physical Review D*, 81(2), 024016 (arXiv:0909.4194).
- Clauser, J. F., Horne, M. A., Shimony, A., and Holt, R. A. (1969). Proposed experiment to test local hidden-variable theories. *Physical Review Letters*, 23(15), 880–884.
- COMPACT Collaboration — Eskilt, J. R., Akrami, Y., Anselmi, S., Copi, C. J., Jaffe, A. H., Kosowsky, A., et al. (2024). *Cosmic topology. Part IIa. Eigenmodes, correlation matrices, and detectability of orientable Euclidean manifolds* (arXiv:2306.17112).
- Damour, T. (1978). Black-hole eddy currents. *Physical Review D*, 18(10), 3598–3604.
- Damour, T., and Nagar, A. (2009). Relativistic tidal properties of neutron stars. *Physical Review D*, 80(8), 084035 (arXiv:0906.0096).
- de Moura, L., and Ullrich, S. (2021). The Lean 4 theorem prover and programming language. In *Automated Deduction – CADE 28*, LNCS 12699, 625–635.
- DeWitt, B. S. (1967). Quantum theory of gravity. I. The canonical theory. *Physical Review*, 160(5), 1113–1148.
- Ehlers, J. (1961). Beiträge zur relativistischen Mechanik kontinuierlicher Medien. *Akademie der Wissenschaften und der Literatur in Mainz, Abhandlungen der Mathematisch-Naturwissenschaftlichen Klasse*, Nr. 11, 792–837.
- Ellis, G. F. R. (1971). Relativistic cosmology. In R. K. Sachs (ed.), *General Relativity and Cosmology*, Proceedings of the International School of Physics "Enrico Fermi", Course XLVII, Academic Press, 104–182.
- Englert, B.-G. (1996). Fringe visibility and which-way information: an inequality. *Physical Review Letters*, 77(11), 2154–2157.
- Gray, A., and Vanhecke, L. (1979). Riemannian geometry as determined by the volumes of small geodesic balls. *Acta Mathematica*, 142, 157–198.
- Greenberger, D. M., and Yasin, A. (1988). Simultaneous wave and particle knowledge in a neutron interferometer. *Physics Letters A*, 128(8), 391–394.
- Harlow, D., and Hayden, P. (2013). Quantum computation vs. firewalls. *Journal of High Energy Physics*, 2013(6), 085 (arXiv:1301.4504).
- Hatcher, A. (2002). *Algebraic Topology*. Cambridge University Press.
- Hayden, P., and Preskill, J. (2007). Black holes as mirrors: quantum information in random subsystems. *Journal of High Energy Physics*, 2007(9), 120 (arXiv:0708.4025).
- Hensen, B., Bernien, H., Dréau, A. E., Reiserer, A., Kalb, N., Blok, M. S., et al. (2015). Loophole-free Bell inequality violation using electron spins separated by 1.3 kilometres. *Nature*, 526, 682–686 (arXiv:1508.05949).
- Hinderer, T. (2008). Tidal Love numbers of neutron stars. *The Astrophysical Journal*, 677(2), 1216–1220 (arXiv:0711.2420).
- Jacobson, T. (1995). Thermodynamics of spacetime: the Einstein equation of state. *Physical Review Letters*, 75(7), 1260–1263 (arXiv:gr-qc/9504004).
- Jacquet, H., and Shalika, J. A. (1981). On Euler products and the classification of automorphic representations I & II. *American Journal of Mathematics*, 103(3), 499–558; 103(4), 777–815.
- Jordan, P., and Wigner, E. (1928). Über das Paulische Äquivalenzverbot. *Zeitschrift für Physik*, 47(9–10), 631–651.
- Kasner, E. (1921). Geometrical theorems on Einstein's cosmological equations. *American Journal of Mathematics*, 43(4), 217–221.
- Kim, Y.-H., Yu, R., Kulik, S. P., Shih, Y., and Scully, M. O. (2000). Delayed "choice" quantum eraser. *Physical Review Letters*, 84(1), 1–5 (arXiv:quant-ph/9903047).
- Kovtun, P. K., Son, D. T., and Starinets, A. O. (2005). Viscosity in strongly interacting quantum field theories from black hole physics. *Physical Review Letters*, 94(11), 111601 (arXiv:hep-th/0405231).
- Lichnerowicz, A. (1944). L'intégration des équations de la gravitation relativiste et le problème des $n$ corps. *Journal de Mathématiques Pures et Appliquées*, 23, 37–63.
- Lin, Y., Lu, L., and Yau, S.-T. (2011). Ricci curvature of graphs. *Tohoku Mathematical Journal*, 63(4), 605–627.
- Malament, D. B. (1977). The class of continuous timelike curves determines the topology of spacetime. *Journal of Mathematical Physics*, 18(7), 1399–1404.
- Mathlib Community (2020). The Lean mathematical library. In *Proceedings of the 9th ACM SIGPLAN International Conference on Certified Programs and Proofs (CPP 2020)*, 367–381.
- Minakshisundaram, S., and Pleijel, Å. (1949). Some properties of the eigenfunctions of the Laplace-operator on Riemannian manifolds. *Canadian Journal of Mathematics*, 1(3), 242–256.
- Misner, C. W. (1969). Mixmaster universe. *Physical Review Letters*, 22(20), 1071–1074.
- Nelson, E. (2026a). *Dimensionless Invariants and Convergence on a Close-Packed Hexagonal Mesh*. Zenodo preprint, doi:10.5281/zenodo.25659781; software archive, doi:10.5281/zenodo.25659631.
- Nelson, E. (2026b). *Derivation of the Standard Model Mass Spectrum from Strands, $\alpha$, $G$ and the Heat-Kernel Charge Cost*. Zenodo preprint, doi:10.5281/zenodo.25713191; software archive, doi:10.5281/zenodo.25713013.
- Nelson, E. (2026c). *Wavetime: Local Tick Dynamics, General Relativity, Black Holes, Weave Coupling, and Cosmology Without a Time Dimension* (Paper 1). Zenodo preprint, doi:10.5281/zenodo.25770418; software archive, doi:10.5281/zenodo.25770221.
- Ollivier, Y. (2009). Ricci curvature of Markov chains on metric spaces. *Journal of Functional Analysis*, 256(3), 810–864 (arXiv:math/0701886).
- Page, D. N. (1993). Information in black hole radiation. *Physical Review Letters*, 71(23), 3743–3746 (arXiv:hep-th/9306083).
- Pauli, W. (1925). Über den Zusammenhang des Abschlusses der Elektronengruppen im Atom mit der Komplexstruktur der Spektren. *Zeitschrift für Physik*, 31(1), 765–783.
- Peskin, M. E., and Schroeder, D. V. (1995). *An Introduction to Quantum Field Theory*. Addison-Wesley.
- Price, R. H., and Thorne, K. S. (1986). Membrane viewpoint on black holes: properties and evolution of the stretched horizon. *Physical Review D*, 33(4), 915–941.
- Raychaudhuri, A. (1955). Relativistic cosmology. I. *Physical Review*, 98(4), 1123–1126.
- Saraiva, B. M., Carlota, R., Brito, A. D., Hidalgo-Cenalmor, I., Jacquemet, G., and Henriques, R. (2026). Rxiv-Maker: an automated template engine for streamlined scientific publications. *Journal of Cell Science*, doi:10.1242/jcs.265183.
- Scully, M. O., and Drühl, K. (1982). Quantum eraser: a proposed photon correlation experiment concerning observation and "delayed choice" in quantum mechanics. *Physical Review A*, 25(4), 2208–2213.
- Seeley, R. T. (1967). Complex powers of an elliptic operator. *Proceedings of Symposia in Pure Mathematics*, 10, 288–307.
- Shimony, A. (1984). Controllable and uncontrollable non-locality. In S. Kamefuchi et al. (eds.), *Foundations of Quantum Mechanics in the Light of New Technology*, Physical Society of Japan, 225–230.
- Thurston, W. P. (1997). *Three-Dimensional Geometry and Topology, Vol. 1* (S. Levy, ed.). Princeton University Press.
- Tsirelson (Cirel'son), B. S. (1980). Quantum generalizations of Bell's inequality. *Letters in Mathematical Physics*, 4(2), 93–100.
- Vassilevich, D. V. (2003). Heat kernel expansion: user's manual. *Physics Reports*, 388(5–6), 279–360 (arXiv:hep-th/0306138).
- Villani, C. (2009). *Optimal Transport: Old and New*. Grundlehren der mathematischen Wissenschaften 338, Springer-Verlag.
- Wald, R. M. (1984). *General Relativity*. University of Chicago Press.
- Weeks, J. R. (1985). *Hyperbolic Structures on 3-Manifolds*. Ph.D. thesis, Princeton University.
- Werner, R. F. (1989). Quantum states with Einstein–Podolsky–Rosen correlations admitting a hidden-variable model. *Physical Review A*, 40(8), 4277–4281.
- Weyl, H. (1939). *The Classical Groups: Their Invariants and Representations*. Princeton University Press.
- Wolf, J. A. (2011). *Spaces of Constant Curvature* (6th ed.). AMS Chelsea Publishing.
- Yamabe, H. (1960). On a deformation of Riemannian structures on compact manifolds. *Osaka Mathematical Journal*, 12(1), 21–37.
- York, J. W., Jr. (1973). Conformally invariant orthogonal decomposition of symmetric tensors on Riemannian manifolds and the initial-value problem of general relativity. *Journal of Mathematical Physics*, 14(4), 456–464.