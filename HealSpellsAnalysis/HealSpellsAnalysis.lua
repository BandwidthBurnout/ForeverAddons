local addon_name, addon_table = ...
local addon_defaults = {
    hidden = false,
    angle_of_addon_on_minimap = 23
}
local addon_character_settings = {}

print("Loaded AddOn: " .. addon_name) -- temp

local frame = CreateFrame("Frame")
frame:RegisterEvent("ADDON_LOADED")
frame:SetScript("OnEvent", function(self, event, loaded_addon)
    if event == "ADDON_LOADED" and loaded_addon == addon_name then
        HealSpellsAnalysisDB = HealSpellsAnalysisDB or {}
        for k, v in pairs(addon_defaults) do
            if HealSpellsAnalysisDB[k] == nil then
                HealSpellsAnalysisDB[k] = v
            end
        end

        print("hidden = " .. tostring(HealSpellsAnalysisDB.hidden))
        print("angle_of_addon_on_minimap = " .. HealSpellsAnalysisDB.angle_of_addon_on_minimap)

        HealSpellsAnalysisDB.angle_of_addon_on_minimap = math.abs((HealSpellsAnalysisDB.angle_of_addon_on_minimap - 1) % 360)

        self:UnregisterEvent("ADDON_LOADED")
    end
end)

-- HealSpellsAnalysis = HealSpellsAnalysis or { angle = 45, hide = false } -- variable for angle that's stored