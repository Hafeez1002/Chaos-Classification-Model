# Chaos Detection: Permutation Entropy + ANN

Implementation of the Omega metric for classifying time series as deterministic-chaotic or stochastic, applied to the Lorenz attractor under varying levels of additive noise.

**Reference:** Boaretto, B. R. R., Budzinski, R. C., Rossi, K. L., Prado, T. L., Lopes, S. R., & Masoller, C. (2021). Discriminating chaotic and stochastic time series using permutation entropy and artificial neural networks. Scientific Reports, 11, 15789. https://doi.org/10.1038/s41598-021-95231-z

**Original code:** https://github.com/brunorrboaretto/chaos_detection_ANN/

## Method

1. Extract permutation entropy (S) from the time series using ordinal patterns (D = 6, giving 720 patterns).
2. A pre-trained ANN (720 to 64 to 1) predicts alpha, the spectral exponent of best-matching coloured noise.
3. Generate 100 Monte Carlo surrogates of coloured noise with that alpha and compute their entropies.
4. The Omega metric measures the gap: Omega = |S_fn(alpha) - S| / S_fn(alpha).

Omega near 0 means stochastic. Omega greater than 0 means deterministic structure is present.

## Results

Time series generated in Julia (DifferentialEquations.jl) as an SDE with additive noise, classified in Python.

| Noise | Alpha | S | S_fn | Omega |
|-------|-------|-------|-------|-------|
| 0.0 | 3.2200 | 0.1773 | 0.3048 | 0.4146 |
| 0.5 | 3.1111 | 0.2583 | 0.3726 | 0.3040 |
| 1.0 | 2.9954 | 0.3477 | 0.4517 | 0.2290 |
| 2.0 | 2.7830 | 0.5021 | 0.5909 | 0.1501 |
| 5.0 | 2.3137 | 0.7433 | 0.7868 | 0.0553 |

## Files

| File | Description |
|------|-------------|
| chaos_detection_ANN.py | Omega metric pipeline (from Boaretto et al.) |
| colorednoise.py | Coloured noise generator (from Boaretto et al.) |
| Lorenz_Test.jl | Lorenz SDE with tunable additive noise |
| W1.dat, W2.dat, B1.dat, B2.dat | Pre-trained ANN weights and biases |

## Dependencies

Julia: DifferentialEquations.jl, DelimitedFiles

Python: numpy
