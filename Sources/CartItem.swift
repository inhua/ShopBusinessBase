// CartItem.swift
// ShopBusinessBase - 购物车业务模型
import Foundation
import ShopBase

public struct CartItem: Codable {
    public var product: ProductModel
    public var quantity: Int
    public var isSelected: Bool

    public init(product: ProductModel, quantity: Int, isSelected: Bool = true) {
        self.product = product
        self.quantity = quantity
        self.isSelected = isSelected
    }
}
