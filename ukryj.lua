function CodeBlock(el)
  local text = el.text:gsub("\r\n", "\n")
  local lines = {}
  local hiding = false
  local count = 0
  local indent = ""

  for line in (text .. "\n"):gmatch("(.-)\n") do
    local start_indent = line:match("^(%s*)#%s*hide%-start")
    if start_indent then
      hiding = true
      count = 0
      indent = start_indent
    elseif line:match("^%s*#%s*hide%-end") then
      if hiding then
        table.insert(lines, indent .. "# " .. count .. " lines hidden")
        hiding = false
      end
    elseif hiding then
      count = count + 1
    else
      table.insert(lines, line)
    end
  end

  if hiding then
    table.insert(lines, indent .. "# " .. count .. " lines hidden")
  end

  el.text = table.concat(lines, "\n")
  return el
end