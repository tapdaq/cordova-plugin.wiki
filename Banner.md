# Banner

#### Contents

- [1. Load the banner](#1-load-the-banner)
- [2. Display the banner](#2-load-the-interstitial)
- [3. Hide the banner](#3-hide-the-banner)
- [4. Banner sizes](#4-banner-sizes)

Banners are small visual ads that appear inside your application covering a small portion of the screen. The ad is not closed by the user, but is instead dismissed programmatically.

Please make sure that the refresh interval in the ad network dashboard is disabled, otherwise you may experience unexpected behaviour. 

## 1. Load the banner

To load an banner, add the following to your application:

```javascript
const loadOpts = {
    didLoad: function(response) {
        // banner ad loaded
    },
    didFailToLoad: function(error, response) {
        // banner ad failed to load
    }
};

Tapdaq.loadBanner("my_banner_tag", "standard", loadOpts);
```

The banner needs to be loaded for a specific size. You can see a full list of [[Tapdaq.BannerSize here|Banner#banner-sizes]].

Alternatively, you can load a banner giving a custom size, the SDK will attempt to load an ad that closely resembles the required dimensions.

```javascript
Tapdaq.loadBanner("my_banner_tag", { width: 300, height: 150 }, loadOpts);
```

## 2. Display the banner

To display the video we recommend using the didLoad() listener. To do this, create a callback method and subscribe it to the didLoad() listener before loading the ad.

Banners can be placed at the top or bottom of the screen, use the Tapdaq.BannerPosition parameter to set this.

```javascript
const loadOpts = {
    didLoad: function(response) {
        Tapdaq.showBanner("my_banner_tag", Tapdaq.BannerSize.Standard);
    }
};
```

Alternatively, you can provide a custom position on the screen to display the banner, like so:

```javascript
const loadOpts = {
    didLoad: function(response) {
        Tapdaq.showBanner("my_banner_tag", { x: 100, y: 500 });
    }
};
```

It is also possible to check the banner is loaded before displaying it to the user, as shown below:

```javascript
Tapdaq.isBannerReady(function(isReady) {
    if (isReady) {
        Tapdaq.showBanner("my_banner_tag", Tapdaq.BannerPosition.Top);
    }
});
```

## 3. Hide the banner

To temporarily hide a banner from the screen at any time, use the following code:

```javascript
Tapdaq.hideBanner("my_banner_tag");
```

You can also destroy the banner, which will like so: 

```javascript 
Tapdaq.destroyBanner("my_banner_tag");
```

Export your application to iOS and Android, then run your application to test the ad displays correctly.

## 4. Banner sizes

| Ad.AdBannerSizes        | Google AdMob  | Facebook Audience Network | InMobi |
| ------------------------|:-------------:| :------------------------:| :-----:|
| standard                | 320x50        | 320x50                    | 320x50 |
| large                   | 320x100       | 320x90                    |    N/A |
| medium                  | 300x250       | 300x250                   | 300x250|
| full                    | 468x60        |    N/A                    |    N/A |
| leaderboard             | 728x90        |    N/A                    |    N/A |
| smart                   | various       |    N/A                    |    N/A |

## Need help?

If you are having any problems integrating, feel free to contact us on [support@tapdaq.com](mailto:support@tapdaq.com) and we will be more than happy to help.

## What's next?

Now that you have successfully integrated a banner into your app, what would you like to do next?

- [[Integrate an interstitial ad|Interstitial]]
- [[Integrate a video ad|Video]]
- [[Integrate a rewarded video ad|Rewarded Video]]
- [[Integrate a native ad|Native Ads]]
- [[View the full list of callbacks|Advanced#advert-callbacks]]
- [[Test your setup in the debugger|Debugger]]
