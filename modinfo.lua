local function GetLanguage()
    return locale ~= nil and locale or "zh"
end

local is_chinese = GetLanguage():find("zh") ~= nil

local MOD_VERSION = "1.0.0"

name = is_chinese and "每日白嫖" or "Daily Free"
description = is_chinese and [[
每天都有免费不要钱的东西可以在制作栏制作，不需要材料。
所有内容均可在自定义中调整。
版本: ]]..MOD_VERSION..[[
]] or [[
Every day you can craft free items in the crafting menu without materials.
Everything can be customized.
Version: ]]..MOD_VERSION..[[
]]

author = "橙 Orange"
version = MOD_VERSION

forumthread = ""
api_version = 10

dst_compatible = true
dont_starve_compatible = false
reign_of_giants_compatible = false

all_clients_require_mod = true
client_only_mod = false

icon_atlas = "preview.xml"
icon = "preview.tex"

server_filter_tags = {"每日白嫖", "Daily Free", "橙", "Orange"}

local function Title(title)
    return {
        name = title,
        hover = "",
        options = {{description = "", data = 0}},
        default = 0,
    }
end

local labels = {
    basic = is_chinese and "========== 基础设置 ==========" or "========== Basic Settings ==========",
    enable_mod = is_chinese and "启用每日白嫖" or "Enable Daily Free",
    enable_mod_hover = is_chinese and "是否启用本模组的免费配方" or "Whether to enable free recipes",
    show_recipe = is_chinese and "显示制作栏配方" or "Show Crafting Recipe",
    show_recipe_hover = is_chinese and "关闭后不会添加免费配方" or "If disabled, no free recipe will be added",
    item_mode = is_chinese and "免费物品模式" or "Free Item Mode",
    item_mode_hover = is_chinese and "固定物品或每天随机物品" or "Fixed item or daily random item",
    fixed_item = is_chinese and "固定免费物品" or "Fixed Free Item",
    fixed_item_hover = is_chinese and "固定模式下每天免费制作的物品" or "Item crafted in fixed mode",
    random_pool = is_chinese and "每日随机物品池" or "Daily Random Pool",
    random_pool_hover = is_chinese and "随机模式下使用的物品池" or "Pool used in daily random mode",
    numtogive = is_chinese and "每次获得数量" or "Amount Per Craft",
    numtogive_hover = is_chinese and "每次制作获得的数量" or "Amount gained per craft",
    daily_limit = is_chinese and "每日免费次数" or "Daily Free Limit",
    daily_limit_hover = is_chinese and "0 表示无限次数" or "0 means unlimited",
    reset_mode = is_chinese and "次数重置模式" or "Reset Mode",
    reset_mode_hover = is_chinese and "每天刷新或永不刷新" or "Reset daily or never reset",
    require_alive = is_chinese and "仅存活玩家可用" or "Alive Players Only",
    require_alive_hover = is_chinese and "鬼魂状态不能制作" or "Ghost players cannot craft",
    world = is_chinese and "========== 世界限制 ==========" or "========== World Restrictions ==========",
    allow_surface = is_chinese and "允许地面世界" or "Allow Surface",
    allow_surface_hover = is_chinese and "是否允许在地面制作" or "Allow crafting on surface",
    allow_cave = is_chinese and "允许洞穴世界" or "Allow Cave",
    allow_cave_hover = is_chinese and "是否允许在洞穴制作" or "Allow crafting in caves",
    only_day = is_chinese and "仅白天可制作" or "Daytime Only",
    only_day_hover = is_chinese and "是否只在白天允许制作" or "Only allow crafting during day",
    crafting = is_chinese and "========== 制作设置 ==========" or "========== Crafting Settings ==========",
    recipe_filter = is_chinese and "制作栏分类" or "Crafting Filter",
    recipe_filter_hover = is_chinese and "配方显示在哪个制作栏分类" or "Which crafting filter the recipe appears in",
    require_tech = is_chinese and "科技要求" or "Tech Requirement",
    require_tech_hover = is_chinese and "配方需要的科技等级，默认无要求" or "Tech level required, default none",
    feedback = is_chinese and "========== 反馈设置 ==========" or "========== Feedback Settings ==========",
    show_remaining = is_chinese and "显示剩余次数" or "Show Remaining Uses",
    show_remaining_hover = is_chinese and "制作后提示今日剩余免费次数" or "Show remaining free uses after crafting",
    broadcast_on_craft = is_chinese and "制作时全服播报" or "Broadcast On Craft",
    broadcast_on_craft_hover = is_chinese and "制作免费物品时向全服播报" or "Announce to server when crafting",
    broadcast_style = is_chinese and "播报风格" or "Broadcast Style",
    broadcast_style_hover = is_chinese and "选择播报前缀风格" or "Choose broadcast prefix style",
    language = is_chinese and "提示语言" or "Message Language",
    language_hover = is_chinese and "选择游戏内提示语言" or "Choose in-game message language",
    enable = is_chinese and "启用" or "Enable",
    disable = is_chinese and "禁用" or "Disable",
    fixed = is_chinese and "固定物品" or "Fixed Item",
    daily_random = is_chinese and "每日随机" or "Daily Random",
    daily = is_chinese and "每天刷新" or "Reset Daily",
    never = is_chinese and "永不刷新" or "Never Reset",
    limit = function(n)
        if n == 0 then
            return is_chinese and "无限次数" or "Unlimited"
        end
        return is_chinese and (n.."次/天") or (n.." uses/day")
    end,
    num = function(n)
        return is_chinese and (n.."个") or (n.." pcs")
    end,
    items = {
        cutgrass = is_chinese and "草" or "Cut Grass",
        twigs = is_chinese and "树枝" or "Twigs",
        flint = is_chinese and "燧石" or "Flint",
        rocks = is_chinese and "石头" or "Rocks",
        log = is_chinese and "木头" or "Log",
        goldnugget = is_chinese and "金块" or "Gold Nugget",
        silk = is_chinese and "蜘蛛丝" or "Silk",
        pigskin = is_chinese and "猪皮" or "Pig Skin",
        beefalowool = is_chinese and "牛毛" or "Beefalo Wool",
        nightmarefuel = is_chinese and "噩梦燃料" or "Nightmare Fuel",
        livinglog = is_chinese and "活木" or "Living Log",
        gears = is_chinese and "齿轮" or "Gears",
        marble = is_chinese and "大理石" or "Marble",
        honeycomb = is_chinese and "蜂巢" or "Honeycomb",
    },
    pools = {
        basic = is_chinese and "基础资源池" or "Basic Pool",
        rare = is_chinese and "稀有资源池" or "Rare Pool",
        mixed = is_chinese and "混合资源池" or "Mixed Pool",
    },
    filters = {
        MODS = is_chinese and "模组" or "Mods",
        TOOLS = is_chinese and "工具" or "Tools",
        SURVIVAL = is_chinese and "生存" or "Survival",
        REFINE = is_chinese and "精炼" or "Refine",
        MAGIC = is_chinese and "魔法" or "Magic",
        SCIENCE = is_chinese and "科学" or "Science",
        LIGHT = is_chinese and "照明" or "Light",
        COMBAT = is_chinese and "战斗" or "Combat",
        STRUCTURES = is_chinese and "建筑" or "Structures",
        FARM = is_chinese and "农场" or "Farm",
        DRESS = is_chinese and "衣物" or "Dress",
        SEAFARING = is_chinese and "航海" or "Seafaring",
        CARTOGRAPHY = is_chinese and "制图" or "Cartography",
    },
    techs = {
        none = is_chinese and "无要求" or "None",
        science1 = is_chinese and "科学一本" or "Science 1",
        science2 = is_chinese and "科学二本" or "Science 2",
        magic1 = is_chinese and "魔法一本" or "Magic 1",
        magic2 = is_chinese and "魔法二本" or "Magic 2",
    },
    styles = {
        simple = is_chinese and "简约" or "Simple",
        beautiful = is_chinese and "美观" or "Beautiful",
        elegant = is_chinese and "大方" or "Elegant",
        solemn = is_chinese and "庄重" or "Solemn",
    },
    langs = {
        zh = is_chinese and "中文" or "Chinese",
        en = is_chinese and "英语" or "English",
    },
}

