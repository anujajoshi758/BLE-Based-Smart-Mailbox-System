# Define minimal required version of CMake.
cmake_minimum_required(VERSION "3.25")

# Project definition
project(
	Mailbox_Notifier_IoT_project
	VERSION 1.0
	LANGUAGES C CXX ASM
)

# Include the definition of the slc_Mailbox_Notifier_IoT_project target,
# which contains the content of the SLC project
include(Mailbox_Notifier_IoT_project.cmake)

add_executable(Mailbox_Notifier_IoT_project
    # Add additional sources here
)

target_include_directories(Mailbox_Notifier_IoT_project PUBLIC
    # Add additional include paths here
)

target_compile_definitions(Mailbox_Notifier_IoT_project PUBLIC
    # Add additional macros here
)

target_compile_options(Mailbox_Notifier_IoT_project PUBLIC
    # Set additional compiler flags here
)

target_link_options(Mailbox_Notifier_IoT_project PUBLIC
    # Set additional linker flags here
)

# Link with the content defined in the SLC project
target_link_libraries(Mailbox_Notifier_IoT_project PRIVATE
    slc_Mailbox_Notifier_IoT_project
)

# Include managed project content if available
include(Mailbox_Notifier_IoT_project_project.cmake OPTIONAL RESULT_VARIABLE managed_project)
if(managed_project)
    message(STATUS "Using managed project content from ${managed_project}")
endif()

# Force the gcc linker command
set_target_properties(Mailbox_Notifier_IoT_project PROPERTIES LINKER_LANGUAGE C)

# Create .bin, .hex and .s37 artifacts after building the project
add_custom_command(TARGET Mailbox_Notifier_IoT_project
    POST_BUILD
    COMMAND ${CMAKE_OBJCOPY} ${OBJCOPY_SREC_CMD} "$<TARGET_FILE:Mailbox_Notifier_IoT_project>" "$<TARGET_FILE_DIR:Mailbox_Notifier_IoT_project>/$<TARGET_FILE_BASE_NAME:Mailbox_Notifier_IoT_project>.s37"
    COMMAND ${CMAKE_OBJCOPY} ${OBJCOPY_IHEX_CMD} "$<TARGET_FILE:Mailbox_Notifier_IoT_project>" "$<TARGET_FILE_DIR:Mailbox_Notifier_IoT_project>/$<TARGET_FILE_BASE_NAME:Mailbox_Notifier_IoT_project>.hex"
    COMMAND ${CMAKE_OBJCOPY} ${OBJCOPY_BIN_CMD}  "$<TARGET_FILE:Mailbox_Notifier_IoT_project>" "$<TARGET_FILE_DIR:Mailbox_Notifier_IoT_project>/$<TARGET_FILE_BASE_NAME:Mailbox_Notifier_IoT_project>.bin" 
)

# Run post-build pipeline to perform additional post-processing
if(post_build_command)
add_custom_command(TARGET Mailbox_Notifier_IoT_project
    POST_BUILD
    WORKING_DIRECTORY ${CMAKE_CURRENT_LIST_DIR}/..
    COMMAND ${post_build_command}
)
endif()