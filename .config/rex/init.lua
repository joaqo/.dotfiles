-- Bindings here only work while Rex is in front. Hotkeys that work from any
-- app, like alt+space for the quick terminal, are set in Rex's Settings.

local T = "com.superlogical.terminal"

-- A tab's tag shows in the sidebar as an emoji before its agent's title. It's the tab's label, and a label
-- hides the title its program sets, so the title is copied in. Agents run `rex do tag tag=reviewing`
-- (`tag=none` clears it); the key cycles the focused tab through the tags and back to none.
local TAGS = { reviewing = "👀", deploy = "🚀", blocked = "✋" }
local CYCLE = { "reviewing", "deploy", "blocked" }

rex.action{
  name = "tag",
  title = "Tag Tab",
  args = { tag = "string?" },
  run = function(ctx, args)
    local blocks = assert(rex.session.list_blocks{}).blocks
    local window, agent
    for _, b in ipairs(blocks) do
      if b.block_id == ctx.block_id then window = b.window_id end
    end
    if not window then error("not in a tab", 0) end
    -- The agent is the terminal reporting a program status, not the lazygit beside it.
    for _, b in ipairs(blocks) do
      local status = b.window_id == window and b.creator_name == T
        and rex.block.call(T, "program_status", { block_id = b.block_id })
      if status and #status.records > 0 then agent = b.block_id end
    end

    local tag = args.tag
    if tag == nil then
      local label = ""
      for _, w in ipairs(assert(rex.session.view{}).windows) do
        if w.window_id == window then label = w.label end
      end
      local current = 0
      for i, name in ipairs(CYCLE) do
        if label:sub(1, #TAGS[name]) == TAGS[name] then current = i end
      end
      tag = CYCLE[current + 1]
    end

    local title = assert(rex.block.call(T, "title", { block_id = agent or ctx.block_id })).title or ""
    rex.session.set_window_label{ window_id = window, label = TAGS[tag] and (TAGS[tag] .. " " .. title) or "" }
  end,
}

rex.bind("alt+cmd+g", "tag")

-- Runs a dev server in a hidden terminal, in the calling agent's folder. Rex can't tie a hidden terminal to a
-- tab, so the terminal waits for the agent's pane to end and then closes itself.
rex.action{
  name = "dev",
  title = "Run Dev Server",
  args = { cmd = "string" },
  run = function(ctx, args)
    local agent = assert(rex.block.call(T, "process", { block_id = ctx.block_id })).foreground
    local close_with_agent = '(rex wait "$0"; rex block close "$REX_BLOCK") >/dev/null 2>&1 & '
    return assert(rex.session.new_block{
      flavor = T .. ".shell",
      label = agent.cwd:match("[^/]*$") .. ": " .. args.cmd,
      options = {
        command = { "sh", "-c", close_with_agent .. args.cmd, ctx.block_id },
        cwd = agent.cwd,
        exit = { on_completion = false },
      },
    }).block_id
  end,
}
