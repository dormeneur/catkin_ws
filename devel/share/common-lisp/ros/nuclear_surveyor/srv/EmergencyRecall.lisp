; Auto-generated. Do not edit!


(cl:in-package nuclear_surveyor-srv)


;//! \htmlinclude EmergencyRecall-request.msg.html

(cl:defclass <EmergencyRecall-request> (roslisp-msg-protocol:ros-message)
  ((recall_reason
    :reader recall_reason
    :initarg :recall_reason
    :type cl:string
    :initform "")
   (abort_mission
    :reader abort_mission
    :initarg :abort_mission
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass EmergencyRecall-request (<EmergencyRecall-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <EmergencyRecall-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'EmergencyRecall-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name nuclear_surveyor-srv:<EmergencyRecall-request> is deprecated: use nuclear_surveyor-srv:EmergencyRecall-request instead.")))

(cl:ensure-generic-function 'recall_reason-val :lambda-list '(m))
(cl:defmethod recall_reason-val ((m <EmergencyRecall-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-srv:recall_reason-val is deprecated.  Use nuclear_surveyor-srv:recall_reason instead.")
  (recall_reason m))

(cl:ensure-generic-function 'abort_mission-val :lambda-list '(m))
(cl:defmethod abort_mission-val ((m <EmergencyRecall-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-srv:abort_mission-val is deprecated.  Use nuclear_surveyor-srv:abort_mission instead.")
  (abort_mission m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <EmergencyRecall-request>) ostream)
  "Serializes a message object of type '<EmergencyRecall-request>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'recall_reason))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'recall_reason))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'abort_mission) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <EmergencyRecall-request>) istream)
  "Deserializes a message object of type '<EmergencyRecall-request>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'recall_reason) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'recall_reason) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:setf (cl:slot-value msg 'abort_mission) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<EmergencyRecall-request>)))
  "Returns string type for a service object of type '<EmergencyRecall-request>"
  "nuclear_surveyor/EmergencyRecallRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'EmergencyRecall-request)))
  "Returns string type for a service object of type 'EmergencyRecall-request"
  "nuclear_surveyor/EmergencyRecallRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<EmergencyRecall-request>)))
  "Returns md5sum for a message object of type '<EmergencyRecall-request>"
  "359ae60860a202f24a8fc5bdecca4f95")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'EmergencyRecall-request)))
  "Returns md5sum for a message object of type 'EmergencyRecall-request"
  "359ae60860a202f24a8fc5bdecca4f95")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<EmergencyRecall-request>)))
  "Returns full string definition for message of type '<EmergencyRecall-request>"
  (cl:format cl:nil "# Force robot to return to base immediately~%~%# Request - Recall parameters~%string recall_reason              # Reason for emergency recall~%bool abort_mission                # True = abort mission, False = pause for later resume~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'EmergencyRecall-request)))
  "Returns full string definition for message of type 'EmergencyRecall-request"
  (cl:format cl:nil "# Force robot to return to base immediately~%~%# Request - Recall parameters~%string recall_reason              # Reason for emergency recall~%bool abort_mission                # True = abort mission, False = pause for later resume~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <EmergencyRecall-request>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'recall_reason))
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <EmergencyRecall-request>))
  "Converts a ROS message object to a list"
  (cl:list 'EmergencyRecall-request
    (cl:cons ':recall_reason (recall_reason msg))
    (cl:cons ':abort_mission (abort_mission msg))
))
;//! \htmlinclude EmergencyRecall-response.msg.html

(cl:defclass <EmergencyRecall-response> (roslisp-msg-protocol:ros-message)
  ((recall_initiated
    :reader recall_initiated
    :initarg :recall_initiated
    :type cl:boolean
    :initform cl:nil)
   (return_target
    :reader return_target
    :initarg :return_target
    :type geometry_msgs-msg:Point
    :initform (cl:make-instance 'geometry_msgs-msg:Point))
   (estimated_return_time
    :reader estimated_return_time
    :initarg :estimated_return_time
    :type cl:float
    :initform 0.0)
   (message
    :reader message
    :initarg :message
    :type cl:string
    :initform ""))
)

(cl:defclass EmergencyRecall-response (<EmergencyRecall-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <EmergencyRecall-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'EmergencyRecall-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name nuclear_surveyor-srv:<EmergencyRecall-response> is deprecated: use nuclear_surveyor-srv:EmergencyRecall-response instead.")))

(cl:ensure-generic-function 'recall_initiated-val :lambda-list '(m))
(cl:defmethod recall_initiated-val ((m <EmergencyRecall-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-srv:recall_initiated-val is deprecated.  Use nuclear_surveyor-srv:recall_initiated instead.")
  (recall_initiated m))

(cl:ensure-generic-function 'return_target-val :lambda-list '(m))
(cl:defmethod return_target-val ((m <EmergencyRecall-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-srv:return_target-val is deprecated.  Use nuclear_surveyor-srv:return_target instead.")
  (return_target m))

(cl:ensure-generic-function 'estimated_return_time-val :lambda-list '(m))
(cl:defmethod estimated_return_time-val ((m <EmergencyRecall-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-srv:estimated_return_time-val is deprecated.  Use nuclear_surveyor-srv:estimated_return_time instead.")
  (estimated_return_time m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <EmergencyRecall-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader nuclear_surveyor-srv:message-val is deprecated.  Use nuclear_surveyor-srv:message instead.")
  (message m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <EmergencyRecall-response>) ostream)
  "Serializes a message object of type '<EmergencyRecall-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'recall_initiated) 1 0)) ostream)
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'return_target) ostream)
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'estimated_return_time))))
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
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <EmergencyRecall-response>) istream)
  "Deserializes a message object of type '<EmergencyRecall-response>"
    (cl:setf (cl:slot-value msg 'recall_initiated) (cl:not (cl:zerop (cl:read-byte istream))))
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'return_target) istream)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'estimated_return_time) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'message) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'message) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<EmergencyRecall-response>)))
  "Returns string type for a service object of type '<EmergencyRecall-response>"
  "nuclear_surveyor/EmergencyRecallResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'EmergencyRecall-response)))
  "Returns string type for a service object of type 'EmergencyRecall-response"
  "nuclear_surveyor/EmergencyRecallResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<EmergencyRecall-response>)))
  "Returns md5sum for a message object of type '<EmergencyRecall-response>"
  "359ae60860a202f24a8fc5bdecca4f95")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'EmergencyRecall-response)))
  "Returns md5sum for a message object of type 'EmergencyRecall-response"
  "359ae60860a202f24a8fc5bdecca4f95")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<EmergencyRecall-response>)))
  "Returns full string definition for message of type '<EmergencyRecall-response>"
  (cl:format cl:nil "~%# Response - Recall acknowledgment~%bool recall_initiated             # True if robot acknowledged and started return~%geometry_msgs/Point return_target # Home base coordinates~%float32 estimated_return_time     # Estimated seconds to reach base~%string message                    # Confirmation or error message~%~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'EmergencyRecall-response)))
  "Returns full string definition for message of type 'EmergencyRecall-response"
  (cl:format cl:nil "~%# Response - Recall acknowledgment~%bool recall_initiated             # True if robot acknowledged and started return~%geometry_msgs/Point return_target # Home base coordinates~%float32 estimated_return_time     # Estimated seconds to reach base~%string message                    # Confirmation or error message~%~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <EmergencyRecall-response>))
  (cl:+ 0
     1
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'return_target))
     4
     4 (cl:length (cl:slot-value msg 'message))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <EmergencyRecall-response>))
  "Converts a ROS message object to a list"
  (cl:list 'EmergencyRecall-response
    (cl:cons ':recall_initiated (recall_initiated msg))
    (cl:cons ':return_target (return_target msg))
    (cl:cons ':estimated_return_time (estimated_return_time msg))
    (cl:cons ':message (message msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'EmergencyRecall)))
  'EmergencyRecall-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'EmergencyRecall)))
  'EmergencyRecall-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'EmergencyRecall)))
  "Returns string type for a service object of type '<EmergencyRecall>"
  "nuclear_surveyor/EmergencyRecall")