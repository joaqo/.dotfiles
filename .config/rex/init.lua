-- Bindings here only work while Rex is in front. Hotkeys that work from any
-- app, like alt+space for the quick terminal, are set in Rex's Settings.

local T = "com.superlogical.terminal"

-- Runs a dev server in a hidden terminal, in the calling agent's folder. Rex can't tie a hidden terminal to a
-- tab, so the terminal waits for the agent's pane to end and then closes itself. Rex looks a block up in the
-- caller's session unless -s names another, and `rex wait` returns when the block leaves for another session:
-- the agent's tab can move, so it's looked up by its own ID and waited on again until it's really gone.
rex.action{
  name = "dev",
  title = "Run Dev Server",
  args = { cmd = "string" },
  run = function(ctx, args)
    local agent = assert(rex.block.call(T, "process", { block_id = ctx.block_id })).foreground
    local close_with_agent = '(until ! rex block inspect -s "$0" "$0"; do rex wait -s "$0" "$0"; sleep 1; done; '
      .. 'rex block close "$REX_BLOCK") >/dev/null 2>&1 & '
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
