# Banner

#### Contents

- [1. Load the banner](#1-load-the-banner)
- [2. Display the banner](#2-load-the-interstitial)
- [3. Hide the banner](#3-hide-the-banner)
- [4. Banner sizes](#4-banner-sizes)

Banners are small visual ads that appear inside your application covering a small portion of the screen. The ad is not closed by the user, but is instead dismissed programmatically.

Please make sure that the refresh interval in the ad network dashboard is disabled, otherwise you may experience unexpected behaviour. 

## 1. Load the banner

To load an video, go back to where you initialised the Tapdaq SDK, then add the following code into your application:

Tapdaq.init(options).then(function() {
    Tapdaq
        .createAd(Ad.AdTypes.BANNER)
        .forSize(Ad.AdBannerSizes.SMART)
        .then(function(bannerAd) {
            bannerAd.load();
        });
});

The banner needs to be loaded for a specific size. You can see a full list of [[Ad.AdBannerSizes here|Banner#banner-sizes]].

## 2. Display the banner

To display the video we recommend using the didLoad() listener. To do this, create a callback method and subscribe it to the didLoad() listener before loading the ad.

Banners can be placed at the top or bottom of the screen, use the Ad.AdBannerPositions parameter to set this.

```javascript
var bannerLoaded = function(event) {
    if (event.target.getType() === Ad.AdTypes.BANNER) {
        Tapdaq.showAd(Ad.AdTypes.BANNER, Ad.AdBannerPositions.BOTTOM);
    }
};

Tapdaq.init(options).then(function() {
    Tapdaq
        .createAd(Ad.AdTypes.BANNER)
        .forSize(Ad.AdBannerSizes.SMART)
        .then(function(bannerAd) {
            bannerAd.on(Ad.events.didLoad, bannerLoaded);
            bannerAd.load();
        });
});
```

It is also possible to check the banner is loaded before displaying it to the user, as shown below:

```javascript
if (Tapdaq.isReady(Ad.AdTypes.BANNER, Ad.AdBannerSizes.SMART)) {
    Tapdaq.showAd(Ad.AdTypes.BANNER, Ad.AdBannerPositions.BOTTOM);
}
```

## 3. Hide the banner

To hide the banner from the screen at any time, use the following statement:

```javascript
Tapdaq.hideBanner(Ad.AdBannerPositions.BOTTOM);
```

Export your application to iOS and Android, then run your application to test the ad displays correctly.

## 4. Banner sizes

| Ad.AdBannerSizes Size   | Google AdMob  | Facebook Audience Network | InMobi |
| ------------------------|:-------------:| :------------------------:| :-----:|
| TDMBannerStandard       | 320x50        | 320x50                    | 320x50 |
| TDMBannerLarge          | 320x100       | 320x90                    |    N/A |
| TDMBannerMedium         | 300x250       | 300x250                   | 300x250|
| TDMBannerFull           | 468x60        |    N/A                    |    N/A |
| TDMBannerLeaderboard    | 728x90        |    N/A                    |    N/A |
| TDMBannerSmartPortrait  | various       |    N/A                    |    N/A |
| TDMBannerSmartLandscape | various       |    N/A                    |    N/A |

## Need help?

If you are having any problems integrating, feel free to contact us on [support@tapdaq.com](mailto:support@tapdaq.com) and we will be more than happy to help.

## What's next?

Now that you have successfully integrated a banner into your app, what would you like to do next?

- [[Integrate an interstitial ad|Interstitial]]
- [[Integrate a video ad|Video]]
- [[Integrate a rewarded video ad|Rewarded Video]]
- [[Integrate a native ad|Native Ads]]
- [[View the full list of callbacks|Advanced#callbacks]]
- [[Test your setup in the mediation debugger|Mediation Debugger]]
