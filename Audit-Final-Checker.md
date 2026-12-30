# Phase 2 Lean Audit Packet

## 1. Build status

Command: `cd lean && lake build WavetimeP2`

```
Build completed successfully (18272 jobs).
```

Root `WavetimeP2.lean` imports `Part01`–`Part08` and the untouched `TailRecovery`.

## 2. Lexical audit

`rg` over `WavetimeP2.lean` and all `WavetimeP2/*.lean` found zero matches for `sorry`, `admit`, `native_decide`, `axiom`, `unsafe`, or `partial`.

## 3. Complete `#print axioms` output

All printed public theorem/lemma declarations report only `[propext, Classical.choice, Quot.sound]`. The new Part08 module adds the Bowen–York spin solution, Bianchi-I shear/Kasner constraints, discrete harmonic bridge coefficient, E₅/AB-mesh closure, CMB mode-selection rules, signed-winding dipole, routing-budget/flux identities, and iterated mitosis dynamics.

```
WavetimeP2/Part01.lean:566:0: 'WavetimeP2.tendsto_one_div_sq_atTop' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part01.lean:567:0: 'WavetimeP2.conformalChristoffel3D_eq_formula' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part01.lean:568:0: 'WavetimeP2.conformalRicci3D_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part01.lean:569:0: 'WavetimeP2.conformal3D_ricciScalar_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part01.lean:570:0: 'WavetimeP2.curvedLaplacian3D_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part01.lean:571:0: 'WavetimeP2.conformal3D_laplacian_tick_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part01.lean:572:0: 'WavetimeP2.static_vacuum_residual_master_identity' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part01.lean:573:0: 'WavetimeP2.schwDDU_symm' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part01.lean:574:0: 'WavetimeP2.schw_laplace_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part01.lean:575:0: 'WavetimeP2.schwarzschild_from_two_harmonic_fields' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part01.lean:576:0: 'WavetimeP2.tickFromU_eq_massCost_form' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part01.lean:577:0: 'WavetimeP2.mitosis_axis_remainder' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part01.lean:578:0: 'WavetimeP2.mitosis_twoMonopole_dipole_vanishes' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part01.lean:579:0: 'WavetimeP2.mitosis_twoMonopole_quadrupole_nonzero' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part01.lean:580:0: 'WavetimeP2.mitosis_twoMonopole_dipole_vanishes_quadrupole_nonzero' depends on axioms: [propext,
WavetimeP2/Part01.lean:581:0: 'WavetimeP2.mitosis_equator_quadrupole' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part01.lean:582:0: 'WavetimeP2.dipole_laplace' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part01.lean:583:0: 'WavetimeP2.conformallyFlat_dipole_noGo' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part01.lean:584:0: 'WavetimeP2.mitosisMid_symm' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part01.lean:585:0: 'WavetimeP2.mitosisMid_laplace' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part01.lean:586:0: 'WavetimeP2.conformallyFlat_mitosis_noGo' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part02.lean:1279:0: 'WavetimeP2.adm_kinetic_multipole_split' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part02.lean:1280:0: 'WavetimeP2.adm_kinetic_multipole_split_diag' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part02.lean:1281:0: 'WavetimeP2.shearNormDiag_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part02.lean:1282:0: 'WavetimeP2.monopoleKinetic_nonpos' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part02.lean:1283:0: 'WavetimeP2.admLagrangian_hasDerivAt' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part02.lean:1284:0: 'WavetimeP2.adm_hamiltonian_from_tick_variation' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part02.lean:1285:0: 'WavetimeP2.sum_by_parts_equiv' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part02.lean:1286:0: 'WavetimeP2.momVariation_eq_two_div' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part02.lean:1287:0: 'WavetimeP2.adm_momentum_from_shift_variation' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part02.lean:1288:0: 'WavetimeP2.frw_friedmann_from_adm_variation' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part02.lean:1289:0: 'WavetimeP2.frwLagrangian_hasDerivAt_a' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part02.lean:1290:0: 'WavetimeP2.frwLagrangian_hasDerivAt_adot' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part02.lean:1291:0: 'WavetimeP2.frwLagrangian_euler_lagrange_pieces' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part02.lean:1292:0: 'WavetimeP2.frw_accel_from_euler_lagrange' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part02.lean:1293:0: 'WavetimeP2.ttH_trace_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part02.lean:1294:0: 'WavetimeP2.ttH_transverse' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part02.lean:1295:0: 'WavetimeP2.tt_kinetic_contraction' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part02.lean:1296:0: 'WavetimeP2.tt_gradient_contraction' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part02.lean:1297:0: 'WavetimeP2.tt_wave_action_from_adm_linearization' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part02.lean:1298:0: 'WavetimeP2.summable_thetaGauss' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part02.lean:1299:0: 'WavetimeP2.summable_thetaWeighted' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part02.lean:1300:0: 'WavetimeP2.thetaGauss_hasDerivAt' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part02.lean:1301:0: 'WavetimeP2.thetaGauss_symm' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part02.lean:1302:0: 'WavetimeP2.thetaWeighted_functional' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part02.lean:1303:0: 'WavetimeP2.thetaWeighted_eq_two_mul_tsum_nat' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part02.lean:1304:0: 'WavetimeP2.heatZ3S3_spectral_identity' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part02.lean:1305:0: 'WavetimeP2.thetaGauss_eq_one_add_two_mul_tsum_nat' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part02.lean:1306:0: 'WavetimeP2.thetaWeighted_le_decay' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part02.lean:1307:0: 'WavetimeP2.thetaGauss_ge_one' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part02.lean:1308:0: 'WavetimeP2.thetaGauss_le_one_add' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part02.lean:1309:0: 'WavetimeP2.tendsto_thetaGauss_atTop' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part02.lean:1310:0: 'WavetimeP2.thetaWeighted_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part02.lean:1311:0: 'WavetimeP2.tendsto_thetaWeighted_atTop' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part02.lean:1312:0: 'WavetimeP2.tendsto_div_r2_nhdsGT_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part02.lean:1313:0: 'WavetimeP2.tendsto_exp_div_r2_sub_one_div' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part02.lean:1314:0: 'WavetimeP2.thetaGauss_sub_one_le_decay' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part02.lean:1315:0: 'WavetimeP2.tendsto_t_mul_thetaWeighted' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part02.lean:1316:0: 'WavetimeP2.tendsto_t2_mul_thetaWeighted' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part02.lean:1317:0: 'WavetimeP2.heatKernel_scaled_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part02.lean:1318:0: 'WavetimeP2.heatKernel3D_S3_seeley_dewitt_a0_a1' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part03.lean:621:0: 'WavetimeP2.relativeTickCochain_invariant_shift' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part03.lean:622:0: 'WavetimeP2.relativeTickCochain_antisymm' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part03.lean:623:0: 'WavetimeP2.relativeTickTransport_cocycle' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part03.lean:624:0: 'WavetimeP2.relativeTickTransport_antisymm' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part03.lean:625:0: 'WavetimeP2.relativeTickTransport_cycle_trivial' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part03.lean:626:0: 'WavetimeP2.relativeTickTransport_self' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part03.lean:627:0: 'WavetimeP2.ballVolume_S3_ricciScalar_defect' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part03.lean:628:0: 'WavetimeP2.ballVolume_H3_ricciScalar_defect' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part03.lean:629:0: 'WavetimeP2.symmetric_trace_traceless_decomp' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part03.lean:630:0: 'WavetimeP2.symmetric3Basis_linearIndependent' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part03.lean:631:0: 'WavetimeP2.symmetric3Basis_span' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part03.lean:632:0: 'WavetimeP2.cubicStarContact_sum_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part03.lean:633:0: 'WavetimeP2.cubicStarContact_second_moment' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part03.lean:634:0: 'WavetimeP2.hexStarContact_sum_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part03.lean:635:0: 'WavetimeP2.hexStarContact_second_moment' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part03.lean:636:0: 'WavetimeP2.finite_coupling_cost_ge_dual' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part03.lean:637:0: 'WavetimeP2.optimalCost_C6' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part03.lean:638:0: 'WavetimeP2.optimalCost_K3' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part03.lean:639:0: 'WavetimeP2.optimalCost_S2' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part03.lean:640:0: 'WavetimeP2.weaveCell_multipole_10modes' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part03.lean:641:0: 'WavetimeP2.ollivierRicci_signed_examples' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part04.lean:534:0: 'WavetimeP2.cellFreeEnergy_hasDerivAt' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part04.lean:535:0: 'WavetimeP2.cellFreeEnergy_unique_min' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part04.lean:536:0: 'WavetimeP2.mitosis_threshold_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part04.lean:537:0: 'WavetimeP2.mitosisStep_below_crit' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part04.lean:538:0: 'WavetimeP2.mitosisStep_fixed_of_le_crit' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part04.lean:539:0: 'WavetimeP2.mitosis_lightSpeed_floor' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part04.lean:540:0: 'WavetimeP2.mitosis_chemicalPotential_eos_neg_one' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part04.lean:541:0: 'WavetimeP2.imperfect_containment_w_eff' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part04.lean:542:0: 'WavetimeP2.multipole_exterior_energy_scaling' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part04.lean:543:0: 'WavetimeP2.mitosis_both_double_volume' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part04.lean:544:0: 'WavetimeP2.axial_vs_isotropic_mitosis_beats_quadrupole' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part04.lean:545:0: 'WavetimeP2.axial_mitosis_reduces_quadrupole_variance' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part04.lean:546:0: 'WavetimeP2.buchert_backreaction_with_shear' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part04.lean:547:0: 'WavetimeP2.buchert_shear_pos_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part05.lean:317:0: 'WavetimeP2.branchG_uvFloored_matches_schwarzschild_sqrt' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part05.lean:318:0: 'WavetimeP2.branchG_uvFloored_pos_everywhere' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part05.lean:319:0: 'WavetimeP2.branchG_uvFloored_horizon_floor' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part05.lean:320:0: 'WavetimeP2.branchG_uvFloored_exterior_error' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part05.lean:321:0: 'WavetimeP2.branchG_uvFloored_numeric_certificate' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part05.lean:322:0: 'WavetimeP2.tidalH_hasDerivAt' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part05.lean:323:0: 'WavetimeP2.tidalH_deriv_hasDerivAt' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part05.lean:324:0: 'WavetimeP2.tidalH_solves_ode' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part05.lean:325:0: 'WavetimeP2.tidalMatchingDet_ne_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part05.lean:326:0: 'WavetimeP2.tidal_matching_2x2' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part05.lean:327:0: 'WavetimeP2.tidal_love_number_zero_vs_uv' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part05.lean:328:0: 'WavetimeP2.multipoleAveragePowerSpectrum_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part05.lean:329:0: 'WavetimeP2.birefringence_anisotropic_multipole_tracking' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part05.lean:330:0: 'WavetimeP2.jacobson_clausius_raychaudhuri_einstein' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part06.lean:301:0: 'WavetimeP2.filter_lt_insert' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part06.lean:302:0: 'WavetimeP2.carSign_insert_lt' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part06.lean:303:0: 'WavetimeP2.carSign_erase_lt' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part06.lean:304:0: 'WavetimeP2.carSign_erase_ne' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part06.lean:305:0: 'WavetimeP2.carSign_insert_other' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part06.lean:306:0: 'WavetimeP2.carSign_erase_insert_ne' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part06.lean:307:0: 'WavetimeP2.carSign_erase_insert_same' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part06.lean:308:0: 'WavetimeP2.L_anticomm' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part06.lean:309:0: 'WavetimeP2.D_anticomm' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part06.lean:310:0: 'WavetimeP2.CAR_identity' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part06.lean:311:0: 'WavetimeP2.L_pauli' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part06.lean:312:0: 'WavetimeP2.D_pauli' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part06.lean:313:0: 'WavetimeP2.pauli_exclusion' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/Part06.lean:314:0: 'WavetimeP2.integer_CAR_exterior_algebra' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/TailRecovery.lean:437:0: 'WavetimeP2.canonicalCode_erased_by_finite_set' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/TailRecovery.lean:438:0: 'WavetimeP2.canonicalCode_not_cofinite_injective' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/TailRecovery.lean:439:0: 'WavetimeP2.expTailCode_summable_normSq' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/TailRecovery.lean:440:0: 'WavetimeP2.expTailCode_inner' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/TailRecovery.lean:441:0: 'WavetimeP2.shiftedVandermonde_det' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/TailRecovery.lean:442:0: 'WavetimeP2.shiftedVandermonde_det_ne_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/TailRecovery.lean:443:0: 'WavetimeP2.expTail_cofinite_recovery' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/TailRecovery.lean:444:0: 'WavetimeP2.expTail_cofinite_injective' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/TailRecovery.lean:445:0: 'WavetimeP2.mixedCode_cofinite_recovery' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/TailRecovery.lean:446:0: 'WavetimeP2.mixedCode_cofinite_injective' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/TailRecovery.lean:447:0: 'WavetimeP2.tailIsometricCode2_cofinite_recovery' depends on axioms: [propext, Classical.choice, Quot.sound]
WavetimeP2/TailRecovery.lean:448:0: 'WavetimeP2.tailIsometricCode2_cofinite_injective' depends on axioms: [propext, Classical.choice, Quot.sound]
```

