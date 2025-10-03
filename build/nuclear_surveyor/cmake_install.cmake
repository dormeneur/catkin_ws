# Install script for directory: /home/adityabharti/catkin_ws/src/nuclear_surveyor

# Set the install prefix
if(NOT DEFINED CMAKE_INSTALL_PREFIX)
  set(CMAKE_INSTALL_PREFIX "/home/adityabharti/catkin_ws/install")
endif()
string(REGEX REPLACE "/$" "" CMAKE_INSTALL_PREFIX "${CMAKE_INSTALL_PREFIX}")

# Set the install configuration name.
if(NOT DEFINED CMAKE_INSTALL_CONFIG_NAME)
  if(BUILD_TYPE)
    string(REGEX REPLACE "^[^A-Za-z0-9_]+" ""
           CMAKE_INSTALL_CONFIG_NAME "${BUILD_TYPE}")
  else()
    set(CMAKE_INSTALL_CONFIG_NAME "")
  endif()
  message(STATUS "Install configuration: \"${CMAKE_INSTALL_CONFIG_NAME}\"")
endif()

# Set the component getting installed.
if(NOT CMAKE_INSTALL_COMPONENT)
  if(COMPONENT)
    message(STATUS "Install component: \"${COMPONENT}\"")
    set(CMAKE_INSTALL_COMPONENT "${COMPONENT}")
  else()
    set(CMAKE_INSTALL_COMPONENT)
  endif()
endif()

# Install shared libraries without execute permission?
if(NOT DEFINED CMAKE_INSTALL_SO_NO_EXE)
  set(CMAKE_INSTALL_SO_NO_EXE "1")
endif()

# Is this installation the result of a crosscompile?
if(NOT DEFINED CMAKE_CROSSCOMPILING)
  set(CMAKE_CROSSCOMPILING "FALSE")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/nuclear_surveyor/msg" TYPE FILE FILES
    "/home/adityabharti/catkin_ws/src/nuclear_surveyor/msg/RadiationReading.msg"
    "/home/adityabharti/catkin_ws/src/nuclear_surveyor/msg/RobotHealth.msg"
    )
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/nuclear_surveyor/srv" TYPE FILE FILES
    "/home/adityabharti/catkin_ws/src/nuclear_surveyor/srv/SetSurveyArea.srv"
    "/home/adityabharti/catkin_ws/src/nuclear_surveyor/srv/EmergencyRecall.srv"
    )
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/nuclear_surveyor/action" TYPE FILE FILES "/home/adityabharti/catkin_ws/src/nuclear_surveyor/action/RadiationSurvey.action")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/nuclear_surveyor/msg" TYPE FILE FILES
    "/home/adityabharti/catkin_ws/devel/share/nuclear_surveyor/msg/RadiationSurveyAction.msg"
    "/home/adityabharti/catkin_ws/devel/share/nuclear_surveyor/msg/RadiationSurveyActionGoal.msg"
    "/home/adityabharti/catkin_ws/devel/share/nuclear_surveyor/msg/RadiationSurveyActionResult.msg"
    "/home/adityabharti/catkin_ws/devel/share/nuclear_surveyor/msg/RadiationSurveyActionFeedback.msg"
    "/home/adityabharti/catkin_ws/devel/share/nuclear_surveyor/msg/RadiationSurveyGoal.msg"
    "/home/adityabharti/catkin_ws/devel/share/nuclear_surveyor/msg/RadiationSurveyResult.msg"
    "/home/adityabharti/catkin_ws/devel/share/nuclear_surveyor/msg/RadiationSurveyFeedback.msg"
    )
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/nuclear_surveyor/cmake" TYPE FILE FILES "/home/adityabharti/catkin_ws/build/nuclear_surveyor/catkin_generated/installspace/nuclear_surveyor-msg-paths.cmake")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/include" TYPE DIRECTORY FILES "/home/adityabharti/catkin_ws/devel/include/nuclear_surveyor")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/roseus/ros" TYPE DIRECTORY FILES "/home/adityabharti/catkin_ws/devel/share/roseus/ros/nuclear_surveyor")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/common-lisp/ros" TYPE DIRECTORY FILES "/home/adityabharti/catkin_ws/devel/share/common-lisp/ros/nuclear_surveyor")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/gennodejs/ros" TYPE DIRECTORY FILES "/home/adityabharti/catkin_ws/devel/share/gennodejs/ros/nuclear_surveyor")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  execute_process(COMMAND "/usr/bin/python3" -m compileall "/home/adityabharti/catkin_ws/devel/lib/python3/dist-packages/nuclear_surveyor")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/python3/dist-packages" TYPE DIRECTORY FILES "/home/adityabharti/catkin_ws/devel/lib/python3/dist-packages/nuclear_surveyor")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/pkgconfig" TYPE FILE FILES "/home/adityabharti/catkin_ws/build/nuclear_surveyor/catkin_generated/installspace/nuclear_surveyor.pc")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/nuclear_surveyor/cmake" TYPE FILE FILES "/home/adityabharti/catkin_ws/build/nuclear_surveyor/catkin_generated/installspace/nuclear_surveyor-msg-extras.cmake")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/nuclear_surveyor/cmake" TYPE FILE FILES
    "/home/adityabharti/catkin_ws/build/nuclear_surveyor/catkin_generated/installspace/nuclear_surveyorConfig.cmake"
    "/home/adityabharti/catkin_ws/build/nuclear_surveyor/catkin_generated/installspace/nuclear_surveyorConfig-version.cmake"
    )
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/nuclear_surveyor" TYPE FILE FILES "/home/adityabharti/catkin_ws/src/nuclear_surveyor/package.xml")
endif()

