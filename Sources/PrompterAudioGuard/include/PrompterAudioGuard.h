#import <Foundation/Foundation.h>
NS_ASSUME_NONNULL_BEGIN
@interface SPAudioExceptionGuard : NSObject
+ (BOOL)perform:(void (NS_NOESCAPE ^)(void))operation error:(NSError * _Nullable * _Nullable)error;
@end
NS_ASSUME_NONNULL_END
