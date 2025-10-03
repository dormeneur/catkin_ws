# ROS Best Practices for Nuclear Surveyor Project

## Document Overview
This document outlines best practices, coding standards, and architectural patterns specifically for the Nuclear Facility Radiation Surveyor ROS project. Following these guidelines ensures code quality, maintainability, and system reliability.

---

## Table of Contents
1. [Package Structure](#1-package-structure)
2. [Naming Conventions](#2-naming-conventions)
3. [Node Design Patterns](#3-node-design-patterns)
4. [Message/Service/Action Design](#4-messageserviceaction-design)
5. [Launch File Organization](#5-launch-file-organization)
6. [Parameter Management](#6-parameter-management)
7. [Error Handling](#7-error-handling)
8. [Logging Best Practices](#8-logging-best-practices)
9. [Testing Guidelines](#9-testing-guidelines)
10. [Documentation Standards](#10-documentation-standards)
11. [Performance Optimization](#11-performance-optimization)
12. [Safety-Critical Considerations](#12-safety-critical-considerations)

---

## 1. Package Structure

### 1.1 Standard ROS Package Layout

```
nuclear_surveyor/
├── CMakeLists.txt              # Build configuration
├── package.xml                 # Package metadata
├── README.md                   # Quick start guide
├── action/                     # Action definitions
│   └── RadiationSurvey.action
├── msg/                        # Message definitions
│   ├── RadiationReading.msg
│   └── RobotHealth.msg
├── srv/                        # Service definitions
│   ├── SetSurveyArea.srv
│   └── EmergencyRecall.srv
├── scripts/                    # Python executable nodes
│   ├── radiation_sensor_node.py
│   ├── survey_controller_node.py
│   ├── health_monitor_node.py
│   ├── radiation_map_node.py
│   ├── teleop_keyboard_node.py
│   └── visualization_node.py
├── src/                        # C++ source files (if used)
│   └── nuclear_surveyor/
├── include/                    # C++ header files (if used)
│   └── nuclear_surveyor/
├── launch/                     # Launch files
│   ├── complete_system.launch
│   ├── gazebo_world.launch
│   ├── teleop.launch
│   └── visualization.launch
├── config/                     # Parameter files
│   ├── navigation_params.yaml
│   ├── survey_params.yaml
│   └── sensor_params.yaml
├── worlds/                     # Gazebo world files
│   └── nuclear_facility.world
├── urdf/                       # Robot descriptions
│   ├── turtlebot3_radiation.urdf
│   └── turtlebot3_radiation.xacro
├── meshes/                     # 3D models
│   └── radiation_sensor.dae
├── rviz/                       # RViz configurations
│   └── nuclear_surveyor.rviz
├── tests/                      # Unit and integration tests
│   ├── test_radiation_sensor.py
│   ├── test_survey_controller.py
│   └── test_health_monitor.py
├── docs/                       # Additional documentation
│   ├── architecture.md
│   └── user_guide.md
└── data/                       # Sample data or logs
    └── sample_survey.csv
```

### 1.2 Package Organization Principles

✅ **DO:**
- Separate concerns (one node = one responsibility)
- Keep launch files modular and composable
- Store parameters in YAML files, not hard-coded
- Use descriptive directory names

❌ **DON'T:**
- Mix Python and C++ in same node
- Hard-code paths or values
- Create monolithic "do everything" nodes
- Store generated files in version control

---

## 2. Naming Conventions

### 2.1 Package Names
- **Format:** `lowercase_with_underscores`
- **Example:** `nuclear_surveyor`
- **Avoid:** CamelCase, hyphens, special characters

### 2.2 Node Names
- **Format:** `descriptive_function_node`
- **Examples:**
  - `radiation_sensor_node`
  - `survey_controller_node`
  - `health_monitor_node`
- **Avoid:** Generic names like `node.py`, `main.py`

### 2.3 Topic Names
- **Format:** `/namespace/descriptive_name`
- **Examples:**
  - `/nuclear_surveyor/radiation_reading`
  - `/nuclear_surveyor/robot_health`
  - `/nuclear_surveyor/emergency_alert`
- **Use standard names for common topics:**
  - `/cmd_vel` (not `/velocity` or `/movement`)
  - `/scan` (not `/lidar` or `/laser`)
  - `/odom` (not `/odometry`)

### 2.4 Service Names
- **Format:** `/namespace/action_verb`
- **Examples:**
  - `/nuclear_surveyor/set_survey_area`
  - `/nuclear_surveyor/emergency_recall`
  - `/nuclear_surveyor/reset_exposure`

### 2.5 Action Names
- **Format:** `/namespace/goal_description`
- **Examples:**
  - `/nuclear_surveyor/radiation_survey`
  - `/nuclear_surveyor/navigate_to_waypoint`

### 2.6 Message/Service/Action Definitions
- **Format:** `PascalCase`
- **Examples:**
  - `RadiationReading.msg`
  - `SetSurveyArea.srv`
  - `RadiationSurvey.action`

### 2.7 Python Variables and Functions
- **Variables:** `snake_case`
  ```python
  current_dose_rate = 42.5
  total_exposure = 456.7
  ```
- **Functions:** `snake_case`
  ```python
  def calculate_radiation(x, y):
  def publish_health_status():
  ```
- **Classes:** `PascalCase`
  ```python
  class SurveyController:
  class HealthMonitor:
  ```
- **Constants:** `UPPER_CASE`
  ```python
  MAX_EXPOSURE = 1000.0
  SAFE_ZONE_THRESHOLD = 5.0
  ```

---

## 3. Node Design Patterns

### 3.1 Basic Node Structure Template

```python
#!/usr/bin/env python3
"""
Nuclear Surveyor - Radiation Sensor Node

This node simulates a Geiger counter, publishing radiation readings
based on the robot's position in the Gazebo world.

Author: Your Name
Date: October 3, 2025
"""

import rospy
import numpy as np
from geometry_msgs.msg import Point
from nav_msgs.msg import Odometry
from nuclear_surveyor.msg import RadiationReading

class RadiationSensorNode:
    """Simulates radiation sensor measurements based on robot position."""
    
    def __init__(self):
        """Initialize the radiation sensor node."""
        # Initialize node
        rospy.init_node('radiation_sensor_node', anonymous=False)
        
        # Load parameters
        self.pub_rate = rospy.get_param('~publish_rate', 10.0)
        self.sensor_noise = rospy.get_param('~sensor_noise', 0.1)
        self.hotspots = rospy.get_param('~hotspots', [])
        
        # State variables
        self.current_position = Point()
        self.cumulative_exposure = 0.0
        
        # Publishers
        self.radiation_pub = rospy.Publisher(
            '/nuclear_surveyor/radiation_reading',
            RadiationReading,
            queue_size=10
        )
        
        # Subscribers
        self.odom_sub = rospy.Subscriber(
            '/odom',
            Odometry,
            self.odom_callback,
            queue_size=10
        )
        
        # Timers
        self.pub_timer = rospy.Timer(
            rospy.Duration(1.0 / self.pub_rate),
            self.publish_radiation
        )
        
        rospy.loginfo("Radiation Sensor Node initialized")
    
    def odom_callback(self, msg):
        """Update current robot position from odometry."""
        self.current_position.x = msg.pose.pose.position.x
        self.current_position.y = msg.pose.pose.position.y
        self.current_position.z = msg.pose.pose.position.z
    
    def calculate_radiation(self, x, y):
        """
        Calculate radiation level at given position.
        
        Args:
            x (float): X coordinate in meters
            y (float): Y coordinate in meters
            
        Returns:
            float: Radiation dose rate in μSv/h
        """
        dose_rate = 0.5  # Background radiation
        
        # Add contributions from each hotspot
        for hotspot in self.hotspots:
            distance = np.sqrt(
                (x - hotspot['x'])**2 + 
                (y - hotspot['y'])**2
            )
            contribution = hotspot['intensity'] * np.exp(
                -(distance**2) / (2 * hotspot['radius']**2)
            )
            dose_rate += contribution
        
        # Add sensor noise
        noise = np.random.uniform(-self.sensor_noise, self.sensor_noise)
        dose_rate *= (1.0 + noise)
        
        return max(0.0, dose_rate)  # Ensure non-negative
    
    def classify_danger_level(self, dose_rate):
        """
        Classify danger level based on dose rate.
        
        Args:
            dose_rate (float): Current dose rate in μSv/h
            
        Returns:
            int: Danger level (0=safe, 1=caution, 2=danger, 3=critical)
        """
        if dose_rate < 5.0:
            return 0  # Safe
        elif dose_rate < 20.0:
            return 1  # Caution
        elif dose_rate < 100.0:
            return 2  # Danger
        else:
            return 3  # Critical
    
    def publish_radiation(self, event):
        """Timer callback to publish radiation readings."""
        # Calculate current radiation
        dose_rate = self.calculate_radiation(
            self.current_position.x,
            self.current_position.y
        )
        
        # Update cumulative exposure (integrate over time)
        dt = 1.0 / self.pub_rate
        self.cumulative_exposure += dose_rate * dt / 3600.0  # Convert to μSv
        
        # Create message
        msg = RadiationReading()
        msg.header.stamp = rospy.Time.now()
        msg.header.frame_id = "base_link"
        msg.location = self.current_position
        msg.dose_rate = dose_rate
        msg.cumulative_exposure = self.cumulative_exposure
        msg.danger_level = self.classify_danger_level(dose_rate)
        msg.zone_id = f"ZONE_{int(self.current_position.x)}_{int(self.current_position.y)}"
        
        # Publish
        self.radiation_pub.publish(msg)
    
    def shutdown_hook(self):
        """Clean shutdown procedure."""
        rospy.loginfo("Shutting down Radiation Sensor Node")
        self.pub_timer.shutdown()
    
    def run(self):
        """Main node loop."""
        rospy.on_shutdown(self.shutdown_hook)
        rospy.spin()

if __name__ == '__main__':
    try:
        node = RadiationSensorNode()
        node.run()
    except rospy.ROSInterruptException:
        pass
```

### 3.2 Node Design Principles

✅ **DO:**
- Use class-based structure for complex nodes
- Initialize node in `__init__`
- Load parameters early
- Register shutdown hook for cleanup
- Use `rospy.spin()` or `rospy.Rate()` loops
- Handle exceptions gracefully

❌ **DON'T:**
- Use global variables (encapsulate in class)
- Poll topics in tight loops (use callbacks)
- Block callbacks with heavy computation
- Ignore shutdown signals

### 3.3 Publisher/Subscriber Best Practices

**Publishers:**
```python
# Good: Descriptive topic name, appropriate queue size
self.health_pub = rospy.Publisher(
    '/nuclear_surveyor/robot_health',
    RobotHealth,
    queue_size=10
)

# Bad: Generic name, queue size too small
self.pub = rospy.Publisher('/health', RobotHealth, queue_size=1)
```

**Subscribers:**
```python
# Good: Clear callback name, appropriate queue size
self.scan_sub = rospy.Subscriber(
    '/scan',
    LaserScan,
    self.laser_scan_callback,
    queue_size=10
)

# Callback should be fast
def laser_scan_callback(self, msg):
    # Process quickly or queue for later
    self.latest_scan = msg
```

**Queue Sizes:**
- Fast sensors (10-100 Hz): `queue_size=10`
- Slow updates (1 Hz): `queue_size=1`
- Critical messages: Use larger queues to avoid drops

---

## 4. Message/Service/Action Design

### 4.1 Message Definition Best Practices

**Good Message Design:**
```msg
# RadiationReading.msg - Comprehensive radiation sensor data

# Standard header for timestamp and frame
Header header

# Location where measurement was taken
geometry_msgs/Point location

# Primary measurement
float32 dose_rate                 # μSv/h - Current radiation level

# Derived/computed values
float32 cumulative_exposure       # μSv - Total absorbed since mission start
uint8 danger_level                # Categorical classification

# Constants for danger_level
uint8 SAFE=0
uint8 CAUTION=1
uint8 DANGER=2
uint8 CRITICAL=3

# Contextual information
string zone_id                    # Identifies survey zone
```

**Message Design Principles:**

✅ **DO:**
- Include `Header` for timestamp/frame when applicable
- Use appropriate data types (float32 vs float64)
- Define constants for categorical values
- Add units in comments
- Group related fields logically

❌ **DON'T:**
- Use `string` for numeric data
- Omit units from comments
- Create overly nested structures
- Include redundant computed values (compute in subscriber)

### 4.2 Service Definition Best Practices

**Good Service Design:**
```srv
# SetSurveyArea.srv - Configure survey mission parameters

# Request - Input parameters
float32 min_x                     # Minimum X boundary (meters)
float32 max_x                     # Maximum X boundary (meters)
float32 min_y                     # Minimum Y boundary (meters)
float32 max_y                     # Maximum Y boundary (meters)
float32 grid_resolution           # Spacing between waypoints (meters)
float32 max_exposure_limit        # Safety threshold (μSv)

---

# Response - Result and feedback
bool success                      # True if parameters valid
int32 estimated_waypoints         # Number of survey points
float32 estimated_duration        # Estimated time (minutes)
string message                    # Status or error description
geometry_msgs/Point[] waypoint_preview  # Preview of first 10 waypoints
```

**Service Design Principles:**

✅ **DO:**
- Always include `bool success` in response
- Provide descriptive error messages
- Return useful computed values
- Validate inputs before processing
- Keep service calls quick (<1 second)

❌ **DON'T:**
- Use services for continuous data streams (use topics)
- Block indefinitely in service handler
- Return empty responses
- Use services for time-critical operations

**Service Handler Example:**
```python
def handle_set_survey_area(self, req):
    """Service handler for setting survey area."""
    response = SetSurveyAreaResponse()
    
    # Validate inputs
    if req.min_x >= req.max_x or req.min_y >= req.max_y:
        response.success = False
        response.message = "Invalid bounds: min must be less than max"
        return response
    
    if req.grid_resolution <= 0:
        response.success = False
        response.message = "Grid resolution must be positive"
        return response
    
    # Compute waypoints
    waypoints = self.generate_grid(req.min_x, req.max_x, 
                                   req.min_y, req.max_y, 
                                   req.grid_resolution)
    
    # Populate response
    response.success = True
    response.estimated_waypoints = len(waypoints)
    response.estimated_duration = len(waypoints) * 5.0 / 60.0  # 5s per point
    response.message = "Survey area configured successfully"
    response.waypoint_preview = waypoints[:10]
    
    # Store for mission execution
    self.survey_waypoints = waypoints
    
    return response
```

### 4.3 Action Definition Best Practices

**Good Action Design:**
```action
# RadiationSurvey.action - Long-running survey mission

# Goal - What to accomplish
string survey_id                  # Unique mission identifier
geometry_msgs/Polygon survey_area # Survey boundary
float32 max_exposure_limit        # Safety threshold (μSv)
float32 survey_speed              # Robot speed (m/s)
bool return_on_hotspot            # Abort if hotspot found

---

# Result - Final outcome
bool survey_completed             # True if finished normally
bool aborted_due_to_exposure      # Safety abort flag
bool aborted_due_to_error         # Technical failure flag
int32 waypoints_surveyed          # Points successfully surveyed
float32 max_radiation_detected    # Highest dose rate (μSv/h)
float32 total_exposure_accumulated # Total dose absorbed (μSv)
geometry_msgs/Point[] hotspot_locations  # Dangerous zones found
float32 survey_duration           # Total time (seconds)
string completion_report          # Detailed summary

---

# Feedback - Progress updates
int32 waypoints_completed         # Progress so far
int32 waypoints_remaining         # Work remaining
geometry_msgs/Point current_location  # Current position
float32 current_dose_rate         # Current radiation (μSv/h)
float32 cumulative_exposure       # Exposure so far (μSv)
float32 progress_percentage       # 0-100%
string current_activity           # Human-readable status
float32 estimated_time_remaining  # Minutes until completion
```

**Action Design Principles:**

✅ **DO:**
- Provide frequent feedback (2-10 Hz)
- Include progress percentage
- Allow preemption/cancellation
- Report clear completion status
- Include error information in result

❌ **DON'T:**
- Use actions for quick operations (<5 seconds)
- Send feedback too frequently (wastes bandwidth)
- Block action server during execution
- Ignore preempt requests

**Action Server Example:**
```python
import actionlib
from nuclear_surveyor.msg import RadiationSurveyAction, RadiationSurveyFeedback, RadiationSurveyResult

class SurveyControllerNode:
    def __init__(self):
        # Create action server
        self.action_server = actionlib.SimpleActionServer(
            '/nuclear_surveyor/radiation_survey',
            RadiationSurveyAction,
            execute_cb=self.execute_survey,
            auto_start=False
        )
        self.action_server.start()
    
    def execute_survey(self, goal):
        """Execute radiation survey action."""
        rospy.loginfo(f"Starting survey: {goal.survey_id}")
        
        # Initialize result
        result = RadiationSurveyResult()
        feedback = RadiationSurveyFeedback()
        
        # Generate waypoints
        waypoints = self.generate_waypoints(goal.survey_area)
        total_waypoints = len(waypoints)
        
        # Execute survey
        for i, waypoint in enumerate(waypoints):
            # Check for preemption
            if self.action_server.is_preempt_requested():
                rospy.loginfo("Survey preempted")
                self.action_server.set_preempted()
                return
            
            # Navigate to waypoint
            success = self.navigate_to(waypoint)
            if not success:
                result.aborted_due_to_error = True
                result.completion_report = f"Navigation failed at waypoint {i}"
                self.action_server.set_aborted(result)
                return
            
            # Sample radiation
            reading = self.sample_radiation()
            
            # Check safety limits
            if reading.cumulative_exposure > goal.max_exposure_limit:
                result.aborted_due_to_exposure = True
                result.completion_report = "Exposure limit exceeded"
                self.action_server.set_succeeded(result)
                return
            
            # Publish feedback
            feedback.waypoints_completed = i + 1
            feedback.waypoints_remaining = total_waypoints - i - 1
            feedback.progress_percentage = 100.0 * (i + 1) / total_waypoints
            feedback.current_location = waypoint
            feedback.current_dose_rate = reading.dose_rate
            feedback.cumulative_exposure = reading.cumulative_exposure
            self.action_server.publish_feedback(feedback)
        
        # Mission completed successfully
        result.survey_completed = True
        result.waypoints_surveyed = total_waypoints
        result.completion_report = "Survey completed successfully"
        self.action_server.set_succeeded(result)
```

---

## 5. Launch File Organization

### 5.1 Modular Launch File Structure

**Master Launch File:**
```xml
<!-- complete_system.launch - Launch entire nuclear surveyor system -->
<launch>
    <!-- Arguments for configuration -->
    <arg name="world_name" default="nuclear_facility"/>
    <arg name="robot_name" default="surveyor_bot"/>
    <arg name="use_rviz" default="true"/>
    <arg name="teleop_enabled" default="true"/>
    
    <!-- Launch Gazebo world -->
    <include file="$(find nuclear_surveyor)/launch/gazebo_world.launch">
        <arg name="world_name" value="$(arg world_name)"/>
        <arg name="robot_name" value="$(arg robot_name)"/>
    </include>
    
    <!-- Launch core nodes -->
    <node name="radiation_sensor_node" pkg="nuclear_surveyor" type="radiation_sensor_node.py" output="screen">
        <rosparam file="$(find nuclear_surveyor)/config/sensor_params.yaml" command="load"/>
    </node>
    
    <node name="survey_controller_node" pkg="nuclear_surveyor" type="survey_controller_node.py" output="screen">
        <rosparam file="$(find nuclear_surveyor)/config/survey_params.yaml" command="load"/>
    </node>
    
    <node name="health_monitor_node" pkg="nuclear_surveyor" type="health_monitor_node.py" output="screen"/>
    
    <node name="radiation_map_node" pkg="nuclear_surveyor" type="radiation_map_node.py" output="screen"/>
    
    <node name="visualization_node" pkg="nuclear_surveyor" type="visualization_node.py" output="screen"/>
    
    <!-- Launch teleop if enabled -->
    <group if="$(arg teleop_enabled)">
        <include file="$(find nuclear_surveyor)/launch/teleop.launch"/>
    </group>
    
    <!-- Launch RViz if enabled -->
    <group if="$(arg use_rviz)">
        <include file="$(find nuclear_surveyor)/launch/visualization.launch"/>
    </group>
</launch>
```

**Gazebo Launch File:**
```xml
<!-- gazebo_world.launch - Launch Gazebo with nuclear facility world -->
<launch>
    <arg name="world_name" default="nuclear_facility"/>
    <arg name="robot_name" default="surveyor_bot"/>
    <arg name="x_pos" default="0.0"/>
    <arg name="y_pos" default="0.0"/>
    <arg name="z_pos" default="0.0"/>
    
    <!-- Launch Gazebo -->
    <include file="$(find gazebo_ros)/launch/empty_world.launch">
        <arg name="world_name" value="$(find nuclear_surveyor)/worlds/$(arg world_name).world"/>
        <arg name="paused" value="false"/>
        <arg name="use_sim_time" value="true"/>
        <arg name="gui" value="true"/>
        <arg name="headless" value="false"/>
        <arg name="debug" value="false"/>
    </include>
    
    <!-- Spawn robot -->
    <param name="robot_description" command="$(find xacro)/xacro $(find nuclear_surveyor)/urdf/turtlebot3_radiation.urdf"/>
    
    <node name="spawn_urdf" pkg="gazebo_ros" type="spawn_model" 
          args="-urdf -model $(arg robot_name) -x $(arg x_pos) -y $(arg y_pos) -z $(arg z_pos) -param robot_description"/>
</launch>
```

### 5.2 Launch File Best Practices

✅ **DO:**
- Use arguments for configurability
- Include documentation comments
- Group related nodes
- Load parameters from YAML files
- Use conditional launches with `<group if="...">`
- Set `output="screen"` for debugging

❌ **DON'T:**
- Hard-code file paths (use `$(find package_name)`)
- Launch all nodes in one monolithic file
- Forget to set `use_sim_time` for Gazebo
- Omit required arguments

---

## 6. Parameter Management

### 6.1 Parameter File Structure

**sensor_params.yaml:**
```yaml
# Radiation Sensor Configuration

radiation_sensor_node:
  # Publishing rate
  publish_rate: 10.0  # Hz
  
  # Sensor characteristics
  sensor_noise: 0.1   # ±10% random noise
  sample_time: 0.5    # Seconds to average reading
  
  # Radiation source definitions
  hotspots:
    - x: 10.0
      y: 10.0
      intensity: 150.0  # μSv/h at center
      radius: 3.0       # Gaussian spread (meters)
    
    - x: -8.0
      y: 5.0
      intensity: 80.0
      radius: 2.5
    
    - x: 5.0
      y: -12.0
      intensity: 200.0
      radius: 4.0
  
  # Safety thresholds
  danger_thresholds:
    safe: 5.0        # μSv/h
    caution: 20.0    # μSv/h
    danger: 100.0    # μSv/h
```

**survey_params.yaml:**
```yaml
# Survey Controller Configuration

survey_controller_node:
  # Grid survey parameters
  default_grid_resolution: 1.5  # meters
  default_survey_speed: 0.15    # m/s
  waypoint_tolerance: 0.2       # meters
  
  # Safety limits
  max_exposure_limit: 1000.0    # μSv
  emergency_dose_rate: 500.0    # μSv/h (immediate return)
  
  # Navigation parameters
  obstacle_avoidance_distance: 0.3  # meters
  navigation_timeout: 30.0          # seconds per waypoint
  
  # Home base location
  home_base:
    x: 0.0
    y: 0.0
    z: 0.0
```

### 6.2 Parameter Loading in Nodes

```python
class SurveyControllerNode:
    def __init__(self):
        # Load parameters with defaults
        self.grid_resolution = rospy.get_param(
            '~default_grid_resolution', 1.5
        )
        self.max_exposure = rospy.get_param(
            '~max_exposure_limit', 1000.0
        )
        self.home_base = rospy.get_param(
            '~home_base', {'x': 0.0, 'y': 0.0, 'z': 0.0}
        )
        
        # Validate parameters
        if self.grid_resolution <= 0:
            rospy.logfatal("Grid resolution must be positive!")
            rospy.signal_shutdown("Invalid parameters")
        
        rospy.loginfo(f"Survey parameters loaded:")
        rospy.loginfo(f"  Grid resolution: {self.grid_resolution}m")
        rospy.loginfo(f"  Max exposure: {self.max_exposure}μSv")
```

### 6.3 Parameter Best Practices

✅ **DO:**
- Provide default values
- Validate parameters on load
- Use private parameters (`~param_name`)
- Document units and ranges
- Group related parameters

❌ **DON'T:**
- Hard-code magic numbers
- Use parameters for large data structures
- Forget to check parameter validity
- Use global parameters when private is appropriate

---

## 7. Error Handling

### 7.1 Exception Handling

```python
def navigate_to_waypoint(self, waypoint):
    """
    Navigate to specified waypoint with error handling.
    
    Args:
        waypoint (geometry_msgs/Point): Target location
        
    Returns:
        bool: True if navigation succeeded
    """
    try:
        # Attempt navigation
        result = self.move_base_client.send_goal_and_wait(waypoint)
        
        if result == GoalStatus.SUCCEEDED:
            rospy.loginfo(f"Reached waypoint: ({waypoint.x}, {waypoint.y})")
            return True
        else:
            rospy.logwarn(f"Navigation failed with status: {result}")
            return False
            
    except rospy.ServiceException as e:
        rospy.logerr(f"Service call failed: {e}")
        return False
        
    except rospy.ROSException as e:
        rospy.logerr(f"ROS error during navigation: {e}")
        return False
        
    except Exception as e:
        rospy.logerr(f"Unexpected error: {e}")
        return False
```

### 7.2 Service Call Error Handling

```python
def call_emergency_recall(self, reason):
    """Call emergency recall service with error handling."""
    try:
        # Wait for service with timeout
        rospy.wait_for_service('/nuclear_surveyor/emergency_recall', timeout=5.0)
        
        # Create service proxy
        recall = rospy.ServiceProxy('/nuclear_surveyor/emergency_recall', EmergencyRecall)
        
        # Call service
        response = recall(recall_reason=reason, abort_mission=True)
        
        if response.recall_initiated:
            rospy.loginfo(f"Emergency recall initiated: {response.message}")
            return True
        else:
            rospy.logwarn(f"Emergency recall failed: {response.message}")
            return False
            
    except rospy.ROSException as e:
        rospy.logerr(f"Service timeout or unavailable: {e}")
        # Fallback: directly command robot to stop
        self.emergency_stop()
        return False
```

### 7.3 Error Handling Best Practices

✅ **DO:**
- Use try-except blocks for external calls
- Provide fallback mechanisms
- Log errors with context
- Return meaningful error codes
- Handle timeouts gracefully

❌ **DON'T:**
- Use bare `except:` clauses
- Ignore exceptions silently
- Crash the node on recoverable errors
- Propagate errors without handling

---

## 8. Logging Best Practices

### 8.1 Log Levels

**Correct Usage:**
```python
# DEBUG: Detailed debugging information
rospy.logdebug(f"Radiation at ({x}, {y}): {dose_rate} μSv/h")

# INFO: General informational messages
rospy.loginfo("Survey mission started")
rospy.loginfo(f"Completed waypoint {i}/{total}")

# WARN: Warning messages for unusual but recoverable situations
rospy.logwarn("Navigation timeout, retrying...")
rospy.logwarn(f"High radiation detected: {dose_rate} μSv/h")

# ERROR: Error messages for serious problems
rospy.logerr("Failed to load parameters from file")
rospy.logerr("Sensor communication lost")

# FATAL: Critical errors requiring shutdown
rospy.logfatal("Exposure limit exceeded, emergency shutdown")
```

### 8.2 Structured Logging

```python
# Good: Structured, informative logging
rospy.loginfo(f"Survey Status - Progress: {progress}%, "
              f"Waypoints: {completed}/{total}, "
              f"Exposure: {exposure:.1f}/{limit} μSv")

# Bad: Vague, unstructured logging
rospy.loginfo("Survey running...")
```

### 8.3 Logging Best Practices

✅ **DO:**
- Use appropriate log levels
- Include context (values, IDs, timestamps)
- Log state transitions
- Log errors with stack traces
- Use consistent formatting

❌ **DON'T:**
- Log in tight loops (use throttling)
- Log sensitive information
- Use print() instead of rospy.log*()
- Over-log (clutters console)

**Throttled Logging:**
```python
# Log at most once per 5 seconds
rospy.loginfo_throttle(5.0, f"Current exposure: {exposure} μSv")
```

---

## 9. Testing Guidelines

### 9.1 Unit Testing with rostest

**test_radiation_sensor.py:**
```python
#!/usr/bin/env python3
"""Unit tests for radiation sensor node."""

import unittest
import rospy
import rostest
from nuclear_surveyor.msg import RadiationReading
from geometry_msgs.msg import Point

class TestRadiationSensor(unittest.TestCase):
    """Test suite for radiation sensor."""
    
    def setUp(self):
        """Set up test fixtures."""
        rospy.init_node('test_radiation_sensor', anonymous=True)
        self.received_readings = []
        
        # Subscribe to sensor output
        self.sub = rospy.Subscriber(
            '/nuclear_surveyor/radiation_reading',
            RadiationReading,
            self.reading_callback
        )
        
        # Wait for node to start
        rospy.sleep(1.0)
    
    def reading_callback(self, msg):
        """Store received readings."""
        self.received_readings.append(msg)
    
    def test_sensor_publishes(self):
        """Test that sensor publishes readings."""
        # Wait for messages
        timeout = rospy.Time.now() + rospy.Duration(5.0)
        while rospy.Time.now() < timeout and len(self.received_readings) < 10:
            rospy.sleep(0.1)
        
        # Verify we received messages
        self.assertGreater(len(self.received_readings), 0, 
                          "No readings received from sensor")
    
    def test_radiation_values_valid(self):
        """Test that radiation values are within valid range."""
        # Wait for readings
        rospy.sleep(2.0)
        
        for reading in self.received_readings:
            # Dose rate should be non-negative
            self.assertGreaterEqual(reading.dose_rate, 0.0,
                                   "Negative dose rate detected")
            
            # Danger level should be 0-3
            self.assertIn(reading.danger_level, [0, 1, 2, 3],
                         "Invalid danger level")
    
    def test_cumulative_exposure_increases(self):
        """Test that cumulative exposure increases over time."""
        if len(self.received_readings) < 2:
            self.skipTest("Not enough readings")
        
        first_exposure = self.received_readings[0].cumulative_exposure
        last_exposure = self.received_readings[-1].cumulative_exposure
        
        self.assertGreaterEqual(last_exposure, first_exposure,
                               "Cumulative exposure did not increase")

if __name__ == '__main__':
    rostest.rosrun('nuclear_surveyor', 'test_radiation_sensor', TestRadiationSensor)
```

### 9.2 Integration Testing

**test_survey_mission.launch:**
```xml
<launch>
    <!-- Launch nodes for testing -->
    <include file="$(find nuclear_surveyor)/launch/gazebo_world.launch">
        <arg name="gui" value="false"/>  <!-- Headless for CI -->
    </include>
    
    <node name="radiation_sensor_node" pkg="nuclear_surveyor" type="radiation_sensor_node.py"/>
    <node name="survey_controller_node" pkg="nuclear_surveyor" type="survey_controller_node.py"/>
    
    <!-- Run test -->
    <test test-name="test_survey_mission" pkg="nuclear_surveyor" type="test_survey_mission.py"/>
</launch>
```

### 9.3 Testing Best Practices

✅ **DO:**
- Write tests for each node
- Test edge cases and error conditions
- Use rostest for integration tests
- Mock external dependencies when appropriate
- Run tests in CI/CD pipeline

❌ **DON'T:**
- Skip testing "simple" nodes
- Rely only on manual testing
- Test with hardcoded timing (use proper synchronization)
- Ignore flaky tests

---

## 10. Documentation Standards

### 10.1 Code Documentation

```python
def calculate_exposure_rate(self, dose_rate, duration):
    """
    Calculate total radiation exposure over time period.
    
    Integrates dose rate over specified duration using trapezoidal rule.
    Accounts for time-varying radiation fields and sensor noise.
    
    Args:
        dose_rate (float): Current radiation dose rate in μSv/h
        duration (float): Exposure duration in seconds
        
    Returns:
        float: Total accumulated exposure in μSv
        
    Raises:
        ValueError: If dose_rate is negative or duration is zero
        
    Example:
        >>> exposure = calculate_exposure_rate(50.0, 3600.0)
        >>> print(f"Exposure: {exposure} μSv")
        Exposure: 50.0 μSv
        
    Note:
        This assumes constant dose rate over the duration. For time-varying
        fields, use integrate_exposure_over_path() instead.
    """
    if dose_rate < 0:
        raise ValueError("Dose rate cannot be negative")
    if duration <= 0:
        raise ValueError("Duration must be positive")
    
    # Convert dose rate (μSv/h) to exposure (μSv) over duration
    exposure = dose_rate * (duration / 3600.0)
    
    return exposure
```

### 10.2 README Structure

```markdown
# Nuclear Facility Radiation Surveyor

## Overview
Brief description of the project and its purpose.

## Installation
Dependencies and build instructions.

## Quick Start
```bash
# Launch the complete system
roslaunch nuclear_surveyor complete_system.launch

# In a new terminal, start a survey
rosservice call /nuclear_surveyor/set_survey_area ...
```

## Usage
Detailed usage instructions with examples.

## Architecture
High-level system architecture with diagrams.

## API Reference
Links to message/service/action documentation.

## Troubleshooting
Common issues and solutions.

## Contributing
Guidelines for contributors.

## License
License information.
```

### 10.3 Documentation Best Practices

✅ **DO:**
- Document all public functions/classes
- Include usage examples
- Provide architecture diagrams
- Keep documentation up-to-date
- Use proper markdown formatting

❌ **DON'T:**
- Leave functions undocumented
- Write vague descriptions
- Forget to update after changes
- Document implementation details excessively

---

## 11. Performance Optimization

### 11.1 Message Optimization

```python
# Good: Appropriate publishing rate
rate = rospy.Rate(10)  # 10 Hz for sensor data

# Bad: Excessive publishing
rate = rospy.Rate(1000)  # Wastes bandwidth

# Good: Use queue_size appropriately
pub = rospy.Publisher('/topic', Message, queue_size=10)

# Bad: Queue too large (wastes memory)
pub = rospy.Publisher('/topic', Message, queue_size=10000)
```

### 11.2 Computation Optimization

```python
# Good: Cache expensive computations
class RadiationMap:
    def __init__(self):
        self.grid_cache = {}
    
    def get_cell_radiation(self, x, y):
        cell_id = (int(x), int(y))
        if cell_id not in self.grid_cache:
            self.grid_cache[cell_id] = self.calculate_radiation(x, y)
        return self.grid_cache[cell_id]

# Bad: Recompute every time
def get_cell_radiation(self, x, y):
    return self.calculate_radiation(x, y)  # Expensive!
```

### 11.3 Performance Best Practices

✅ **DO:**
- Profile before optimizing
- Cache frequently-used data
- Use appropriate publishing rates
- Batch process when possible
- Use numpy for numerical computations

❌ **DON'T:**
- Prematurely optimize
- Block callbacks with heavy computation
- Copy large messages unnecessarily
- Use synchronous calls in tight loops

---

## 12. Safety-Critical Considerations

### 12.1 Fail-Safe Design

```python
class HealthMonitor:
    """Monitor robot health with multiple fail-safes."""
    
    def check_safety_conditions(self):
        """Check all safety conditions with redundancy."""
        safety_violations = []
        
        # Primary check: exposure limit
        if self.total_exposure > self.exposure_limit:
            safety_violations.append("EXPOSURE_LIMIT_EXCEEDED")
        
        # Secondary check: dose rate spike
        if self.current_dose_rate > self.critical_dose_rate:
            safety_violations.append("CRITICAL_DOSE_RATE")
        
        # Tertiary check: sensor timeout
        if rospy.Time.now() - self.last_reading_time > rospy.Duration(2.0):
            safety_violations.append("SENSOR_TIMEOUT")
        
        # Battery check
        if self.battery_level < self.min_battery_level:
            safety_violations.append("LOW_BATTERY")
        
        if safety_violations:
            self.trigger_emergency_return(safety_violations)
            return False
        
        return True
```

### 12.2 Watchdog Timers

```python
class SurveyController:
    """Survey controller with watchdog protection."""
    
    def __init__(self):
        # Create watchdog timer
        self.watchdog_timer = rospy.Timer(
            rospy.Duration(1.0),
            self.watchdog_callback
        )
        self.last_heartbeat = rospy.Time.now()
    
    def watchdog_callback(self, event):
        """Watchdog to detect node freeze."""
        elapsed = rospy.Time.now() - self.last_heartbeat
        
        if elapsed > rospy.Duration(5.0):
            rospy.logfatal("Node watchdog timeout - possible freeze")
            self.emergency_stop()
            rospy.signal_shutdown("Watchdog timeout")
    
    def update_heartbeat(self):
        """Update heartbeat in main loop."""
        self.last_heartbeat = rospy.Time.now()
```

### 12.3 Safety Best Practices

✅ **DO:**
- Implement multiple layers of safety checks
- Use watchdog timers for critical nodes
- Provide emergency stop mechanisms
- Log all safety events
- Test failure modes extensively

❌ **DON'T:**
- Rely on single point of failure
- Ignore sensor timeouts
- Skip safety checks for performance
- Disable safety features during testing

---

## 13. Summary Checklist

Before submitting your Nuclear Surveyor project, verify:

### Code Quality
- [ ] All nodes follow class-based structure
- [ ] Proper error handling implemented
- [ ] Consistent naming conventions used
- [ ] No hard-coded values (use parameters)
- [ ] Comprehensive logging added

### ROS Integration
- [ ] Custom messages defined correctly
- [ ] Services respond with proper feedback
- [ ] Actions provide continuous feedback
- [ ] Topics use appropriate queue sizes
- [ ] Launch files are modular

### Documentation
- [ ] README.md is comprehensive
- [ ] All functions have docstrings
- [ ] Architecture diagram included
- [ ] User guide provided
- [ ] API reference complete

### Testing
- [ ] Unit tests written for core nodes
- [ ] Integration tests pass
- [ ] System tested in Gazebo
- [ ] Edge cases handled
- [ ] Performance validated

### Safety
- [ ] Emergency stop implemented
- [ ] Exposure limits enforced
- [ ] Watchdog timers active
- [ ] Fail-safe behaviors tested
- [ ] Safety documentation complete

---

## Conclusion

Following these best practices ensures your Nuclear Facility Radiation Surveyor project is:
- **Robust**: Handles errors and edge cases gracefully
- **Maintainable**: Easy to understand and modify
- **Performant**: Efficient resource usage
- **Safe**: Multiple layers of protection
- **Professional**: Industry-standard code quality

Refer to this document throughout development to maintain consistency and quality.

---

**Document Version:** 1.0  
**Last Updated:** October 3, 2025  
**Next Review:** As needed during implementation

---

*End of Document*
