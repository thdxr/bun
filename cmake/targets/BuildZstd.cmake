register_repository(
  NAME
    zstd
  REPOSITORY
    facebook/zstd
  COMMIT
    916e8e70b33317d469a41ee837e47317807815c8
)

register_cmake_command(
  TARGET
    zstd
  TARGETS
    libzstd_static
  ARGS
    -Sbuild/cmake
    -DZSTD_BUILD_STATIC=ON
    -DZSTD_BUILD_PROGRAMS=OFF
    -DZSTD_BUILD_TESTS=OFF
    -DZSTD_BUILD_CONTRIB=OFF
  LIB_PATH
    lib
  LIBRARIES
    zstd_static WIN32
    zstd UNIX
)
