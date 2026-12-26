project(
  'app',
  'cpp',
  default_options: [
    'cpp_std=c++23',
    'warning_level=3',
    'werror=true',
    # Keep optimization enabled in development for Nix's FORTIFY_SOURCE.
    'buildtype=debugoptimized',
    'b_ndebug=if-release',
    'b_pie=true',
  ],
)

executable('app', 'src/main.cpp')
