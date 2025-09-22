#include "ros/ros.h"
#include "geometry_msgs/Quaternion.h"
#include "nav_msgs/Odometry.h"
#include "tf/transform_broadcaster.h"


void odometryCallback(const nav_msgs::Odometry::ConstPtr& odom)
{
  static tf::TransformBroadcaster br;
  tf::Transform transform;
  transform.setOrigin(tf::Vector3(odom->pose.pose.position.x, odom->pose.pose.position.y, 0.0));
  tf::Quaternion q(odom->pose.pose.orientation.x, odom->pose.pose.orientation.y,
                   odom->pose.pose.orientation.z, odom->pose.pose.orientation.w);
  transform.setRotation(q);
  br.sendTransform(tf::StampedTransform(transform, ros::Time::now(), "odom", "base_link"));
}

int main(int argc, char** argv)
{
  ros::init(argc, argv, "tf_publisher");
  ros::NodeHandle nh;
  
  ros::Subscriber sub = nh.subscribe<nav_msgs::Odometry>("/t265/odom", 10, odometryCallback);
  
  ros::spin();
  
  return 0;
}
