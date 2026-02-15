# ksef-api — C++ Qt client for KSeF API

Auto-generated Qt/C++ client library for the Polish KSeF (Krajowy System e-Faktur) API.

- API version: v2
- Generator version: 7.18.0

## Requirements

1. CMake 3.14+
2. Qt 5 or Qt 6 (Core, Network, Gui)
3. C++ compiler

## Project layout

```
ksef-api/
├── CMakeLists.txt
├── Config.cmake.in
├── reorganize.sh            # post-generation helper
├── ksef-openapi.json        # OpenAPI spec
├── include/
│   └── ksef_api/
│       └── *.h              # public headers
└── src/
    └── *.cpp                # sources
```

## Usage with CMake FetchContent

```cmake
include(FetchContent)
FetchContent_Declare(
    ksef-api
    GIT_REPOSITORY <your-repo-url>
    GIT_TAG        main
)
FetchContent_MakeAvailable(ksef-api)

target_link_libraries(your_target PRIVATE QtOpenAPIClient)
```

Then include headers as:

```cpp
#include <ksef_api/OAIAktywneSesjeApi.h>
```

## Usage as a Git submodule

```bash
git submodule add <your-repo-url> third_party/ksef-api
```

In your CMakeLists.txt:

```cmake
add_subdirectory(third_party/ksef-api)
target_link_libraries(your_target PRIVATE QtOpenAPIClient)
```

## Regenerating from OpenAPI spec

1. Run the OpenAPI Generator (outputs into `client/`):
   ```bash
   openapi-generator-cli generate -i ksef-openapi.json -g cpp-qt-client -o .
   ```
2. Reorganize generated files into `src/` and `include/`:
   ```bash
   ./reorganize.sh
   ```

## Authentication

- **Bearer** — HTTP Bearer Token (JWT)
- **SessionToken** — API key in `SessionToken` HTTP header

## Servers

- TEST: `https://api-test.ksef.mf.gov.pl/v2`

## License

See [ksef-docs](https://github.com/CIRFMF/ksef-docs) for upstream documentation and changelog.
