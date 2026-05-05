//
//  ContentView.swift
//  SwiftHello
//
//  Created by 송병준 on 5/5/26.
//

import SwiftUI

/// 카드 하나에 담길 데이터를 표현하는 친구입니다.
struct CardItem: Identifiable {
    let id = UUID()
    let systemImage: String
    let title: String
    let body: String
}

/// 더미 데이터를 만들어오는 곳입니다.
enum DataFactory {
    static let icons = [
        "globe", "bolt.fill", "star.fill", "heart.fill", "paperplane.fill",
        "flame.fill", "leaf.fill", "moon.fill", "cloud.sun.fill"
    ]

    static let titleParts = [
        "빠른 시작", "오늘의 추천", "새 소식", "핵심 팁", "작은 발견",
        "한 걸음 더", "업그레이드", "주간 하이라이트", "즐겨찾기"
    ]

    static let bodyParts = [
        "간단한 설명 텍스트입니다.",
        "이 카드는 랜덤으로 생성됐습니다.",
        "SwiftUI로 카드 리스트를 만들어봐요.",
        "큰 타이틀은 스크롤 시 자동으로 줄어듭니다.",
        "툴바는 NavigationStack 안에서 설정해요.",
        "아이콘/제목/내용은 바구니에서 랜덤으로 뽑습니다.",
        "디자인은 천천히 다듬어도 괜찮아요.",
        "리스트 구분선은 숨기고 카드 배경을 씁니다.",
        "늘어나는 콘텐츠도 자연스럽게 처리돼요."
    ]


    static func makeItems(count: Int) -> [CardItem] {
        var items: [CardItem] = []

        for _ in 0..<count {
            let icon = icons.randomElement() ?? icons.first ?? "globe"
            let title = titleParts.randomElement() ?? titleParts.first ?? "뭔가 심상치 않은 일이 생김"
            let body = bodyParts.randomElement() ?? bodyParts.first ?? "음... 뭐지...?"
            items.append(.init(systemImage: icon, title: title, body: body))
        }

        return items
    }

}

/// 실제 카드 한 줄을 표현하는 View입니다.
struct CardRow: View {
    let item: CardItem

    // View에는 body가 있어야 합니다.
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: item.systemImage)
                .font(.system(size: 28, weight: .semibold))

            VStack(alignment: .leading, spacing: 6) {
                Text(item.title)
                    .font(.headline)

                Text(item.body)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true/*높이 고정*/)
            }

            Spacer(minLength: 0)
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(.background) // 시스템 배경색
        )
        .shadow(color: .black.opacity(0.05), radius: 8, x: 0, y: 4)
    }
}

/// 저 카드를 버튼에 넣어서 쓸 건데, 그 버튼이 눌린 상태일 때 적용할 스타일입니다.
struct TouchDownStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.96 : 1.0)
            .animation(.easeInOut(duration: 0.2), value: configuration.isPressed)
            .sensoryFeedback(
                .impact(flexibility: .rigid),
                trigger: configuration.isPressed
            )
    }
}

struct ContentView: View {
    @State private var items: [CardItem] = DataFactory.makeItems(count: 20)

    var body: some View {
        NavigationStack {
            List {
                ForEach(items) { item in
                    Button {
                        // 터치 액션
                    } label: {
                        CardRow(item: item)
                    }
                    .buttonStyle(TouchDownStyle())
                        .listRowInsets(
                            .init(top: 8, leading: 16, bottom: 8, trailing: 16))
                        .listRowSeparator(.hidden)
                        .listRowBackground(Color.clear)
                }
            }
            .listStyle(.plain)
            .scrollContentBackground(.hidden)
            .background(Color(.systemGroupedBackground))
            .navigationTitle("둘러보기")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        items = DataFactory.makeItems(count: 20)
                    } label: {
                        Image(systemName: "arrow.clockwise")
                    }
                    .accessibilityLabel("새로고침")
                }
            }
        }
    }
}

#Preview {
    ContentView()
}

