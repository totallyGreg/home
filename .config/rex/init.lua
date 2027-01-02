-- Rex configuration, migrated from tmux (~/.config/tmux/tmux.conf).
-- Herdr and zellij were left out by choice; Ghostty and iTerm2 add nothing
-- beyond Rex's defaults.

-- tmux prefix: ctrl+a
rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })
rex.bind("ctrl+a>backspace", "client.tab.previous")
rex.bind("ctrl+a>shift+\\", "pane.split", { direction = "right" })
rex.bind("ctrl+a>\\", "pane.split", { direction = "right" })
rex.bind("ctrl+a>-", "pane.split", { direction = "down" })
rex.bind("ctrl+a>shift+-", "pane.split", { direction = "down" })
rex.bind("ctrl+a>shift+5", "pane.split", { direction = "right" })
rex.bind("ctrl+a>shift+'", "pane.split", { direction = "down" })
rex.bind("ctrl+a>9", "pane.split", { direction = "down" })
rex.bind("ctrl+a>x", "pane.close")

-- Vim-aware pane navigation (tmux.conf:352-355, 520-523): when vim or nvim
-- is in the foreground, the key goes to it; otherwise Rex runs the action.
rex.action{
  name    = "vim_aware",
  title   = "Send Key to Vim, or Run Action",
  args    = { key = "string", action = "string", args = "object?" },
  repeats = true,
  run     = function(ctx, args)
    local p = rex.block.call("com.superlogical.terminal", "process", { block_id = ctx.block_id })
    local name = p and p.foreground and p.foreground.name or ""
    if name:match("^g?n?vim?$") then
      rex.client.queue("pane.send_key", { key = args.key })
    else
      rex.client.queue(args.action, args.args or {})
    end
  end,
}

for key, direction in pairs({ h = "left", j = "down", k = "up", l = "right" }) do
  rex.bind("ctrl+" .. key, "vim_aware",
    { key = "ctrl+" .. key, action = "pane.focus", args = { direction = direction } })
  rex.bind("alt+" .. key, "vim_aware",
    { key = "alt+" .. key, action = "pane.resize", args = { direction = direction } })
  rex.bind("alt+shift+" .. key, "vim_aware",
    { key = "alt+shift+" .. key, action = "pane.move", args = { direction = direction } })
end

-- tmux-style copy mode (prefix [)
rex.bind("ctrl+a>[", "pane.copy_mode.enter")

-- tmux parity (tmux.conf prefix bindings)
rex.bind("ctrl+a>]", "pane.paste")
rex.bind("ctrl+a>z", "pane.zoom")
rex.bind("ctrl+a>=", "pane.balance")
rex.bind("ctrl+a>shift+,", "client.tab.move.backward")
rex.bind("ctrl+a>shift+.", "client.tab.move.forward")
rex.bind("ctrl+a>shift+t", "pane.copy_id")
rex.bind("ctrl+a>/", "client.palette.toggle")
rex.bind("ctrl+a>shift+f", "client.find.open")
