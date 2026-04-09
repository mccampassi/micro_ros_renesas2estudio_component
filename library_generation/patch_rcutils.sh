#!/bin/bash
FILE="$1/micro_ros_src/src/rcutils/include/rcutils/error_handling.h"
python3 -c "
import sys
with open('$FILE', 'r') as f:
    content = f.read()
content = content.replace('#include <stdlib.h>', '#if defined(__cplusplus)\n#include <cstdlib>\n#else\n#include <stdlib.h>\n#endif')
content = content.replace('#include <string.h>', '#if defined(__cplusplus)\n#include <cstring>\n#else\n#include <string.h>\n#endif')
with open('$FILE', 'w') as f:
    f.write(content)
"
