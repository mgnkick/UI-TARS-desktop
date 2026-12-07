cmake_minimum_required(VERSION 3.24)
project(FreedomRemoteAssistant VERSION 0.1.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

include(CTest)

add_library(fra_core
    src/core/session_state.cpp
)
target_include_directories(fra_core PUBLIC include)

if(MSVC)
    target_compile_options(fra_core PRIVATE /W4 /permissive-)
else()
    target_compile_options(fra_core PRIVATE -Wall -Wextra -Wpedantic)
endif()

add_executable(fra-client apps/client/main.cpp)
target_link_libraries(fra-client PRIVATE fra_core)

add_executable(fra-host apps/host/main.cpp)
target_link_libraries(fra-host PRIVATE fra_core)

add_executable(fra-server apps/server/main.cpp)
target_link_libraries(fra-server PRIVATE fra_core)

if(BUILD_TESTING)
    add_executable(fra-core-tests tests/core_tests.cpp)
    target_link_libraries(fra-core-tests PRIVATE fra_core)
    add_test(NAME fra-core-tests COMMAND fra-core-tests)
endif()
