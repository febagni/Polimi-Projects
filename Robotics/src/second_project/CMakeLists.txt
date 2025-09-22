cmake_minimum_required(VERSION 3.15)
project(second_project)

add_compile_options(-std=c++17)

find_package(catkin REQUIRED COMPONENTS
  nav_msgs
  roscpp
  geometry_msgs
  tf
  move_base
  std_msgs
  actionlib
)

catkin_package()

include_directories(
  ${catkin_INCLUDE_DIRS}
)

add_executable(tf_publisher
  src/tf_publisher.cpp
)
add_dependencies(tf_publisher ${${PROJECT_NAME}_EXPORTED_TARGETS} ${catkin_EXPORTED_TARGETS})

target_link_libraries(tf_publisher
  ${catkin_LIBRARIES}
)

add_executable(navigation
  src/navigation.cpp
)
add_dependencies(navigation ${${PROJECT_NAME}_EXPORTED_TARGETS} ${catkin_EXPORTED_TARGETS})

target_link_libraries(navigation
  ${catkin_LIBRARIES}
)
