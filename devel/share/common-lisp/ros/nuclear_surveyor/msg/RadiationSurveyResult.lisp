; Auto-generated. Do not edit!


(cl:in-package nuclear_surveyor-msg)


;//! \htmlinclude RadiationSurveyResult.msg.html

(cl:defclass <RadiationSurveyResult> (roslisp-msg-protocol:ros-message)
  ((survey_completed
    :reader survey_completed
    :initarg :survey_completed
    :type cl:boolean
    :initform cl:nil)
   (aborted_due_to_exposure
    :reader aborted_due_to_exposure
    :initarg :aborted_due_to_exposure
    :type cl:boolean
    :initform cl:nil)
   (aborted_due_to_error
    :reader aborted_due_to_error
    :initarg :aborted_due_to_error
    :type cl:boolean
    :initform cl:nil)
   (waypoints_surveyed
    :reader waypoints_surveyed
    :initarg :waypoints_surveyed
    :type cl:integer
    :initform 0)
   (max_radiation_detected
    :reader max_radiation_detected
    :initarg :max_radiation_detected
    :type cl:float
    :initform 0.0)
   (total_exposure_accumulated
    :reader total_exposure_accumulated
    :initarg :total_exposure_accumulated
    :type cl:float
    :initform 0.0)
   (hotspot_locations
    :reader hotspot_locations
    :initarg :hotspot_locations
    :type (cl:vector geometry_msgs-msg:Point)
   :initform (cl:make-array 0 :element-type 'geometry_msgs-msg:Point :initial-element (cl:make-instance 'geometry_msgs-msg:Point)))
   (survey_duration
    :reader survey_duration
    :initarg :survey_duration
    :type cl:float
    :initform 0.0)
   (completion_report
    :reader completion_report
    :initarg :completion_report
    :type cl:string
    :initform ""))
)

