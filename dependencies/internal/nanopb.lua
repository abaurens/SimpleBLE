-- NANOPB

project "nanopb"
  kind "StaticLib"
  language "C++"
  cppdialect "C++17"
  staticruntime "On"
  systemversion "latest"

  targetdir ("%{wks.location}/bin/" .. outputdir .. "/%{prj.name}")
  objdir ("%{wks.location}/build/" .. outputdir .. "/%{prj.name}")

  includedirs {
    "./include"
  }

  files {
    "./nanopb.lua",

    "./include/nanopb/pb.h",
    "./include/nanopb/pb_common.h",
    "./include/nanopb/pb_decode.h",
    "./include/nanopb/pb_encode.h",

    "./src/nanopb/pb_common.c",
    "./src/nanopb/pb_decode.c",
    "./src/nanopb/pb_encode.c"
  }

  filter "configurations:Debug"
    runtime "Debug"
    symbols "On"

  filter "configurations:Release"
    runtime "Release"
    optimize "On"

  usage "PUBLIC"
    includedirs { "./include" }

  usage "INTERFACE"
    links { "nanopb" }
    --includedirs { "./include" }

  usage ""
