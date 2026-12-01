import SwiftUI
import UIKit

struct CollapsibleSection<Key: Hashable, Content: View>: View {
    private let title: String
    private let key: Key
    private let expanded: Binding<Set<Key>>
    private let content: () -> Content

    init(
        _ title: String,
        key: Key,
        expanded: Binding<Set<Key>>,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self.title = title
        self.key = key
        self.expanded = expanded
        self.content = content
    }

    var body: some View {
        Section {
            DisclosureGroup(isExpanded: isExpanded) {
                content()
            } label: {
                Text(title)
                    .font(.headline)
            }
        }
    }

    private var isExpanded: Binding<Bool> {
        Binding(
            get: { expanded.wrappedValue.contains(key) },
            set: { isOn in
                if isOn {
                    expanded.wrappedValue.insert(key)
                } else {
                    expanded.wrappedValue.remove(key)
                }
            }
        )
    }
}


/// 联系方式行：点击复制
struct ContactRow: View {
    let label: String
    let value: String

    var body: some View {
        Button {
            UIPasteboard.general.string = value
            UINotificationFeedbackGenerator().notificationOccurred(.success)
        } label: {
            HStack {
                Text(label)
                    .foregroundStyle(.primary)
                Spacer()
                Text(value)
                    .font(.body.monospacedDigit())
                    .foregroundStyle(.secondary)
                Image(systemName: "doc.on.doc")
                    .font(.caption)
                    .foregroundStyle(.tertiary)
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}

struct SettingsFootnote: View {
    private let text: String

    init(_ text: String) {
        self.text = text
    }

    var body: some View {
        Text(text)
            .font(.footnote)
            .foregroundStyle(.secondary)
            .fixedSize(horizontal: false, vertical: true)
    }
}
