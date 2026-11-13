using Luxor
using Colors

const Pattern = [
    2  2  2  1  2  2  2  1  2  2  2  1;
    3  2  1  2  3  2  1  2  1  2  1  2;
    2  3  2  3  2  3  2  1  2  1  2  3;
    3  2  2  2  3  2  2  2  1  2  2  2;
    2  2  4  2  2  2  4  2  2  2  4  2;
    2  4  4  4  2  4  4  4  2  4  4  4;
    2  2  4  2  2  2  4  2  2  2  4  2;
    2  2  2  2  2  2  2  2  2  2  2  2;
    2  2  4  2  2  3  2  2  4  2  2  3;
    2  4  2  4  2  2  2  4  2  4  2  2;
    4  2  4  2  4  2  4  2  4  2  4  2;
    2  2  4  2  2  2  2  2  4  2  2  2;
    2  2  2  2  2  3  2  2  2  2  2  3;
    3  2  2  2  3  2  3  2  2  2  3  2;
    2  2  1  2  2  2  2  2  4  2  2  2;
    2  1  2  1  2  2  2  2  2  2  2  2;
    1  2  2  2  1  2  2  1  2  1  2  2;
    2  1  2  1  2  2  3  1  2  1  3  2;
    2  2  1  2  2  3  2  3  2  3  2  3;
    1  2  2  2  1  1  3  2  2  2  3  1;
    2  2  4  2  2  2  2  2  4  2  2  2;
    1  2  2  2  1  1  3  2  2  2  3  1;
    2  2  3  2  2  3  2  3  2  3  2  3;
    2  2  2  2  2  2  3  1  2  1  3  2;
    2  3  3  3  2  2  2  1  2  1  2  2;
    3  2  2  2  3  2  2  2  2  2  2  2;
    2  2  1  2  2  3  2  2  3  2  2  3;
    2  1  2  1  2  2  3  2  2  2  3  2;
    2  2  1  2  2  2  2  3  3  3  2  2;
    3  2  2  2  3  2  2  2  2  2  2  2;
    2  3  3  3  2  2  2  1  2  1  2  2;
    2  2  2  2  2  2  3  1  2  1  3  2;
    2  2  3  2  2  3  2  3  2  3  2  3;
    1  2  2  2  1  1  3  2  2  2  3  1;
    2  2  4  2  2  2  2  2  4  2  2  2;
    1  2  2  2  1  1  3  2  2  2  3  1;
    2  2  1  2  2  3  2  3  2  3  2  3;
    2  1  2  1  2  2  3  1  2  1  3  2;
    1  2  2  2  1  2  2  1  2  1  2  2;
    2  1  2  1  2  2  2  2  2  2  2  2;
    2  2  1  2  2  2  2  2  4  2  2  2;
    3  2  2  2  3  2  3  2  2  2  3  2;
    2  2  2  2  2  3  2  2  2  2  2  3;
    2  2  4  2  2  2  2  2  4  2  2  2;
    4  2  4  2  4  2  4  2  4  2  4  2;
    2  4  2  4  2  2  2  4  2  4  2  2;
    2  2  4  2  2  3  2  2  4  2  2  3;
    2  2  2  2  2  2  2  2  2  2  2  2;
    2  2  4  2  2  2  4  2  2  2  4  2;
    2  4  4  4  2  4  4  4  2  4  4  4;
    2  2  4  2  2  2  4  2  2  2  4  2;
    3  2  2  2  3  2  2  2  1  2  2  2;
]

function tile(;
        dims = (2, 2), # one tile is (52, 12)
        dark = false,
        side = 200,
        cellsize = 20,
        fname = "stitchlogo.svg"
    )


    Drawing(side, side, fname)
    background("grey20")
    origin()

    # colours from brand.estonia.ee/guidelines/colors
    if dark
        colors = vcat(
            colorant"#0161F4",
            colorant"#000087",
            colorant"#03C3FF",
            colorant"#FBEEC8",
        )
    else
        colors = vcat(
            colorant"#0161F4",
            colorant"#FBEEC8",
            colorant"#03C3FF",
            colorant"#000087",
        )
    end

    P′ = repeat(Pattern, dims...) # pattern, (rows, columns)
    tbl = Table(size(P′)..., cellsize, cellsize)
    for c in 1:tbl.ncols
        for r in 1:tbl.nrows
            pos = tbl[r, c]
            colornumber = P′[r, c]
            sethue(colors[mod1(colornumber, end)])
            box(
                pos,
                tbl.colwidths[c] - 1, # gap between squares
                tbl.rowheights[r] - 1,
                :fill
            )
        end
    end

    finish()
    return preview()
end

tile(;
    dims = (3, 14), dark = false,
    cellsize = 11, side = 2000,
    fname = "/tmp/stitch-pattern-tiled-light.svg"
)
tile(;
    dims = (3, 14), dark = true,
    cellsize = 11, side = 2000,
    fname = "/tmp/stitch-pattern-tiled-dark.svg"
)
