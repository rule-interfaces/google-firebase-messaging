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
