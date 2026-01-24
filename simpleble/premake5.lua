-- SimpleBLE

require("premake", ">=5.0.0-beta6")

require("./premake/gen-export-header")
require("./premake/parse-version")

GenerateExportHeader("simpleble", "export/simpleble/export.h")
ParseVersion("SIMPLEBLE", "../VERSION")

project "simpleble"
  kind "StaticLib"
  language "C++"
  cdialect "C11"
  cppdialect "C++20"
  staticruntime "On"
  systemversion "latest"

  targetdir ("%{wks.location}/bin/" .. outputdir .. "/%{prj.name}")
  objdir ("%{wks.location}/build/" .. outputdir .. "/%{prj.name}")

  defines {
    --"SIMPLEBLE_VERSION_MAJOR=\""  .. SIMPLEBLE_VERSION_MAJOR  .. "\"",
    --"SIMPLEBLE_VERSION_MINOR=\""  .. SIMPLEBLE_VERSION_MINOR  .. "\"",
    --"SIMPLEBLE_VERSION_PATCH=\""  .. SIMPLEBLE_VERSION_PATCH  .. "\"",
    --"SIMPLEBLE_VERSION_FLAVOR=\"" .. SIMPLEBLE_VERSION_FLAVOR .. "\"",
    --"SIMPLEBLE_VERSION_BASE=\""   .. SIMPLEBLE_VERSION_BASE   .. "\"",
    "SIMPLEBLE_VERSION=\"" .. SIMPLEBLE_VERSION .. "\"",

    "SIMPLEBLE_BACKEND_IOS=false",
    "SIMPLEBLE_BACKEND_PLAIN=false",
    "SIMPLEBLE_BACKEND_ANDROID=false",
  }

  uses {
    "kvn"
  }

  includedirs {
    "./src",
    "./include",
    "./src/builders",
    "./src/external",
    "./src/backends/common",
    "./src/backends/dongl",
    "./src/frontends/safe",
  }

  files {
    "premake5.lua",

    "./src/**.h",
    "./src/**.hpp",
    
    "./include/**.h",
    "./include/**.hpp",
    
    "./export/simpleble/export.h",
    
    "./src/frontends/base/Advanced.cpp",
    "./src/frontends/base/Adapter.cpp",
    "./src/frontends/base/Peripheral.cpp",
    "./src/frontends/base/Service.cpp",
    "./src/frontends/base/Descriptor.cpp",
    "./src/frontends/base/Backend.cpp",
    "./src/frontends/base/Characteristic.cpp",
    
    "./src/backends/common/AdapterBase.cpp",
    "./src/backends/common/ServiceBase.cpp",
    "./src/backends/common/CharacteristicBase.cpp",
    "./src/backends/common/DescriptorBase.cpp",
    
    "./src/Config.cpp",
    "./src/Exceptions.cpp",
    "./src/Utils.cpp",
    "./src/Logging.cpp",
    
    "./src/frontends/safe/AdapterSafe.cpp",
    "./src/frontends/safe/PeripheralSafe.cpp",

    -- DONGL
    "./src/backends/dongl/usb/UsbHelper.cpp",

    "./src/backends/dongl/BackendDongl.cpp",
    "./src/backends/dongl/AdapterDongl.cpp",
    "./src/backends/dongl/PeripheralDongl.cpp",

    "./src/backends/dongl/serial/Protocol.cpp",
    "./src/backends/dongl/serial/ProtocolBase.cpp",
    "./src/backends/dongl/serial/Wire.cpp",

    "./src/backends/dongl/protocol/d2h.pb.c",
    "./src/backends/dongl/protocol/h2d.pb.c",
    "./src/backends/dongl/protocol/basic.pb.c",
    "./src/backends/dongl/protocol/simpleble.pb.c",
  }

  -- Filters

  filter "system:linux"
    pic "On"
    defines {
      "SIMPLEBLE_BACKEND_LINUX=true",
      "SIMPLEBLE_BACKEND_MACOS=false",
      "SIMPLEBLE_BACKEND_WINDOWS=false"
    }
    -- TODO: Implement linux-specific build
    files {
      "./src/backends/dongl/usb/UsbHelperLinux.cpp"
    }

  filter "system:macosx"
    pic "On"
    defines {
      "SIMPLEBLE_BACKEND_LINUX=false",
      "SIMPLEBLE_BACKEND_MACOS=true",
      "SIMPLEBLE_BACKEND_WINDOWS=false"
    }
    -- TODO: Implement OSX-specific build
    files {
      "./src/backends/dongl/usb/UsbHelperApple.cpp"
    }

  filter "system:windows"
    defines {
      "SIMPLEBLE_BACKEND_LINUX=false",
      "SIMPLEBLE_BACKEND_MACOS=false",
      "SIMPLEBLE_BACKEND_WINDOWS=true",

      "_WIN32_WINNT=0x0A00",
      "_USE_MATH_DEFINES",
      "_CRT_SECURE_NO_WARNINGS"
    }
    callingconvention("Cdecl")
    exceptionhandling("Default")
    fatalwarnings("All")
    warnings("Default")
    disablewarnings {
      "4267", -- conversion from 'size_t' to 'pb_size_t', possible loss of data
      "4101", -- unreferenced local variable
    }
    files {
      -- platform specific DONGL
      "./src/backends/dongl/usb/UsbHelperWindows.cpp",

      -- platform specific backend
      "./src/backends/windows/PeripheralWindows.cpp",
      "./src/backends/windows/AdapterWindows.cpp",
      "./src/backends/windows/BackendWinRT.cpp",
      "./src/backends/windows/MtaManager.cpp",
      "./src/backends/windows/Utils.cpp",
    }

  filter "configurations:Debug"
    runtime "Debug"
    symbols "On"

  filter "configurations:Release"
    runtime "Release"
    optimize "On"

  filter {}

  -- Usage definitions

  filter "system:linux"
    usage "utf-8"
    usage ""

  filter "system:macosx"
    usage "utf-8"
    usage ""

  filter "system:windows"
    -- Add unicode support
    usage "utf-8"
      buildoptions {
        "/utf-8",
        "/Zc:char8_t-"
      }
    usage ""

  filter {}
  usage "PUBLIC"
    uses "utf-8"
    includedirs {
      "./include/",
      "./export/"
    }

  usage "PRIVATE"
    uses { "kvn", "fmt", "nanopb" }

  usage "INTERFACE"
    links { "simpleble" }
    uses  { "kvn" }

  usage ""

group "Dependencies"
  include("../dependencies/dependencies.lua")
