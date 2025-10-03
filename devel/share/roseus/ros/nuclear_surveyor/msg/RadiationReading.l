;; Auto-generated. Do not edit!


(when (boundp 'nuclear_surveyor::RadiationReading)
  (if (not (find-package "NUCLEAR_SURVEYOR"))
    (make-package "NUCLEAR_SURVEYOR"))
  (shadow 'RadiationReading (find-package "NUCLEAR_SURVEYOR")))
(unless (find-package "NUCLEAR_SURVEYOR::RADIATIONREADING")
  (make-package "NUCLEAR_SURVEYOR::RADIATIONREADING"))

(in-package "ROS")
;;//! \htmlinclude RadiationReading.msg.html
(if (not (find-package "GEOMETRY_MSGS"))
  (ros::roseus-add-msgs "geometry_msgs"))
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(intern "*SAFE*" (find-package "NUCLEAR_SURVEYOR::RADIATIONREADING"))
(shadow '*SAFE* (find-package "NUCLEAR_SURVEYOR::RADIATIONREADING"))
(defconstant nuclear_surveyor::RadiationReading::*SAFE* 0)
(intern "*CAUTION*" (find-package "NUCLEAR_SURVEYOR::RADIATIONREADING"))
(shadow '*CAUTION* (find-package "NUCLEAR_SURVEYOR::RADIATIONREADING"))
(defconstant nuclear_surveyor::RadiationReading::*CAUTION* 1)
(intern "*DANGER*" (find-package "NUCLEAR_SURVEYOR::RADIATIONREADING"))
(shadow '*DANGER* (find-package "NUCLEAR_SURVEYOR::RADIATIONREADING"))
(defconstant nuclear_surveyor::RadiationReading::*DANGER* 2)
(intern "*CRITICAL*" (find-package "NUCLEAR_SURVEYOR::RADIATIONREADING"))
(shadow '*CRITICAL* (find-package "NUCLEAR_SURVEYOR::RADIATIONREADING"))
(defconstant nuclear_surveyor::RadiationReading::*CRITICAL* 3)

(defun nuclear_surveyor::RadiationReading-to-symbol (const)
  (cond
        ((= const 0) 'nuclear_surveyor::RadiationReading::*SAFE*)
        ((= const 1) 'nuclear_surveyor::RadiationReading::*CAUTION*)
        ((= const 2) 'nuclear_surveyor::RadiationReading::*DANGER*)
        ((= const 3) 'nuclear_surveyor::RadiationReading::*CRITICAL*)
        (t nil)))

(defclass nuclear_surveyor::RadiationReading
  :super ros::object
  :slots (_header _location _dose_rate _cumulative_exposure _danger_level _zone_id ))

(defmethod nuclear_surveyor::RadiationReading
  (:init
   (&key
    ((:header __header) (instance std_msgs::Header :init))
    ((:location __location) (instance geometry_msgs::Point :init))
    ((:dose_rate __dose_rate) 0.0)
    ((:cumulative_exposure __cumulative_exposure) 0.0)
    ((:danger_level __danger_level) 0)
    ((:zone_id __zone_id) "")
    )
   (send-super :init)
   (setq _header __header)
   (setq _location __location)
   (setq _dose_rate (float __dose_rate))
   (setq _cumulative_exposure (float __cumulative_exposure))
   (setq _danger_level (round __danger_level))
   (setq _zone_id (string __zone_id))
   self)
  (:header
   (&rest __header)
   (if (keywordp (car __header))
       (send* _header __header)
     (progn
       (if __header (setq _header (car __header)))
       _header)))
  (:location
   (&rest __location)
   (if (keywordp (car __location))
       (send* _location __location)
     (progn
       (if __location (setq _location (car __location)))
       _location)))
  (:dose_rate
   (&optional __dose_rate)
   (if __dose_rate (setq _dose_rate __dose_rate)) _dose_rate)
  (:cumulative_exposure
   (&optional __cumulative_exposure)
   (if __cumulative_exposure (setq _cumulative_exposure __cumulative_exposure)) _cumulative_exposure)
  (:danger_level
   (&optional __danger_level)
   (if __danger_level (setq _danger_level __danger_level)) _danger_level)
  (:zone_id
   (&optional __zone_id)
   (if __zone_id (setq _zone_id __zone_id)) _zone_id)
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _header
    (send _header :serialization-length)
    ;; geometry_msgs/Point _location
    (send _location :serialization-length)
    ;; float32 _dose_rate
    4
    ;; float32 _cumulative_exposure
    4
    ;; uint8 _danger_level
    1
    ;; string _zone_id
    4 (length _zone_id)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _header
       (send _header :serialize s)
     ;; geometry_msgs/Point _location
       (send _location :serialize s)
     ;; float32 _dose_rate
       (sys::poke _dose_rate (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _cumulative_exposure
       (sys::poke _cumulative_exposure (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; uint8 _danger_level
       (write-byte _danger_level s)
     ;; string _zone_id
       (write-long (length _zone_id) s) (princ _zone_id s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _header
     (send _header :deserialize buf ptr-) (incf ptr- (send _header :serialization-length))
   ;; geometry_msgs/Point _location
     (send _location :deserialize buf ptr-) (incf ptr- (send _location :serialization-length))
   ;; float32 _dose_rate
     (setq _dose_rate (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _cumulative_exposure
     (setq _cumulative_exposure (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; uint8 _danger_level
     (setq _danger_level (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; string _zone_id
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _zone_id (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(setf (get nuclear_surveyor::RadiationReading :md5sum-) "0cb70d393e05d6723854a6759c716e9f")
(setf (get nuclear_surveyor::RadiationReading :datatype-) "nuclear_surveyor/RadiationReading")
(setf (get nuclear_surveyor::RadiationReading :definition-)
      "# Radiation sensor reading with location data

# Standard header for timestamp and frame
Header header

# Location where measurement was taken (3D position in world frame)
geometry_msgs/Point location

# Primary measurement - Current radiation level (μSv/h)
float32 dose_rate

# Cumulative exposure - Total absorbed since mission start (μSv)
float32 cumulative_exposure

# Danger level classification
uint8 danger_level

# Constants for danger_level
uint8 SAFE=0
uint8 CAUTION=1
uint8 DANGER=2
uint8 CRITICAL=3

# Identifier for zone/grid cell
string zone_id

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
MSG: geometry_msgs/Point
# This contains the position of a point in free space
float64 x
float64 y
float64 z

")



(provide :nuclear_surveyor/RadiationReading "0cb70d393e05d6723854a6759c716e9f")


