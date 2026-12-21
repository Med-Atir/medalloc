cmake_minimum_required(VERSION 4.3)
project(medalloc C)

set(CMAKE_C_STANDARD 11)

include_directories(include)

add_executable(medalloc
        include/internal.h
        include/medalloc.h
        src/allocator.c
        src/compact.c
        src/leak.c
        src/map.c
        src/policies.c
        tests/test_basic.c
        tests/test_compact.c
        tests/test_errors.c
        tests/test_integrity.c
        tests/test_leak.c
        tests/test_policies.c)
