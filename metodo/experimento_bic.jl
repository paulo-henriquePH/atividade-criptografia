# Interface do experimento: o arquivo de entrada contém somente a amostra, já
# codificada de 1 a K em ordem decrescente de frequência dentro de cada coluna.
using CorrectMatch, Random, Statistics, DelimitedFiles
entrada, destino, tamanho, semente = ARGS
X = readdlm(entrada, ',', Int)
N, seed = parse(Int, tamanho), parse(Int, semente)
Random.seed!(seed)
include(joinpath(@__DIR__, "bic.jl"))
G = fit_mle(GaussianCopula, X; exact_marginal=false)
familias = string.(nameof.(typeof.(G.marginals)))
writedlm(joinpath(destino, "familias.csv"), familias)
# O ajuste pontua o r-ésimo grupo em minimum(m) + r - 1 (Marginal.llog).
# Transladar o suporte para iniciar em 1 permite consultar pelas mesmas ordens r.
por_ordem = [minimum(m) == 1 ? m : m + (1-minimum(m)) for m in G.marginals]
G_ind = GaussianCopula(G.Σ, por_ordem)
for j in axes(X,2), r in unique(X[:,j])
    pdf = CorrectMatch.Copula.pdf
    @assert pdf(G_ind.marginals[j],r) ≈ pdf(G.marginals[j],minimum(G.marginals[j])+r-1)
end
u = [uniqueness(rand(G, N)) for _ in 1:10]
writedlm(joinpath(destino, "sim.csv"), u, ',')
if length(ARGS) == 5 && ARGS[5] == "somente_unicidade"
    exit()
end
risco = zeros(size(X,1), 2)
for i in axes(X,1)
    # Mesmas 100 posições aleatórias nas duas chamadas para a mesma linha.
    Random.seed!(seed + 1000i)
    risco[i,1] = individual_uniqueness(G_ind, X[i,:], N; iter=100)
    Random.seed!(seed + 1000i)
    risco[i,2] = individual_correctness(G_ind, X[i,:], N; iter=100)
end
@assert all(isfinite, risco) && all(x -> 0 <= x <= 1 + 1e-8, risco)
writedlm(joinpath(destino, "risco.csv"), risco, ',')
