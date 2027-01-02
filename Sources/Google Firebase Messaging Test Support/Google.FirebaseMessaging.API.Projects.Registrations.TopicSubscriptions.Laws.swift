public import Google_Firebase_Messaging

extension Google.FirebaseMessaging.API.Projects.Registrations.TopicSubscriptions {
    public enum Laws {}
}

extension Google.FirebaseMessaging.API.Projects.Registrations.TopicSubscriptions.Laws {
    public static func reads(_ call: Google.FirebaseMessaging.API.Projects.Registrations.TopicSubscriptions.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.FirebaseMessaging.API.Projects.Registrations.TopicSubscriptions.router)
    }
}
