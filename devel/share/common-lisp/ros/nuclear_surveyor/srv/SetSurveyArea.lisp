; Auto-generated. Do not edit!


(cl:in-package nuclear_surveyor-srv)


;//! \htmlinclude SetSurveyArea-request.msg.html

(cl:defclass <SetSurveyArea-request> (roslisp-msg-protocol:ros-message)
  ((min_x
    :reader min_x
    :initarg :min_x
    :type cl:float
    :initform 0.0)
   (max_x
    :reader max_x
    :initarg :max_x
    :type cl:float
    :initform 0.0)
   (min_y
    :reader min_y
    :initarg :min_y
    :type cl:float
    :initform 0.0)
   (max_y
    :reader max_y
    :initarg :max_y
    :type cl:float
    :initform 0.0)
   (grid_resolution
    :reader grid_resolution
    :initarg :grid_resolution
    :type cl:float
    :initform 0.0)
   (max_exposure_limit
    :reader max_exposure_limit
    :initarg :max_exposure_limit
    :type cl:float
    :initform 0.0))
)

(cl:defclass SetSurveyArea-request (<SetSurveyArea-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <SetSurveyArea-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'SetSurveyArea-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name nuclear_surveyor-srv:<SetSurveyArea-request> is deprecated: use nuclear_surveyor-srv:SetSurveyArea-request instead.")))

(cl:ensure-generic-function 'min_x-val :lambda-list '(m))
(cl:defmethod min_x-val ((m <SetSurveyArea-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-srv:min_x-val is deprecated.  Use nuclear_surveyor-srv:min_x instead.")
  (min_x m))

(cl:ensure-generic-function 'max_x-val :lambda-list '(m))
(cl:defmethod max_x-val ((m <SetSurveyArea-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-srv:max_x-val is deprecated.  Use nuclear_surveyor-srv:max_x instead.")
  (max_x m))

(cl:ensure-generic-function 'min_y-val :lambda-list '(m))
(cl:defmethod min_y-val ((m <SetSurveyArea-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-srv:min_y-val is deprecated.  Use nuclear_surveyor-srv:min_y instead.")
  (min_y m))

(cl:ensure-generic-function 'max_y-val :lambda-list '(m))
(cl:defmethod max_y-val ((m <SetSurveyArea-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-srv:max_y-val is deprecated.  Use nuclear_surveyor-srv:max_y instead.")
  (max_y m))

(cl:ensure-generic-function 'grid_resolution-val :lambda-list '(m))
(cl:defmethod grid_resolution-val ((m <SetSurveyArea-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-srv:grid_resolution-val is deprecated.  Use nuclear_surveyor-srv:grid_resolution instead.")
  (grid_resolution m))

(cl:ensure-generic-function 'max_exposure_limit-val :lambda-list '(m))
(cl:defmethod max_exposure_limit-val ((m <SetSurveyArea-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-srv:max_exposure_limit-val is deprecated.  Use nuclear_surveyor-srv:max_exposure_limit instead.")
  (max_exposure_limit m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <SetSurveyArea-request>) ostream)
  "Serializes a message object of type '<SetSurveyArea-request>"
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'min_x))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'max_x))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'min_y))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'max_y))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'grid_resolution))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'max_exposure_limit))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <SetSurveyArea-request>) istream)
  "Deserializes a message object of type '<SetSurveyArea-request>"
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'min_x) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'max_x) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'min_y) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'max_y) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'grid_resolution) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'max_exposure_limit) (roslisp-utils:decode-single-float-bits bits)))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<SetSurveyArea-request>)))
  "Returns string type for a service object of type '<SetSurveyArea-request>"
  "nuclear_surveyor/SetSurveyAreaRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'SetSurveyArea-request)))
  "Returns string type for a service object of type 'SetSurveyArea-request"
  "nuclear_surveyor/SetSurveyAreaRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<SetSurveyArea-request>)))
  "Returns md5sum for a message object of type '<SetSurveyArea-request>"
  "d12b966a6def4061fe3b670fe380b6d8")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'SetSurveyArea-request)))
  "Returns md5sum for a message object of type 'SetSurveyArea-request"
  "d12b966a6def4061fe3b670fe380b6d8")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<SetSurveyArea-request>)))
  "Returns full string definition for message of type '<SetSurveyArea-request>"
  (cl:format cl:nil "# Define rectangular survey area and grid resolution~%~%# Request - Survey area boundaries~%float32 min_x                     # Minimum X coordinate (meters)~%float32 max_x                     # Maximum X coordinate (meters)~%float32 min_y                     # Minimum Y coordinate (meters)~%float32 max_y                     # Maximum Y coordinate (meters)~%float32 grid_resolution           # Distance between survey points (meters)~%float32 max_exposure_limit        # Safety threshold (μSv)~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'SetSurveyArea-request)))
  "Returns full string definition for message of type 'SetSurveyArea-request"
  (cl:format cl:nil "# Define rectangular survey area and grid resolution~%~%# Request - Survey area boundaries~%float32 min_x                     # Minimum X coordinate (meters)~%float32 max_x                     # Maximum X coordinate (meters)~%float32 min_y                     # Minimum Y coordinate (meters)~%float32 max_y                     # Maximum Y coordinate (meters)~%float32 grid_resolution           # Distance between survey points (meters)~%float32 max_exposure_limit        # Safety threshold (μSv)~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <SetSurveyArea-request>))
  (cl:+ 0
     4
     4
     4
     4
     4
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <SetSurveyArea-request>))
  "Converts a ROS message object to a list"
  (cl:list 'SetSurveyArea-request
    (cl:cons ':min_x (min_x msg))
    (cl:cons ':max_x (max_x msg))
    (cl:cons ':min_y (min_y msg))
    (cl:cons ':max_y (max_y msg))
    (cl:cons ':grid_resolution (grid_resolution msg))
    (cl:cons ':max_exposure_limit (max_exposure_limit msg))
))
;//! \htmlinclude SetSurveyArea-response.msg.html

(cl:defclass <SetSurveyArea-response> (roslisp-msg-protocol:ros-message)
  ((success
    :reader success
    :initarg :success
    :type cl:boolean
    :initform cl:nil)
   (estimated_waypoints
    :reader estimated_waypoints
    :initarg :estimated_waypoints
    :type cl:integer
    :initform 0)
   (estimated_duration
    :reader estimated_duration
    :initarg :estimated_duration
    :type cl:float
    :initform 0.0)
   (message
    :reader message
    :initarg :message
    :type cl:string
    :initform "")
   (waypoint_preview
    :reader waypoint_preview
    :initarg :waypoint_preview
    :type (cl:vector geometry_msgs-msg:Point)
   :initform (cl:make-array 0 :element-type 'geometry_msgs-msg:Point :initial-element (cl:make-instance 'geometry_msgs-msg:Point))))
)

(cl:defclass SetSurveyArea-response (<SetSurveyArea-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <SetSurveyArea-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'SetSurveyArea-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name nuclear_surveyor-srv:<SetSurveyArea-response> is deprecated: use nuclear_surveyor-srv:SetSurveyArea-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <SetSurveyArea-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-srv:success-val is deprecated.  Use nuclear_surveyor-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'estimated_waypoints-val :lambda-list '(m))
(cl:defmethod estimated_waypoints-val ((m <SetSurveyArea-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-srv:estimated_waypoints-val is deprecated.  Use nuclear_surveyor-srv:estimated_waypoints instead.")
  (estimated_waypoints m))

(cl:ensure-generic-function 'estimated_duration-val :lambda-list '(m))
(cl:defmethod estimated_duration-val ((m <SetSurveyArea-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-srv:estimated_duration-val is deprecated.  Use nuclear_surveyor-srv:estimated_duration instead.")
  (estimated_duration m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <SetSurveyArea-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-srv:message-val is deprecated.  Use nuclear_surveyor-srv:message instead.")
  (message m))

(cl:ensure-generic-function 'waypoint_preview-val :lambda-list '(m))
(cl:defmethod waypoint_preview-val ((m <SetSurveyArea-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-srv:waypoint_preview-val is deprecated.  Use nuclear_surveyor-srv:waypoint_preview instead.")
  (waypoint_preview m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <SetSurveyArea-response>) ostream)
  "Serializes a message object of type '<SetSurveyArea-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let* ((signed (cl:slot-value msg 'estimated_waypoints)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'estimated_duration))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'waypoint_preview))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (roslisp-msg-protocol:serialize ele ostream))
   (cl:slot-value msg 'waypoint_preview))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <SetSurveyArea-response>) istream)
  "Deserializes a message object of type '<SetSurveyArea-response>"
    (cl:setf (cl:slot-value msg 'success) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'estimated_waypoints) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'estimated_duration) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'message) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'message) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'waypoint_preview) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'waypoint_preview)))
    (cl:dotimes (i __ros_arr_len)
    (cl:setf (cl:aref vals i) (cl:make-instance 'geometry_msgs-msg:Point))
  (roslisp-msg-protocol:deserialize (cl:aref vals i) istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<SetSurveyArea-response>)))
  "Returns string type for a service object of type '<SetSurveyArea-response>"
  "nuclear_surveyor/SetSurveyAreaResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'SetSurveyArea-response)))
  "Returns string type for a service object of type 'SetSurveyArea-response"
  "nuclear_surveyor/SetSurveyAreaResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<SetSurveyArea-response>)))
  "Returns md5sum for a message object of type '<SetSurveyArea-response>"
  "d12b966a6def4061fe3b670fe380b6d8")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'SetSurveyArea-response)))
  "Returns md5sum for a message object of type 'SetSurveyArea-response"
  "d12b966a6def4061fe3b670fe380b6d8")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<SetSurveyArea-response>)))
  "Returns full string definition for message of type '<SetSurveyArea-response>"
  (cl:format cl:nil "~%# Response - Configuration result~%bool success                      # True if area parameters are valid~%int32 estimated_waypoints         # Number of survey points to be covered~%float32 estimated_duration        # Estimated completion time (minutes)~%string message                    # Status or error description~%geometry_msgs/Point[] waypoint_preview  # Preview of first 10 waypoints~%~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'SetSurveyArea-response)))
  "Returns full string definition for message of type 'SetSurveyArea-response"
  (cl:format cl:nil "~%# Response - Configuration result~%bool success                      # True if area parameters are valid~%int32 estimated_waypoints         # Number of survey points to be covered~%float32 estimated_duration        # Estimated completion time (minutes)~%string message                    # Status or error description~%geometry_msgs/Point[] waypoint_preview  # Preview of first 10 waypoints~%~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <SetSurveyArea-response>))
  (cl:+ 0
     1
     4
     4
     4 (cl:length (cl:slot-value msg 'message))
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'waypoint_preview) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ (roslisp-msg-protocol:serialization-length ele))))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <SetSurveyArea-response>))
  "Converts a ROS message object to a list"
  (cl:list 'SetSurveyArea-response
    (cl:cons ':success (success msg))
    (cl:cons ':estimated_waypoints (estimated_waypoints msg))
    (cl:cons ':estimated_duration (estimated_duration msg))
    (cl:cons ':message (message msg))
    (cl:cons ':waypoint_preview (waypoint_preview msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'SetSurveyArea)))
  'SetSurveyArea-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'SetSurveyArea)))
  'SetSurveyArea-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'SetSurveyArea)))
  "Returns string type for a service object of type '<SetSurveyArea>"
  "nuclear_surveyor/SetSurveyArea")