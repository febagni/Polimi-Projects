; Auto-generated. Do not edit!


(cl:in-package first_project-srv)


;//! \htmlinclude ResetOdom-request.msg.html

(cl:defclass <ResetOdom-request> (roslisp-msg-protocol:ros-message)
  ()
)

(cl:defclass ResetOdom-request (<ResetOdom-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <ResetOdom-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'ResetOdom-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name first_project-srv:<ResetOdom-request> is deprecated: use first_project-srv:ResetOdom-request instead.")))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <ResetOdom-request>) ostream)
  "Serializes a message object of type '<ResetOdom-request>"
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <ResetOdom-request>) istream)
  "Deserializes a message object of type '<ResetOdom-request>"
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<ResetOdom-request>)))
  "Returns string type for a service object of type '<ResetOdom-request>"
  "first_project/ResetOdomRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ResetOdom-request)))
  "Returns string type for a service object of type 'ResetOdom-request"
  "first_project/ResetOdomRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<ResetOdom-request>)))
  "Returns md5sum for a message object of type '<ResetOdom-request>"
  "018a2998f38d6a4605b80747930e74ce")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'ResetOdom-request)))
  "Returns md5sum for a message object of type 'ResetOdom-request"
  "018a2998f38d6a4605b80747930e74ce")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<ResetOdom-request>)))
  "Returns full string definition for message of type '<ResetOdom-request>"
  (cl:format cl:nil "~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'ResetOdom-request)))
  "Returns full string definition for message of type 'ResetOdom-request"
  (cl:format cl:nil "~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <ResetOdom-request>))
  (cl:+ 0
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <ResetOdom-request>))
  "Converts a ROS message object to a list"
  (cl:list 'ResetOdom-request
))
;//! \htmlinclude ResetOdom-response.msg.html

(cl:defclass <ResetOdom-response> (roslisp-msg-protocol:ros-message)
  ((resetted
    :reader resetted
    :initarg :resetted
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass ResetOdom-response (<ResetOdom-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <ResetOdom-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'ResetOdom-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name first_project-srv:<ResetOdom-response> is deprecated: use first_project-srv:ResetOdom-response instead.")))

(cl:ensure-generic-function 'resetted-val :lambda-list '(m))
(cl:defmethod resetted-val ((m <ResetOdom-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader first_project-srv:resetted-val is deprecated.  Use first_project-srv:resetted instead.")
  (resetted m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <ResetOdom-response>) ostream)
  "Serializes a message object of type '<ResetOdom-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'resetted) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <ResetOdom-response>) istream)
  "Deserializes a message object of type '<ResetOdom-response>"
    (cl:setf (cl:slot-value msg 'resetted) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<ResetOdom-response>)))
  "Returns string type for a service object of type '<ResetOdom-response>"
  "first_project/ResetOdomResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ResetOdom-response)))
  "Returns string type for a service object of type 'ResetOdom-response"
  "first_project/ResetOdomResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<ResetOdom-response>)))
  "Returns md5sum for a message object of type '<ResetOdom-response>"
  "018a2998f38d6a4605b80747930e74ce")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'ResetOdom-response)))
  "Returns md5sum for a message object of type 'ResetOdom-response"
  "018a2998f38d6a4605b80747930e74ce")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<ResetOdom-response>)))
  "Returns full string definition for message of type '<ResetOdom-response>"
  (cl:format cl:nil "bool resetted~% ~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'ResetOdom-response)))
  "Returns full string definition for message of type 'ResetOdom-response"
  (cl:format cl:nil "bool resetted~% ~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <ResetOdom-response>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <ResetOdom-response>))
  "Converts a ROS message object to a list"
  (cl:list 'ResetOdom-response
    (cl:cons ':resetted (resetted msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'ResetOdom)))
  'ResetOdom-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'ResetOdom)))
  'ResetOdom-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ResetOdom)))
  "Returns string type for a service object of type '<ResetOdom>"
  "first_project/ResetOdom")