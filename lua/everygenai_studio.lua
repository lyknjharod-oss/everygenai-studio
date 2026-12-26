local M = {}

M.ENGINES = {
  ["veo-3-1"] = { ratios = { "16:9", "9:16" }, max_sec = 8, max_refs = 3 },
  ["seedance-2-0"] = { ratios = { "16:9", "9:16", "1:1" }, max_sec = 10, max_refs = 4 },
  ["kling-3-0"] = { ratios = { "16:9", "9:16", "1:1" }, max_sec = 10, max_refs = 2 },
  ["gpt-image-2"] = { ratios = { "1:1", "16:9", "9:16", "4:3", "3:4" }, max_sec = 0, max_refs = 4 },
}

function M.next_backoff_ms(attempt, base_ms, max_ms)
  base_ms = base_ms or 1200
  max_ms = max_ms or 15000
  local raw = math.floor(base_ms * (1.6 ^ attempt))
  if raw > max_ms then return max_ms end
  return raw
end

return M
