-- Decompiled with Potassium's decompiler.

local u1 = {
    LEVEL = 10,
    SELL_BACK = 0.5,
    MAX_PIECES = 340,
    UNLIMITED_CAP = 500,
    LIST = {
        {
            id = "HideoutUpgrade",
            name = "Hideout Upgrade",
            price = 10000,
            level = 25,
            upgrade = true,
            about = "Opens up the basement\'s second floor."
        },
        {
            id = "Treadmill",
            name = "Treadmill",
            price = 500,
            limit = 1,
            about = "Morning cardio. The whole crew moves 10% faster.",
            boost = {
                speed = 0.1
            }
        },
        {
            id = "Bed",
            name = "Bed",
            price = 750,
            limit = 1,
            about = "A good night\'s sleep. Every night lasts an hour longer, till 8 AM.",
            boost = {
                night = 60
            }
        },
        {
            id = "Bookshelf",
            name = "Bookshelf",
            price = 1000,
            limit = 1,
            about = "Knowledge is power. The whole crew earns 10% more XP.",
            boost = {
                xp = 0.1
            }
        },
        {
            id = "MedicineCabinet",
            name = "Medicine Cabinet",
            price = 1000,
            limit = 1,
            wall = true,
            about = "Vitamins and painkillers. The whole crew has 25% more stamina.",
            boost = {
                stamina = 0.25
            }
        },
        {
            id = "GangsterThrone",
            name = "Gangster\'s Throne",
            price = 12000,
            limit = 1,
            unlock = "Island",
            about = "The island boss\'s gold throne. The whole crew earns 10% more XP.",
            boost = {
                xp = 0.1
            }
        },
        {
            id = "GangRadio",
            name = "Gang Radio",
            price = 10000,
            limit = 1,
            unlock = "Island",
            about = "The gangsters\' scanner, tuned to the police. Every call takes them 5 seconds longer.",
            boost = {
                police = 5
            }
        },
        {
            id = "LilysDrawing",
            name = "Lily\'s Drawing",
            price = 7500,
            limit = 1,
            wall = true,
            decor = true,
            unlock = "Lily",
            about = "Lily\'s drawing with her and her dad. The whole crew\'s stamina refills 15% faster.",
            boost = {
                regen = 0.15
            }
        },
        {
            id = "LilysTeddy",
            name = "Lily\'s Teddy",
            price = 6000,
            limit = 1,
            decor = true,
            unlock = "Lily",
            about = "A thank-you from Lily. The whole crew gets +5% cut.",
            boost = {
                cut = 5
            }
        },
        {
            id = "MoneyBrick",
            name = "Brick of Money",
            price = 20000,
            decor = true,
            about = "A brick of cash, just for flexing. They stack - as high as you like."
        },
        {
            id = "DisplayCase",
            name = "Display Case",
            price = 1500,
            decor = true,
            about = "Show off your rarest finds - or the tools of the trade."
        },
        {
            id = "ClothingRack",
            name = "Clothing Rack",
            price = 800,
            limit = 20,
            decor = true,
            about = "Hang up the designer clothes you\'ve stolen. Eight to a rack."
        },
        {
            id = "ShoeCabinet",
            name = "Shoe Cabinet",
            price = 1200,
            limit = 10,
            decor = true,
            about = "Six lit cubbies for your sneaker collection."
        },
        {
            id = "CryptoHacker",
            name = "Automatic Crypto Hacker",
            price = 25000,
            limit = 2,
            decor = true,
            level = 50,
            cracker = true,
            truck = true,
            about = "Set a crypto wallet or a Cold Key on its cradle and it tries 10 PINs on it by itself."
        },
        {
            id = "RelicShelf",
            name = "Relic Shelf",
            price = 5000,
            limit = 1,
            decor = true,
            unlock = "FirstRelic",
            about = "A lit spot for each of the five Christmas relics. Fill it to light the star."
        },
        {
            id = "Snowman",
            name = "Snowman",
            price = 2500,
            limit = 10,
            decor = true,
            unlock = "Relics",
            about = "A frosty friend for the hideout. Never melts."
        },
        {
            id = "WeaponShelf",
            name = "Weapon Shelf",
            price = 4000,
            limit = 2,
            decor = true,
            level = 10,
            truck = true,
            wall = true,
            about = "Racks six weapons. Fits in the truck."
        },
        {
            id = "PaintBooth",
            name = "Paint Booth",
            price = 3500,
            limit = 1,
            decor = true,
            level = 10,
            truck = true,
            about = "Paints your weapons in the skins you\'ve unlocked. Fits in the truck."
        },
        {
            id = "VendingMachine",
            name = "VOLT Vending Machine",
            price = 3000,
            limit = 4,
            decor = true,
            unlock = "EnergyDrink",
            about = "Keeps the crew\'s VOLT energy drinks, and sells you one a day for $100."
        },
        {
            id = "Chest",
            name = "Chest",
            price = 300,
            decor = true,
            about = "Somewhere to keep the good stuff. Drop your loot in."
        },
        {
            id = "Shelf",
            name = "Shelf",
            price = 500,
            decor = true,
            about = "Sturdy metal shelves to put your loot on."
        },
        {
            id = "Desk",
            name = "Desk",
            price = 400,
            limit = 10,
            decor = true,
            about = "Every crew needs an office."
        },
        {
            id = "Couch",
            name = "Couch",
            price = 600,
            limit = 10,
            decor = true,
            about = "Somewhere to sit between jobs."
        },
        {
            id = "TV",
            name = "TV",
            price = 900,
            limit = 10,
            decor = true,
            about = "A big screen for the hideout."
        },
        {
            id = "ArcadeMachine",
            name = "Arcade Machine",
            price = 1000,
            limit = 15,
            decor = true,
            about = "Plays Brick Blitz, with the crew\'s high scores on its screen."
        },
        {
            id = "Jukebox",
            name = "Jukebox",
            price = 1500,
            limit = 10,
            decor = true,
            about = "Music for the hideout. Punch its buttons to change the song."
        },
        {
            id = "ChessTable",
            name = "Chess Table",
            price = 2000,
            limit = 4,
            decor = true,
            about = "A game of chess for two. Sit in either chair to play - or swap chairs and play both sides."
        },
        {
            id = "GoldTrophy",
            name = "Gold Trophy",
            price = 2500,
            limit = 2,
            decor = true,
            about = "For the best crew in town."
        },
        {
            id = "Rug",
            name = "Rug",
            price = 150,
            limit = 10,
            decor = true,
            about = "Ties the hideout together."
        },
        {
            id = "Plant",
            name = "Plant",
            price = 100,
            limit = 20,
            decor = true,
            about = "A little bit of green."
        },
        {
            id = "TallPlant",
            name = "Tall Plant",
            price = 250,
            limit = 20,
            decor = true,
            about = "A snake plant in a big pot."
        },
        {
            id = "FloorLamp",
            name = "Floor Lamp",
            price = 250,
            limit = 20,
            decor = true,
            about = "Lights up the hideout after dark."
        },
        {
            id = "TikiTorch",
            name = "Tiki Torch",
            price = 300,
            limit = 20,
            decor = true,
            unlock = "Island",
            about = "A little bit of the island."
        },
        {
            id = "StarryNight",
            name = "The Starry Night (print)",
            price = 400,
            limit = 2,
            decor = true,
            wall = true,
            original = "Masterpiece",
            about = "A copy, obviously. Hangs on a wall."
        },
        {
            id = "WaterLilies",
            name = "Water Lilies (print)",
            price = 400,
            limit = 2,
            decor = true,
            wall = true,
            original = "WaterLilies",
            about = "A copy, obviously. Hangs on a wall."
        },
        {
            id = "HorseThieves",
            name = "Horse Thieves (print)",
            price = 600,
            limit = 2,
            decor = true,
            wall = true,
            original = "HorseThieves",
            about = "A copy, obviously. Hangs on a wall."
        },
        {
            id = "SierraNevada",
            name = "Sierra Nevada (print)",
            price = 600,
            limit = 2,
            decor = true,
            wall = true,
            original = "SierraNevada",
            about = "A copy, obviously. Hangs on a wall."
        },
        {
            id = "NeonSign",
            name = "Neon Sign",
            price = 800,
            limit = 4,
            decor = true,
            wall = true,
            about = "Glows green all night. Hangs on a wall."
        },
        {
            id = "WallClock",
            name = "Wall Clock",
            price = 150,
            limit = 4,
            decor = true,
            wall = true,
            about = "Always ten past ten. Hangs on a wall."
        }
    },
    FOUND = { {
            id = "RustysJournal",
            name = "Rusty\'s Journal",
            price = 0,
            found = "RustysJournal",
            about = "Rusty\'s old journal."
        } },
    SHOES = {
        Sneakers = true,
        SnakeskinBoots = true,
        HighTopSneakers = true,
        DesignerHeels = true,
        LeatherBoots = true
    }
};

function u1.isShoes(p2) -- Line: 203
    -- upvalues: u1 (copy)
    local v3;

    if type(p2) == "string" then
        v3 = u1.SHOES[p2] == true and true or string.sub(p2, 1, 15) == "LimitedSneakers";
    else
        v3 = false;
    end;

    return v3;
end;

u1.WEAPONS = {
    Pistol = true,
    AK47 = true,
    Axe = true,
    Bat = true,
    Crowbar = true,
    Taser = true
};

function u1.isWeapon(p4) -- Line: 210
    -- upvalues: u1 (copy)
    local v5;

    if type(p4) == "string" then
        v5 = u1.WEAPONS[p4] == true;
    else
        v5 = false;
    end;

    return v5;
end;

u1.BY_ID = {};

for _, v in { u1.LIST, u1.FOUND } do
    for _, v2 in v do
        u1.BY_ID[v2.id] = v2;
    end;
end;

return u1;