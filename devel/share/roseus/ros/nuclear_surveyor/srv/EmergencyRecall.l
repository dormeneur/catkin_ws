;; Auto-generated. Do not edit!


(when (boundp 'nuclear_surveyor::EmergencyRecall)
  (if (not (find-package "NUCLEAR_SURVEYOR"))
    (make-package "NUCLEAR_SURVEYOR"))
  (shadow 'EmergencyRecall (find-package "NUCLEAR_SURVEYOR")))
(unless (find-package "NUCLEAR_SURVEYOR::EMERGENCYRECALL")
  (make-package "NUCLEAR_SURVEYOR::EMERGENCYRECALL"))
(unless (find-package "NUCLEAR_SURVEYOR::EMERGENCYRECALLREQUEST")
  (make-package "NUCLEAR_SURVEYOR::EMERGENCYRECALLREQUEST"))
(unless (find-package "NUCLEAR_SURVEYOR::EMERGENCYRECALLRESPONSE")
  (make-package "NUCLEAR_SURVEYOR::EMERGENCYRECALLRESPONSE"))

(in-package "ROS")



(if (not (find-package "GEOMETRY_MSGS"))
  (ros::roseus-add-msgs "geometry_msgs"))


(defclass nuclear_surveyor::EmergencyRecallRequest
  :super ros::object
  :slots (_recall_reason _abort_mission ))

(defmethod nuclear_surveyor::EmergencyRecallRequest
  (:init
   (&key
    ((:recall_reason __recall_reason) "")
    ((:abort_mission __abort_mission) nil)
    )
   (send-super :init)
   (setq _recall_reason (string __recall_reason))
   (setq _abort_mission __abort_mission)
   self)
  (:recall_reason
   (&optional __recall_reason)
   (if __recall_reason (setq _recall_reason __recall_reason)) _recall_reason)
  (:abort_mission
   (&optional (__abort_mission :null))
   (if (not (eq __abort_mission :null)) (setq _abort_mission __abort_mission)) _abort_mission)
  (:serialization-length
   ()
   (+
    ;; string _recall_reason
    4 (length _recall_reason)
    ;; bool _abort_mission
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _recall_reason
       (write-long (length _recall_reason) s) (princ _recall_reason s)
     ;; bool _abort_mission
       (if _abort_mission (write-byte -1 s) (write-byte 0 s))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _recall_reason
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _recall_reason (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; bool _abort_mission
     (setq _abort_mission (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;;
   self)
  )

(defclass nuclear_surveyor::EmergencyRecallResponse
  :super ros::object
  :slots (_recall_initiated _return_target _estimated_return_time _message ))

(defmethod nuclear_surveyor::EmergencyRecallResponse
  (:init
   (&key
    ((:recall_initiated __recall_initiated) nil)
    ((:return_target __return_target) (instance geometry_msgs::Point :init))
    ((:estimated_return_time __estimated_return_time) 0.0)
    ((:message __message) "")
    )
   (send-super :init)
   (setq _recall_initiated __recall_initiated)
   (setq _return_target __return_target)
   (setq _estimated_return_time (float __estimated_return_time))
   (setq _message (string __message))
   self)
  (:recall_initiated
   (&optional (__recall_initiated :null))
   (if (not (eq __recall_initiated :null)) (setq _recall_initiated __recall_initiated)) _recall_initiated)
  (:return_target
   (&rest __return_target)
   (if (keywordp (car __return_target))
       (send* _return_target __return_target)
     (progn
       (if __return_target (setq _return_target (car __return_target)))
       _return_target)))
  (:estimated_return_time
   (&optional __estimated_return_time)
   (if __estimated_return_time (setq _estimated_return_time __estimated_return_time)) _estimated_return_time)
  (:message
   (&optional __message)
   (if __message (setq _message __message)) _message)
  (:serialization-length
   ()
   (+
    ;; bool _recall_initiated
    1
    ;; geometry_msgs/Point _return_target
    (send _return_target :serialization-length)
    ;; float32 _estimated_return_time
    4
    ;; string _message
    4 (length _message)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _recall_initiated
       (if _recall_initiated (write-byte -1 s) (write-byte 0 s))
     ;; geometry_msgs/Point _return_target
       (send _return_target :serialize s)
     ;; float32 _estimated_return_time
       (sys::poke _estimated_return_time (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; string _message
       (write-long (length _message) s) (princ _message s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _recall_initiated
     (setq _recall_initiated (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; geometry_msgs/Point _return_target
     (send _return_target :deserialize buf ptr-) (incf ptr- (send _return_target :serialization-length))
   ;; float32 _estimated_return_time
     (setq _estimated_return_time (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; string _message
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _message (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(defclass nuclear_surveyor::EmergencyRecall
  :super ros::object
  :slots ())

(setf (get nuclear_surveyor::EmergencyRecall :md5sum-) "359ae60860a202f24a8fc5bdecca4f95")
(setf (get nuclear_surveyor::EmergencyRecall :datatype-) "nuclear_surveyor/EmergencyRecall")
(setf (get nuclear_surveyor::EmergencyRecall :request) nuclear_surveyor::EmergencyRecallRequest)
(setf (get nuclear_surveyor::EmergencyRecall :response) nuclear_surveyor::EmergencyRecallResponse)

(defmethod nuclear_surveyor::EmergencyRecallRequest
  (:response () (instance nuclear_surveyor::EmergencyRecallResponse :init)))

(setf (get nuclear_surveyor::EmergencyRecallRequest :md5sum-) "359ae60860a202f24a8fc5bdecca4f95")
(setf (get nuclear_surveyor::EmergencyRecallRequest :datatype-) "nuclear_surveyor/EmergencyRecallRequest")
(setf (get nuclear_surveyor::EmergencyRecallRequest :definition-)
      "# Force robot to return to base immediately

# Request - Recall parameters
string recall_reason              # Reason for emergency recall
bool abort_mission                # True = abort mission, False = pause for later resume

---

# Response - Recall acknowledgment
bool recall_initiated             # True if robot acknowledged and started return
geometry_msgs/Point return_target # Home base coordinates
float32 estimated_return_time     # Estimated seconds to reach base
string message                    # Confirmation or error message


================================================================================
MSG: geometry_msgs/Point
# This contains the position of a point in free space
float64 x
float64 y
float64 z
")

(setf (get nuclear_surveyor::EmergencyRecallResponse :md5sum-) "359ae60860a202f24a8fc5bdecca4f95")
(setf (get nuclear_surveyor::EmergencyRecallResponse :datatype-) "nuclear_surveyor/EmergencyRecallResponse")
(setf (get nuclear_surveyor::EmergencyRecallResponse :definition-)
      "# Force robot to return to base immediately

# Request - Recall parameters
string recall_reason              # Reason for emergency recall
bool abort_mission                # True = abort mission, False = pause for later resume

---

# Response - Recall acknowledgment
bool recall_initiated             # True if robot acknowledged and started return
geometry_msgs/Point return_target # Home base coordinates
float32 estimated_return_time     # Estimated seconds to reach base
string message                    # Confirmation or error message


================================================================================
MSG: geometry_msgs/Point
# This contains the position of a point in free space
float64 x
float64 y
float64 z
")



(provide :nuclear_surveyor/EmergencyRecall "359ae60860a202f24a8fc5bdecca4f95")


