; Auto-generated. Do not edit!


(cl:in-package nuclear_surveyor-msg)


;//! \htmlinclude RadiationSurveyGoal.msg.html

(cl:defclass <RadiationSurveyGoal> (roslisp-msg-protocol:ros-message)
  ((survey_id
    :reader survey_id
    :initarg :survey_id
    :type cl:string
    :initform "")
   (survey_area
    :reader survey_area
    :initarg :survey_area
    :type geometry_msgs-msg:Polygon
    :initform (cl:make-instance 'geometry_msgs-msg:Polygon))
   (max_exposure_limit
    :reader max_exposure_limit
    :initarg :max_exposure_limit
    :type cl:float
    :initform 0.0)
   (survey_speed
    :reader survey_speed
    :initarg :survey_speed
    :type cl:float
    :initform 0.0)
   (return_on_hotspot
    :reader return_on_hotspot
    :initarg :return_on_hotspot
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass RadiationSurveyGoal (<RadiationSurveyGoal>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <RadiationSurveyGoal>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'RadiationSurveyGoal)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name nuclear_surveyor-msg:<RadiationSurveyGoal> is deprecated: use nuclear_surveyor-msg:RadiationSurveyGoal instead.")))

(cl:ensure-generic-function 'survey_id-val :lambda-list '(m))
(cl:defmethod survey_id-val ((m <RadiationSurveyGoal>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-msg:survey_id-val is deprecated.  Use nuclear_surveyor-msg:survey_id instead.")
  (survey_id m))

(cl:ensure-generic-function 'survey_area-val :lambda-list '(m))
(cl:defmethod survey_area-val ((m <RadiationSurveyGoal>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-msg:survey_area-val is deprecated.  Use nuclear_surveyor-msg:survey_area instead.")
  (survey_area m))

(cl:ensure-generic-function 'max_exposure_limit-val :lambda-list '(m))
(cl:defmethod max_exposure_limit-val ((m <RadiationSurveyGoal>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-msg:max_exposure_limit-val is deprecated.  Use nuclear_surveyor-msg:max_exposure_limit instead.")
  (max_exposure_limit m))

(cl:ensure-generic-function 'survey_speed-val :lambda-list '(m))
(cl:defmethod survey_speed-val ((m <RadiationSurveyGoal>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-msg:survey_speed-val is deprecated.  Use nuclear_surveyor-msg:survey_speed instead.")
  (survey_speed m))

(cl:ensure-generic-function 'return_on_hotspot-val :lambda-list '(m))
(cl:defmethod return_on_hotspot-val ((m <RadiationSurveyGoal>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-msg:return_on_hotspot-val is deprecated.  Use nuclear_surveyor-msg:return_on_hotspot instead.")
  (return_on_hotspot m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <RadiationSurveyGoal>) ostream)
  "Serializes a message object of type '<RadiationSurveyGoal>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'survey_id))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'survey_id))
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'survey_area) ostream)
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'max_exposure_limit))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'survey_speed))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'return_on_hotspot) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <RadiationSurveyGoal>) istream)
  "Deserializes a message object of type '<RadiationSurveyGoal>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'survey_id) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'survey_id) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'survey_area) istream)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'max_exposure_limit) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'survey_speed) (roslisp-utils:decode-single-float-bits bits)))
    (cl:setf (cl:slot-value msg 'return_on_hotspot) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<RadiationSurveyGoal>)))
  "Returns string type for a message object of type '<RadiationSurveyGoal>"
  "nuclear_surveyor/RadiationSurveyGoal")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'RadiationSurveyGoal)))
  "Returns string type for a message object of type 'RadiationSurveyGoal"
  "nuclear_surveyor/RadiationSurveyGoal")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<RadiationSurveyGoal>)))
  "Returns md5sum for a message object of type '<RadiationSurveyGoal>"
  "a2dd9acb96a45e5339c6650b4b9eeae8")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'RadiationSurveyGoal)))
  "Returns md5sum for a message object of type 'RadiationSurveyGoal"
  "a2dd9acb96a45e5339c6650b4b9eeae8")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<RadiationSurveyGoal>)))
  "Returns full string definition for message of type '<RadiationSurveyGoal>"
  (cl:format cl:nil "# ====== DO NOT MODIFY! AUTOGENERATED FROM AN ACTION DEFINITION ======~%# Goal - Mission parameters~%string survey_id                  # Unique mission identifier~%geometry_msgs/Polygon survey_area # Survey boundary polygon~%float32 max_exposure_limit        # Safety threshold (μSv)~%float32 survey_speed              # Robot speed during survey (m/s)~%bool return_on_hotspot            # Return immediately if critical hotspot found~%~%~%================================================================================~%MSG: geometry_msgs/Polygon~%#A specification of a polygon where the first and last points are assumed to be connected~%Point32[] points~%~%================================================================================~%MSG: geometry_msgs/Point32~%# This contains the position of a point in free space(with 32 bits of precision).~%# It is recommeded to use Point wherever possible instead of Point32.  ~%# ~%# This recommendation is to promote interoperability.  ~%#~%# This message is designed to take up less space when sending~%# lots of points at once, as in the case of a PointCloud.  ~%~%float32 x~%float32 y~%float32 z~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'RadiationSurveyGoal)))
  "Returns full string definition for message of type 'RadiationSurveyGoal"
  (cl:format cl:nil "# ====== DO NOT MODIFY! AUTOGENERATED FROM AN ACTION DEFINITION ======~%# Goal - Mission parameters~%string survey_id                  # Unique mission identifier~%geometry_msgs/Polygon survey_area # Survey boundary polygon~%float32 max_exposure_limit        # Safety threshold (μSv)~%float32 survey_speed              # Robot speed during survey (m/s)~%bool return_on_hotspot            # Return immediately if critical hotspot found~%~%~%================================================================================~%MSG: geometry_msgs/Polygon~%#A specification of a polygon where the first and last points are assumed to be connected~%Point32[] points~%~%================================================================================~%MSG: geometry_msgs/Point32~%# This contains the position of a point in free space(with 32 bits of precision).~%# It is recommeded to use Point wherever possible instead of Point32.  ~%# ~%# This recommendation is to promote interoperability.  ~%#~%# This message is designed to take up less space when sending~%# lots of points at once, as in the case of a PointCloud.  ~%~%float32 x~%float32 y~%float32 z~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <RadiationSurveyGoal>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'survey_id))
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'survey_area))
     4
     4
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <RadiationSurveyGoal>))
  "Converts a ROS message object to a list"
  (cl:list 'RadiationSurveyGoal
    (cl:cons ':survey_id (survey_id msg))
    (cl:cons ':survey_area (survey_area msg))
    (cl:cons ':max_exposure_limit (max_exposure_limit msg))
    (cl:cons ':survey_speed (survey_speed msg))
    (cl:cons ':return_on_hotspot (return_on_hotspot msg))
))
