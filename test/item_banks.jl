using Random
using FittedItemBanks
using FittedItemBanks.DummyData: dummy_item_bank
using Makie

@testset "polytomous item bank" begin
    item_bank = dummy_item_bank(Random.default_rng(42), GPCMItemBank, 4)

    fig = plot_item_bank(item_bank)

    @test fig isa Figure
end

@testset "item bank comparison" begin
    bank = dummy_item_bank(Xoshiro(42), ItemBank4PL, 2)
    fig = plot_item_bank_comparison([("First", bank), bank])
    axes = filter(x -> x isa Axis, fig.content)
    @test length(axes) == 2
    @test first(axes).title[] == "First"
    @test all(ax -> length(ax.scene.plots) == 2 * length(bank), axes)
    grid = only(filter(x -> x isa AdaptiveTestPlots.LabelledToggleGrid, fig.content))
    first(grid.toggles).active[] = false
    @test all(ax -> count(p -> p.visible[], ax.scene.plots) == length(bank), axes)
end
