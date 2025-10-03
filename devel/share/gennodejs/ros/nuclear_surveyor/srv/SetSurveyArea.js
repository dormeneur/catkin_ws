// Auto-generated. Do not edit!

// (in-package nuclear_surveyor.srv)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------

let geometry_msgs = _finder('geometry_msgs');

//-----------------------------------------------------------

class SetSurveyAreaRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.min_x = null;
      this.max_x = null;
      this.min_y = null;
      this.max_y = null;
      this.grid_resolution = null;
      this.max_exposure_limit = null;
    }
    else {
      if (initObj.hasOwnProperty('min_x')) {
        this.min_x = initObj.min_x
      }
      else {
        this.min_x = 0.0;
      }
      if (initObj.hasOwnProperty('max_x')) {
        this.max_x = initObj.max_x
      }
      else {
        this.max_x = 0.0;
      }
      if (initObj.hasOwnProperty('min_y')) {
        this.min_y = initObj.min_y
      }
      else {
        this.min_y = 0.0;
      }
      if (initObj.hasOwnProperty('max_y')) {
        this.max_y = initObj.max_y
      }
      else {
        this.max_y = 0.0;
      }
      if (initObj.hasOwnProperty('grid_resolution')) {
        this.grid_resolution = initObj.grid_resolution
      }
      else {
        this.grid_resolution = 0.0;
      }
      if (initObj.hasOwnProperty('max_exposure_limit')) {
        this.max_exposure_limit = initObj.max_exposure_limit
      }
      else {
        this.max_exposure_limit = 0.0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type SetSurveyAreaRequest
    // Serialize message field [min_x]
    bufferOffset = _serializer.float32(obj.min_x, buffer, bufferOffset);
    // Serialize message field [max_x]
    bufferOffset = _serializer.float32(obj.max_x, buffer, bufferOffset);
    // Serialize message field [min_y]
    bufferOffset = _serializer.float32(obj.min_y, buffer, bufferOffset);
    // Serialize message field [max_y]
    bufferOffset = _serializer.float32(obj.max_y, buffer, bufferOffset);
    // Serialize message field [grid_resolution]
    bufferOffset = _serializer.float32(obj.grid_resolution, buffer, bufferOffset);
    // Serialize message field [max_exposure_limit]
    bufferOffset = _serializer.float32(obj.max_exposure_limit, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type SetSurveyAreaRequest
    let len;
    let data = new SetSurveyAreaRequest(null);
    // Deserialize message field [min_x]
    data.min_x = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [max_x]
    data.max_x = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [min_y]
    data.min_y = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [max_y]
    data.max_y = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [grid_resolution]
    data.grid_resolution = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [max_exposure_limit]
    data.max_exposure_limit = _deserializer.float32(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 24;
  }

  static datatype() {
    // Returns string type for a service object
    return 'nuclear_surveyor/SetSurveyAreaRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '9f43438a76b877c9af0f07ac0aaa8720';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # Define rectangular survey area and grid resolution
    
    # Request - Survey area boundaries
    float32 min_x                     # Minimum X coordinate (meters)
    float32 max_x                     # Maximum X coordinate (meters)
    float32 min_y                     # Minimum Y coordinate (meters)
    float32 max_y                     # Maximum Y coordinate (meters)
    float32 grid_resolution           # Distance between survey points (meters)
    float32 max_exposure_limit        # Safety threshold (μSv)
    
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new SetSurveyAreaRequest(null);
    if (msg.min_x !== undefined) {
      resolved.min_x = msg.min_x;
    }
    else {
      resolved.min_x = 0.0
    }

    if (msg.max_x !== undefined) {
      resolved.max_x = msg.max_x;
    }
    else {
      resolved.max_x = 0.0
    }

    if (msg.min_y !== undefined) {
      resolved.min_y = msg.min_y;
    }
    else {
      resolved.min_y = 0.0
    }

    if (msg.max_y !== undefined) {
      resolved.max_y = msg.max_y;
    }
    else {
      resolved.max_y = 0.0
    }

    if (msg.grid_resolution !== undefined) {
      resolved.grid_resolution = msg.grid_resolution;
    }
    else {
      resolved.grid_resolution = 0.0
    }

    if (msg.max_exposure_limit !== undefined) {
      resolved.max_exposure_limit = msg.max_exposure_limit;
    }
    else {
      resolved.max_exposure_limit = 0.0
    }

    return resolved;
    }
};

class SetSurveyAreaResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.success = null;
      this.estimated_waypoints = null;
      this.estimated_duration = null;
      this.message = null;
      this.waypoint_preview = null;
    }
    else {
      if (initObj.hasOwnProperty('success')) {
        this.success = initObj.success
      }
      else {
        this.success = false;
      }
      if (initObj.hasOwnProperty('estimated_waypoints')) {
        this.estimated_waypoints = initObj.estimated_waypoints
      }
      else {
        this.estimated_waypoints = 0;
      }
      if (initObj.hasOwnProperty('estimated_duration')) {
        this.estimated_duration = initObj.estimated_duration
      }
      else {
        this.estimated_duration = 0.0;
      }
      if (initObj.hasOwnProperty('message')) {
        this.message = initObj.message
      }
      else {
        this.message = '';
      }
      if (initObj.hasOwnProperty('waypoint_preview')) {
        this.waypoint_preview = initObj.waypoint_preview
      }
      else {
        this.waypoint_preview = [];
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type SetSurveyAreaResponse
    // Serialize message field [success]
    bufferOffset = _serializer.bool(obj.success, buffer, bufferOffset);
    // Serialize message field [estimated_waypoints]
    bufferOffset = _serializer.int32(obj.estimated_waypoints, buffer, bufferOffset);
    // Serialize message field [estimated_duration]
    bufferOffset = _serializer.float32(obj.estimated_duration, buffer, bufferOffset);
    // Serialize message field [message]
    bufferOffset = _serializer.string(obj.message, buffer, bufferOffset);
    // Serialize message field [waypoint_preview]
    // Serialize the length for message field [waypoint_preview]
    bufferOffset = _serializer.uint32(obj.waypoint_preview.length, buffer, bufferOffset);
    obj.waypoint_preview.forEach((val) => {
      bufferOffset = geometry_msgs.msg.Point.serialize(val, buffer, bufferOffset);
    });
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type SetSurveyAreaResponse
    let len;
    let data = new SetSurveyAreaResponse(null);
    // Deserialize message field [success]
    data.success = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [estimated_waypoints]
    data.estimated_waypoints = _deserializer.int32(buffer, bufferOffset);
    // Deserialize message field [estimated_duration]
    data.estimated_duration = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [message]
    data.message = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [waypoint_preview]
    // Deserialize array length for message field [waypoint_preview]
    len = _deserializer.uint32(buffer, bufferOffset);
    data.waypoint_preview = new Array(len);
    for (let i = 0; i < len; ++i) {
      data.waypoint_preview[i] = geometry_msgs.msg.Point.deserialize(buffer, bufferOffset)
    }
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.message);
    length += 24 * object.waypoint_preview.length;
    return length + 17;
  }

  static datatype() {
    // Returns string type for a service object
    return 'nuclear_surveyor/SetSurveyAreaResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'a21c8f21db092bef893ce0a13e95a07e';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    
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
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new SetSurveyAreaResponse(null);
    if (msg.success !== undefined) {
      resolved.success = msg.success;
    }
    else {
      resolved.success = false
    }

    if (msg.estimated_waypoints !== undefined) {
      resolved.estimated_waypoints = msg.estimated_waypoints;
    }
    else {
      resolved.estimated_waypoints = 0
    }

    if (msg.estimated_duration !== undefined) {
      resolved.estimated_duration = msg.estimated_duration;
    }
    else {
      resolved.estimated_duration = 0.0
    }

    if (msg.message !== undefined) {
      resolved.message = msg.message;
    }
    else {
      resolved.message = ''
    }

    if (msg.waypoint_preview !== undefined) {
      resolved.waypoint_preview = new Array(msg.waypoint_preview.length);
      for (let i = 0; i < resolved.waypoint_preview.length; ++i) {
        resolved.waypoint_preview[i] = geometry_msgs.msg.Point.Resolve(msg.waypoint_preview[i]);
      }
    }
    else {
      resolved.waypoint_preview = []
    }

    return resolved;
    }
};

module.exports = {
  Request: SetSurveyAreaRequest,
  Response: SetSurveyAreaResponse,
  md5sum() { return 'd12b966a6def4061fe3b670fe380b6d8'; },
  datatype() { return 'nuclear_surveyor/SetSurveyArea'; }
};
