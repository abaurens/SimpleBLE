-- SimpleJNI

project "simplejni"
  kind "StaticLib"
  language "C++"
  cppdialect "C++17"
  systemversion "latest"

  targetdir ("%{wks.location}/bin/" .. outputdir .. "/%{prj.name}")
  objdir ("%{wks.location}/build/" .. outputdir .. "/%{prj.name}")

  files {
    "./simplejni.lua",

    "./include/simplejni/References.hpp",
    "./include/simplejni/Registry.hpp",
    "./include/simplejni/Common.hpp",
    "./include/simplejni/VM.hpp",

    "./src/simplejni/Common.cpp"
  }

  usage "PUBLIC"
    uses { "kvn" }
    includedirs { "./include" }

  usage "INTERFACE"
    links { "simplejni" }
