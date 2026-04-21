cmake_minimum_required(VERSION 3.18)

project(cuda_playground LANGUAGES CXX CUDA)

set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

set(CMAKE_CUDA_STANDARD 20)
set(CMAKE_CUDA_STANDARD_REQUIRED ON)
set(CMAKE_CUDA_EXTENSIONS OFF)

add_executable(cuda_hello)

target_sources(cuda_hello PRIVATE
	src/main.cpp
	src/hello_cuda.cu)

target_include_directories(cuda_hello PRIVATE
    inc
    ${CMAKE_CUDA_TOOLKIT_INCLUDE_DIRECTORIES})
