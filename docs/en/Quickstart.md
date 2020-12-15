# Installation of the Cordova SDK

<!-- <skip> -->
#### Contents

- [1. Installation](#1-installation)
- [2. Initialise Tapdaq](#2-initialise-tapdaq)
- [3. Update GDPR consent](#3-update-gdpr-consent)
- [4. Display an advert](#4-display-an-advert)
- [5. iOS specific steps](#5-ios-specific-steps)
- [6. Android specific steps](#6-android-specific-steps)
<!-- </skip> -->

We recommend the latest Cordova, this plugin supports **9.0.0** and above.
- Cordova CLI: **10.0.0**
- Cordova iOS: **6.0.0**
- Cordova Android: **9.0.0**

For iOS to integrate the latest Tapdaq SDK please make sure Deployment Target is **8.0** and **Xcode 11.0 or above** is used. In order to build an app using older Xcode versions bitcode must be disabled.

For Android the minimum version support is **API level 14**.

The following networks have higher minimum requirements:

|**Network**|**Android API Level**|**Xcode** |**iOS Deployment Target**|
|-----------|---------------------|----------|-------------------------|
|AdColony   |14                   |Xcode 11.0|Deployment Target: 8.0   |
|AdMob      |16                   |Xcode 10.0|Deployment Target: 8.0   |
|AppLovin   |16                   |Xcode 8.0 |Deployment Target: 9.0   |
|Chartboost |21                   |Xcode 8.0 |Deployment Target: 8.0   |
|Facebook AN|14                   |Xcode 8.0 |Deployment Target: 9.0   |
|InMobi     |15                   |Xcode 11.0|Deployment Target: 9.0   |
|Maio       |16                   |Xcode 8.0 |Deployment Target: 8.0   |
|Pangle     |N/A                  |Xcode 10.0|Deployment Target: 8.0   |
|Tapjoy     |14                   |Xcode 9.3 |Deployment Target: 8.0   |
|UnityAds   |14                   |Xcode 8.0 |Deployment Target: 9.0   |
|Vungle     |14                   |Xcode 12.0|Deployment Target: 8.0   |
|YouAppi    |16                   |Xcode 10.2|Deployment Target: 9.0   |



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

<cordova-adapter-box>
    <manual>
        false
    </manual>
    <adapters-title>
        Select Adapters
    </adapters-title>
    <integrate-title>
        To integrate an ad network adapter into your project, use the following commands
    </integrate-title>
    <code language="console">
cordova plugin add @tapdaq/cordova-sdk

<show-if condition="adcolony">
cordova plugin add @tapdaq/cordova-adcolony-adapter
</show-if>
<show-if condition="admob">
cordova plugin add @tapdaq/cordova-admob-adapter
</show-if>
<show-if  condition="applovin">
cordova plugin add @tapdaq/cordova-applovin-adapter
</show-if>
<show-if  condition="chartboost">
cordova plugin add @tapdaq/cordova-chartboost-adapter
</show-if>
<show-if  condition="facebook">
cordova plugin add @tapdaq/cordova-fan-adapter
</show-if>
<show-if  condition="inmobi">
cordova plugin add @tapdaq/cordova-inmobi-adapter
</show-if>
<show-if  condition="ironsource">
cordova plugin add @tapdaq/cordova-ironsource-adapter
</show-if>
<show-if  condition="maio">
cordova plugin add @tapdaq/cordova-maio-adapter
</show-if>
<show-if  condition="tiktok">
cordova plugin add @tapdaq/cordova-pangle-adapter
</show-if>
<show-if  condition="tapjoy">
cordova plugin add @tapdaq/cordova-tapjoy-adapter
</show-if>
<show-if  condition="unityads">
cordova plugin add @tapdaq/cordova-unityads-adapter
</show-if>
<show-if  condition="vungle">
cordova plugin add @tapdaq/cordova-vungle-adapter
</show-if>
<show-if  condition="youappi">
cordova plugin add @tapdaq/cordova-youappi-adapter
</show-if>

</code>
</cordova-adapter-box>
> The **cordova build** command may need to be run after adding plugins

### C. Enable AndroidX
Tapdaq Android requires AndroidX, enable it in one of the following ways:
#### Cordova-Android 9.0.0 and above
In the config.xml add the following preference:
```xml
<widget>
    <preference name="AndroidXEnabled" value="true" />
</widget>
```
#### Cordova-Android pre 9.0.0
Add this plugin (or alternative) to enable AndroidX 
```
cordova plugin add cordova-plugin-androidx
```

### D. Enable Multidex
For large Android projects which include over 65k references, [multidex](https://developer.android.com/studio/build/multidex) may be necessary. To enable it, simply add this plugin (or alternative). 

_Note: This is not necessary for iOS only projects_
```
cordova plugin add cordova-plugin-enable-multidex
```

### E. Add SKAdNetworkIds 
iOS 14 [Apple documentation](https://developer.apple.com/documentation/storekit/skadnetwork/configuring_the_participating_apps) recommends adding SKAdNetworkIds for each network which has been integrated, these ID's may change so please check the documentation for the latest ID's.

`SKAdNetworkItems` key should be added to the app's **Info.plist** with type *array*. For each network ID a *dictionary* item should be added. Each dictionary should containt a single key-value pair with the key `SKAdNetworkIdentifier` and value being the ID string.
This can be done via the **Config.xml** like so:

```xml
<widget>
    <platform name="ios">
        <config-file target="*-Info.plist" parent="SKAdNetworkItems">
            <array>
                <dict>
                    <key>SKAdNetworkIdentifier</key>
                    <string>zzzzz.skadnetwork</string>
                </dict>
                <dict>
                    <key>SKAdNetworkIdentifier</key>
                    <string>xxxxx.skadnetwork</string>
                </dict>
            </array>
        </config-file>
    </platform>
</widget>
```

All of the ID's are maintained in this [document](https://docs.google.com/spreadsheets/d/1TEFeARVRN4KFwigfX3QPveED94RJnXDY3psB1QMqRs4/edit?usp=sharing) and can also be found on each networks documentation

| Network     | ID                     | Link           |
|:-----------:|:----------------------:|:--------------:|
| AdColony    | Multiple               | [Docs](https://github.com/AdColony/AdColony-iOS-SDK/wiki/Project-Setup#step-4-configuring-ad-networks) |
| AdMob       | cstr6suwn9.skadnetwork | [Docs](https://developers.google.com/admob/ios/ios14) |
| AppLovin    | N/A                    | [Docs](https://dash.applovin.com/docs/integration#iosIntegration) |
| Chartboost  | Multiple               | [Docs](http://answers.chartboost.com/en-us/child_article/ios-14#skadid) |
| Facebook AN | Multiple               | [Docs](https://developers.facebook.com/docs/audience-network/guides/SKAdNetwork) |
| InMobi      | Multiple               | [Docs](https://support.inmobi.com/monetize/ios-guidelines/preparing-for-ios-14) |
| IronSource  | SU67R6K2V3.skadnetwork | [Docs](https://developers.ironsrc.com/ironsource-mobile/ios/ironsource-sdk7-update-guide/#step-1)|
| Maio        | v4nxqhlyqp.skadnetwork | [Docs](https://github.com/imobile-maio/maio-iOS-SDK) |
| Pangle      | Multiple               | [Docs](https://www.pangle.cn/union/media/union/download/detail?id=23&osType=ios) |
| Tapjoy      | Multiple               | [Docs](https://dev.tapjoy.com/sdk-integration/ios/getting-started-guide-publishers-ios/#update_your_infoplist_with_tapjoys_skadnetwork_keys) |
| UnityAds    | Multiple               | [Docs](https://unityads.unity3d.com/help/ios/skadnetwork-ids) |
| Vungle      | Multiple               | [Docs](https://support.vungle.com/hc/en-us/articles/360047716972#skadnetwork-ids-0-1) |
| YouAppi     | N/A                    | [Docs](http://support.youappi.com/knowledgebase/ios-sdk/) |

## 2. Initialise Tapdaq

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

## 3. Update GDPR consent
Consent can be updated mid session as well as at initialisation, it can be set and unset.

```javascript
Tapdaq.setUserSubjectToGDPR(Tapdaq.Status.TRUE);
Tapdaq.setConsent(Tapdaq.Status.TRUE);
Tapdaq.setAgeRestrictedUser(Tapdaq.Status.FALSE);
```

> For Mintegral: for users outside the EU *UserSubjectToGDPR* must be set to FALSE to receive ads. For users inside the EU *UserSubjectToGDPR* must be TRUE with *ConsentGiven* also TRUE to receive ads.

## 4. Display an advert

To display an advert, please click on one of the following guides.

- [[Static Interstitial]]
- [[Video Interstitial]]
- [[Rewarded Video]]
- [[Banner]]

You can test that each ad network has been integrated correctly by visiting the [[Debugging]] page.

## 5. iOS specific steps

Please add the following entries in **Target** -> **Info** -> **Custom iOS Target Properties**. These steps are required when submitting your app to the App Store.

#### A. App Transport Security

App Transport Security (ATS), introduced in iOS 9, improves user security and privacy by requiring apps to use secure network connections over HTTPS. However, some ad network adapters still use insecure network connections in their ad serving. As such, please follow the steps below to ensure your app passes Apple’s review process:

**App Transport Security Settings**: Set the type to **Dictionary** and add the "Allow Arbitrary Loads" key as a 'Boolean' type and set the value to 'YES'

#### B. AdMob specific steps

You must also include you **AdMob app ID** in the app **config.xml**. This will then be automatically added to your info.plist when you build.

```xml
<widget>
    <platform name="ios">
        <config-file target="*-Info.plist" parent="GADApplicationIdentifier">
            <string>ca-app-pub-0000000000000000~0000000000</string>
        </config-file>
    </platform>
</widget>
```

#### C. AdColony specific steps

When including AdColony to your project, you must set the following three entries in order to submit your app to Apple:

**NSCalendarsUsageDescription**: Set the type to **String** and set the value to the following **Some ad content may create a calendar event.**

**NSPhotoLibraryUsageDescription**: Set the type to **String** and set the value to the following **Some ad content may require access to the photo library.**

**NSCameraUsageDescription**: Set the type to **String** and set the value to the following **Some ad content may access camera to take picture.**

**NSMotionUsageDescription**: Set the type to **String** and set the value to the following **Some ad content may require access to accelerometer for interactive ad experience.**

## 6. Android Specific Steps

#### A. AdMob Specific steps

You must also include you **AdMob app ID** in the app **config.xml**. This will then be automatically added to your AndroidManifest.xml when you build.

```xml
<widget>
<platform name="android">
    <config-file target="AndroidManifest.xml" parent="/manifest/application">
        <meta-data android:name="com.google.android.gms.ads.APPLICATION_ID" android:value="ca-app-pub-0000000000000000~0000000000"/>
    </config-file>
</platform>
</widget>
```

#### B. Facebook Audience Network
Videos ads on Facebook Audience Network require *hardware acceleration* to be enabled either on the application or activity level. See full details on the Facebook [website](https://developers.facebook.com/docs/audience-network/android/rewarded-video#application-level)

For Android P (9.0) devices, in order to load ads a config must be added to the **AndroidManifest.xml**, see full details on the Facebook [website](https://developers.facebook.com/docs/audience-network/android-network-security-config)


## Need help?

If you are having any problems integrating, feel free to contact us on [support@tapdaq.com](mailto:support@tapdaq.com) and we will be more than happy to help.
