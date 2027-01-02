# google-firebase-messaging

An unofficial interface for the Google API. Not affiliated with or endorsed by Google.

Swift types and calls for the whole Firebase Cloud Messaging API, written by the generator from Google's own description.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/google-firebase-messaging", branch: "main")`
- `.product(name: "Google Firebase Messaging", package: "google-firebase-messaging")`
- `.product(name: "Google Firebase Messaging HTTP Client", package: "google-firebase-messaging")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Google Firebase Messaging Test Support", package: "google-firebase-messaging")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Start

The client takes an access token. A server signs in with the key file of a service account, through the product `Google Identity Service` (trait `Service`); `http` is an `HTTP.Client`, and the session asks for a new token before the old one ends, so ask it for `access()` before each use:

```swift
let account = try Google.Identity.Service.Account(file: file)
let session = Google.Identity.Service.Session(
    account,
    scope: "https://www.googleapis.com/auth/firebase.messaging",
    over: Google.Identity.Tokens(over: Google.Identity.client(over: http)),
    clock: Clock.Wall { Time.Instant.realtime() }
)
let messaging = Google.FirebaseMessaging.API(over: try Google.FirebaseMessaging.client(access: try await session.access(), over: http))
```

`swift run --traits Generator "Google Firebase Messaging Generator" generate` writes the files again, and `coverage` in its place lists what is missing.

## Products

- `Google Firebase Messaging` (library)
- `Google Firebase Messaging HTTP Client` (library)
- `Google Firebase Messaging Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Google_FirebaseMessaging_Types

- `Google.FirebaseMessaging` (enum)
- `Google.FirebaseMessaging.AndroidConfig` (struct)
- `Google.FirebaseMessaging.AndroidConfig.Priority` (enum)
- `Google.FirebaseMessaging.AndroidConfigV2` (struct)
- `Google.FirebaseMessaging.AndroidFcmOptions` (struct)
- `Google.FirebaseMessaging.AndroidNotification` (struct)
- `Google.FirebaseMessaging.AndroidNotification.NotificationPriority` (enum)
- `Google.FirebaseMessaging.AndroidNotification.Proxy` (enum)
- `Google.FirebaseMessaging.AndroidNotification.Visibility` (enum)
- `Google.FirebaseMessaging.AndroidNotificationV2` (struct)
- `Google.FirebaseMessaging.AndroidNotificationV2.NotificationPriority` (enum)
- `Google.FirebaseMessaging.AndroidNotificationV2.Visibility` (enum)
- `Google.FirebaseMessaging.AndroidRemoteNotification` (struct)
- `Google.FirebaseMessaging.ApnsConfig` (struct)
- `Google.FirebaseMessaging.ApnsFcmOptions` (struct)
- `Google.FirebaseMessaging.Color` (struct)
- `Google.FirebaseMessaging.Failure` (enum)
- `Google.FirebaseMessaging.Failure.Explanation` (struct)
- `Google.FirebaseMessaging.Failure.Refusal` (struct)
- `Google.FirebaseMessaging.Failure.Refusal.Body` (typealias)
- `Google.FirebaseMessaging.Failure.Refusal.Buffer` (typealias)
- `Google.FirebaseMessaging.Failure.Refusal.Failure` (typealias)
- `Google.FirebaseMessaging.Failure.Refusal.Input` (typealias)
- `Google.FirebaseMessaging.Failure.Refusal.Output` (typealias)
- `Google.FirebaseMessaging.FcmOptions` (struct)
- `Google.FirebaseMessaging.GoogleFirebaseFcmV1AndroidNotificationV2LightSettings` (struct)
- `Google.FirebaseMessaging.LightSettings` (struct)
- `Google.FirebaseMessaging.ListTopicSubscriptionsResponse` (struct)
- `Google.FirebaseMessaging.Message` (struct)
- `Google.FirebaseMessaging.Notification` (struct)
- `Google.FirebaseMessaging.TopicSubscription` (struct)
- `Google.FirebaseMessaging.WebpushConfig` (struct)
- `Google.FirebaseMessaging.WebpushFcmOptions` (struct)

### Google_Firebase_Messaging

