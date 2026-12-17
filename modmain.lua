GLOBAL.setmetatable(env, { __index = function(t, k) return GLOBAL.rawget(GLOBAL, k) end })

local ENABLE_MOD = GetModConfigData("enable_mod")
local SHOW_RECIPE = GetModConfigData("show_recipe")
local ITEM_MODE = GetModConfigData("item_mode")
local FIXED_ITEM = GetModConfigData("fixed_item")
local RANDOM_POOL_NAME = GetModConfigData("random_pool")
local NUMTOGIVE = GetModConfigData("numtogive")
local DAILY_LIMIT = GetModConfigData("daily_limit")
local RESET_MODE = GetModConfigData("reset_mode")
local REQUIRE_ALIVE = GetModConfigData("require_alive")
local ALLOW_SURFACE = GetModConfigData("allow_surface")
local ALLOW_CAVE = GetModConfigData("allow_cave")
local ONLY_DAY = GetModConfigData("only_day")
local RECIPE_FILTER = GetModConfigData("recipe_filter")
local REQUIRE_TECH = GetModConfigData("require_tech")
local SHOW_REMAINING = GetModConfigData("show_remaining")
local BROADCAST_ON_CRAFT = GetModConfigData("broadcast_on_craft")
local BROADCAST_STYLE = GetModConfigData("broadcast_style")
local LANGUAGE = GetModConfigData("language")

if not ENABLE_MOD or not SHOW_RECIPE then
    return
end

local TECH_MAP = {
    none = GLOBAL.TECH.NONE,
    science1 = GLOBAL.TECH.SCIENCE_ONE,
    science2 = GLOBAL.TECH.SCIENCE_TWO,
    magic1 = GLOBAL.TECH.MAGIC_ONE,
    magic2 = GLOBAL.TECH.MAGIC_TWO,
}
local TECH = TECH_MAP[REQUIRE_TECH] or GLOBAL.TECH.NONE

local RANDOM_POOLS = {
    basic = {"cutgrass", "twigs", "flint", "rocks", "log"},
    rare = {"goldnugget", "silk", "pigskin", "beefalowool", "nightmarefuel", "livinglog", "gears", "marble", "honeycomb"},
    mixed = {"cutgrass", "twigs", "flint", "rocks", "log", "goldnugget", "silk", "pigskin", "beefalowool", "nightmarefuel", "livinglog", "gears", "marble", "honeycomb"},
}
local RANDOM_POOL = RANDOM_POOLS[RANDOM_POOL_NAME] or RANDOM_POOLS.mixed

local RECIPE_PREFIX = "daily_free_"
local FIXED_RECIPE = "daily_free_fixed"

local MSG = {
    zh = {
        remaining = "今日剩余免费次数：%d",
        unlimited = "今日免费次数无限",
        used = "今日免费次数已用完",
        craft = "%s 制作了每日白嫖：%s x%d",
        desc_fixed = "每日免费白嫖：%s",
        desc_random = "每日随机白嫖：%s",
    },
    en = {
        remaining = "Daily free uses left: %d",
        unlimited = "Unlimited free uses today",
        used = "Daily free uses exhausted",
        craft = "%s crafted Daily Free: %s x%d",
        desc_fixed = "Daily free item: %s",
        desc_random = "Daily random free item: %s",
    },
}
local L = MSG[LANGUAGE] or MSG.zh

local STYLE_PREFIX = {
    simple = "",
    beautiful = "【每日白嫖】",
    elegant = "◆ ",
    solemn = "!! ",
}
local PREFIX = STYLE_PREFIX[BROADCAST_STYLE] or ""

local function GetDayKey()
    if RESET_MODE == "never" then
        return 0
    end
    if TheWorld == nil or TheWorld.state == nil then
        return 0
    end
    return TheWorld.state.cycles or 0
end

local function EnsureData(player)
    if player._daily_free_data == nil then
        player._daily_free_data = { key = -1, count = 0 }
    end
    local key = GetDayKey()
    if player._daily_free_data.key ~= key then
        player._daily_free_data.key = key
        player._daily_free_data.count = 0
    end
    return player._daily_free_data
end

local function WorldAllowed()
    if TheWorld == nil then
        return false
    end
    if TheWorld:HasTag("cave") then
        return ALLOW_CAVE
    end
    return ALLOW_SURFACE
end

local function GetDailyRandomItem()
    local day = 0
    if TheWorld ~= nil and TheWorld.state ~= nil then
        day = TheWorld.state.cycles or 0
    end
    local idx = (day % #RANDOM_POOL) + 1
    return RANDOM_POOL[idx]
end

local function CanUseFree(planner, item)
    if planner == nil or not planner:HasTag("player") then
        return false
    end
    if REQUIRE_ALIVE and planner:HasTag("playerghost") then
        return false
    end
    if not WorldAllowed() then
        return false
    end
    if ONLY_DAY and (TheWorld == nil or TheWorld.state == nil or not TheWorld.state.isday) then
        return false
    end
    if ITEM_MODE == "daily_random" and item ~= GetDailyRandomItem() then
        return false
    end
    if DAILY_LIMIT > 0 then
        local data = EnsureData(planner)
        if data.count >= DAILY_LIMIT then
            return false
        end
    end
    return true
end

local function MakeTestFn(item)
    return function(planner, recipename)
        return CanUseFree(planner, item)
    end
end

local function AddFreeRecipe(recipe_name, item, desc_key)
    STRINGS.RECIPE_DESC[desc_key] = string.format(ITEM_MODE == "daily_random" and L.desc_random or L.desc_fixed, item)
    AddRecipe2(
        recipe_name,
        {},
        TECH,
        {
            product = item,
            numtogive = NUMTOGIVE,
            testfn = MakeTestFn(item),
        },
        { RECIPE_FILTER }
    )
end

if ITEM_MODE == "daily_random" then
    for _, item in ipairs(RANDOM_POOL) do
        AddFreeRecipe(RECIPE_PREFIX .. item, item, string.upper(RECIPE_PREFIX .. item))
    end
else
    AddFreeRecipe(FIXED_RECIPE, FIXED_ITEM, string.upper(FIXED_RECIPE))
end

local function IsFreeRecipe(recipe_name)
    return type(recipe_name) == "string" and string.sub(recipe_name, 1, #RECIPE_PREFIX) == RECIPE_PREFIX
end

AddPlayerPostInit(function(player)
    player:ListenForEvent("oncraft", function(inst, data)
        local recipe_name = data and data.recipe
        if type(recipe_name) == "table" then
            recipe_name = recipe_name.name
        end
        if not IsFreeRecipe(recipe_name) then
            return
        end

        local data_store = EnsureData(inst)
        data_store.count = data_store.count + 1

        if SHOW_REMAINING and inst.components.talker ~= nil then
            if DAILY_LIMIT <= 0 then
                inst.components.talker:Say(L.unlimited)
            else
                local remaining = math.max(0, DAILY_LIMIT - data_store.count)
                if remaining > 0 then
                    inst.components.talker:Say(string.format(L.remaining, remaining))
                else
                    inst.components.talker:Say(L.used)
                end
            end
        end

        if BROADCAST_ON_CRAFT and TheNet ~= nil and TheNet.Announce ~= nil then
            local name = inst.GetDisplayName ~= nil and inst:GetDisplayName() or "?"
            TheNet:Announce(PREFIX .. string.format(L.craft, name, recipe_name, NUMTOGIVE))
        end
    end)
end)