## 4. Verified declarations and exact type signatures

Generated with `#check` against `import WavetimeP2` for all public Phase 1 + Phase 2 declarations (private local helpers omitted).

```lean
WavetimeP2.tendsto_one_div_sq_atTop : Filter.Tendsto (fun z => 1 / z ^ 2) Filter.atTop (nhds 0)
WavetimeP2.delta3 (i j : Fin 3) : ℝ
WavetimeP2.conformalMetric3D (ψ : ℝ) (i j : Fin 3) : ℝ
WavetimeP2.conformalMetricInv3D (ψ : ℝ) (i j : Fin 3) : ℝ
WavetimeP2.conformalChristoffel3D_fromMetric (ψ : ℝ) (dψ : Fin 3 → ℝ) (k i j : Fin 3) : ℝ
WavetimeP2.conformalChristoffel3D (ψ : ℝ) (dψ : Fin 3 → ℝ) (k i j : Fin 3) : ℝ
WavetimeP2.conformalChristoffel3D_eq_formula {ψ : ℝ} (hψ : ψ ≠ 0) (dψ : Fin 3 → ℝ) (k i j : Fin 3) :
  WavetimeP2.conformalChristoffel3D_fromMetric ψ dψ k i j = WavetimeP2.conformalChristoffel3D ψ dψ k i j
WavetimeP2.conformalRicci3D (ψ : ℝ) (dψ : Fin 3 → ℝ) (ddψ : Fin 3 → Fin 3 → ℝ) (i j : Fin 3) : ℝ
WavetimeP2.conformalRicci3D_eq {ψ : ℝ} (hψ : ψ ≠ 0) {dψ : Fin 3 → ℝ} {ddψ : Fin 3 → Fin 3 → ℝ}
  (hH : ∀ (i j : Fin 3), ddψ i j = ddψ j i) (i j : Fin 3) :
  WavetimeP2.conformalRicci3D ψ dψ ddψ i j =
    -(2 / ψ) * ddψ i j + 6 / ψ ^ 2 * dψ i * dψ j -
      (2 / ψ * ∑ k, ddψ k k + 2 / ψ ^ 2 * ∑ k, dψ k ^ 2) * WavetimeP2.delta3 i j
WavetimeP2.conformalRicciScalar3D (ψ : ℝ) (dψ : Fin 3 → ℝ) (ddψ : Fin 3 → Fin 3 → ℝ) : ℝ
WavetimeP2.conformal3D_ricciScalar_eq {ψ : ℝ} (hψ : ψ ≠ 0) {dψ : Fin 3 → ℝ} {ddψ : Fin 3 → Fin 3 → ℝ}
  (hH : ∀ (i j : Fin 3), ddψ i j = ddψ j i) : WavetimeP2.conformalRicciScalar3D ψ dψ ddψ = -8 * ψ ^ (-5) * ∑ k, ddψ k k
WavetimeP2.conformalCovHessian3D (ψ : ℝ) (dψ dτ : Fin 3 → ℝ) (ddτ : Fin 3 → Fin 3 → ℝ) (i j : Fin 3) : ℝ
WavetimeP2.curvedLaplacian3D (ψ : ℝ) (dψ dτ : Fin 3 → ℝ) (ddτ : Fin 3 → Fin 3 → ℝ) : ℝ
WavetimeP2.curvedLaplacian3D_eq {ψ : ℝ} (hψ : ψ ≠ 0) (dψ dτ : Fin 3 → ℝ) {ddτ : Fin 3 → Fin 3 → ℝ}
  (hHτ : ∀ (i j : Fin 3), ddτ i j = ddτ j i) :
  WavetimeP2.curvedLaplacian3D ψ dψ dτ ddτ = ψ ^ (-4) * ∑ i, ddτ i i + 2 * ψ ^ (-5) * ∑ i, dτ i * dψ i
WavetimeP2.conformal3D_laplacian_tick_eq {ψ τ : ℝ} (hψ : ψ ≠ 0) (dψ dτ : Fin 3 → ℝ) {ddψ ddτ : Fin 3 → Fin 3 → ℝ}
  (hHτ : ∀ (i j : Fin 3), ddτ i j = ddτ j i) :
  WavetimeP2.curvedLaplacian3D ψ dψ dτ ddτ =
    ψ ^ (-5) * (∑ i, (ψ * ddτ i i + 2 * dτ i * dψ i + τ * ddψ i i) - τ * ∑ i, ddψ i i)
WavetimeP2.tickFromU (u : ℝ) : ℝ
WavetimeP2.dTickFromU (u : ℝ) (du : Fin 3 → ℝ) (i : Fin 3) : ℝ
WavetimeP2.ddTickFromU (u : ℝ) (du : Fin 3 → ℝ) (ddu : Fin 3 → Fin 3 → ℝ) (i j : Fin 3) : ℝ
WavetimeP2.staticVacuumResidual (u : ℝ) (du : Fin 3 → ℝ) (ddu : Fin 3 → Fin 3 → ℝ) (i j : Fin 3) : ℝ
WavetimeP2.static_vacuum_residual_master_identity (u : ℝ) (du : Fin 3 → ℝ) (ddu : Fin 3 → Fin 3 → ℝ) (hψ : 1 + u ≠ 0)
  (hH : ∀ (i j : Fin 3), ddu i j = ddu j i) (hLap : ∑ k, ddu k k = 0) (i j : Fin 3) :
  WavetimeP2.staticVacuumResidual u du ddu i j =
    2 / (1 + u) ^ 2 * (u * ddu i j - 3 * du i * du j + (∑ k, du k ^ 2) * WavetimeP2.delta3 i j)
WavetimeP2.schwU (M r : ℝ) : ℝ
WavetimeP2.schwDU (M r : ℝ) (x : Fin 3 → ℝ) (i : Fin 3) : ℝ
WavetimeP2.schwDDU (M r : ℝ) (x : Fin 3 → ℝ) (i j : Fin 3) : ℝ
WavetimeP2.schwDDU_symm (M r : ℝ) (x : Fin 3 → ℝ) (i j : Fin 3) :
  WavetimeP2.schwDDU M r x i j = WavetimeP2.schwDDU M r x j i
WavetimeP2.schw_laplace_zero (M r : ℝ) (x : Fin 3 → ℝ) (hr : r ≠ 0) (hx : ∑ k, x k ^ 2 = r ^ 2) :
  ∑ k, WavetimeP2.schwDDU M r x k k = 0
WavetimeP2.schwarzschild_from_two_harmonic_fields (M r : ℝ) (x : Fin 3 → ℝ) (hr : r ≠ 0) (hx : ∑ k, x k ^ 2 = r ^ 2)
  (hψ : 1 + M / (2 * r) ≠ 0) (i j : Fin 3) :
  WavetimeP2.staticVacuumResidual (WavetimeP2.schwU M r) (WavetimeP2.schwDU M r x) (WavetimeP2.schwDDU M r x) i j = 0
WavetimeP2.tickFromU_eq_massCost_form (u : ℝ) (h1 : 1 + u ≠ 0) (h2 : 1 - u ≠ 0) :
  WavetimeP2.tickFromU u = (1 + 2 * u / (1 - u))⁻¹
WavetimeP2.mitAxisU (M d z : ℝ) : ℝ
WavetimeP2.mitosis_axis_remainder (M d z : ℝ) (hz : z > |d| / 2) :
  WavetimeP2.mitAxisU M d z - M / z = M * d ^ 2 / (4 * z * (z ^ 2 - d ^ 2 / 4))
WavetimeP2.mitosis_twoMonopole_dipole_vanishes (M d : ℝ) :
  Filter.Tendsto (fun z => z ^ 2 * (WavetimeP2.mitAxisU M d z - M / z)) Filter.atTop (nhds 0)
WavetimeP2.mitosis_twoMonopole_quadrupole_nonzero (M d : ℝ) :
  Filter.Tendsto (fun z => z ^ 3 * (WavetimeP2.mitAxisU M d z - M / z)) Filter.atTop (nhds (M * d ^ 2 / 4))
WavetimeP2.mitosis_twoMonopole_dipole_vanishes_quadrupole_nonzero (M d : ℝ) :
  Filter.Tendsto (fun z => z ^ 2 * (WavetimeP2.mitAxisU M d z - M / z)) Filter.atTop (nhds 0) ∧
    Filter.Tendsto (fun z => z ^ 3 * (WavetimeP2.mitAxisU M d z - M / z)) Filter.atTop (nhds (M * d ^ 2 / 4))
WavetimeP2.mitEquatorU (M d rho : ℝ) : ℝ
WavetimeP2.mitosis_equator_quadrupole (M d : ℝ) (hd : d ≠ 0) :
  Filter.Tendsto (fun rho => rho ^ 3 * (WavetimeP2.mitEquatorU M d rho - M / rho)) Filter.atTop
    (nhds (-(M * d ^ 2) / 8))
WavetimeP2.dipoleU (p : ℝ) : ℝ
WavetimeP2.dipoleDU (p : ℝ) : Fin 3 → ℝ
WavetimeP2.dipoleDDU (p : ℝ) : Fin 3 → Fin 3 → ℝ
WavetimeP2.dipole_laplace (p : ℝ) : ∑ k, WavetimeP2.dipoleDDU p k k = 0
WavetimeP2.conformallyFlat_dipole_noGo {p : ℝ} (hp : p ≠ 0) :
  WavetimeP2.staticVacuumResidual (WavetimeP2.dipoleU p) (WavetimeP2.dipoleDU p) (WavetimeP2.dipoleDDU p) 2 2 =
      -4 * p ^ 2 ∧
    WavetimeP2.staticVacuumResidual (WavetimeP2.dipoleU p) (WavetimeP2.dipoleDU p) (WavetimeP2.dipoleDDU p) 2 2 ≠ 0
WavetimeP2.mitosisMidU (M d : ℝ) : ℝ
WavetimeP2.mitosisMidDU : Fin 3 → ℝ
WavetimeP2.mitosisMidDDU (M d : ℝ) (i j : Fin 3) : ℝ
WavetimeP2.mitosisMid_symm (M d : ℝ) (i j : Fin 3) : WavetimeP2.mitosisMidDDU M d i j = WavetimeP2.mitosisMidDDU M d j i
WavetimeP2.mitosisMid_laplace (M d : ℝ) : ∑ k, WavetimeP2.mitosisMidDDU M d k k = 0
WavetimeP2.conformallyFlat_mitosis_noGo {M d : ℝ} (hM : M > 0) (hd : d > 0) :
  WavetimeP2.staticVacuumResidual (WavetimeP2.mitosisMidU M d) WavetimeP2.mitosisMidDU (WavetimeP2.mitosisMidDDU M d) 2
        2 ≠
      0 ∧
    WavetimeP2.staticVacuumResidual (WavetimeP2.mitosisMidU M d) WavetimeP2.mitosisMidDU (WavetimeP2.mitosisMidDDU M d)
        0 0 ≠
      0
WavetimeP2.tr3 (K : Fin 3 → Fin 3 → ℝ) : ℝ
WavetimeP2.norm3 (K : Fin 3 → Fin 3 → ℝ) : ℝ
WavetimeP2.traceless3 (K : Fin 3 → Fin 3 → ℝ) (i j : Fin 3) : ℝ
WavetimeP2.shearNorm3 (K : Fin 3 → Fin 3 → ℝ) : ℝ
WavetimeP2.adm_kinetic_multipole_split (K : Fin 3 → Fin 3 → ℝ) :
  WavetimeP2.norm3 K - WavetimeP2.tr3 K ^ 2 = -(2 / 3) * WavetimeP2.tr3 K ^ 2 + WavetimeP2.shearNorm3 K
WavetimeP2.metricTraceDiag (g : Fin 3 → ℝ) (K : Fin 3 → Fin 3 → ℝ) : ℝ
WavetimeP2.metricKnormDiag (g : Fin 3 → ℝ) (K : Fin 3 → Fin 3 → ℝ) : ℝ
WavetimeP2.tracelessDiag (g : Fin 3 → ℝ) (K : Fin 3 → Fin 3 → ℝ) (i j : Fin 3) : ℝ
WavetimeP2.shearNormDiag (g : Fin 3 → ℝ) (K : Fin 3 → Fin 3 → ℝ) : ℝ
WavetimeP2.adm_kinetic_multipole_split_diag (g : Fin 3 → ℝ) (K : Fin 3 → Fin 3 → ℝ) (hg : ∀ (i : Fin 3), g i ≠ 0) :
  WavetimeP2.metricKnormDiag g K - WavetimeP2.metricTraceDiag g K ^ 2 =
    -(2 / 3) * WavetimeP2.metricTraceDiag g K ^ 2 + WavetimeP2.shearNormDiag g K
WavetimeP2.shearNormDiag_nonneg (g : Fin 3 → ℝ) (K : Fin 3 → Fin 3 → ℝ) (hg : ∀ (i : Fin 3), 0 < g i) :
  0 ≤ WavetimeP2.shearNormDiag g K
WavetimeP2.monopoleKinetic_nonpos (Ktr : ℝ) : -(2 / 3) * Ktr ^ 2 ≤ 0
WavetimeP2.admLagrangian (sqrtG G R Lam rho EijE E2 τ : ℝ) : ℝ
WavetimeP2.admLagrangian_hasDerivAt (sqrtG G R Lam rho EijE E2 τ : ℝ) (hτ : τ ≠ 0) :
  HasDerivAt (fun t => WavetimeP2.admLagrangian sqrtG G R Lam rho EijE E2 t)
    (sqrtG / (16 * Real.pi * G) * (-(EijE - E2) / (4 * τ ^ 2) + (R - 2 * Lam)) - sqrtG * rho) τ
WavetimeP2.adm_hamiltonian_from_tick_variation {sqrtG G R Lam rho EijE E2 τ : ℝ} (hτ : τ ≠ 0) (hsqrt : sqrtG ≠ 0)
  (hG : G ≠ 0) :
  HasDerivAt (fun t => WavetimeP2.admLagrangian sqrtG G R Lam rho EijE E2 t) 0 τ ↔
    R - (EijE - E2) / (4 * τ ^ 2) = 16 * Real.pi * G * rho + 2 * Lam
WavetimeP2.sum_by_parts_equiv.{u_1} {G : Type u_1} [Fintype G] (σ : G ≃ G) (f g : G → ℝ) :
  ∑ x, f x * (g (σ x) - g x) = ∑ x, (f (σ.symm x) - f x) * g x
WavetimeP2.momVariation.{u_1} {G : Type u_1} [Fintype G] (σ : Fin 3 → G ≃ G) (π : Fin 3 → Fin 3 → G → ℝ)
  (δβ : Fin 3 → G → ℝ) : ℝ
WavetimeP2.divPi.{u_1} {G : Type u_1} (σ : Fin 3 → G ≃ G) (π : Fin 3 → Fin 3 → G → ℝ) (i j : Fin 3) (x : G) : ℝ
WavetimeP2.momVariation_eq_two_div.{u_1} {G : Type u_1} [Fintype G] (σ : Fin 3 → G ≃ G) (π : Fin 3 → Fin 3 → G → ℝ)
  (hπsym : ∀ (i j : Fin 3) (x : G), π i j x = π j i x) (δβ : Fin 3 → G → ℝ) :
  WavetimeP2.momVariation σ π δβ = 2 * ∑ x, ∑ j, (∑ i, WavetimeP2.divPi σ π i j x) * δβ j x
WavetimeP2.adm_momentum_from_shift_variation.{u_1} {G : Type u_1} [Fintype G] [DecidableEq G] (σ : Fin 3 → G ≃ G)
  (π : Fin 3 → Fin 3 → G → ℝ) (hπsym : ∀ (i j : Fin 3) (x : G), π i j x = π j i x) (J : Fin 3 → G → ℝ) (G0 : ℝ)
  (hG0 : G0 ≠ 0) :
  (∀ (δβ : Fin 3 → G → ℝ), 1 / (16 * Real.pi * G0) * WavetimeP2.momVariation σ π δβ - ∑ x, ∑ j, J j x * δβ j x = 0) ↔
    ∀ (j : Fin 3) (x : G), ∑ i, WavetimeP2.divPi σ π i j x = 8 * Real.pi * G0 * J j x
WavetimeP2.frwKij (a H : ℝ) (i j : Fin 3) : ℝ
WavetimeP2.frw_friedmann_from_adm_variation {a H G rho Lam : ℝ} (ha : a ≠ 0) :
  0 + WavetimeP2.metricTraceDiag (fun x => a ^ 2) (WavetimeP2.frwKij a H) ^ 2 -
        WavetimeP2.metricKnormDiag (fun x => a ^ 2) (WavetimeP2.frwKij a H) =
      16 * Real.pi * G * rho + 2 * Lam ↔
    H ^ 2 = 8 * Real.pi * G * rho / 3 + Lam / 3
WavetimeP2.frwLagrangian (G Lam a adot τ : ℝ) : ℝ
WavetimeP2.frwLagrangian_hasDerivAt_a {G Lam a adot τ : ℝ} (_hG : G ≠ 0) (_hτ : τ ≠ 0) :
  HasDerivAt (fun x => WavetimeP2.frwLagrangian G Lam x adot τ)
    (1 / (16 * Real.pi * G) * (-6 * adot ^ 2 / τ - 6 * Lam * τ * a ^ 2)) a
WavetimeP2.frwLagrangian_hasDerivAt_adot {G Lam a adot τ : ℝ} (_hG : G ≠ 0) (_hτ : τ ≠ 0) :
  HasDerivAt (fun x => WavetimeP2.frwLagrangian G Lam a x τ) (1 / (16 * Real.pi * G) * (-12 * a * adot / τ)) adot
WavetimeP2.frwLagrangian_euler_lagrange_pieces {G Lam a v : ℝ} (hG : G ≠ 0) :
  deriv (fun x => WavetimeP2.frwLagrangian G Lam x v 1) a = 1 / (16 * Real.pi * G) * (-6 * v ^ 2 - 6 * Lam * a ^ 2) ∧
    deriv (fun x => WavetimeP2.frwLagrangian G Lam a x 1) v = 1 / (16 * Real.pi * G) * (-12 * a * v)
WavetimeP2.frw_accel_from_euler_lagrange {G Lam rho p a v acc : ℝ} (hG : 0 < G) (ha : 0 < a)
  (hFried : v ^ 2 / a ^ 2 = 8 * Real.pi * G * rho / 3 + Lam / 3)
  (hEL : -(6 / (16 * Real.pi * G)) * (v ^ 2 + 2 * a * acc) + 6 * Lam / (16 * Real.pi * G) * a ^ 2 - 3 * a ^ 2 * p = 0) :
  acc / a = Lam / 3 - 4 * Real.pi * G / 3 * (rho + 3 * p)
WavetimeP2.ttH (hp hx : ℝ) (i j : Fin 3) : ℝ
WavetimeP2.ttH_trace_zero (hp hx : ℝ) : ∑ i, WavetimeP2.ttH hp hx i i = 0
WavetimeP2.ttH_transverse (hp hx : ℝ) (i : Fin 3) : WavetimeP2.ttH hp hx i 2 = 0
WavetimeP2.tt_kinetic_contraction (hpd hxd : ℝ) :
  ∑ i, ∑ j, 1 / 2 * WavetimeP2.ttH hpd hxd i j * (1 / 2 * WavetimeP2.ttH hpd hxd i j) = 1 / 2 * (hpd ^ 2 + hxd ^ 2)
WavetimeP2.tt_gradient_contraction (hpz hxz : ℝ) :
  1 / 4 * ∑ i, ∑ j, WavetimeP2.ttH hpz hxz i j * WavetimeP2.ttH hpz hxz i j = 1 / 2 * (hpz ^ 2 + hxz ^ 2)
WavetimeP2.tt_wave_action_from_adm_linearization (hpdot hxdot hpz hxz : ℝ) :
  ∑ i, ∑ j, 1 / 2 * WavetimeP2.ttH hpdot hxdot i j * (1 / 2 * WavetimeP2.ttH hpdot hxdot i j) -
      1 / 4 * ∑ i, ∑ j, WavetimeP2.ttH hpz hxz i j * WavetimeP2.ttH hpz hxz i j =
    1 / 2 * (hpdot ^ 2 + hxdot ^ 2) - 1 / 2 * (hpz ^ 2 + hxz ^ 2)
WavetimeP2.thetaGauss (t : ℝ) : ℝ
WavetimeP2.thetaWeighted (t : ℝ) : ℝ
WavetimeP2.summable_thetaGauss {t : ℝ} (ht : 0 < t) : Summable fun n => Real.exp (-Real.pi * t * ↑n ^ 2)
WavetimeP2.summable_thetaWeighted {t : ℝ} (ht : 0 < t) : Summable fun n => ↑n ^ 2 * Real.exp (-Real.pi * t * ↑n ^ 2)
WavetimeP2.thetaGauss_hasDerivAt {t : ℝ} (ht : 0 < t) :
  HasDerivAt WavetimeP2.thetaGauss (-Real.pi * WavetimeP2.thetaWeighted t) t
WavetimeP2.thetaGauss_symm {a : ℝ} (ha : 0 < a) :
  WavetimeP2.thetaGauss a = a ^ (-(1 / 2)) * WavetimeP2.thetaGauss (1 / a)
WavetimeP2.thetaWeighted_functional {a : ℝ} (ha : 0 < a) :
  WavetimeP2.thetaWeighted a =
    1 / (2 * Real.pi) * a ^ (-(3 / 2)) * WavetimeP2.thetaGauss (1 / a) -
      a ^ (-(5 / 2)) * WavetimeP2.thetaWeighted (1 / a)
WavetimeP2.thetaWeighted_eq_two_mul_tsum_nat {c : ℝ} (hc : 0 < c) :
  WavetimeP2.thetaWeighted (c / Real.pi) = 2 * ∑' (n : ℕ), (↑n + 1) ^ 2 * Real.exp (-c * (↑n + 1) ^ 2)
WavetimeP2.heatZ3S3 (r ε : ℝ) : ℝ
WavetimeP2.heatZ3S3_spectral_identity {r ε : ℝ} (hr : r ≠ 0) (hε : 0 < ε) :
  WavetimeP2.heatZ3S3 r ε = 1 / 2 * Real.exp (ε / r ^ 2) * WavetimeP2.thetaWeighted (ε / (Real.pi * r ^ 2))
WavetimeP2.thetaGauss_eq_one_add_two_mul_tsum_nat {c : ℝ} (hc : 0 < c) :
  WavetimeP2.thetaGauss (c / Real.pi) = 1 + 2 * ∑' (n : ℕ), Real.exp (-c * (↑n + 1) ^ 2)
WavetimeP2.thetaDecayC : ℝ
WavetimeP2.thetaWeighted_le_decay {t : ℝ} (ht : 1 ≤ t) :
  WavetimeP2.thetaWeighted t ≤ WavetimeP2.thetaDecayC * Real.exp (-Real.pi * t)
WavetimeP2.thetaGauss_ge_one {t : ℝ} (ht : 0 < t) : 1 ≤ WavetimeP2.thetaGauss t
WavetimeP2.thetaGauss_le_one_add {t : ℝ} (ht : 1 ≤ t) :
  WavetimeP2.thetaGauss t ≤ 1 + 2 * (Real.exp (-Real.pi * t) / (1 - Real.exp (-Real.pi * t)))
WavetimeP2.tendsto_thetaGauss_atTop : Filter.Tendsto WavetimeP2.thetaGauss Filter.atTop (nhds 1)
WavetimeP2.thetaWeighted_nonneg (t : ℝ) : 0 ≤ WavetimeP2.thetaWeighted t
WavetimeP2.tendsto_thetaWeighted_atTop : Filter.Tendsto WavetimeP2.thetaWeighted Filter.atTop (nhds 0)
WavetimeP2.tendsto_div_r2_nhdsGT_zero {r : ℝ} (hr : 0 < r) :
  Filter.Tendsto (fun ε => ε / r ^ 2) (nhdsWithin 0 (Set.Ioi 0)) (nhdsWithin 0 (Set.Ioi 0))
WavetimeP2.tendsto_exp_div_r2_sub_one_div {r : ℝ} (hr : 0 < r) :
  Filter.Tendsto (fun ε => (Real.exp (ε / r ^ 2) - 1) / ε) (nhdsWithin 0 (Set.Ioi 0)) (nhds (1 / r ^ 2))
WavetimeP2.thetaGaussDecayC : ℝ
WavetimeP2.thetaGauss_sub_one_le_decay {t : ℝ} (ht : 1 ≤ t) :
  WavetimeP2.thetaGauss t - 1 ≤ WavetimeP2.thetaGaussDecayC * Real.exp (-Real.pi * t)
WavetimeP2.tendsto_t_mul_thetaWeighted : Filter.Tendsto (fun t => t * WavetimeP2.thetaWeighted t) Filter.atTop (nhds 0)
WavetimeP2.tendsto_t2_mul_thetaWeighted :
  Filter.Tendsto (fun t => t ^ 2 * WavetimeP2.thetaWeighted t) Filter.atTop (nhds 0)
WavetimeP2.heatKernel_scaled_eq {r ε : ℝ} (hr : 0 < r) (hε : 0 < ε) :
  (4 * Real.pi * ε) ^ (3 / 2) / (2 * Real.pi ^ 2 * r ^ 3) * WavetimeP2.heatZ3S3 r ε =
    Real.exp (ε / r ^ 2) *
      (WavetimeP2.thetaGauss (Real.pi * r ^ 2 / ε) -
        2 * Real.pi * (Real.pi * r ^ 2 / ε) * WavetimeP2.thetaWeighted (Real.pi * r ^ 2 / ε))
WavetimeP2.heatKernel3D_S3_seeley_dewitt_a0_a1 (r : ℝ) (hr : 0 < r) :
  Filter.Tendsto (fun ε => (4 * Real.pi * ε) ^ (3 / 2) / (2 * Real.pi ^ 2 * r ^ 3) * WavetimeP2.heatZ3S3 r ε)
      (nhdsWithin 0 (Set.Ioi 0)) (nhds 1) ∧
    Filter.Tendsto
      (fun ε => ((4 * Real.pi * ε) ^ (3 / 2) / (2 * Real.pi ^ 2 * r ^ 3) * WavetimeP2.heatZ3S3 r ε - 1) / ε)
      (nhdsWithin 0 (Set.Ioi 0)) (nhds (1 / r ^ 2))
WavetimeP2.relativeTickCochain.{u_1} {P : Type u_1} (n : P → ℝ) (p q : P) : ℝ
WavetimeP2.relativeTickTransport.{u_1} {P : Type u_1} (z : ℝ) (n : P → ℝ) (p q : P) : ℝ
WavetimeP2.relativeTickCochain_invariant_shift.{u_1} {P : Type u_1} (n : P → ℝ) (C : ℝ) (p q : P) :
  WavetimeP2.relativeTickCochain (fun x => n x + C) p q = WavetimeP2.relativeTickCochain n p q
WavetimeP2.relativeTickCochain_antisymm.{u_1} {P : Type u_1} (n : P → ℝ) (p q : P) :
  WavetimeP2.relativeTickCochain n p q = -WavetimeP2.relativeTickCochain n q p
WavetimeP2.relativeTickTransport_cocycle.{u_1} {P : Type u_1} (z : ℝ) (n : P → ℝ) (p q r : P) :
  WavetimeP2.relativeTickTransport z n p q * WavetimeP2.relativeTickTransport z n q r =
    WavetimeP2.relativeTickTransport z n p r
WavetimeP2.relativeTickTransport_antisymm.{u_1} {P : Type u_1} (z : ℝ) (n : P → ℝ) (p q : P) :
  WavetimeP2.relativeTickTransport z n p q * WavetimeP2.relativeTickTransport z n q p = 1
WavetimeP2.relativeTickTransport_cycle_trivial.{u_1} {P : Type u_1} (z : ℝ) (n : P → ℝ) (p q r : P) :
  WavetimeP2.relativeTickTransport z n p q * WavetimeP2.relativeTickTransport z n q r *
      WavetimeP2.relativeTickTransport z n r p =
    1
WavetimeP2.relativeTickTransport_self.{u_1} {P : Type u_1} (z : ℝ) (n : P → ℝ) (p : P) :
  WavetimeP2.relativeTickTransport z n p p = 1
WavetimeP2.ballVolS3 (a r : ℝ) : ℝ
WavetimeP2.ballVolH3 (a r : ℝ) : ℝ
WavetimeP2.ballVolume_S3_ricciScalar_defect {a : ℝ} (ha : 0 < a) :
  Filter.Tendsto (fun r => (1 - WavetimeP2.ballVolS3 a r / (4 / 3 * Real.pi * r ^ 3)) / r ^ 2)
    (nhdsWithin 0 (Set.Ioi 0)) (nhds (6 / a ^ 2 / 30))
WavetimeP2.ballVolume_H3_ricciScalar_defect {a : ℝ} (ha : 0 < a) :
  Filter.Tendsto (fun r => (1 - WavetimeP2.ballVolH3 a r / (4 / 3 * Real.pi * r ^ 3)) / r ^ 2)
    (nhdsWithin 0 (Set.Ioi 0)) (nhds (-6 / a ^ 2 / 30))
WavetimeP2.kronecker3 (i j : Fin 3) : ℝ
WavetimeP2.trace3 (M : Fin 3 → Fin 3 → ℝ) : ℝ
WavetimeP2.tracelessPart (M : Fin 3 → Fin 3 → ℝ) (i j : Fin 3) : ℝ
WavetimeP2.symmetric_trace_traceless_decomp (M : Fin 3 → Fin 3 → ℝ) :
  (∀ (i j : Fin 3), M i j = WavetimeP2.trace3 M / 3 * WavetimeP2.kronecker3 i j + WavetimeP2.tracelessPart M i j) ∧
    ∑ i, WavetimeP2.tracelessPart M i i = 0
WavetimeP2.symmetric3Basis (k : Fin 6) : Fin 3 → Fin 3 → ℝ
WavetimeP2.symmetric3Basis_linearIndependent : LinearIndependent ℝ WavetimeP2.symmetric3Basis
WavetimeP2.symmetric3Basis_span (M : Fin 3 → Fin 3 → ℝ) (hM : ∀ (i j : Fin 3), M i j = M j i) :
  ∃ c, ∀ (i j : Fin 3), M i j = ∑ k, c k * WavetimeP2.symmetric3Basis k i j
WavetimeP2.weaveCellModeBasis (k : Fin 10) : Fin 10 → ℝ
WavetimeP2.cubicStarContact : Fin 6 → Fin 3 → ℝ
WavetimeP2.hexStarContact : Fin 12 → Fin 3 → ℝ
WavetimeP2.cubicStarContact_sum_zero (i : Fin 3) : ∑ k, WavetimeP2.cubicStarContact k i = 0
WavetimeP2.cubicStarContact_second_moment (i j : Fin 3) :
  ∑ k, WavetimeP2.cubicStarContact k i * WavetimeP2.cubicStarContact k j = 2 * WavetimeP2.kronecker3 i j
WavetimeP2.hexStarContact_sum_zero (i : Fin 3) : ∑ k, WavetimeP2.hexStarContact k i = 0
WavetimeP2.hexStarContact_second_moment (i j : Fin 3) :
  ∑ k, WavetimeP2.hexStarContact k i * WavetimeP2.hexStarContact k j = 4 * WavetimeP2.kronecker3 i j
WavetimeP2.FiniteCoupling.{u_1} {V : Type u_1} [Fintype V] (μ ν : V → ℝ) (π : V → V → ℝ) : Prop
WavetimeP2.finiteTransportCost.{u_1} {V : Type u_1} [Fintype V] (d π : V → V → ℝ) : ℝ
WavetimeP2.finiteDualValue.{u_1} {V : Type u_1} [Fintype V] (f μ ν : V → ℝ) : ℝ
WavetimeP2.finiteLipschitz1.{u_1} {V : Type u_1} (d : V → V → ℝ) (f : V → ℝ) : Prop
WavetimeP2.finite_coupling_cost_ge_dual.{u_1} {V : Type u_1} [Fintype V] {d : V → V → ℝ}
  {μ ν : V → ℝ} {π : V → V → ℝ} {f : V → ℝ}
  (hπ : WavetimeP2.FiniteCoupling μ ν π) (hf : WavetimeP2.finiteLipschitz1 d f) :
  WavetimeP2.finiteDualValue f μ ν ≤ WavetimeP2.finiteTransportCost d π
WavetimeP2.cycle6Dist (i j : Fin 6) : ℝ
WavetimeP2.muC6_0 (i : Fin 6) : ℝ
WavetimeP2.muC6_1 (i : Fin 6) : ℝ
WavetimeP2.piC6 (i j : Fin 6) : ℝ
WavetimeP2.fC6 (i : Fin 6) : ℝ
WavetimeP2.optimalCost_C6 :
  WavetimeP2.finiteTransportCost WavetimeP2.cycle6Dist WavetimeP2.piC6 = 1 ∧
    ∀ (π : Fin 6 → Fin 6 → ℝ), WavetimeP2.FiniteCoupling WavetimeP2.muC6_0 WavetimeP2.muC6_1 π →
      1 ≤ WavetimeP2.finiteTransportCost WavetimeP2.cycle6Dist π
WavetimeP2.k3Dist (i j : Fin 3) : ℝ
WavetimeP2.piK3 (i j : Fin 3) : ℝ
WavetimeP2.optimalCost_K3 :
  WavetimeP2.finiteTransportCost WavetimeP2.k3Dist WavetimeP2.piK3 = 1 / 4 ∧
    ∀ (π : Fin 3 → Fin 3 → ℝ), WavetimeP2.FiniteCoupling WavetimeP2.muK3_0 WavetimeP2.muK3_1 π →
      1 / 4 ≤ WavetimeP2.finiteTransportCost WavetimeP2.k3Dist π
WavetimeP2.treeDist (i j : Fin 6) : ℝ
WavetimeP2.piS2 (i j : Fin 6) : ℝ
WavetimeP2.optimalCost_S2 :
  WavetimeP2.finiteTransportCost WavetimeP2.treeDist WavetimeP2.piS2 = 3 / 2 ∧
    ∀ (π : Fin 6 → Fin 6 → ℝ), WavetimeP2.FiniteCoupling WavetimeP2.muS2_0 WavetimeP2.muS2_1 π →
      3 / 2 ≤ WavetimeP2.finiteTransportCost WavetimeP2.treeDist π
WavetimeP2.weaveCell_multipole_10modes :
  (∀ (M : Fin 3 → Fin 3 → ℝ),
      (∀ (i j : Fin 3), M i j = WavetimeP2.trace3 M / 3 * WavetimeP2.kronecker3 i j +
        WavetimeP2.tracelessPart M i j) ∧ ∑ i, WavetimeP2.tracelessPart M i i = 0) ∧
    LinearIndependent ℝ WavetimeP2.symmetric3Basis ∧
      LinearIndependent ℝ WavetimeP2.weaveCellModeBasis ∧
        (∀ (i : Fin 3), ∑ k, WavetimeP2.cubicStarContact k i = 0) ∧
          (∀ (i : Fin 3), ∑ k, WavetimeP2.hexStarContact k i = 0) ∧
            (∀ (i j : Fin 3),
              ∑ k, WavetimeP2.cubicStarContact k i * WavetimeP2.cubicStarContact k j =
                2 * WavetimeP2.kronecker3 i j) ∧
              ∀ (i j : Fin 3),
                ∑ k, WavetimeP2.hexStarContact k i * WavetimeP2.hexStarContact k j =
                  4 * WavetimeP2.kronecker3 i j
WavetimeP2.ollivierCurvature (edgeLength w1 : ℝ) : ℝ
WavetimeP2.ollivierRicci_signed_examples :
  WavetimeP2.ollivierCurvature 1 (WavetimeP2.finiteTransportCost WavetimeP2.cycle6Dist WavetimeP2.piC6) = 0 ∧
    0 < WavetimeP2.ollivierCurvature 1 (WavetimeP2.finiteTransportCost WavetimeP2.k3Dist WavetimeP2.piK3) ∧
      WavetimeP2.ollivierCurvature 1 (WavetimeP2.finiteTransportCost WavetimeP2.treeDist WavetimeP2.piS2) < 0
WavetimeP2.tick (m : ℝ) : ℝ
WavetimeP2.lightSpeed (c m : ℝ) : ℝ
WavetimeP2.cellFreeEnergy (ρ κ Q V : ℝ) : ℝ
WavetimeP2.cellFreeEnergy_hasDerivAt (ρ κ Q V : ℝ) (hV : V ≠ 0) :
  HasDerivAt (fun V' => WavetimeP2.cellFreeEnergy ρ κ Q V') (ρ - κ * Q ^ 2 / V ^ 2) V
WavetimeP2.criticalVolume (ρ κ Q : ℝ) : ℝ
WavetimeP2.cellFreeEnergy_unique_min {ρ κ Q : ℝ} (hρ : 0 < ρ) (hκ : 0 < κ) (hQ : 0 < Q) (V : ℝ) :
  0 < V →
    WavetimeP2.cellFreeEnergy ρ κ Q (WavetimeP2.criticalVolume ρ κ Q) ≤ WavetimeP2.cellFreeEnergy ρ κ Q V ∧
      (WavetimeP2.cellFreeEnergy ρ κ Q V = WavetimeP2.cellFreeEnergy ρ κ Q (WavetimeP2.criticalVolume ρ κ Q) ↔
        V = WavetimeP2.criticalVolume ρ κ Q)
WavetimeP2.mitosis_threshold_iff {ρ κ Q V : ℝ} (hρ : 0 < ρ) (hκ : 0 < κ) (hQ : 0 < Q) (hV : 0 < V) :
  WavetimeP2.cellFreeEnergy ρ κ Q (2 * V) < WavetimeP2.cellFreeEnergy ρ κ Q V ↔ √(2 * ρ / κ) < Q / V
WavetimeP2.mitosisStep (m mcrit : ℝ) : ℝ
WavetimeP2.mitosisStep_below_crit {m mcrit : ℝ} (hmc : 0 < mcrit) (hm : m ≤ 2 * mcrit) :
  WavetimeP2.mitosisStep m mcrit ≤ mcrit
WavetimeP2.mitosisStep_fixed_of_le_crit {m mcrit : ℝ} (hm : m ≤ mcrit) : WavetimeP2.mitosisStep m mcrit = m
WavetimeP2.mitosis_lightSpeed_floor {c ρ κ mcrit m : ℝ} (hc : 0 < c) (hρ : 0 < ρ) (hκ : 0 < κ)
  (hmc_def : mcrit = √(2 * ρ / κ)) (hm0 : 0 ≤ m) (hm : m ≤ mcrit) :
  WavetimeP2.lightSpeed c m ≥ c / (1 + √(2 * ρ / κ)) ∧ 0 < c / (1 + √(2 * ρ / κ))
WavetimeP2.vacuumEnergy (ρ V : ℝ) : ℝ
WavetimeP2.mitosis_chemicalPotential_eos_neg_one {ρ V : ℝ} (hρ : ρ ≠ 0) :
  deriv (WavetimeP2.vacuumEnergy ρ) V = ρ ∧
    -deriv (WavetimeP2.vacuumEnergy ρ) V = -ρ ∧ -deriv (WavetimeP2.vacuumEnergy ρ) V / ρ = -1
WavetimeP2.imperfect_containment_w_eff {ρ0 δ a : ℝ} (hρ0 : 0 < ρ0) (ha : 0 < a) :
  have ρ := fun a => ρ0 * a ^ (-δ);
  have E := fun a => ρ a * a ^ 3;
  have p := fun a => -(1 / (3 * a ^ 2)) * deriv E a;
  p a / ρ a = -1 + δ / 3
WavetimeP2.multipoleEnergy (C : ℝ) (ℓ : ℕ) (V : ℝ) : ℝ
WavetimeP2.multipole_exterior_energy_scaling {C₁ C₂ : ℝ} (hC₁ : 0 < C₁) (hC₂ : 0 < C₂) {ℓ₁ ℓ₂ : ℕ} (hℓ : ℓ₁ < ℓ₂) :
  Filter.Tendsto (fun V => WavetimeP2.multipoleEnergy C₂ ℓ₂ V / WavetimeP2.multipoleEnergy C₁ ℓ₁ V)
    (nhdsWithin 0 (Set.Ioi 0)) Filter.atTop
WavetimeP2.anisoFreeEnergy (ρ κ ax ay az Qx Qy Qz : ℝ) : ℝ
WavetimeP2.isoMitosis (ax ay az : ℝ) : ℝ × ℝ × ℝ
WavetimeP2.axialMitosis (ax ay az : ℝ) : ℝ × ℝ × ℝ
WavetimeP2.mitosis_both_double_volume (ax ay az : ℝ) :
  (WavetimeP2.isoMitosis ax ay az).1 * (WavetimeP2.isoMitosis ax ay az).2.1 * (WavetimeP2.isoMitosis ax ay az).2.2 =
      2 * (ax * ay * az) ∧
    (WavetimeP2.axialMitosis ax ay az).1 * (WavetimeP2.axialMitosis ax ay az).2.1 *
        (WavetimeP2.axialMitosis ax ay az).2.2 =
      2 * (ax * ay * az)
WavetimeP2.axial_vs_isotropic_mitosis_beats_quadrupole {ρ κ ax ay az Qx Qy Qz : ℝ} (hκ : 0 < κ) (hax : 0 < ax)
  (hay : 0 < ay) (haz : 0 < az) :
  (WavetimeP2.anisoFreeEnergy ρ κ (WavetimeP2.axialMitosis ax ay az).1 (WavetimeP2.axialMitosis ax ay az).2.1
          (WavetimeP2.axialMitosis ax ay az).2.2 Qx Qy Qz <
        WavetimeP2.anisoFreeEnergy ρ κ (WavetimeP2.isoMitosis ax ay az).1 (WavetimeP2.isoMitosis ax ay az).2.1
          (WavetimeP2.isoMitosis ax ay az).2.2 Qx Qy Qz ↔
      (3 / 4 - (1 - 2 ^ (-(2 / 3)))) * (Qz / az) ^ 2 > (1 - 2 ^ (-(2 / 3))) * ((Qx / ax) ^ 2 + (Qy / ay) ^ 2)) ∧
    (WavetimeP2.anisoFreeEnergy ρ κ (WavetimeP2.axialMitosis ax ay az).1 (WavetimeP2.axialMitosis ax ay az).2.1
          (WavetimeP2.axialMitosis ax ay az).2.2 Qx Qy Qz <
        WavetimeP2.anisoFreeEnergy ρ κ ax ay az Qx Qy Qz ↔
      ρ * (ax * ay * az) < 3 / 4 * κ * (Qz / az) ^ 2)
WavetimeP2.quadrupoleVariance (qx qy qz : ℝ) : ℝ
WavetimeP2.axial_mitosis_reduces_quadrupole_variance {qx qy qz : ℝ} (hz : 0 < qz) (hbig : qz ≥ 2 * (qx + qy + qz) / 3) :
  WavetimeP2.quadrupoleVariance qx qy (qz / 2) < WavetimeP2.quadrupoleVariance qx qy qz
WavetimeP2.domainVolume.{u_1} {P : Type u_1} [Fintype P] (V : P → ℝ) : ℝ
WavetimeP2.volumeAvg.{u_1} {P : Type u_1} [Fintype P] (V f : P → ℝ) : ℝ
WavetimeP2.volumeVar.{u_1} {P : Type u_1} [Fintype P] (V f : P → ℝ) : ℝ
WavetimeP2.qLocal.{u_1} {P : Type u_1} (G : ℝ) (ρ ρcell : P → ℝ) (p : P) : ℝ
WavetimeP2.buchertLambda.{u_1} {P : Type u_1} [Fintype P] (G : ℝ) (V H σ ρcell : P → ℝ) : ℝ
WavetimeP2.buchertKinematic.{u_1} {P : Type u_1} [Fintype P] (V H σ : P → ℝ) : ℝ
WavetimeP2.buchert_backreaction_with_shear.{u_1} {P : Type u_1} [Fintype P] (G : ℝ) (V H σ ρ ρcell Vddot : P → ℝ)
  (hV : WavetimeP2.domainVolume V ≠ 0)
  (hlocal : ∀ (p : P), Vddot p = (3 * WavetimeP2.qLocal G ρ ρcell p + 6 * H p ^ 2 - 2 * σ p ^ 2) * V p) :
  (∑ p, Vddot p) / (3 * WavetimeP2.domainVolume V) - 2 * WavetimeP2.volumeAvg V H ^ 2 =
    -(4 * Real.pi * G / 3) * WavetimeP2.volumeAvg V ρ + WavetimeP2.buchertLambda G V H σ ρcell / 3
WavetimeP2.buchert_shear_pos_iff.{u_1} {P : Type u_1} [Fintype P] (V H σ : P → ℝ) :
  WavetimeP2.buchertKinematic V H σ > 0 ↔ 3 * WavetimeP2.volumeVar V H > WavetimeP2.volumeAvg V fun p => σ p ^ 2
WavetimeP2.branchGm (u ε : ℝ) : ℝ
WavetimeP2.branchGtau (u ε : ℝ) : ℝ
WavetimeP2.branchG_uvFloored_matches_schwarzschild_sqrt {u : ℝ} (hu : 0 ≤ u) (hu1 : u < 1) :
  WavetimeP2.branchGtau u 0 = Real.sqrt (1 - 4 * u / (1 + u) ^ 2)
WavetimeP2.branchG_uvFloored_pos_everywhere {u ε : ℝ} (hu : 0 ≤ u) (hε : 0 < ε) :
  0 < WavetimeP2.branchGtau u ε ∧ WavetimeP2.branchGtau u ε ≤ 1
WavetimeP2.branchG_uvFloored_horizon_floor {ε : ℝ} (hε : 0 < ε) : WavetimeP2.branchGtau 1 ε = ε / (2 + ε)
WavetimeP2.branchG_uvFloored_exterior_error {u ε : ℝ} (hu : 0 ≤ u) (hu1 : u < 1) (hε : 0 < ε) :
  |WavetimeP2.branchGtau u ε - (1 - u) / (1 + u)| ≤ u * ε ^ 2 / (1 - u) ^ 2
WavetimeP2.branchG_uvFloored_numeric_certificate {ε : ℝ} (hε : 0 < ε) (hεle : ε ≤ 10 ^ (-5)) :
  |WavetimeP2.branchGtau (1 / 10) ε - 9 / 11| < 10 ^ (-9)
WavetimeP2.tidalF (M r : ℝ) : ℝ
WavetimeP2.tidalH (M r : ℝ) : ℝ
WavetimeP2.tidalODE (M H H' H'' r : ℝ) : ℝ
WavetimeP2.tidalH_hasDerivAt (M r : ℝ) : HasDerivAt (WavetimeP2.tidalH M) (2 * r - 2 * M) r
WavetimeP2.tidalH_deriv_hasDerivAt (M r : ℝ) : HasDerivAt (fun x => 2 * x - 2 * M) 2 r
WavetimeP2.tidalH_solves_ode {M r : ℝ} (hM : 0 < M) (hr : 2 * M < r) :
  WavetimeP2.tidalODE M (WavetimeP2.tidalH M r) (2 * r - 2 * M) 2 r = 0
WavetimeP2.tidalMatchingDet (M r0 : ℝ) : ℝ
WavetimeP2.tidalGrowingCoeff (M r0 H0 H0' : ℝ) : ℝ
WavetimeP2.tidalDecayingCoeff (M r0 H0 H0' : ℝ) : ℝ
WavetimeP2.tidalMatchingDet_ne_zero {M r0 : ℝ} (hM : 0 < M) (hr0 : 2 * M < r0) :
  WavetimeP2.tidalMatchingDet M r0 ≠ 0
WavetimeP2.tidal_matching_2x2 {M r0 H0 H0' : ℝ} (hdet : WavetimeP2.tidalMatchingDet M r0 ≠ 0) :
  WavetimeP2.tidalH M r0 * WavetimeP2.tidalGrowingCoeff M r0 H0 H0' +
      1 / r0 ^ 3 * WavetimeP2.tidalDecayingCoeff M r0 H0 H0' = H0 ∧
    (2 * r0 - 2 * M) * WavetimeP2.tidalGrowingCoeff M r0 H0 H0' +
      -3 / r0 ^ 4 * WavetimeP2.tidalDecayingCoeff M r0 H0 H0' = H0'
WavetimeP2.tidal_love_number_zero_vs_uv {M r0 : ℝ} (hM : 0 < M) (hr0 : 2 * M < r0) :
  WavetimeP2.tidalODE M (WavetimeP2.tidalH M r0) (2 * r0 - 2 * M) 2 r0 = 0 ∧
    HasDerivAt (WavetimeP2.tidalH M) (2 * r0 - 2 * M) r0 ∧ WavetimeP2.tidalDecayingCoeff M r0 1 0 ≠ 0
WavetimeP2.birefringenceBeta (alpha : ℝ) : ℝ
WavetimeP2.birefringencePowerSpectrum (Caa : ℝ) : ℝ
WavetimeP2.multipoleAveragePowerSpectrum (alpha : ℕ → ℝ) (N : ℕ) : ℝ
WavetimeP2.multipoleAveragePowerSpectrum_eq (alpha : ℕ → ℝ) (N : ℕ) :
  WavetimeP2.multipoleAveragePowerSpectrum alpha N =
    1 / 4 * ((∑ l ∈ Finset.range N, alpha l ^ 2) / ↑N)
WavetimeP2.birefringence_anisotropic_multipole_tracking {alpha0 alphal : ℝ} (halpha0 : alpha0 ≠ 0) :
  WavetimeP2.birefringenceBeta alphal / WavetimeP2.birefringenceBeta alpha0 = alphal / alpha0 ∧
    WavetimeP2.birefringencePowerSpectrum (alphal ^ 2) = 1 / 4 * alphal ^ 2
WavetimeP2.raychaudhuriDeltaArea (R σ2 A lam : ℝ) : ℝ
WavetimeP2.bekensteinHawkingDeltaS (G hbar ΔA : ℝ) : ℝ
WavetimeP2.unruhTemperature (hbar κ : ℝ) : ℝ
WavetimeP2.jacobson_clausius_raychaudhuri_einstein {G hbar kappa A lam Rkk sigma2 Tkk : ℝ} (hG : G ≠ 0)
  (hhbar : hbar ≠ 0) (hkappa : kappa ≠ 0) (hA : A ≠ 0) (hlam : lam ≠ 0)
  (hClausius :
    WavetimeP2.unruhTemperature hbar kappa *
        (WavetimeP2.bekensteinHawkingDeltaS G hbar (WavetimeP2.raychaudhuriDeltaArea Rkk sigma2 A lam) +
          A * lam ^ 2 * sigma2 / (8 * G * hbar)) =
      -A * lam ^ 2 * kappa * Tkk / 2) :
  Rkk = 8 * Real.pi * G * Tkk
WavetimeP2.carSign {n : ℕ} (i : Fin n) (S : Finset (Fin n)) : ℤ
WavetimeP2.carSign_insert_lt {n : ℕ} (i j : Fin n) (S : Finset (Fin n)) :
  WavetimeP2.carSign i (insert j S) = (if j < i ∧ j ∉ S then -1 else 1) * WavetimeP2.carSign i S
WavetimeP2.carSign_erase_lt {n : ℕ} (i j : Fin n) (S : Finset (Fin n)) :
  WavetimeP2.carSign i (S.erase j) = (if j < i ∧ j ∈ S then -1 else 1) * WavetimeP2.carSign i S
WavetimeP2.carSign_erase_ne {n : ℕ} {i j : Fin n} (hij : i ≠ j) (S : Finset (Fin n)) (hi : i ∈ S) (hj : j ∈ S) :
  WavetimeP2.carSign i S * WavetimeP2.carSign j (S.erase i) = -WavetimeP2.carSign j S * WavetimeP2.carSign i (S.erase j)
WavetimeP2.carSign_insert_other {n : ℕ} {i j : Fin n} (hij : i ≠ j) (S : Finset (Fin n)) (hi : i ∉ S) (hj : j ∉ S) :
  WavetimeP2.carSign i S * WavetimeP2.carSign j (insert i S) =
    -WavetimeP2.carSign j S * WavetimeP2.carSign i (insert j S)
WavetimeP2.carSign_erase_insert_ne {n : ℕ} {i j : Fin n} (hij : i ≠ j) (S : Finset (Fin n)) (hi : i ∈ S) (hj : j ∉ S) :
  WavetimeP2.carSign j S * WavetimeP2.carSign i (insert j S) +
      WavetimeP2.carSign i S * WavetimeP2.carSign j (S.erase i) =
    0
WavetimeP2.carSign_erase_insert_same {n : ℕ} (i : Fin n) (S : Finset (Fin n)) :
  WavetimeP2.carSign i S * WavetimeP2.carSign i (S.erase i) = 1
WavetimeP2.carL {n : ℕ} (i : Fin n) : (Finset (Fin n) → ℤ) →ₗ[ℤ] Finset (Fin n) → ℤ
WavetimeP2.carD {n : ℕ} (i : Fin n) : (Finset (Fin n) → ℤ) →ₗ[ℤ] Finset (Fin n) → ℤ
WavetimeP2.L_anticomm {n : ℕ} (i j : Fin n) :
  WavetimeP2.carL i ∘ₗ WavetimeP2.carL j + WavetimeP2.carL j ∘ₗ WavetimeP2.carL i = 0
WavetimeP2.D_anticomm {n : ℕ} (i j : Fin n) :
  WavetimeP2.carD i ∘ₗ WavetimeP2.carD j + WavetimeP2.carD j ∘ₗ WavetimeP2.carD i = 0
WavetimeP2.CAR_identity {n : ℕ} (i j : Fin n) :
  WavetimeP2.carD j ∘ₗ WavetimeP2.carL i + WavetimeP2.carL i ∘ₗ WavetimeP2.carD j = if i = j then LinearMap.id else 0
WavetimeP2.L_pauli {n : ℕ} (i : Fin n) : WavetimeP2.carL i ∘ₗ WavetimeP2.carL i = 0
WavetimeP2.D_pauli {n : ℕ} (i : Fin n) : WavetimeP2.carD i ∘ₗ WavetimeP2.carD i = 0
WavetimeP2.pauli_exclusion {n : ℕ} (i : Fin n) :
  WavetimeP2.carL i ∘ₗ WavetimeP2.carL i = 0 ∧ WavetimeP2.carD i ∘ₗ WavetimeP2.carD i = 0
WavetimeP2.integer_CAR_exterior_algebra :
  (∀ (n : ℕ) (i j : Fin n), WavetimeP2.carL i ∘ₗ WavetimeP2.carL j + WavetimeP2.carL j ∘ₗ WavetimeP2.carL i = 0) ∧
    (∀ (n : ℕ) (i j : Fin n), WavetimeP2.carD i ∘ₗ WavetimeP2.carD j + WavetimeP2.carD j ∘ₗ WavetimeP2.carD i = 0) ∧
      (∀ (n : ℕ) (i j : Fin n),
          WavetimeP2.carD j ∘ₗ WavetimeP2.carL i + WavetimeP2.carL i ∘ₗ WavetimeP2.carD j =
            if i = j then LinearMap.id else 0) ∧
        ∀ (n : ℕ) (i : Fin n), WavetimeP2.carL i ∘ₗ WavetimeP2.carL i = 0 ∧ WavetimeP2.carD i ∘ₗ WavetimeP2.carD i = 0
```

