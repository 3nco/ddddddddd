-- Decompiled with Potassium's decompiler.

return {
    {
        id = "SneakHouse",
        title = "Sneak around a house",
        event = "SneakHouse",
        cash = 50,
        xp = 10,
        lines = { "Creep round a house in town - stay close to its walls.", "Press [C] to sneak - if you don\'t, the people inside will hear you." }
    },
    {
        id = "FindRock",
        title = "Find a rock",
        event = "Grab:Stone",
        cash = 50,
        xp = 10,
        lines = { "Rocks lie on the grass round the houses in town.", "Look at one and press [Left Click] to pick it up." }
    },
    {
        id = "BustWindow",
        title = "Bust a window",
        event = "SmashWindow",
        cash = 75,
        xp = 15,
        lines = { "Press [Right Click] to throw the rock at a house window.", "Smashing glass is loud - anyone home will hear it." }
    },
    {
        id = "StealItem",
        title = "Steal your first item",
        event = "Grab:Steal",
        cash = 200,
        xp = 40,
        lines = { "Climb in and find something worth money - press [Left Click] to pick it up.", "Press [E] on a small item to put it in your hotbar instead.", "Press [C] to crouch - walking and running make noise; crouching makes none." }
    },
    {
        id = "ToTruck",
        title = "Bring it back to the truck",
        event = "InTruck",
        cash = 150,
        xp = 25,
        lines = { "Carry it into the trailer of the truck you came in.", "Press [Q] to set it down." }
    },
    {
        id = "Sell",
        title = "Sell your haul",
        event = "Sell",
        cash = 200,
        xp = 30,
        lines = { "Ride the truck home (hold [E] on the job board).", "Put loot in the sell crate and pull the lever." }
    },
    {
        id = "BuyLockpick",
        title = "Buy a lockpick",
        event = "Buy:Lockpick",
        cash = 100,
        xp = 20,
        lines = { "Use the computer in the truck - it\'s under Tools.", "It won\'t appear in your hotbar - it\'s always on you." }
    },
    {
        id = "PickLock",
        title = "Pick a lock",
        event = "PickLock",
        cash = 250,
        xp = 40,
        lines = { "Look right at a locked door\'s outside knob.", "Hold [E] to pick it - it makes a little noise that can alert NPCs." }
    },
    {
        id = "BuyCutter",
        title = "Buy a glass cutter",
        event = "Buy:GlassCutter",
        cash = 150,
        xp = 25,
        lines = { "Quieter than a rock - it\'s under Tools." }
    },
    {
        id = "CutGlass",
        title = "Cut through a window",
        event = "CutWindow",
        cash = 300,
        xp = 50,
        lines = { "Hold [E] on a window to cut the glass out quietly.", "Then hold [E] again to climb through." }
    },
    {
        id = "RobMailbox",
        title = "Rob a mailbox",
        event = "RobMailbox",
        cash = 250,
        xp = 40,
        lines = { "Hold [E] on a house\'s mailbox and a package drops out.", "Pick it up and press [F] to tear it open.", "Some hold an axe, a pistol or other tools." }
    },
    {
        id = "KnockOut",
        title = "Knock someone out",
        event = "KnockOut",
        cash = 250,
        xp = 40,
        lines = { "A few punches, or a rock to the head.", "Do it before they get through to the police." }
    },
    {
        id = "BuyLifter",
        title = "Get stronger",
        event = "Buy:Lifter",
        cash = 300,
        xp = 50,
        lines = { "Buy the Lifter upgrade so you can pick up heavy loot.", "It\'s under Upgrades." }
    },
    {
        id = "LiftHeavy",
        title = "Steal something heavy",
        event = "Grab:Heavy",
        cash = 400,
        xp = 60,
        lines = { "Computers, paintings, vases, cash bags...", "Heavy loot is worth more - but it slows you down." }
    },
    {
        id = "HeavyToTruck",
        title = "Haul it to the truck",
        event = "InTruck:Heavy",
        cash = 600,
        xp = 80,
        lines = { "Get the heavy item into the trailer.", "It\'s too big for your hotbar - carry it." }
    },
    {
        id = "TieUp",
        title = "Tie someone up",
        event = "TieUp",
        cash = 500,
        xp = 75,
        lines = { "Buy zip ties at the computer - under Supplies, from level 7.", "Knock someone out, then hold [E] on them to tie them up." }
    },
    {
        id = "TorchSafe",
        title = "Burn into a safe",
        event = "TorchSafe",
        cash = 800,
        xp = 100,
        lines = { "Buy a blowtorch at the computer - under Tools, from level 9.", "Safes sit in basements and rich homes.", "Aim the blowtorch at a safe\'s door, then click and hold until it burns open." }
    },
    {
        id = "Level10",
        title = "Reach level 10",
        event = "Level",
        level = 10,
        cash = 500,
        xp = 0,
        lines = { "Stealing earns XP. AC gas unlocks at level 10." }
    },
    {
        id = "BuyGas",
        title = "Buy AC gas",
        event = "Buy:ACGas",
        cash = 500,
        xp = 80,
        lines = { "Supplies tab. The tank turns up at your feet." }
    },
    {
        id = "GasBuilding",
        title = "Gas a building",
        event = "GasBuilding",
        cash = 1000,
        xp = 150,
        lines = { "Hold the tank and hold [E] on a building\'s outdoor AC unit.", "Everyone inside falls asleep.", "Some buildings have fire alarms: hack them first (Remote Hacking Tool) or the gas won\'t work." }
    },
    {
        id = "SprayInside",
        title = "Tag a building - inside",
        event = "SprayInside",
        cash = 750,
        xp = 100,
        lines = { "Spray Paint is under Supplies at the computer.", "Get inside any building, take the can out and [Left Click] and hold on a wall till the tag\'s done." }
    },
    {
        id = "BuyEyeSight",
        title = "Buy Eye Sight",
        event = "Buy:EyeSight",
        cash = 750,
        xp = 100,
        lines = { "It\'s under Upgrades at the computer, from level 5.", "What a security camera sees shows up in red - stay out of it." }
    },
    {
        id = "KnockOutGuard",
        title = "Take out a security guard",
        event = "KnockOutGuard",
        cash = 1500,
        xp = 200,
        lines = { "Guards watch the house on the hill - and they\'re armed.", "Creep up on one and knock them out: a few punches, or one swing of a bat.", "Rocks just bounce off them." }
    },
    {
        id = "BuyHacker",
        title = "Unlock Hacker",
        event = "Buy:Hacker",
        cash = 1500,
        xp = 200,
        lines = { "Buy the Hacker upgrade - under Upgrades, once you\'re level 20.", "Hack ATMs and stolen phones, and use a card swiper." }
    },
    {
        id = "DrainCard",
        title = "Drain a card",
        event = "DrainCard",
        cash = 2000,
        xp = 250,
        lines = { "Buy a card swiper at the computer (Tools) - it turns up in front of you.", "Hold a stolen credit card or gift card and right-click a card swiper.", "Key in an amount and hit CHARGE. A gift card shows what\'s on it; ask for too much and it\'s declined." }
    },
    {
        id = "HackAtm",
        title = "Hack an ATM",
        event = "HackAtm",
        cash = 2000,
        xp = 250,
        lines = { "ATMs stand outside stores and apartment blocks on some nights.", "Hold [E] on one until it\'s hacked - cash bundles spill out.", "Grab them and sell them." }
    },
    {
        id = "DisableAlarm",
        title = "Disable a fire alarm",
        event = "DisableAlarm",
        cash = 2250,
        xp = 275,
        lines = { "Buy the Remote Hacking Tool at the computer - under Tools.", "Fire alarms hang from the ceilings of mansions, the electronics store and the house on the hill.", "Get close and press [Left Click] with the tool - they\'re off for the night." }
    },
    {
        id = "StealCar",
        title = "Steal a car",
        event = "StealCar",
        cash = 2500,
        xp = 300,
        lines = { "Buy Car Thief - under Upgrades, from level 25.", "Hold [E] at a parked car\'s door to break in, then drive it off.", "Sell it at the chop shop by the truck." }
    },
    {
        id = "DesertTrip",
        title = "Head out to the desert",
        event = "DesertTrip",
        cash = 3000,
        xp = 400,
        lines = { "Find the Desert Map - it turns up on the police chief\'s desk in the police station.", "With the map on you (in your hands or your hotbar), press [E] on the hideout\'s job board and pick the desert." }
    }
};