# generated from genmsg/cmake/pkg-genmsg.cmake.em

message(STATUS "q1: 1 messages, 1 services")

set(MSG_I_FLAGS "-Iq1:/home/adityabharti/catkin_ws/src/q1/msg;-Istd_msgs:/opt/ros/noetic/share/std_msgs/cmake/../msg")

# Find all generators
find_package(gencpp REQUIRED)
find_package(geneus REQUIRED)
find_package(genlisp REQUIRED)
find_package(gennodejs REQUIRED)
find_package(genpy REQUIRED)

add_custom_target(q1_generate_messages ALL)

# verify that message/service dependencies have not changed since configure



get_filename_component(_filename "/home/adityabharti/catkin_ws/src/q1/msg/person.msg" NAME_WE)
add_custom_target(_q1_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "q1" "/home/adityabharti/catkin_ws/src/q1/msg/person.msg" ""
)

get_filename_component(_filename "/home/adityabharti/catkin_ws/src/q1/srv/add.srv" NAME_WE)
add_custom_target(_q1_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "q1" "/home/adityabharti/catkin_ws/src/q1/srv/add.srv" ""
)

#
#  langs = gencpp;geneus;genlisp;gennodejs;genpy
#

### Section generating for lang: gencpp
### Generating Messages
_generate_msg_cpp(q1
  "/home/adityabharti/catkin_ws/src/q1/msg/person.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/q1
)

### Generating Services
_generate_srv_cpp(q1
  "/home/adityabharti/catkin_ws/src/q1/srv/add.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/q1
)

### Generating Module File
_generate_module_cpp(q1
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/q1
  "${ALL_GEN_OUTPUT_FILES_cpp}"
)

