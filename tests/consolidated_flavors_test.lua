-- One canonical package serves Retail, Forever and Classic. The TOC must
-- advertise every supported interface and keep both legacy SavedVariables so
-- returning Forever/Classic players migrate into SQPSettings once.
local function read(path)
    local file = assert(io.open(path, "rb"))
    local value = file:read("*a")
    file:close()
    return value
end

local toc = read("SimpleQuestPlates.toc")
for _, interface in ipairs({ "120105", "16001", "11509", "20506", "50504" }) do
    assert(toc:find(interface, 1, true), "the TOC advertises Interface " .. interface)
end
assert(toc:find("SQPForeverSettings", 1, true), "Forever saved data stays declared for migration")
assert(toc:find("SQPClassicSettings", 1, true), "Classic saved data stays declared for migration")

local events = read("data/events.lua")
assert(events:find("AdoptLegacy(_G.SQPForeverSettings)", 1, true), "Forever data is adopted")
assert(events:find("AdoptLegacy(_G.SQPClassicSettings)", 1, true), "Classic data is adopted")
assert(events:find("local noSavedSettings = current == nil", 1, true), "migration seeds only a never-saved install")
assert(events:find("current == SQP.db._raw", 1, true), "the constructed store counts as never saved")
assert(not events:find("next(_G.SQPSettings) == nil", 1, true), "emptiness can never hold after construction")

local compat = read("data/compat.lua")
assert(compat:find("local isClassic", 1, true), "Classic compatibility paths remain")
assert(compat:find("local isMoP", 1, true), "Mists compatibility paths remain")

print("CONSOLIDATED FLAVORS OK (Retail, Forever, Era, TBC and Mists in one package)")
