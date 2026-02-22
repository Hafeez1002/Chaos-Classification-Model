Chaos Detection: Permutation Entropy + ANN
Implementation of the Omega (Ω) metric for classifying time series as deterministic-chaotic or stochastic, applied to the Lorenz attractor under varying levels of additive noise.
Based on: Boaretto, B. R. R., Budzinski, R. C., Rossi, K. L., Prado, T. L., Lopes, S. R., & Masoller, C. (2021). Discriminating chaotic and stochastic time series using permutation entropy and artificial neural networks. Scientific Reports, 11, 15789. https://doi.org/10.1038/s41598-021-95231-z
Original code: github.com/brunorrboaretto/chaos_detection_ANN
Method

Extract permutation entropy (S) from the time series using ordinal patterns (D = 6, giving 720 patterns).
A pre-trained ANN (720 → 64 → 1) predicts α, the spectral exponent of best-matching coloured noise.
Generate 100 Monte Carlo surrogates of coloured noise with that α and compute their entropies.
The Omega metric measures the gap: Ω = |S̄_fn(α) − S̄| / S̄_fn(α).

Ω ≈ 0 → stochastic. Ω > 0 → deterministic structure present.
Results
Time series generated in Julia (DifferentialEquations.jl) as an SDE with additive noise, classified in Python.
Noise (ε)Alpha (α)SS_fnΩ0.03.22000.17730.30480.41460.53.11110.25830.37260.30401.02.99540.34770.45170.22902.02.78300.50210.59090.15015.02.31370.74330.78680.0553
Files
FileDescriptionchaos_detection_ANN.pyOmega metric pipeline (from Boaretto et al.)colorednoise.pyColoured noise generator (from Boaretto et al., based on Timmer & Koenig, 1995)Lorenz_Test.jlLorenz SDE with tunable additive noiseW1.dat, W2.dat, B1.dat, B2.datPre-trained ANN weights and biases
Dependencies
Julia: DifferentialEquations.jl, DelimitedFiles
Python: numpy
