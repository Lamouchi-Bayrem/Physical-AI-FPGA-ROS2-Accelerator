from launch import LaunchDescription
from launch_ros.actions import Node

def generate_launch_description():
    return LaunchDescription([Node(package='fpga_bridge', executable='fpga_bridge_node', output='screen')])
