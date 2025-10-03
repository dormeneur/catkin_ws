# generated from catkin/cmake/template/pkgConfig.cmake.in

# append elements to a list and remove existing duplicates from the list
# copied from catkin/cmake/list_append_deduplicate.cmake to keep pkgConfig
# self contained
macro(_list_append_deduplicate listname)
  if(NOT "${ARGN}" STREQUAL "")
    if(${listname})
      list(REMOVE_ITEM ${listname} ${ARGN})
    endif()
    list(APPEND ${listname} ${ARGN})
  endif()
endmacro()

# append elements to a list if they are not already in the list
# copied from catkin/cmake/list_append_unique.cmake to keep pkgConfig
# self contained
macro(_list_append_unique listname)
  foreach(_item ${ARGN})
    list(FIND ${listname} ${_item} _index)
    if(_index EQUAL -1)
      list(APPEND ${listname} ${_item})
    endif()
  endforeach()
endmacro()

# pack a list of libraries with optional build configuration keywords
# copied from catkin/cmake/catkin_libraries.cmake to keep pkgConfig
# self contained
macro(_pack_libraries_with_build_configuration VAR)
  set(${VAR} "")
  set(_argn ${ARGN})
  list(LENGTH _argn _count)
  set(_index 0)
  while(${_index} LESS ${_count})
    list(GET _argn ${_index} lib)
    if("${lib}" MATCHES "^(debug|optimized|general)$")
      math(EXPR _index "${_index} + 1")
      if(${_index} EQUAL ${_count})
        message(FATAL_ERROR "_pack_libraries_with_build_configuration() the list of libraries '${ARGN}' ends with '${lib}' which is a build configuration keyword and must be followed by a library")
      endif()
      list(GET _argn ${_index} library)
      list(APPEND ${VAR} "${lib}${CATKIN_BUILD_CONFIGURATION_KEYWORD_SEPARATOR}${library}")
    else()
      list(APPEND ${VAR} "${lib}")
    endif()
    math(EXPR _index "${_index} + 1")
  endwhile()
endmacro()

# unpack a list of libraries with optional build configuration keyword prefixes
# copied from catkin/cmake/catkin_libraries.cmake to keep pkgConfig
# self contained
macro(_unpack_libraries_with_build_configuration VAR)
  set(${VAR} "")
  foreach(lib ${ARGN})
    string(REGEX REPLACE "^(debug|optimized|general)${CATKIN_BUILD_CONFIGURATION_KEYWORD_SEPARATOR}(.+)$" "\\1;\\2" lib "${lib}")
    list(APPEND ${VAR} "${lib}")
  endforeach()
endmacro()


if(nuclear_surveyor_CONFIG_INCLUDED)
  return()
endif()
set(nuclear_surveyor_CONFIG_INCLUDED TRUE)

# set variables for source/devel/install prefixes
if("TRUE" STREQUAL "TRUE")
  set(nuclear_surveyor_SOURCE_PREFIX /home/adityabharti/catkin_ws/src/nuclear_surveyor)
  set(nuclear_surveyor_DEVEL_PREFIX /home/adityabharti/catkin_ws/devel)
  set(nuclear_surveyor_INSTALL_PREFIX "")
  set(nuclear_surveyor_PREFIX ${nuclear_surveyor_DEVEL_PREFIX})
else()
  set(nuclear_surveyor_SOURCE_PREFIX "")
  set(nuclear_surveyor_DEVEL_PREFIX "")
  set(nuclear_surveyor_INSTALL_PREFIX /home/adityabharti/catkin_ws/install)
  set(nuclear_surveyor_PREFIX ${nuclear_surveyor_INSTALL_PREFIX})
endif()

# warn when using a deprecated package
if(NOT "" STREQUAL "")
  set(_msg "WARNING: package 'nuclear_surveyor' is deprecated")
  # append custom deprecation text if available
  if(NOT "" STREQUAL "TRUE")
    set(_msg "${_msg} ()")
  endif()
  message("${_msg}")