add_custom_target(q1_generate_messages_cpp
  DEPENDS ${ALL_GEN_OUTPUT_FILES_cpp}
)
add_dependencies(q1_generate_messages q1_generate_messages_cpp)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/adityabharti/catkin_ws/src/q1/msg/person.msg" NAME_WE)
add_dependencies(q1_generate_messages_cpp _q1_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/adityabharti/catkin_ws/src/q1/srv/add.srv" NAME_WE)
add_dependencies(q1_generate_messages_cpp _q1_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(q1_gencpp)
add_dependencies(q1_gencpp q1_generate_messages_cpp)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS q1_generate_messages_cpp)

### Section generating for lang: geneus
### Generating Messages
_generate_msg_eus(q1
  "/home/adityabharti/catkin_ws/src/q1/msg/person.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/q1
)

### Generating Services
_generate_srv_eus(q1
  "/home/adityabharti/catkin_ws/src/q1/srv/add.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/q1
)

### Generating Module File
_generate_module_eus(q1
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/q1
  "${ALL_GEN_OUTPUT_FILES_eus}"
)

add_custom_target(q1_generate_messages_eus
  DEPENDS ${ALL_GEN_OUTPUT_FILES_eus}
)
add_dependencies(q1_generate_messages q1_generate_messages_eus)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/adityabharti/catkin_ws/src/q1/msg/person.msg" NAME_WE)
add_dependencies(q1_generate_messages_eus _q1_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/adityabharti/catkin_ws/src/q1/srv/add.srv" NAME_WE)
add_dependencies(q1_generate_messages_eus _q1_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(q1_geneus)
add_dependencies(q1_geneus q1_generate_messages_eus)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS q1_generate_messages_eus)

### Section generating for lang: genlisp
### Generating Messages
_generate_msg_lisp(q1
  "/home/adityabharti/catkin_ws/src/q1/msg/person.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/q1
)

### Generating Services
_generate_srv_lisp(q1
  "/home/adityabharti/catkin_ws/src/q1/srv/add.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/q1
)

### Generating Module File
_generate_module_lisp(q1
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/q1
  "${ALL_GEN_OUTPUT_FILES_lisp}"
)

add_custom_target(q1_generate_messages_lisp
  DEPENDS ${ALL_GEN_OUTPUT_FILES_lisp}
)
add_dependencies(q1_generate_messages q1_generate_messages_lisp)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/adityabharti/catkin_ws/src/q1/msg/person.msg" NAME_WE)
add_dependencies(q1_generate_messages_lisp _q1_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/adityabharti/catkin_ws/src/q1/srv/add.srv" NAME_WE)
add_dependencies(q1_generate_messages_lisp _q1_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(q1_genlisp)
add_dependencies(q1_genlisp q1_generate_messages_lisp)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS q1_generate_messages_lisp)

### Section generating for lang: gennodejs
### Generating Messages
_generate_msg_nodejs(q1
  "/home/adityabharti/catkin_ws/src/q1/msg/person.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/q1
)

### Generating Services
_generate_srv_nodejs(q1
  "/home/adityabharti/catkin_ws/src/q1/srv/add.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/q1
)

### Generating Module File
_generate_module_nodejs(q1
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/q1
  "${ALL_GEN_OUTPUT_FILES_nodejs}"
)

add_custom_target(q1_generate_messages_nodejs
  DEPENDS ${ALL_GEN_OUTPUT_FILES_nodejs}
)
add_dependencies(q1_generate_messages q1_generate_messages_nodejs)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/adityabharti/catkin_ws/src/q1/msg/person.msg" NAME_WE)
add_dependencies(q1_generate_messages_nodejs _q1_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/adityabharti/catkin_ws/src/q1/srv/add.srv" NAME_WE)
add_dependencies(q1_generate_messages_nodejs _q1_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(q1_gennodejs)
add_dependencies(q1_gennodejs q1_generate_messages_nodejs)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS q1_generate_messages_nodejs)

### Section generating for lang: genpy
### Generating Messages
_generate_msg_py(q1
  "/home/adityabharti/catkin_ws/src/q1/msg/person.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/q1
)

### Generating Services
_generate_srv_py(q1
  "/home/adityabharti/catkin_ws/src/q1/srv/add.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/q1
)

### Generating Module File
_generate_module_py(q1
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/q1
  "${ALL_GEN_OUTPUT_FILES_py}"
)

add_custom_target(q1_generate_messages_py
  DEPENDS ${ALL_GEN_OUTPUT_FILES_py}
)
add_dependencies(q1_generate_messages q1_generate_messages_py)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/adityabharti/catkin_ws/src/q1/msg/person.msg" NAME_WE)
add_dependencies(q1_generate_messages_py _q1_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/adityabharti/catkin_ws/src/q1/srv/add.srv" NAME_WE)
add_dependencies(q1_generate_messages_py _q1_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(q1_genpy)
add_dependencies(q1_genpy q1_generate_messages_py)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS q1_generate_messages_py)



if(gencpp_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/q1)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/q1
    DESTINATION ${gencpp_INSTALL_DIR}
  )
endif()
if(TARGET std_msgs_generate_messages_cpp)
  add_dependencies(q1_generate_messages_cpp std_msgs_generate_messages_cpp)
endif()

if(geneus_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/q1)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/q1
    DESTINATION ${geneus_INSTALL_DIR}
  )
endif()
if(TARGET std_msgs_generate_messages_eus)
  add_dependencies(q1_generate_messages_eus std_msgs_generate_messages_eus)
endif()

if(genlisp_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/q1)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/q1
    DESTINATION ${genlisp_INSTALL_DIR}
  )
endif()
if(TARGET std_msgs_generate_messages_lisp)
  add_dependencies(q1_generate_messages_lisp std_msgs_generate_messages_lisp)
endif()

if(gennodejs_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/q1)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/q1
    DESTINATION ${gennodejs_INSTALL_DIR}
  )
endif()
if(TARGET std_msgs_generate_messages_nodejs)
  add_dependencies(q1_generate_messages_nodejs std_msgs_generate_messages_nodejs)
endif()

if(genpy_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/q1)
  install(CODE "execute_process(COMMAND \"/usr/bin/python3\" -m compileall \"${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/q1\")")
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/q1
    DESTINATION ${genpy_INSTALL_DIR}
  )
endif()
if(TARGET std_msgs_generate_messages_py)
  add_dependencies(q1_generate_messages_py std_msgs_generate_messages_py)
endif()
