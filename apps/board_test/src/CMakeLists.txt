# Copyright (C) 2023 - 2024 Advanced Micro Devices, Inc.  All rights reserved.
# SPDX-License-Identifier: MIT
cmake_minimum_required(VERSION 3.15)

include(${CMAKE_CURRENT_SOURCE_DIR}/Board_TestExample.cmake)
set(APP_NAME Board_Test)
project(${APP_NAME})

find_package(common)
include(${CMAKE_SOURCE_DIR}/Board_Test.cmake NO_POLICY_SCOPE)
include(${CMAKE_CURRENT_SOURCE_DIR}/UserConfig.cmake)

get_filename_component(REPOSITORY_ROOT "${CMAKE_CURRENT_SOURCE_DIR}/../../.." ABSOLUTE)
set(SI5344_REGISTER_IMAGE "${REPOSITORY_ROOT}/Docs/Si5344-RevD-VP1202-Registers.txt")
set(SI5344_GENERATOR "${REPOSITORY_ROOT}/scripts/generate_si5344_header.py")
set(SI5344_REGISTER_HEADER "${CMAKE_BINARY_DIR}/include/si5344_registers.h")

find_package(Python3 REQUIRED COMPONENTS Interpreter)
file(MAKE_DIRECTORY "${CMAKE_BINARY_DIR}/include")
set_property(DIRECTORY APPEND PROPERTY CMAKE_CONFIGURE_DEPENDS
    "${SI5344_REGISTER_IMAGE}"
    "${SI5344_GENERATOR}"
)
execute_process(
    COMMAND "${Python3_EXECUTABLE}" "${SI5344_GENERATOR}"
            "${SI5344_REGISTER_IMAGE}" "${SI5344_REGISTER_HEADER}"
    RESULT_VARIABLE SI5344_GENERATOR_RESULT
    ERROR_VARIABLE SI5344_GENERATOR_ERROR
)
if(NOT "${SI5344_GENERATOR_RESULT}" STREQUAL "0")
    message(FATAL_ERROR "Failed to generate Si5344 register header: ${SI5344_GENERATOR_ERROR}")
endif()

enable_language(C ASM)
collect(PROJECT_LIB_DEPS xilstandalone;xiltimer;lwip220)



collect(PROJECT_LIB_DEPS xil)
collect(PROJECT_LIB_DEPS xiltimer)
collect(PROJECT_LIB_DEPS lwip220)
collect(PROJECT_LIB_DEPS gcc)
collect(PROJECT_LIB_DEPS c)
collector_list (_deps PROJECT_LIB_DEPS)
list (APPEND _deps ${USER_LINK_LIBRARIES})

if (CMAKE_EXPORT_COMPILE_COMMANDS AND
    (NOT ${YOCTO}))
    set(CMAKE_CXX_STANDARD_INCLUDE_DIRECTORIES ${CMAKE_CXX_IMPLICIT_INCLUDE_DIRECTORIES})
    set(CMAKE_C_STANDARD_INCLUDE_DIRECTORIES ${CMAKE_C_IMPLICIT_INCLUDE_DIRECTORIES})
endif()
list (APPEND _sources ${USER_COMPILE_SOURCES})
linker_gen("${CMAKE_CURRENT_SOURCE_DIR}/linker_files/")
string(APPEND CMAKE_C_FLAGS ${USER_COMPILE_OPTIONS})
string(APPEND CMAKE_CXX_FLAGS ${USER_COMPILE_OPTIONS})
string(APPEND CMAKE_C_LINK_FLAGS ${USER_LINK_OPTIONS})
string(APPEND CMAKE_CXX_LINK_FLAGS ${USER_LINK_OPTIONS})
add_dependency_on_bsp(_sources)
add_executable(${APP_NAME}.elf ${_sources})
set_target_properties(${APP_NAME}.elf PROPERTIES LINK_DEPENDS ${USER_LINKER_SCRIPT})
target_link_libraries(${APP_NAME}.elf -Wl,-T -Wl,\"${USER_LINKER_SCRIPT}\" -L\"${CMAKE_SOURCE_DIR}/\" -L\"${CMAKE_LIBRARY_PATH}/\" -L\"${USER_LINK_DIRECTORIES}/\" -Wl,--start-group,-l${_deps} -Wl,--end-group)
target_compile_definitions(${APP_NAME}.elf PUBLIC ${USER_COMPILE_DEFINITIONS})
print_elf_size(CMAKE_SIZE ${APP_NAME})
target_include_directories(${APP_NAME}.elf PUBLIC "${CMAKE_BINARY_DIR}/include")
if (NOT ${YOCTO})
   set (INCLUDE_DIRS
       "${CMAKE_INCLUDE_PATH}/include/"
       "${CMAKE_BINARY_DIR}/include")
   target_include_directories(${APP_NAME}.elf PUBLIC ${INCLUDE_DIRS} ${USER_INCLUDE_DIRECTORIES})
endif()