endif()

# flag project as catkin-based to distinguish if a find_package()-ed project is a catkin project
set(nuclear_surveyor_FOUND_CATKIN_PROJECT TRUE)

if(NOT "/home/adityabharti/catkin_ws/devel/include " STREQUAL " ")
  set(nuclear_surveyor_INCLUDE_DIRS "")
  set(_include_dirs "/home/adityabharti/catkin_ws/devel/include")
  if(NOT " " STREQUAL " ")
    set(_report "Check the issue tracker '' and consider creating a ticket if the problem has not been reported yet.")
  elseif(NOT " " STREQUAL " ")
    set(_report "Check the website '' for information and consider reporting the problem.")
  else()
    set(_report "Report the problem to the maintainer 'Aditya Bharti <adityabharti@example.com>' and request to fix the problem.")
  endif()
  foreach(idir ${_include_dirs})
    if(IS_ABSOLUTE ${idir} AND IS_DIRECTORY ${idir})
      set(include ${idir})
    elseif("${idir} " STREQUAL "include ")
      get_filename_component(include "${nuclear_surveyor_DIR}/../../../include" ABSOLUTE)
      if(NOT IS_DIRECTORY ${include})
        message(FATAL_ERROR "Project 'nuclear_surveyor' specifies '${idir}' as an include dir, which is not found.  It does not exist in '${include}'.  ${_report}")
      endif()
    else()
      message(FATAL_ERROR "Project 'nuclear_surveyor' specifies '${idir}' as an include dir, which is not found.  It does neither exist as an absolute directory nor in '/home/adityabharti/catkin_ws/src/nuclear_surveyor/${idir}'.  ${_report}")
    endif()
    _list_append_unique(nuclear_surveyor_INCLUDE_DIRS ${include})
  endforeach()
endif()

set(libraries "")
foreach(library ${libraries})
  # keep build configuration keywords, target names and absolute libraries as-is
  if("${library}" MATCHES "^(debug|optimized|general)$")
    list(APPEND nuclear_surveyor_LIBRARIES ${library})
  elseif(${library} MATCHES "^-l")
    list(APPEND nuclear_surveyor_LIBRARIES ${library})
  elseif(${library} MATCHES "^-")
    # This is a linker flag/option (like -pthread)
    # There's no standard variable for these, so create an interface library to hold it
    if(NOT nuclear_surveyor_NUM_DUMMY_TARGETS)
      set(nuclear_surveyor_NUM_DUMMY_TARGETS 0)
    endif()
    # Make sure the target name is unique
    set(interface_target_name "catkin::nuclear_surveyor::wrapped-linker-option${nuclear_surveyor_NUM_DUMMY_TARGETS}")
    while(TARGET "${interface_target_name}")
      math(EXPR nuclear_surveyor_NUM_DUMMY_TARGETS "${nuclear_surveyor_NUM_DUMMY_TARGETS}+1")
      set(interface_target_name "catkin::nuclear_surveyor::wrapped-linker-option${nuclear_surveyor_NUM_DUMMY_TARGETS}")
    endwhile()
    add_library("${interface_target_name}" INTERFACE IMPORTED)
    if("${CMAKE_VERSION}" VERSION_LESS "3.13.0")
      set_property(
        TARGET
        "${interface_target_name}"
        APPEND PROPERTY
        INTERFACE_LINK_LIBRARIES "${library}")
    else()
      target_link_options("${interface_target_name}" INTERFACE "${library}")
    endif()
    list(APPEND nuclear_surveyor_LIBRARIES "${interface_target_name}")
  elseif(TARGET ${library})
    list(APPEND nuclear_surveyor_LIBRARIES ${library})
  elseif(IS_ABSOLUTE ${library})
    list(APPEND nuclear_surveyor_LIBRARIES ${library})
  else()
    set(lib_path "")
    set(lib "${library}-NOTFOUND")
    # since the path where the library is found is returned we have to iterate over the paths manually
    foreach(path /home/adityabharti/catkin_ws/devel/lib;/home/adityabharti/catkin_ws/devel/lib;/opt/ros/noetic/lib)
      find_library(lib ${library}
        PATHS ${path}
        NO_DEFAULT_PATH NO_CMAKE_FIND_ROOT_PATH)
      if(lib)
        set(lib_path ${path})
        break()
      endif()
    endforeach()
    if(lib)
      _list_append_unique(nuclear_surveyor_LIBRARY_DIRS ${lib_path})
      list(APPEND nuclear_surveyor_LIBRARIES ${lib})
    else()
      # as a fall back for non-catkin libraries try to search globally
      find_library(lib ${library})
      if(NOT lib)
        message(FATAL_ERROR "Project '${PROJECT_NAME}' tried to find library '${library}'.  The library is neither a target nor built/installed properly.  Did you compile project 'nuclear_surveyor'?  Did you find_package() it before the subdirectory containing its code is included?")
      endif()
      list(APPEND nuclear_surveyor_LIBRARIES ${lib})
    endif()
  endif()
