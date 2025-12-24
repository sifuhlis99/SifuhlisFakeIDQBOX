Config = {}

Config.IllegalPeds = {
    {
        model = "a_m_y_business_03",
        coords = vector4(-6.21, -667.51, 40.73, 73.38), -- x, y, z, heading
        label = "Talk to Sketchy Man"
    },
    -- Add more illegal ID dealers here if needed
    -- {
    --     model = "a_m_m_business_01",
    --     coords = vector4(100.0, 200.0, 30.0, 180.0),
    --     label = "Talk to Shady Dealer"
    -- },
}

-- Added police department peds for undercover IDs
Config.PolicePeds = {
    {
        model = "s_m_y_cop_01",
        coords = vec4(30.57, -685.59, 45.97, 251.03), -- Example: LSPD Mission Row
        label = "Request Undercover ID",
        jobRequired = "police", -- Only police can use this
        gradeRequired = 3 -- Minimum grade required (adjust as needed)
    },
    -- Add more police locations here if needed
}


-- Prices for each fake ID type
Config.Prices = {
    citizen_id = 15000,
    driver_license = 10000,
    weapon_license = 50000
}

-- Item names (make sure these match your qbx_idcard items.lua)
Config.Items = {
    citizen_id = "id_card",
    driver_license = "driver_license", 
    weapon_license = "weaponlicense"
}
