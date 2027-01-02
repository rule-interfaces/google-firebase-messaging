public import Google_Firebase_Messaging

extension Google.FirebaseMessaging.API.Projects {
    public enum Laws {}
}

extension Google.FirebaseMessaging.API.Projects.Laws {
    public static func reads(_ call: Google.FirebaseMessaging.API.Projects.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.FirebaseMessaging.API.Projects.router)
    }
}
