
(cl:in-package :asdf)

(defsystem "nuclear_surveyor-srv"
  :depends-on (:roslisp-msg-protocol :roslisp-utils :geometry_msgs-msg
)
  :components ((:file "_package")
    (:file "EmergencyRecall" :depends-on ("_package_EmergencyRecall"))
    (:file "_package_EmergencyRecall" :depends-on ("_package"))
    (:file "SetSurveyArea" :depends-on ("_package_SetSurveyArea"))
    (:file "_package_SetSurveyArea" :depends-on ("_package"))
  ))