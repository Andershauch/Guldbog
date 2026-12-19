local _, ns = ...

-- Profession skill line IDs (same as Classic/Mainline).
ns.SKILL = {
  MINING = 186,
  BLACKSMITHING = 164,
  TAILORING = 197,
  ENCHANTING = 333,
  SKINNING = 393,
  LEATHERWORKING = 165,
  COOKING = 185,
  FIRST_AID = 129,
  FISHING = 356,
  ALCHEMY = 171,
  HERBALISM = 182,
  ENGINEERING = 202,
}

-- Secondary professions every character can have on top of the two primary ones.
ns.SECONDARY = { [185] = true, [129] = true, [356] = true }

-- English client names, used only as a fallback when skill line IDs are unavailable.
ns.PROF_NAMES = {
  [186] = "Mining",
  [164] = "Blacksmithing",
  [197] = "Tailoring",
  [333] = "Enchanting",
  [393] = "Skinning",
  [165] = "Leatherworking",
  [185] = "Cooking",
  [129] = "First Aid",
  [356] = "Fishing",
  [171] = "Alchemy",
  [182] = "Herbalism",
  [202] = "Engineering",
}

local S = ns.SKILL

-- Materials our crafting professions use: itemID -> skill line, or a list of
-- skill lines when several professions use it. Only a fallback for characters
-- whose profession window hasn't been opened yet; the window read wins.
-- Classic item IDs up to skill 300. Forever may differ for new items.
local BS_ENG, CLOTH = { S.BLACKSMITHING, S.ENGINEERING }, { S.TAILORING, S.FIRST_AID }
ns.USED_BY = {
  -- Mining (smelting): ore
  [2770] = S.MINING, -- Copper Ore
  [2771] = S.MINING, -- Tin Ore
  [2775] = S.MINING, -- Silver Ore
  [2772] = S.MINING, -- Iron Ore
  [2776] = S.MINING, -- Gold Ore
  [3858] = S.MINING, -- Mithril Ore
  [7911] = S.MINING, -- Truesilver Ore
  [10620] = S.MINING, -- Thorium Ore
  [11370] = S.MINING, -- Dark Iron Ore

  -- Blacksmithing and Engineering: bars, stone
  [2840] = BS_ENG, -- Copper Bar
  [3576] = S.BLACKSMITHING, -- Tin Bar
  [2841] = BS_ENG, -- Bronze Bar
  [2842] = S.BLACKSMITHING, -- Silver Bar
  [3575] = BS_ENG, -- Iron Bar
  [3577] = S.BLACKSMITHING, -- Gold Bar
  [3859] = S.BLACKSMITHING, -- Steel Bar
  [3860] = BS_ENG, -- Mithril Bar
  [6037] = S.BLACKSMITHING, -- Truesilver Bar
  [12359] = BS_ENG, -- Thorium Bar
  [11371] = S.BLACKSMITHING, -- Dark Iron Bar
  [12360] = S.BLACKSMITHING, -- Arcanite Bar
  [2835] = BS_ENG, -- Rough Stone
  [2836] = BS_ENG, -- Coarse Stone
  [2838] = BS_ENG, -- Heavy Stone
  [7912] = BS_ENG, -- Solid Stone
  [12365] = BS_ENG, -- Dense Stone

  -- Engineering: parts
  [4359] = S.ENGINEERING, -- Handful of Copper Bolts
  [4361] = S.ENGINEERING, -- Copper Tube
  [4357] = S.ENGINEERING, -- Rough Blasting Powder
  [4364] = S.ENGINEERING, -- Coarse Blasting Powder
  [4371] = S.ENGINEERING, -- Bronze Tube
  [4375] = S.ENGINEERING, -- Whirring Bronze Gizmo
  [4377] = S.ENGINEERING, -- Heavy Blasting Powder
  [4389] = S.ENGINEERING, -- Gyrochronatom
  [10505] = S.ENGINEERING, -- Solid Blasting Powder
  [10559] = S.ENGINEERING, -- Mithril Tube
  [10560] = S.ENGINEERING, -- Unstable Trigger
  [10561] = S.ENGINEERING, -- Mithril Casing
  [15992] = S.ENGINEERING, -- Dense Blasting Powder
  [15994] = S.ENGINEERING, -- Thorium Widget

  -- Tailoring (and First Aid bandages): cloth, bolts, thread
  [2320] = S.TAILORING, -- Coarse Thread
  [2321] = S.TAILORING, -- Fine Thread
  [4291] = S.TAILORING, -- Silken Thread
  [8343] = S.TAILORING, -- Heavy Silken Thread
  [14341] = S.TAILORING, -- Rune Thread
  [2589] = CLOTH, -- Linen Cloth
  [2996] = S.TAILORING, -- Bolt of Linen Cloth
  [2592] = CLOTH, -- Wool Cloth
  [2997] = S.TAILORING, -- Bolt of Woolen Cloth
  [4306] = CLOTH, -- Silk Cloth
  [4305] = S.TAILORING, -- Bolt of Silk Cloth
  [4338] = CLOTH, -- Mageweave Cloth
  [4339] = S.TAILORING, -- Bolt of Mageweave
  [14047] = CLOTH, -- Runecloth
  [14048] = S.TAILORING, -- Bolt of Runecloth
  [14256] = S.TAILORING, -- Felcloth

  -- Enchanting: dust, essences, shards
  [10940] = S.ENCHANTING, -- Strange Dust
  [11083] = S.ENCHANTING, -- Soul Dust
  [11137] = S.ENCHANTING, -- Vision Dust
  [11176] = S.ENCHANTING, -- Dream Dust
  [16204] = S.ENCHANTING, -- Illusion Dust
  [10938] = S.ENCHANTING, -- Lesser Magic Essence
  [10939] = S.ENCHANTING, -- Greater Magic Essence
  [10998] = S.ENCHANTING, -- Lesser Astral Essence
  [11082] = S.ENCHANTING, -- Greater Astral Essence
  [11134] = S.ENCHANTING, -- Lesser Mystic Essence
  [11135] = S.ENCHANTING, -- Greater Mystic Essence
  [11174] = S.ENCHANTING, -- Lesser Nether Essence
  [11175] = S.ENCHANTING, -- Greater Nether Essence
  [16202] = S.ENCHANTING, -- Lesser Eternal Essence
  [16203] = S.ENCHANTING, -- Greater Eternal Essence
  [10978] = S.ENCHANTING, -- Small Glimmering Shard
  [11084] = S.ENCHANTING, -- Large Glimmering Shard
  [11138] = S.ENCHANTING, -- Small Glowing Shard
  [11139] = S.ENCHANTING, -- Large Glowing Shard
  [11177] = S.ENCHANTING, -- Small Radiant Shard
  [11178] = S.ENCHANTING, -- Large Radiant Shard
  [14343] = S.ENCHANTING, -- Small Brilliant Shard
  [14344] = S.ENCHANTING, -- Large Brilliant Shard

  -- Leatherworking: leather, hides, salt
  [2934] = S.LEATHERWORKING, -- Ruined Leather Scraps
  [2318] = S.LEATHERWORKING, -- Light Leather
  [2319] = S.LEATHERWORKING, -- Medium Leather
  [4234] = S.LEATHERWORKING, -- Heavy Leather
  [4304] = S.LEATHERWORKING, -- Thick Leather
  [8170] = S.LEATHERWORKING, -- Rugged Leather
  [783]  = S.LEATHERWORKING, -- Light Hide
  [4232] = S.LEATHERWORKING, -- Medium Hide
  [4235] = S.LEATHERWORKING, -- Heavy Hide
  [8169] = S.LEATHERWORKING, -- Thick Hide
  [8171] = S.LEATHERWORKING, -- Rugged Hide
  [4289] = S.LEATHERWORKING, -- Salt

  -- Alchemy: herbs and vials
  [2447] = S.ALCHEMY, -- Peacebloom
  [765]  = S.ALCHEMY, -- Silverleaf
  [2449] = S.ALCHEMY, -- Earthroot
  [785]  = S.ALCHEMY, -- Mageroyal
  [2450] = S.ALCHEMY, -- Briarthorn
  [2453] = S.ALCHEMY, -- Bruiseweed
  [2452] = S.ALCHEMY, -- Swiftthistle
  [3820] = S.ALCHEMY, -- Stranglekelp
  [3355] = S.ALCHEMY, -- Wild Steelbloom
  [3369] = S.ALCHEMY, -- Grave Moss
  [3356] = S.ALCHEMY, -- Kingsblood
  [3357] = S.ALCHEMY, -- Liferoot
  [3818] = S.ALCHEMY, -- Fadeleaf
  [3821] = S.ALCHEMY, -- Goldthorn
  [3358] = S.ALCHEMY, -- Khadgar's Whisker
  [3819] = S.ALCHEMY, -- Wintersbite
  [4625] = S.ALCHEMY, -- Firebloom
  [8831] = S.ALCHEMY, -- Purple Lotus
  [8836] = S.ALCHEMY, -- Arthas' Tears
  [8838] = S.ALCHEMY, -- Sungrass
  [8839] = S.ALCHEMY, -- Blindweed
  [8845] = S.ALCHEMY, -- Ghost Mushroom
  [8846] = S.ALCHEMY, -- Gromsblood
  [13464] = S.ALCHEMY, -- Golden Sansam
  [13463] = S.ALCHEMY, -- Dreamfoil
  [13465] = S.ALCHEMY, -- Mountain Silversage
  [13466] = S.ALCHEMY, -- Plaguebloom
  [13467] = S.ALCHEMY, -- Icecap
  [13468] = S.ALCHEMY, -- Black Lotus
  [3371] = S.ALCHEMY, -- Empty Vial
  [3372] = S.ALCHEMY, -- Leaded Vial
  [8925] = S.ALCHEMY, -- Crystal Vial
  [18256] = S.ALCHEMY, -- Imbued Vial
}

