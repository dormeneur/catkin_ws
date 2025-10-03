// Auto-generated. Do not edit!

// (in-package nuclear_surveyor.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let std_msgs = _finder('std_msgs');
let geometry_msgs = _finder('geometry_msgs');

//-----------------------------------------------------------

class RadiationReading {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.header = null;
      this.location = null;
      this.dose_rate = null;
      this.cumulative_exposure = null;
      this.danger_level = null;
      this.zone_id = null;
    }
    else {
      if (initObj.hasOwnProperty('header')) {
        this.header = initObj.header
      }
      else {
        this.header = new std_msgs.msg.Header();
      }
      if (initObj.hasOwnProperty('location')) {
        this.location = initObj.location
      }
      else {
        this.location = new geometry_msgs.msg.Point();
      }
      if (initObj.hasOwnProperty('dose_rate')) {
        this.dose_rate = initObj.dose_rate
      }
      else {
        this.dose_rate = 0.0;
      }
      if (initObj.hasOwnProperty('cumulative_exposure')) {
        this.cumulative_exposure = initObj.cumulative_exposure
      }
      else {
        this.cumulative_exposure = 0.0;
      }
      if (initObj.hasOwnProperty('danger_level')) {
        this.danger_level = initObj.danger_level
      }
      else {
        this.danger_level = 0;
      }
      if (initObj.hasOwnProperty('zone_id')) {
        this.zone_id = initObj.zone_id
      }
      else {
        this.zone_id = '';
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type RadiationReading
    // Serialize message field [header]
    bufferOffset = std_msgs.msg.Header.serialize(obj.header, buffer, bufferOffset);
    // Serialize message field [location]
    bufferOffset = geometry_msgs.msg.Point.serialize(obj.location, buffer, bufferOffset);
    // Serialize message field [dose_rate]
    bufferOffset = _serializer.float32(obj.dose_rate, buffer, bufferOffset);
    // Serialize message field [cumulative_exposure]
    bufferOffset = _serializer.float32(obj.cumulative_exposure, buffer, bufferOffset);
    // Serialize message field [danger_level]
    bufferOffset = _serializer.uint8(obj.danger_level, buffer, bufferOffset);
    // Serialize message field [zone_id]
    bufferOffset = _serializer.string(obj.zone_id, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type RadiationReading
    let len;
    let data = new RadiationReading(null);
    // Deserialize message field [header]
    data.header = std_msgs.msg.Header.deserialize(buffer, bufferOffset);
    // Deserialize message field [location]
    data.location = geometry_msgs.msg.Point.deserialize(buffer, bufferOffset);
    // Deserialize message field [dose_rate]
    data.dose_rate = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [cumulative_exposure]
    data.cumulative_exposure = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [danger_level]
    data.danger_level = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [zone_id]
    data.zone_id = _deserializer.string(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += std_msgs.msg.Header.getMessageSize(object.header);
    length += _getByteLength(object.zone_id);
    return length + 37;
  }

  static datatype() {
    // Returns string type for a message object
    return 'nuclear_surveyor/RadiationReading';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '0cb70d393e05d6723854a6759c716e9f';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # Radiation sensor reading with location data
    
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
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new RadiationReading(null);
    if (msg.header !== undefined) {
      resolved.header = std_msgs.msg.Header.Resolve(msg.header)
    }
    else {
      resolved.header = new std_msgs.msg.Header()
    }

    if (msg.location !== undefined) {
      resolved.location = geometry_msgs.msg.Point.Resolve(msg.location)
    }
    else {
      resolved.location = new geometry_msgs.msg.Point()
    }

    if (msg.dose_rate !== undefined) {
      resolved.dose_rate = msg.dose_rate;
    }
    else {
      resolved.dose_rate = 0.0
    }

    if (msg.cumulative_exposure !== undefined) {
      resolved.cumulative_exposure = msg.cumulative_exposure;
    }
    else {
      resolved.cumulative_exposure = 0.0
    }

    if (msg.danger_level !== undefined) {
      resolved.danger_level = msg.danger_level;
    }
    else {
      resolved.danger_level = 0
    }

    if (msg.zone_id !== undefined) {
      resolved.zone_id = msg.zone_id;
    }
    else {
      resolved.zone_id = ''
    }

    return resolved;
    }
};

// Constants for message
RadiationReading.Constants = {
  SAFE: 0,
  CAUTION: 1,
  DANGER: 2,
  CRITICAL: 3,
}

module.exports = RadiationReading;
