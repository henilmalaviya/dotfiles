---@module 'hl'

local mainMod = "SUPER"

-- Bravo workspace keybindings
hl.bind(mainMod .. " + B", hl.dsp.workspace.toggle_special("bravo"))
hl.bind(mainMod .. " + SHIFT + B", hl.dsp.window.move({ workspace = "special:bravo" }))

hl.workspace_rule({
    workspace = "special:bravo",
    on_created_empty = "[float] gnome-calculator",
})

-- Pac Maze scratchpad
local pacMazeClass = "^pac-maze$"
local pacMazeCommand = [[exec "$HOME/.local/bin/pac-maze"]]

hl.window_rule({
    match = { class = pacMazeClass },
    workspace = "special:pac-maze silent",
    float = true,
    size = "368 432",
    -- SDL maps at half-size on its first frame; use the final fixed dimensions
    -- here rather than window_w/window_h so it cannot land off-screen.
    move = "monitor_w-388 monitor_h-478",
})
hl.bind(mainMod .. " + G", function()
    local pacMaze = hl.get_window("class:" .. pacMazeClass)
    if not pacMaze then
        hl.dispatch(hl.dsp.exec_cmd(pacMazeCommand, { workspace = "special:pac-maze" }))
        return
    end
    hl.dispatch(hl.dsp.workspace.toggle_special("pac-maze"))
    local workspace = hl.get_active_special_workspace()
    if workspace and workspace.name == "special:pac-maze" then
        hl.dispatch(hl.dsp.focus({ window = pacMaze }))
    end
end)

-- Autostart
hl.on("hyprland.start", function()
    hl.exec_cmd("lclip daemon start")
    hl.exec_cmd(pacMazeCommand)
end)
