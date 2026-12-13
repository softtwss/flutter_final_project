# Wonderwall — Debugging Trace

Author: Assiya Kengesbay
Date: December 11, 2026

## 1. Objective

Demonstrate how to reproduce, identify and fix a runtime error using a Dart stack trace and automated regression tests.

## 2. Reproduction

A controlled defect was introduced in an isolated demonstration test.

File: test/debugging/trace_demo_test.dart

Original implementation:

    int firstDiscovery(List<int> discoveries) {
      return discoveries[0];
    }

The function was called with an empty list.

## 3. Error Message

    RangeError (length): Invalid value:
    Valid value range is empty: 0

## 4. Stack Trace Analysis

First application-owned stack frame:

    test/debugging/trace_demo_test.dart 4:21 firstDiscovery

- File: test/debugging/trace_demo_test.dart
- Line: 4
- Column: 21
- Function: firstDiscovery

## 5. Root Cause

The function attempted to access index zero without checking whether the list contained any elements.

## 6. Solution

Check whether the list is empty before accessing its first element.

    int firstDiscovery(List<int> discoveries) {
      return discoveries.isEmpty ? 0 : discoveries.first;
    }

## 7. Regression Tests

- Empty list returns zero.
- Non-empty list returns its first element.

## 8. Evidence

Before the fix:

- docs/testing/trace-before.txt

After the fix:

- docs/testing/trace-after.txt

## 9. Conclusion

Stack traces help identify the exact location and cause of runtime errors. Regression tests help prevent the same defect from appearing again.

This was a controlled debugging exercise, not a previously discovered production defect.
