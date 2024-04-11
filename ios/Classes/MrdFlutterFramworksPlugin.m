#import "MrdFlutterFramworksPlugin.h"

@implementation MrdFlutterFramworksPlugin
+ (void)registerWithRegistrar:(NSObject<FlutterPluginRegistrar>*)registrar {
  FlutterMethodChannel* channel = [FlutterMethodChannel
      methodChannelWithName:@"mrd_flutter_framworks"
            binaryMessenger:[registrar messenger]];
  MrdFlutterFramworksPlugin* instance = [[MrdFlutterFramworksPlugin alloc] init];
  [registrar addMethodCallDelegate:instance channel:channel];
}

- (void)handleMethodCall:(FlutterMethodCall*)call result:(FlutterResult)result {
    if ([@"getPlatformVersion" isEqualToString:call.method]) {
        result([@"iOS " stringByAppendingString:[[UIDevice currentDevice] systemVersion]]);
    } else if ([call.method isEqualToString:@"getPin"]) {
        result(@"fengtengxiao");
    } else if ([call.method isEqualToString:@"getDevelopModeType"]){
        //环境 //0 测试  1 预发  2正式
        result(@(0));
    } else if ([call.method isEqualToString:@"getA2"]) {
        result(@"AAJd0l8EAEBecm3hTqruEEyvKb3zumQfNKsqEjNQyVpHMnyXe9xTEkM3r2alV-Eal-5WQ3GPH-KShq70Ev5UQ3rP-Om6Z5oJ");
    } else if ([call.method isEqualToString:@"getAccount"]) {
        result(@"fengtengxiao");
    } else if ([call.method isEqualToString:@"getUserName"]) {
        result(@"fengtengxiao");
    } else if ([call.method isEqualToString:@"getPhoneType"]) {
        result(@"iPhone10,1");
    }else if ([call.method isEqualToString:@"getReturnTest"]) {
        result(@0);
    } else {
        result(FlutterMethodNotImplemented);
    }
}

@end
