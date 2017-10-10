# Interstitial

#### Contents

- [1. Register a placement tag](#1-register-a-placement-tag)
- [2. Load the interstitial](#2-load-the-interstitial)
- [3. Display the interstitial](#3-display-the-interstitial)
- [4. Load another interstitial on close](#4-load-another-interstitial-on-close)

Interstitials are full-screen visuals that appear inside your application.

## 1. Register a placement tag

To begin preparations for displaying an interstitial, go back to your **onDeviceReady()** method where you had setup the Tapdaq SDK, and add modify it to look like this:

```javascript
var Ad = cordova.require("cordova-plugin-tapdaq.ads.Ad");

var options = {
    ios: {
        appId: "YOUR_IOS_APP_ID",
        clientKey: "YOUR_IOS_CLIENT_KEY"
    },
    android: {
        appId: "YOUR_ANDROID_APP_ID",
        clientKey: "YOUR_ANDROID_CLIENT_KEY"
    }, 
    enabledPlacements: [
        {
            adType: Ad.AdTypes.INTERSTITIAL,
            tags: ["main_menu"]
        }
    ]
};
```
        
*Note: Here we use the example of a "main_menu", but you can use any custom string e.g. "my_custom_tag". You can also add multiple placement tags by adding them to the tags array e.g. ["main_menu", "my_custom_tag"].*

## 2. Load the interstitial

To load an interstitial, add the following code into your application:

```javascript
Tapdaq.on(Tapdaq.events.didInitialise, function(event) {
    Tapdaq
        .createAd(Ad.AdTypes.INTERSTITIAL)
        .forTag("main_menu")
        .then(function(interstitialAd) {
            // add listeners here
        });
});
```

The **didInitialise()** listener is invoked when the Tapdaq SDK has finished loading it's config, and is ready to begin loading ads.

## 3. Display the interstitial

To display the interstitial we recommend using the **didLoad()** listener. To do this, create a callback method and subscribe it to the **didLoad()** listener.

```javascript
var interstitialLoaded = function(event) {
    if (event.target.getType() == Ad.AdTypes.INTERSTITIAL &&
            event.target.getTag() == "main_menu") {
        Tapdaq.showAd(Ad.AdTypes.INTERSTITIAL, "main_menu");
    }
};

Tapdaq.on(Tapdaq.events.didInitialise, function(event) {
    Tapdaq
        .createAd(Ad.AdTypes.INTERSTITIAL)
        .forTag("main_menu")
        .then(function(interstitialAd) {
            interstitialAd.on(Ad.events.didLoad, interstitialLoaded);
        });
});
```

It is also possible to check the interstitial is loaded before displaying it to the user, as shown below:

```javascript
if (Tapdaq.isReady(Ad.AdTypes.INTERSTITIAL, "main_menu")) {
    Tapdaq.showAd(Ad.AdTypes.INTERSTITIAL, "main_menu");
}
```

Build your application to iOS and Android, then run your application to test the ad displays correctly.

## 4. Load another interstitial on close

If you wish to load another interstitial after you have shown one, implement *one* of the following options:

### A. Auto Reload all Ads
To auto reload all ads using the same placement tag set the **Auto Reload** option in Tapdaq Settings, like so:
![Interstitial - Auto Reload](https://storage.googleapis.com/tapdaq-site-assets/docs/unity/interstitial-autoreload.png)

### B. Implement Delegate Event
Add a delegate event for OnAdClosed, then call load within the delegate method like so:
```C#
// Subscribe to Tapdaq events
private void OnEnable () {
	TDCallbacks.AdClosed += OnAdClosed;
}

// Unsubscribe from Tapdaq events
private void OnDisable () {
	TDCallbacks.AdClosed -= OnAdClosed;
}

private void OnAdClosed(TDAdEvent e) {
	if (e.IsInterstitialEvent ()) {
		AdManager.LoadInterstitialWithTag (e.tag);
	}
}
```
## Need help?

If you are having any problems integrating, feel free to contact us on [support@tapdaq.com](mailto:support@tapdaq.com) and we will be more than happy to help.

## What's next?

Now that you have successfully integrated an interstitial into your app, what would you like to do next?

- [[Integrate a banner ad|Banner]]
- [[Integrate a video ad|Video]]
- [[Integrate a rewarded video ad|Rewarded Video]]
- [[Integrate a native ad|Native Ads]]
- [[View the full list of callbacks|Advanced#callbacks]]
- [[Test your setup in the mediation debugger|Mediation Debugger]]
