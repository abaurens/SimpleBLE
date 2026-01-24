-- FMT

project "fmt"
  kind "None"
  language "C++"
  cppdialect "C++17"
  systemversion "latest"

  targetdir ("%{wks.location}/bin/" .. outputdir .. "/%{prj.name}")
  objdir ("%{wks.location}/build/" .. outputdir .. "/%{prj.name}")

  files {
    "./fmt.lua",

    "include/fmt/os.h",
    "include/fmt/std.h",
    "include/fmt/args.h",
    "include/fmt/base.h",
    "include/fmt/core.h",
    "include/fmt/xchar.h",
    "include/fmt/color.h",
    "include/fmt/printf.h",
    "include/fmt/ranges.h",
    "include/fmt/format.h",
    "include/fmt/chrono.h",
    "include/fmt/ostream.h",
    "include/fmt/compile.h",
    "include/fmt/format-inl.h",
  }

  usage "PUBLIC"
    includedirs { "./include" }
    defines {
      "FMT_HEADER_ONLY"
    }

  usage ""