(cl:defclass RadiationSurveyResult (<RadiationSurveyResult>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <RadiationSurveyResult>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'RadiationSurveyResult)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name nuclear_surveyor-msg:<RadiationSurveyResult> is deprecated: use nuclear_surveyor-msg:RadiationSurveyResult instead.")))

(cl:ensure-generic-function 'survey_completed-val :lambda-list '(m))
(cl:defmethod survey_completed-val ((m <RadiationSurveyResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-msg:survey_completed-val is deprecated.  Use nuclear_surveyor-msg:survey_completed instead.")
  (survey_completed m))

(cl:ensure-generic-function 'aborted_due_to_exposure-val :lambda-list '(m))
(cl:defmethod aborted_due_to_exposure-val ((m <RadiationSurveyResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-msg:aborted_due_to_exposure-val is deprecated.  Use nuclear_surveyor-msg:aborted_due_to_exposure instead.")
  (aborted_due_to_exposure m))

(cl:ensure-generic-function 'aborted_due_to_error-val :lambda-list '(m))
(cl:defmethod aborted_due_to_error-val ((m <RadiationSurveyResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-msg:aborted_due_to_error-val is deprecated.  Use nuclear_surveyor-msg:aborted_due_to_error instead.")
  (aborted_due_to_error m))

(cl:ensure-generic-function 'waypoints_surveyed-val :lambda-list '(m))
(cl:defmethod waypoints_surveyed-val ((m <RadiationSurveyResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-msg:waypoints_surveyed-val is deprecated.  Use nuclear_surveyor-msg:waypoints_surveyed instead.")
  (waypoints_surveyed m))

(cl:ensure-generic-function 'max_radiation_detected-val :lambda-list '(m))
(cl:defmethod max_radiation_detected-val ((m <RadiationSurveyResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-msg:max_radiation_detected-val is deprecated.  Use nuclear_surveyor-msg:max_radiation_detected instead.")
  (max_radiation_detected m))

(cl:ensure-generic-function 'total_exposure_accumulated-val :lambda-list '(m))
(cl:defmethod total_exposure_accumulated-val ((m <RadiationSurveyResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-msg:total_exposure_accumulated-val is deprecated.  Use nuclear_surveyor-msg:total_exposure_accumulated instead.")
  (total_exposure_accumulated m))

(cl:ensure-generic-function 'hotspot_locations-val :lambda-list '(m))
(cl:defmethod hotspot_locations-val ((m <RadiationSurveyResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-msg:hotspot_locations-val is deprecated.  Use nuclear_surveyor-msg:hotspot_locations instead.")
  (hotspot_locations m))

(cl:ensure-generic-function 'survey_duration-val :lambda-list '(m))
(cl:defmethod survey_duration-val ((m <RadiationSurveyResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-msg:survey_duration-val is deprecated.  Use nuclear_surveyor-msg:survey_duration instead.")
  (survey_duration m))

(cl:ensure-generic-function 'completion_report-val :lambda-list '(m))
(cl:defmethod completion_report-val ((m <RadiationSurveyResult>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-msg:completion_report-val is deprecated.  Use nuclear_surveyor-msg:completion_report instead.")
  (completion_report m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <RadiationSurveyResult>) ostream)
  "Serializes a message object of type '<RadiationSurveyResult>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'survey_completed) 1 0)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'aborted_due_to_exposure) 1 0)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'aborted_due_to_error) 1 0)) ostream)
  (cl:let* ((signed (cl:slot-value msg 'waypoints_surveyed)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'max_radiation_detected))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'total_exposure_accumulated))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'hotspot_locations))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (roslisp-msg-protocol:serialize ele ostream))
   (cl:slot-value msg 'hotspot_locations))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'survey_duration))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'completion_report))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'completion_report))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <RadiationSurveyResult>) istream)
  "Deserializes a message object of type '<RadiationSurveyResult>"
    (cl:setf (cl:slot-value msg 'survey_completed) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:setf (cl:slot-value msg 'aborted_due_to_exposure) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:setf (cl:slot-value msg 'aborted_due_to_error) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'waypoints_surveyed) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'max_radiation_detected) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'total_exposure_accumulated) (roslisp-utils:decode-single-float-bits bits)))
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'hotspot_locations) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'hotspot_locations)))
    (cl:dotimes (i __ros_arr_len)
    (cl:setf (cl:aref vals i) (cl:make-instance 'geometry_msgs-msg:Point))
  (roslisp-msg-protocol:deserialize (cl:aref vals i) istream))))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'survey_duration) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'completion_report) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'completion_report) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<RadiationSurveyResult>)))
  "Returns string type for a message object of type '<RadiationSurveyResult>"
  "nuclear_surveyor/RadiationSurveyResult")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'RadiationSurveyResult)))
  "Returns string type for a message object of type 'RadiationSurveyResult"
  "nuclear_surveyor/RadiationSurveyResult")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<RadiationSurveyResult>)))
  "Returns md5sum for a message object of type '<RadiationSurveyResult>"
  "9bd0d3cd5816941ba3c94adfff54cfd9")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'RadiationSurveyResult)))
  "Returns md5sum for a message object of type 'RadiationSurveyResult"
  "9bd0d3cd5816941ba3c94adfff54cfd9")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<RadiationSurveyResult>)))
  "Returns full string definition for message of type '<RadiationSurveyResult>"
  (cl:format cl:nil "# ====== DO NOT MODIFY! AUTOGENERATED FROM AN ACTION DEFINITION ======~%~%# Result - Mission outcome~%bool survey_completed             # True if completed successfully~%bool aborted_due_to_exposure      # True if stopped due to radiation limits~%bool aborted_due_to_error         # True if stopped due to technical failure~%int32 waypoints_surveyed          # Number of points successfully surveyed~%float32 max_radiation_detected    # Highest dose rate found (μSv/h)~%float32 total_exposure_accumulated # Total dose absorbed during mission (μSv)~%geometry_msgs/Point[] hotspot_locations  # Coordinates of dangerous zones found~%float32 survey_duration           # Total mission time elapsed (seconds)~%string completion_report          # Detailed summary of mission~%~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'RadiationSurveyResult)))
  "Returns full string definition for message of type 'RadiationSurveyResult"
  (cl:format cl:nil "# ====== DO NOT MODIFY! AUTOGENERATED FROM AN ACTION DEFINITION ======~%~%# Result - Mission outcome~%bool survey_completed             # True if completed successfully~%bool aborted_due_to_exposure      # True if stopped due to radiation limits~%bool aborted_due_to_error         # True if stopped due to technical failure~%int32 waypoints_surveyed          # Number of points successfully surveyed~%float32 max_radiation_detected    # Highest dose rate found (μSv/h)~%float32 total_exposure_accumulated # Total dose absorbed during mission (μSv)~%geometry_msgs/Point[] hotspot_locations  # Coordinates of dangerous zones found~%float32 survey_duration           # Total mission time elapsed (seconds)~%string completion_report          # Detailed summary of mission~%~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <RadiationSurveyResult>))
  (cl:+ 0
     1
     1
     1
     4
     4
     4
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'hotspot_locations) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ (roslisp-msg-protocol:serialization-length ele))))
     4
     4 (cl:length (cl:slot-value msg 'completion_report))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <RadiationSurveyResult>))
  "Converts a ROS message object to a list"
  (cl:list 'RadiationSurveyResult
    (cl:cons ':survey_completed (survey_completed msg))
    (cl:cons ':aborted_due_to_exposure (aborted_due_to_exposure msg))
    (cl:cons ':aborted_due_to_error (aborted_due_to_error msg))
    (cl:cons ':waypoints_surveyed (waypoints_surveyed msg))
    (cl:cons ':max_radiation_detected (max_radiation_detected msg))
    (cl:cons ':total_exposure_accumulated (total_exposure_accumulated msg))
    (cl:cons ':hotspot_locations (hotspot_locations msg))
    (cl:cons ':survey_duration (survey_duration msg))
    (cl:cons ':completion_report (completion_report msg))
))
