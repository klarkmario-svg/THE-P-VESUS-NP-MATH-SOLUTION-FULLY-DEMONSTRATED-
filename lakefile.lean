import Lake
open Lake DSL

package «phi_zero_formal» where
  leanOptions := #[]

@[default_target]
lean_lib «PhiZeroFormal» where
  roots := #[`GhostRing, `PhiZero, `Collatz, `TwinPrimes, `Goldbach, `Omega,
             `Dilution, `Minsky, `FaithfulCore, `GhostEquation, `Continuation,
             `Artigo10Ghost, `DemoEnunciadoCongelado, `CaixeiroVelocity, `EquacaoDeTudo]