-- Does this profession use the material, according to the fixed list?
function ns.UsedBy(itemID, skill)
  local u = ns.USED_BY[itemID]
  if type(u) == "table" then
    for _, s in ipairs(u) do if s == skill then return true end end
    return false
  end
  return u == skill
end

-- Profession tools: always kept, never suggested for sale.
ns.TOOLS = {
  [2901] = true, -- Mining Pick
  [5956] = true, -- Blacksmith Hammer
  [7005] = true, -- Skinning Knife
  [6256] = true, -- Fishing Pole
  [6365] = true, -- Strong Fishing Pole
  [4471] = true, -- Flint and Tinder
}

-- Recipe items: item class 9, subclass -> profession skill line.
ns.RECIPE_CLASS = 9
ns.RECIPE_SUBCLASS = {
  [1] = S.LEATHERWORKING,
  [2] = S.TAILORING,
  [3] = S.ENGINEERING,
  [4] = S.BLACKSMITHING,
  [5] = S.COOKING,
  [6] = S.ALCHEMY,
  [7] = S.FIRST_AID,
  [8] = S.ENCHANTING,
  [9] = S.FISHING,
}

-- Who can wear and wield what. Based on Classic rules; Forever may differ.
-- Item class 4 = armor (subclass), item class 2 = weapon (subclass).
-- A number means "from this level"; true means always.
ns.ARMOR = {
  [0] = { ALL = true },                                     -- misc: rings, necks, trinkets, off-hands
  [1] = { ALL = true },                                     -- cloth (incl. cloaks)
  [2] = { WARRIOR = true, PALADIN = true, HUNTER = true, ROGUE = true, SHAMAN = true, DRUID = true },
  [3] = { WARRIOR = true, PALADIN = true, HUNTER = 40, SHAMAN = 40 },
  [4] = { WARRIOR = 40, PALADIN = 40 },
  [6] = { WARRIOR = true, PALADIN = true, SHAMAN = true }, -- shields
}

