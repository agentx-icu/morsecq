@import XCTest;

#if MORSECQ_DART_XCTEST
@import integration_test;

INTEGRATION_TEST_IOS_RUNNER(MorseCQDartTests)
#else
@interface RunnerTests : XCTestCase
@end

@implementation RunnerTests
- (void)testExample {
  // The normal Runner scheme launches the app without a Dart integration suite.
}
@end
#endif
