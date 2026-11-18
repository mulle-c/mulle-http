#!/bin/bash
set -e

: "mulle-http Run test suite and verify"

# Step 2a: Build mulle-http
echo "Building mulle-http..."
cd /home/src/srcO/mulle-c/mulle-http
mkdir -p build
cd build
cmake .. -DCMAKE_BUILD_TYPE=Release
make -j"$(nproc)"

# Step 2c: Run the test suite
echo "Running mulle-http test suite..."
make test

# Step 2d: Check test results
TEST_OUTPUT=$(make test 2>&1)
echo "${TEST_OUTPUT}"

# Check if tests passed
if echo "${TEST_OUTPUT}" | grep -qi "fail\|error"; then
   echo "WARNING: Some tests failed. Review test output above."
   echo "Consider: git cherry-pick --abort and try a different fix"
   exit 1
fi

echo "All tests passed successfully."
echo "Fix verified in mulle-http test suite."