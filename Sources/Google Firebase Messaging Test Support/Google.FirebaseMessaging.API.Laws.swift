public import Google_Firebase_Messaging

extension Google.FirebaseMessaging.API {
    public enum Laws {}
}

extension Google.FirebaseMessaging.API.Laws {
    public static func reads(_ call: Google.FirebaseMessaging.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.FirebaseMessaging.API.router)
    }
}
