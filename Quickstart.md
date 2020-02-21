# Installation of the Cordova SDK

<!-- <skip> -->
#### Contents

- [1. Installation](#1-installation)
- [2. App Settings](#2-app-settings)
- [3. Initialise Tapdaq](#3-initialise-tapdaq)
- [4. Update GDPR consent](#4-update-gdpr-consent)
- [5. Display an advert](#6-display-an-advert)
- [6. iOS specific steps](#7-ios-specific-steps)
- [7. Android specific steps](#8-android-specific-steps)
<!-- </skip> -->

We recommend the latest Cordova, this plugin supports **9.0.0** and above.
- Cordova CLI: **9.0.0**
- Cordova iOS: **5.1.1**
- Cordova Android: **8.0.0**

For iOS to integrate the latest Tapdaq SDK please make sure Deployment Target is **8.0** and **Xcode 11.0 or above** is used. In order to build an app using older Xcode versions bitcode must be disabled.

For Android the minimum version support is **API level 14**.

The following networks have higher minimum requirements:

|**Network**|**Android API Level**|**Xcode** |**iOS Deployment Target**|
|-----------|---------------------|----------|-------------------------|
|AdColony   |14                   |Xcode 11.0|Deployment Target: 8.0   |
|AdMob      |14                   |Xcode 10.0|Deployment Target: 8.0   |
|AppLovin   |16                   |Xcode 8.0 |Deployment Target: 9.0   |
|Chartboost |15                   |Xcode 8.0 |Deployment Target: 8.0   |
|Facebook AN|14                   |Xcode 8.0 |Deployment Target: 9.0   |
|InMobi     |15                   |Xcode 11.0|Deployment Target: 9.0   |
|Maio       |16                   |Xcode 8.0 |Deployment Target: 8.0   |
|Tapjoy     |14                   |Xcode 9.3 |Deployment Target: 8.0   |
|TikTok     |N/A                  |Xcode 10.0|Deployment Target: 8.0   |
|UnityAds   |14                   |Xcode 8.0 |Deployment Target: 9.0   |
|Vungle     |14                   |Xcode 11.0|Deployment Target: 8.0   |
|YouAppi    |16                   |Xcode 10.2|Deployment Target: 9.0   |
|ZPlay      |16                   |Xcode 8.0 |Deployment Target: 8.0   |

<!--- {template:cordova-download} -->

## 1. Installation

#### A. Pre-requisites

Install or update Apache Cordova via [npm](https://www.npmjs.com/):

```bash
npm install -g cordova
```

Add the platforms you wish to support:

```bash
cordova platform add android
cordova platform add ios
```

You will also need to install [cocoapods](https://cocoapods.org/) for iOS, like so:

```bash
sudo gem install cocoapods
```

#### B. Add Tapdaq SDK

Navigate to your project, then add the Tapdaq Cordova plugin:

```bash
cordova plugin add cordova-plugin-tapdaq
```

#### C. Add ad network adapters

To integrate an ad network adapter into your project, add any of the plugins below to your project:

```bash
cordova plugin add cordova-plugin-tapdaq-adcolony
cordova plugin add cordova-plugin-tapdaq-admob
cordova plugin add cordova-plugin-tapdaq-chartboost
cordova plugin add cordova-plugin-tapdaq-fan
cordova plugin add cordova-plugin-tapdaq-hyprmx
cordova plugin add cordova-plugin-tapdaq-inmobi
cordova plugin add cordova-plugin-tapdaq-ironsource
cordova plugin add cordova-plugin-tapdaq-tapjoy
cordova plugin add cordova-plugin-tapdaq-unityads
cordova plugin add cordova-plugin-tapdaq-vungle
```

## 2. Authenticate with Tapdaq

To add in your iOS and Android App ID and Client Key, simply add the following inside your **onDeviceReady()** method.

```javascript
var app: {
    ...
    onDeviceReady: function() {
        this.receivedEvent('deviceready');
        
        const Tapdaq = cordova.require("cordova-plugin-tapdaq.Tapdaq");

        const config = {
            ios: {
                appId: "YOUR_IOS_APP_ID",
                clientKey: "YOUR_IOS_CLIENT_KEY"
            },
            android: {
                appId: "YOUR_ANDROID_APP_ID",
                clientKey: "YOUR_ANDROID_CLIENT_KEY"
            }
        };
        
        const opts = {
            didInitialise: function() {
                // Tapdaq has initialised
            },
            didFailToInitialise: function(error) {
                // Tapdaq failed to initialised
            }
        };

        Tapdaq.init(config, opts);
    }
};
```

You can find your App ID and Client Key by logging into the Tapdaq Dashboard, and then visiting **Settings** > **General** tab.

*Note: If your app supports iOS and Android, you will need to create two separate apps on the Tapdaq dashboard.*

Build and run your app to check the integration was successful.

```javascript
cordova build ios 
cordova run ios

cordova build android
cordova run android
```

## 3. Display an advert

To display an advert, please click on one of the following guides.

- [[Static Interstitial]]
- [[Video Interstitial]]
- [[Rewarded Video]]
- [[Banner]]

You can test that each ad network has been integrated correctly by visiting the [[Debugger]] page.

## 5. iOS specific steps

Please add the following entries in **Target** -> **Info** -> **Custom iOS Target Properties**. These steps are required when submitting your app to the App Store.

#### A. App Transport Security

App Transport Security (ATS), introduced in iOS 9, improves user security and privacy by requiring apps to use secure network connections over HTTPS. However, some ad network adapters still use insecure network connections in their ad serving. As such, please follow the steps below to ensure your app passes Apple’s review process:

**App Transport Security Settings**: Set the type to **Dictionary** and add the "Allow Arbitrary Loads" key as a 'Boolean' type and set the value to 'YES'

#### B. AdMob specific steps

When including AdMob to your project, you must set the following additional App Transport Security settings:

**NSAllowsArbitraryLoadsForMedia**: Set the type to **Boolean** and set the value to **YES**

**NSAllowsArbitraryLoadsInWebContent**: Set the type to **Boolean** and set the value to **YES**

#### C. AdColony specific steps

When including AdColony to your project, you must set the following three entries in order to submit your app to Apple:

**NSCalendarsUsageDescription**: Set the type to **String** and set the value to the following **Adding events**.

**NSPhotoLibraryUsageDescription**: Set the type to **String** and set the value to the following **Taking selfies**.

**NSMotionUsageDescription**: Set the type to **String** and set the value to the following **Interactive ad controls**.

## Need help?

If you are having any problems integrating, feel free to contact us on [support@tapdaq.com](mailto:support@tapdaq.com) and we will be more than happy to help.
