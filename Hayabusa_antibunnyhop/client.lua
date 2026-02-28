-- CONFIG
local NumberJump = 4      -- Number of allowed jumps before ragdoll
local ResetTime = 2000    -- Time in ms to reset jump counter if player hasn't jumped

Citizen.CreateThread(function()
    local Jump = 0
    local wasJumping = false
    local lastJumpTime = 0

    while true do
        Citizen.Wait(1)

        local ped = PlayerPedId()

        if IsPedOnFoot(ped) and not IsPedSwimming(ped) and not IsPedRagdoll(ped) then
            local isJumping = IsPedJumping(ped)
            local currentTime = GetGameTimer()

            -- Reset jump counter if enough time has passed
            if Jump > 0 and (currentTime - lastJumpTime) >= ResetTime then
                Jump = 0
            end

            -- Detect jump start (only count once per jump)
            if isJumping and not wasJumping then
                Jump = Jump + 1
                lastJumpTime = currentTime
                wasJumping = true

                if Jump >= NumberJump then
                    SetPedToRagdoll(ped, 2500, 1400, 2)
                    Jump = 0
                end
            elseif not isJumping then
                wasJumping = false
            end
        else
            Citizen.Wait(500)
        end
    end
end)

