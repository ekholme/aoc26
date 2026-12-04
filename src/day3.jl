inpfile = "data/day3.txt"
x = readlines(inpfile)

function parse_input(x::String)
    tmp = replace(x, "." => 0, "#" => 1)
    tmp = parse.(Int, split(tmp, ""))
end

function make_matrix(x::Vector{String})
    tmp = parse_input.(x)
    return reduce(hcat, tmp)
end

m = make_matrix(x)

# next steps
# define a Square type with a vector of CartesianIndex values
# list all elements of m where true, candidates
# for each element in candidates, list all other candidates on the horizontal
# calculate distance between horizontal candidates
# search vertical axis for candidates that would make a square

# define a square
struct Square
    vertices::Vector{CartesianIndex{2}}
end

# find all of the trees/candidates
trees = findall(!iszero, m)

function find_horizontal(needle::CartesianIndex{2}, haystack::Vector{CartesianIndex{2}})
    return [idx for idx in haystack if idx[1] == needle[1] && idx != needle]
end

function horizontal_dist(x::CartesianIndex{2}, y::CartesianIndex{2})
    return abs(x[2] - y[2])
end

function detect_squares(x::CartesianIndex{2}, v::Vector{CartesianIndex{2}})
    s = Vector{Square}()
    v_set = Set(v)
    h_cands = find_horizontal(x, v)
    for i in h_cands
        d = horizontal_dist(x, i)
        d == 0 && continue

        j = CartesianIndex(d, 0)
        y = x + j
        z = i + j
        if y in v_set && z in v_set
            push!(s, Square([x, i, y, z]))
        end
    end
    return s
end

function square_key(s::Square)
    Tuple(sort(s.vertices; by=i -> (i[1], i[2])))
end

function detect_all_squares(x::Vector{CartesianIndex{2}})
    all_squares = Square[]
    seen = Vector{Any}()
    for i in x
        for j in detect_squares(i, x)
            k = square_key(j)
            if !(k in seen)
                push!(seen, k)
                push!(all_squares, j)
            end
        end
    end
    return all_squares
end

sqs = detect_all_squares(trees)
p1 = length(sqs)