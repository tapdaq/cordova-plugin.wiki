# User Privacy

<!-- <skip> -->
#### Contents
- [AdMob Targeting](#admob-targeting)
- [Age Restriction](#age-restriction)
- [CCPA](#ccpa)
- [Facebook Audience Network Tracking](#facebook-audience-network-tracking)
- [GDPR](#gdpr)
- [UserId](#userid)

<!-- </skip> -->
The Tapdaq SDK will forward these settings to each network which is initialised each time they are set (either at initialisation or mid session).

These values should be set when they are known, whether they are **True** or **False**, if left in their default **Unknown** state then each network will handle the user in their own way, therefore it is best to provide as much data as possible.

## AdMob Targeting
An AdMob content rating will be forwarded for every ad request to AdMob, to do this, set the value in the config either before Tapdaq has initialised or after like so:
```javascript
//After Tapdaq initialises
Tapdaq.setAdMobContentRating("MA") //G PG T MA
Tapdaq.setAgeRestrictedUser(Tapdaq.Status.FALSE); //COPPA/GDPR flag
```

The **tag_for_under_age_of_consent** flag will be sent to AdMob if the user is subject to GDPR and AgeRestrictedUser is set.
The **ChildDirectedTreatment** COPPA flag will be sent if user is not known to be subject to GDPR and AgeRestrictedUser is set. Read more about AdMob Targeting [here](https://developers.google.com/admob/unity/targeting).

## Age Restriction

We will pass the *AgeRestrictedUser* flag to the following networks:
- **AdColony**:
  - Passed when *UserSubjectToGDPR* is FALSE and *AgeRestrictedUser* is not UNKNOWN
- **AdMob**:
  - Passed when user is not subject to GDPR
- **AppLovin**:
  - Android: passed when *UserSubjectToGDPR* is not UNKNOWN
  - iOS: always passed
- **Facebook Audience Network**:
  - Passed when *UserSubjectToGDPR* is false and *AgeRestrictedUser* not UNKNOWN
- **Tapjoy**:
  - Always passed
- **YouAppi**:
  - Android: passed when *UserSubjectToGDPR* is not UNKNOWN
  - iOS: always passed

The *AgeRestrictedUser* flag can be used to help you comply with COPPA and other applicable age restrictions.

### Set values on initialisation
```javascript
var config = {
  isAgeRestrictedUser:Tapdaq.Status.TRUE
};
Tapdaq.init(config, opts);
```

### Updating Values
```javascript
Tapdaq.setAgeRestrictedUser(Tapdaq.Status.FALSE);
```

## CCPA
_For users within California affected by California Consumer Privacy Act_

When *UserSubjectToUSPrivacy* & *USPrivacy* states are both true networks will be forwarded a *doNotSell* flag.
### Set values on initialisation
```javascript
var config = {
    ios: {},
    android: {}
    userSubjectToUSPrivacy: Tapdaq.Status.FALSE,
    usPrivacy: Tapdaq.Status.FALSE
};
```

### Updating Values
```javascript
// Setters
Tapdaq.setUserSubjectToUSPrivacy(Tapdaq.Status.TRUE);
Tapdaq.setUSPrivacy(Tapdaq.Status.TRUE);

// Getters
Tapdaq.userSubjectToUSPrivacyStatus(function (status) {
  console.log("userSubjectToUSPrivacyStatus: " + status);
});

Tapdaq.usPrivacyStatus(function (status) {
  console.log("usPrivacyStatus: " + status);
});
```

### IAB String
For AdColony & Tapjoy the adapter will send an IAB String in the following scenarios:

```
if UserSubjectToUSPrivacy == TRUE AND DoNotSell == TRUE
  then "1NYN"
if UserSubjectToUSPrivacy == TRUE AND DoNotSell == FALSE
  then "1NNN"
else "1---"
```

_Flags are forwarded for the following networks: AdColony, AdMob, Chartboost, Facebook Audience Network, IronSource, Tapjoy & Vungle._

## Facebook Audience Network Tracking
As of Tapdaq 4.3.1 (FAN 6.2.0), for iOS 14+ Facebook Audience Network require permission to serve personalized ads, to do this set the **Advertiser Tracking** flag to **TRUE**.

See [Facebook Audience Network](https://developers.facebook.com/docs/audience-network/guides/advertising-tracking-enabled) documentation for further details

### Set values on initialisation

```javascript
var config = {
  advertiserTracking:Tapdaq.Status.TRUE
};
Tapdaq.init(config, opts);
```
### Updating Values

```javascript
Tapdaq.setAdvertiserTracking(Tapdaq.Status.TRUE);
```

## GDPR
_For users within the EU._

### Set values on initialisation
```javascript
var config = {
  userSubjectToGDPR:Tapdaq.Status.TRUE,
  isConsentGiven:Tapdaq.Status.TRUE
};
Tapdaq.init(config, opts);
```

### Updating Values
Consent can be updated mid session as well as at initialisation, it can be set and unset.

```javascript
Tapdaq.setUserSubjectToGDPR(Tapdaq.Status.TRUE);
Tapdaq.setConsent(Tapdaq.Status.TRUE);
```

#### YouAppi
For all users, Tapdaq's GDPR settings must be set to something other than unknown before initialising for YouAppi to function.
For users outside of the EU **UserSubjectToGdpr** should be set to false
For users inside of the EU **UserSubjectToGdpr** should be set to true, also **Consent** should be provided for YouAppi to intialise. Note the consent *MUST* be obtained from the user.

If any other settings are provided, YouAppi will not be initialised and will not display ads.

## UserId
Developers may set a UserId within Tapdaq, this will be used for Server-side Rewards and can optionally be forwarded to other networks.
It should be set on initialisation and can be changed at any point during a session.
```javascript
var config = {
  userId:"Demo User",
  forwardUserId:false
};

Tapdaq.init(config, opts);
```
```javascript
Tapdaq.SetForwardUserId(true);
Tapdaq.setUserId("Cordova User");
```
> ForwardUserId must be set to true before setting the UserId during a session in order to pass the UserId to networks

## Need help?

If you are having any problems integrating, feel free to contact us on [support@tapdaq.com](mailto:support@tapdaq.com) and we will be more than happy to help.
