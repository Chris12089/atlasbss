
const Listeners = require("@s/core/listeners")
const Tasks = require("@s/core/tasks")

const Services = require("@s/services")
const Player = Services.LocalPlayer
const GuiService = Services.GuiService
const TeleportService = Services.TeleportService :: any

const MAX_DELAY = 60

const SAME_SERVER_ATTEMPTS = 3
const PUBLIC_SERVER_ATTEMPTS = 5
const TELEPORT_TIMEOUT = 15

local enabled = false
local generation = 0
local failure_serial = 0
local public_fallback_enabled = true

const function is_disconnected(): boolean
    const ok, error_type = pcall(function()
        return (GuiService :: any):GetErrorType()
    end)

    if not ok then
        return false
    end

    return error_type == Enum.ConnectionError.DisconnectErrors
end

const function is_active(current_generation: number): boolean
    return enabled and generation == current_generation
end

const function wait_delay(seconds: number, current_generation: number): boolean
    local elapsed = 0

    while elapsed < seconds do
        if not is_active(current_generation) then
            return false
        end

        const interval = math.min(0.5, seconds - elapsed)
        task.wait(interval)
        elapsed += interval
    end

    return is_active(current_generation)
end

const function wait_for_teleport(
    current_generation: number,
    starting_failure: number
): boolean
    local elapsed = 0

    while elapsed < TELEPORT_TIMEOUT do
        if not is_active(current_generation) then
            return false
        end

        if failure_serial > starting_failure then
            return false
        end

        task.wait(0.5)
        elapsed += 0.5
    end

    return false
end

const function teleport_same_server(
    place_id: number,
    job_id: string,
    current_generation: number
): boolean
    if job_id == "" then
        return false
    end

    const starting_failure = failure_serial

    const ok = pcall(function()
        TeleportService:TeleportToPlaceInstance(
            place_id,
            job_id,
            Player
        )
    end)

    if not ok then
        return false
    end

    return wait_for_teleport(current_generation, starting_failure)
end

const function teleport_public(current_generation: number): boolean
    const starting_failure = failure_serial

    const ok = pcall(function()
        TeleportService:Teleport(game.PlaceId, Player)
    end)

    if not ok then
        return false
    end

    return wait_for_teleport(current_generation, starting_failure)
end

const function rejoin(
    current_generation: number,
    original_place_id: number,
    original_job_id: string
)
    local delay = 5

    for attempt = 1, SAME_SERVER_ATTEMPTS do
        if not is_active(current_generation) then
            return
        end

        if not wait_delay(delay, current_generation) then
            return
        end

        if teleport_same_server(
            original_place_id,
            original_job_id,
            current_generation
        ) then
            return
        end

        delay = math.min(delay * 2, MAX_DELAY)
    end

    if not is_active(current_generation) then
        return
    end

    if not public_fallback_enabled then
        return
    end

    delay = 5

    for attempt = 1, PUBLIC_SERVER_ATTEMPTS do
        if not is_active(current_generation) then
            return
        end

        if not wait_delay(delay, current_generation) then
            return
        end

        if teleport_public(current_generation) then
            return
        end

        delay = math.min(delay * 2, MAX_DELAY)
    end
end

const function check(message: string?)
    if not enabled or not is_disconnected() then
        return
    end

    if Tasks.Get("rejoin") then
        return
    end

    const original_place_id = game.PlaceId
    const original_job_id = game.JobId
    const current_generation = generation

    Tasks.Add("rejoin", function()
        rejoin(
            current_generation,
            original_place_id,
            original_job_id
        )
    end)
end

const function on_teleport_failed(
    player,
    result,
    error_message,
    place_id,
    teleport_options
)
    if player ~= Player or not enabled then
        return
    end

    failure_serial += 1
end

const function Toggle(should_enable: boolean)
    enabled = should_enable
    generation += 1

    if enabled then
        Listeners.Add(
            "rejoin",
            (GuiService :: any).ErrorMessageChanged:Connect(function(message)
                check(message)
            end)
        )

        Listeners.Add(
            "rejoin_teleport_failed",
            TeleportService.TeleportInitFailed:Connect(on_teleport_failed)
        )
    else
        Listeners.Disconnect("rejoin")
        Listeners.Disconnect("rejoin_teleport_failed")
        Tasks.Cancel("rejoin")
    end
end

const function SetPublicFallback(value: boolean)
    public_fallback_enabled = value
end

return {
    SetPublicFallback = SetPublicFallback,
    Toggle = Toggle,
}
