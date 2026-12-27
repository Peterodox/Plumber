--Reserved space below so all localization files line up



local _, addon = ...
local L = addon.L;


--Globals
BINDING_HEADER_PLUMBER = "Plumber Addon";
BINDING_NAME_TOGGLE_PLUMBER_LANDINGPAGE = "Toggle Plumber Expansion Summary";   --Show/hide Expansion Summary UI
BINDING_NAME_PLUMBER_QUESTWATCH_NEXT = "Focus On Next Quest";
BINDING_NAME_PLUMBER_QUESTWATCH_PREVIOUS = "Focus On Previous Quest";


--Module Control Panel
L["Addon Name Colon"] =  "Plumber: ";
L["Module Control"] = "Module Control";
L["Quick Slot Generic Description"] = "\n\n*Quick Slot is a set of clickable buttons that appear under certain conditions.";
L["Quick Slot Edit Mode"] = HUD_EDIT_MODE_MENU or "Edit Mode";
L["Quick Slot High Contrast Mode"] = "Toggle High Contrast Mode";
L["Quick Slot Reposition"] = "Change Position";
L["Quick Slot Layout"] = "Layout";
L["Quick Slot Layout Linear"] = "Linear";
L["Quick Slot Layout Radial"] = "Radial";
L["Restriction Combat"] = "Does not work in combat";    --Indicate a feature can only work when out of combat
L["Restriction Instance"] = "This feature does not work in instances.";
L["Map Pin Change Size Method"] = "\n\n*You can change the pin size in World Map> Map Filter> Plumber";
L["Toggle Plumber UI"] = "Toggle Plumber UI";
L["Toggle Plumber UI Tooltip"] = "Show the following Plumber UI in the Edit Mode:\n\n%s\n\nThis checkbox only controls their visibility in the Edit Mode. It will not enable or disable these modules.";
L["Remove New Feature Marker"] = "Remove New Feature Marker";
L["Remove New Feature Marker Tooltip"] = "New Feature Markers %s disappear after a week. But you can click this button to remove them now.";
L["Modules"] = "Modules";
L["Release Notes"] = "Release Notes";
L["Option AutoShowChangelog"] = "Auto Show Release Notes";
L["Option AutoShowChangelog Tooltip"] = "Automatically show release notes after an update.";
L["Category Colon"] = (CATEGORY or "Category")..": ";
L["Module Wrong Game Version"] = "This feature is ineffective for your current game version.";
L["Changelog Wrong Game Version"] = "The following changes do not apply to your current game version.";
L["Settings Panel"] = "Settings Panel";
L["Version"] = "Version";
L["New Features"] = "New Features";
L["New Feature Abbr"] = "New";
L["Format Month Day"] = EVENT_SCHEDULER_DAY_FORMAT or "%s %d";
L["Always On Module"] = "This module is always enabled.";
L["Return To Module List"] = "Return to List";
L["Generic Addon Conflict"] = "This module might be incompatible with addons of similar functionalities:"; -- Addon names are shown as new lines. Support showing multiple names.
L["Addon Conflict Format"] = "This module might be incompatible with %s."; -- Show one addon name. Used in changelogs.
L["Module Disabled Due To Addon Conflict"] = "This module is disabled because \"%s\" has similar features.";
L["Work In Progress Tag"] = "[WIP]";
L["Colon With Space"] = ": ";
L["Disabled Module Requires Reload Format"] = "You must %s to apply the changes.";	--We'll replace %s with a clickable "reload the UI"
L["Reload The UI"] = "reload the UI";
L["Click To Reload UI"] = "Click to reload the UI.";


--Settings Category
L["SC Signature"] = "Signature Features";
L["SC Current"] = "Current Content";
L["SC ActionBar"] = "Action Bars";
L["SC Chat"] = "Chat";
L["SC Collection"] = "Collections";
L["SC Instance"] = "Instances";
L["SC Inventory"] = "Inventory";
L["SC Loot"] = "Loot";
L["SC Map"] = "Map";
L["SC Profession"] = "Professions";
L["SC Quest"] = "Quests";
L["SC UnitFrame"] = "Unit Frame";
L["SC Old"] = "Legacy Content";
L["SC Housing"] = AUCTION_CATEGORY_HOUSING or "Housing";
L["SC Uncategorized"] = "Uncategorized";

--Settings Search Keywords, Search Tags
L["KW Tooltip"] = "Tooltip";
L["KW Transmog"] = "Transmog";
L["KW Vendor"] = "Vendor";
L["KW LegionRemix"] = "Legion Remix";
L["KW Housing"] = "Player Housing House";
L["KW Combat"] = "Combat";
L["KW ActionBar"] = "Action Bars";
L["KW Console"] = "Console Gamepad Controller";

--Filter Sort Method
L["SortMethod 1"] = "Name";  --Alphabetical Order
L["SortMethod 2"] = "Date added";  --New on the top


--Module Categories
--- order: 0
L["Module Category Unknown"] = "Unknown"    --Don't need to translate
--- order: 1
L["Module Category General"] = "General";
--- order: 2
L["Module Category NPC Interaction"] = "NPC Interaction";
--- order: 3
L["Module Category Tooltip"] = "Tooltip";   --Additional Info on Tooltips
--- order: 4
L["Module Category Class"] = "Class";   --Player Class (rogue, paladin...)
--- order: 5
L["Module Category Reduction"] = "Reduction";   --Reduce UI elements
--- order: -1
L["Module Category Timerunning"] = "Legion Remix";   --Change this based on timerunning season
--- order: -2
L["Module Category Beta"] = "Test Server";


L["Module Category Dragonflight"] = EXPANSION_NAME9 or "Dragonflight";  --Merge Expansion Feature (Dreamseeds, AzerothianArchives) Modules into this
L["Module Category Plumber"] = "Plumber";   --This addon's name

--Deprecated
L["Module Category Dreamseeds"] = "Dreamseeds";     --Added in patch 10.2.0
L["Module Category AzerothianArchives"] = "Azerothian Archives";     --Added in patch 10.2.5


--AutoJoinEvents
L["ModuleName AutoJoinEvents"] = "Auto Join Events";
L["ModuleDescription AutoJoinEvents"] = "Auto join these events when you interact with the NPC: \n\n- Time Rift\n\n- Theater Troupe";


