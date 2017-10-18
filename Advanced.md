# Advanced

#### Contents

- [General callbacks](#general-callbacks)
- [Advert callbacks](#advert-callbacks)
- [Rewarded video callbacks](#rewarded-video-callbacks)
- [Custom event callbacks](#custom-event-callbacks)

## General callbacks

**Loaded Tapdaq Config**

Called immediately after the SDK is ready to begin loading adverts.

```javascript
Tapdaq.on(Tapdaq.events.didInitialise, function(event) {
   // Tapdaq config loaded
});
```

## Advert callbacks

**Loaded an advert**

Called immediately after an ad is available to the user for a specific placement tag.
*Note: There is no placement tag for banner.*

```javascript
Tapdaq.on(Ad.events.didLoad, function(e) {
  if (e.adType === Ad.AdTypes.INTERSTITIAL && e.tag === "main_menu") {
    // Interstitial has loaded
  } else if (e.adType === Ad.AdTypes.VIDEO && e.tag === "pause") {
    // Video has loaded
  } else if (e.adType === Ad.AdTypes.REWARDED_VIDEO && e.tag === "game_over") {
    // Rewarded video has loaded
  } else if (e.adType === Ad.AdTypes.NATIVE_AD && e.tag === "ingame") {
    // Native ad has loaded
  } else if (e.adType === Ad.AdTypes.BANNER) {
    // Banner has loaded
  }
});
```

**Failed to load an advert**

Called when the ad was not able to be loaded for a specific placement tag.
*Note: There is no placement tag for banner.*

```javascript
Tapdaq.on(Ad.events.didFailToLoad, function(e) {
  if (e.adType === Ad.AdTypes.INTERSTITIAL && e.tag === "main_menu") {
    // Interstitial has failed to load
  } else if (e.adType === Ad.AdTypes.VIDEO && e.tag === "pause") {
    // Video has failed to load
  } else if (e.adType === Ad.AdTypes.REWARDED_VIDEO && e.tag === "game_over") {
    // Rewarded video has failed to load
  } else if (e.adType === Ad.AdTypes.NATIVE_AD && e.tag === "ingame") {
    // Native ad has failed to load
  } else if (e.adType === Ad.AdTypes.BANNER) {
    // Banner has failed to load
  }
});
```

**About to display an advert**

Called immediately before the advert is to be displayed to the user.

```javascript
Tapdaq.on(Ad.events.willDisplay, function(e) {
  if (e.adType === Ad.AdTypes.INTERSTITIAL && e.tag === "main_menu") {
    // Interstitial will display
  } else if (e.adType === Ad.AdTypes.VIDEO && e.tag === "pause") {
    // Video will display
  } else if (e.adType === Ad.AdTypes.REWARDED_VIDEO && e.tag === "game_over") {
    // Rewarded video will display
  }
});
```

**Displayed an advert**

Called immediately after the advert is displayed to the user.

```javascript
Tapdaq.on(Ad.events.willDisplay, function(e) {
  if (e.adType === Ad.AdTypes.INTERSTITIAL && e.tag === "main_menu") {
    // Interstitial did display
  } else if (e.adType === Ad.AdTypes.VIDEO && e.tag === "pause") {
    // Video did display
  } else if (e.adType === Ad.AdTypes.REWARDED_VIDEO && e.tag === "game_over") {
    // Rewarded video did display
  }
});
```

**Advert closed**

Called when the user closes the advert.

```javascript
Tapdaq.on(Ad.events.didClose, function(e) {
  if (e.adType === Ad.AdTypes.INTERSTITIAL && e.tag === "main_menu") {
    // Interstitial closed
  } else if (e.adType === Ad.AdTypes.VIDEO && e.tag === "pause") {
    // Video closed
  } else if (e.adType === Ad.AdTypes.REWARDED_VIDEO && e.tag === "game_over") {
    // Rewarded video closed
  }
});
```

**User clicked an advert**

Called when the user clicks the advert.

```javascript
Tapdaq.on(Ad.events.didClick, function(e) {
  if (e.adType === Ad.AdTypes.INTERSTITIAL && e.tag === "main_menu") {
    // Interstitial closed
  } else if (e.adType === Ad.AdTypes.VIDEO && e.tag === "pause") {
    // Video closed
  } else if (e.adType === Ad.AdTypes.REWARDED_VIDEO && e.tag === "game_over") {
    // Rewarded video closed
  } else if (e.adType === Ad.AdTypes.BANNER) {
    // Banner closed
  }
});
```

## Rewarded video callbacks

**Received a reward for the user**

Called when a reward is ready for the user.

```javascript
Tapdaq.on(Ad.events.didVerify, function(e) {
  console.log(e.rewardName, e.rewardAmount, e.payload);
});
```

## Custom Event Callbacks
For all other events, **CustomEvent** will be called with a specialised data set for that event.

```javascript
Tapdaq.on(Ad.events.didCustomEvent, function(e) {
  // Custom event callback is triggered
});
```
