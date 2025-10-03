;; Auto-generated. Do not edit!


(when (boundp 'nuclear_surveyor::SetSurveyArea)
  (if (not (find-package "NUCLEAR_SURVEYOR"))
    (make-package "NUCLEAR_SURVEYOR"))
  (shadow 'SetSurveyArea (find-package "NUCLEAR_SURVEYOR")))
(unless (find-package "NUCLEAR_SURVEYOR::SETSURVEYAREA")
  (make-package "NUCLEAR_SURVEYOR::SETSURVEYAREA"))
(unless (find-package "NUCLEAR_SURVEYOR::SETSURVEYAREAREQUEST")
  (make-package "NUCLEAR_SURVEYOR::SETSURVEYAREAREQUEST"))
(unless (find-package "NUCLEAR_SURVEYOR::SETSURVEYAREARESPONSE")
  (make-package "NUCLEAR_SURVEYOR::SETSURVEYAREARESPONSE"))

(in-package "ROS")



(if (not (find-package "GEOMETRY_MSGS"))
  (ros::roseus-add-msgs "geometry_msgs"))


(defclass nuclear_surveyor::SetSurveyAreaRequest
  :super ros::object
  :slots (_min_x _max_x _min_y _max_y _grid_resolution _max_exposure_limit ))

(defmethod nuclear_surveyor::SetSurveyAreaRequest
  (:init
   (&key
    ((:min_x __min_x) 0.0)
    ((:max_x __max_x) 0.0)
    ((:min_y __min_y) 0.0)
    ((:max_y __max_y) 0.0)
    ((:grid_resolution __grid_resolution) 0.0)
    ((:max_exposure_limit __max_exposure_limit) 0.0)
    )
   (send-super :init)
   (setq _min_x (float __min_x))
   (setq _max_x (float __max_x))
   (setq _min_y (float __min_y))
   (setq _max_y (float __max_y))
   (setq _grid_resolution (float __grid_resolution))
   (setq _max_exposure_limit (float __max_exposure_limit))
   self)
  (:min_x
   (&optional __min_x)
   (if __min_x (setq _min_x __min_x)) _min_x)
  (:max_x
   (&optional __max_x)
   (if __max_x (setq _max_x __max_x)) _max_x)
  (:min_y
   (&optional __min_y)
   (if __min_y (setq _min_y __min_y)) _min_y)
  (:max_y
   (&optional __max_y)
   (if __max_y (setq _max_y __max_y)) _max_y)
  (:grid_resolution
   (&optional __grid_resolution)
   (if __grid_resolution (setq _grid_resolution __grid_resolution)) _grid_resolution)
  (:max_exposure_limit
   (&optional __max_exposure_limit)
   (if __max_exposure_limit (setq _max_exposure_limit __max_exposure_limit)) _max_exposure_limit)
  (:serialization-length
   ()
   (+
    ;; float32 _min_x
    4
    ;; float32 _max_x
    4
    ;; float32 _min_y
    4
    ;; float32 _max_y
    4
    ;; float32 _grid_resolution
    4
    ;; float32 _max_exposure_limit
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; float32 _min_x
       (sys::poke _min_x (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _max_x
       (sys::poke _max_x (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _min_y
       (sys::poke _min_y (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _max_y
       (sys::poke _max_y (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _grid_resolution
       (sys::poke _grid_resolution (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _max_exposure_limit
       (sys::poke _max_exposure_limit (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; float32 _min_x
     (setq _min_x (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _max_x
     (setq _max_x (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _min_y
     (setq _min_y (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _max_y
     (setq _max_y (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _grid_resolution
     (setq _grid_resolution (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _max_exposure_limit
     (setq _max_exposure_limit (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;;
   self)
  )

(defclass nuclear_surveyor::SetSurveyAreaResponse
  :super ros::object
  :slots (_success _estimated_waypoints _estimated_duration _message _waypoint_preview ))

(defmethod nuclear_surveyor::SetSurveyAreaResponse
  (:init
   (&key
    ((:success __success) nil)
    ((:estimated_waypoints __estimated_waypoints) 0)
    ((:estimated_duration __estimated_duration) 0.0)
    ((:message __message) "")
    ((:waypoint_preview __waypoint_preview) ())
    )
   (send-super :init)
   (setq _success __success)
   (setq _estimated_waypoints (round __estimated_waypoints))
   (setq _estimated_duration (float __estimated_duration))
   (setq _message (string __message))
   (setq _waypoint_preview __waypoint_preview)
   self)
  (:success
   (&optional (__success :null))
   (if (not (eq __success :null)) (setq _success __success)) _success)
  (:estimated_waypoints
   (&optional __estimated_waypoints)
   (if __estimated_waypoints (setq _estimated_waypoints __estimated_waypoints)) _estimated_waypoints)
  (:estimated_duration
   (&optional __estimated_duration)
   (if __estimated_duration (setq _estimated_duration __estimated_duration)) _estimated_duration)
  (:message
   (&optional __message)
   (if __message (setq _message __message)) _message)
  (:waypoint_preview
   (&rest __waypoint_preview)
   (if (keywordp (car __waypoint_preview))
       (send* _waypoint_preview __waypoint_preview)
     (progn
       (if __waypoint_preview (setq _waypoint_preview (car __waypoint_preview)))
       _waypoint_preview)))
  (:serialization-length
   ()
   (+
    ;; bool _success
    1
    ;; int32 _estimated_waypoints
    4
    ;; float32 _estimated_duration
    4
    ;; string _message
    4 (length _message)
    ;; geometry_msgs/Point[] _waypoint_preview
    (apply #'+ (send-all _waypoint_preview :serialization-length)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _success
       (if _success (write-byte -1 s) (write-byte 0 s))
     ;; int32 _estimated_waypoints
       (write-long _estimated_waypoints s)
     ;; float32 _estimated_duration
       (sys::poke _estimated_duration (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; string _message
       (write-long (length _message) s) (princ _message s)
     ;; geometry_msgs/Point[] _waypoint_preview
     (write-long (length _waypoint_preview) s)
     (dolist (elem _waypoint_preview)
       (send elem :serialize s)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _success
     (setq _success (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; int32 _estimated_waypoints
     (setq _estimated_waypoints (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; float32 _estimated_duration
     (setq _estimated_duration (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; string _message
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _message (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; geometry_msgs/Point[] _waypoint_preview
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _waypoint_preview (let (r) (dotimes (i n) (push (instance geometry_msgs::Point :init) r)) r))
     (dolist (elem- _waypoint_preview)
     (send elem- :deserialize buf ptr-) (incf ptr- (send elem- :serialization-length))
     ))
   ;;
   self)
  )

(defclass nuclear_surveyor::SetSurveyArea
  :super ros::object
  :slots ())

(setf (get nuclear_surveyor::SetSurveyArea :md5sum-) "d12b966a6def4061fe3b670fe380b6d8")
(setf (get nuclear_surveyor::SetSurveyArea :datatype-) "nuclear_surveyor/SetSurveyArea")
(setf (get nuclear_surveyor::SetSurveyArea :request) nuclear_surveyor::SetSurveyAreaRequest)
(setf (get nuclear_surveyor::SetSurveyArea :response) nuclear_surveyor::SetSurveyAreaResponse)

(defmethod nuclear_surveyor::SetSurveyAreaRequest
  (:response () (instance nuclear_surveyor::SetSurveyAreaResponse :init)))

(setf (get nuclear_surveyor::SetSurveyAreaRequest :md5sum-) "d12b966a6def4061fe3b670fe380b6d8")
(setf (get nuclear_surveyor::SetSurveyAreaRequest :datatype-) "nuclear_surveyor/SetSurveyAreaRequest")
(setf (get nuclear_surveyor::SetSurveyAreaRequest :definition-)
      "# Define rectangular survey area and grid resolution

# Request - Survey area boundaries
float32 min_x                     # Minimum X coordinate (meters)
float32 max_x                     # Maximum X coordinate (meters)
float32 min_y                     # Minimum Y coordinate (meters)
float32 max_y                     # Maximum Y coordinate (meters)
float32 grid_resolution           # Distance between survey points (meters)
float32 max_exposure_limit        # Safety threshold (μSv)

---

# Response - Configuration result
bool success                      # True if area parameters are valid
int32 estimated_waypoints         # Number of survey points to be covered
float32 estimated_duration        # Estimated completion time (minutes)
string message                    # Status or error description
geometry_msgs/Point[] waypoint_preview  # Preview of first 10 waypoints


================================================================================
MSG: geometry_msgs/Point
# This contains the position of a point in free space
float64 x
float64 y
float64 z
")

(setf (get nuclear_surveyor::SetSurveyAreaResponse :md5sum-) "d12b966a6def4061fe3b670fe380b6d8")
(setf (get nuclear_surveyor::SetSurveyAreaResponse :datatype-) "nuclear_surveyor/SetSurveyAreaResponse")
(setf (get nuclear_surveyor::SetSurveyAreaResponse :definition-)
      "# Define rectangular survey area and grid resolution

# Request - Survey area boundaries
float32 min_x                     # Minimum X coordinate (meters)
float32 max_x                     # Maximum X coordinate (meters)
float32 min_y                     # Minimum Y coordinate (meters)
float32 max_y                     # Maximum Y coordinate (meters)
float32 grid_resolution           # Distance between survey points (meters)
float32 max_exposure_limit        # Safety threshold (μSv)

---

# Response - Configuration result
bool success                      # True if area parameters are valid
int32 estimated_waypoints         # Number of survey points to be covered
float32 estimated_duration        # Estimated completion time (minutes)
string message                    # Status or error description
geometry_msgs/Point[] waypoint_preview  # Preview of first 10 waypoints


================================================================================
MSG: geometry_msgs/Point
# This contains the position of a point in free space
float64 x
float64 y
float64 z
")



(provide :nuclear_surveyor/SetSurveyArea "d12b966a6def4061fe3b670fe380b6d8")


