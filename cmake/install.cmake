#  Copyright (c) 2019, Gregory Rogers and Philipp Claßen
#  All rights reserved.
#
#  Distributed under the MIT Software License. (See accompanying
#  file LICENSE or copy at https://opensource.org/licenses/MIT)

include(CMakePackageConfigHelpers)

configure_package_config_file(
    "${CMAKE_SOURCE_DIR}/cmake/cppqc-config.cmake.in"
    "${CMAKE_BINARY_DIR}/cppqc-config.cmake"
    INSTALL_DESTINATION share/cppqc
)

write_basic_package_version_file(
    "${CMAKE_BINARY_DIR}/cppqcConfigVersion.cmake"
    VERSION ${PROJECT_VERSION}
    COMPATIBILITY SameMajorVersion
)

configure_file(
    "${PROJECT_SOURCE_DIR}/cppqc.pc.in"
    "${CMAKE_BINARY_DIR}/cppqc.pc"
    @ONLY
)

install(DIRECTORY
    ${CMAKE_SOURCE_DIR}/include/cppqc
    DESTINATION include
)

install(FILES
    "${CMAKE_BINARY_DIR}/cppqcConfig.cmake"
    "${CMAKE_BINARY_DIR}/cppqcConfigVersion.cmake"
    DESTINATION share/cppqc)
    
install(FILES
    ${CMAKE_SOURCE_DIR}/LICENSE
    DESTINATION share/license/cppqc
)

install(FILES
    ${CMAKE_BINARY_DIR}/cppqc.pc
    DESTINATION lib/pkgconfig
)
