# Static Interstitial

<!-- <skip> -->
#### Contents

- [1. Load](#1-load)
- [2. Display](#2-display)
- [3. Load another interstitial on close](#3-load-another-interstitial-on-close)
<!-- </skip> -->

Interstitials are full-screen visuals that appear inside your application.

## 1. Load

To load an interstitial, first create the following load callback object:

```javascript
const loadOpts = {
    didLoad: function(response) {
        // interstitial is loaded
    },
    didFailToLoad: function(error, response) {
        // interstitial failed to load
    }
};
```

Once that is done, you can call the load method on the Tapdaq interface, passing in the placement tag you with to load an ad for, and the callback object you just created, like so:

```javascript
Tapdaq.loadInterstitial("my_interstitial_tag", loadOpts);
```

## 2. Display

To display the interstitial we recommend using the **didLoad** callback. Implement the following code inside your didLoad callback function:
```javascript
const showOpts = {
    willDisplay: function(response) {
    },
    didDisplay: function(response) {
    },
    didFailToDisplay: function(error, response) {
    },
    didClick: function(response) {
    },
    didClose: function(response) {
    }
};

const loadOpts = {
    didLoad: function(response) {
        Tapdaq.showInterstitial("my_interstitial_tag");
    },
    didFailToLoad: function(error, response) {
        // interstitial failed to load
    }
};
```

It is also possible to check the interstitial is loaded before displaying it to the user, as shown below:

```javascript
if (Tapdaq.isInterstitialReady("my_interstitial_tag", function(ready) {
    if (ready) {
        Tapdaq.showInterstitial("my_interstitial_tag");
    }
}))
```

Build your application to iOS and Android, then run your application to test the ad displays correctly.

## 3. Load another interstitial on close

If you wish to load another interstitial after you have shown one, implement the **didClose** callback, then pass in the callback object when showing an ad, like so:

```javascript
const showOpts = {
    didClose: function(response) {
        Tapdaq.loadInterstitial("my_interstitial_tag", loadOpts);
    }
};

Tapdaq.showInterstitial("my_interstitial_tag, showOpts);
```

## Need help?

If you are having any problems integrating, feel free to contact us on [support@tapdaq.com](mailto:support@tapdaq.com) and we will be more than happy to help.

## What's next?

Now that you have successfully integrated an interstitial into your app, what would you like to do next?
 
- [[Integrate a banner ad|Banner]]
- [[Integrate a video ad|Video Interstitial]]
- [[Integrate a rewarded video ad|Rewarded Video]]
- [[View the full list of callbacks|Callbacks]]
- [[Test your setup in the debugger|Debugging]]
