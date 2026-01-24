-- KVN

project "kvn"
  kind "None"
  language "C++"
  cppdialect "C++17"
  systemversion "latest"

  targetdir ("%{wks.location}/bin/" .. outputdir .. "/%{prj.name}")
  objdir ("%{wks.location}/build/" .. outputdir .. "/%{prj.name}")

  files {
    "kvn.lua",

    "kvn/logfwd.hpp",
    "kvn/kvn_bytearray.h",
    "kvn/kvn_safe_callback.h",
  }

  usage "INTERFACE"
    includedirs { "./" }

  usage ""
