# Example

A model is a callable struct holding the data, which returns the log density for a
NamedTuple of parameters; a TransformVariables.jl transformation takes the place of
Stan's constraints. The election regression of ROS chapter 7:

```julia
using CairoMakie
using RegressionAndOtherStoriesDHMCPlutoSupport     # also loads DynamicHMC.jl

hibbs = CSV.read(ros_datadir("ElectionsEconomy", "hibbs.csv"), DataFrame)

struct M7_1
    growth::Vector{Float64}
    vote::Vector{Float64}
end
(m::M7_1)(θ) = logpdf(Normal(50, 10), θ.a) + logpdf(Normal(5, 5), θ.b) +
    logpdf(Exponential(5), θ.sigma) +
    loglikelihood(MvNormal(θ.a .+ θ.b .* m.growth, θ.sigma), m.vote)

r = dhmc_sample(M7_1(hibbs.growth, hibbs.vote), as((a = asℝ, b = asℝ, sigma = asℝ₊)))
dhmc_summary(r)

post = posterior_df(r)
model_summary(post, [:a, :b, :sigma])
trankplot(post, "b")
```

The same model with Stan, to check the translation:

```julia
using CmdStan

m7_1 = StanModel("m7_1", "
data { int N; vector[N] growth; vector[N] vote; }
parameters { real a; real b; real<lower=0> sigma; }
model {
    a ~ normal(50, 10);
    b ~ normal(5, 5);
    sigma ~ exponential(0.2);
    vote ~ normal(a + b * growth, sigma);
}")

fit = stan(m7_1, Sample(); data = (N = nrow(hibbs), growth = hibbs.growth, vote = hibbs.vote))
compare_posteriors(post, posterior_df(fit))
```
