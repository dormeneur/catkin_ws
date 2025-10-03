; Auto-generated. Do not edit!


(cl:in-package nuclear_surveyor-msg)


;//! \htmlinclude RadiationReading.msg.html

(cl:defclass <RadiationReading> (roslisp-msg-protocol:ros-message)
  ((header
    :reader header
    :initarg :header
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (location
    :reader location
    :initarg :location
    :type geometry_msgs-msg:Point
    :initform (cl:make-instance 'geometry_msgs-msg:Point))
   (dose_rate
    :reader dose_rate
    :initarg :dose_rate
    :type cl:float
    :initform 0.0)
   (cumulative_exposure
    :reader cumulative_exposure
    :initarg :cumulative_exposure
    :type cl:float
    :initform 0.0)
   (danger_level
    :reader danger_level
    :initarg :danger_level
    :type cl:fixnum
    :initform 0)
   (zone_id
    :reader zone_id
    :initarg :zone_id
    :type cl:string
    :initform ""))
)

(cl:defclass RadiationReading (<RadiationReading>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <RadiationReading>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'RadiationReading)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name nuclear_surveyor-msg:<RadiationReading> is deprecated: use nuclear_surveyor-msg:RadiationReading instead.")))

(cl:ensure-generic-function 'header-val :lambda-list '(m))
(cl:defmethod header-val ((m <RadiationReading>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-msg:header-val is deprecated.  Use nuclear_surveyor-msg:header instead.")
  (header m))

(cl:ensure-generic-function 'location-val :lambda-list '(m))
(cl:defmethod location-val ((m <RadiationReading>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-msg:location-val is deprecated.  Use nuclear_surveyor-msg:location instead.")
  (location m))

(cl:ensure-generic-function 'dose_rate-val :lambda-list '(m))
(cl:defmethod dose_rate-val ((m <RadiationReading>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-msg:dose_rate-val is deprecated.  Use nuclear_surveyor-msg:dose_rate instead.")
  (dose_rate m))

(cl:ensure-generic-function 'cumulative_exposure-val :lambda-list '(m))
(cl:defmethod cumulative_exposure-val ((m <RadiationReading>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-msg:cumulative_exposure-val is deprecated.  Use nuclear_surveyor-msg:cumulative_exposure instead.")
  (cumulative_exposure m))

(cl:ensure-generic-function 'danger_level-val :lambda-list '(m))
(cl:defmethod danger_level-val ((m <RadiationReading>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-msg:danger_level-val is deprecated.  Use nuclear_surveyor-msg:danger_level instead.")
  (danger_level m))

(cl:ensure-generic-function 'zone_id-val :lambda-list '(m))
(cl:defmethod zone_id-val ((m <RadiationReading>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-msg:zone_id-val is deprecated.  Use nuclear_surveyor-msg:zone_id instead.")
  (zone_id m))
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql '<RadiationReading>)))
    "Constants for message type '<RadiationReading>"
  '((:SAFE . 0)
    (:CAUTION . 1)
    (:DANGER . 2)
    (:CRITICAL . 3))
)
(cl:defmethod roslisp-msg-protocol:symbol-codes ((msg-type (cl:eql 'RadiationReading)))
    "Constants for message type 'RadiationReading"
  '((:SAFE . 0)
    (:CAUTION . 1)
    (:DANGER . 2)
    (:CRITICAL . 3))
)
(cl:defmethod roslisp-msg-protocol:serialize ((msg <RadiationReading>) ostream)
  "Serializes a message object of type '<RadiationReading>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'header) ostream)
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'location) ostream)
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'dose_rate))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'cumulative_exposure))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'danger_level)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'zone_id))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'zone_id))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <RadiationReading>) istream)
  "Deserializes a message object of type '<RadiationReading>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'header) istream)
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'location) istream)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'dose_rate) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'cumulative_exposure) (roslisp-utils:decode-single-float-bits bits)))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'danger_level)) (cl:read-byte istream))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'zone_id) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'zone_id) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<RadiationReading>)))
  "Returns string type for a message object of type '<RadiationReading>"
  "nuclear_surveyor/RadiationReading")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'RadiationReading)))
  "Returns string type for a message object of type 'RadiationReading"
  "nuclear_surveyor/RadiationReading")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<RadiationReading>)))
  "Returns md5sum for a message object of type '<RadiationReading>"
  "0cb70d393e05d6723854a6759c716e9f")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'RadiationReading)))
  "Returns md5sum for a message object of type 'RadiationReading"
  "0cb70d393e05d6723854a6759c716e9f")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<RadiationReading>)))
  "Returns full string definition for message of type '<RadiationReading>"
  (cl:format cl:nil "# Radiation sensor reading with location data~%~%# Standard header for timestamp and frame~%Header header~%~%# Location where measurement was taken (3D position in world frame)~%geometry_msgs/Point location~%~%# Primary measurement - Current radiation level (μSv/h)~%float32 dose_rate~%~%# Cumulative exposure - Total absorbed since mission start (μSv)~%float32 cumulative_exposure~%~%# Danger level classification~%uint8 danger_level~%~%# Constants for danger_level~%uint8 SAFE=0~%uint8 CAUTION=1~%uint8 DANGER=2~%uint8 CRITICAL=3~%~%# Identifier for zone/grid cell~%string zone_id~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'RadiationReading)))
  "Returns full string definition for message of type 'RadiationReading"
  (cl:format cl:nil "# Radiation sensor reading with location data~%~%# Standard header for timestamp and frame~%Header header~%~%# Location where measurement was taken (3D position in world frame)~%geometry_msgs/Point location~%~%# Primary measurement - Current radiation level (μSv/h)~%float32 dose_rate~%~%# Cumulative exposure - Total absorbed since mission start (μSv)~%float32 cumulative_exposure~%~%# Danger level classification~%uint8 danger_level~%~%# Constants for danger_level~%uint8 SAFE=0~%uint8 CAUTION=1~%uint8 DANGER=2~%uint8 CRITICAL=3~%~%# Identifier for zone/grid cell~%string zone_id~%~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <RadiationReading>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'header))
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'location))
     4
     4
     1
     4 (cl:length (cl:slot-value msg 'zone_id))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <RadiationReading>))
  "Converts a ROS message object to a list"
  (cl:list 'RadiationReading
    (cl:cons ':header (header msg))
    (cl:cons ':location (location msg))
    (cl:cons ':dose_rate (dose_rate msg))
    (cl:cons ':cumulative_exposure (cumulative_exposure msg))
    (cl:cons ':danger_level (danger_level msg))
    (cl:cons ':zone_id (zone_id msg))
))
