cmake_minimum_required(VERSION 3.28.1)
project(CrystalOS LANGUAGES C ASM)

set(CMAKE_C_STANDARD 17)
set(CMAKE_C_COMPILER clang)
set(CMAKE_ASM_COMPILER clang)

#set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR})
include_directories(SYSTEM ${PROJECT_SOURCE_DIR}/include)

add_executable(kernel) # ÄÚºËÄ¿±ê

add_subdirectory(src)