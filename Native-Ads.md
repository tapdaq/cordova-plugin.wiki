# Native Ads

#### Contents

- [1. Register a placement tag](#1-register-a-placement-tag)
- [2. Setup the native ad container](#2-setup-the-native-ad-container)
- [3. Load the native ad](#3-load-the-native-ad)
- [4. Fetch the native ad](#4-fetch-the-native-ad)
- [5. Display the native ad](#5-display-the-native-ad)
- [6. Sending the impression and click](#6-sending-the-impression-and-click)

Native ads are flexible ad units which come in a variety of dimensions.

## 1. Register a placement tag

To begin preparations for displaying a native ad, go back to your **onDeviceReady()** method where you had setup the Tapdaq SDK, and add modify it to look like this:

```javascript
var NativeAd = cordova.require("cordova-plugin-tapdaq.ads.NativeAd");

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
            adType: NativeAd.AdTypes.AdType2x1Medium,
            tags: ["ingame"]
        }
    ]
};
```
        
*Note: Here we use the example of a "ingame" placement tag, but you can use any custom string e.g. "my_custom_tag". You can also add multiple placement tags by adding them to the tags array e.g. ["ingame", "my_custom_tag"].*

Here are a list of all the possible [NativeAd.AdTypes](#native-ad-sizes).

## 2. Setup the native ad container

First of all create HTML container on your page like so:

```html
<div class="native-ad-container">
    <img class="tapdaq-ad-icon" src="" />            
    <div>                                
        <img class="tapdaq-ad-image" src="" />
        <div>                                        
            <h4 class="tapdaq-ad-app-name"></h4>
            <p class="tapdaq-ad-description"></p>
            <a href="#" class="click-btn">Download</a>
        </div>                
    </div>
</div>
```

The CSS classes prepended with **tapdaq-** are important, they are used to load the native ad into the container. For a complete list of the native ad properties and CSS class names, [click here](#native-ad-css-classes). 

## 2. Load the native ad

To load a native ad, go back to where you initialised the Tapdaq SDK, then add the following code into your application:

```javascript
Tapdaq.init(options).then(function() {
    Tapdaq
        .createNativeAd(NativeAd.AdTypes.AdType2x1Medium)
        .forTag("ingame")
        .then(function(interstitialAd) {
            interstitialAd.load();
        });
});
```

## 3. Fetch the native ad

After the native ad has been loaded, you need to create a NativeAd object which will later be used to send impressions, clicks, and display the native ad.

```C#
private TDNativeAd myNativeAd;

private void OnEnable() {
	TDCallbacks.AdAvailable += OnAdAvailable;
}

private void OnDisable() {
	TDCallbacks.AdAvailable -= OnAdAvailable;
}

private void OnAdAvailable(TDAdEvent e) {
	if (e.adType == "NATIVE_AD" && e.tag == "ingame") {
		myNativeAd = AdManager.GetNativeAd(TDNativeAdType.TDNativeAdType2x1Medium, "ingame");
	}
}
```

## 4. Display the native ad

Create a method that takes a TDNativeAd, TDNativeAdType, and Image as parameters, and then pass this Method as a delegate to the LoadTexture method on a Native Ad object, as seen below.

```C#
private void DisplayNativeAd(TDNativeAd myNativeAd, Image image, TDNativeAdType nativeAdType) {
	var texture = myNativeAd.texture;
	if (texture == null) {
		Debug.LogError ("Texture not loaded");
		return;
	}

	var sprite = Sprite.Create (texture, new Rect (0, 0, texture.width, texture.height), Vector2.one * 0.5f);
	if (sprite != null) {
		image.rectTransform.sizeDelta = nativeAdType.ToVector2 ();
		image.sprite = sprite;
		image.gameObject.SetActive (true);
	}
}

public void ShowNativeAd() {
	myNativeAd.LoadTexture((TDNativeAd obj) => {
		DisplayNativeAd(obj, imageGameObject, TDNativeAdType.TDNativeAdType2x1Medium);
	});
}
```

## 5. Sending the impression and click

The benefit of using native adverts is you have full control over the UI, but you must explicitly tell Tapdaq when an impression and click occurs.

*If these methods below are not implemented, you will not see impressions and clicks in your app's performance page.*

### Impression

An impression should be registered each time the advert is presented to the user.

To trigger an impression, use the following:

```C#
AdManager.SendNativeImpression(nativeAd);
```

### Click

A click will not only just register, but also direct the user to where the user should go after clicking the advert, this can be to the App Store, a deeplink, or a custom URL.

To trigger a click, use the following:

```C#
AdManager.SendNativeClick(nativeAd);
```

Export your application to iOS and Android, then run your application to test the ad displays correctly.

## Native ad sizes

| NativeAd.AdTypes | Width | Height |
| -----------------|:-----:|:------:|
| AdType1x1Large   | 750   | 750    |
| AdType1x1Medium  | 375   | 375    |
| AdType1x1Small   | 150   | 150    |
| AdType1x2Large   | 900   | 1800   |
| AdType1x2Medium  | 450   | 900    |
| AdType1x2Small   | 180   | 360    |
| AdType2x1Large   | 1800  | 900    |
| AdType2x1Medium  | 900   | 450    |
| AdType2x1Small   | 360   | 180    |
| AdType2x3Large   | 960   | 1440   |
| AdType2x3Medium  | 480   | 720    |
| AdType2x3Small   | 192   | 288    |
| AdType3x2Large   | 1440  | 960    |
| AdType3x2Medium  | 720   | 480    |
| AdType3x2Small   | 288   | 192    |
| AdType1x5Large   | 360   | 1800   |
| AdType1x5Medium  | 180   | 900    |
| AdType1x5Small   | 72    | 360    |
| AdType5x1Large   | 1800  | 360    |
| AdType5x1Medium  | 900   | 180    |
| AdType5x1Small   | 360   | 72     |

## Native ad CSS classes

```javascript
var classNames = {
    appName:       "tapdaq-ad-app-name",
    ageRating:     "tapdaq-ad-age-rating",
    appSize:       "tapdaq-ad-app-size",
    appVersion:    "tapdaq-ad-app-version",
    averageReview: "tapdaq-ad-average-review",
    category:      "tapdaq-ad-category",
    currency:      "tapdaq-ad-currency",
    description:   "tapdaq-ad-description",
    developerName: "tapdaq-ad-developer-name",
    price:         "tapdaq-ad-price",
    title:         "tapdaq-ad-title",
    totalReviews:  "tapdaq-ad-total-reviews",
    iconUrl:       "tapdaq-ad-icon",
    imageUrl:      "tapdaq-ad-image"
};
```

## Need help?

If you are having any problems integrating, feel free to contact us on [support@tapdaq.com](mailto:support@tapdaq.com) and we will be more than happy to help.

## What's next?

Now that you have successfully integrated a native ad into your app, what would you like to do next?

- [[Integrate an interstitial ad|Interstitial]]
- [[Integrate an banner ad|Banner]]
- [[Integrate a video ad|Video]]
- [[Integrate a rewarded video ad|Rewarded Video]]
- [[View the full list of callbacks|Advanced#callbacks]]
- [[Test your setup in the mediation debugger|Mediation Debugger]]
