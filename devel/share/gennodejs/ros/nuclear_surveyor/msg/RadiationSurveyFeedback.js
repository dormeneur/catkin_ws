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

//-----------------------------------------------------------

class RadiationSurveyFeedback {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.waypoints_completed = null;
      this.waypoints_remaining = null;
      this.current_location = null;
      this.current_dose_rate = null;
      this.cumulative_exposure = null;
      this.progress_percentage = null;
      this.current_activity = null;
      this.estimated_time_remaining = null;
    }
    else {
      if (initObj.hasOwnProperty('waypoints_completed')) {
        this.waypoints_completed = initObj.waypoints_completed
      }
      else {
        this.waypoints_completed = 0;
      }
      if (initObj.hasOwnProperty('waypoints_remaining')) {
        this.waypoints_remaining = initObj.waypoints_remaining
      }
      else {
        this.waypoints_remaining = 0;
      }
      if (initObj.hasOwnProperty('current_location')) {
        this.current_location = initObj.current_location
      }
      else {
        this.current_location = new geometry_msgs.msg.Point();
      }
      if (initObj.hasOwnProperty('current_dose_rate')) {
        this.current_dose_rate = initObj.current_dose_rate
      }
      else {
        this.current_dose_rate = 0.0;
      }
      if (initObj.hasOwnProperty('cumulative_exposure')) {
        this.cumulative_exposure = initObj.cumulative_exposure
      }
      else {
        this.cumulative_exposure = 0.0;
      }
      if (initObj.hasOwnProperty('progress_percentage')) {
        this.progress_percentage = initObj.progress_percentage
      }
      else {
        this.progress_percentage = 0.0;
      }
      if (initObj.hasOwnProperty('current_activity')) {
        this.current_activity = initObj.current_activity
      }
      else {
        this.current_activity = '';
      }
      if (initObj.hasOwnProperty('estimated_time_remaining')) {
        this.estimated_time_remaining = initObj.estimated_time_remaining
      }
      else {
        this.estimated_time_remaining = 0.0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type RadiationSurveyFeedback
    // Serialize message field [waypoints_completed]
    bufferOffset = _serializer.int32(obj.waypoints_completed, buffer, bufferOffset);
    // Serialize message field [waypoints_remaining]
    bufferOffset = _serializer.int32(obj.waypoints_remaining, buffer, bufferOffset);
    // Serialize message field [current_location]
    bufferOffset = geometry_msgs.msg.Point.serialize(obj.current_location, buffer, bufferOffset);
    // Serialize message field [current_dose_rate]
    bufferOffset = _serializer.float32(obj.current_dose_rate, buffer, bufferOffset);
    // Serialize message field [cumulative_exposure]
    bufferOffset = _serializer.float32(obj.cumulative_exposure, buffer, bufferOffset);
    // Serialize message field [progress_percentage]
    bufferOffset = _serializer.float32(obj.progress_percentage, buffer, bufferOffset);
    // Serialize message field [current_activity]
    bufferOffset = _serializer.string(obj.current_activity, buffer, bufferOffset);
    // Serialize message field [estimated_time_remaining]
    bufferOffset = _serializer.float32(obj.estimated_time_remaining, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type RadiationSurveyFeedback
    let len;
    let data = new RadiationSurveyFeedback(null);
    // Deserialize message field [waypoints_completed]
    data.waypoints_completed = _deserializer.int32(buffer, bufferOffset);
    // Deserialize message field [waypoints_remaining]
    data.waypoints_remaining = _deserializer.int32(buffer, bufferOffset);
    // Deserialize message field [current_location]
    data.current_location = geometry_msgs.msg.Point.deserialize(buffer, bufferOffset);
    // Deserialize message field [current_dose_rate]
    data.current_dose_rate = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [cumulative_exposure]
    data.cumulative_exposure = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [progress_percentage]
    data.progress_percentage = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [current_activity]
    data.current_activity = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [estimated_time_remaining]
    data.estimated_time_remaining = _deserializer.float32(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.current_activity);
    return length + 52;
  }

  static datatype() {
    // Returns string type for a message object
    return 'nuclear_surveyor/RadiationSurveyFeedback';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'b826e973810f7ad4fdeef67e63242239';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # ====== DO NOT MODIFY! AUTOGENERATED FROM AN ACTION DEFINITION ======
    
    # Feedback - Real-time progress updates
    int32 waypoints_completed         # Number of points surveyed so far
    int32 waypoints_remaining         # Number of points left to survey
    geometry_msgs/Point current_location  # Current robot position
    float32 current_dose_rate         # Current radiation reading (μSv/h)
    float32 cumulative_exposure       # Total exposure accumulated so far (μSv)
    float32 progress_percentage       # Mission completion percentage (0-100%)
    string current_activity           # Current action: "navigating", "sampling", "avoiding_obstacle", "returning"
    float32 estimated_time_remaining  # Estimated minutes until completion
    
    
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
    const resolved = new RadiationSurveyFeedback(null);
    if (msg.waypoints_completed !== undefined) {
      resolved.waypoints_completed = msg.waypoints_completed;
    }
    else {
      resolved.waypoints_completed = 0
    }

    if (msg.waypoints_remaining !== undefined) {
      resolved.waypoints_remaining = msg.waypoints_remaining;
    }
    else {
      resolved.waypoints_remaining = 0
    }

    if (msg.current_location !== undefined) {
      resolved.current_location = geometry_msgs.msg.Point.Resolve(msg.current_location)
    }
    else {
      resolved.current_location = new geometry_msgs.msg.Point()
    }

    if (msg.current_dose_rate !== undefined) {
      resolved.current_dose_rate = msg.current_dose_rate;
    }
    else {
      resolved.current_dose_rate = 0.0
    }

    if (msg.cumulative_exposure !== undefined) {
      resolved.cumulative_exposure = msg.cumulative_exposure;
    }
    else {
      resolved.cumulative_exposure = 0.0
    }

    if (msg.progress_percentage !== undefined) {
      resolved.progress_percentage = msg.progress_percentage;
    }
    else {
      resolved.progress_percentage = 0.0
    }

    if (msg.current_activity !== undefined) {
      resolved.current_activity = msg.current_activity;
    }
    else {
      resolved.current_activity = ''
    }

    if (msg.estimated_time_remaining !== undefined) {
      resolved.estimated_time_remaining = msg.estimated_time_remaining;
    }
    else {
      resolved.estimated_time_remaining = 0.0
    }

    return resolved;
    }
};

module.exports = RadiationSurveyFeedback;
