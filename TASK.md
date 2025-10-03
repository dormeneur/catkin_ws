Advanced ROS Application & Simulation Challenge (Gazebo Only)
You are part of an industrial robotics research division. The team is tasked with prototyping 
and simulating 60 unique robot systems for future smart warehouses, exploration, or public 
service automation. Each prototype must be simulated in Gazebo and leverage modern ROS 
features to demonstrate real-world readiness.

General Instructions:
• Each of you will implement a unique Gazebo-based robotic application that 
meaningfully incorporates at least four of the following: teleop bot control, wander/random 
exploration, ROS topics, a custom message, a custom service, and an action.
• All robots must be unique in their scenario, application, and ROS integration 
approach.
Technical & Functional Requirements:
1. Simulation Platform:
• Use Gazebo exclusively for all simulation tasks.
• The robot must navigate, manipulate the environment, or interact with virtual 
objects in a realistic world.
2. Robot Capabilities:
• Design and implement a teleop bot accepting keyboard or joystick input 
(publishing Twist on /cmd_vel).
• Develop autonomous behaviors (wander bot, patrolling, seeking, etc.) using 
sensor data and topics.
• Define and use at least one custom message relevant to your robot’s task (status, 
sensor data, mission progress, etc.).
• Implement at least one custom service (srv) that external modules or users can 
call to control or query robot behavior (e.g., “RestartMission”, “SetLEDColor”, 
“DockForRecharge”).
• For at least 20 robots: implement a custom action (goal, feedback, result pattern) 
for tasks such as delivery, search-and-pick, or multi-stage missions.
3. System Integration:
• Publish regular status updates using your custom message type.
• Respond to service calls with real changes in simulation or robot “state.”
• For actions: provide progress feedback and completion/result reporting.
4. Documentation and Demo:
• Write one page summarizing your robot’s real-world scenario, the purpose of 
your custom message/service/action, and the unique features of your approach.
• Include relevant custom message (.msg), service (.srv), and (if used) action 
(.action) definitions, with example ROS Python or C++ usage.
• Include a simulated demonstration (launch file, scripts, video/screenshot).
• Provide an architecture or node diagram illustrating the communication flow.
Submission Checklist:
• Complete ROS workspace/package with code, definitions, and launch 
configurations
• User documentation and technical summary (PDF, with diagrams, Algorithm)
• Simulation assets (either Gazebo world or robot models as needed)
• Demo video or screenshots
Note:
• Each project must be fully original. Assignments that duplicate key ideas, 
mission, or integration style will not be accepted.
• Applications should emphasize robustness, system integration, and realistic 
simulation