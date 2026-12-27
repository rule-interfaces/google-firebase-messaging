import JSON
import JSON_Macros

extension Google.FirebaseMessaging.Failure.Refusal {
    @Coded
    struct Content: JSON.Coded {
        var error: Google.FirebaseMessaging.Failure.Explanation
    }
}
