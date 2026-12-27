cmake_minimum_required(VERSION 3.20)

project(dsp LANGUAGES CXX)

get_filename_component(task_number "${TASK}" NAME)

file(GLOB_RECURSE task_sources "${CMAKE_CURRENT_SOURCE_DIR}/${TASK}.*.cpp")

find_package(GTest REQUIRED)

add_executable(${task_number} ${task_sources})

target_link_libraries(${task_number} PRIVATE GTest::gtest_main)