configuration_options = {
    Title(labels.basic),
    {
        name = "enable_mod",
        label = labels.enable_mod,
        hover = labels.enable_mod_hover,
        options = {
            {description = labels.enable, data = true},
            {description = labels.disable, data = false},
        },
        default = true,
    },
    {
        name = "show_recipe",
        label = labels.show_recipe,
        hover = labels.show_recipe_hover,
        options = {
            {description = labels.enable, data = true},
            {description = labels.disable, data = false},
        },
        default = true,
    },
    {
        name = "item_mode",
        label = labels.item_mode,
        hover = labels.item_mode_hover,
        options = {
            {description = labels.fixed, data = "fixed"},
            {description = labels.daily_random, data = "daily_random"},
        },
        default = "fixed",
    },
    {
        name = "fixed_item",
        label = labels.fixed_item,
        hover = labels.fixed_item_hover,
        options = {
            {description = labels.items.cutgrass, data = "cutgrass"},
            {description = labels.items.twigs, data = "twigs"},
            {description = labels.items.flint, data = "flint"},
            {description = labels.items.rocks, data = "rocks"},
            {description = labels.items.log, data = "log"},
            {description = labels.items.goldnugget, data = "goldnugget"},
            {description = labels.items.silk, data = "silk"},
            {description = labels.items.pigskin, data = "pigskin"},
            {description = labels.items.beefalowool, data = "beefalowool"},
            {description = labels.items.nightmarefuel, data = "nightmarefuel"},
            {description = labels.items.livinglog, data = "livinglog"},
            {description = labels.items.gears, data = "gears"},
            {description = labels.items.marble, data = "marble"},
            {description = labels.items.honeycomb, data = "honeycomb"},
        },
        default = "cutgrass",
    },
    {
        name = "random_pool",
        label = labels.random_pool,
        hover = labels.random_pool_hover,
        options = {
            {description = labels.pools.basic, data = "basic"},
            {description = labels.pools.rare, data = "rare"},
            {description = labels.pools.mixed, data = "mixed"},
        },
        default = "mixed",
    },
    {
        name = "numtogive",
        label = labels.numtogive,
        hover = labels.numtogive_hover,
        options = {
            {description = labels.num(1), data = 1},
            {description = labels.num(2), data = 2},
            {description = labels.num(3), data = 3},
            {description = labels.num(4), data = 4},
            {description = labels.num(5), data = 5},
            {description = labels.num(6), data = 6},
            {description = labels.num(7), data = 7},
            {description = labels.num(8), data = 8},
            {description = labels.num(9), data = 9},
            {description = labels.num(10), data = 10},
        },
        default = 1,
    },
    {
        name = "daily_limit",
        label = labels.daily_limit,
        hover = labels.daily_limit_hover,
        options = {
            {description = labels.limit(0), data = 0},
            {description = labels.limit(1), data = 1},
            {description = labels.limit(2), data = 2},
            {description = labels.limit(3), data = 3},
            {description = labels.limit(4), data = 4},
            {description = labels.limit(5), data = 5},
            {description = labels.limit(6), data = 6},
            {description = labels.limit(7), data = 7},
            {description = labels.limit(8), data = 8},
            {description = labels.limit(9), data = 9},
            {description = labels.limit(10), data = 10},
        },
        default = 1,
    },
    {
        name = "reset_mode",
        label = labels.reset_mode,
        hover = labels.reset_mode_hover,
        options = {
            {description = labels.daily, data = "daily"},
            {description = labels.never, data = "never"},
        },
        default = "daily",
    },
    {
        name = "require_alive",
        label = labels.require_alive,
        hover = labels.require_alive_hover,
        options = {
            {description = labels.enable, data = true},
            {description = labels.disable, data = false},
        },
        default = true,
    },
    Title(""),
    Title(labels.world),
    {
        name = "allow_surface",
        label = labels.allow_surface,
        hover = labels.allow_surface_hover,
        options = {
            {description = labels.enable, data = true},
            {description = labels.disable, data = false},
        },
        default = true,
    },
    {
        name = "allow_cave",
        label = labels.allow_cave,
        hover = labels.allow_cave_hover,
        options = {
            {description = labels.enable, data = true},
            {description = labels.disable, data = false},
        },
        default = true,
    },
    {
        name = "only_day",
        label = labels.only_day,
        hover = labels.only_day_hover,
        options = {
            {description = labels.enable, data = true},
            {description = labels.disable, data = false},
        },
        default = false,
    },
    Title(""),
    Title(labels.crafting),
    {
        name = "recipe_filter",
        label = labels.recipe_filter,
        hover = labels.recipe_filter_hover,
        options = {
            {description = labels.filters.MODS, data = "MODS"},
            {description = labels.filters.TOOLS, data = "TOOLS"},
            {description = labels.filters.SURVIVAL, data = "SURVIVAL"},
            {description = labels.filters.REFINE, data = "REFINE"},
            {description = labels.filters.MAGIC, data = "MAGIC"},
            {description = labels.filters.SCIENCE, data = "SCIENCE"},
            {description = labels.filters.LIGHT, data = "LIGHT"},
            {description = labels.filters.COMBAT, data = "COMBAT"},
            {description = labels.filters.STRUCTURES, data = "STRUCTURES"},
            {description = labels.filters.FARM, data = "FARM"},
            {description = labels.filters.DRESS, data = "DRESS"},
            {description = labels.filters.SEAFARING, data = "SEAFARING"},
            {description = labels.filters.CARTOGRAPHY, data = "CARTOGRAPHY"},
        },
        default = "MODS",
    },
    {
        name = "require_tech",
        label = labels.require_tech,
        hover = labels.require_tech_hover,
        options = {
            {description = labels.techs.none, data = "none"},
            {description = labels.techs.science1, data = "science1"},
            {description = labels.techs.science2, data = "science2"},
            {description = labels.techs.magic1, data = "magic1"},
            {description = labels.techs.magic2, data = "magic2"},
        },
        default = "none",
    },
    Title(""),
    Title(labels.feedback),
    {
        name = "show_remaining",
        label = labels.show_remaining,
        hover = labels.show_remaining_hover,
        options = {
            {description = labels.enable, data = true},
            {description = labels.disable, data = false},
        },
        default = true,
    },
    {
        name = "broadcast_on_craft",
        label = labels.broadcast_on_craft,
        hover = labels.broadcast_on_craft_hover,
        options = {
            {description = labels.enable, data = true},
            {description = labels.disable, data = false},
        },
        default = true,
    },
    {
        name = "broadcast_style",
        label = labels.broadcast_style,
        hover = labels.broadcast_style_hover,
        options = {
            {description = labels.styles.simple, data = "simple"},
            {description = labels.styles.beautiful, data = "beautiful"},
            {description = labels.styles.elegant, data = "elegant"},
            {description = labels.styles.solemn, data = "solemn"},
        },
        default = "simple",
    },
    {
        name = "language",
        label = labels.language,
        hover = labels.language_hover,
        options = {
            {description = labels.langs.zh, data = "zh"},
            {description = labels.langs.en, data = "en"},
        },
        default = "zh",
    },
}