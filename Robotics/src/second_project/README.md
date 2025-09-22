# Second project

The employed node/plugins are:

For mapping it was used slam_toolbox (async_slam_toolbox_node) and the map server (map saver) to save the maps was run manually. Moreover, to perform the conversion of the 3D scan into a 2D scan, it was used the node pointcloud_to_laserscan.

For navigation, it was used move_base with amcl, global_costmap, local_costmap, teb local planner for local planning and "global_planner/GlobalPlanner" for global planning.Furthermore, stage simulation and the map server were used to set the simulation for the localization and navigation parts of the project.

At last, it was used in both a node to publish static tf (static_transform_publisher node from the package tf2_ros) and we are running rviz to visualization purposes.