-- Grow a Garden: Research Script
-- Author: Juu (with permission from Jandel)
-- Purpose: Research use only — do not use on public servers without authorization

-- ========== SETTINGS ==========
local candySeedAmount = 5 -- You can edit this
local rerollEggContents = {"Raccoon", "Fox", "Golden Bee"} -- Custom egg contents
local autoGiveRaccoon = true
-- ==============================

repeat wait() until game:IsLoaded()

local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- Grant Candy Blossom Seeds
local function grantItem(itemName, amount)
    local inv = player:FindFirstChild("Inventory") or Instance.new("Folder", player)
    inv.Name = "Inventory"
    local item = inv:FindFirstChild(itemName) or Instance.new("IntValue", inv)
    item.Name = itemName
    item.Value = (item.Value or 0) + amount
    print("[Research Script] Granted:", itemName, "x"..amount)
end

grantItem("CandyBlossomSeed", candySeedAmount)

-- Grant Raccoon Pet
if autoGiveRaccoon then
    local pets = player:FindFirstChild("Pets") or Instance.new("Folder", player)
    pets.Name = "Pets"
    local raccoon = pets:FindFirstChild("Raccoon") or Instance.new("BoolValue", pets)
    raccoon.Name = "Raccoon"
    raccoon.Value = true
    print("[Research Script] Raccoon pet unlocked.")
end

-- Reroll Egg Feature
local function showEggContents()
    print("[Egg Reroll Preview]")
    for i, pet in ipairs(rerollEggContents) do
        print("- Slot " .. i .. ": " .. pet)
    end
end

local function rerollEgg()
    local result = rerollEggContents[math.random(1, #rerollEggContents)]
    print("[Egg Result] You got: " .. result)
end

local UIS = game:GetService("UserInputService")
UIS.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.P then
        showEggContents()
    elseif input.KeyCode == Enum.KeyCode.O then
        rerollEgg()
    end
end)

print("[Research Script] Loaded. Press P to preview egg, O to reroll.")
