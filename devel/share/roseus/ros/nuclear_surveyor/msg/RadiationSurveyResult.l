;; Auto-generated. Do not edit!


(when (boundp 'nuclear_surveyor::RadiationSurveyResult)
  (if (not (find-package "NUCLEAR_SURVEYOR"))
    (make-package "NUCLEAR_SURVEYOR"))
  (shadow 'RadiationSurveyResult (find-package "NUCLEAR_SURVEYOR")))
(unless (find-package "NUCLEAR_SURVEYOR::RADIATIONSURVEYRESULT")
  (make-package "NUCLEAR_SURVEYOR::RADIATIONSURVEYRESULT"))

(in-package "ROS")
;;//! \htmlinclude RadiationSurveyResult.msg.html
(if (not (find-package "GEOMETRY_MSGS"))
  (ros::roseus-add-msgs "geometry_msgs"))


(defclass nuclear_surveyor::RadiationSurveyResult
  :super ros::object
  :slots (_survey_completed _aborted_due_to_exposure _aborted_due_to_error _waypoints_surveyed _max_radiation_detected _total_exposure_accumulated _hotspot_locations _survey_duration _completion_report ))

(defmethod nuclear_surveyor::RadiationSurveyResult
  (:init
   (&key
    ((:survey_completed __survey_completed) nil)
    ((:aborted_due_to_exposure __aborted_due_to_exposure) nil)
    ((:aborted_due_to_error __aborted_due_to_error) nil)
    ((:waypoints_surveyed __waypoints_surveyed) 0)
    ((:max_radiation_detected __max_radiation_detected) 0.0)
    ((:total_exposure_accumulated __total_exposure_accumulated) 0.0)
    ((:hotspot_locations __hotspot_locations) ())
    ((:survey_duration __survey_duration) 0.0)
    ((:completion_report __completion_report) "")
    )
   (send-super :init)
   (setq _survey_completed __survey_completed)
   (setq _aborted_due_to_exposure __aborted_due_to_exposure)
   (setq _aborted_due_to_error __aborted_due_to_error)
   (setq _waypoints_surveyed (round __waypoints_surveyed))
   (setq _max_radiation_detected (float __max_radiation_detected))
   (setq _total_exposure_accumulated (float __total_exposure_accumulated))
   (setq _hotspot_locations __hotspot_locations)
   (setq _survey_duration (float __survey_duration))
   (setq _completion_report (string __completion_report))
   self)
  (:survey_completed
   (&optional (__survey_completed :null))
   (if (not (eq __survey_completed :null)) (setq _survey_completed __survey_completed)) _survey_completed)
  (:aborted_due_to_exposure
   (&optional (__aborted_due_to_exposure :null))
   (if (not (eq __aborted_due_to_exposure :null)) (setq _aborted_due_to_exposure __aborted_due_to_exposure)) _aborted_due_to_exposure)
  (:aborted_due_to_error
   (&optional (__aborted_due_to_error :null))
   (if (not (eq __aborted_due_to_error :null)) (setq _aborted_due_to_error __aborted_due_to_error)) _aborted_due_to_error)
  (:waypoints_surveyed
   (&optional __waypoints_surveyed)
   (if __waypoints_surveyed (setq _waypoints_surveyed __waypoints_surveyed)) _waypoints_surveyed)
  (:max_radiation_detected
   (&optional __max_radiation_detected)
   (if __max_radiation_detected (setq _max_radiation_detected __max_radiation_detected)) _max_radiation_detected)
  (:total_exposure_accumulated
   (&optional __total_exposure_accumulated)
   (if __total_exposure_accumulated (setq _total_exposure_accumulated __total_exposure_accumulated)) _total_exposure_accumulated)
  (:hotspot_locations
   (&rest __hotspot_locations)
   (if (keywordp (car __hotspot_locations))
       (send* _hotspot_locations __hotspot_locations)
     (progn
       (if __hotspot_locations (setq _hotspot_locations (car __hotspot_locations)))
       _hotspot_locations)))
  (:survey_duration
   (&optional __survey_duration)
   (if __survey_duration (setq _survey_duration __survey_duration)) _survey_duration)
  (:completion_report
   (&optional __completion_report)
   (if __completion_report (setq _completion_report __completion_report)) _completion_report)
  (:serialization-length
   ()
   (+
    ;; bool _survey_completed
    1
    ;; bool _aborted_due_to_exposure
    1
    ;; bool _aborted_due_to_error
    1
    ;; int32 _waypoints_surveyed
    4
    ;; float32 _max_radiation_detected
    4
    ;; float32 _total_exposure_accumulated
    4
    ;; geometry_msgs/Point[] _hotspot_locations
    (apply #'+ (send-all _hotspot_locations :serialization-length)) 4
    ;; float32 _survey_duration
    4
    ;; string _completion_report
    4 (length _completion_report)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _survey_completed
       (if _survey_completed (write-byte -1 s) (write-byte 0 s))
     ;; bool _aborted_due_to_exposure
       (if _aborted_due_to_exposure (write-byte -1 s) (write-byte 0 s))
     ;; bool _aborted_due_to_error
       (if _aborted_due_to_error (write-byte -1 s) (write-byte 0 s))
     ;; int32 _waypoints_surveyed
       (write-long _waypoints_surveyed s)
     ;; float32 _max_radiation_detected
       (sys::poke _max_radiation_detected (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _total_exposure_accumulated
       (sys::poke _total_exposure_accumulated (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; geometry_msgs/Point[] _hotspot_locations
     (write-long (length _hotspot_locations) s)
     (dolist (elem _hotspot_locations)
       (send elem :serialize s)
       )
     ;; float32 _survey_duration
       (sys::poke _survey_duration (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; string _completion_report
       (write-long (length _completion_report) s) (princ _completion_report s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _survey_completed
     (setq _survey_completed (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; bool _aborted_due_to_exposure
     (setq _aborted_due_to_exposure (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; bool _aborted_due_to_error
     (setq _aborted_due_to_error (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; int32 _waypoints_surveyed
     (setq _waypoints_surveyed (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; float32 _max_radiation_detected
     (setq _max_radiation_detected (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _total_exposure_accumulated
     (setq _total_exposure_accumulated (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; geometry_msgs/Point[] _hotspot_locations
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _hotspot_locations (let (r) (dotimes (i n) (push (instance geometry_msgs::Point :init) r)) r))
     (dolist (elem- _hotspot_locations)
     (send elem- :deserialize buf ptr-) (incf ptr- (send elem- :serialization-length))
     ))
   ;; float32 _survey_duration
     (setq _survey_duration (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; string _completion_report
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _completion_report (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(setf (get nuclear_surveyor::RadiationSurveyResult :md5sum-) "9bd0d3cd5816941ba3c94adfff54cfd9")
(setf (get nuclear_surveyor::RadiationSurveyResult :datatype-) "nuclear_surveyor/RadiationSurveyResult")
(setf (get nuclear_surveyor::RadiationSurveyResult :definition-)
      "# ====== DO NOT MODIFY! AUTOGENERATED FROM AN ACTION DEFINITION ======

# Result - Mission outcome
bool survey_completed             # True if completed successfully
bool aborted_due_to_exposure      # True if stopped due to radiation limits
bool aborted_due_to_error         # True if stopped due to technical failure
int32 waypoints_surveyed          # Number of points successfully surveyed
float32 max_radiation_detected    # Highest dose rate found (μSv/h)
float32 total_exposure_accumulated # Total dose absorbed during mission (μSv)
geometry_msgs/Point[] hotspot_locations  # Coordinates of dangerous zones found
float32 survey_duration           # Total mission time elapsed (seconds)
string completion_report          # Detailed summary of mission


================================================================================
MSG: geometry_msgs/Point
# This contains the position of a point in free space
float64 x
float64 y
float64 z

")



(provide :nuclear_surveyor/RadiationSurveyResult "9bd0d3cd5816941ba3c94adfff54cfd9")


