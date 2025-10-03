;; Auto-generated. Do not edit!


(when (boundp 'q1::add)
  (if (not (find-package "Q1"))
    (make-package "Q1"))
  (shadow 'add (find-package "Q1")))
(unless (find-package "Q1::ADD")
  (make-package "Q1::ADD"))
(unless (find-package "Q1::ADDREQUEST")
  (make-package "Q1::ADDREQUEST"))
(unless (find-package "Q1::ADDRESPONSE")
  (make-package "Q1::ADDRESPONSE"))

(in-package "ROS")





(defclass q1::addRequest
  :super ros::object
  :slots (_a _b ))

(defmethod q1::addRequest
  (:init
   (&key
    ((:a __a) 0)
    ((:b __b) 0)
    )
   (send-super :init)
   (setq _a (round __a))
   (setq _b (round __b))
   self)
  (:a
   (&optional __a)
   (if __a (setq _a __a)) _a)
  (:b
   (&optional __b)
   (if __b (setq _b __b)) _b)
  (:serialization-length
   ()
   (+
    ;; int32 _a
    4
    ;; int32 _b
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; int32 _a
       (write-long _a s)
     ;; int32 _b
       (write-long _b s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; int32 _a
     (setq _a (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; int32 _b
     (setq _b (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;;
   self)
  )

(defclass q1::addResponse
  :super ros::object
  :slots (_add ))

(defmethod q1::addResponse
  (:init
   (&key
    ((:add __add) 0)
    )
   (send-super :init)
   (setq _add (round __add))
   self)
  (:add
   (&optional __add)
   (if __add (setq _add __add)) _add)
  (:serialization-length
   ()
   (+
    ;; int32 _add
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; int32 _add
       (write-long _add s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; int32 _add
     (setq _add (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;;
   self)
  )

(defclass q1::add
  :super ros::object
  :slots ())

(setf (get q1::add :md5sum-) "1518ea67c37d9c0e69530978c551a253")
(setf (get q1::add :datatype-) "q1/add")
(setf (get q1::add :request) q1::addRequest)
(setf (get q1::add :response) q1::addResponse)

(defmethod q1::addRequest
  (:response () (instance q1::addResponse :init)))

(setf (get q1::addRequest :md5sum-) "1518ea67c37d9c0e69530978c551a253")
(setf (get q1::addRequest :datatype-) "q1/addRequest")
(setf (get q1::addRequest :definition-)
      "int32 a
int32 b
---
int32 add

")

(setf (get q1::addResponse :md5sum-) "1518ea67c37d9c0e69530978c551a253")
(setf (get q1::addResponse :datatype-) "q1/addResponse")
(setf (get q1::addResponse :definition-)
      "int32 a
int32 b
---
int32 add

")



(provide :q1/add "1518ea67c37d9c0e69530978c551a253")


