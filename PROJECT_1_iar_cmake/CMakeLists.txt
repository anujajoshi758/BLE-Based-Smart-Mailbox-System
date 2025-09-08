<<<<<<< HEAD:Mailbox_Notifier_IoT_project/PROJECT_1_iar_cmake/CMakeLists.txt
# Define minimal required version of CMake.
cmake_minimum_required(VERSION "3.25")

# Project definition
project(
	PROJECT_1
	VERSION 1.0
	LANGUAGES C CXX ASM
)

# Include the definition of the slc_PROJECT_1 target,
# which contains the content of the SLC project
include(PROJECT_1.cmake)

add_executable(PROJECT_1
    # Add additional sources here
)

target_include_directories(PROJECT_1 PUBLIC
    # Add additional include paths here
)

target_compile_definitions(PROJECT_1 PUBLIC
    # Add additional macros here
)

target_compile_options(PROJECT_1 PUBLIC
    # Set additional compiler flags here
)

target_link_options(PROJECT_1 PUBLIC
    # Set additional linker flags here
)

# Link with the content defined in the SLC project
target_link_libraries(PROJECT_1 PRIVATE
    slc_PROJECT_1
)

# Include managed project content if available
include(PROJECT_1_project.cmake OPTIONAL RESULT_VARIABLE managed_project)
if(managed_project)
    message(STATUS "Using managed project content from ${managed_project}")
endif()

# Force the gcc linker command
set_target_properties(PROJECT_1 PROPERTIES LINKER_LANGUAGE C)

# Create .bin, .hex and .s37 artifacts after building the project
add_custom_command(TARGET PROJECT_1
    POST_BUILD
    COMMAND ${CMAKE_OBJCOPY} ${OBJCOPY_SREC_CMD} "$<TARGET_FILE:PROJECT_1>" "$<TARGET_FILE_DIR:PROJECT_1>/$<TARGET_FILE_BASE_NAME:PROJECT_1>.s37"
    COMMAND ${CMAKE_OBJCOPY} ${OBJCOPY_IHEX_CMD} "$<TARGET_FILE:PROJECT_1>" "$<TARGET_FILE_DIR:PROJECT_1>/$<TARGET_FILE_BASE_NAME:PROJECT_1>.hex"
    COMMAND ${CMAKE_OBJCOPY} ${OBJCOPY_BIN_CMD}  "$<TARGET_FILE:PROJECT_1>" "$<TARGET_FILE_DIR:PROJECT_1>/$<TARGET_FILE_BASE_NAME:PROJECT_1>.bin" 
)

# Run post-build pipeline to perform additional post-processing
if(post_build_command)
add_custom_command(TARGET PROJECT_1
    POST_BUILD
    WORKING_DIRECTORY ${CMAKE_CURRENT_LIST_DIR}/..
    COMMAND ${post_build_command}
)
=======
# Define minimal required version of CMake.
cmake_minimum_required(VERSION "3.25")

# Project definition
project(
	PROJECT_1
	VERSION 1.0
	LANGUAGES C CXX ASM
)

# Include the definition of the slc_PROJECT_1 target,
# which contains the content of the SLC project
include(PROJECT_1.cmake)

add_executable(PROJECT_1
    # Add additional sources here
)

target_include_directories(PROJECT_1 PUBLIC
    # Add additional include paths here
)

target_compile_definitions(PROJECT_1 PUBLIC
    # Add additional macros here
)

target_compile_options(PROJECT_1 PUBLIC
    # Set additional compiler flags here
)

target_link_options(PROJECT_1 PUBLIC
    # Set additional linker flags here
)

# Link with the content defined in the SLC project
target_link_libraries(PROJECT_1 PRIVATE
    slc_PROJECT_1
)

# Include managed project content if available
include(PROJECT_1_project.cmake OPTIONAL RESULT_VARIABLE managed_project)
if(managed_project)
    message(STATUS "Using managed project content from ${managed_project}")
endif()

# Force the gcc linker command
set_target_properties(PROJECT_1 PROPERTIES LINKER_LANGUAGE C)

# Create .bin, .hex and .s37 artifacts after building the project
add_custom_command(TARGET PROJECT_1
    POST_BUILD
    COMMAND ${CMAKE_OBJCOPY} ${OBJCOPY_SREC_CMD} "$<TARGET_FILE:PROJECT_1>" "$<TARGET_FILE_DIR:PROJECT_1>/$<TARGET_FILE_BASE_NAME:PROJECT_1>.s37"
    COMMAND ${CMAKE_OBJCOPY} ${OBJCOPY_IHEX_CMD} "$<TARGET_FILE:PROJECT_1>" "$<TARGET_FILE_DIR:PROJECT_1>/$<TARGET_FILE_BASE_NAME:PROJECT_1>.hex"
    COMMAND ${CMAKE_OBJCOPY} ${OBJCOPY_BIN_CMD}  "$<TARGET_FILE:PROJECT_1>" "$<TARGET_FILE_DIR:PROJECT_1>/$<TARGET_FILE_BASE_NAME:PROJECT_1>.bin" 
)

# Run post-build pipeline to perform additional post-processing
if(post_build_command)
add_custom_command(TARGET PROJECT_1
    POST_BUILD
    WORKING_DIRECTORY ${CMAKE_CURRENT_LIST_DIR}/..
    COMMAND ${post_build_command}
)
>>>>>>> d0573f62274ac3bfa07b40ea9f98778a7240d58e:BH1750 - Working/PROJECT_1_iar_cmake/CMakeLists.txt
endif()