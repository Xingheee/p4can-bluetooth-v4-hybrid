#import <Foundation/Foundation.h>
#import <WebKit/WebKit.h>
#import "P4WiFiTransport.h"

static BOOL gOriginalWasCalled = NO;

__attribute__((objc_runtime_name("_TtC11P4Bluetooth15PanelController")))
@interface TestPanelController : NSObject
@end

@implementation TestPanelController
- (void)userContentController:(WKUserContentController *)userContentController
        didReceiveScriptMessage:(WKScriptMessage *)message
                replyHandler:(void (^)(id _Nullable, NSString * _Nullable))replyHandler {
    gOriginalWasCalled = YES;
    replyHandler(@{@"original": @YES}, nil);
}
@end

@interface FakeMessage : NSObject
@property (nonatomic, strong) id body;
@end
@implementation FakeMessage
@end

static void expect(BOOL condition, NSString *message) {
    if (!condition) { fprintf(stderr, "FAIL: %s\n", message.UTF8String); exit(1); }
}

int main(void) {
    @autoreleasepool {
        TestPanelController *controller = [TestPanelController new];
        WKUserContentController *ucc = [WKUserContentController new];

        FakeMessage *message = [FakeMessage new];
        message.body = @{@"path": @"/wifi/status", @"method": @"GET", @"body": @""};
        __block NSDictionary *wifiReply = nil;
        __block BOOL called = NO;
        [controller userContentController:ucc
                  didReceiveScriptMessage:(WKScriptMessage *)message
                              replyHandler:^(id result, NSString *error) {
            wifiReply = (NSDictionary *)result;
            called = YES;
        }];
        expect(called, @"wifi status reply was not invoked");
        expect([wifiReply[@"ok"] boolValue], @"wifi status ok");
        expect([wifiReply[@"wifi"][@"host"] isKindOfClass:NSString.class], @"wifi status has host");
        expect(!gOriginalWasCalled, @"wifi path should not reach original handler");

        message.body = @{@"path": @"/api/check", @"method": @"GET", @"body": @""};
        called = NO;
        gOriginalWasCalled = NO;
        [controller userContentController:ucc
                  didReceiveScriptMessage:(WKScriptMessage *)message
                              replyHandler:^(id result, NSString *error) {
            called = YES;
        }];
        expect(gOriginalWasCalled, @"non-wifi path did not reach original handler");
        expect(called, @"original handler reply missing");

        // v4/new-UI path: `/b/api/...` is served over Wi-Fi when reachable,
        // and falls through to the original handler otherwise.
        P4WiFiTransport *transport = [P4WiFiTransport shared];
        __block NSDictionary *probeResult = nil;
        __block BOOL probeDone = NO;
        [transport setHost:@"127.0.0.1:8080" reply:^(NSDictionary *r) { probeResult = r; probeDone = YES; }];
        while (!probeDone) [[NSRunLoop currentRunLoop] runMode:NSDefaultRunLoopMode beforeDate:[NSDate dateWithTimeIntervalSinceNow:0.05]];
        probeDone = NO;
        [transport probeWithReply:^(NSDictionary *r) { probeResult = r; probeDone = YES; }];
        while (!probeDone) [[NSRunLoop currentRunLoop] runMode:NSDefaultRunLoopMode beforeDate:[NSDate dateWithTimeIntervalSinceNow:0.05]];
        expect([probeResult[@"wifi"][@"reachable"] boolValue], @"mock host reachable for /b/api test");

        message.body = @{@"path": @"/b/api/profile/status", @"method": @"GET", @"body": @""};
        __block NSDictionary *apiReply = nil;
        called = NO;
        gOriginalWasCalled = NO;
        [controller userContentController:ucc didReceiveScriptMessage:(WKScriptMessage *)message
                             replyHandler:^(id result, NSString *error) { apiReply = result; called = YES; }];
        NSDate *deadline = [NSDate dateWithTimeIntervalSinceNow:8.0];
        while (!called && [[NSDate date] compare:deadline] == NSOrderedAscending) {
            [[NSRunLoop currentRunLoop] runMode:NSDefaultRunLoopMode beforeDate:[NSDate dateWithTimeIntervalSinceNow:0.05]];
        }
        expect(called, @"WiFi /b/api reply missing");
        expect([apiReply[@"profileName"] isKindOfClass:NSString.class], @"WiFi /b/api returned firmware JSON");
        expect(!gOriginalWasCalled, @"WiFi /b/api should not hit original handler");

        [transport setHost:@"127.0.0.1:65534" reply:^(NSDictionary *r) { probeResult = r; probeDone = YES; }];
        while (!probeDone) {
            probeDone = NO;
            [[NSRunLoop currentRunLoop] runMode:NSDefaultRunLoopMode beforeDate:[NSDate dateWithTimeIntervalSinceNow:0.05]];
            break;
        }
        probeDone = NO;
        [transport probeWithReply:^(NSDictionary *r) { probeResult = r; probeDone = YES; }];
        while (!probeDone) [[NSRunLoop currentRunLoop] runMode:NSDefaultRunLoopMode beforeDate:[NSDate dateWithTimeIntervalSinceNow:0.05]];
        message.body = @{@"path": @"/b/api/profile/status", @"method": @"GET", @"body": @""};
        called = NO;
        gOriginalWasCalled = NO;
        [controller userContentController:ucc didReceiveScriptMessage:(WKScriptMessage *)message
                             replyHandler:^(id result, NSString *error) { called = YES; }];
        expect(gOriginalWasCalled, @"offline /b/api did not fall back to original handler");
        expect(called, @"fallback reply missing");

        puts("P4WiFiInjectorSmoke: all assertions passed");
    }
    return 0;
}
