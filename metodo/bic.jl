# Compatibilidade da versão 1.4.1 com marginais de suporte não limitado.
# O método encode desta versão chama ncategories em qualquer distribuição.
# Para estas três famílias, empregamos a expressão original de 2019:
# https://github.com/imperial-aisp/CorrectMatch.jl/blob/50b731272a44f2aba876d1145bdcf6e7cc73eed0/src/copula/distribution.jl
@eval CorrectMatch.Copula function encode(
    d::Union{Geometric,NegativeBinomial,Marginal.Logarithmic},
    column::AbstractVector{T},
) where {T<:Real}
    [quantile(d, c) for c in column]
end
