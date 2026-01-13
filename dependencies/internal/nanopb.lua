-- NANOPB

project "nanopb"
  kind "StaticLib"
  language "C++"
  cppdialect "C++17"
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

  usage "PUBLIC"
    includedirs { "./include" }

  usage "INTERFACE"
    links { "nanopb" }
    --includedirs { "./include" }
