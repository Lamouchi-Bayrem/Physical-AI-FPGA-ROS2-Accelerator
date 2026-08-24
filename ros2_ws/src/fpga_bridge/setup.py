from setuptools import setup
package_name = 'fpga_bridge'
setup(name=package_name, version='0.1.0', packages=[package_name],
 data_files=[('share/ament_index/resource_index/packages',['resource/'+package_name]),('share/'+package_name,['package.xml'])],
 install_requires=['setuptools'], zip_safe=True, maintainer='Lamouchi Med Bayrem', maintainer_email='maintainer@example.com',
 description='ROS 2 skeleton bridge for the FPGA accelerator.', license='MIT',
 entry_points={'console_scripts':['fpga_bridge_node = fpga_bridge.fpga_bridge_node:main']})
