--  QBOX Conversion from my original qb-core script
local ox_lib = exports.ox_lib

-- Updated to spawn multiple peds from config using vec4 instead of whatever shitty way i did it before
CreateThread(function()
    -- Wait for Config to load
    while not Config or not Config.Prices do
        Wait(100)
    end
    
    -- Spawn Illegal ID Peds
    for i, pedData in ipairs(Config.IllegalPeds) do
        local pedModel = GetHashKey(pedData.model)
        RequestModel(pedModel)
        while not HasModelLoaded(pedModel) do
            Wait(1)
        end
        
        -- Extract coordinates from da vec4
        local x, y, z, heading = pedData.coords.x, pedData.coords.y, pedData.coords.z, pedData.coords.w
        
        local ped = CreatePed(4, pedModel, x, y, z - 1.0, heading, false, true)
        SetEntityAsMissionEntity(ped, true, true)
        SetBlockingOfNonTemporaryEvents(ped, true)
        FreezeEntityPosition(ped, true)
        SetEntityInvincible(ped, true)

        -- Add ox_target interaction | I noticed if you have target the same ped model, that isn't at the defined coords, 
        -- you can request the interaction from that ped too. Pick a ped that is unique i guess or i'll fix it later lmfao
        exports.ox_target:addLocalEntity(ped, {
            {
                name = 'fake_id_dealer_' .. i,
                icon = 'fas fa-id-card',
                label = pedData.label,
                onSelect = function()
                    TriggerEvent("SifuhlisfakeID:IllegalIDs")
                end,
                distance = 2.0
            }
        })
    end
    
    -- Spawn Police Department Peds for undercover IDs
    for i, pedData in ipairs(Config.PolicePeds) do
        local pedModel = GetHashKey(pedData.model)
        RequestModel(pedModel)
        while not HasModelLoaded(pedModel) do
            Wait(1)
        end
        
        -- Extract coordinates from da vec4
        local x, y, z, heading = pedData.coords.x, pedData.coords.y, pedData.coords.z, pedData.coords.w
        
        local ped = CreatePed(4, pedModel, x, y, z - 1.0, heading, false, true)
        SetEntityAsMissionEntity(ped, true, true)
        SetBlockingOfNonTemporaryEvents(ped, true)
        FreezeEntityPosition(ped, true)
        SetEntityInvincible(ped, true)

        -- Add ox_target interaction with job check
        exports.ox_target:addLocalEntity(ped, {
            {
                name = 'police_id_issuer_' .. i,
                icon = 'fas fa-shield-alt',
                label = pedData.label,
                groups = pedData.jobRequired, -- Only accessible by police with their defined grade!
                onSelect = function()
                    TriggerEvent("SifuhlisfakeID:PoliceIDs", pedData.gradeRequired)
                end,
                distance = 2.0
            }
        })
    end
end)

-- Handle illegal fake ID creation
RegisterNetEvent("SifuhlisfakeID:IllegalIDs", function()
    -- Build options dynamically to ensure Config is loaded
    local options = {
        {value = "driver_license", label = "Driver License ($" .. Config.Prices.driver_license .. ")"},
        {value = "citizen_id", label = "Citizen ID ($" .. Config.Prices.citizen_id .. ")"},
        {value = "weapon_license", label = "Weapon License ($" .. Config.Prices.weapon_license .. ")"}
    }
    
    local idType = lib.inputDialog("Choose License Type", {
        {type = "select", label = "License Type", options = options}
    })
    
    if not idType then
        lib.notify({
            title = 'Fake ID',
            description = 'ID creation canceled.',
            type = 'error'
        })
        return
    end

    local input = lib.inputDialog("Enter Fake ID Details", {
        {type = "input", label = "First Name", placeholder = "John"},
        {type = "input", label = "Last Name", placeholder = "Doe"},
        {type = "input", label = "Date of Birth", placeholder = "MM/DD/YYYY"},
        {type = "select", label = "Gender", options = {
            {value = "m", label = "Male"},
            {value = "f", label = "Female"}
        }},
        {type = "input", label = "Nationality", placeholder = "American"}
    })
    
    if input then
        local firstName, lastName, dob, gender, nationality = input[1], input[2], input[3], input[4], input[5]
        
        -- Generate mugshot on client side before sending to server
        local mugShot = exports['MugShotBase64']:GetMugShotBase64(cache.ped, false)
        
        TriggerServerEvent("sifuhlisfakeid:createFakeID", idType[1], firstName, lastName, dob, gender, nationality, mugShot, false) -- false = not police
    else
        lib.notify({
            title = 'Fake ID',
            description = 'ID creation canceled.',
            type = 'error'
        })
    end
end)

-- Handle police undercover ID creation
RegisterNetEvent("SifuhlisfakeID:PoliceIDs", function(gradeRequired)
    local input = lib.inputDialog("Enter Undercover ID Details", {
        {type = "input", label = "First Name", placeholder = "John"},
        {type = "input", label = "Last Name", placeholder = "Doe"},
        {type = "input", label = "Date of Birth", placeholder = "MM/DD/YYYY"},
        {type = "select", label = "Gender", options = {
            {value = "m", label = "Male"},
            {value = "f", label = "Female"}
        }},
        {type = "input", label = "Nationality", placeholder = "American"},
        {type = "select", label = "ID Type", options = {
            {value = "driver_license", label = "Driver License"},
            {value = "citizen_id", label = "Citizen ID"},
            {value = "weapon_license", label = "Weapon License"}
        }}
    })
    
    if input then
        local firstName, lastName, dob, gender, nationality, idType = input[1], input[2], input[3], input[4], input[5], input[6]
        
        -- Generate mugshot on client side before sending to server
        local mugShot = exports['MugShotBase64']:GetMugShotBase64(cache.ped, false)
        
        TriggerServerEvent("sifuhlisfakeid:createPoliceID", idType, firstName, lastName, dob, gender, nationality, mugShot, gradeRequired)
    else
        lib.notify({
            title = 'Undercover ID',
            description = 'ID creation canceled.',
            type = 'error'
        })
    end
end)
