cmake_minimum_required(VERSION 3.20)
project(Avventura1 CXX)
set(APP_VERSION "0.2.0-beta" CACHE STRING "Versione mostrata nel launcher")
add_compile_definitions(APP_VERSION="${APP_VERSION}")

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
if(NOT CMAKE_BUILD_TYPE)
  set(CMAKE_BUILD_TYPE Release)
endif()

if(EXISTS ${CMAKE_SOURCE_DIR}/src/launcher.cpp)
find_package(SDL3 REQUIRED CONFIG COMPONENTS SDL3-static)
add_executable(avventura1 WIN32
  src/main.cpp
  src/tap.cpp
  src/vm.cpp
  src/screen.cpp
  src/ui.cpp
  src/launcher.cpp
  src/choices.cpp
  src/sid.cpp
  src/music.cpp
  src/panel.cpp
)
target_include_directories(avventura1 PRIVATE src)
target_link_libraries(avventura1 PRIVATE SDL3::SDL3-static)
if(MINGW)
  target_link_options(avventura1 PRIVATE -static -static-libgcc -static-libstdc++)
elseif(UNIX AND NOT APPLE)
  # Linux: C++ incluso nell'eseguibile; X11, Wayland e audio li carica SDL all'avvio
  target_link_options(avventura1 PRIVATE -static-libgcc -static-libstdc++)
endif()
# la mod compilata va accanto all'eseguibile (mods/): ricopiata a ogni build
add_custom_target(copia_mod ALL
  COMMAND ${CMAKE_COMMAND} -E make_directory $<TARGET_FILE_DIR:avventura1>/mods
  COMMAND ${CMAKE_COMMAND} -E copy_if_different ${CMAKE_CURRENT_SOURCE_DIR}/../mods/espansione.avm $<TARGET_FILE_DIR:avventura1>/mods/espansione.avm)
endif()

# test senza finestra: esegue la VM e stampa lo schermo come testo
add_executable(vmtest src/vmtest.cpp src/tap.cpp src/vm.cpp src/screen.cpp src/choices.cpp)
target_include_directories(vmtest PRIVATE src)
if(MINGW)
  target_link_options(vmtest PRIVATE -static -static-libgcc -static-libstdc++)
endif()
