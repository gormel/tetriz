local score = {}

score.values = {}

local file = sys.get_save_file("tetriz", "score")

local function compare_score(a, b)
    return b - a
end

function score.load()
    local save = sys.load(file)
    score.values = save
    table.sort(score.values, compare_score)
end

function score.add(value)
    table.insert(score.values, value)
    table.sort(score.values, compare_score)
end

function score.save()
    sys.save(file, score.values)
end

return score