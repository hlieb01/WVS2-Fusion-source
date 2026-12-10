cmake_minimum_required(VERSION 3.20)
project(wvs2_native LANGUAGES CXX)

add_library(wvs2_native STATIC src/bridge.cpp)
target_include_directories(wvs2_native PUBLIC include)
target_compile_features(wvs2_native PUBLIC cxx_std_17)
