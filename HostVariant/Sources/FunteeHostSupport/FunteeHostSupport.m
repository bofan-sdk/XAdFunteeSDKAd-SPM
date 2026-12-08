#import "FunteeHostSupport.h"

// 只保留本适配器定义的类；不引用厂商注入符号。
#define WM_LINK(id, symbol) extern const char id __asm__(symbol); __attribute__((used)) static const void *const id##Reference = &id
WM_LINK(wmAdapter0, "_OBJC_CLASS_$_FTAdNativeMediaView");
WM_LINK(wmAdapter1, "_OBJC_CLASS_$_XAdFunteeInterstitialAd");
WM_LINK(wmAdapter2, "_OBJC_CLASS_$_XAdFunteeNativeAd");
WM_LINK(wmAdapter3, "_OBJC_CLASS_$_XAdFunteeRewardedVideoAd");
WM_LINK(wmAdapter4, "_OBJC_CLASS_$_XAdFunteeSplashAd");
