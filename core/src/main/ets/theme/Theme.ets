export namespace Theme {

  export namespace Colors {

    // Main App Background (Vibrant Green)
    export function globalBackground(): Resource {
      return $r('app.color.global_background');
    }

    // 2x2 Grid Buttons Background (Primary Blue)
    export function buttonBackgroundBlue(): Resource {
      return $r('app.color.button_background_blue');
    }

    export function textOpacityWhite(): Resource {
      return $r('app.color.textOpacityWhite'); // #CCFFFFFF
    }

    // Main Text and Icon Color
    export function textPrimaryWhite(): Resource {
      return $r('app.color.text_primary_white');
    }

    export function accentYellow(): Resource {
      return $r('app.color.accent_Yellow'); // #F1C40F
    }

    // Gold Coin Icon Color
    export function iconCoinGold(): Resource {
      return $r('app.color.icon_coin_gold');
    }

    // Rank/Medal Highlight Color
    export function iconRankMedal(): Resource {
      return $r('app.color.icon_rank_medal');
    }

    // User Avatar Border
    export function avatarBorderColor(): Resource {
      return $r('app.color.avatar_border_color');
    }

    // Exam Score Card Background
    export function cardBackgroundWhite(): Resource {
      return $r('app.color.card_background_white');
    }

    // Dark Text for White Cards
    export function cardTextDark(): Resource {
      return $r('app.color.card_text_dark');
    }

    // Semi-transparent White for Progress Tracks (30% Alpha)
    export function progressTrackTransparent(): Resource {
      return $r('app.color.progress_track_transparent');
    }

    // Success Status Green
    export function successAccentGreen(): Resource {
      return $r('app.color.success_accent_green');
    }

    // Error Status Red
    export function errorAccentRed(): Resource {
      return $r('app.color.error_accent_red');
    }

    // Slightly Darker Blue for Secondary Actions
    export function settingsButtonBlueDark(): Resource {
      return $r('app.color.settings_button_blue_dark');
    }
  }

  export namespace FontSize {
    export const fontSizeXS = '18fp'; // Labels / Timer

    export const fontSizeSmall = '24fp'; // Status (Coin/Rank)

    export const fontSizeMedium = '28fp'; // Grid Button Text

    export const fontSizeLarge = '32fp'; // Section Headers

    export const fontSizeXLarge = '38fp'; // App Title (ANTON)
  }

  export namespace Spacing {
    export const marginPage = 24;
    export const gutterElement = 12;
    export const spacingSmall = 8;
    export const paddingCard = 16;
    export const borderRadiusLarge = 24;
    export const borderRadiusMedium = 16;
    export const iconSizeMain = 40;
  }

  export namespace ComponentSize {
    export const iconSizeSmall = 20;

    export const iconSizeMedium = 32; // Grid Icons (Star/Book)

    export const avatarSizeLarge = 64; // Main User Avatar

    export const buttonHeightMedium = 90; // Grid Buttons

    export const buttonHeightLarge = 110; // Main Action Buttons
  }

  export namespace Weight {
    // Bold (For main titles like "ANTON" or "PERFECT!")
    export const fontWeightHeader = 700;

    // Medium (For grid buttons and sub-headers)
    export const fontWeightMedium = 500;

    // Regular (For small labels and info text)
    export const fontWeightRegular = 400;
  }

  export namespace FontFamily {
    export const defaultFont = 'HarmonyOS Sans';
  }

  export namespace Padding {
    export const xs = 6;

    export const small = 10;

    export const medium = 14;

    export const large = 18;

    export const xlarge = 24;

    export function horizontal(value: number): Padding {
      return { left: value, right: value };
    }

    export function vertical(value: number): Padding {
      return { top: value, bottom: value };
    }

    export function all(value: number): Padding {
      return {
        left: value,
        right: value,
        top: value,
        bottom: value
      };
    }

    export function only(p: Padding): Padding {
      return p;
    }
  }

  export namespace Margin {
    export const xs = 4;

    export const small = 8;

    export const medium = 12;

    export const large = 16;

    export const xlarge = 24;

    export const xXlarge = 48;
    export function horizontal(value: number): Margin {
      return { left: value, right: value };
    }

    export function vertical(value: number): Margin {
      return { top: value, bottom: value };
    }

    export function all(value: number): Margin {
      return {
        left: value,
        right: value,
        top: value,
        bottom: value
      };
    }

    export function only(m: Margin): Margin {
      return m;
    }
  }

  export namespace ButtonSize {

    export const widthLarge = 150;

    export const widthMedium = 130;

    export const height = 42;

  }

  export namespace Radius {
    export const small = 6;

    export const medium = 10;

    export const large = 16;

    export const xlarge = 24;
    export const xXLarge = 48;

    export const pill = 999;
  }
}