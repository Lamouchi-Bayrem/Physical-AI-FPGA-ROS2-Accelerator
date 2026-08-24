#!/usr/bin/env python3
import rclpy
from rclpy.node import Node
from std_msgs.msg import String

class FpgaBridgeNode(Node):
    def __init__(self):
        super().__init__('fpga_bridge')
        self.publisher = self.create_publisher(String, 'fpga/status', 10)
        self.timer = self.create_timer(1.0, self.publish_status)

    def publish_status(self):
        msg = String()
        msg.data = 'FPGA bridge skeleton alive'
        self.publisher.publish(msg)

def main(args=None):
    rclpy.init(args=args)
    node = FpgaBridgeNode()
    rclpy.spin(node)
    node.destroy_node()
    rclpy.shutdown()