## Phase 1 polish fixes applied

- `dipoleDDU p 0 2 = dipoleDDU p 2 0 = -3 * p`, all other entries zero; `dipole_laplace` and `conformallyFlat_dipole_noGo` reproved unchanged at `-4 * p ^ 2`.
- Added `frwLagrangian_hasDerivAt_a`, `frwLagrangian_hasDerivAt_adot`, and `frwLagrangian_euler_lagrange_pieces`.
- Reworked `mitosis_chemicalPotential_eos_neg_one` to use `deriv (vacuumEnergy ρ) V = ρ`, `-(deriv ...) = -ρ`, and `(-(deriv ...)) / ρ = -1`.

## Phase 2 remediation (Orchestrator sign-off round)

- **Genuine finite-graph optimal transport in Part03:** added `FiniteCoupling`, `finiteTransportCost`, `finiteDualValue`, `finiteLipschitz1`, and the Kantorovich lower-bound theorem `finite_coupling_cost_ge_dual`. Explicit primal couplings and dual 1-Lipschitz certificates prove `optimalCost_C6` (`W₁ = 1`), `optimalCost_K3` (`W₁ = 1/4`), and `optimalCost_S2` (`W₁ = 3/2`). `ollivierRicci_signed_examples` now evaluates the curvature on these computed transport costs, giving curvatures `0`, `3/4`, and `-1/2`.
- **10-mode/contact geometry in Part03:** added the explicit symmetric six-basis `symmetric3Basis`, its linear independence and span; replaced `hexStarContact` with the exact 12 unit-neighbour contact vectors from the close-packed AB hexagonal mesh (§3.1): six basal directions plus three in each adjacent layer; proved zero net contact and isotropic second moments for both the six cubic-star directions (`2 δᵢⱼ`) and the exact AB 12-direction shell (`4 δᵢⱼ`); `weaveCell_multipole_10modes` now contains the trace/traceless decomposition, both basis independence results, and all contact-moment certificates.
- **Part05 upgrades:** added `branchG_uvFloored_matches_schwarzschild_sqrt`; defined the `2 × 2` tidal matching determinant, growing coefficient, and decaying coefficient by Cramer's rule with `tidalMatchingDet_ne_zero` and `tidal_matching_2x2`; added `multipoleAveragePowerSpectrum` and its exact `1/4` scaling identity.
- **Final verification:** `lake build WavetimeP2` completed successfully (18,266 jobs); lexical scan found zero forbidden tokens; every printed declaration depends only on `[propext, Classical.choice, Quot.sound]`.

