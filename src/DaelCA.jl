module DaelCA

using JSON, Plots

export runCA

include("data/Cells.jl")

function runCA(grid_width = 10, grid_height = 10, nGens = 5)
    println("""
        DCellularAutomata running...                                            
                                                    
        ████▄   ▄▄▄  ▄▄▄▄▄ ▄▄    ▄█████ ▄████▄  ▄▄▄▄ 
        ██  ██ ██▀██ ██▄▄  ██    ██     ██▄▄██ ███▄▄ 
        ████▀  ██▀██ ██▄▄▄ ██▄▄▄ ▀█████ ██  ██ ▄▄██▀ 
                                                    
                                            
        𝗖𝗼𝗱𝗲 𝗰𝗵𝘂𝗻𝗸𝘀 :
        - Initial Parameters

        - Cell definition

        - Rendering

        𝗣𝗮𝗿𝗮𝗺𝗲𝘁𝗲𝗿𝘀 :
        - Grid width : $grid_width
        - Grid height : $grid_height
        - Number of Cells : $(grid_height*grid_width)
        - Number of Generations : $nGens

        by @𝑫𝒂𝒆𝒍𝒕𝒂𝒎
        No generative AI was used in the creation of this tool.
        """)
    return
end

function initializeGrid(rows::Int, cols::Int, mode::String = "random", coords::Tuple = (0,0)) ::Vector # ! optional mode and json coordinates !!

    
    grid = [[Cell(false) for row in rows for col in cols]]

    if mode == "random"
        for row in grid[0]
            for cell in row
                state = rand(0,1)
                cell.isAlive = state == 1
                cell.state = state
            end
        end
    elseif mode == "json"
        #* Go check if json file exists
        JSON.parsefile("data/init.json")
        #* check json dims, throw error if needed
    # TODO if mode = random or mode = json file
    end
    return grid
end

#* Computing Gens

function computeGens(nGens::Int, grid ::Vector) ::Vector
    for year in 2:nGens
        currentYear = Array{Cell}(undef, grid_height, grid_width)
        for row in 1:grid_height
            for col in 1:grid_width
                currentYear[row, col] = computeNextState(grid[year][row, col], row, col, year)
            end
        end
    end
    return grid
end

function computeNextState(cell::Cell, row::Int, col::Int, year::Int) ::Cell
    numberOfNeighbours = sum([grid[year][r, c].state  for r in row-1:row+1 for c in col-1:col+1]) - cell.state
    if cell.isAlive 
        nextState = prefAlive[numberOfNeighbours]
    else
        nextState = prefDead[numberOfNeighbours]
    end
    return Cell(nextState == 1, nextState)
end

##* Rendering

function TEMPDISABLED()

"Numeric version of the grid, 3D"
nGrid = rand((0,1), (grid_height,grid_width,nGens)) # TODO Temporary values for testing purposes, will need to convert the grid


anim = @animate for i = 1:nGens
    heatmap(nGrid[:,:,i], 
    yflip=true, 
    c=cgrad([:white, :black]),
    legend = :none,
    size=(1080,1080),
    axis=false,
    ticks=false)
end

gif(anim, "output.gif", fps = 15)
end #of function tempdisabled


end # End of Module DaelCA