endforeach()

set(nuclear_surveyor_EXPORTED_TARGETS "nuclear_surveyor_generate_messages_cpp;nuclear_surveyor_generate_messages_eus;nuclear_surveyor_generate_messages_lisp;nuclear_surveyor_generate_messages_nodejs;nuclear_surveyor_generate_messages_py")
# create dummy targets for exported code generation targets to make life of users easier
foreach(t ${nuclear_surveyor_EXPORTED_TARGETS})
  if(NOT TARGET ${t})
    add_custom_target(${t})
  endif()
endforeach()

set(depends "actionlib;actionlib_msgs;geometry_msgs;message_runtime;nav_msgs;roscpp;rospy;sensor_msgs;std_msgs;tf;visualization_msgs")
foreach(depend ${depends})
  string(REPLACE " " ";" depend_list ${depend})
  # the package name of the dependency must be kept in a unique variable so that it is not overwritten in recursive calls
  list(GET depend_list 0 nuclear_surveyor_dep)
  list(LENGTH depend_list count)
  if(${count} EQUAL 1)
    # simple dependencies must only be find_package()-ed once
    if(NOT ${nuclear_surveyor_dep}_FOUND)
      find_package(${nuclear_surveyor_dep} REQUIRED NO_MODULE)
    endif()
  else()
    # dependencies with components must be find_package()-ed again
    list(REMOVE_AT depend_list 0)
    find_package(${nuclear_surveyor_dep} REQUIRED NO_MODULE ${depend_list})
  endif()
  _list_append_unique(nuclear_surveyor_INCLUDE_DIRS ${${nuclear_surveyor_dep}_INCLUDE_DIRS})

  # merge build configuration keywords with library names to correctly deduplicate
  _pack_libraries_with_build_configuration(nuclear_surveyor_LIBRARIES ${nuclear_surveyor_LIBRARIES})
  _pack_libraries_with_build_configuration(_libraries ${${nuclear_surveyor_dep}_LIBRARIES})
  _list_append_deduplicate(nuclear_surveyor_LIBRARIES ${_libraries})
  # undo build configuration keyword merging after deduplication
  _unpack_libraries_with_build_configuration(nuclear_surveyor_LIBRARIES ${nuclear_surveyor_LIBRARIES})

  _list_append_unique(nuclear_surveyor_LIBRARY_DIRS ${${nuclear_surveyor_dep}_LIBRARY_DIRS})
  _list_append_deduplicate(nuclear_surveyor_EXPORTED_TARGETS ${${nuclear_surveyor_dep}_EXPORTED_TARGETS})
endforeach()

set(pkg_cfg_extras "nuclear_surveyor-msg-extras.cmake")
foreach(extra ${pkg_cfg_extras})
  if(NOT IS_ABSOLUTE ${extra})
    set(extra ${nuclear_surveyor_DIR}/${extra})
  endif()
  include(${extra})
endforeach()
