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

class EmergencyRecallRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.recall_reason = null;
      this.abort_mission = null;
    }
    else {
      if (initObj.hasOwnProperty('recall_reason')) {
        this.recall_reason = initObj.recall_reason
      }
      else {
        this.recall_reason = '';
      }
      if (initObj.hasOwnProperty('abort_mission')) {
        this.abort_mission = initObj.abort_mission
      }
      else {
        this.abort_mission = false;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type EmergencyRecallRequest
    // Serialize message field [recall_reason]
    bufferOffset = _serializer.string(obj.recall_reason, buffer, bufferOffset);
    // Serialize message field [abort_mission]
    bufferOffset = _serializer.bool(obj.abort_mission, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type EmergencyRecallRequest
    let len;
    let data = new EmergencyRecallRequest(null);
    // Deserialize message field [recall_reason]
    data.recall_reason = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [abort_mission]
    data.abort_mission = _deserializer.bool(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.recall_reason);
    return length + 5;
  }

  static datatype() {
    // Returns string type for a service object
    return 'nuclear_surveyor/EmergencyRecallRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '9da33780bb62dc614a90f0c0a129f1fe';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # Force robot to return to base immediately
    
    # Request - Recall parameters
    string recall_reason              # Reason for emergency recall
    bool abort_mission                # True = abort mission, False = pause for later resume
    
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new EmergencyRecallRequest(null);
    if (msg.recall_reason !== undefined) {
      resolved.recall_reason = msg.recall_reason;
    }
    else {
      resolved.recall_reason = ''
    }

    if (msg.abort_mission !== undefined) {
      resolved.abort_mission = msg.abort_mission;
    }
    else {
      resolved.abort_mission = false
    }

    return resolved;
    }
};

class EmergencyRecallResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.recall_initiated = null;
      this.return_target = null;
      this.estimated_return_time = null;
      this.message = null;
    }
    else {
      if (initObj.hasOwnProperty('recall_initiated')) {
        this.recall_initiated = initObj.recall_initiated
      }
      else {
        this.recall_initiated = false;
      }
      if (initObj.hasOwnProperty('return_target')) {
        this.return_target = initObj.return_target
      }
      else {
        this.return_target = new geometry_msgs.msg.Point();
      }
      if (initObj.hasOwnProperty('estimated_return_time')) {
        this.estimated_return_time = initObj.estimated_return_time
      }
      else {
        this.estimated_return_time = 0.0;
      }
      if (initObj.hasOwnProperty('message')) {
        this.message = initObj.message
      }
      else {
        this.message = '';
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type EmergencyRecallResponse
    // Serialize message field [recall_initiated]
    bufferOffset = _serializer.bool(obj.recall_initiated, buffer, bufferOffset);
    // Serialize message field [return_target]
    bufferOffset = geometry_msgs.msg.Point.serialize(obj.return_target, buffer, bufferOffset);
    // Serialize message field [estimated_return_time]
    bufferOffset = _serializer.float32(obj.estimated_return_time, buffer, bufferOffset);
    // Serialize message field [message]
    bufferOffset = _serializer.string(obj.message, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type EmergencyRecallResponse
    let len;
    let data = new EmergencyRecallResponse(null);
    // Deserialize message field [recall_initiated]
    data.recall_initiated = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [return_target]
    data.return_target = geometry_msgs.msg.Point.deserialize(buffer, bufferOffset);
    // Deserialize message field [estimated_return_time]
    data.estimated_return_time = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [message]
    data.message = _deserializer.string(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.message);
    return length + 33;
  }

  static datatype() {
    // Returns string type for a service object
    return 'nuclear_surveyor/EmergencyRecallResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'e7fde1d64788998a50e875d545672755';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    
    # Response - Recall acknowledgment
    bool recall_initiated             # True if robot acknowledged and started return
    geometry_msgs/Point return_target # Home base coordinates
    float32 estimated_return_time     # Estimated seconds to reach base
    string message                    # Confirmation or error message
    
    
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
    const resolved = new EmergencyRecallResponse(null);
    if (msg.recall_initiated !== undefined) {
      resolved.recall_initiated = msg.recall_initiated;
    }
    else {
      resolved.recall_initiated = false
    }

    if (msg.return_target !== undefined) {
      resolved.return_target = geometry_msgs.msg.Point.Resolve(msg.return_target)
    }
    else {
      resolved.return_target = new geometry_msgs.msg.Point()
    }

    if (msg.estimated_return_time !== undefined) {
      resolved.estimated_return_time = msg.estimated_return_time;
    }
    else {
      resolved.estimated_return_time = 0.0
    }

    if (msg.message !== undefined) {
      resolved.message = msg.message;
    }
    else {
      resolved.message = ''
    }

    return resolved;
    }
};

module.exports = {
  Request: EmergencyRecallRequest,
  Response: EmergencyRecallResponse,
  md5sum() { return '359ae60860a202f24a8fc5bdecca4f95'; },
  datatype() { return 'nuclear_surveyor/EmergencyRecall'; }
};