## Part07 weave-shape / monodromy audit (`WavetimeP2/Part07.lean`)

Added the compact-weavespace shape test module and fixed the Weeks torsion value.

- `shapeTorsionOrder .Weeks = 25` (`H₁(Weeks; ℤ) ≅ ℤ₅ ⊕ ℤ₅`).
- Added integer monodromy matrices `R_E1`–`R_E5 : Matrix (Fin 2) (Fin 2) ℤ` and proved:
  - `monodromy_orders : R_E1 = 1 ∧ R_E2 ^ 2 = 1 ∧ R_E3 ^ 4 = 1 ∧ R_E4 ^ 3 = 1 ∧ R_E5 ^ 6 = 1`
  - `monodromy_determinants : (R_E1 - 1).det = 0 ∧ (R_E2 - 1).det = 4 ∧ (R_E3 - 1).det = 2 ∧ (R_E4 - 1).det = 3 ∧ (R_E5 - 1).det = 1`
  - `R_E5_sub_one_surjective : Function.Surjective (fun v : Fin 2 → ℤ => (R_E5 - 1).mulVec v)`
  - `R_E4_sub_one_not_surjective : ¬ Function.Surjective (fun v : Fin 2 → ℤ => (R_E4 - 1).mulVec v)`
- Closed-weave identities retained: `closedWeaveLaplacian_sum_zero`, `closedWinding_sum_zero`, `closedFlatMatterMustExpand`.
- Shape filter retained: `weaveShape_survivors`, `weaveShape_unique_torsionFree`, `weaveShape_report`.

