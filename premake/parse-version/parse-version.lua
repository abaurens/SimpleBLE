function ParseVersion(projectName, versionFile)
  local file = io.open(versionFile, "r")

  if not file then
    print("Fatal error: Unreachable file '" .. versionFile .. "'")
    os.exit(1)
  end

  local versionString = file:read("*a") -- *a or *all reads the whole file
  versionString = string.gsub(versionString, "%s+", "")

  file:close()

  local major, minor, patch = string.match(versionString, "^(%d+).(%d+).(%d+)")
  local trail = string.match(versionString, "-[a-zA-Z0-9]$")

  if trail == nil then
    trail = ""
  end

  if major == nul or minor == nil or patch == nil then
    print("Fatal error: Unable to parse version from '" .. versionFile .. "'")
    os.exit(1)
  end

  if not flavor == nil then
    flavor = string.sub(trail, 2)
  else
    flavor = ""
  end
  
  local version_base = major .. "." .. minor .. "." .. patch
  local version = version_base .. trail

  -- Save the parsed versions as global variables
  _G[projectName .. "_VERSION_MAJOR"]  = major
  _G[projectName .. "_VERSION_MINOR"]  = minor
  _G[projectName .. "_VERSION_PATCH"]  = patch
  _G[projectName .. "_VERSION_FLAVOR"] = flavor
  _G[projectName .. "_VERSION"]        = version
  _G[projectName .. "_VERSION_BASE"]   = version_base
end
