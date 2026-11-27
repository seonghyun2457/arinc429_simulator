cmake_minimum_required(VERSION 3.16)

project(arinc429_simulator VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)


find_package(Qt6 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.10)

# Load a standard CMake module
include(GNUInstallDirs)

# Put every QML module (yours and QmlFlightInstruments) in one folder
set(QT_QML_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/qml)

# Tell Qt Creator's code checker to look there
set(QML_IMPORT_PATH ${CMAKE_BINARY_DIR}/qml CACHE STRING "Extra QML import paths for Qt Creator" FORCE)
set(QT_QML_GENERATE_QMLLS_INI ON)

# Add submodule as subdirectory
add_subdirectory(external/QmlFlightInstruments_Qt6)

# Directory paths
set(SRC_DIR ${CMAKE_CURRENT_SOURCE_DIR}/src)
set(HEADER_DIR ${CMAKE_CURRENT_SOURCE_DIR}/header)
set(QML_DIR ${CMAKE_CURRENT_SOURCE_DIR}/qml)

# File list
set(PROJECT_SOURCES ${SRC_DIR}/Main.cpp
                    ${SRC_DIR}/Arinc429.cpp)

set(PROJECT_HEADERS ${HEADER_DIR}/Arinc429.h)

set(PROJECT_QMLS ${QML_DIR}/Main.qml)

foreach(qml_file IN LISTS PROJECT_QMLS)
    get_filename_component(qml_name ${qml_file} NAME)
    set_source_files_properties(${qml_file} PROPERTIES QT_RESOURCE_ALIAS ${qml_name})
endforeach()



# Content of downloaded design from Figma to Qt or similar
if (EXISTS "${CMAKE_CURRENT_LIST_DIR}/importedcontent/CMakeLists.txt")
    add_subdirectory(${CMAKE_CURRENT_LIST_DIR}/importedcontent)
endif()

# Qt executable files
qt_add_executable(${PROJECT_NAME}
    ${PROJECT_SOURCES}
    ${PROJECT_HEADERS}
)

# QML modules
qt_add_qml_module(${PROJECT_NAME}
    URI arinc429_simulator
    QML_FILES
        ${PROJECT_QMLS}
)

# Include directories
target_include_directories(${PROJECT_NAME} PRIVATE ${HEADER_DIR})

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(${PROJECT_NAME} PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.apparinc429_simulator
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(${PROJECT_NAME} PRIVATE
    Qt6::Quick
    QmlFlightInstruments
)

# Group files
source_group("Source Files" FILES ${PROJECT_SOURCES})
source_group("Header Files" FILES ${PROJECT_HEADERS})
source_group("Qml Files" FILES ${PROJECT_QMLS})

install(TARGETS ${PROJECT_NAME}
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
