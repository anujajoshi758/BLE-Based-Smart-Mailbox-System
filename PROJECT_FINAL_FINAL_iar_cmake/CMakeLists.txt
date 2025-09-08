# Define minimal required version of CMake.
cmake_minimum_required(VERSION "3.25")

# Project definition
project(
	PROJECT_FINAL_FINAL
	VERSION 1.0
	LANGUAGES C CXX ASM
)

# Include the definition of the slc_PROJECT_FINAL_FINAL target,
# which contains the content of the SLC project
include(PROJECT_FINAL_FINAL.cmake)

add_executable(PROJECT_FINAL_FINAL
    # Add additional sources here
)

target_include_directories(PROJECT_FINAL_FINAL PUBLIC
    # Add additional include paths here
)

target_compile_definitions(PROJECT_FINAL_FINAL PUBLIC
    # Add additional macros here
)

target_compile_options(PROJECT_FINAL_FINAL PUBLIC
    # Set additional compiler flags here
)

target_link_options(PROJECT_FINAL_FINAL PUBLIC
    # Set additional linker flags here
)

# Link with the content defined in the SLC project
target_link_libraries(PROJECT_FINAL_FINAL PRIVATE
    slc_PROJECT_FINAL_FINAL
)

# Include managed project content if available
include(PROJECT_FINAL_FINAL_project.cmake OPTIONAL RESULT_VARIABLE managed_project)
if(managed_project)
    message(STATUS "Using managed project content from ${managed_project}")
endif()

# Force the gcc linker command
set_target_properties(PROJECT_FINAL_FINAL PROPERTIES LINKER_LANGUAGE C)

# Create .bin, .hex and .s37 artifacts after building the project
add_custom_command(TARGET PROJECT_FINAL_FINAL
    POST_BUILD
    COMMAND ${CMAKE_OBJCOPY} ${OBJCOPY_SREC_CMD} "$<TARGET_FILE:PROJECT_FINAL_FINAL>" "$<TARGET_FILE_DIR:PROJECT_FINAL_FINAL>/$<TARGET_FILE_BASE_NAME:PROJECT_FINAL_FINAL>.s37"
    COMMAND ${CMAKE_OBJCOPY} ${OBJCOPY_IHEX_CMD} "$<TARGET_FILE:PROJECT_FINAL_FINAL>" "$<TARGET_FILE_DIR:PROJECT_FINAL_FINAL>/$<TARGET_FILE_BASE_NAME:PROJECT_FINAL_FINAL>.hex"
    COMMAND ${CMAKE_OBJCOPY} ${OBJCOPY_BIN_CMD}  "$<TARGET_FILE:PROJECT_FINAL_FINAL>" "$<TARGET_FILE_DIR:PROJECT_FINAL_FINAL>/$<TARGET_FILE_BASE_NAME:PROJECT_FINAL_FINAL>.bin" 
)

# Run post-build pipeline to perform additional post-processing
if(post_build_command)
add_custom_command(TARGET PROJECT_FINAL_FINAL
    POST_BUILD
    WORKING_DIRECTORY ${CMAKE_CURRENT_LIST_DIR}/..
    COMMAND ${post_build_command}
)
endif()