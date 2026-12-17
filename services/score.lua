local score = {}

score.values = {}

local file = sys.get_save_file("tetriz", "score")

local MAX_RECORDS = 9

local function compare_score(a, b)
    return b < a
end

local function normalize_score()
    table.sort(score.values, compare_score)
    if #score.values > MAX_RECORDS then
        for i = #score.values, MAX_RECORDS + 1, -1 do
            score.values[i] = nil
        end
    end
end

function score.load()
    local save = sys.load(file)
    score.values = save
    normalize_score()
end

function score.add(value)
    table.insert(score.values, value)
    normalize_score()
end

function score.save()
    sys.save(file, score.values)
end

return score