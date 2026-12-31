#import "PrompterAudioGuard.h"
@implementation SPAudioExceptionGuard
+ (BOOL)perform:(void (NS_NOESCAPE ^)(void))operation error:(NSError **)error {
    @try { operation(); return YES; }
    @catch (NSException *exception) {
        if (error) *error = [NSError errorWithDomain:@"PrompterAudio" code:1 userInfo:@{
            NSLocalizedDescriptionKey: [NSString stringWithFormat:@"Could not start the selected audio input: %@. Check the USB interface and its input format in Audio MIDI Setup.", exception.reason ?: exception.name]
        }];
        return NO;
    }
}
@end
