/*
 * @Author: liyanjun43@jd.com
 * @Date: 2020-09-08 10:55:47
 * @FilePath: /individual_driver/example/ios/Runner/AppDelegate.m
 * @Description: 
 */
#include "AppDelegate.h"
#include "GeneratedPluginRegistrant.h"
#import <AVFoundation/AVCaptureDevice.h>
#import <AVFoundation/AVMediaFormat.h>
#import <Photos/PHPhotoLibrary.h>
#import <CoreLocation/CoreLocation.h>

static NSString * const gaodeKey = @"gaode";
static NSString * const baiduKey = @"baidu";
static NSString * const qqKey = @"tencent";

@interface AppDelegate()
@property (nonatomic, strong) FlutterMethodChannel *methodChannel;
@end
@implementation AppDelegate

- (BOOL)application:(UIApplication *)application
didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    
    [GeneratedPluginRegistrant registerWithRegistry:self];
    // Override point for customization after application launch.
   FlutterViewController *controller = (FlutterViewController *)self.window.rootViewController;
    
    FlutterMethodChannel *channel = [FlutterMethodChannel methodChannelWithName:@"mrd_flutter_framworks" binaryMessenger:controller];
    self.methodChannel = channel;
    [channel setMethodCallHandler:^(FlutterMethodCall* call, FlutterResult result) {
        NSLog(@"call===%@",call);
        // NSString *account = @"liyanjun0408";
        NSString *account = @"tms4f";
        if ([@"getPlatformVersion" isEqualToString:call.method]) {
            result([@"iOS " stringByAppendingString:[[UIDevice currentDevice] systemVersion]]);
        } else if ([call.method isEqualToString:@"getPin"]) {
            result(account);
        } else if ([call.method isEqualToString:@"getVirtualPin"]) {
            result(@"$test$");
        }else if ([call.method isEqualToString:@"getDevelopModeType"]){
            //环境 //0 测试  1 预发  2正式add .
            result(@(0));
        } else if ([call.method isEqualToString:@"getA2"]) {
            // result(@"AAJgbnNRAEDSFkuafms3_obzS4mmL6fYji6QDqy84frJMg_iqdX3UZ0vgEutINjv1FJSt-TovV5gDVVhxgdo6lT7V733G4Re"); //dev liyanjun0408
            // result(@"AAJfM7qRAECzH9x2Sy3wMjvEpS_iUCByOoqdI0q5k46AcqjEcAGYGZnREVRZ4cQIMJzmOk27BGE9Zq-IxXydYcXYbR7aA1gB"); //uat chengxiaolan
            // result(@"AAJeXLsHAECLAPK2fNiGNAX_rtDI8YSzuEdqVvsSyyHSrE2H1KVShUWZpxuuk-yk3zciIxO13MQS2knUBr_vHM55ITiiEhG5"); //dev fengtengxiao
            // result(@"AAJfhR0hAECPujnDvNbVlCCVoWu1opnPu3Dqsa0_b-cRq8NqiDWdevLnc77rfUoA0ubj8IOd-7tlgRXVT-7ysB12eYHkC94A"); //uat tkggjatuff1234
            result(@"AAJghmF3AECSeQuchoYUABA9MWQyfRdrUlcyMYdJ-PFV-nvogDmk6KGwq1z88plesGQ4OEI2XnXumr-qAV-MH8YIB-MN5PcT"); // dev tms4f
            // result(@"AAJgSxQ1AECF-4aq2W3KTA5YVUx4e4oBSPdl2MJOiGM4UiBnfcMFCQGIqDek9qNzuyBdluOnTEjGqwTahtaJ7xzMU41sb40H"); // dev tms5f
            // result(@"AAJgRwszAECYHEwMpSMIt8Qkw3elPFR6rwY98bjDlQyywZmmIAD81eNlQl-M2-mOKjtZ76HhajAurlMsv59pAl57ZT7LCMsa"); // dev grxx01
            // result(@"AAJfxel_AEARG1vUxGa0ps8wqF8mHA0OHjLEJfsqgdYbqPBihALlS-QE6cABOWPIv9vGtRmRCrXHPmy0ZzYTZRmztrNsbsZq"); // dev liyanjun1201
            // result(@"AAJep-QuAEBONAQgGvPiEpXpur1XZvs-4T54riIJ_Y7bTE3eQxNlBV71nejorlNAJPEzqNQZRLWtuth45cnL34IdJdW6BaRR"); //uat 2430710LS
            // result(@"AAJfO5djAEAbMnkKbWnxIaEH1b2A5Ki_eAv7NW_ez-nqElbpNWBiJy4GmGBNXXKNhjX12Dme1eP8WBYwkfOZPCfa7z-XSB96"); // dev hrrtest
            // result(@"AAJey68PAECbXz2FD84aTy0ffY9naw_akdvI2Z0kV5SPVYzvo7prNoQ0CI0cm_cDLMVO7HLAbaWRkSb07t8l6m1-LPsbLbRs"); // dev haoxiongshan
            // result(@"AAJe_p_OAEAHIa-ugQfN-J0f4ySilJ_pBhrf0PB7xqnr4WG0W4lwzLkwCidMPejm_WW0x1T3v6l-EMuGDd95aSAwdkLWvNV7"); //wenjun uat
            // result(@"AAJfZEAiAEDx3BUi23TlrIlcz6gMVUKNkpZ0CM7ZJ1XTCFjsqP1wD8XPfl-QbZEMBNl9DwKUxSO5kXR488XA5vuaZR5JS_MF");//15632046374 uat
            // result(@"AAJfkahmAEAiC_-0gk1Q3nX2wIMxtsUron1SiGtSVfjdxGXubidkGPyQwK6q_9T34YzZf0rX_btby1BqErbmyKagDanjo90_");司机用户
            // result(@"AAJgXHYqAEBBH_RzfpheZb1zC4RhQ9zOF9wjcN9sWil2XxFBHZ4UxcvCwZLCxDLi8aBmwpjAozL6ijtEALM94LEIQjWt9i7J");//liyanjun0308
            // result(@"AAJfkD_yAEAbZRR7fnHBdm1AMEddU5cZTWLRpaFeECUKunSw0z9cBXpkC2QFsgXre_etjLgP3WCO3zB_KbDVw3EO6dAqCsoB"); //  jd_6e7ddb52c07c4 uat
            // result(@"AAJfwL4rAFDYSsIp_azVS2mpwi8OrPLN8qFblQAS9ffM5yMBpPTQ8OQyf3iI0tedHQjvxaNokPD6u7KNQBRGYFntVz-4izG4G9z-2nhkhXoDRLtlkQWf2Q"); //  可爱的春雨160 uat
        } else if ([call.method isEqualToString:@"getAccount"]) {
            result(account);
        }else if ([call.method isEqualToString:@"getLoginName"]) {
            result(account);
        }  else if ([call.method isEqualToString:@"getUserName"]) {
            result(account);
        } else if ([call.method isEqualToString:@"getPhoneType"]) {
            result(@"iPhone10,1");
        }else if ([call.method isEqualToString:@"getLocationInfoWGS84"]){
            result(@{@"code":@(1),@"address":@"京东总部研发楼", @"lat":@(39.798454), @"lng":@(116.559712)});
        } else if ([call.method isEqualToString:@"getLocationInfoGCJ02"]){
            result(@{@"code":@(1),@"address":@"京东总部研发楼", @"lat":@(39.798454), @"lng":@(116.559712)});
        } else if ([call.method isEqualToString:@"showToast"]) {
            NSDictionary *toastContentDic = call.arguments;
            NSLog(@"showToast消息： %@", toastContentDic[@"toastContent"]);
        }else if ([call.method isEqualToString:@"router"]) {
            //跳转到指定页面
            [self router:call result:result];
        }else if ([call.method isEqualToString:@"getpersoninfo"]) {
            //  result(@{@"vehicleNumberClear":@"辽B765Y6"});//fengtengxiao
            //   result(@{@"vehicleNumberClear":@"京A88889"});//hrrtest
            result(@{@"vehicleNumberClear":@"京A89898",@"carrierRole":@"1",@"carrierCode":@"CR200423001627"});//tms4s
        }else if ([call.method isEqualToString:@"openOSSettingPage"]) {//打开设置页面
            [[UIApplication sharedApplication] openURL:[NSURL URLWithString:UIApplicationOpenSettingsURLString]];
        }else if ([call.method isEqualToString:@"getInstalledMap"]){//获取app装有什么app
            NSMutableDictionary * mapDic = [NSMutableDictionary dictionary];
            //baidu
            if ( [[UIApplication sharedApplication] canOpenURL:[NSURL URLWithString:@"baidumap://map/"]]) {
                mapDic[baiduKey] = @(YES);
            }else{
                mapDic[baiduKey] = @(NO);
            }

            //gaode
            if ( [[UIApplication sharedApplication] canOpenURL:[NSURL URLWithString:@"iosamap://"]]) {
                mapDic[gaodeKey] = @(YES);
            }else{
                mapDic[gaodeKey] = @(NO);
            }
            //tencent
            if ( [[UIApplication sharedApplication] canOpenURL:[NSURL URLWithString:@"qqmap://"]]) {
                mapDic[qqKey] = @(YES);
            }else{
                mapDic[qqKey] = @(NO);
            }
             mapDic[gaodeKey] = @(YES);
              mapDic[qqKey] = @(YES);
               mapDic[gaodeKey] = @(YES);
            if (result) {
                result(mapDic);
            }

        }else if ([call.method isEqualToString:@"openMapPage"]) {//打开设置页面{
             NSDictionary *arguments = call.arguments;
            //导航
              NSLog(@"openMapPage： %@",arguments);
          if (result) {
                result(nil);
            }
        }else if ([call.method isEqualToString:@"getFeedbackCount"]) {
            //获取意见反馈未读数量
            result(@{@"code":@(1), @"unreadReplyCount":@"1"});
        }else if ([call.method isEqualToString:@"getOSPrivacySetting"]) {//获取设置页面
            //获取参数
            NSDictionary *toastContentDic = call.arguments;
            NSString *settingType = toastContentDic[@"settingType"];//nil location camera  photo notification
            //定位权限
            CLAuthorizationStatus locationAuthstatus = [CLLocationManager authorizationStatus];
            int locationStatus = 2;
            if (locationAuthstatus !=kCLAuthorizationStatusAuthorizedWhenInUse && locationAuthstatus!=kCLAuthorizationStatusAuthorizedAlways) {
                locationStatus = 1;
            }
            //相机权限
            int canmeraStatus = 0;
            AVAuthorizationStatus cameraAuthstatus = [AVCaptureDevice authorizationStatusForMediaType:AVMediaTypeVideo];
            if (cameraAuthstatus == AVAuthorizationStatusRestricted || cameraAuthstatus == AVAuthorizationStatusDenied)
            {
                canmeraStatus = 1;
            }else if ( cameraAuthstatus == AVAuthorizationStatusAuthorized){
                canmeraStatus = 2;
            }
            //相册权限
            int phtoStatus = 0;
            PHAuthorizationStatus photoAuthstatus = [PHPhotoLibrary authorizationStatus];
            if (photoAuthstatus == PHAuthorizationStatusRestricted || photoAuthstatus == PHAuthorizationStatusDenied)
            {
                phtoStatus = 1;
            }else if ( photoAuthstatus == PHAuthorizationStatusAuthorized){
                phtoStatus = 2;
            }
            //通知权限
            int notificationStatus = 2;
            if ([[UIApplication sharedApplication] currentUserNotificationSettings].types == UIUserNotificationTypeNone) {
                notificationStatus = 1;
            }
            
            
            if (cameraAuthstatus == AVAuthorizationStatusNotDetermined) {
                canmeraStatus = 0;
                //如果是询问权限 去询问
                if (settingType && settingType.length>0 && [settingType isEqualToString:@"camera"]) {
                    [AVCaptureDevice requestAccessForMediaType:AVMediaTypeVideo completionHandler:^(BOOL granted) {
                        int canmeraBlocStatus = 2;
                        if (granted == YES) {
                            canmeraBlocStatus = 2;
                        }else{
                            canmeraBlocStatus = 1;
                        }
                        NSDictionary *dic = @{
                            @"location":@(locationStatus),
                            @"camera":@(canmeraBlocStatus),
                            @"photo":@(phtoStatus),
                            @"notification":@(notificationStatus),
                        };
                        
                        result(dic);
                    }];
                    return;
                }
            }
            
            
            if (photoAuthstatus == PHAuthorizationStatusNotDetermined) {
                phtoStatus = 0;
                //如果是询问权限 去询问
                if ( settingType && settingType.length>0&& [settingType isEqualToString:@"photo"]) {
                    [PHPhotoLibrary requestAuthorization:^(PHAuthorizationStatus status) {
                        int phtoBlocStatus = 0;
                        if (status == PHAuthorizationStatusRestricted || status == PHAuthorizationStatusDenied)
                        {
                            phtoBlocStatus = 1;
                        }else if (status == PHAuthorizationStatusNotDetermined){
                            phtoBlocStatus = 0;
                        }else{
                            phtoBlocStatus = 2;
                        }
                        NSDictionary *dic = @{
                            @"location":@(locationStatus),
                            @"camera":@(canmeraStatus),
                            @"photo":@(phtoBlocStatus),
                            @"notification":@(notificationStatus),
                        };
                        
                        result(dic);
                    }];
                    return;
                }
            }
            
            NSDictionary *dic = @{
                @"location":@(locationStatus),
                @"camera":@(canmeraStatus),
                @"photo":@(phtoStatus),
                @"notification":@(notificationStatus),
            };
            
             result(dic);
        }else {
            result(nil);
        }
    }];
    // 通过 FlutterEventChannel 通知 Flutter 原生有推送消息，用于 Flutter 刷新消息红点
    NSString *eventChannelName = @"plugins.flutter.io/mrd_flutter_framworks_event";
    FlutterMethodChannel *messageEvent = [FlutterMethodChannel methodChannelWithName:eventChannelName binaryMessenger:controller];;
    // [messageEvent setStreamHandler:self];
     [messageEvent setMethodCallHandler:^(FlutterMethodCall* call, FlutterResult result) {
         result(nil);
     }];
    return [super application:application didFinishLaunchingWithOptions:launchOptions];
}


- (void)router:(FlutterMethodCall *)call result:(FlutterResult)result {
    NSString *actionKey = @"router_action";
    NSDictionary *arguments = call.arguments;
    NSString *actionValue = [arguments objectForKey:actionKey];
    
    if ([actionValue isEqualToString:@"com.jd.mrd.action.LOADING_SCAN"]) {
        //打开结算详情  计费状态 1 待确认 2 审核中 3 待付款 4 待重新确认 5 已结算 6 审核中
        //transFeeCode
        NSArray *list = [arguments objectForKey:@"scannedCargos"];
        NSLog(@"list ===%@",list);
    }
}


@end