- `Google.FirebaseMessaging.API` (typealias)
- `Google.FirebaseMessaging.Path` (struct)
- `Google.FirebaseMessaging.Path.Project` (struct)
- `Google.FirebaseMessaging.Path.Project.Messages` (struct)
- `Google.FirebaseMessaging.Path.Project.Registration` (struct)
- `Google.FirebaseMessaging.Path.Project.Registration.TopicSubscription` (struct)
- `Google.FirebaseMessaging.Path.Project.Registration.TopicSubscriptions` (struct)
- `Google.FirebaseMessaging.Path.Project.Registrations` (struct)
- `Google.FirebaseMessaging.Path.Projects` (struct)
- `GoogleFirebaseMessagingContracts` (enum)
- `GoogleFirebaseMessagingContracts.API` (struct)
- `GoogleFirebaseMessagingContracts.API.Interface` (protocol)
- `GoogleFirebaseMessagingContracts.API.Projects` (struct)
- `GoogleFirebaseMessagingContracts.API.Projects.Interface` (protocol)
- `GoogleFirebaseMessagingContracts.API.Projects.Messages` (struct)
- `GoogleFirebaseMessagingContracts.API.Projects.Messages.Interface` (protocol)
- `GoogleFirebaseMessagingContracts.API.Projects.Messages.Request` (enum)
- `GoogleFirebaseMessagingContracts.API.Projects.Messages.Request.Send` (struct)
- `GoogleFirebaseMessagingContracts.API.Projects.Registrations` (struct)
- `GoogleFirebaseMessagingContracts.API.Projects.Registrations.Interface` (protocol)
- `GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions` (struct)
- `GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Interface` (protocol)
- `GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Request` (enum)
- `GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Request.Create` (struct)
- `GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Request.CreateQuery` (struct)
- `GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Request.DeleteQuery` (struct)
- `GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Request.ListQuery` (struct)
- `GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Request.Update` (struct)
- `GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions.Request.UpdateQuery` (struct)

### Google_Firebase_Messaging_Test_Support

- `GoogleFirebaseMessagingContracts.API.Laws` (enum)

## Operations

### `GoogleFirebaseMessagingContracts.API.Projects.Messages`

- `send(projectId:_:)`: `POST /v1/projects/{projectId}/messages:send`

### `GoogleFirebaseMessagingContracts.API.Projects.Registrations.TopicSubscriptions`

- `list(projectId:registrationId:_:)`: `GET /v1/projects/{projectId}/registrations/{registrationId}/topicSubscriptions`
- `create(projectId:registrationId:_:_:)`: `POST /v1/projects/{projectId}/registrations/{registrationId}/topicSubscriptions`
- `get(projectId:registrationId:topicSubscriptionId:)`: `GET /v1/projects/{projectId}/registrations/{registrationId}/topicSubscriptions/{topicSubscriptionId}`
- `update(projectId:registrationId:topicSubscriptionId:_:_:)`: `PATCH /v1/projects/{projectId}/registrations/{registrationId}/topicSubscriptions/{topicSubscriptionId}`
- `delete(projectId:registrationId:topicSubscriptionId:_:)`: `DELETE /v1/projects/{projectId}/registrations/{registrationId}/topicSubscriptions/{topicSubscriptionId}`

## Laws

- `Google.FirebaseMessaging.API.Laws.reads(_:)`

## Left out

- Signing in: the client takes an access token, and [google-identity](https://github.com/rule-interfaces/google-identity) gives one.
- Messages that no operation takes or gives: the types give only those that a request or a reply holds.

## Notice

This package is independent of Google: it is not made, checked or endorsed by the company.

The files in the `Generated` folders are written by [rule-codes/openapi](https://github.com/rule-codes/openapi) from `Tests/Fixtures/openapi.json`, which [rule-codes/google-discovery](https://github.com/rule-codes/google-discovery) makes from Google's own description of the API. That description, `Tests/Fixtures/discovery.json`, is [`discoveries/fcm.v1.json`](https://github.com/googleapis/discovery-artifact-manager/blob/master/discoveries/fcm.v1.json) of googleapis/discovery-artifact-manager, unchanged by us. The weekly update copies it again, so the history of the file says when its copy was made. It keeps its own licence, Apache 2.0 (`Tests/Fixtures/LICENSE`); the AGPL and the commercial licence cover only what we add.
