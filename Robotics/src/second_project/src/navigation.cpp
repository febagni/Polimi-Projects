#include <ros/ros.h>
#include <move_base_msgs/MoveBaseAction.h>
#include <actionlib/client/simple_action_client.h>
#include <fstream>
#include <vector>
#include <string>
#include <sstream>
#include <tf/transform_listener.h>
#include <tf/transform_datatypes.h>

typedef actionlib::SimpleActionClient<move_base_msgs::MoveBaseAction> MoveBaseClient;

int main(int argc, char** argv){
  ros::init(argc, argv, "navigation");
  ros::NodeHandle nh;

   std::string csv_file;
   nh.param<std::string>("csv_file", csv_file, "");

  std::ifstream file(csv_file);
  if (!file) {
    ROS_ERROR_STREAM("Failed to open CSV file: " << csv_file);
    return 1;
  }

  std::string line;
  std::vector<move_base_msgs::MoveBaseGoal> goals;
  while (std::getline(file, line)) {
      std::istringstream iss(line);
      std::string token;

      move_base_msgs::MoveBaseGoal goal;
      geometry_msgs::PoseStamped& pose = goal.target_pose;

      goal.target_pose.header.frame_id = "map";
      goal.target_pose.header.stamp = ros::Time::now();

      // Read pose1.x
      if (std::getline(iss, token, ',')) {
          pose.pose.position.x = std::stod(token);
      }

      // Read pose1.y
      if (std::getline(iss, token, ',')) {
          pose.pose.position.y = std::stod(token);
      }

      // Read heading1
      if (std::getline(iss, token, ',')) {
          double yaw = std::stod(token);
          tf::Quaternion q;
          q.setRPY(0, 0, yaw);
          pose.pose.orientation.x = q.getX();
          pose.pose.orientation.y = q.getY();
          pose.pose.orientation.z = q.getZ();
          pose.pose.orientation.w = q.getW();
      }

      goals.push_back(goal);
  }


  //tell the action client that we want to spin a thread by default
  MoveBaseClient ac("move_base", true);

  //wait for the action server to come up
  while(!ac.waitForServer(ros::Duration(5.0))){
    ROS_INFO("Waiting for the move_base action server to come up");
  }

  ROS_INFO("move_base action server is active.");

  for (const auto& goal : goals) {
      ROS_INFO("Sending goal...");
      ac.sendGoal(goal);

      ac.waitForResult();

      if (ac.getState() == actionlib::SimpleClientGoalState::SUCCEEDED) {
          ROS_INFO("Goal reached!");
      } else {
          ROS_WARN_STREAM("Failed to reach the goal: " << ac.getState().toString());
      }
  }

  return 0;
}
