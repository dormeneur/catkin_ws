// Auto-generated. Do not edit!

// (in-package nuclear_surveyor.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let geometry_msgs = _finder('geometry_msgs');
let std_msgs = _finder('std_msgs');

//-----------------------------------------------------------

class RobotHealth {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.header = null;
      this.total_exposure = null;
      this.exposure_limit = null;
      this.battery_level = null;
      this.emergency_return = null;
      this.current_zone = null;
      this.current_pose = null;
      this.operational_status = null;
      this.status_message = null;
    }
    else {
      if (initObj.hasOwnProperty('header')) {
        this.header = initObj.header
      }
      else {
        this.header = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('total_exposure')) {
        this.total_exposure = initObj.total_exposure
      }
      else {
        this.total_exposure = 0.0;
      }
      if (initObj.hasOwnProperty('exposure_limit')) {
        this.exposure_limit = initObj.exposure_limit
      }
      else {
        this.exposure_limit = 0.0;
      }
      if (initObj.hasOwnProperty('battery_level')) {
        this.battery_level = initObj.battery_level
      }
      else {
        this.battery_level = 0.0;
      }
      if (initObj.hasOwnProperty('emergency_return')) {
        this.emergency_return = initObj.emergency_return
      }
      else {
        this.emergency_return = false;
      }
      if (initObj.hasOwnProperty('current_zone')) {
        this.current_zone = initObj.current_zone
      }
      else {
        this.current_zone = '';
      }
      if (initObj.hasOwnProperty('current_pose')) {
        this.current_pose = initObj.current_pose
      }
      else {
        this.current_pose = new geometry_msgs.msg.Pose();
      }
      if (initObj.hasOwnProperty('operational_status')) {
        this.operational_status = initObj.operational_status
      }
      else {
        this.operational_status = 0;
      }
      if (initObj.hasOwnProperty('status_message')) {
        this.status_message = initObj.status_message
      }
      else {
        this.status_message = '';
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type RobotHealth
    // Serialize message field [header]
    bufferOffset = std_msgs.msg.Header.serialize(obj.header, buffer, bufferOffset);
    // Serialize message field [total_exposure]
    bufferOffset = _serializer.float32(obj.total_exposure, buffer, bufferOffset);
    // Serialize message field [exposure_limit]
    bufferOffset = _serializer.float32(obj.exposure_limit, buffer, bufferOffset);
    // Serialize message field [battery_level]
    bufferOffset = _serializer.float32(obj.battery_level, buffer, bufferOffset);
    // Serialize message field [emergency_return]
    bufferOffset = _serializer.bool(obj.emergency_return, buffer, bufferOffset);
    // Serialize message field [current_zone]
    bufferOffset = _serializer.string(obj.current_zone, buffer, bufferOffset);
    // Serialize message field [current_pose]
    bufferOffset = geometry_msgs.msg.Pose.serialize(obj.current_pose, buffer, bufferOffset);
    // Serialize message field [operational_status]
    bufferOffset = _serializer.uint8(obj.operational_status, buffer, bufferOffset);
    // Serialize message field [status_message]
    bufferOffset = _serializer.string(obj.status_message, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type RobotHealth
    let len;
    let data = new RobotHealth(null);
    // Deserialize message field [header]
    data.header = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [total_exposure]
    data.total_exposure = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [exposure_limit]
    data.exposure_limit = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [battery_level]
    data.battery_level = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [emergency_return]
    data.emergency_return = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [current_zone]
    data.current_zone = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [current_pose]
    data.current_pose = geometry_msgs.msg.Pose.deserialize(buffer, bufferOffset);
    // Deserialize message field [operational_status]
    data.operational_status = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [status_message]
    data.status_message = _deserializer.string(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.header);
    length += _getByteLength(object.current_zone);
    length += _getByteLength(object.status_message);
    return length + 78;
  }

  static datatype() {
    // Returns string type for a message object
    return 'nuclear_surveyor/RobotHealth';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '0977ce8c0ca9bc6ce9a8f4831f16215a';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # Robot safety and operational status
    
    # Standard header for timestamp
    Header header
    
    # Cumulative radiation dose absorbed (μSv)
    float32 total_exposure
    
    # Maximum allowed exposure threshold (μSv)
    float32 exposure_limit
    
    # Battery percentage (0-100)
    float32 battery_level
    
    # True if robot is returning to base due to safety limits
    bool emergency_return
    
    # Current survey zone ID
    string current_zone
    
    # Robot position and orientation
    geometry_msgs/Pose current_pose
    
    # Operational status classification
    uint8 operational_status
    
    # Constants for operational_status
    uint8 NORMAL=0
    uint8 CAUTION=1
    uint8 CRITICAL=2
    uint8 EMERGENCY=3
    
    # Human-readable status message
    string status_message
    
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
    MSG: geometry_msgs/Pose
    # A representation of pose in free space, composed of position and orientation. 
    Point position
    Quaternion orientation
    
    ================================================================================
    MSG: geometry_msgs/Point
    # This contains the position of a point in free space
    float64 x
    float64 y
    float64 z
    
    ================================================================================
    MSG: geometry_msgs/Quaternion
    # This represents an orientation in free space in quaternion form.
    
    float64 x
    float64 y
    float64 z
    float64 w
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new RobotHealth(null);
    if (msg.header !== undefined) {
      resolved.header = std_msgs.msg.Header.Resolve(msg.header)
    }
    else {
      resolved.header = new std_msgs.msg.Header()
    }

    if (msg.total_exposure !== undefined) {
      resolved.total_exposure = msg.total_exposure;
    }
    else {
      resolved.total_exposure = 0.0
    }

    if (msg.exposure_limit !== undefined) {
      resolved.exposure_limit = msg.exposure_limit;
    }
    else {
      resolved.exposure_limit = 0.0
    }

    if (msg.battery_level !== undefined) {
      resolved.battery_level = msg.battery_level;
    }
    else {
      resolved.battery_level = 0.0
    }

    if (msg.emergency_return !== undefined) {
      resolved.emergency_return = msg.emergency_return;
    }
    else {
      resolved.emergency_return = false
    }

    if (msg.current_zone !== undefined) {
      resolved.current_zone = msg.current_zone;
    }
    else {
      resolved.current_zone = ''
    }

    if (msg.current_pose !== undefined) {
      resolved.current_pose = geometry_msgs.msg.Pose.Resolve(msg.current_pose)
    }
    else {
      resolved.current_pose = new geometry_msgs.msg.Pose()
    }

    if (msg.operational_status !== undefined) {
      resolved.operational_status = msg.operational_status;
    }
    else {
      resolved.operational_status = 0
    }

    if (msg.status_message !== undefined) {
      resolved.status_message = msg.status_message;
    }
    else {
      resolved.status_message = ''
    }

    return resolved;
    }
};

// Constants for message
RobotHealth.Constants = {
  NORMAL: 0,
  CAUTION: 1,
  CRITICAL: 2,
  EMERGENCY: 3,
}

module.exports = RobotHealth;