All new Part07 theorems report only `[propext, Classical.choice, Quot.sound]` in `#print axioms`; the finite decision-table theorems additionally have no axiom dependencies. Final full build: `lake build WavetimeP2` completed successfully (18,268 jobs).

### Part07 cyclotomic-norm and `pos(P,Q)` telescoping additions

- Added `cycZeta1`–`cycZeta6 : ℂ`, proved their cyclotomic orders (`cyclotomic_orders`) and their norm values:
  - `cyclotomic_twist_norms`: `normSq(1 - 1) = 0`, `normSq(-1 - 1) = 4`, `normSq(ζ₃ - 1) = 3`, `normSq(i - 1) = 2`, `normSq(ζ₆ - 1) = 1`.
  - This is the algebraic cyclotomic counterpart of `monodromy_determinants` and the `E₅` torsion-free result.
- Added the finite two-filtration relative-position mixed difference `posM d i j = d i j - d (i+1) j - d i (j+1) + d (i+1)(j+1)`.
- Added `pos_charge_neutral_general`: for compact support inside an `N × N` box, the total `(j - i)` position charge telescopes to `(∑ d 0 j) - (∑ d i 0)`.
- Added `pos_charge_neutral_closed`: if the initial and terminal filtration weights agree, the total position charge is zero, giving the finite-filtration twin of `closedWinding_sum_zero`.
- Full build after these additions: `lake build WavetimeP2` succeeds with 18,268 jobs; new theorems report only `[propext, Classical.choice, Quot.sound]`.


