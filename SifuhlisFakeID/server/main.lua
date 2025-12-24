local QBCore = exports['qbx_core']


RegisterNetEvent("sifuhlisfakeid:createFakeID", function(idType, firstName, lastName, dob, gender, nationality, mugShot)
    local src = source
    local Player = exports.qbx_core:GetPlayer(src)
    
    local licenses = {
        citizen_id = {
            price = Config.Prices.citizen_id, 
            item = Config.Items.citizen_id, 
            description = "Citizen ID"
        },
        driver_license = {
            price = Config.Prices.driver_license, 
            item = Config.Items.driver_license, 
            description = "Driver License"
        },
        weapon_license = {
            price = Config.Prices.weapon_license, 
            item = Config.Items.weapon_license, 
            description = "Weapon License"
        }
    }
    
    local license = licenses[idType]
    
    if not license then
        TriggerClientEvent('ox_lib:notify', src, {
            title = 'Fake ID',
            description = 'Invalid license type selected.',
            type = 'error'
        })
        return
    end
    
    if Player then
        if Player.Functions.RemoveMoney("cash", license.price, "fake-id-purchase") then
            
            -- Use mugshot generated from client instead of player metadata
            Player.Functions.AddItem(license.item, 1, nil, {
                firstname = firstName,
                lastname = lastName,
                birthdate = dob,
                gender = gender,
                nationality = nationality,
                type = license.description,
                citizenid = Player.PlayerData.citizenid,
                mugShot = mugShot -- Use the mugshot passed from client
            })
            
            TriggerClientEvent('ox_lib:notify', src, {
                title = 'Fake ID',
                description = string.format("Fake %s created successfully!", license.description),
                type = 'success'
            })
        else
            TriggerClientEvent('ox_lib:notify', src, {
                title = 'Fake ID',
                description = string.format("You don't have enough money for a %s.", license.description),
                type = 'error'
            })
        end
    else
        TriggerClientEvent('ox_lib:notify', src, {
            title = 'Fake ID',
            description = 'Failed to create Fake ID.',
            type = 'error'
        })
    end
end)
