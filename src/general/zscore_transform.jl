"""
    zscore_transform(data)

A pair of functions `(z, unz)` based on the mean and standard deviation of
`data`: `z` turns values into z-scores and `unz` turns z-scores back.

# Example

```julia
z, unz = zscore_transform(df.weight)
df.weight_s = z(df.weight)
unz(df.weight_s) ≈ df.weight
```
"""
function zscore_transform(data)
    μ = mean(data)
    σ = std(data)
    z(d) = (d .- μ) ./ σ
    unz(d) = d .* σ .+ μ
    return z, unz
end

export
    zscore_transform