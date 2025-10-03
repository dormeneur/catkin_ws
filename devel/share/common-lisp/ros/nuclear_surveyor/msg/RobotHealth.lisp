; Auto-generated. Do not edit!


(cl:in-package nuclear_surveyor-msg)


;//! \htmlinclude RobotHealth.msg.html

(cl:defclass <RobotHealth> (roslisp-msg-protocol:ros-message)
  ((header
    :reader header
    :initarg :header
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (total_exposure
    :reader total_exposure
    :initarg :total_exposure
    :type cl:float
    :initform 0.0)
   (exposure_limit
    :reader exposure_limit
    :initarg :exposure_limit
    :type cl:float
    :initform 0.0)
   (battery_level
    :reader battery_level
    :initarg :battery_level
    :type cl:float
    :initform 0.0)
   (emergency_return
    :reader emergency_return
    :initarg :emergency_return
    :type cl:boolean
    :initform cl:nil)
   (current_zone
    :reader current_zone
    :initarg :current_zone
    :type cl:string
    :initform "")
   (current_pose
    :reader current_pose
    :initarg :current_pose
    :type geometry_msgs-msg:Pose
    :initform (cl:make-instance 'geometry_msgs-msg:Pose))
   (operational_status
    :reader operational_status
    :initarg :operational_status
    :type cl:fixnum
    :initform 0)
   (status_message
    :reader status_message
    :initarg :status_message
    :type cl:string
    :initform ""))
)

(cl:defclass RobotHealth (<RobotHealth>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <RobotHealth>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'RobotHealth)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name nuclear_surveyor-msg:<RobotHealth> is deprecated: use nuclear_surveyor-msg:RobotHealth instead.")))

(cl:ensure-generic-function 'header-val :lambda-list '(m))
(cl:defmethod header-val ((m <RobotHealth>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-msg:header-val is deprecated.  Use nuclear_surveyor-msg:header instead.")
  (header m))

(cl:ensure-generic-function 'total_exposure-val :lambda-list '(m))
(cl:defmethod total_exposure-val ((m <RobotHealth>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-msg:total_exposure-val is deprecated.  Use nuclear_surveyor-msg:total_exposure instead.")
  (total_exposure m))

(cl:ensure-generic-function 'exposure_limit-val :lambda-list '(m))
(cl:defmethod exposure_limit-val ((m <RobotHealth>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-msg:exposure_limit-val is deprecated.  Use nuclear_surveyor-msg:exposure_limit instead.")
  (exposure_limit m))

(cl:ensure-generic-function 'battery_level-val :lambda-list '(m))
(cl:defmethod battery_level-val ((m <RobotHealth>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-msg:battery_level-val is deprecated.  Use nuclear_surveyor-msg:battery_level instead.")
  (battery_level m))

(cl:ensure-generic-function 'emergency_return-val :lambda-list '(m))
(cl:defmethod emergency_return-val ((m <RobotHealth>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-msg:emergency_return-val is deprecated.  Use nuclear_surveyor-msg:emergency_return instead.")
  (emergency_return m))

(cl:ensure-generic-function 'current_zone-val :lambda-list '(m))
(cl:defmethod current_zone-val ((m <RobotHealth>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-msg:current_zone-val is deprecated.  Use nuclear_surveyor-msg:current_zone instead.")
  (current_zone m))

(cl:ensure-generic-function 'current_pose-val :lambda-list '(m))
(cl:defmethod current_pose-val ((m <RobotHealth>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-msg:current_pose-val is deprecated.  Use nuclear_surveyor-msg:current_pose instead.")
  (current_pose m))

(cl:ensure-generic-function 'operational_status-val :lambda-list '(m))
(cl:defmethod operational_status-val ((m <RobotHealth>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-msg:operational_status-val is deprecated.  Use nuclear_surveyor-msg:operational_status instead.")
  (operational_status m))

(cl:ensure-generic-function 'status_message-val :lambda-list '(m))
(cl:defmethod status_message-val ((m <RobotHealth>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-msg:status_message-val is deprecated.  Use nuclear_surveyor-msg:status_message instead.")
  (status_message m))
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql '<RobotHealth>)))
    "Constants for message type '<RobotHealth>"
  '((:NORMAL . 0)
    (:CAUTION . 1)
    (:CRITICAL . 2)
    (:EMERGENCY . 3))
)
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql 'RobotHealth)))
    "Constants for message type 'RobotHealth"
  '((:NORMAL . 0)
    (:CAUTION . 1)
    (:CRITICAL . 2)
    (:EMERGENCY . 3))
)
(cl:defmethod roslisp-msg-protocol:serialize ((msg <RobotHealth>) ostream)
  "Serializes a message object of type '<RobotHealth>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'header) ostream)
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'total_exposure))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'exposure_limit))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'battery_level))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'emergency_return) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'current_zone))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'current_zone))
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'current_pose) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'operational_status)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'status_message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'status_message))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <RobotHealth>) istream)
  "Deserializes a message object of type '<RobotHealth>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'header) istream)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'total_exposure) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'exposure_limit) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'battery_level) (roslisp-utils:decode-single-float-bits bits)))
    (cl:setf (cl:slot-value msg 'emergency_return) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'current_zone) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'current_zone) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'current_pose) istream)
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'operational_status)) (cl:read-byte istream))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'status_message) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'status_message) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<RobotHealth>)))
  "Returns string type for a message object of type '<RobotHealth>"
  "nuclear_surveyor/RobotHealth")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'RobotHealth)))
  "Returns string type for a message object of type 'RobotHealth"
  "nuclear_surveyor/RobotHealth")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<RobotHealth>)))
  "Returns md5sum for a message object of type '<RobotHealth>"
  "0977ce8c0ca9bc6ce9a8f4831f16215a")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'RobotHealth)))
  "Returns md5sum for a message object of type 'RobotHealth"
  "0977ce8c0ca9bc6ce9a8f4831f16215a")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<RobotHealth>)))
  "Returns full string definition for message of type '<RobotHealth>"
  (cl:format cl:nil "# Robot safety and operational status~%~%# Standard header for timestamp~%Header header~%~%# Cumulative radiation dose absorbed (μSv)~%float32 total_exposure~%~%# Maximum allowed exposure threshold (μSv)~%float32 exposure_limit~%~%# Battery percentage (0-100)~%float32 battery_level~%~%# True if robot is returning to base due to safety limits~%bool emergency_return~%~%# Current survey zone ID~%string current_zone~%~%# Robot position and orientation~%geometry_msgs/Pose current_pose~%~%# Operational status classification~%uint8 operational_status~%~%# Constants for operational_status~%uint8 NORMAL=0~%uint8 CAUTION=1~%uint8 CRITICAL=2~%uint8 EMERGENCY=3~%~%# Human-readable status message~%string status_message~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: geometry_msgs/Pose~%# A representation of pose in free space, composed of position and orientation. ~%Point position~%Quaternion orientation~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%================================================================================~%MSG: geometry_msgs/Quaternion~%# This represents an orientation in free space in quaternion form.~%~%float64 x~%float64 y~%float64 z~%float64 w~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'RobotHealth)))
  "Returns full string definition for message of type 'RobotHealth"
  (cl:format cl:nil "# Robot safety and operational status~%~%# Standard header for timestamp~%Header header~%~%# Cumulative radiation dose absorbed (μSv)~%float32 total_exposure~%~%# Maximum allowed exposure threshold (μSv)~%float32 exposure_limit~%~%# Battery percentage (0-100)~%float32 battery_level~%~%# True if robot is returning to base due to safety limits~%bool emergency_return~%~%# Current survey zone ID~%string current_zone~%~%# Robot position and orientation~%geometry_msgs/Pose current_pose~%~%# Operational status classification~%uint8 operational_status~%~%# Constants for operational_status~%uint8 NORMAL=0~%uint8 CAUTION=1~%uint8 CRITICAL=2~%uint8 EMERGENCY=3~%~%# Human-readable status message~%string status_message~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: geometry_msgs/Pose~%# A representation of pose in free space, composed of position and orientation. ~%Point position~%Quaternion orientation~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%================================================================================~%MSG: geometry_msgs/Quaternion~%# This represents an orientation in free space in quaternion form.~%~%float64 x~%float64 y~%float64 z~%float64 w~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <RobotHealth>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'header))
     4
     4
     4
     1
     4 (cl:length (cl:slot-value msg 'current_zone))
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'current_pose))
     1
     4 (cl:length (cl:slot-value msg 'status_message))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <RobotHealth>))
  "Converts a ROS message object to a list"
  (cl:list 'RobotHealth
    (cl:cons ':header (header msg))
    (cl:cons ':total_exposure (total_exposure msg))
    (cl:cons ':exposure_limit (exposure_limit msg))
    (cl:cons ':battery_level (battery_level msg))
    (cl:cons ':emergency_return (emergency_return msg))
    (cl:cons ':current_zone (current_zone msg))
    (cl:cons ':current_pose (current_pose msg))
    (cl:cons ':operational_status (operational_status msg))
    (cl:cons ':status_message (status_message msg))
))
