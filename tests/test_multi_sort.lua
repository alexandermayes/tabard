-- The lists sort by up to three columns: a click on a header sorts by it alone, a shift-click adds it as the
-- next level or flips it in place (GL:SortClick), and GL:SortRows walks the levels, then the name.
local W = require("wow")

local function row(name, rankIndex, level, nick)
    return { member = { name = name, rankIndex = rankIndex, level = level, nick = nick } }
end
local function valueOf(r, key) return r.member[key] end
local function names(rows)
    local list = {}
    for i, r in ipairs(rows) do list[i] = r.member.name end
    return table.concat(list, " ")
end
local function shape(keys)
    local list = {}
    for i, entry in ipairs(keys) do list[i] = entry.key .. (entry.desc and "-" or "+") end
    return table.concat(list, " ")
end
local function roster()
    return {
        row("Dora", 3, 60), row("adam", 3, 60), row("Cleo", 1, 12), row("Bram", 3, 20),
        row("Eve", 1, 60), row("Finn", 2, nil),
    }
end

test("sort click: a plain click sorts by that column alone, a second flips it", function()
    local GL = W.load()
    local keys = { { key = "name", desc = false } }
    GL:SortClick(keys, "rank")
    eq(shape(keys), "rank+", "new column, ascending")
    GL:SortClick(keys, "rank")
    eq(shape(keys), "rank-", "flipped")
    GL:SortClick(keys, "rank")
    eq(shape(keys), "rank+", "and back")
end)

test("sort click: shift adds levels, flips in place, and the fourth replaces the third", function()
    local GL = W.load()
    local keys = { { key = "rank", desc = false } }
    local same = GL:SortClick(keys, "level", true)
    ok(same == keys, "changed in place")
    eq(shape(keys), "rank+ level+", "second level")
    GL:SortClick(keys, "level", true)
    eq(shape(keys), "rank+ level-", "flipped where it stands")
    GL:SortClick(keys, "rank", true)
    eq(shape(keys), "rank- level-", "the first flips too")
    GL:SortClick(keys, "joined", true)
    eq(shape(keys), "rank- level- joined+", "third level")
    GL:SortClick(keys, "note", true)
    eq(shape(keys), "rank- level- note+", "a fourth replaces the third")
end)

test("sort click: a plain click on one of several keeps its direction and drops the rest", function()
    local GL = W.load()
    local keys = { { key = "rank", desc = false }, { key = "level", desc = true } }
    GL:SortClick(keys, "level")
    eq(shape(keys), "level-", "the second, alone")
    keys = { { key = "rank", desc = true }, { key = "level", desc = false } }
    GL:SortClick(keys, "rank")
    eq(shape(keys), "rank-", "the first, alone, not flipped")
    GL:SortClick(keys, "rank")
    eq(shape(keys), "rank+", "now it flips")
end)

test("sort rows: one column, name breaks ties without case", function()
    local GL = W.load()
    local rows = roster()
    GL:SortRows(rows, { { key = "rankIndex", desc = false } }, valueOf)
    eq(names(rows), "Cleo Eve Finn adam Bram Dora")
    GL:SortRows(rows, { { key = "rankIndex", desc = true } }, valueOf)
    eq(names(rows), "adam Bram Dora Finn Cleo Eve", "descending; names still A to Z")
end)

test("sort rows: rank, then level highest first, then name", function()
    local GL = W.load()
    local rows = roster()
    GL:SortRows(rows, { { key = "rankIndex", desc = false }, { key = "level", desc = true } }, valueOf)
    eq(names(rows), "Eve Cleo Finn adam Dora Bram")
end)

test("sort rows: three columns with mixed directions", function()
    local GL = W.load()
    local rows = {
        row("Ann", 1, 60, "zed"), row("Bob", 1, 60, "amy"), row("Cat", 1, 20, "amy"),
        row("Dan", 2, 60, "amy"), row("Eli", 2, 60, "amy"),
    }
    GL:SortRows(rows, { { key = "rankIndex", desc = true }, { key = "level", desc = false }, { key = "nick", desc = true } }, valueOf)
    eq(names(rows), "Dan Eli Cat Ann Bob")
end)

test("sort rows: a missing value sorts before the rest and does not break the order", function()
    local GL = W.load()
    local rows = roster()
    GL:SortRows(rows, { { key = "level", desc = false } }, valueOf)
    eq(names(rows), "Finn Cleo Bram adam Dora Eve")
    GL:SortRows(rows, { { key = "level", desc = true }, { key = "rankIndex", desc = false } }, valueOf)
    eq(names(rows), "Eve adam Dora Bram Cleo Finn")
end)

test("sort rows: no columns at all falls back to the name", function()
    local GL = W.load()
    local rows = roster()
    GL:SortRows(rows, {}, valueOf)
    eq(names(rows), "adam Bram Cleo Dora Eve Finn")
end)
