# Installation of the Cordova SDK

#### Contents

- [1. Installation](#1-installation)
- [2. Authenticate with Tapdaq](#2-authenticate-with-tapdaq)
- [3. Display an advert](#3-display-an-advert)
- [4. iOS specific steps](#4-ios-specific-steps)
- [5. Android specific steps](#5-android-specific-steps)

This SDK supports Apache Cordova versions no older than **7.0**. iOS minimum version support is **8.0** and Android minimum version support is **API level 11**.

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
        
        var Tapdaq = cordova.require("cordova-plugin-tapdaq.Tapdaq");

        var options = {
            ios: {
                appId: "YOUR_IOS_APP_ID",
                clientKey: "YOUR_IOS_CLIENT_KEY"
            },
            android: {
                appId: "YOUR_ANDROID_APP_ID",
                clientKey: "YOUR_ANDROID_CLIENT_KEY"
            }
        };
        
        Tapdaq.init(options).then(function() {
            // Tapdaq SDK has initialised
        });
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

- [[Interstitial]]
- [[Banner]]
- [[Video]]
- [[Rewarded Video]]
- [[Native Ads]]
- [[Offerwall]]

You can test that each ad network has been integrated correctly by visiting the [[Mediation Debugger]] page.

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

## 6. Android Specific Steps

### A. Android Manifest

If you have any merge issues with your AndroidManifest.xml file, these are the items that Tapdaq requires.

```groovy
<manifest>
  ...
    <application>
    ...
      <!-- Debug Views -->
      <activity android:name="com.tapdaq.sdk.TMTestActivity" />
      <activity android:name="com.tapdaq.sdk.TMTestNativeActivity" />

      <!-- Cross Promotion -->
      <activity android:name="com.tapdaq.sdk.TMInterstitialActivity" />
      <activity android:name="com.tapdaq.sdk.TMInterstitialVideoActivity" />

      <!-- More Apps -->
      <activity android:name="com.tapdaq.sdk.TMMoreAppsActivity"/>

      <!-- AdColony -->
      <activity android:name="com.adcolony.sdk.AdColonyInterstitialActivity"
        android:configChanges="keyboardHidden|orientation|screenSize"
        android:hardwareAccelerated="true"/>

      <activity android:name="com.adcolony.sdk.AdColonyAdViewActivity"
        android:configChanges="keyboardHidden|orientation|screenSize"
        android:hardwareAccelerated="true"/>

      <!-- Applovin Adapter -->
      <activity android:name="com.applovin.adview.AppLovinInterstitialActivity" />
      <activity android:name="com.applovin.adview.AppLovinConfirmationActivity" />

      <!-- Chartboost Adapter -->
      <activity
          android:name="com.chartboost.sdk.CBImpressionActivity"
          android:configChanges="keyboardHidden|orientation|screenSize"
          android:excludeFromRecents="true"
          android:hardwareAccelerated="true"
          android:theme="@android:style/Theme.Translucent.NoTitleBar.Fullscreen" />

      <!-- Facebook -->
      <activity android:name="com.facebook.ads.InterstitialAdActivity" android:configChanges="keyboardHidden|orientation|screenSize" />

      <!-- IronSource -->
      <activity
          android:name="com.ironsource.sdk.controller.ControllerActivity"
          android:configChanges="orientation|screenSize"
          android:hardwareAccelerated="true" />
      <activity
          android:name="com.ironsource.sdk.controller.InterstitialActivity"
          android:configChanges="orientation|screenSize"
          android:hardwareAccelerated="true"
          android:theme="@android:style/Theme.Translucent" />
      <activity
          android:name="com.ironsource.sdk.controller.OpenUrlActivity"
          android:configChanges="orientation|screenSize"
          android:hardwareAccelerated="true"
          android:theme="@android:style/Theme.Translucent" />

      <!-- InMobi -->
      <activity
          android:name="com.inmobi.rendering.InMobiAdActivity"
          android:configChanges="keyboardHidden|orientation|keyboard|smallestScreenSize|screenSize|screenLayout"
          android:hardwareAccelerated="true"
          android:resizeableActivity="false"
          android:theme="@android:style/Theme.NoTitleBar"
          tools:ignore="UnusedAttribute" />

      <receiver
          android:name="com.inmobi.commons.core.utilities.uid.ImIdShareBroadCastReceiver"
          android:enabled="true"
          android:exported="true"
          tools:ignore="ExportedReceiver">
          <intent-filter>
              <action android:name="com.inmobi.share.id"/>
          </intent-filter>
      </receiver>

      <!-- Tapjoy Adapter -->
      <activity
          android:name="com.tapjoy.TJAdUnitActivity"
          android:configChanges="orientation|keyboardHidden|screenSize"
          android:theme="@android:style/Theme.Translucent.NoTitleBar.Fullscreen"
          android:hardwareAccelerated="true" />
      <activity
          android:name="com.tapjoy.mraid.view.ActionHandler"
          android:configChanges="orientation|keyboardHidden|screenSize" />
      <activity
          android:name="com.tapjoy.mraid.view.Browser"
          android:configChanges="orientation|keyboardHidden|screenSize" />

      <activity
          android:name="com.tapjoy.TJContentActivity"
          android:configChanges="orientation|keyboardHidden|screenSize"
          android:theme="@android:style/Theme.Translucent.NoTitleBar" />

      <!-- Unity Ads -->
      <activity android:name="com.unity3d.ads.adunit.AdUnitActivity"/>
      <activity android:name="com.unity3d.ads.adunit.AdUnitSoftwareActivity"/>

      <activity android:name="com.vungle.publisher.VideoFullScreenAdActivity"
        android:configChanges="keyboardHidden|orientation|screenSize|screenLayout|smallestScreenSize"
        android:theme="@android:style/Theme.NoTitleBar.Fullscreen"/>

      <activity android:name="com.vungle.publisher.MraidFullScreenAdActivity"
        android:configChanges="keyboardHidden|orientation|screenSize|screenLayout|smallestScreenSize"
        android:theme="@android:style/Theme.Translucent.NoTitleBar.Fullscreen"/>

      <activity android:name="com.vungle.publisher.FlexViewAdActivity"
        android:configChanges="keyboardHidden|orientation|screenSize|screenLayout|smallestScreenSize"
        android:theme="@android:style/Theme.Translucent.NoTitleBar.Fullscreen"/>
    </application>

    <!-- Tapdaq Required -->
    <uses-permission android:name="android.permission.INTERNET" />

    <!-- Tapdaq Optional -->
    <uses-permission android:name="android.permission.ACCESS_NETWORK_STATE" />
    <uses-permission android:name="android.permission.ACCESS_WIFI_STATE" />
    <uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE" />
    <uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE" />

    <!-- Chartboost -->
    <uses-permission android:name="android.permission.ACCESS_WIFI_STATE" />
    <uses-permission android:name="android.permission.WAKE_LOCK" />
    <uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE" />
    <uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE" />

    <!-- Tapjoy -->
    <uses-permission android:name="android.permission.READ_PHONE_STATE"/>

    <!-- IronSource -->
    <uses-permission android:name="android.permission.INTERNET" />
    <uses-permission android:name="android.permission.ACCESS_NETWORK_STATE" />
</manifest>
```

## Need help?

If you are having any problems integrating, feel free to contact us on [support@tapdaq.com](mailto:support@tapdaq.com) and we will be more than happy to help.
