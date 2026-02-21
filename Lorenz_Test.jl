using DifferentialEquations
using DelimitedFiles
using Random

# Using the same code but for the lorenz system with additive noise, to generate data for testing.
function lorenz!(du, u, p, t)
    σ, ρ, β = p[1:3]
    x, y, z = u
    du[1] = σ * (y - x)
    du[2] = x * (ρ - z) - y
    du[3] = x * y - β * z
end

# ========================
#inclduing the stochastic part, which is just additive noise with intensity ϵ
# ========================
function σ_lorenz!(du, u, p, t)
    # p[4] = noise intensity ϵ
    ϵ = p[4]
    du[1] = ϵ
    du[2] = ϵ
    du[3] = ϵ
end

# ========================
# Parameters
# ========================
σ_param = 10.0
ρ_param = 28.0
β_param = 8.0 / 3.0

noise_levels = [0.0, 0.5, 1.0, 2.0, 5.0]  # sweep noise intensity

u₀ = [1.0, 0.0, 0.0]
tin = 0.0
tfin = 1000.0
dt_save = 0.01       # sampling interval
ttr = 100.0          # transient to discard

dir_data = joinpath(homedir(), "data/")
mkpath(dir_data)

# ========================
# Loop over noise levels
# ========================
for (ii, ϵ) in enumerate(noise_levels)
    Random.seed!(42)  # reproducibility

    p = (σ_param, ρ_param, β_param, ϵ)

    prob = SDEProblem(lorenz!, σ_lorenz!, u₀, (tin, tfin + ttr), p)
    sol = solve(prob; saveat=dt_save, maxiters=1e8)

    # Discard transient
    t_all = sol.t
    mask = t_all .>= ttr
    t = t_all[mask] .- ttr
    x = [sol.u[i][1] for i in findall(mask)]  # x-component

    # Save
    fname = string(dir_data, "lorenz_eps_", ϵ, ".dat")
    writedlm(fname, x)
    println("ϵ = $ϵ  →  saved $(length(x)) points to $fname")
end
