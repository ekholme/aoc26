
inp = "data/day1.txt"

x = readlines(inp)
x_int = parse.(Int, x)

function count_input(x::Vector{Int})
    d = Dict{Int,Int}()
    for i in x
        i in keys(d) ? d[i] += 1 : d[i] = 1
    end
end

function extract_top_keys(x::Dict{Int,Int}, n::Int, reverse=true)
    tmp = sort(collect(keys(x)), by=k -> x[k], rev=reverse)
    return tmp[1:n]
end

x_count = count_input(x_int)
yyy = extract_top_keys(x_count, 3)

# part 1 solution
p1 = reduce(*, yyy)

# part 2 solution
p2 = reduce(*, extract_top_keys(x_count, 3, false))