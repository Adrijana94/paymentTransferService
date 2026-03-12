//
//  ViewExtension.swift
//  PaymentTransferService
//
//  Created by Adrijana Avalic on 12. 3. 2026..
//
import SwiftUI

extension View {
    func accountViewStyle(background: Color = .green,
                          vPadding: CGFloat = 20,
                          hPadding: CGFloat = 50,
                          cornerRadius: CGFloat = 8) -> some View {
        modifier(StyledViewModifier(
            background: background,
            vPadding: vPadding,
            hPadding: hPadding,
            cornerRadius: cornerRadius
            )
        )
    }
}
