/- verify_a.lean — independent harness, cluster A (no GhostRing/GhostEquation/
Dilution, which collide on duplicated root names; they are verified in their
own harness files b/c/d). -/
import PhiZero
import Collatz
import TwinPrimes
import Goldbach
import Omega
import Minsky
import FaithfulCore
import CaixeiroVelocity
import Continuation
import DemoEnunciadoCongelado
import EquacaoDeTudo

open GhostTSP

/-! ## 1. Independent re-execution of the decisive batteries -/

#eval colFlight 500 27                       -- expected: (111, 41, 9232)
#eval colWalk 300 600 0                      -- expected: 0
#eval colFlight 600 837799                   -- expected: (524, 195, 2974984576)
#eval twinCount 1000                         -- expected: 35
#eval twinCount 10000                        -- expected: 205
#eval 10 * 3 * 4 + 2 * 3 + 1                 -- expected: 127
#eval 10 * 5 * 7 + 2 * 5 + 1                 -- expected: 361
#eval 10 * 2 * 2 + 2 * 2 + 1                 -- expected: 45
#eval 10 * 9 * 1 + 2 * 9 + 1                 -- expected: 109
#eval 2 ^ 3 * 3 ^ 4 * 5 ^ 12                 -- expected: 158203125000
#eval fact 3 / 2                             -- expected: 3
#eval fact 4 / 2                             -- expected: 12
#eval gpPow 2                                -- expected: (1, 1)
#eval gpPow 6                                -- expected: (8, 5)
#eval gpAdd (1, 1) (-1, 2)                   -- expected: (0, 3)
#eval gpMul (1, 1) (-1, 2)                   -- expected: (0, 1)
#eval gpAdd (0, 1) (1, -1)                   -- expected: (1, 0)
#eval gpAdd (gpAdd (gpAdd (0, 1) (gpScale 3 (1, 0))) (gpScale 3 (1, 1))) (2, 1)
                                             -- expected: (8, 5)

/-! ## 2. Axiom footprint re-checks (cluster A declarations) -/

#print axioms torre_congela
#print axioms medir_um_e_medir_todos
#print axioms modo_iguala_decider_e_verificador
#print axioms flight_27
#print axioms flight_837799
#print axioms walk_600
#print axioms twins_200
#print axioms window_300
#print axioms omega_30
#print axioms continuation_all
#print axioms frozen_statement
#print axioms mult_encoding
#print axioms mrun_34
#print axioms mrun_57
#print axioms damping_bateria
#print axioms promocao_bateria
#print axioms colapso_bateria
#print axioms colapso_3
#print axioms delta_pair
#print axioms intersticial_bateria
#print axioms soma61
#print axioms rotas_quadrado
#print axioms counts_100
#print axioms GhostTudo.EquacaoDeTudo_faithful
#print axioms PvsNP_faithful

/-! ## 3. The three P = NP captures and their exact statements -/

#check @faithfulP_sub_faithfulNP
#print axioms faithfulP_sub_faithfulNP       -- claimed: [propext, Quot.sound]
#check @modo_iguala_decider_e_verificador
#check @medir_um_e_medir_todos
#check @flight_27
#check @mult_encoding