--BackpackItemTracker
L["ModuleName BackpackItemTracker"] = "Backpack Item Tracker";
L["ModuleDescription BackpackItemTracker"] = "Track stackable items on the Bag UI as if they were currencies.\n\nHoliday tokens are automatically tracked and pinned to the left.";
L["Instruction Track Item"] = "Track Item";
L["Hide Not Owned Items"] = "Hide Not Owned Items";
L["Hide Not Owned Items Tooltip"] = "If you no longer own an item you tracked, it will be moved to a hidden menu.";
L["Concise Tooltip"] = "Concise Tooltip";
L["Concise Tooltip Tooltip"] = "Only shows the item's binding type and its max quantity.";
L["Item Track Too Many"] = "You may only track %d items at a time."
L["Tracking List Empty"] = "Your custom tracking list is empty.";
L["Holiday Ends Format"] = "Ends: %s";
L["Not Found"] = "Not Found";   --Item not found
L["Own"] = "Own";   --Something that the player has/owns
L["Numbers To Earn"] = "# To Earn";     --The number of items/currencies player can earn. The wording should be as abbreviated as possible.
L["Numbers Of Earned"] = "# Earned";    --The number of stuff the player has earned
L["Track Upgrade Currency"] = "Track Crests";       --Crest: e.g. Drake’s Dreaming Crest
L["Track Upgrade Currency Tooltip"] = "Pin the top-tier crest you have earned to the bar.";
L["Track Holiday Item"] = "Track Holiday Currency";       --e.g. Tricky Treats (Hallow's End)
L["Currently Pinned Colon"] = "Currently Pinned:";  --Tells the currently pinned item
L["Bar Inside The Bag"] = "Bar Inside The Bag";     --Put the bar inside the bag UI (below money/currency)
L["Bar Inside The Bag Tooltip"] = "Place the bar inside the bag UI.\n\nIt only works in Blizzard's Separate Bags mode.";
L["Catalyst Charges"] = "Catalyst Charges";


--GossipFrameMedal
L["ModuleName GossipFrameMedal"] = "Skyriding Race Medal";
L["ModuleDescription GossipFrameMedal Format"] = "Replace the default icon %s with the medal %s you earn.\n\nIt may take a brief moment to acquire your records when you interact with the NPC.";


--DruidModelFix (Disabled after 10.2.0)
L["ModuleName DruidModelFix"] = "Druid Model Fix";
L["ModuleDescription DruidModelFix"] = "Fix the Character UI model display issue caused by using Glyph of Stars\n\nThis bug will be fixed by Blizzard in 10.2.0 and this module will be removed.";
L["Model Layout"] = "Model Layout";


--PlayerChoiceFrameToken (PlayerChoiceFrame)
L["ModuleName PlayerChoiceFrameToken"] = "Choice UI: Item Cost";
L["ModuleDescription PlayerChoiceFrameToken"] = "Show how many items it needs to complete a certain action on the PlayerChoice UI.\n\nCurrently only supports events in The War Within.";


--EmeraldBountySeedList (Show available Seeds when approaching Emerald Bounty 10.2.0)
L["ModuleName EmeraldBountySeedList"] = "Quick Slot: Dreamseeds";
L["ModuleDescription EmeraldBountySeedList"] = "Show a list of Dreamseeds when you approach an Emerald Bounty."..L["Quick Slot Generic Description"];


--WorldMapPin: SeedPlanting (Add pins to WorldMapFrame which display soil locations and growth cycle/progress)
L["ModuleName WorldMapPinSeedPlanting"] = "Map Pin: Dreamseeds";
L["ModuleDescription WorldMapPinSeedPlanting"] = "Show Dreamseed Soil's locations and their Growth Cycles on the world map."..L["Map Pin Change Size Method"].."\n\n|cffd4641cEnabling this module will remove the game's default map pin for Emerald Bounty, which may affect the behavior of other addons.";
L["Pin Size"] = "Pin Size";


--PlayerChoiceUI: Dreamseed Nurturing (PlayerChoiceFrame Revamp)
L["ModuleName AlternativePlayerChoiceUI"] = "Choice UI: Dreamseed Nurturing";
L["ModuleDescription AlternativePlayerChoiceUI"] = "Replace the default Dreamseed Nurturing UI with a less view-blocking one, display the numbers of items you own, and allow you to auto contribute items by clicking and holding the button.";


--HandyLockpick (Right-click a lockbox in your bag to unlock when you are not in combat. Available to rogues and mechagnomes)
L["ModuleName HandyLockpick"] = "Handy Lockpick";
L["ModuleDescription HandyLockpick"] = "Right click a lockbox in your bag or Trade UI to unlock it.\n\n|cffd4641c- " ..L["Restriction Combat"].. "\n- Cannot directly unlock a bank item\n- Affected by Soft Targeting Mode";
L["Instruction Pick Lock"] = "<Right Click to Pick Lock>";


--MageComprehension (Right-click a scroll to cast Comprehend Scroll)
L["ModuleName MageComprehension"] = "Fast Comprehension";
L["ModuleDescription MageComprehension"] = "Right click a scroll in your bag or Trade UI to decipher it.\n\n|cffd4641c- " ..L["Restriction Combat"].. "\n- Cannot be used directly on a bank item\n- Affected by Soft Targeting Mode";
L["Instruction Comprehend Scroll"] = "<Right Click to Decipher>";


--BlizzFixEventToast (Make the toast banner (Level-up, Weekly Reward Unlocked, etc.) non-interactable so it doesn't block your mouse clicks)
L["ModuleName BlizzFixEventToast"] = "Event Toast";
L["ModuleDescription BlizzFixEventToast"] = "Modify the behavior of Event Toasts so they don't consume your mouse clicks. Also allow you to Right Click on the toast and close it immediately.\n\n*Event Toasts are banners that appear on the top of the screen when you complete certain activities.";


--Talking Head
L["ModuleName TalkingHead"] = HUD_EDIT_MODE_TALKING_HEAD_FRAME_LABEL or "Talking Head";
L["ModuleDescription TalkingHead"] = "Replace the default Talking Head UI with a clean, headless one.";
L["TalkingHead Option InstantText"] = "Instant Text";   --Should texts immediately, no gradual fading
L["TalkingHead Option TextOutline"] = "Text Outline";   --Added a stroke/outline to the letter
L["TalkingHead Option Condition Header"] = "Hide Texts From Source:";
L["TalkingHead Option Hide Everything"] = "Hide Everything";
L["TalkingHead Option Hide Everything Tooltip"] = "|cffff4800The subtitle will not appear anymore.|r\n\nThe voiceover will continue to play, and the transcription will be shown in the chat window.";
L["TalkingHead Option Condition WorldQuest"] = TRACKER_HEADER_WORLD_QUESTS or "World Quests";
L["TalkingHead Option Condition WorldQuest Tooltip"] = "Hide the subtitle if it's from a World Quest.\nSometimes Talking Head is triggered before accepting the World Quest, and we won't be able to hide it.";
L["TalkingHead Option Condition Instance"] = INSTANCE or "Instance";
L["TalkingHead Option Condition Instance Tooltip"] = "Hide the subtitle when you are in an instance.";
L["TalkingHead Option Below WorldMap"] = "Send To Back When Map Opened";
L["TalkingHead Option Below WorldMap Tooltip"] = "Send the Talking Head to the back when you open the World Map so it doesn't block it.";


--AzerothianArchives
L["ModuleName Technoscryers"] = "Quick Slot: Technoscryers";
L["ModuleDescription Technoscryers"] = "Show a button to put on the Technoscryers when you are doing Technoscrying World Quest."..L["Quick Slot Generic Description"];


--Navigator(Waypoint/SuperTrack) Shared Strings
L["Priority"] = "Priority";
L["Priority Default"] = "Default";  --WoW's default waypoint priority: Corpse, Quest, Scenario, Content
L["Priority Default Tooltip"] = "Follow WoW's default settings. Prioritize quest, corpse, vendor locations if possible. Otherwise, start tracking active seeds.";
L["Stop Tracking"] = "Stop Tracking";
L["Click To Track Location"] = "|TInterface/AddOns/Plumber/Art/SuperTracking/TooltipIcon-SuperTrack:0:0:0:0|t " .. "Left click to track locations";
L["Click To Track In TomTom"] = "|TInterface/AddOns/Plumber/Art/SuperTracking/TooltipIcon-TomTom:0:0:0:0|t " .. "Left click to track in TomTom";


--Navigator_Dreamseed (Use Super Tracking to navigate players)
L["ModuleName Navigator_Dreamseed"] = "Navigator: Dreamseeds";
L["ModuleDescription Navigator_Dreamseed"] = "Use the Waypoint system to guide you to the Dreamseeds.\n\n*Right click on the location indicator (if any) for more options.\n\n|cffd4641cThe game's default waypoints will be replaced while you are in the Emerald Dream.\n\nSeed location indicator may be overridden by quests.|r";
L["Priority New Seeds"] = "Finding New Seeds";
L["Priority Rewards"] = "Collecting Rewards";
L["Stop Tracking Dreamseed Tooltip"] = "Stop tracking seeds until you Left Click on a map pin.";


--BlizzFixWardrobeTrackingTip (Permanently disable the tip for wardrobe shortcuts)
L["ModuleName BlizzFixWardrobeTrackingTip"] = "Blitz Fix: Wardrobe Tip";
L["ModuleDescription BlizzFixWardrobeTrackingTip"] = "Hide the tutorial for Wardrobe shortcuts.";


--Rare/Location Announcement
L["Announce Location Tooltip"] = "Share this location in chat.";
L["Announce Forbidden Reason In Cooldown"] = "You have shared a location recently.";
L["Announce Forbidden Reason Duplicate Message"] = "This location has been shared by another player recently.";
L["Announce Forbidden Reason Soon Despawn"] = "You cannot share this location because it will soon despawn.";
L["Available In Format"] = "Available in: |cffffffff%s|r";
L["Seed Color Epic"] = ICON_TAG_RAID_TARGET_DIAMOND3 or "Purple";   --Using GlobalStrings as defaults
L["Seed Color Rare"] = ICON_TAG_RAID_TARGET_SQUARE3 or "Blue";
L["Seed Color Uncommon"] = ICON_TAG_RAID_TARGET_TRIANGLE3 or "Green";


--Tooltip Chest Keys
L["ModuleName TooltipChestKeys"] = "Tooltip: Chest Keys";
L["ModuleDescription TooltipChestKeys"] = "Show info on the key required to open the current chest or door.";


--Tooltip Reputation Tokens
L["ModuleName TooltipRepTokens"] = "Tooltip: Reputation Tokens";
L["ModuleDescription TooltipRepTokens"] = "Show the faction info if the item can be used to increase reputation.";


--Tooltip Mount Recolor
L["ModuleName TooltipSnapdragonTreats"] = "Tooltip: Snapdragon Treats";
L["ModuleDescription TooltipSnapdragonTreats"] = "Show additional info for Snapdragon Treats.";
L["Color Applied"] = "This is the currently applied color.";


--Tooltip Item Reagents
L["ModuleName TooltipItemReagents"] = "Tooltip: Reagents";
L["ModuleDescription TooltipItemReagents"] = "If an item can be used to combine into something new, display all \"reagents\" used in the process.\n\nPress and hold Shift to display the crafted item if supported.";
L["Can Create Multiple Item Format"] = "You have the resources to create |cffffffff%d|r items.";


--Tooltip DelvesItem
L["ModuleName TooltipDelvesItem"] = "Tooltip: Delves Items";
L["ModuleDescription TooltipDelvesItem"] = "Show how many Coffer Keys and Shards you have earned from weekly caches.";
L["You Have Received Weekly Item Format"] = "You have received %s this week.";


--Tooltip ItemQuest
L["ModuleName TooltipItemQuest"] = "Tooltip: Quest Starting Items";
L["ModuleDescription TooltipItemQuest"] = "If an item in your bag starts a quest, show the quest details.\n\nYou can Ctrl Left Click the item to view it in the quest log if you are already on the quest.";
L["Instruction Show In Quest Log"] = "<Ctrl Click to View in Quest Log>";


L["ModuleName TooltipTransmogEnsemble"] = "Tooltip: Transmog Ensembles";
L["ModuleDescription TooltipTransmogEnsemble"] = "- Show the number of collectable appearances from an Ensemble.\n\n- Fixed the issue where the tooltip says \"Already known\" but you can still use it to unlock new appearances.";
L["Collected Appearances"] = "Collected Appearances";
L["Collected Items"] = "Collected Items";
L["Other Player Classes"] = "Other Classes";


--Tooltip Housing
L["ModuleName TooltipHousing"] = "Housing";
L["ModuleDescription TooltipHousing"] = "Housing";
L["Instruction View In Dressing Room"] = "<Ctrl Click to View in Dressing Room>";  --VIEW_IN_DRESSUP_FRAME
L["Data Loading In Progress"] = "Plumber is loading data";


--Tooltip RichSoil
L["ModuleName TooltipRichSoil"] = "Quick Slot: Resilient Seeds";
L["ModuleDescription TooltipRichSoil"] = "For Herbalists: Show a list of Resilient Seeds when double-clicking on Rich Soil."..L["Quick Slot Generic Description"];
L["Instruction Show Resilient Seeds"] = "<Double click to show Resilient Seeds>";
L["No Resilient Seed"] = "No Resilient Seeds";


--Tooltip VendorLocation
L["ModuleName TooltipVendorLocation"] = "Tooltip: Vendor Locations";
L["ModuleDescription TooltipVendorLocation"] = "Show where to exchange certain tokens on the item tooltip and allow Ctrl-Clicking the item to set a map pin to the vendor.";
L["Instruction Set Waypoint"] = "<Ctrl click to set a map pin>";
L["NPC Name Location Format"] = "%s, %s";
L["Intruction Swtich Destinations"] = "Press Alt to switch the destination:";
L["Location Note Inside Cave"] = "Inside a cave";
L["Location Note Second Floor"] = "On the upper floor";


--Plunderstore
L["ModuleName Plunderstore"] = "Plunderstore";
L["ModuleDescription Plunderstore"] = "Modify the store opened via Group Finder:\n\n- Added a checkbox to hide collected items.\n\n- Display the number of uncollected items on the category buttons.\n\n- Added weapon and armor equip location to their tooltips.\n\n- Allow you to view equippable items in the Dressing Room.";
L["Store Full Purchase Price Format"] = "Earn |cffffffff%s|r Plunder to purchase everything in the store.";
L["Store Item Fully Collected"] = "You have collected everything in the store!";


--Merchant UI Price
L["ModuleName MerchantPrice"] = "Merchant Price";
L["ModuleDescription MerchantPrice"] = "Modify Merchant UI's behaviors:\n\n- Grey out only the insufficient currencies.\n\n- Show all required items in the coin box.";
L["Num Items In Bank Format"] = (BANK or "Bank") ..": |cffffffff%d|r";
L["Num Items In Bag Format"] = (HUD_EDIT_MODE_BAGS_LABEL or "Bags") ..": |cffffffff%d|r";
L["Number Thousands"] = "K";    --15K  15,000
L["Number Millions"] = "M";     --1.5M 1,500,000
L["Questionable Item Count Tooltip"] = "The item count may be incorrect due to addon limitations.";


--QueueStatus
L["ModuleName QueueStatus"] = "Queue Status";
L["ModuleDescription QueueStatus"] = "Add a progress bar to the Group Finder Eye that shows the percentage of teammates found. Tanks and Healers weigh more.\n\n(Optional) Show the delta between Average Wait Time and your Time In Queue.";
L["QueueStatus Show Time"] = "Show Time";
L["QueueStatus Show Time Tooltip"] = "Show the delta between Average Wait Time and your Time In Queue.";


--Landing Page (Expansion Summary Minimap)
L["ModuleName ExpansionLandingPage"] = WAR_WITHIN_LANDING_PAGE_TITLE or "Khaz Algar Summary";
L["ModuleDescription ExpansionLandingPage"] = "Display extra info on the landing page:\n\n- Paragon Progress\n\n- Severed Threads Pact Level\n\n- Undermine Cartel Standings";
L["Instruction Track Reputation"] = "<Shift click to track this reputation>";
L["Instruction Untrack Reputation"] = CONTENT_TRACKING_UNTRACK_TOOLTIP_PROMPT or "<Shift click to stop tracking>";
L["Error Show UI In Combat"] = "You cannot toggle this UI while in combat.";
L["Error Show UI In Combat 1"] = "You really cannot toggle this UI while in combat.";
L["Error Show UI In Combat 2"] = "PLEASE STOP";


--Landing Page Switch
L["ModuleName LandingPageSwitch"] = "Minimap Mission Report";
L["ModuleDescription LandingPageSwitch"] = "Access Garrison and Class Hall mission reports by right-clicking on the Renown Summary button on the minimap.";
L["Mission Complete Count Format"] = "%d Ready to complete";
L["Open Mission Report Tooltip"] = "Right click to open mission reports.";


--WorldMapPin_TWW (Show Pins On Continent Map)
L["ModuleName WorldMapPin_TWW"] = "Map Pin: "..(EXPANSION_NAME10 or "The War Within");
L["ModuleDescription WorldMapPin_TWW"] = "Show additional pins on Khaz Algar continent map:\n\n- %s\n\n- %s";  --Wwe'll replace %s with locales (See Map Pin Filter Name at the bottom)


--Delves
L["Great Vault Tier Format"] = GREAT_VAULT_WORLD_TIER or "Tier %s";
L["Great Vault World Activity Tooltip"] = "Tier 1 and World Activities";
L["Item Level Format"] = ITEM_LEVEL or "Item Level %d";
L["Item Level Abbr"] = ITEM_LEVEL_ABBR or "iLvl";
L["Delves Reputation Name"] = "Delver's Journey";
L["ModuleName Delves_SeasonProgress"] = "Delves: Delver's Journey";
L["ModuleDescription Delves_SeasonProgress"] = "Display a progress bar on the top of the screen whenever you earn Delver's Journey";
L["ModuleName Delves_Dashboard"] = "Delves: Weekly Reward";
L["ModuleDescription Delves_Dashboard"] = "Show your Great Vault and Gilded Stash progress on the Delves Dashboard.";
L["ModuleName Delves_Automation"] = "Delves: Auto Choose Power";
L["ModuleDescription Delves_Automation"] = "Automatically choose the power dropped by treasures and rares.";
L["Delve Crest Stash No Info"] = "This info is unavailable in your current location.";
L["Delve Crest Stash Requirement"] = "Appears in Tier 11 Bountiful Delves.";
L["Delve Crest Stash Old Data"] = "This info may be inaccurate in your current location. Please refer to the Delves Difficulty Picker.";
L["Overcharged Delve"] = "Overcharged Delve";
L["Delves History Requires AddOn"] = "Delves history is stored locally by the Plumber AddOn.";
L["Auto Select"] = "Auto Select";
L["Power Borrowed"] = "Power Borrowed";


--WoW Anniversary
L["ModuleName WoWAnniversary"] = "WoW Anniversary";
L["ModuleDescription WoWAnniversary"] = "Summon the corresponding mount easily during the Mount Maniac event.";
L["Voting Result Header"] = "Results";
L["Mount Not Collected"] = MOUNT_JOURNAL_NOT_COLLECTED or "You have not collected this mount.";


--BlizzFixFishingArtifact
L["ModuleName BlizzFixFishingArtifact"] = "Blitz Fix: Underlight Angler";
L["ModuleDescription BlizzFixFishingArtifact"] = "Allow you to view the fishing artifact\'s traits again.";


--QuestItemDestroyAlert
L["ModuleName QuestItemDestroyAlert"] = "Quest Item Delete Confirmation";
L["ModuleDescription QuestItemDestroyAlert"] = "Show the associate quest info when you attempt to destroy an item that starts a quest. \n\n|cffd4641cOnly works for items that start quests, not those you obtain after accepting a quest.|r";


--SpellcastingInfo
L["ModuleName SpellcastingInfo"] = "Target Spellcasting Info";
L["ModuleDescription SpellcastingInfo"] = "- Show the spell tooltip when hovering over the Cast Bar on the Target Frame.\n\n- Save the monster's abilities that can be later viewed by right-clicking on the Target Frame.";
L["Abilities"] = ABILITIES or "Abilities";
L["Spell Colon"] = "Spell: ";   --Display SpellID
L["Icon Colon"] = "Icon: ";     --Display IconFileID


--Chat Options
L["ModuleName ChatOptions"] = "Chat Channel Options";
L["ModuleDescription ChatOptions"] = "Add Leave buttons to the menu that appears when you right-click on the channel name in the chat window.";
L["Chat Leave"] = CHAT_LEAVE or "Leave";
L["Chat Leave All Characters"] = "Leave On All Characters";
L["Chat Leave All Characters Tooltip"] = "You will automatically leave this channel when you log in on a character.";
L["Chat Auto Leave Alert Format"] = "Do you wish to automatically leave |cffffc0c0[%s]|r on all your characters?";
L["Chat Auto Leave Cancel Format"] = "Auto Leave Disabled for %s. Please use /join command to rejoin the channel.";
L["Auto Leave Channel Format"] = "Auto Leave \"%s\"";
L["Click To Disable"] = "Click to disable";


--NameplateWidget
L["ModuleName NameplateWidget"] = "Nameplate: Keyflame";
L["ModuleDescription NameplateWidget"] = "Show the number of owned Radiant Remnant on the nameplate.";


--NameplateQuestIndicator
L["ModuleName NameplateQuest"] = "Nameplate: Quest Indicator";
L["ModuleDescription NameplateQuest"] = "Show quest indicator on nameplates.\n\n- (Optional) Show quest objective progress for your target.\n\n- (Optional) Show quest indicator if your party members haven't completed the objective.";
L["NameplateQuest ShowPartyQuest"] = "Show Party Member's Quest";
L["NameplateQuest ShowPartyQuest Tooltip"] = "Show a marker %s if one of your party members hasn't completed the quest objective.";
L["NameplateQuest ShowTargetProgress"] = "Show Progress on Target";
L["NameplateQuest ShowTargetProgress Tooltip"] = "Show the quest objective progress on your target's nameplate.";
L["NameplateQuest ShowProgressOnHover"] = "Show Progress on Hover";
L["NameplateQuest ShowProgressOnHover Tooltip"] = "Show the quest objective progress when you hover the cursor over a nameplate or a unit.";
L["NameplateQuest ShowProgressOnKeyPress"] = "Show Progress When Pressing";
L["NameplateQuest ShowProgressOnKeyPress Tooltip Title"] = "Show Progress When Pressing Key";
L["NameplateQuest ShowProgressOnKeyPress Tooltip Format"] = "Show the quest objective progress when pressing the |cffffffff%s|r Key.";
L["NameplateQuest Instruction Find Nameplate"] = "To adjust the icon position, go to a place with visible NPC nameplates.";
L["NameplateQuest Progress Format"] = "Progress Format";
L["Progress Show Icon"] = "Show Icon";
L["Progress Format Completed"] = "Completed/Required";
L["Progress Format Remaining"] = "Remaining";


--PartyInviterInfo
L["ModuleName PartyInviterInfo"] = "Group Inviter Info";
L["ModuleDescription PartyInviterInfo"] = "Show the inviter's level and class when you are invited to a group or a guild.";
L["Additional Info"] = "Additional Info";
L["Race"] = RACE or "Race";
L["Faction"] = FACTION or "Faction";
L["Click To Search Player"] = "Search This Player";
L["Searching Player In Progress"] = FRIENDS_FRIENDS_WAITING or "Searching...";
L["Player Not Found"] = ERR_FRIEND_NOT_FOUND or "Player not found.";


--PlayerTitleUI
L["ModuleName PlayerTitleUI"] = "Title Manager";
L["ModuleDescription PlayerTitleUI"] = "Add a search box and a filter to the default Character Pane.";
L["Right Click To Reset Filter"] = "Right click to reset.";
L["Earned"] = ACHIEVEMENTFRAME_FILTER_COMPLETED or "Earned";
L["Unearned"] = "Unearned";
L["Unearned Filter Tooltip"] = "You may see duplicated titles that are unavailable to your faction.";


--BlizzardSuperTrack
L["ModuleName BlizzardSuperTrack"] = "Waypoint: Event Timer";
L["ModuleDescription BlizzardSuperTrack"] = "Add a timer to your active waypoint if its map pin tooltip has one.";


--ProfessionsBook
L["ModuleName ProfessionsBook"] = PROFESSIONS_SPECIALIZATION_UNSPENT_POINTS or "Unspent Knowledge";
L["ModuleDescription ProfessionsBook"] = "Display the number of your unspent Profession Specialization Knowledge on the Professions Book UI";
L["Unspent Knowledge Tooltip Format"] = "You have |cffffffff%s|r unspent Profession Specialization Knowledge."  --see PROFESSIONS_UNSPENT_SPEC_POINTS_REMINDER


--TooltipProfessionKnowledge
L["ModuleName TooltipProfessionKnowledge"] = "Tooltip: Unspent Knowledge";
L["ModuleDescription TooltipProfessionKnowledge"] = "Show the number of your unspent Profession Specialization Knowledge.";
L["Available Knowledge Format"] = "Available Knowledge: |cffffffff%s|r";


--MinimapMouseover (click to /tar creature on the minimap)
L["ModuleName MinimapMouseover"] = "Minimap Target";
L["ModuleDescription MinimapMouseover"] = "Alt Click a creature on the Minimap to set it as your target.".."\n\n|cffd4641c- " ..L["Restriction Combat"].."|r";


--BossBanner
L["ModuleName BossBanner"] = "Boss Loot Banner";
L["ModuleDescription BossBanner"] = "Modify the banner that appears on the top of the screen when a player in your group receives a loot.\n\n- Hide when solo.\n\n- Show valuable items only.";
L["BossBanner Hide When Solo"] = "Hide When Solo";
L["BossBanner Hide When Solo Tooltip"] = "Hide the banner if there is only one person (you) in your group.";
L["BossBanner Valuable Item Only"] = "Valuable Items Only";
L["BossBanner Valuable Item Only Tooltip"] = "Only display mounts, class tokens, and items that are marked as Very Rare or Extremely Rare on the banner.";


--AppearanceTab
L["ModuleName AppearanceTab"] = "Appearances Tab";
L["ModuleDescription AppearanceTab"] = "Modify the Appearances Tab in the Warband Collections:\n\n- Reduce GPU load by improving model loading sequence and changing the number of items shown per page. It can reduce the chance of graphics crash when opening this UI.\n\n- Remember the page you visit after changing slots.";


--SoftTargetName
L["ModuleName SoftTargetName"] = "Nameplate: Soft Target";
L["ModuleDescription SoftTargetName"] = "Display the soft target object's name.";
L["SoftTargetName Req Title"] = "|cffd4641cYou need to manually change these settings to make it work:|r";
L["SoftTargetName Req 1"] = "|cffffd100Enable Interact Key|r in Game Options> Gameplay> Controls.";
L["SoftTargetName Req 2"] = "Set CVar |cffffd100SoftTargetIconGameObject|r to |cffffffff1|r";
L["SoftTargetName CastBar"] = "Show Cast Bar";
L["SoftTargetName CastBar Tooltip"] = "Show a radial cast bar on the nameplate.\n\n|cffff4800The addon will not be able to tell which object is your spell's target.|r"
L["SoftTargetName QuestObjective"] = QUEST_LOG_SHOW_OBJECTIVES or "Show Quest Objectives";
L["SoftTargetName QuestObjective Tooltip"] = "Show quest objectives (if any) below the name.";
L["SoftTargetName QuestObjective Alert"] = "This feature requires enabling |cffffffffShow Target Tooltip|r in Game Options> Accessibility> General.";   --See globals: TARGET_TOOLTIP_OPTION
L["SoftTargetName ShowNPC"] = "Include NPC";
L["SoftTargetName ShowNPC Tooltip"] = "If disabled, the name will only appear on interactable Game Objects";
L["SoftTargetName HideIcon"] = "Hide Interact Icon";
L["SoftTargetName HideIcon Tooltip"] = "Hide the interact icon and the radial cast bar when you are in a house.";
L["SoftTargetName HideName"] = "Hide Object Name";
L["SoftTargetName HideName Tooltip"] = "Hide the soft target object name when you are in a house."


--LegionRemix
L["ModuleName LegionRemix"] = "Legion Remix";
L["ModuleDescription LegionRemix"] = "- Automatically learn traits.\n\n- Add a widget to the Paper Doll that provides various types of info. You can click this widget to open a new Artifact UI.";
L["ModuleName LegionRemix_HideWorldTier"] = "Hide World Tier Icon";
L["ModuleDescription LegionRemix_HideWorldTier"] = "Hide the Heroic World Tier icon below the minimap.";
L["ModuleName LegionRemix_LFGSpam"] = "Raid Finder Spam";
L["ModuleDescription LegionRemix_LFGSpam"] = "Suppress the following spam message:\n\n"..ERR_LFG_PROPOSAL_FAILED;
L["Artifact Weapon"] = "Artifact Weapon";
L["Artifact Ability"] = "Artifact Ability";
L["Artifact Traits"] = "Artifact Traits";
L["Earn X To Upgrade Y Format"] = "Earn another |cffffffff%s|r %s to upgrade %s"; --Example: Earn another 100 Infinite Power to upgrade Artifact Weapon
L["Until Next Upgrade Format"] = "%s until next upgrade";
L["New Trait Available"] = "New trait available.";
L["Rank Format"] = "Rank %s";
L["Rank Increased"] = "Rank Increased";
L["Infinite Knowledge Tooltip"] = "You can obtain Infinite Knowledge by earning certain Legion Remix achievements.";
L["Stat Bonuses"] = "Stat Bonuses";
L["Bonus Traits"] = "Bonus Traits:";
L["Instruction Open Artifact UI"] = "Left click to toggle Artifact UI\nRight click to show settings";
L["LegionRemix Widget Title"] = "Plumber Widget";
L["Trait Icon Mode"] = "Trait Icon Mode:";
L["Trait Icon Mode Hidden"] = "Don't show";
L["Trait Icon Mode Mini"] = "Show mini icons";
L["Trait Icon Mode Replace"] = "Replace item icons";
L["Error Drag Spell In Combat"] = "You cannot drag a spell while in combat.";
L["Error Change Trait In Combat"] = "You cannot change traits in combat.";
L["Amount Required To Unlock Format"] = "%s to unlock";   --Earn another x amount to unlock (something)
L["Soon To Unlock"] = "Soon to unlock";
L["You Can Unlock Title"] = "You can unlock";
L["Artifact Ability Auto Unlock Tooltip"] = "This trait will be automatically unlocked once you have enough Infinite Power.";
L["Require More Bag Slot Alert"] = "You need to free up bag space before performing this action";
L["Spell Not Known"] = SPELL_FAILED_NOT_KNOWN or "Spell not learned";
L["Fully Upgraded"] = AZERITE_EMPOWERED_ITEM_FULLY_UPGRADED or "Fully Upgraded";
L["Unlock Level Requirement Format"] = "Reach level %d to unlock";
L["Auto Learn Traits"] = "Auto Learn Traits";
L["Auto Learn Traits Tooltip"] = "Automatically upgrade artifact traits when you have enough Infinite Power";
L["Infinite Power Yield Format"] = "Grant |cffffffff%s|r Power at your current Knowledge level.";
L["Infinite Knowledge Bonus Format"] = "Current Bonus: |cffffffff%s|r";
L["Infinite Knowledge Bonus Next Format"] = "Next Rank: %s";


--ItemUpgradeUI
L["ModuleName ItemUpgradeUI"] = "Item Upgrades: Show Character Pane";
L["ModuleDescription ItemUpgradeUI"] = "Automatically open Character Pane when you interact with an Item Upgrades NPC.";


--HolidayDungeon
L["ModuleName HolidayDungeon"] = "Auto Select Holiday Dungeon";
L["ModuleDescription HolidayDungeon"] = "Automatically select holiday and timewalking dungeons when you open Dungeon Finder for the first time.";


--PlayerPing
L["ModuleName PlayerPing"] = "Map Pin: Player Ping";
L["ModuleDescription PlayerPing"] = "Highlight the player's location with a ping effect when you:\n\n- Open World Map.\n\n- Press the ALT key.\n\n- Click the Maximize button.\n\n|cffd4641cBy default, WoW only shows the player ping when you change maps.|r";


--StaticPopup_Confirm
L["ModuleName StaticPopup_Confirm"] = "Non-refundable Purchase Alert";
L["ModuleDescription StaticPopup_Confirm"] = "Adjust the confirmation dialog that appears when buying a non-refundable item, adding a brief lockdown to the \'Yes\' button and highlighting the keywords in red.\n\nThis module also reduces the class set conversion delay by half.";


--Loot UI
L["ModuleName LootUI"] = HUD_EDIT_MODE_LOOT_FRAME_LABEL or "Loot Window";
L["ModuleDescription LootUI"] = "Replace the default Loot Window and provide optional features like:\n\n- Fast Loot.\n\n- Show number of owned items.\n\n- Merge junks as one notification.\n\n- Show a Take All button when looting manually.";
L["Take All"] = "Take All";     --Take all items from a loot window
L["You Received"] = YOU_RECEIVED_LABEL or "You received";
L["Reach Currency Cap"] = "Reached currency caps";
L["Sample Item 4"] = "Awesome Epic Item";
L["Sample Item 3"] = "Awesome Rare Item";
L["Sample Item 2"] = "Awesome Uncommon Item";
L["Sample Item 1"] = "Common Item";
L["Manual Loot Instruction Format"] = "To temporarily cancel auto loot on a specific pickup, press and hold |cffffffff%s|r key until the loot window appears.";
L["LootUI Option Hide Window"] = "Hide Plumber Loot Window";
L["LootUI Option Hide Window Tooltip"] = "Hide Plumber Loot Notification Window, but still enable any features such as Force Auto Loot in the background.";
L["LootUI Option Hide Window Tooltip 2"] = "This option does not affect Blizzard Loot Window.";
L["LootUI Option Force Auto Loot"] = "Force Auto Loot";
L["LootUI Option Force Auto Loot Tooltip"] = "Always enable Auto Loot to counter the occasional auto loot failure.";
L["LootUI Option Owned Count"] = "Show Number Of Owned Items";
L["LootUI Option New Transmog"] = "Mark Uncollected Appearance";
L["LootUI Option New Transmog Tooltip"] = "Add a marker %s if you have not collected the item's appearance.";
L["LootUI Option Use Hotkey"] = "Press Key To Take All Items";
L["LootUI Option Use Hotkey Tooltip"] = "While in Manual Loot Mode, press the following hotkey to take all items.";
L["LootUI Option Fade Delay"] = "Fade Out Delay Per Item";
L["LootUI Option Items Per Page"] = "Items Per Page";
L["LootUI Option Items Per Page Tooltip"] = "Adjust the amount of items that can be displayed on one page when receiving loots.\n\nThis option doesn't affect Manual Loot Mode or Edit Mode.";
L["LootUI Option Replace Default"] = "Replace Default Loot Alert";
L["LootUI Option Replace Default Tooltip"] = "Replace the default loot alerts that usually appear above the action bars.";
L["LootUI Option Loot Under Mouse"] = LOOT_UNDER_MOUSE_TEXT or "Open Loot Window at Mouse";
L["LootUI Option Loot Under Mouse Tooltip"] = "While in |cffffffffManual Loot|r Mode, the window will appear under the current mouse location";
L["LootUI Option Use Default UI"] = "Use Default Loot Window";
L["LootUI Option Use Default UI Tooltip"] = "Use WoW\'s default loot window.\n\n|cffff4800Enabling this option nullifies all settings above.|r";
L["LootUI Option Background Opacity"] = "Opacity";
L["LootUI Option Background Opacity Tooltip"] = "Set the background's opacity in Loot Notification Mode.\n\nThis option doesn't affect Manual Loot Mode.";
L["LootUI Option Custom Quality Color"] = "Use Custom Quality Color";
L["LootUI Option Custom Quality Color Tooltip"] = "Use the colors you set in Game Options> Accessibility> Colors."
L["LootUI Option Grow Direction"] = "Grow Upwards";
L["LootUI Option Grow Direction Tooltip 1"] = "When enabled: the bottom left of the window remains still, and new notifications will appear on top of the old ones.";
L["LootUI Option Grow Direction Tooltip 2"] = "When disabled: the top left of the window remains still, and new notifications will appear on bottom of the old ones.";
L["Junk Items"] = "Junk Items";
L["LootUI Option Combine Items"] = "Combine Similar Items";
L["LootUI Option Combine Items Tooltip"] = "Display similar items on a single row. Supported Categories:\n\n- Junk Items\n- Epoch Mementos (Legion Remix)";
L["LootUI Option Low Frame Strata"] = "Send to Back";
L["LootUI Option Low Frame Strata Tooltip"] = "While in Loot Notification Mode, place the loot window behind other UI.\n\nThis option doesn't affect Manual Loot Mode.";
L["LootUI Option Show Reputation"] = "Show Reputation Changes";
L["LootUI Option Show Reputation Tooltip"] = "Display any reputation increases in the loot window.\n\nReputations earned during combat or in PvP instances will be displayed afterwards.";
L["LootUI Option Show All Money"] = "Show Any Money Changes";
L["LootUI Option Show All Money Tooltip"] = "Show money earned from all sources, not just loot.";
L["LootUI Option Show All Currency"] = "Show Any Currency Changes";
L["LootUI Option Show All Currency Tooltip"] = "Show currencies earned from all sources, not just loot.\n\n|cffff4800You may sometimes see currencies that are not displayed in the chat window.|r";
L["LootUI Option Hide Title"] = "Hide \"You Received\" Text";
L["LootUI Option Hide Title Tooltip"] = "Hide the \"You received\" text on the top of the loot window.";
L["LootUI Option Loot Speed"] = "Loot Speed";
L["LootUI Option Loot Speed Moderate"] = "Moderate";
L["LootUI Option Loot Speed Moderate Tooltip"] = "Fast loot at moderate speed.";
L["LootUI Option Loot Speed Maximum"] = "Maximum";
L["LootUI Option Loot Speed Maximum Tooltip"] = "Fast loot at maximum speed.\n\n|cffff4800Other addons that rely on tracking looted items might break at this speed.|r";


--Fast Loot
L["ModuleName FastLoot"] = "Fast Loot";
L["ModuleDescription FastLoot"] = "Loot items fast.";
L["FastLoot Always On Reason"] = "Fast Loot is always enabled with Plumber Loot Window.";
L["FastLoot User Notes"] = "*Plumber Fast Loot only does one thing... fast loot. If you prefer finer control, try addons like \"Speedy AutoLoot\" or \"XLoot\".";
L["Loot Feature Disabled For Master Loot Format"] = "Plumber %s is temporarily disabled because you are the loot master.";


--Quick Slot For Third-party Dev
L["Quickslot Module Info"] = "Module Info";
L["QuickSlot Error 1"] = "Quick Slot: You have already added this controller.";
L["QuickSlot Error 2"] = "Quick Slot: The controller is missing \"%s\"";
L["QuickSlot Error 3"] = "Quick Slot: A controller with the same key \"%s\" already exists.";


--Plumber Macro
L["PlumberMacro Drive"] = "Plumber D.R.I.V.E. Macro";
L["PlumberMacro Drawer"] = "Plumber Drawer Macro";
L["PlumberMacro Housing"] = "Plumber Housing Macro";
L["PlumberMacro Torch"] = "Plumber Torch Macro";
L["PlumberMacro Outfit"] = "Plumber Outfit Macro";
L["PlumberMacro DrawerFlag Combat"] = "The drawer will be updated after leaving combat.";
L["PlumberMacro DrawerFlag Stuck"] = "Something went wrong when updating the drawer.";
L["PlumberMacro Error Combat"] = "Unavailable in combat";
L["PlumberMacro Error NoAction"] = "No usable actions";
L["PlumberMacro Error EditMacroInCombat"] = "Cannot edit macros while in combat";
L["Random Favorite Mount"] = "Random Favorite Mount"; --A shorter version of MOUNT_JOURNAL_SUMMON_RANDOM_FAVORITE_MOUNT
L["Dismiss Battle Pet"] = "Dismiss Battle Pet";
L["Drag And Drop Item Here"] = "Drag and drop an item here.";
L["Drag To Reorder"] = "Left click and drag to reorder";
L["Click To Set Macro Icon"] = "Ctrl click to set as macro icon";
L["Unsupported Action Type Format"] = "Unsupported action type: %s";
L["Drawer Add Action Format"] = "Add |cffffffff%s|r";
L["Drawer Add Profession1"] = "First Profession";
L["Drawer Add Profession2"] = "Second Profession";
L["Drawer Option Global Tooltip"] = "This setting is shared across all drawer macros.";
L["Drawer Option CloseAfterClick"] = "Close After Clicks";
L["Drawer Option CloseAfterClick Tooltip"] = "Close the drawer after clicking any button in it, regardless of successful or not.";
L["Drawer Option SingleRow"] = "Single Row";
L["Drawer Option SingleRow Tooltip"] = "If checked, align all buttons on the same row instead of 4 items per row.";
L["Drawer Option Hide Unusable"] = "Hide Unusable Actions";
L["Drawer Option Hide Unusable Tooltip"] = "Hide unowned items and unlearned spells.";
L["Drawer Option Hide Unusable Tooltip 2"] = "Consumable items like potions will always be shown."
L["Drawer Option Update Frequently"] = "Update Frequently";
L["Drawer Option Update Frequently Tooltip"] = "Attempt to update the button states whenever there is a change in your bags or spellbooks. Enabling this option may slightly increase resource usage.";
L["Drawer Error Attempt Adding Plumber Macro"] = "Cannot add a Plumber macro into the drawer.";
L["ModuleName DrawerMacro"] = "Drawer Macro";
L["ModuleDescription DrawerMacro"] = "Create a custom flyout menu to manage your items, spells, pets, mounts, toys.\n\nTo make a Drawer Macro, create a new macro first, then enter |cffd7c0a3#plumber:drawer|r in the command editbox.";
L["No Slot For New Character Macro Alert"] = "You need to have a spare Character Specific Macro slot to complete this action.";
L["Unknown Pet"] = "Unknown Pet";
L["Unknown Macro"] = "Unknown Macro";
L["Apply To Main Hand"] = "Apply to Main Hand"; -- Apply an item (such as temp enchant) to main hand.
L["Apply To Off Hand"] = "Apply to Off Hand";


--New Expansion Landing Page
L["ModuleName NewExpansionLandingPage"] = "Expansion Summary";
L["ModuleDescription NewExpansionLandingPage"] = "A UI that displays factions, weekly activities, and raid lockouts. You can open it by:\n\n- Enable the minimap button.\n\n- Set a hotkey in Game Settings> Keybindings> Plumber Addon.\n\n- Use the Addon Compartment under the Calendar button.";
L["Abbr NewExpansionLandingPage"] = "Expansion Summary";    --An abbreviated version of the same phrase. Affects German.
L["Reward Available"] = "Reward Available";  --As brief as possible
L["Paragon Reward Available"] = "Paragon Reward Available";
L["Until Next Level Format"] = "%d until next level";   --Earn x reputation to reach the next level
L["Until Paragon Reward Format"] = "%d until Paragon reward";
L["Instruction Click To View Renown"] = REPUTATION_BUTTON_TOOLTIP_VIEW_RENOWN_INSTRUCTION or "<Click to view Renown>";
L["Instruction Click To View Companion"] = "<Click to view Delve companion>";
L["Not On Quest"] = "You are not on this quest";
L["Factions"] = "Factions";
L["Activities"] = MAP_LEGEND_CATEGORY_ACTIVITIES or "Activities";
L["Raids"] = RAIDS or "Raids";
L["Player Power"] = "Powers";
L["Instruction Track Achievement"] = "<Shift click to track this achievement>";
L["Instruction Untrack Achievement"] = CONTENT_TRACKING_UNTRACK_TOOLTIP_PROMPT or "<Shift click to stop tracking>";
L["No Data"] = "No data";
L["No Raid Boss Selected"] = "No boss selected";
L["Your Class"] = "(Your Class)";
L["Great Vault"] = DELVES_GREAT_VAULT_LABEL or "Great Vault";
L["Item Upgrade"] = ITEM_UPGRADE or "Item Upgrade";
L["Resources"] = WORLD_QUEST_REWARD_FILTERS_RESOURCES or "Resources";
L["Plumber Experimental Feature Tooltip"] = "An experimental feature in Plumber addon.";
L["Bountiful Delves Rep Label"] = "Bonus Renowns";
L["Bountiful Delves Rep Tooltip"] = "Opening a Bountiful Coffer at the end of a Bountiful Delve increases your reputation with a random Renown, limited to once per Renown.";
L["Warband Weekly Reward Tooltip"] = "You Warband can only receive this reward once per week.";
L["Completed"] = CRITERIA_COMPLETED or "Completed";
L["Filter Hide Completed Format"] = "Hide Completed (%d)";
L["Weekly Reset Format"] = "Weekly Reset: %s";
L["Daily Reset Format"] = "Daily Reset: %s";
L["Ready To Turn In Tooltip"] = "Ready to turn in.";
L["Trackers"] = "Trackers";
L["New Tracker Title"] = "New Tracker";     --Create a new Tracker
L["Edit Tracker Title"] = "Edit Tracker";
L["Type"] = "Type";
L["Select Instruction"] = LFG_LIST_SELECT or "Select";
L["Name"] = "Name";
L["Difficulty"] = LFG_LIST_DIFFICULTY or "Difficulty";
L["All Difficulties"] = "All Difficulties";
L["TrackerType Boss"] = "Boss";
L["TrackerType Instance"] = "Instance";
L["TrackerType Quest"] = "Quest";
L["TrackerType Rare"] = "Rare Creature";
L["TrackerTypePlural Boss"] = "Bosses";
L["TrackerTypePlural Instance"] = "Instances";
L["TrackerTypePlural Quest"] = "Quests";
L["TrackerTypePlural Rare"] = "Rare Creatures";
L["Accountwide"] = "Account-wide";
L["Flag Quest"] = "Flag Quest";
L["Boss Name"] = "Boss name";
L["Instance Or Boss Name"] = "Instance or boss name";
L["Name EditBox Disabled Reason Format"] = "This box will be filled automatically when you enter a valid %s.";
L["Search No Matches"] = CLUB_FINDER_APPLICANT_LIST_NO_MATCHING_SPECS or "No Matches";
L["Create New Tracker"] = "New Tracker";
L["FailureReason Already Exist"] = "This entry already exists.";
L["Quest ID"] = "Quest ID";
L["Creature ID"] = "Creature ID";
L["Edit"] = EDIT or "Edit";
L["Delete"] = DELETE or "Delete";
L["Visit Quest Hub To Log Quests"] = "Visit the quest hub and interact with the quest givers to log today's quests.";
L["Quest Hub Instruction Celestials"] = "Visit the August Celestials Quartermaster in Vale of Eternal Blossoms to find out which temple needs your assistance.";
L["Unavailable Klaxxi Paragons"] = "Unavailable Klaxxi Paragons:";
L["Weekly Coffer Key Tooltip"] = "The first four weekly caches you earn each week contain a Restored Coffer Key.";
L["Weekly Coffer Key Shards Tooltip"] = "The first four weekly caches you earn each week contain Coffer Key Shards.";
L["Weekly Cap"] = "Weekly Cap";
L["Weekly Cap Reached"] = "Weekly cap reached.";
L["Instruction Right Click To Use"] = "<Right Click to Use>";
L["Instruction Right Click To Use Format"] = "<Right Click to Use %s>";
L["Join Queue"] = WOW_LABS_JOIN_QUEUE or "Join Queue";
L["In Queue"] = BATTLEFIELD_QUEUE_STATUS or "In Queue";
L["Click To Switch"] = "Click to switch to |cffffffff%s|r";
L["Click To Queue"] = "Click to queue for |cffffffff%s|r";
L["Click to Open Format"] = "Click to open %s";
L["List Is Empty"] = "The list is empty.";
L["Prey No Data"] = "Prey Progress Unavailable";
L["Abundance No Data"] = "No Active Abundance Event";
L["Defeated Prey"] = "Defeated Prey Targets";
L["Item Expire Alert Weekly"] = "This item will disappear after the weekly reset.";
L["Delves Completion Reward Cap"] = "Completion Rewards";
L["Delves Completion Reward Cap Tooltip"] = "Once you reach this account-wide cap, completing a Bountiful Delve will no longer grant Delver's Journey or Companion EXP.\n\nRewards from Bountiful Coffers and Nemesis Caches will not be affected by this cap.\n\nThe cap will be raised by 28 per week.";
L["Near Completion Tooltip"] = "This entry is visible to you because you are about to reach the weekly cap.";
L["Inactive Currencies Tooltip"] = "These currencies are hidden because you have set them as Unused:";
L["New Quest"] = "New Quest";
L["Trait Points Available"] = "Points Available";
L["Unspent Points"] = "Unspent Points";
L["Manage Activities"] = "Manage Activities";
L["Manage Activities Abbr"] = "Manage";
L["Manage Activities Tooltip"] = "Choose entries to ignore.\n\nThe settings are shared across your characters.";
L["Total Ignored Tooltip Format"] = "%d |4entry is:entries are; ignored.";
L["Save And Exit"] = "Save and Exit";
L["Activity Shown Condition Generic"] = "This entry only becomes visible if certain conditions are met.";
L["Activity Shown Condition ShownIfActive"] = "This entry only becomes visible if the quest is active.";
L["Activity Shown Condition ShownIfOnQuest"] = "This entry only becomes visible if you are on the quest.";
L["Click To Ignore Activity"] = "Click to ignore";
L["Click To Enable Activity"] = "Click to enable";
L["Click To Mark As Deleted"] = "Mark as Deleted";
L["Click To Cancel Deletion"] = "Cancel Deletion";
L["Currency Button Layout 1"] = "Name and Icon";
L["Currency Button Layout 2"] = "Icon Only";
L["Edit Resource List"] = "Edit";
L["Resource Shown Condition Generic"] = "This entry only becomes visible if certain conditions are met.";
L["Resource Shown Condition ShownIfOwned"] = "This entry only becomes visible if you have any.";


--ExpansionSummaryMinimapButton
L["LandingButton Settings Title"] = "Expansion Summary: Minimap Button";
L["LandingButton Tooltip Format"] = "Left click to toggle %s.\nRight click for more options.";
L["LandingButton Customize"] = "Customize";
L["LandingButton Reposition Tooltip"] = "Press |cffffffffShift|r to Unlock";
L["LandingButtonOption ShowButton"] = "Enable Minimap Button";
L["LandingButtonOption Unaffected"] = "Unaffected By Minimap AddOns";
L["LandingButtonOption Unaffected Tooltip"] = "Make this button unaffected by other minimap addons, preventing it from being re-skinned or repositioned.\n\nOnce enabled, this button will no longer move with Minimap or respect Minimap\'s scale, and will instead use the global UI scale.\n\n|cffff4800You may need to reload the UI after changing this option.|r";
L["LandingButtonOption UseLibDBIcon"] = "Use LibDBIcon";
L["LandingButtonOption UseLibDBIcon Tooltip"] = "Let LibDBIcon handles this button\'s appearance and position.";
L["LandingButtonOption UseLibDBIcon NoBorder"] = "Remove Button Border";
L["LandingButtonOption UseLibDBIcon NoBorder Tooltip"] = "Remove the button's golden border.\n\nThis option may have no effect when using certain minimap button manager addons.";
L["LandingButtonOption PrimaryUI"] = "Left Click to Open";   --Control which UI to open on left-click
L["LandingButtonOption PrimaryUI Tooltip"] = "Choose which UI to open when left-clicking the minimap button.";
L["LandingButtonOption SmartExpansion"] = "Auto Choose Expansion";
L["LandingButtonOption SmartExpansion Tooltip 1"] = "When enabled: left-clicking the minimap button opens the game UI suitable for your current location, such as opening Covenant Sanctum Report when you are in Shadowlands.";
L["LandingButtonOption SmartExpansion Tooltip 2"] = "When disabled: left-clicking the minimap button always opens %s.";
L["LandingButtonOption ReduceSize"] = "Reduce Button Size";
L["LandingButtonOption DarkColor"] = "Use Dark Theme";
L["LandingButtonOption HideWhenIdle"] = "Hide When Idle";
L["LandingButtonOption HideWhenIdle Tooltip"] = "The minimap button will stay invisible until you move the cursor to its vicinity or receive a notification.\n\nThis option takes effect after closing the settings.";


--RaidCheck
L["ModuleName InstanceDifficulty"] = "Instance Difficulty Selector";
L["ModuleDescription InstanceDifficulty"] = "- Show a Difficulty Selector when you are at the entrance of a raid or dungeon.\n\n- Show the current difficulty and lockout info at the top of the screen when you enter an instance.";
L["Cannot Change Difficulty"] = "Instance difficulty cannot be changed at this time.";
L["Cannot Reset Instance"] = "You cannot reset instances at this time.";
L["Difficulty Not Accurate"] = "Difficulty is inaccurate because you are not the party leader";
L["Instruction Click To Open Adventure Guide"] = "Left-Click: |cffffffffOpen Adventure Guide|r";
L["Instruction Alt Click To Reset Instance"] = "Alt Right-Click: |cffffffffReset all instances|r";
L["Instruction Link Progress In Chat"] = "<Shift click to post progress in chat>";
L["Instance Name"] = "Instance Name";   --Dungeon/Raid Name
L["EditMode Instruction InstanceDifficulty"] = "The frame width is affected by the number of available options.";
L["Difficulty Locked To Format"] = "The instance is locked to |cffffffff%s|r due to boss kill.";
L["Difficulty Locked To Current Alert"] = "The instance is locked to this difficulty due to boss kill.";
L["Shared Difficulty Alert"] = "Defeating a boss will lock the instance to this difficulty.";
L["Can Only Change Difficulty Via Native UI"] = "This difficulty can only be selected when interacting with the entrance portal.";


--TransmogChatCommand
L["ModuleName TransmogChatCommand"] = "Transmog Chat Command";
L["ModuleDescription TransmogChatCommand"] = "- When using a transmog chat command, undress your character first so the old items won't be carried over into the new outfit.\n\n- When at the Transmogrifier, using a chat command automatically loads all available items to the Transmog UI.";
L["Copy To Clipboard"] = "Copy To Clipboard";
L["Copy Current Outfit Tooltip"] = "Copy the current outfit to share online.";
L["Missing Appearances Format"] = "%d |4appearance:appearances; missing";
L["Press Key To Copy Format"] = "Press |cffffd100%s|r to Copy";


--TransmogOutfitSelect
L["ModuleName TransmogOutfitSelect"] = "Outfit Collection: Quick Access";
L["ModuleDescription1 TransmogOutfitSelect"] = "Allows you to open the outfit collection and enable saved appearance anywhere.";
L["ModuleDescription2 TransmogOutfitSelect"] = "To do this: open the Transmog UI, then drag the |cffd7c0a3Quick Access|r button above the outfit list to your action bars.";
L["Outfit Collection"] = "Outfit Collection";
L["Quick Access Outfit Button"] = "Quick Access";
L["Quick Access Outfit Button Tooltip"] = "Click and drag this button to your action bars so you can change outfits anywhere.";


--TransmogRaestorePending
L["ModuleName TransmogRaestorePending"] = "Transmog UI: Restore Pending Changes";
L["ModuleDescription TransmogRaestorePending"] = "Pending Transmog changes are automatically restored when reopening the window.\n\nPending changes can be moved over to another outfit.";
L["Outfit Popup Warning"] = "The current outfit has pending changes.\n\nDo you wish to move these changes over to the new outfit or discard them?";
L["Outfit Popup Move Changes"] = "Move";
L["Outfit Popup Move Changes Tooltip"] = "Move the pending changes over to the newly selected outfit.";
L["Outfit Popup Always Move Changes Over"] = "Always Move Changes Over";
L["Outfit Popup Always Move Changes Over Tooltip"] = "Always move the pending changes to the newly selected outfit.\n\nYou will stop seeing this popup window.";
L["Outfit Popup Discard Changes"] = "Discard";
L["Outfit Popup Discard Changes Tooltip"] = "Discard the pending changes.";


--QuestWatchCycle
L["ModuleName QuestWatchCycle"] = "Keybindings: Focus On Quest";
L["ModuleDescription QuestWatchCycle"] = "Allows you to press hotkeys to focus on the next/previous quest in the objective tracker.\n\n|cffd4641cSet your hotkeys in Keybindings> Plumber Addon.|r";


--CraftSearchExtended
L["ModuleName CraftSearchExtended"] = "Extend Search Results";
L["ModuleDescription CraftSearchExtended"] = "Shows more results when searching certain words.\n\n- Alchemy and Inscription: Find housing pigment recipes by searching dye colors.";


--DecorModelScaleRef
L["ModuleName DecorModelScaleRef"] = "Decor Preview: Banana For Scale"; --See HOUSING_DASHBOARD_CATALOG_TOOLTIP
L["ModuleDescription DecorModelScaleRef"] = "- Add a size reference (a banana) to the decor preview window, allowing you to gauge the size of the objects.\n\n- Also allow you to change the camera pitch by holding down the Left Button and moving vertically.";
L["Toggle Banana"] = "Toggle Banana";


--Player Housing
L["ModuleName Housing_Macro"] = "Housing Macros";
L["ModuleDescription Housing_Macro"] = "You can create a Teleport Home macro: create a new macro first, then enter |cffd7c0a3#plumber:home|r in the command editbox.";
L["Teleport Home"] = "Teleport Home";
L["Instruction Drag To Action Bar"] = "<Click and Drag this to your Action Bars>";
L["Leave Home"] = HOUSING_DASHBOARD_RETURN or "Return to Previous Location";
L["Toggle Torch"] = "Toggle Torch";
L["ModuleName Housing_DecorHover"] = "Editor: 1 Decorate Mode";
L["ModuleDescription Housing_DecorHover"] = "In Decorate Mode:\n\n- Hover the cursor over a decor to display its placement cost, name, and its item count in storage.\n\n- Allows you to \"duplicate\" a decor by pressing Alt.\n\nThe new object will not inherit the current angles and scales.";
L["Duplicate"] = "Duplicate";
L["Duplicate Decor Key"] = "\"Duplicate\" Key";
L["Enable Duplicate"] = "Enable \"Duplicate\"";
L["Enable Duplicate tooltip"] = "While in Decorate Mode, you can hover the cursor over a decor and then press a key to place another instance of this object.";
L["ModuleName Housing_CustomizeMode"] = "Editor: 3 Customize Mode";
L["ModuleDescription Housing_CustomizeMode"] = "In Customize Mode:\n\n- Allows you to copy dyes from one decor to another.\n\n- Change the dye slot name from index to the color's name.\n\n- Shift Click a dye swatch to track the recipe.";
L["Copy Dyes"] = "Copy";
L["Dyes Copied"] = "Dyes Copied";
L["Apply Dyes"] = "Apply";
L["Preview Dyes"] = "Preview";
L["ModuleName TooltipDyeDeez"] = "Tooltip: Dye Pigment";
L["ModuleDescription TooltipDyeDeez"] = "Display the dye color names on housing pigment's tooltip.";
L["Instruction Show More Info"] = "<Press Alt to Show More Info>";
L["Instruction Show Less Info"] = "<Press Alt to Show Less Info>";
L["ModuleName Housing_ItemAcquiredAlert"] = "Decor Collected Alert";
L["ModuleDescription Housing_ItemAcquiredAlert"] = "Allows you to left click the Decor Collected Alert to preview its model.";


--Housing Clock
L["ModuleName Housing_Clock"] = "Editor: Clock";
L["ModuleDescription Housing_Clock"] = "While using the house editor, show a clock on the top of the screen.\n\nIt also tracks the time you spent in house editor.";
L["Time Spent In Editor"] = "Time Spent In Editor";
L["This Session Colon"] = "This Session: ";
L["Time Spent Total Colon"] = "Total: ";
L["Right Click Show Settings"] = "Right click to show settings.";
L["Plumber Clock"] = "Plumber Clock";
L["Clock Type"] = "Clock Type";
L["Clock Type Analog"] = "Analog";
L["Clock Type Digital"] = "Digital";


--CatalogExtendedSearch
L["ModuleName Housing_CatalogSearch"] = "Decor Catalog";
L["ModuleDescription Housing_CatalogSearch"] = "- Enhances the search box on the Decor Catalog and Storage Tab, allowing you to find items by achievement, vendor, zone, or currency.\n\n- Shows the number of matches next to the category.\n\n- Allows you to link decor in chat.";
L["Match Sources"] = "Match Sources";


--SourceAchievementLink
L["ModuleName SourceAchievementLink"] = "Interactable Source Info";
L["ModuleDescription SourceAchievementLink"] = "Makes most achievement names on the following UI become clickable, allowing you to see their details or track them.\n\n- Decor Catalog\n\n- Mount Journal";


--BreakTime
L["ModuleName BreakTime"] = "Break Time Reminder";
L["ModuleDescription BreakTime"] = "Remind you to take a short break after a period of time.";
L["BreakTime Title AllCaps"] = "BREAK TIME";
L["BreakTime Delay Button"] = "Delay";
L["BreakTime Delay Button Tooltip Format"] = "Remind me in %d min.";
L["BreakTime Cancel Button"] = "Cancel";
L["BreakTime Cancel Button Tooltip Format 1"] = "Left Click: Cancel the timer for this cycle. The next timer will go off in %d min.";
L["BreakTime Cancel Button Tooltip 2"] = "Click and Hold: Cancel for this game session.";
L["BreakTime Announce Time Before Alert Format"] = "The next timer will go off in |cffffffff%d|r min.";
L["BreakTime Announce Timer Cancelled"] = "You have cancelled the timer for this game session.";
L["BreakTime Current Schedule Format"] = "Current schedule is |cffffffff%1$d|r min break every |cffffffff%2$d|r min.";
L["BreakTime Option Cycle"] = "Cycle Duration";
L["BreakTime Option Cycle Tooltip"] = "The length of each play/break cycle.";
L["BreakTime Option Rest"] = "Break Duration";
L["BreakTime Option Rest Tooltip"] = "The length of a break per cycle.";
L["BreakTime Option Delay"] = "Delay Duration";
L["BreakTime Option Delay Tooltip"] = "Delay the timer by this amount of minutes when clicking the Delay button.";
L["BreakTime Option FlashTaskbar"] = "Flash Taskbar Icon";
L["BreakTime Option FlashTaskbar Tooltip"] = "Flash WoW's taskbar icon when the timer goes off.";
L["BreakTime Option DND"] = "Do Not Disturb";
L["BreakTime Option DNDCombat"] = "Combat or PvP";
L["BreakTime Option DNDCombat Tooltip"] = "Do not show the Clock UI while in combat, battleground, or arena.\n\nThis option is always enabled.";
L["BreakTime Option DNDInstances"] = "Instances";
L["BreakTime Option DNDInstances Tooltip"] = "Do not show the Clock UI while in a dungeon, raid, or delve.";
L["BreakTime AFK Pause"] = "The countdown is on hold because you are AFK.";
L["BreakTime Reset Cancellation"] = "Reset Cancelled Break";
L["BreakTime Annouce Timer Deferred Combat"] = "Remember to take a break after fight!";
L["BreakTime Shared Countdown Tooltip Format"] = "Scheduled break in |cffffffff%d|r min.";


--CatalystUI
L["ModuleName CatalystUI"] = "Catalyst: View Item In Dressing Room";
L["ModuleDescription CatalystUI"] = "Allows you to Ctrl-Click the output item to view it in the Dressing Room, or Shift-Click to link it to chat.";


--HuntTable
L["ModuleName HuntTable"] = "Prey: Hunt Table";
L["ModuleDescription HuntTable"] = "- Replaces the generic blue quest icons to show difficulties.\n\n- Shows an indicator if the Prey target is a requirement for an unearned achievement.";
L["Prey Target Has Achievement"] = "This Prey target is a requirement for an unearned achievement.";
L["Quest Objective Entry Format"] = "Quest objective for: %s";


--PreyQuestSuperTrack
L["ModuleName PreyQuestSuperTrack"] = "Prey: Target Waypoint";
L["ModuleDescription PreyQuestSuperTrack"] = "Once your Prey target's location is revealed, clicking the Hunt Progress widget will also set a waypoint to that location.";


--BlizzFixActionBarArt
L["ModuleName BlizzFixActionBarArt"] = "Blitz Fix: Action Bar Art";
L["ModuleDescription BlizzFixActionBarArt"] = "Fixed an issue where Action Bar Art (gryphons and wyverns) reappears unexpectedly after Hiding/Showing UI or exiting House Editor.";


--HouseList
L["ModuleName Housing_HouseList"] = "House List";
L["ModuleDescription Housing_HouseList"] = "Improve the House List UI:\n\n- Indicate the house's faction with an image on the right.\n\n- Show both Visit House buttons if the player has two houses.";
L["View Houses In Combat Warning"] = "You cannot view houses while in combat.";


--PetHappiness
L["ModuleName PetFoodMenu"] = "Hunter: Pet Food Menu";
L["ModuleDescription PetFoodMenu"] = "Click the Pet Happiness indicator to show a list of suitable food, allowing you to easily feed your pet.";
L["No Available Pet Food Warning"] = "No pet food available in your bag.";
L["Instruction Click To Toggle Food Menu"] = "<Click to Toggle Food Menu>";
L["Instruction Click To Feed Food"] = "<Click to feed this food to your pet>";
L["Not Learned Spell Format"] = "You have not learned |cffffffff%s|r yet.";
L["Not Usable Spell Format"] = "You cannot cast |cffffffff%s|r right now.";
L["Blizzard PetFrameHappiness Not Found Error"] = "Blizzard\'s Pet Happiness Indicator is currently hidden.";


--Generic
L["Total Colon"] = FROM_TOTAL or "Total:";
L["Reposition Button Horizontal"] = "Move Horizontally";   --Move the window horizontally
L["Reposition Button Vertical"] = "Move Vertically";
L["Reposition Button Tooltip"] = "Left click and drag to move the window";
L["Font Size"] = FONT_SIZE or "Font Size";
L["Icon Size"] = "Icon Size";
L["Reset To Default Position"] = HUD_EDIT_MODE_RESET_POSITION or "Reset To Default Position";
L["Renown Level Label"] = "Renown ";  --There is a space
L["Progress Label"] = "Progress";  --There is a space
L["Paragon Reputation"] = "Paragon";
L["Level Maxed"] = "(Maxed)";   --Reached max level
L["Current Colon"] = ITEM_UPGRADE_CURRENT or "Current:";
L["Unclaimed Reward Alert"] = WEEKLY_REWARDS_UNCLAIMED_TITLE or "You have unclaimed rewards";
L["Uncollected Set Counter Format"] = "You have |cffffffff%d|r uncollected transmog |4set:sets;.";
L["InstructionFormat Left Click"] = "Left Click to %s";
L["InstructionFormat Right Click"] = "Right Click to %s";
L["InstructionFormat Ctrl Left Click"] = "Ctrl Left Click to %s";
L["InstructionFormat Ctrl Right Click"] = "Ctrl Right Click to %s";
L["InstructionFormat Alt Left Click"] = "Alt Left Click to %s";
L["InstructionFormat Alt Right Click"] = "Alt Right Click to %s";
L["Close Frame Format"]= "|cff808080(Close %s)|r";


--Plumber AddOn Settings
L["ModuleName EnableNewByDefault"] = "Always Enable New Features";
L["ModuleDescription EnableNewByDefault"] = "Always enable newly added features.\n\nYou will see a notification in the chat window when a new module is enabled this way.";
L["New Feature Auto Enabled Format"] = "New Module %s has been enabled.";
L["Click To See Details"] = "Click to see details";
L["Click To Show Settings"] = "Click to toggle settings.";


--WIP Merchant UI
L["ItemType Consumables"] = AUCTION_CATEGORY_CONSUMABLES or "Consumables";
L["ItemType Weapons"] = AUCTION_CATEGORY_WEAPONS or "Weapons";
L["ItemType Gems"] = AUCTION_CATEGORY_GEMS or "Gems";
L["ItemType Armor Generic"] = AUCTION_SUBCATEGORY_PROFESSION_ACCESSORIES or "Accessories";  --Trinkets, Rings, Necks
L["ItemType Mounts"] = MOUNTS or "Mounts";
L["ItemType Pets"] = PETS or "Pets";
L["ItemType Toys"] = "Toys";
L["ItemType TransmogSet"] = PERKS_VENDOR_CATEGORY_TRANSMOG_SET or "Transmog Set";
L["ItemType Transmog"] = "Transmog";


-- !! Do NOT translate the following entries
L["currency-2706"] = "Whelpling";
L["currency-2707"] = "Drake";
L["currency-2708"] = "Wyrm";
L["currency-2709"] = "Aspect";

L["currency-2914"] = "Weathered";
L["currency-2915"] = "Carved";
L["currency-2916"] = "Runed";
L["currency-2917"] = "Gilded";

L["Scenario Delves"] = "Delves";
L["GameObject Door"] = "Door";
L["Delve Chest 1 Rare"] = "Bountiful Coffer";   --We'll use the GameObjectID once it shows up in the database
L["GameObject Rich Soil"] = "Rich Soil";

L["Season Maximum Colon"] = "Season Maximum:";  --CURRENCY_SEASON_TOTAL_MAXIMUM
L["Item Changed"] = "was changed to";   --CHANGED_OWN_ITEM
L["Completed CHETT List"] = "Completed C.H.E.T.T. List";
L["Devourer Attack"] = "Devourer Attack";
L["Restored Coffer Key"] = "Restored Coffer Key";
L["Coffer Key Shard"] = "Coffer Key Shard";
L["Epoch Mementos"] = "Epoch Mementos";     --See currency:3293
L["Timeless Scrolls"] = "Timeless Scrolls"; --item: 217605
L["QuestName Runestone"] = "Fortify the Runestones";    --4 Mutually exclusive quests: 90575
L["QuestName HarandarRelic"] = "Legends of the Harandar";
L["Prey System"] = "Prey";
L["Prey Difficulty Normal"] = "Normal";
L["Prey Difficulty Hard"] = "Hard";
L["Prey Difficulty Nightmare"] = "Nightmare";

L["CONFIRM_PURCHASE_NONREFUNDABLE_ITEM"] = "Are you sure you wish to exchange %s for the following item?\n\n|cffff2020Your purchase is not refundable.|r\n %s";  --Base: CONFIRM_PURCHASE_NONREFUNDABLE_ITEM Change the warning's color and added a new line.


--Map Pin Filter Name (name should be plural)
L["Bountiful Delve"] =  "Bountiful Delves";
L["Special Assignment"] = "Special Assignments";

L["Match Pattern Gold"] = "([%d%,]+) Gold";
L["Match Pattern Silver"] = "([%d]+) Silver";
L["Match Pattern Copper"] = "([%d]+) Copper";

L["Match Pattern Rep 1"] = "Your Warband's reputation with (.+) increased by ([%d%,]+)";   --FACTION_STANDING_INCREASED_ACCOUNT_WIDE
L["Match Pattern Rep 2"] = "Reputation with (.+) increased by ([%d%,]+)";   --FACTION_STANDING_INCREASED

L["Match Pattern Item Level"] = "^Item Level (%d+)";
L["Match Pattern Item Upgrade Tooltip"] = "^Upgrade Level: (.+) (%d+)/(%d+)";  --See ITEM_UPGRADE_TOOLTIP_FORMAT_STRING
L["Upgrade Track 1"] = "Adventurer";
L["Upgrade Track 2"] = "Explorer";
L["Upgrade Track 3"] = "Veteran";
L["Upgrade Track 4"] = "Champion";
L["Upgrade Track 5"] = "Hero";
L["Upgrade Track 6"] = "Myth";

L["Match Pattern Transmog Set Partially Known"] = "^Contains (%d+) uncollected";   --TRANSMOG_SET_PARTIALLY_KNOWN_CLASS

L["DyeColorNameAbbr Black"] = "Black";
L["DyeColorNameAbbr Blue"] = "Blue";
L["DyeColorNameAbbr Brown"] = "Brown";
L["DyeColorNameAbbr Green"] = "Green";
L["DyeColorNameAbbr Orange"] = "Orange";
L["DyeColorNameAbbr Purple"] = "Purple";
L["DyeColorNameAbbr Red"] = "Red";
L["DyeColorNameAbbr Teal"] = "Teal";
L["DyeColorNameAbbr White"] = "White";
L["DyeColorNameAbbr Yellow"] = "Yellow";
