// UserSession.swift
// ShopBusinessBase - 用户会话管理
import Foundation
import ShopBase

public class UserSession {
    public static let shared = UserSession()
    private init() {}

    private let kTokenKey = "kUserToken"
    private let kUserKey  = "kUserInfo"

    public var isLoggedIn: Bool { token != nil }

    public var token: String? {
        get { UserDefaults.standard.string(forKey: kTokenKey) }
        set { UserDefaults.standard.set(newValue, forKey: kTokenKey) }
    }

    public var currentUser: UserModel? {
        get {
            guard let data = UserDefaults.standard.data(forKey: kUserKey),
                  let user = try? JSONDecoder().decode(UserModel.self, from: data) else { return nil }
            return user
        }
        set {
            let data = try? JSONEncoder().encode(newValue)
            UserDefaults.standard.set(data, forKey: kUserKey)
        }
    }

    public func login(token: String, user: UserModel) {
        self.token = token
        self.currentUser = user
        NotificationCenter.default.post(name: .userDidLogin, object: nil)
    }

    public func logout() {
        self.token = nil
        self.currentUser = nil
        NotificationCenter.default.post(name: .userDidLogout, object: nil)
    }
}

public extension Notification.Name {
    static let userDidLogin  = Notification.Name("userDidLogin")
    static let userDidLogout = Notification.Name("userDidLogout")
}
