; Auto-generated. Do not edit!


(cl:in-package nuclear_surveyor-msg)


;//! \htmlinclude RadiationSurveyFeedback.msg.html

(cl:defclass <RadiationSurveyFeedback> (roslisp-msg-protocol:ros-message)
  ((waypoints_completed
    :reader waypoints_completed
    :initarg :waypoints_completed
    :type cl:integer
    :initform 0)
   (waypoints_remaining
    :reader waypoints_remaining
    :initarg :waypoints_remaining
    :type cl:integer
    :initform 0)
   (current_location
    :reader current_location
    :initarg :current_location
    :type geometry_msgs-msg:Point
    :initform (cl:make-instance 'geometry_msgs-msg:Point))
   (current_dose_rate
    :reader current_dose_rate
    :initarg :current_dose_rate
    :type cl:float
    :initform 0.0)
   (cumulative_exposure
    :reader cumulative_exposure
    :initarg :cumulative_exposure
    :type cl:float
    :initform 0.0)
   (progress_percentage
    :reader progress_percentage
    :initarg :progress_percentage
    :type cl:float
    :initform 0.0)
   (current_activity
    :reader current_activity
    :initarg :current_activity
    :type cl:string
    :initform "")
   (estimated_time_remaining
    :reader estimated_time_remaining
    :initarg :estimated_time_remaining
    :type cl:float
    :initform 0.0))
)

(cl:defclass RadiationSurveyFeedback (<RadiationSurveyFeedback>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <RadiationSurveyFeedback>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'RadiationSurveyFeedback)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name nuclear_surveyor-msg:<RadiationSurveyFeedback> is deprecated: use nuclear_surveyor-msg:RadiationSurveyFeedback instead.")))

(cl:ensure-generic-function 'waypoints_completed-val :lambda-list '(m))
(cl:defmethod waypoints_completed-val ((m <RadiationSurveyFeedback>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-msg:waypoints_completed-val is deprecated.  Use nuclear_surveyor-msg:waypoints_completed instead.")
  (waypoints_completed m))

(cl:ensure-generic-function 'waypoints_remaining-val :lambda-list '(m))
(cl:defmethod waypoints_remaining-val ((m <RadiationSurveyFeedback>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-msg:waypoints_remaining-val is deprecated.  Use nuclear_surveyor-msg:waypoints_remaining instead.")
  (waypoints_remaining m))

(cl:ensure-generic-function 'current_location-val :lambda-list '(m))
(cl:defmethod current_location-val ((m <RadiationSurveyFeedback>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-msg:current_location-val is deprecated.  Use nuclear_surveyor-msg:current_location instead.")
  (current_location m))

(cl:ensure-generic-function 'current_dose_rate-val :lambda-list '(m))
(cl:defmethod current_dose_rate-val ((m <RadiationSurveyFeedback>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-msg:current_dose_rate-val is deprecated.  Use nuclear_surveyor-msg:current_dose_rate instead.")
  (current_dose_rate m))

(cl:ensure-generic-function 'cumulative_exposure-val :lambda-list '(m))
(cl:defmethod cumulative_exposure-val ((m <RadiationSurveyFeedback>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-msg:cumulative_exposure-val is deprecated.  Use nuclear_surveyor-msg:cumulative_exposure instead.")
  (cumulative_exposure m))

(cl:ensure-generic-function 'progress_percentage-val :lambda-list '(m))
(cl:defmethod progress_percentage-val ((m <RadiationSurveyFeedback>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-msg:progress_percentage-val is deprecated.  Use nuclear_surveyor-msg:progress_percentage instead.")
  (progress_percentage m))

(cl:ensure-generic-function 'current_activity-val :lambda-list '(m))
(cl:defmethod current_activity-val ((m <RadiationSurveyFeedback>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-msg:current_activity-val is deprecated.  Use nuclear_surveyor-msg:current_activity instead.")
  (current_activity m))

(cl:ensure-generic-function 'estimated_time_remaining-val :lambda-list '(m))
(cl:defmethod estimated_time_remaining-val ((m <RadiationSurveyFeedback>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-msg:estimated_time_remaining-val is deprecated.  Use nuclear_surveyor-msg:estimated_time_remaining instead.")
  (estimated_time_remaining m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <RadiationSurveyFeedback>) ostream)
  "Serializes a message object of type '<RadiationSurveyFeedback>"
  (cl:let* ((signed (cl:slot-value msg 'waypoints_completed)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
  (cl:let* ((signed (cl:slot-value msg 'waypoints_remaining)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'current_location) ostream)
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'current_dose_rate))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'cumulative_exposure))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'progress_percentage))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'current_activity))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'current_activity))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'estimated_time_remaining))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <RadiationSurveyFeedback>) istream)
  "Deserializes a message object of type '<RadiationSurveyFeedback>"
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'waypoints_completed) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'waypoints_remaining) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'current_location) istream)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'current_dose_rate) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'cumulative_exposure) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'progress_percentage) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'current_activity) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'current_activity) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'estimated_time_remaining) (roslisp-utils:decode-single-float-bits bits)))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<RadiationSurveyFeedback>)))
  "Returns string type for a message object of type '<RadiationSurveyFeedback>"
  "nuclear_surveyor/RadiationSurveyFeedback")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'RadiationSurveyFeedback)))
  "Returns string type for a message object of type 'RadiationSurveyFeedback"
  "nuclear_surveyor/RadiationSurveyFeedback")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<RadiationSurveyFeedback>)))
  "Returns md5sum for a message object of type '<RadiationSurveyFeedback>"
  "b826e973810f7ad4fdeef67e63242239")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'RadiationSurveyFeedback)))
  "Returns md5sum for a message object of type 'RadiationSurveyFeedback"
  "b826e973810f7ad4fdeef67e63242239")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<RadiationSurveyFeedback>)))
  "Returns full string definition for message of type '<RadiationSurveyFeedback>"
  (cl:format cl:nil "# ====== DO NOT MODIFY! AUTOGENERATED FROM AN ACTION DEFINITION ======~%~%# Feedback - Real-time progress updates~%int32 waypoints_completed         # Number of points surveyed so far~%int32 waypoints_remaining         # Number of points left to survey~%geometry_msgs/Point current_location  # Current robot position~%float32 current_dose_rate         # Current radiation reading (μSv/h)~%float32 cumulative_exposure       # Total exposure accumulated so far (μSv)~%float32 progress_percentage       # Mission completion percentage (0-100%)~%string current_activity           # Current action: \"navigating\", \"sampling\", \"avoiding_obstacle\", \"returning\"~%float32 estimated_time_remaining  # Estimated minutes until completion~%~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'RadiationSurveyFeedback)))
  "Returns full string definition for message of type 'RadiationSurveyFeedback"
  (cl:format cl:nil "# ====== DO NOT MODIFY! AUTOGENERATED FROM AN ACTION DEFINITION ======~%~%# Feedback - Real-time progress updates~%int32 waypoints_completed         # Number of points surveyed so far~%int32 waypoints_remaining         # Number of points left to survey~%geometry_msgs/Point current_location  # Current robot position~%float32 current_dose_rate         # Current radiation reading (μSv/h)~%float32 cumulative_exposure       # Total exposure accumulated so far (μSv)~%float32 progress_percentage       # Mission completion percentage (0-100%)~%string current_activity           # Current action: \"navigating\", \"sampling\", \"avoiding_obstacle\", \"returning\"~%float32 estimated_time_remaining  # Estimated minutes until completion~%~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <RadiationSurveyFeedback>))
  (cl:+ 0
     4
     4
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'current_location))
     4
     4
     4
     4 (cl:length (cl:slot-value msg 'current_activity))
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <RadiationSurveyFeedback>))
  "Converts a ROS message object to a list"
  (cl:list 'RadiationSurveyFeedback
    (cl:cons ':waypoints_completed (waypoints_completed msg))
    (cl:cons ':waypoints_remaining (waypoints_remaining msg))
    (cl:cons ':current_location (current_location msg))
    (cl:cons ':current_dose_rate (current_dose_rate msg))
    (cl:cons ':cumulative_exposure (cumulative_exposure msg))
    (cl:cons ':progress_percentage (progress_percentage msg))
    (cl:cons ':current_activity (current_activity msg))
    (cl:cons ':estimated_time_remaining (estimated_time_remaining msg))
))
