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

class RadiationSurveyResult {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.survey_completed = null;
      this.aborted_due_to_exposure = null;
      this.aborted_due_to_error = null;
      this.waypoints_surveyed = null;
      this.max_radiation_detected = null;
      this.total_exposure_accumulated = null;
      this.hotspot_locations = null;
      this.survey_duration = null;
      this.completion_report = null;
    }
    else {
      if (initObj.hasOwnProperty('survey_completed')) {
        this.survey_completed = initObj.survey_completed
      }
      else {
        this.survey_completed = false;
      }
      if (initObj.hasOwnProperty('aborted_due_to_exposure')) {
        this.aborted_due_to_exposure = initObj.aborted_due_to_exposure
      }
      else {
        this.aborted_due_to_exposure = false;
      }
      if (initObj.hasOwnProperty('aborted_due_to_error')) {
        this.aborted_due_to_error = initObj.aborted_due_to_error
      }
      else {
        this.aborted_due_to_error = false;
      }
      if (initObj.hasOwnProperty('waypoints_surveyed')) {
        this.waypoints_surveyed = initObj.waypoints_surveyed
      }
      else {
        this.waypoints_surveyed = 0;
      }
      if (initObj.hasOwnProperty('max_radiation_detected')) {
        this.max_radiation_detected = initObj.max_radiation_detected
      }
      else {
        this.max_radiation_detected = 0.0;
      }
      if (initObj.hasOwnProperty('total_exposure_accumulated')) {
        this.total_exposure_accumulated = initObj.total_exposure_accumulated
      }
      else {
        this.total_exposure_accumulated = 0.0;
      }
      if (initObj.hasOwnProperty('hotspot_locations')) {
        this.hotspot_locations = initObj.hotspot_locations
      }
      else {
        this.hotspot_locations = [];
      }
      if (initObj.hasOwnProperty('survey_duration')) {
        this.survey_duration = initObj.survey_duration
      }
      else {
        this.survey_duration = 0.0;
      }
      if (initObj.hasOwnProperty('completion_report')) {
        this.completion_report = initObj.completion_report
      }
      else {
        this.completion_report = '';
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type RadiationSurveyResult
    // Serialize message field [survey_completed]
    bufferOffset = _serializer.bool(obj.survey_completed, buffer, bufferOffset);
    // Serialize message field [aborted_due_to_exposure]
    bufferOffset = _serializer.bool(obj.aborted_due_to_exposure, buffer, bufferOffset);
    // Serialize message field [aborted_due_to_error]
    bufferOffset = _serializer.bool(obj.aborted_due_to_error, buffer, bufferOffset);
    // Serialize message field [waypoints_surveyed]
    bufferOffset = _serializer.int32(obj.waypoints_surveyed, buffer, bufferOffset);
    // Serialize message field [max_radiation_detected]
    bufferOffset = _serializer.float32(obj.max_radiation_detected, buffer, bufferOffset);
    // Serialize message field [total_exposure_accumulated]
    bufferOffset = _serializer.float32(obj.total_exposure_accumulated, buffer, bufferOffset);
    // Serialize message field [hotspot_locations]
    // Serialize the length for message field [hotspot_locations]
    bufferOffset = _serializer.uint32(obj.hotspot_locations.length, buffer, bufferOffset);
    obj.hotspot_locations.forEach((val) => {
      bufferOffset = geometry_msgs.msg.Point.serialize(val, buffer, bufferOffset);
    });
    // Serialize message field [survey_duration]
    bufferOffset = _serializer.float32(obj.survey_duration, buffer, bufferOffset);
    // Serialize message field [completion_report]
    bufferOffset = _serializer.string(obj.completion_report, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type RadiationSurveyResult
    let len;
    let data = new RadiationSurveyResult(null);
    // Deserialize message field [survey_completed]
    data.survey_completed = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [aborted_due_to_exposure]
    data.aborted_due_to_exposure = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [aborted_due_to_error]
    data.aborted_due_to_error = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [waypoints_surveyed]
    data.waypoints_surveyed = _deserializer.int32(buffer, bufferOffset);
    // Deserialize message field [max_radiation_detected]
    data.max_radiation_detected = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [total_exposure_accumulated]
    data.total_exposure_accumulated = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [hotspot_locations]
    // Deserialize array length for message field [hotspot_locations]
    len = _deserializer.uint32(buffer, bufferOffset);
    data.hotspot_locations = new Array(len);
    for (let i = 0; i < len; ++i) {
      data.hotspot_locations[i] = geometry_msgs.msg.Point.deserialize(buffer, bufferOffset)
    }
    // Deserialize message field [survey_duration]
    data.survey_duration = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [completion_report]
    data.completion_report = _deserializer.string(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += 24 * object.hotspot_locations.length;
    length += _getByteLength(object.completion_report);
    return length + 27;
  }

  static datatype() {
    // Returns string type for a message object
    return 'nuclear_surveyor/RadiationSurveyResult';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '9bd0d3cd5816941ba3c94adfff54cfd9';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # ====== DO NOT MODIFY! AUTOGENERATED FROM AN ACTION DEFINITION ======
    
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
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new RadiationSurveyResult(null);
    if (msg.survey_completed !== undefined) {
      resolved.survey_completed = msg.survey_completed;
    }
    else {
      resolved.survey_completed = false
    }

    if (msg.aborted_due_to_exposure !== undefined) {
      resolved.aborted_due_to_exposure = msg.aborted_due_to_exposure;
    }
    else {
      resolved.aborted_due_to_exposure = false
    }

    if (msg.aborted_due_to_error !== undefined) {
      resolved.aborted_due_to_error = msg.aborted_due_to_error;
    }
    else {
      resolved.aborted_due_to_error = false
    }

    if (msg.waypoints_surveyed !== undefined) {
      resolved.waypoints_surveyed = msg.waypoints_surveyed;
    }
    else {
      resolved.waypoints_surveyed = 0
    }

    if (msg.max_radiation_detected !== undefined) {
      resolved.max_radiation_detected = msg.max_radiation_detected;
    }
    else {
      resolved.max_radiation_detected = 0.0
    }

    if (msg.total_exposure_accumulated !== undefined) {
      resolved.total_exposure_accumulated = msg.total_exposure_accumulated;
    }
    else {
      resolved.total_exposure_accumulated = 0.0
    }

    if (msg.hotspot_locations !== undefined) {
      resolved.hotspot_locations = new Array(msg.hotspot_locations.length);
      for (let i = 0; i < resolved.hotspot_locations.length; ++i) {
        resolved.hotspot_locations[i] = geometry_msgs.msg.Point.Resolve(msg.hotspot_locations[i]);
      }
    }
    else {
      resolved.hotspot_locations = []
    }

    if (msg.survey_duration !== undefined) {
      resolved.survey_duration = msg.survey_duration;
    }
    else {
      resolved.survey_duration = 0.0
    }

    if (msg.completion_report !== undefined) {
      resolved.completion_report = msg.completion_report;
    }
    else {
      resolved.completion_report = ''
    }

    return resolved;
    }
};

module.exports = RadiationSurveyResult;
