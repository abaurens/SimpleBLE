function GenerateExportHeader(name, path)
  local s = [[
#ifndef $NAME$_EXPORT_H
#define $NAME$_EXPORT_H

#ifdef $NAME$_STATIC_DEFINE
#  define $NAME$_EXPORT
#  define $NAME$_NO_EXPORT
#else
#  ifndef $NAME$_EXPORT
#    ifdef $name$_EXPORTS
        /* We are building this library */
#      define $NAME$_EXPORT 
#    else
        /* We are using this library */
#      define $NAME$_EXPORT 
#    endif
#  endif

#  ifndef $NAME$_NO_EXPORT
#    define $NAME$_NO_EXPORT 
#  endif
#endif

#ifndef $NAME$_DEPRECATED
#  define $NAME$_DEPRECATED __declspec(deprecated)
#endif

#ifndef $NAME$_DEPRECATED_EXPORT
#  define $NAME$_DEPRECATED_EXPORT $NAME$_EXPORT $NAME$_DEPRECATED
#endif

#ifndef $NAME$_DEPRECATED_NO_EXPORT
#  define $NAME$_DEPRECATED_NO_EXPORT $NAME$_NO_EXPORT $NAME$_DEPRECATED
#endif

#if 0 /* DEFINE_NO_DEPRECATED */
#  ifndef $NAME$_NO_DEPRECATED
#    define $NAME$_NO_DEPRECATED
#  endif
#endif

#endif /* $NAME$_EXPORT_H */

  ]]

  UC_NAME = string.upper(name)
  s = string.gsub(s, "%$NAME%$", UC_NAME)
  s = string.gsub(s, "%$name%$", name)
  file = io.open(path, "w+")
  file:write(s)
  file:close()
end
