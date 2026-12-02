inp = "data/day2.txt"
x = readline(inp)
y = split(x, "")
pat = ["r", "o", "y", "g", "b", "v"]

d = Dict(zip(pat, collect(1:6)))

# dist = new_position + (6 - original_position % 6)
# this works if og > new
# if new > og, then dist = new - og
function calc_distance(x, distmap, start="r")
    prev = start
    j = 0
    for i in x
        k = distmap[prev]
        l = distmap[i]
        tmp = k >= l ? l + ((6 - k) % 6) : l - k
        j += tmp
        prev = i
    end
    return j
end

p1 = calc_distance(y, d)

# part 2 ------
# we can predetermine the optimal order
order = ["r", "v", "b", "g", "y", "o"]

# then need to sort the input into the optimal order
# learned an interesting trick about Julia's sorting algorithm
# that makes this work!
z = sort(y; by=v -> findfirst(==(v), order))

p2 = calc_distance(z, d)