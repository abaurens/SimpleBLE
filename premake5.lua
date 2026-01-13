-- SimpleBLE projects

group ""
include("./simpleble/premake5.lua") -- native C++ binding

-- SimpleCBLE  -> Pure C binding
-- SimpleBluez -> BlueZ binding (BlueZ is the linux standard API for bluetooth)
-- SimpleDBus  -> Linux only binding that doesn't depend on BlueZ ?

-- SimplePyBLE    -> Python binding
-- SimpleRsBLE    -> Rust binding
-- SimpleDroidBLE -> Android Binding
-- SimpleDroidBridge
-- simpleJavaBLE  -> Java binding
