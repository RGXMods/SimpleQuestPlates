local settings = {}
local sqp = { db = { global = settings }, CHIP_TEXTURES = { square = "coin" } }
assert(loadfile("data/nameplates.lua"))("SimpleQuestPlates", sqp)

local function texture()
    return {
        SetVertexColor = function(self, _, _, _, alpha) self.vertexAlpha = alpha end,
        SetTexture = function() end,
        SetTexCoord = function() end,
        SetAlpha = function(self, alpha) self.animationAlpha = alpha end,
    }
end

local icon = texture()
local chip = {
    background = texture(),
    Show = function(self) self.shown = true end,
    ClearAllPoints = function() end,
    SetPoint = function() end,
    SetSize = function() end,
}
local plate = {
    levelChip = chip,
    iconText = {
        IsShown = function() return true end,
        GetText = function() return "2/5" end,
    },
}

local function check(typeKey, expectedAlpha, textMode)
    icon.animationAlpha = 0.6
    sqp:ApplyMainIconVisibility(icon, typeKey)
    sqp:UpdateUnifiedChip(plate, typeKey)
    assert(icon.vertexAlpha == expectedAlpha, typeKey .. ": classic background visibility")
    assert(chip.background.vertexAlpha == expectedAlpha, typeKey .. ": coin background visibility")
    assert(icon.animationAlpha == 0.6 and chip.background.animationAlpha == 0.85, "base animation alpha is preserved")
    assert(sqp:UsesTextMode(typeKey) == textMode and chip.shown, "text mode and chip geometry are preserved")
end

check("kill", 1, false)
settings.hideMainIcon = true
settings.killHideMainIcon = false
settings.lootShowIconBackground = false
check("kill", 1, false)
check("loot", 0, true)
check("percent", 0, false)
settings.hideMainIcon = false
settings.percentHideMainIcon = true
check("percent", 0, false)
check("loot", 1, true)
settings.percentHideMainIcon = nil
check("percent", 1, false)
-- The per-type control shares Text Mode's row and preserves the tri-state
-- inheritance model even though its visible control is a two-state tick box.
for key in pairs(settings) do settings[key] = nil end
sqp.optionControls = {}
sqp.Brand = { primary = { 1, 1, 1 } }
sqp.BrandHex = function() return "" end
sqp.SetSetting = function(_, key, value) settings[key] = value end
sqp.RefreshAllNameplates = function() end
sqp.SetControlTooltip = function() end

local dropdowns = 0
_G.RGXDropdowns = {
    CreateNestedDropdown = function()
        dropdowns = dropdowns + 1
        return { SetPoint = function() end, SetValue = function() end }
    end,
}
local rows = {}
_G.RGXUI = {
    CreateCheckbox = function(_, _, text)
        local row = { points = {}, label = {} }
        function row:SetPoint(...) self.points[#self.points + 1] = { ... } end
        function row:SetWidth() end
        local box = { scripts = {} }
        function box:SetChecked(value) self.checked = value end
        function box:GetChecked() return self.checked end
        function box:SetScript(name, fn) self.scripts[name] = fn end
        function box:Click()
            self.checked = not self.checked
            self.scripts.OnClick(self)
        end
        row.checkbox = box
        rows[text] = row
        return row
    end,
}
local parent = {
    CreateFontString = function()
        return {
            SetPoint = function() end, SetText = function() end,
            SetFontObject = function() end, SetTextColor = function() end,
        }
    end,
}
assert(loadfile("data/options_widgets.lua"))("SimpleQuestPlates", sqp)
local nextY = sqp:CreateDisplayStyleSection(parent, "kill", nil, -60, { textRowY = -8 })
assert(nextY == -108, "inline Hide Main Icon restores the previous section height")
assert(dropdowns == 1, "only Background Style remains a dropdown")
assert(rows["Text Mode"] and rows["Hide Main Icon"], "both tick boxes are created")
assert(rows["Hide Main Icon"].points[1][2] == rows["Text Mode"], "Hide Main Icon sits beside Text Mode")
local hide = rows["Hide Main Icon"].checkbox
assert(not hide:GetChecked(), "visible Global default is shown")
hide:Click()
assert(settings.killHideMainIcon == true, "hiding against a visible Global stores an override")
settings.hideMainIcon = true
settings.killHideMainIcon = nil
sqp.optionControls.killShowIconBackgroundStyleUpdater()
assert(hide:GetChecked(), "an inherited hidden Global checks the box")
hide:Click()
assert(settings.killHideMainIcon == false, "showing against a hidden Global stores an override")
hide:Click()
assert(settings.killHideMainIcon == nil, "matching the hidden Global returns to inheritance")
settings.hideMainIcon = false
sqp.optionControls.killShowIconBackgroundStyleUpdater()
assert(not hide:GetChecked(), "Global changes refresh an inherited per-type checkbox")

print("Hide Main Icon: artwork, inline option fit, Global inheritance, explicit overrides, and Text Mode")
