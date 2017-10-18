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

To load an interstitial, go back to where you initialised the Tapdaq SDK, then add the following code into your application:

```javascript
Tapdaq.init(options).then(function() {
    Tapdaq
        .createAd(Ad.AdTypes.INTERSTITIAL)
        .forTag("main_menu")
        .then(function(interstitialAd) {
            interstitialAd.load();
        });
});
```

## 3. Display the interstitial

To display the interstitial we recommend using the **didLoad()** listener. To do this, create a callback method and subscribe it to the **didLoad()** listener before loading the ad.

```javascript
var interstitialLoaded = function(event) {
    if (event.target.getType() === Ad.AdTypes.INTERSTITIAL &&
            event.target.getTag() === "main_menu") {
        Tapdaq.showAd(Ad.AdTypes.INTERSTITIAL, "main_menu");
    }
};

Tapdaq.init(options).then(function() {
    Tapdaq
        .createAd(Ad.AdTypes.INTERSTITIAL)
        .forTag("main_menu")
        .then(function(interstitialAd) {
            interstitialAd.on(Ad.events.didLoad, interstitialLoaded);
	    interstitialAd.load();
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

To auto reload all ads using the same placement tag, go back to where you initialised the Tapdaq SDK, and add the following property, like so:

```javascript
var options = {
    ios: {
        appId: "YOUR_IOS_APP_ID",
        clientKey: "YOUR_IOS_CLIENT_KEY"
    },
    ...
    autoReload: true
};
```

### B. Implement Listener
Add a listener for **didClose()**, then call load within the callback method like so:

```javascript
var interstitialClosed = function(event) {
    if (event.target.getType() === Ad.AdTypes.INTERSTITIAL) {
        Tapdaq.load(Ad.AdTypes.INTERSTITIAL, event.target.getTag());
    }
};

Tapdaq.init(options).then(function() {
    Tapdaq
        .createAd(Ad.AdTypes.INTERSTITIAL)
        .forTag("main_menu")
        .then(function(interstitialAd) {
		interstitialAd.on(Ad.events.didClose, interstitialClosed);
		...
        });
});
```

## Need help?

If you are having any problems integrating, feel free to contact us on [support@tapdaq.com](mailto:support@tapdaq.com) and we will be more than happy to help.

## What's next?

Now that you have successfully integrated an interstitial into your app, what would you like to do next?
 
- [[Integrate a banner ad|Banner]]
- [[Integrate a video ad|Video]]
- [[Integrate a rewarded video ad|Rewarded Video]]
- [[Integrate a native ad|Native Ads]]
- [[View the full list of callbacks|Advanced#advert-callbacks]]
- [[Test your setup in the debugger|Debugger]]
