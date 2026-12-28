# Thread Border Router V1.1 - ESP32-H2 radio co-processor (OpenThread RCP)
# Based on examples/openthread/ot_rcp of ESP-IDF.
cmake_minimum_required(VERSION 3.16)

set(PROJECT_VER "1.1-0.1.0")

include($ENV{IDF_PATH}/tools/cmake/project.cmake)
# "Trim" the build. Include the minimal set of components, main, and anything it depends on.
idf_build_set_property(MINIMAL_BUILD ON)
project(esp_ot_rcp)