## Phase 3 delta (Covered.md closure)

Added `WavetimeP2/Part08.lean` and imported it from `WavetimeP2.lean`.
New declarations checked against standard axioms:
`discrete_harmonic_bridge_second_order`,
`bowenYorkK_symmetric`, `bowenYorkK_traceless`, `bowenYorkK_divergence_free`,
`bianchiI_kasner_constraint`, `bianchiI_EL_iff_residual`,
`bianchiI_shear_evolution_from_euler_lagrange`,
`R_E5_preserves_hexNorm`, `R_E5_orbit_eq_basalSeed`,
`abMesh_63_screw_closure`, `abMesh_e4_preserves_A_layer`,
`E5_mode_selection_mod6`, `E4_mode_selection_mod3`,
`signed_winding_dipole_limit`, `routing_budget_eq_tick`, `ep_mpl_star_flux_relation`,
`mitosisVolume_pos`, `mitosis_iterated_halts`, `mitosis_iterated_speed_floor`.
Also added the S³ heat-kernel a₂ theorem in Part02, tick-weighted curvature examples in
Part03, quantitative Love scaling in Part05, and multi-leg pos(P,Q) telescoping in Part07.


## Polishing pass (referee-proofing)

- [Part03.lean] Added the genuine same-edge `(0, 1)` tick-slowed `K₃` transport example:
  `tickOpticalDist3`, `tickMass` (supported at vertex `1`), `muK3_tick` (hop rate scaled by
  Wavetime's local tick rate `τ(t) = 1 / (1 + t)`), `piK3Tick`,
  `coupling_tickK3`, `cost_tickK3`, `lipschitz_tickK3_dist1`,
  `dual_tickK3`, `optimalCost_tickK3`, `tickK3Curvature` (normalizing `W₁(muK3_0, muK3_tick t)`
  by the matching edge length `tickOpticalDist3 h (tickMass t) 0 1`),
  `tickK3Curvature_eq` (`κ_OR(0, 1) = (t + 3) / (4(1 + t))`),
  `tickWeighted_K3_curvature_strict_decreasing`, and `tickWeighted_K3_curvature_values`
  (`3/4` at `t = 0`, `1/2` at `t = 1`).
  The two-site `tickWeighted_curvature` is also normalized by the optical edge length
  `tickOpticalDist h m 0 1`.
- [Part08.lean] Upgraded the discrete harmonic bridge to the full punctured-neighborhood
  limit: `discrete_harmonic_bridge_tendsto` proves
  `Tendsto (fun h => discreteSchwLaplacian M h x) (𝓝[≠] 0) (𝓝 0)` for `x ≠ 0`.
  Supporting scalar Taylor expansion and directional second-difference limits were added.
- [Part08.lean] Added `bianchiILagrangian_hasDerivAt_b` and
  `bianchiILagrangian_hasDerivAt_v` for the Bianchi-I Lagrangian variation.

Final build: `lake build WavetimeP2` completed successfully (**18270 jobs**).
All printed declarations still report only `[propext, Classical.choice, Quot.sound]`.

## Part09 shared-strand nonlocality, CHSH, and double-slit addendum (`WavetimeP2/Part09.lean`)

Added `WavetimeP2/Part09.lean` and imported it from `WavetimeP2.lean`.

### Shared-strand nonlocality and CHSH

- `strandConserved`, `strandUpdateA`, `localZeroTickUpdateA`.
- `sharedStrand_zeroTick_update`: the zero-tick strand update preserves `qA + qB = Qtot`, shifts `qB` by `-Δ`, and changes it strictly when `Δ ≠ 0`.
- `sharedStrand_distance_independent` and `sharedStrand_incompat_with_zeroTick_local`: the endpoint update is distance-independent, and no local-only update leaving `qB` fixed at `D ≥ 1` can preserve conservation under a nonzero shift at `A`.
- `singletState`, `singletStateR`, `isProductState`, `productState_det_zero`, `singlet_not_productState`: the two-knot shared-strand singlet is non-separable.
- `spinSign`, `strandProb`, `strandCorr`, `strandMarginalA`, `strandMarginalB`; `strandProb_nonneg`, `strandProb_sum_one`, `strandCorr_eq_neg_cos`, `strandProb_matched_anticorrelated`, `strand_no_signaling_A`, `strand_no_signaling_B`: exact anti-correlation at matched orientations and exact no-signaling marginals.
- `chshCombo`, `chsh_det_local_bound`, `chsh_lhv_mixture_bound`, `chsh_strand_value`, `chsh_strand_violates_bell`, `strand_not_lhv`, `chsh_strand_tsirelson_bound`: deterministic and finite-mixture LHV CHSH bound `2`, shared-strand Bell value `-2√2`, violation `2 < 2√2`, no finite LHV model, and universal Tsirelson bound `2√2`.
- `werner_chsh_factor`, `werner_tsirelson_bound`, `werner_chsh_no_violation_of_le`, `werner_chsh_violable_iff`: angle-universal Werner CHSH threshold and Tsirelson bound `2√2 V`, with no violation for `V ≤ 1/√2` and violation at some angle tuple iff `V > 1/√2`.
- `wavetime_propagation_vs_strand_nonlocality`: bundles zero-tick distance-independent strand conservation, non-separability, Bell violation, Tsirelson bound, and no-signaling marginals.

### Double-slit complementarity and delayed-choice quantum eraser

- `normSq2`, `inner2`, `doubleSlitAmplitudeNormSq`, `doubleSlitProb`, `fringeVisibility`, `pathDistinguishability`, `eraserProbPlus`, `eraserProbMinus`.
- `doubleSlit_from_strand_superposition`: for normalized detector-strand states, the two-slit intensity is `(1 + Re(e^{iφ} ⟨d₁,d₂⟩))/2`.
- `doubleSlitProb_bounds`: `0 ≤ doubleSlitProb r α φ ≤ 1` for `0 ≤ r ≤ 1`.
- `doubleSlit_visibility_eq_overlap`: `V = r`.
- `englert_visibility_distinguishability_duality`: `V² + D² = 1`.
- `doubleSlit_wave_vs_particle_limits`: `r = 1` gives `V = 1`, `D = 0`, and full cosine fringes; `r = 0` gives `V = 0`, `D = 1`, and flat probability `1/2`.
- `delayedChoice_eraser_fringe_recovery`: both complementary eraser sectors recover `V = 1`.
- `delayedChoice_unconditional_flat`: the unconditional eraser screen distribution is exactly `1/2`.
- `wavetime_doubleSlit_eraser_summary`: bundles the duality, wave/particle limits, eraser fringe recovery, and unconditional flatness.

All Part09 declarations are proved without `sorry`, `admit`, `native_decide`, custom axioms, `unsafe`, or `partial`, and the `#print axioms` audit reports only standard Lean axioms. The website's Assumption 02 was updated to distinguish local propagation from zero-tick, non-propagative shared-strand updates.

---

# Round 2 Audit Additions (30 December 2026)

## R2.1 Lean additions

### Part07.lean — algebraic flat-torus monodromy filter

New definitions:
- `FlatTorusClass` (`E1`, `E2`, `E3`, `E4`, `E5`) with `DecidableEq`;
- `flatTorusMatrix : FlatTorusClass → Matrix (Fin 2) (Fin 2) ℤ`;
- `weaveShapeMonodromy : WeaveShape → Option (Matrix (Fin 2) (Fin 2) ℤ)`.

New proved theorems:
- `flatTorus_singleCycle_iff : ∀ c : FlatTorusClass, ((flatTorusMatrix c - 1).det ≠ 0) ↔ c ≠ .E1`;
- `flatTorus_chiral_iff : ∀ c : FlatTorusClass, (flatTorusMatrix c * flatTorusMatrix c ≠ 1) ↔ c = .E3 ∨ c = .E4 ∨ c = .E5`;
- `flatTorus_unique_torsionFree_monodromy : ∀ c : FlatTorusClass, ((flatTorusMatrix c - 1).det = 1) ↔ c = .E5`;
- `weaveShape_flat_table_matches_monodromy` : the flat candidate rows of `shapeChiral`, `shapeB1`, and `shapeTorsionOrder` agree with the proved `SL₂(ℤ)` monodromy predicates.

Round 3 adds the algebraic trace–determinant identity `sl2_det_sub_one_eq_two_sub_trace` and the monodromy refinements `flatTorus_det_one`, `flatTorus_hexCompatible_iff`, `flatTorus_chiral_hex_iff`, and `flatTorus_unique_E5_algebraic`.

Part07 now has **58 declarations** (2 inductive types, 23 public definitions, 25 public theorems, 8 private helper lemmas) and **25 `#print axioms` checks**.

### TailRecovery.lean — arbitrary-`d` Cauchy Gram matrix

New definition:
- `cauchyGram {d : ℕ} (r : Fin d → ℝ) : Matrix (Fin d) (Fin d) ℝ := fun i j => (1 - r i * r j)⁻¹`.

New private helper lemmas:
- `cauchyGram_term_summable`, `sumSquare_summable`, `sum_finset_tsum_swap`.

New proved theorems:
- `cauchyGram_quadForm_eq_tsum` — quadratic form equals the squared `ℓ²` `tsum`;
- `cauchyGram_posDef` — strict positive-definiteness for distinct rates in `(0,1)`;
- `cauchyGram_mulVec_ne_zero` — trivial kernel;
- `cauchyGram_det_ne_zero` and `cauchyGram_det_isUnit` — nonsingularity and unit determinant;
- `expTailCode_linearIndependent` — linear independence of `expTailCode r` over `ℂ` for nonzero distinct rates.

Round 3 adds the general-$d$ Löwdin orthonormalization (`cauchyGram_isHermitian`, `cauchyGram_posDef_matrix`, `lowdinMatrix`, `lowdinMatrix_orthonormal_gram`, `lowdinMatrix_det_isUnit`), the arbitrary-dimensional orthonormal code `tailIsometricCode`, and its cofinite-tail recovery/uniqueness theorems `tailIsometricCode_cofinite_recovery` and `tailIsometricCode_cofinite_injective`.

TailRecovery now has **64 declarations** (1 structure, 13 public definitions, 30 public theorems, 4 private definitions, 16 private helper lemmas) and **24 `#print axioms` checks**.

## R2.2 Four-kernel verification results

Toolchain: `leanprover/lean4:v4.36.0` (matches Paper 1 and `lean4export_dual`).

| Kernel | Result | Details |
| :--- | :--- | :--- |
| Lean C++ kernel | **PASS** | `lake build WavetimeP2`, exit 0, 18,272 jobs |
| `nanoda` 0.4.32 | **PASS** | 65,218 declarations checked, no errors, exit 0, 30.65 s, 726,596 KiB max RSS |
| `con-leche --verified` | **PASS** | 62,957 declarations accepted, exit 0, 91.52 s, 831,784 KiB max RSS |
| `con-ron --verified` | **PASS** | 62,957 declarations accepted, exit 0, 101.85 s, 1,640,288 KiB max RSS |

Export metadata: `lean4export_dual` selected **959 constants** from modules with prefix `WavetimeP2`, producing a 534,574,668-byte NDJSON file in 42.01 s (6,920,104 KiB max RSS). All exported proof terms used only `[propext, Classical.choice, Quot.sound]`.

Negative controls were executed in an isolated work tree, never inside `lean/`:
- `Sorry` — rejected by nanoda, con-leche, con-ron (`sorryAx`);
- `Native` — rejected by nanoda, con-leche, con-ron (`native_decide` axiom);
- `Axiom` — rejected by nanoda, con-leche, con-ron (custom axiom);
- `Tampered` — rejected by nanoda, con-leche, con-ron (type mismatch);
- `Tamper` — unmodified baseline accepted by all three external kernels, confirming the checkers are not trivially rejecting inputs.

Logs are stored in `checker/logs/`.
