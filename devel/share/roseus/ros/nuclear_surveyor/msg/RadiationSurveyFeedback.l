;; Auto-generated. Do not edit!


(when (boundp 'nuclear_surveyor::RadiationSurveyFeedback)
  (if (not (find-package "NUCLEAR_SURVEYOR"))
    (make-package "NUCLEAR_SURVEYOR"))
  (shadow 'RadiationSurveyFeedback (find-package "NUCLEAR_SURVEYOR")))
(unless (find-package "NUCLEAR_SURVEYOR::RADIATIONSURVEYFEEDBACK")
  (make-package "NUCLEAR_SURVEYOR::RADIATIONSURVEYFEEDBACK"))

(in-package "ROS")
;;//! \htmlinclude RadiationSurveyFeedback.msg.html
(if (not (find-package "GEOMETRY_MSGS"))
  (ros::roseus-add-msgs "geometry_msgs"))


(defclass nuclear_surveyor::RadiationSurveyFeedback
  :super ros::object
  :slots (_waypoints_completed _waypoints_remaining _current_location _current_dose_rate _cumulative_exposure _progress_percentage _current_activity _estimated_time_remaining ))

(defmethod nuclear_surveyor::RadiationSurveyFeedback
  (:init
   (&key
    ((:waypoints_completed __waypoints_completed) 0)
    ((:waypoints_remaining __waypoints_remaining) 0)
    ((:current_location __current_location) (instance geometry_msgs::Point :init))
    ((:current_dose_rate __current_dose_rate) 0.0)
    ((:cumulative_exposure __cumulative_exposure) 0.0)
    ((:progress_percentage __progress_percentage) 0.0)
    ((:current_activity __current_activity) "")
    ((:estimated_time_remaining __estimated_time_remaining) 0.0)
    )
   (send-super :init)
   (setq _waypoints_completed (round __waypoints_completed))
   (setq _waypoints_remaining (round __waypoints_remaining))
   (setq _current_location __current_location)
   (setq _current_dose_rate (float __current_dose_rate))
   (setq _cumulative_exposure (float __cumulative_exposure))
   (setq _progress_percentage (float __progress_percentage))
   (setq _current_activity (string __current_activity))
   (setq _estimated_time_remaining (float __estimated_time_remaining))
   self)
  (:waypoints_completed
   (&optional __waypoints_completed)
   (if __waypoints_completed (setq _waypoints_completed __waypoints_completed)) _waypoints_completed)
  (:waypoints_remaining
   (&optional __waypoints_remaining)
   (if __waypoints_remaining (setq _waypoints_remaining __waypoints_remaining)) _waypoints_remaining)
  (:current_location
   (&rest __current_location)
   (if (keywordp (car __current_location))
       (send* _current_location __current_location)
     (progn
       (if __current_location (setq _current_location (car __current_location)))
       _current_location)))
  (:current_dose_rate
   (&optional __current_dose_rate)
   (if __current_dose_rate (setq _current_dose_rate __current_dose_rate)) _current_dose_rate)
  (:cumulative_exposure
   (&optional __cumulative_exposure)
   (if __cumulative_exposure (setq _cumulative_exposure __cumulative_exposure)) _cumulative_exposure)
  (:progress_percentage
   (&optional __progress_percentage)
   (if __progress_percentage (setq _progress_percentage __progress_percentage)) _progress_percentage)
  (:current_activity
   (&optional __current_activity)
   (if __current_activity (setq _current_activity __current_activity)) _current_activity)
  (:estimated_time_remaining
   (&optional __estimated_time_remaining)
   (if __estimated_time_remaining (setq _estimated_time_remaining __estimated_time_remaining)) _estimated_time_remaining)
  (:serialization-length
   ()
   (+
    ;; int32 _waypoints_completed
    4
    ;; int32 _waypoints_remaining
    4
    ;; geometry_msgs/Point _current_location
    (send _current_location :serialization-length)
    ;; float32 _current_dose_rate
    4
    ;; float32 _cumulative_exposure
    4
    ;; float32 _progress_percentage
    4
    ;; string _current_activity
    4 (length _current_activity)
    ;; float32 _estimated_time_remaining
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; int32 _waypoints_completed
       (write-long _waypoints_completed s)
     ;; int32 _waypoints_remaining
       (write-long _waypoints_remaining s)
     ;; geometry_msgs/Point _current_location
       (send _current_location :serialize s)
     ;; float32 _current_dose_rate
       (sys::poke _current_dose_rate (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _cumulative_exposure
       (sys::poke _cumulative_exposure (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _progress_percentage
       (sys::poke _progress_percentage (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; string _current_activity
       (write-long (length _current_activity) s) (princ _current_activity s)
     ;; float32 _estimated_time_remaining
       (sys::poke _estimated_time_remaining (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; int32 _waypoints_completed
     (setq _waypoints_completed (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; int32 _waypoints_remaining
     (setq _waypoints_remaining (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; geometry_msgs/Point _current_location
     (send _current_location :deserialize buf ptr-) (incf ptr- (send _current_location :serialization-length))
   ;; float32 _current_dose_rate
     (setq _current_dose_rate (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _cumulative_exposure
     (setq _cumulative_exposure (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _progress_percentage
     (setq _progress_percentage (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; string _current_activity
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _current_activity (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; float32 _estimated_time_remaining
     (setq _estimated_time_remaining (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;;
   self)
  )

(setf (get nuclear_surveyor::RadiationSurveyFeedback :md5sum-) "b826e973810f7ad4fdeef67e63242239")
(setf (get nuclear_surveyor::RadiationSurveyFeedback :datatype-) "nuclear_surveyor/RadiationSurveyFeedback")
(setf (get nuclear_surveyor::RadiationSurveyFeedback :definition-)
      "# ====== DO NOT MODIFY! AUTOGENERATED FROM AN ACTION DEFINITION ======

# Feedback - Real-time progress updates
int32 waypoints_completed         # Number of points surveyed so far
int32 waypoints_remaining         # Number of points left to survey
geometry_msgs/Point current_location  # Current robot position
float32 current_dose_rate         # Current radiation reading (μSv/h)
float32 cumulative_exposure       # Total exposure accumulated so far (μSv)
float32 progress_percentage       # Mission completion percentage (0-100%)
string current_activity           # Current action: \"navigating\", \"sampling\", \"avoiding_obstacle\", \"returning\"
float32 estimated_time_remaining  # Estimated minutes until completion


================================================================================
MSG: geometry_msgs/Point
# This contains the position of a point in free space
float64 x
float64 y
float64 z

")



(provide :nuclear_surveyor/RadiationSurveyFeedback "b826e973810f7ad4fdeef67e63242239")


