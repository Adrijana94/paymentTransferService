//
//  StyledViewModifier.swift
//  PaymentTransferService
//
//  Created by Adrijana Avalic on 12. 3. 2026..
//
import SwiftUI

struct StyledViewModifier: ViewModifier {
    var background: Color = .clear
    var vPadding: CGFloat
    var hPadding: CGFloat
    var cornerRadius: CGFloat
    
    
    func body(content: Content) -> some View {
        content
            .padding(.vertical, vPadding)
            .padding(.horizontal, hPadding)
            .background(background)
            .clipShape(Rectangle())
            .cornerRadius(cornerRadius)
    }
}
