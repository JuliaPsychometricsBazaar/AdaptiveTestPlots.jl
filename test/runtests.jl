using Test

@testset "aqua" begin
    include("./aqua.jl")
end

@testset "jet" begin
    include("./jet.jl")
end

include("./likelihoods.jl")
include("./item_banks.jl")

@testset "horizontal violins" begin
    ax = Axis(Figure()[1, 1])
    plot = AdaptiveTestPlots.violinseq!(ax, [1, 2], [-1, 0, 1],
        [0.0 0.1; 1.0 0.8; 0.0 0.1]; orientation = :horizontal)
    @test !isempty(plot.plots)
end
