class ThemeResponse {
  final int? themeVersion;
  final String? themeId;
  final String? font;
  final String? resourceURL;
  final List<Background>? background;
  final AppColor? color;
  final PromotionSetting? promotionSetting;
  final Logo? logo;
  final bool? isDefault;

  ThemeResponse({
    this.themeVersion,
    this.themeId,
    this.font,
    this.resourceURL,
    this.background,
    this.color,
    this.promotionSetting,
    this.logo,
    this.isDefault,
  });

  ThemeResponse.defaultTheme()
      : themeVersion = null,
        themeId = null,
        font = null,
        resourceURL = null,
        background = null,
        color = null,
        promotionSetting = null,
        logo = null,
        isDefault = true;
}

class Logo {
  final String? logoImage;
  Logo({
    this.logoImage,
  });
}

class AppColor {
  final String? primaryColor;
  final String? secondaryColor;
  final String? thirdColor;
  final String? supportColor;
  AppColor({
    this.primaryColor,
    this.secondaryColor,
    this.thirdColor,
    this.supportColor,
  });
}

class Background {
  final String? bgImage;
  final String? bgButton;
  final String? bgMenu;
  final String? osPlatform;

  Background({
    this.bgImage,
    this.bgButton,
    this.bgMenu,
    this.osPlatform,
  });
}

class PromotionSetting {
  final dynamic timeDisplayCloseButton;
  final List<Promotion>? promotions;

  PromotionSetting({
    this.timeDisplayCloseButton,
    this.promotions,
  });
}

class Promotion {
  final String? id;
  final String? timerSlide;
  final String? startDate;
  final String? image;
  final String? endDate;
  final String? advertisementUrl;

  Promotion({
    this.id,
    this.timerSlide,
    this.startDate,
    this.image,
    this.endDate,
    this.advertisementUrl,
  });
}
