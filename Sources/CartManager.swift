// CartManager.swift
// ShopBusinessBase - 购物车管理器
import Foundation
import ShopBase

public class CartManager {
    public static let shared = CartManager()
    private init() {}

    public private(set) var items: [CartItem] = []

    public var totalCount: Int { items.reduce(0) { $0 + $1.quantity } }
    public var totalPrice: Double { items.reduce(0) { $0 + $1.product.price * Double($1.quantity) } }

    public func addProduct(_ product: ProductModel, quantity: Int = 1) {
        if let idx = items.firstIndex(where: { $0.product.id == product.id }) {
            items[idx].quantity += quantity
        } else {
            items.append(CartItem(product: product, quantity: quantity))
        }
        notifyChange()
    }

    public func removeItem(at index: Int) {
        guard index < items.count else { return }
        items.remove(at: index)
        notifyChange()
    }

    public func updateQuantity(_ quantity: Int, at index: Int) {
        guard index < items.count else { return }
        if quantity <= 0 {
            items.remove(at: index)
        } else {
            items[index].quantity = quantity
        }
        notifyChange()
    }

    public func toggleSelect(at index: Int) {
        guard index < items.count else { return }
        items[index].isSelected.toggle()
        notifyChange()
    }

    public func clear() {
        items.removeAll()
        notifyChange()
    }

    private func notifyChange() {
        NotificationCenter.default.post(name: .cartDidChange, object: nil)
    }
}

public extension Notification.Name {
    static let cartDidChange = Notification.Name("cartDidChange")
}
