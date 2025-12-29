//
//  UserCell.swift
//  TestLivita Software
//
//  Created by Mykyta Kurochka on 27.12.2025.
//

import SwiftUI

struct UserCell: View {
    var model: User
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("\(model.name) (\(model.username))")
                .foregroundStyle(Color.theme.colorFFFFFF)
                .lineLimit(1)
                .font(.sfRegular17)
            Rectangle()
                .frame(height: 2)
                .foregroundStyle(Color.theme.color101010)
        }
        .padding(.leading, 24)
    }
}

#Preview {
    ZStack {
        Color.theme.color1D1D1D
            .ignoresSafeArea(.all)
        UserCell(model: User(id: 1, name: "Leanne Graham", username: "Bret", email: "Sincere@april.biz", address: Address(street: "Kulas Light", suite: "Apt. 556", city: "Gwenborough", zipcode: "92998-3874", geo: Geo(lat: "-37.3159", lng: "81.1496")), phone: "1-770-736-8031 x56442", website: "hildegard.org", company: Company(name: "Romaguera-Crona", catchPhrase: "Multi-layered client-server neural-net", bs: "harness real-time e-markets")))
    }
}
