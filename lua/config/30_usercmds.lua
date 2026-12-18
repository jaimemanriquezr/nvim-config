local cmux = {}

local function notify_err(msg)
  vim.schedule(function()
    vim.notify('[cmux-cc] ' .. msg, vim.log.levels.ERROR)
  end)
end

local function notify_info(msg)
  vim.schedule(function()
    vim.notify('[cmux-cc] ' .. msg)
  end)
end

-- Run a command async; decode stdout as JSON. Calls cb(decoded, err).
local function run_json(cmd, cb)
  vim.system(cmd, { text = true }, function(res)
    if res.code ~= 0 then
      local err = res.stderr ~= '' and res.stderr or ('exit ' .. res.code)
      cb(nil, err)
      return
    end
    local ok, decoded = pcall(vim.json.decode, res.stdout)
    if not ok then
      cb(nil, 'json decode failed: ' .. (res.stdout or ''):sub(1, 200))
      return
    end
    cb(decoded, nil)
  end)
end

function cmux.build_ref()
  local lstart = vim.fn.line 'v'
  local lend = vim.fn.line '.'
  if lstart > lend then
    lstart, lend = lend, lstart
  end

  local file = vim.api.nvim_buf_get_name(0)
  if file == '' then
    return nil, 'current buffer has no file'
  end
  file = vim.fn.fnamemodify(file, ':p')

  local git_root = vim.b.cmux_git_root
  if not git_root then
    local file_dir = vim.fn.fnamemodify(file, ':h')
    local out = vim.fn.systemlist({ 'git', '-C', file_dir, 'rev-parse', '--show-toplevel' })[1]
    git_root = (vim.v.shell_error == 0 and out and out ~= '') and out or file_dir
    vim.b.cmux_git_root = git_root
  end

  local rel = file
  if file:sub(1, #git_root + 1) == git_root .. '/' then
    rel = file:sub(#git_root + 2)
  end

  local ref = lstart == lend and string.format('@%s#L%d', rel, lstart) or string.format('@%s#L%d-%d', rel, lstart, lend)
  return { ref = ref, git_root = git_root }
end

function cmux.paste_ref(surface_id, ref, cb)
  local params = vim.json.encode { surface_id = surface_id, text = ref .. ' ' }
  run_json({ 'cmux', 'rpc', 'surface.send_text', params }, function(_, err)
    cb(err)
  end)
end

function cmux.focus_surface(surface_id, cb)
  local params = vim.json.encode { surface_id = surface_id }
  run_json({ 'cmux', 'rpc', 'surface.focus', params }, function(_, err)
    cb(err)
  end)
end

-- Paste then focus the target so the cursor lands in the destination pane.
function cmux.deliver(surface_id, ref, cb)
  cmux.paste_ref(surface_id, ref, function(perr)
    if perr then
      cb(perr)
      return
    end
    cmux.focus_surface(surface_id, function(ferr)
      cb(ferr and ('focus: ' .. ferr) or nil)
    end)
  end)
end

function cmux.pick_target(me, panes, surfaces)
  local panes_by_ref, my_pane = {}, nil
  for _, p in ipairs(panes.panes or {}) do
    panes_by_ref[p.ref] = p
    if p.ref == me then
      my_pane = p
    end
  end
  if not my_pane then
    return nil, 'caller pane not found in pane.list'
  end
  local my_x = (my_pane.pixel_frame and my_pane.pixel_frame.x) or 0

  -- Per sibling pane, keep the surface that's selected (visible). Then pick
  -- the pane closest to the caller by x-pixel. Title-agnostic: works for
  -- Claude, Codex, or any other AI CLI running in a sibling terminal.
  local by_pane = {}
  for _, s in ipairs(surfaces.surfaces or {}) do
    local p = panes_by_ref[s.pane_ref]
    if s.pane_ref ~= me and s.type == 'terminal' and p then
      local px = (p.pixel_frame and p.pixel_frame.x) or 0
      local entry = {
        surface = s.ref,
        pane = s.pane_ref,
        dist = math.abs(px - my_x),
        selected = s.selected_in_pane,
      }
      local prev = by_pane[s.pane_ref]
      if not prev or (s.selected_in_pane and not prev.selected) then
        by_pane[s.pane_ref] = entry
      end
    end
  end

  local candidates = {}
  for _, e in pairs(by_pane) do
    table.insert(candidates, e)
  end
  if #candidates == 0 then
    return { surface = nil }
  end
  table.sort(candidates, function(a, b)
    if a.selected ~= b.selected then
      return a.selected
    end
    return a.dist < b.dist
  end)
  return { surface = candidates[1].surface }
end

function cmux.find_target(cb)
  run_json({ 'cmux', 'identify' }, function(id, err)
    if err then
      cb(nil, 'cmux identify: ' .. err)
      return
    end
    local caller = id and id.caller or {}
    local ws, me = caller.workspace_ref, caller.pane_ref
    if not ws or not me then
      cb(nil, 'cmux identify: missing caller info')
      return
    end

    local params = vim.json.encode { workspace_id = ws }
    local panes_res, surfaces_res, settled = nil, nil, false
    local function settle(err2, target)
      if settled then
        return
      end
      settled = true
      cb(target, err2)
    end
    local function maybe_finish()
      if settled or not panes_res or not surfaces_res then
        return
      end
      local target, perr = cmux.pick_target(me, panes_res, surfaces_res)
      settle(perr, target)
    end
    run_json({ 'cmux', 'rpc', 'pane.list', params }, function(p, perr)
      if perr then
        settle('pane.list: ' .. perr)
        return
      end
      panes_res = p
      maybe_finish()
    end)
    run_json({ 'cmux', 'rpc', 'surface.list', params }, function(s, serr)
      if serr then
        settle('surface.list: ' .. serr)
        return
      end
      surfaces_res = s
      maybe_finish()
    end)
  end)
end

function cmux.spawn_and_paste(git_root, ref, cb)
  local cmd = {
    'cmux-spawn',
    '--split=right',
    '--dir',
    git_root,
    '--',
    'claude',
    '--dangerously-skip-permissions',
  }
  run_json(cmd, function(res, err)
    if err then
      cb('cmux-spawn: ' .. err)
      return
    end
    if res.status ~= 'ok' or not res.surface_id then
      cb('cmux-spawn: ' .. (res.message or res.status or 'unknown error'))
      return
    end
    cmux.deliver(res.surface_id, ref, cb)
  end)
end

function cmux.send(force_new)
  local refdata, rerr = cmux.build_ref()
  vim.api.nvim_input '<Esc>'
  if rerr then
    notify_err(rerr)
    return
  end

  local function done(err)
    if err then
      notify_err(err)
    else
      notify_info('sent ' .. refdata.ref)
    end
  end

  if force_new then
    cmux.spawn_and_paste(refdata.git_root, refdata.ref, done)
    return
  end

  cmux.find_target(function(target, ferr)
    if ferr then
      notify_err(ferr)
      return
    end
    if target.surface then
      cmux.deliver(target.surface, refdata.ref, done)
    else
      cmux.spawn_and_paste(refdata.git_root, refdata.ref, done)
    end
  end)
end

vim.keymap.set('v', '<leader>cc', function()
  cmux.send(false)
end, { desc = 'Send selection ref to AI sibling pane / auto-spawn Claude' })
vim.keymap.set('v', '<leader>cC', function()
  cmux.send(true)
end, { desc = 'Send selection ref (force new Claude cmux pane)' })
