cmake_minimum_required(VERSION 3.10)
project(hello-world)
add_executable(hello-world hello-world.c)
install(TARGETS hello-world RUNTIME DESTINATION bin)