ns.WEAPONS = {
  WARRIOR = { [0]=1,[1]=1,[2]=1,[3]=1,[4]=1,[5]=1,[6]=1,[7]=1,[8]=1,[10]=1,[13]=1,[15]=1,[16]=1,[18]=1 },
  PALADIN = { [0]=1,[1]=1,[4]=1,[5]=1,[6]=1,[7]=1,[8]=1 },
  HUNTER  = { [0]=1,[1]=1,[2]=1,[3]=1,[6]=1,[7]=1,[8]=1,[10]=1,[13]=1,[15]=1,[16]=1,[18]=1 },
  ROGUE   = { [2]=1,[3]=1,[4]=1,[7]=1,[13]=1,[15]=1,[16]=1,[18]=1 },
  PRIEST  = { [4]=1,[10]=1,[15]=1,[19]=1 },
  SHAMAN  = { [0]=1,[1]=1,[4]=1,[5]=1,[10]=1,[13]=1,[15]=1 },
  MAGE    = { [7]=1,[10]=1,[15]=1,[19]=1 },
  WARLOCK = { [7]=1,[10]=1,[15]=1,[19]=1 },
  DRUID   = { [4]=1,[5]=1,[10]=1,[13]=1,[15]=1 },
}

-- Can a character of this class token and level use the item right now?
function ns.CanUse(classToken, level, itemClass, subclass, minLevel)
  if not classToken or not level then return false end
  if minLevel and level < minLevel then return false end
  if itemClass == 4 then
    local rule = ns.ARMOR[subclass]
    if not rule then return false end
    local r = rule.ALL or rule[classToken]
    if r == true then return true end
    return type(r) == "number" and level >= r
  elseif itemClass == 2 then
    local w = ns.WEAPONS[classToken]
    return w ~= nil and w[subclass] ~= nil
  end
  return false
end
