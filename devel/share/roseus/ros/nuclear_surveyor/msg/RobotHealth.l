;; Auto-generated. Do not edit!


(when (boundp 'nuclear_surveyor::RobotHealth)
  (if (not (find-package "NUCLEAR_SURVEYOR"))
    (make-package "NUCLEAR_SURVEYOR"))
  (shadow 'RobotHealth (find-package "NUCLEAR_SURVEYOR")))
(unless (find-package "NUCLEAR_SURVEYOR::ROBOTHEALTH")
  (make-package "NUCLEAR_SURVEYOR::ROBOTHEALTH"))

(in-package "ROS")
;;//! \htmlinclude RobotHealth.msg.html
(if (not (find-package "GEOMETRY_MSGS"))
  (ros::roseus-add-msgs "geometry_msgs"))
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(intern "*NORMAL*" (find-package "NUCLEAR_SURVEYOR::ROBOTHEALTH"))
(shadow '*NORMAL* (find-package "NUCLEAR_SURVEYOR::ROBOTHEALTH"))
(defconstant nuclear_surveyor::RobotHealth::*NORMAL* 0)
(intern "*CAUTION*" (find-package "NUCLEAR_SURVEYOR::ROBOTHEALTH"))
(shadow '*CAUTION* (find-package "NUCLEAR_SURVEYOR::ROBOTHEALTH"))
(defconstant nuclear_surveyor::RobotHealth::*CAUTION* 1)
(intern "*CRITICAL*" (find-package "NUCLEAR_SURVEYOR::ROBOTHEALTH"))
(shadow '*CRITICAL* (find-package "NUCLEAR_SURVEYOR::ROBOTHEALTH"))
(defconstant nuclear_surveyor::RobotHealth::*CRITICAL* 2)
(intern "*EMERGENCY*" (find-package "NUCLEAR_SURVEYOR::ROBOTHEALTH"))
(shadow '*EMERGENCY* (find-package "NUCLEAR_SURVEYOR::ROBOTHEALTH"))
(defconstant nuclear_surveyor::RobotHealth::*EMERGENCY* 3)

(defun nuclear_surveyor::RobotHealth-to-symbol (const)
  (cond
        ((= const 0) 'nuclear_surveyor::RobotHealth::*NORMAL*)
        ((= const 1) 'nuclear_surveyor::RobotHealth::*CAUTION*)
        ((= const 2) 'nuclear_surveyor::RobotHealth::*CRITICAL*)
        ((= const 3) 'nuclear_surveyor::RobotHealth::*EMERGENCY*)
        (t nil)))

(defclass nuclear_surveyor::RobotHealth
  :super ros::object
  :slots (_header _total_exposure _exposure_limit _battery_level _emergency_return _current_zone _current_pose _operational_status _status_message ))

(defmethod nuclear_surveyor::RobotHealth
  (:init
   (&key
    ((:header __header) (instance std_msgs::Header :init))
    ((:total_exposure __total_exposure) 0.0)
    ((:exposure_limit __exposure_limit) 0.0)
    ((:battery_level __battery_level) 0.0)
    ((:emergency_return __emergency_return) nil)
    ((:current_zone __current_zone) "")
    ((:current_pose __current_pose) (instance geometry_msgs::Pose :init))
    ((:operational_status __operational_status) 0)
    ((:status_message __status_message) "")
    )
   (send-super :init)
   (setq _header __header)
   (setq _total_exposure (float __total_exposure))
   (setq _exposure_limit (float __exposure_limit))
   (setq _battery_level (float __battery_level))
   (setq _emergency_return __emergency_return)
   (setq _current_zone (string __current_zone))
   (setq _current_pose __current_pose)
   (setq _operational_status (round __operational_status))
   (setq _status_message (string __status_message))
   self)
  (:header
   (&rest __header)
   (if (keywordp (car __header))
       (send* _header __header)
     (progn
       (if __header (setq _header (car __header)))
       _header)))
  (:total_exposure
   (&optional __total_exposure)
   (if __total_exposure (setq _total_exposure __total_exposure)) _total_exposure)
  (:exposure_limit
   (&optional __exposure_limit)
   (if __exposure_limit (setq _exposure_limit __exposure_limit)) _exposure_limit)
  (:battery_level
   (&optional __battery_level)
   (if __battery_level (setq _battery_level __battery_level)) _battery_level)
  (:emergency_return
   (&optional (__emergency_return :null))
   (if (not (eq __emergency_return :null)) (setq _emergency_return __emergency_return)) _emergency_return)
  (:current_zone
   (&optional __current_zone)
   (if __current_zone (setq _current_zone __current_zone)) _current_zone)
  (:current_pose
   (&rest __current_pose)
   (if (keywordp (car __current_pose))
       (send* _current_pose __current_pose)
     (progn
       (if __current_pose (setq _current_pose (car __current_pose)))
       _current_pose)))
  (:operational_status
   (&optional __operational_status)
   (if __operational_status (setq _operational_status __operational_status)) _operational_status)
  (:status_message
   (&optional __status_message)
   (if __status_message (setq _status_message __status_message)) _status_message)
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _header
    (send _header :serialization-length)
    ;; float32 _total_exposure
    4
    ;; float32 _exposure_limit
    4
    ;; float32 _battery_level
    4
    ;; bool _emergency_return
    1
    ;; string _current_zone
    4 (length _current_zone)
    ;; geometry_msgs/Pose _current_pose
    (send _current_pose :serialization-length)
    ;; uint8 _operational_status
    1
    ;; string _status_message
    4 (length _status_message)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _header
       (send _header :serialize s)
     ;; float32 _total_exposure
       (sys::poke _total_exposure (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _exposure_limit
       (sys::poke _exposure_limit (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _battery_level
       (sys::poke _battery_level (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; bool _emergency_return
       (if _emergency_return (write-byte -1 s) (write-byte 0 s))
     ;; string _current_zone
       (write-long (length _current_zone) s) (princ _current_zone s)
     ;; geometry_msgs/Pose _current_pose
       (send _current_pose :serialize s)
     ;; uint8 _operational_status
       (write-byte _operational_status s)
     ;; string _status_message
       (write-long (length _status_message) s) (princ _status_message s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _header
     (send _header :deserialize buf ptr-) (incf ptr- (send _header :serialization-length))
   ;; float32 _total_exposure
     (setq _total_exposure (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _exposure_limit
     (setq _exposure_limit (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _battery_level
     (setq _battery_level (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; bool _emergency_return
     (setq _emergency_return (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; string _current_zone
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _current_zone (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; geometry_msgs/Pose _current_pose
     (send _current_pose :deserialize buf ptr-) (incf ptr- (send _current_pose :serialization-length))
   ;; uint8 _operational_status
     (setq _operational_status (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; string _status_message
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _status_message (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(setf (get nuclear_surveyor::RobotHealth :md5sum-) "0977ce8c0ca9bc6ce9a8f4831f16215a")
(setf (get nuclear_surveyor::RobotHealth :datatype-) "nuclear_surveyor/RobotHealth")
(setf (get nuclear_surveyor::RobotHealth :definition-)
      "# Robot safety and operational status

# Standard header for timestamp
Header header

# Cumulative radiation dose absorbed (μSv)
float32 total_exposure

# Maximum allowed exposure threshold (μSv)
float32 exposure_limit

# Battery percentage (0-100)
float32 battery_level

# True if robot is returning to base due to safety limits
bool emergency_return

# Current survey zone ID
string current_zone

# Robot position and orientation
geometry_msgs/Pose current_pose

# Operational status classification
uint8 operational_status

# Constants for operational_status
uint8 NORMAL=0
uint8 CAUTION=1
uint8 CRITICAL=2
uint8 EMERGENCY=3

# Human-readable status message
string status_message

================================================================================
MSG: std_msgs/Header
# Standard metadata for higher-level stamped data types.
# This is generally used to communicate timestamped data 
# in a particular coordinate frame.
# 
# sequence ID: consecutively increasing ID 
uint32 seq
#Two-integer timestamp that is expressed as:
# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')
# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')
# time-handling sugar is provided by the client library
time stamp
#Frame this data is associated with
string frame_id

================================================================================
MSG: geometry_msgs/Pose
# A representation of pose in free space, composed of position and orientation. 
Point position
Quaternion orientation

================================================================================
MSG: geometry_msgs/Point
# This contains the position of a point in free space
float64 x
float64 y
float64 z

================================================================================
MSG: geometry_msgs/Quaternion
# This represents an orientation in free space in quaternion form.

float64 x
float64 y
float64 z
float64 w

")



(provide :nuclear_surveyor/RobotHealth "0977ce8c0ca9bc6ce9a8f4831f16215a")


