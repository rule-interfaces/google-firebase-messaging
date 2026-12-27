# google-firebase-messaging

An unofficial interface for the Google API. Not affiliated with or endorsed by Google.

Swift types and calls for the whole Firebase Cloud Messaging API, written by the generator from Google's own description.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/google-firebase-messaging", branch: "main")`
- `.product(name: "Google Firebase Messaging", package: "google-firebase-messaging")`
- `.product(name: "Google Firebase Messaging HTTP Client", package: "google-firebase-messaging")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Google Firebase Messaging Test Support", package: "google-firebase-messaging")`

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

- Signing in: the client takes an access token, and [google-identity](https://github.com/rule-interfaces/google-identity) gives one. A server signs in with the key file of a service account, through the product `Google Identity Service` (trait `Service`); `http` is an `HTTP.Client`, and the session asks for a new token before the old one ends, so ask it for `access()` before each use:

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
- Messages that no operation takes or gives: the types give only those that a request or a reply holds.

## Notice

This package is independent of Google: it is not made, checked or endorsed by the company.

The files in the `Generated` folders are written by [rule-codes/openapi](https://github.com/rule-codes/openapi) from `Tests/Fixtures/openapi.json`, which [rule-codes/google-discovery](https://github.com/rule-codes/google-discovery) makes from Google's own description of the API. That description, `Tests/Fixtures/discovery.json`, is [`discoveries/fcm.v1.json`](https://github.com/googleapis/discovery-artifact-manager/blob/e2fb1c7f54bd474a0bb2d75216dae6caae7a3278/discoveries/fcm.v1.json) of googleapis/discovery-artifact-manager, revision 20261023, unchanged. It keeps its own licence, Apache 2.0 (`Tests/Fixtures/LICENSE`); the AGPL and the commercial licence cover only what we add.

`swift run --traits Generator "Google Firebase Messaging Generator" generate` writes the files again, and `coverage` in its place lists what is missing.
