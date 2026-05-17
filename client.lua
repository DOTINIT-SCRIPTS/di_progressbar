exports('Progress', function(data)
    local finished = promise.new()
    local ped = PlayerPedId()
    local cancelled = false
    LocalPlayer.state:set('inv_busy', true, true)
    PlayerState = LocalPlayer.state
    PlayerState.invBusy = true
    SendNUIMessage({
        action = "start",
        duration = data.duration,
        label = data.label
    })
    if data.anim then
        RequestAnimDict(data.anim.dict)
        while not HasAnimDictLoaded(data.anim.dict) do
            Wait(0)
        end
        TaskPlayAnim(
            ped,
            data.anim.dict,
            data.anim.clip,
            3.0,
            3.0,
            data.duration,
            data.anim.flag or 49,
            0,
            false,
            false,
            false)
    end

    CreateThread(function()
        local startTime = GetGameTimer()
        while GetGameTimer() - startTime < data.duration do
            Wait(0)
            DisableControlAction(0, 30, true)
            DisableControlAction(0, 31, true)
            DisableControlAction(0, 21, true)
            DisableControlAction(0, 22, true)
            DisableControlAction(0, 24, true)
            DisableControlAction(0, 25, true)
            DisableControlAction(0, 37, true)
            DisablePlayerFiring(ped, true)
            DisableControlAction(0, 23, true)
            DisableControlAction(0, 19, true)
            DisableControlAction(0, 199, true)
            if data.canCancel then
                if IsControlJustPressed(0, 73) then
                    cancelled = true
                    break
                end
            end
        end
        ClearPedTasks(ped)
        SendNUIMessage({
            action = "stop"
        })
        LocalPlayer.state:set('inv_busy', false, true)
        PlayerState.invBusy = false
        finished:resolve(not cancelled)
    end)
    return Citizen.Await(finished)
end)
