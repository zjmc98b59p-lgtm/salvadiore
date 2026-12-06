#import <UIKit/UIKit.h>

@interface SBUILegibilityLabel : UIView
@property (nonatomic, strong) UIFont *font;
@property (nonatomic, copy) NSString *string;
@property (nonatomic, strong) UIColor *textColor;
@end

@interface SBFLockScreenDateSubtitleDateView : UIView
@end

@interface SBFLockScreenDateView : UIView
@property (nonatomic, strong) SBUILegibilityLabel *timeLabel;
@property (nonatomic, strong) SBFLockScreenDateSubtitleDateView *dateSubtitleView;
- (void)applyiOS16Style;
@end

%hook SBFLockScreenDateView

- (void)layoutSubviews {
    %orig;
    [self applyiOS16Style];
}

%new
- (void)applyiOS16Style {
    SBUILegibilityLabel *timeLbl = [self valueForKey:@"_timeLabel"];
    UIView *dateView = [self valueForKey:@"_dateSubtitleView"];

    if (timeLbl) {
        // Крупный жирный шрифт в стиле iOS 16
        UIFontDescriptor *desc = [[UIFont systemFontOfSize:86 weight:UIFontWeightHeavy] fontDescriptor];
        // Пробуем включить округлые формы символов, если поддерживается системой
        UIFontDescriptor *roundedDesc = [desc fontDescriptorWithDesign:UIFontDescriptorSystemDesignRounded];
        UIFont *clockFont = roundedDesc ? [UIFont fontWithDescriptor:roundedDesc size:86] : [UIFont systemFontOfSize:86 weight:UIFontWeightHeavy];

        timeLbl.font = clockFont;

        // Мягкая тень для читаемости на светлых обоях
        timeLbl.layer.shadowColor = [UIColor blackColor].CGColor;
        timeLbl.layer.shadowOffset = CGSizeMake(0, 2);
        timeLbl.layer.shadowOpacity = 0.25;
        timeLbl.layer.shadowRadius = 6.0;
    }

    // Меняем порядок: дата сверху (как в iOS 16), крупные часы сразу под ней
    if (dateView && timeLbl) {
        CGRect dateFrame = dateView.frame;
        CGRect timeFrame = timeLbl.frame;

        dateFrame.origin.y = 0;
        dateView.frame = dateFrame;

        timeFrame.origin.y = dateFrame.size.height + 2;
        timeFrame.size.height = 96;
        timeLbl.frame = timeFrame;
    }
}

// Увеличиваем область контейнера, чтобы крупные цифры не обрезались снизу
- (CGRect)bounds {
    CGRect b = %orig;
    if (b.size.height < 130) {
        b.size.height = 130;
    }
    return b;
}

%end
