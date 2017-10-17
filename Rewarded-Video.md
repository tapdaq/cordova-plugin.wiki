# Rewarded Video

#### Contents

- [1. Register a placement tag](#1-register-a-placement-tag)
- [2. Load the rewarded video](#2-load-the-rewarded-video)
- [3. Display the rewarded video](#3-display-the-rewarded-video)
- [4. Reward the user](#4-reward-the-user)
- [5. Load another rewarded video on close](#5-load-another-rewarded-video-on-close)

Rewarded video ads are full-screen videos that appear inside your application.

## 1. Register a placement tag

To begin preparations for displaying a rewarded video, go back to your **onDeviceReady()** method where you had setup the Tapdaq SDK, and add modify it to look like this:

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
            adType: Ad.AdTypes.REWARDED_VIDEO,
            tags: ["game_over"]
        }
    ]
};
```
        
*Note: Here we use the example of a "game_over" placement tag, but you can use any custom string e.g. "my_custom_tag". You can also add multiple placement tags by adding them to the tags array e.g. ["game_over", "my_custom_tag"].*

## 2. Load the rewarded video

To load a rewarded video, go back to where you initialised the Tapdaq SDK, then add the following code into your application:

```javascript
Tapdaq.init(options).then(function() {
    Tapdaq
        .createAd(Ad.AdTypes.REWARDED_VIDEO)
        .forTag("game_over")
        .then(function(rewardedAd) {
            rewardedAd.load();
        });
});
```

## 3. Display the rewarded video

Next, you need to display the rewarded ad to the user when they tap a button. Let's say you linked a **tappedReward()** method to a button.

```javascript
var tappedReward = function(event) {
    if (Tapdaq.isReady(Ad.AdTypes.REWARDED_VIDEO, "game_over")) {
        Tapdaq.showAd(Ad.AdTypes.REWARDED_VIDEO, "game_over");
    }
};
```

This code checks to ensure there is a rewarded video ready to display before displaying it.

If you want to check a rewarded video is loaded before displaying the button a user would tap to see the reward, implement the following:

```javascript
var rewardedLoaded = function(event) {
    if (event.target.getType() === Ad.AdTypes.REWARDED_VIDEO &&
            event.target.getTag() === "game_over") {
        // Add code here to display or enable your Rewarded Video button.
    }
};

Tapdaq.init(options).then(function() {
    Tapdaq
        .createAd(Ad.AdTypes.REWARDED_VIDEO)
        .forTag("game_over")
        .then(function(rewardedAd) {
            rewardedAd.on(Ad.events.didLoad, rewardedLoaded);
            rewardedAd.load();
        });
});
```

This ensures that the button is only displayed after a rewarded video has been successfully loaded and is ready to play. For a full list of rewarded video delegate methods we support, see our [[Advanced|Advanced#advert-callbacks]] page.

*Note: We strongly advise against trying to show a rewarded video ad on application launch.**

## 4. Reward the user

Once the user has watched a video, the player should be rewarded. Use the **didVerify()** event to obtain the reward.

```javascript
var rewardUser = function(event) {
    console.log("I got " + videoReward.RewardAmount + " of " + videoReward.RewardName + "   tag=" + videoReward.Tag + " IsRewardValid " + videoReward.RewardValid + " CustomJson: " + videoReward.RewardJson);
};

Tapdaq.init(options).then(function() {
    Tapdaq
        .createAd(Ad.AdTypes.REWARDED_VIDEO)
        .forTag("game_over")
        .then(function(rewardedAd) {
            rewardedAd.on(Ad.events.didVerify, rewardUser);
            ...
        });
});
```

Export your application to iOS and Android, then run your application to test the ad displays correctly.

## 5. Load another rewarded video on close

If you wish to load another rewarded video after you have shown one, implement *one* of the following options:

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
var rewardedVideoClosed = function(event) {
    if (event.target.getType() === Ad.AdTypes.REWARDED_VIDEO) {
        Tapdaq.load(Ad.AdTypes.REWARDED_VIDEO, event.target.getTag());
    }
};

Tapdaq.init(options).then(function() {
    Tapdaq
        .createAd(Ad.AdTypes.REWARDED_VIDEO)
        .forTag("pause")
        .then(function(rewardedVideoAd) {
            rewardedVideoAd.on(Ad.events.didClose, rewardedVideoClosed);
            ...
        });
});
```

## Need help?

If you are having any problems integrating, feel free to contact us on [support@tapdaq.com](mailto:support@tapdaq.com) and we will be more than happy to help.

## What's next?

Now that you have successfully integrated a rewarded video into your app, what would you like to do next?

- [[Integrate an interstitial ad|Interstitial]]
- [[Integrate an banner ad|Banner]]
- [[Integrate a video ad|Video]]
- [[Integrate a native ad|Native Ads]]
- [[View the full list of callbacks|Advanced#callbacks]]
- [[Test your setup in the debugger|Debugger]]
