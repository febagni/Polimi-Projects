;; Auto-generated. Do not edit!


(when (boundp 'first_project::ResetOdom)
  (if (not (find-package "FIRST_PROJECT"))
    (make-package "FIRST_PROJECT"))
  (shadow 'ResetOdom (find-package "FIRST_PROJECT")))
(unless (find-package "FIRST_PROJECT::RESETODOM")
  (make-package "FIRST_PROJECT::RESETODOM"))
(unless (find-package "FIRST_PROJECT::RESETODOMREQUEST")
  (make-package "FIRST_PROJECT::RESETODOMREQUEST"))
(unless (find-package "FIRST_PROJECT::RESETODOMRESPONSE")
  (make-package "FIRST_PROJECT::RESETODOMRESPONSE"))

(in-package "ROS")





(defclass first_project::ResetOdomRequest
  :super ros::object
  :slots ())

(defmethod first_project::ResetOdomRequest
  (:init
   (&key
    )
   (send-super :init)
   self)
  (:serialization-length
   ()
   (+
    0
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;;
   self)
  )

(defclass first_project::ResetOdomResponse
  :super ros::object
  :slots (_resetted ))

(defmethod first_project::ResetOdomResponse
  (:init
   (&key
    ((:resetted __resetted) nil)
    )
   (send-super :init)
   (setq _resetted __resetted)
   self)
  (:resetted
   (&optional (__resetted :null))
   (if (not (eq __resetted :null)) (setq _resetted __resetted)) _resetted)
  (:serialization-length
   ()
   (+
    ;; bool _resetted
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _resetted
       (if _resetted (write-byte -1 s) (write-byte 0 s))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _resetted
     (setq _resetted (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;;
   self)
  )

(defclass first_project::ResetOdom
  :super ros::object
  :slots ())

(setf (get first_project::ResetOdom :md5sum-) "018a2998f38d6a4605b80747930e74ce")
(setf (get first_project::ResetOdom :datatype-) "first_project/ResetOdom")
(setf (get first_project::ResetOdom :request) first_project::ResetOdomRequest)
(setf (get first_project::ResetOdom :response) first_project::ResetOdomResponse)

(defmethod first_project::ResetOdomRequest
  (:response () (instance first_project::ResetOdomResponse :init)))

(setf (get first_project::ResetOdomRequest :md5sum-) "018a2998f38d6a4605b80747930e74ce")
(setf (get first_project::ResetOdomRequest :datatype-) "first_project/ResetOdomRequest")
(setf (get first_project::ResetOdomRequest :definition-)
      "---
bool resetted
 
")

(setf (get first_project::ResetOdomResponse :md5sum-) "018a2998f38d6a4605b80747930e74ce")
(setf (get first_project::ResetOdomResponse :datatype-) "first_project/ResetOdomResponse")
(setf (get first_project::ResetOdomResponse :definition-)
      "---
bool resetted
 
")



(provide :first_project/ResetOdom "018a2998f38d6a4605b80747930e74ce")


