-- geo.lua
-- Adds schema.org/Article JSON-LD structured data to the <head> of HTML pages
-- that carry metadata (title, date, author). Improves search-engine and
-- AI-assistant understanding of our content (GEO/AEO).
-- Fails silently: structured data must never break a build.

local SITE_URL = "https://we-data.ch/"
local OUT_DIR = "docs"

local function stringify(v)
  if v == nil then return nil end
  local ok, res = pcall(function() return pandoc.utils.stringify(v) end)
  if ok then return res end
  return tostring(v)
end

local function json_escape(s)
  s = tostring(s or "")
  s = s:gsub("\\", "\\\\"):gsub('"', '\\"'):gsub("\n", "\\n"):gsub("\r", "")
  s = s:gsub("%c", "")
  return s
end

local function page_url(outfile)
  local p = (outfile or ""):gsub("\\", "/")
  -- keep only the part after the output directory (docs/...)
  local i = p:find(OUT_DIR .. "/", 1, true)
  if i then
    p = p:sub(i + #OUT_DIR + 1)
  end
  if p == "" then p = "index.html" end
  return SITE_URL .. p
end

GEO_INJECTED = GEO_INJECTED or false

function Pandoc(doc)
  if GEO_INJECTED then return doc end
  local ok = pcall(function()
    if quarto.doc == nil or quarto.doc.is_format == nil then return end
    local is_html = false
    for _, f in ipairs({"html", "html-js", "html4", "html5"}) do
      if quarto.doc.is_format(f) then is_html = true end
    end
    if not is_html then return end

    local meta = doc.meta
    local title = stringify(meta.title)
    if title == nil or title == "" then return end

    local description = stringify(meta.description)
    local date = stringify(meta["date"])
    local author = stringify(meta.author)
    local image = stringify(meta.image)

    local outfile = nil
    if quarto.doc.output_file ~= nil then
      outfile = tostring(quarto.doc.output_file)
    end
    local url = page_url(outfile)

    local image_url = nil
    if image ~= nil and image ~= "" then
      if image:match("^https?://") then
        image_url = image
      else
        local page_dir = url:match("^(.*/)")
        image_url = (page_dir or SITE_URL) .. image
      end
    end

    local parts = {}
    parts[#parts + 1] = '"@context": "https://schema.org"'
    parts[#parts + 1] = '"@type": "Article"'
    parts[#parts + 1] = '"headline": "' .. json_escape(title) .. '"'
    if description then
      parts[#parts + 1] = '"description": "' .. json_escape(description) .. '"'
    end
    if date then
      parts[#parts + 1] = '"datePublished": "' .. json_escape(date) .. '"'
    end
    if image_url then
      parts[#parts + 1] = '"image": "' .. json_escape(image_url) .. '"'
    end
    parts[#parts + 1] = '"url": "' .. json_escape(url) .. '"'
    if author and author ~= "" then
      parts[#parts + 1] = '"author": { "@type": "Person", "name": "'
        .. json_escape(author) .. '" }'
    end
    parts[#parts + 1] = '"publisher": { "@type": "Organization", "name": "WeData", "url": "'
      .. SITE_URL .. '" }'

    local json = "{\n  " .. table.concat(parts, ",\n  ") .. "\n}"
    quarto.doc.include_text("in-header",
      '<script type="application/ld+json">\n' .. json .. '\n</script>\n')
    GEO_INJECTED = true
  end)
  if not ok then
    -- never break the build over structured data
    return doc
  end
  return doc
end
