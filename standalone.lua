-- SimpleBLE

require("premake", ">=5.0.0-beta6")
require("premake/workspace-files")

workspace "SimpleBLE"
  architecture "x64"
  startproject "Tests"

  configurations {
    "Release",
    "Debug"
  }

  outputdir = "%{cfg.buildcfg}-%{cfg.system}-%{cfg.architecture}"

  workspace_files {
    "premake5.lua",
    "standalone.lua",
    "dependencies/dependencies.lua",
    ".gitignore",
    ".editorconfig",
  }

group ""
  include("premake5.lua")

group "Tests"

group "Examples"
  --include("example/premake5.lua")
