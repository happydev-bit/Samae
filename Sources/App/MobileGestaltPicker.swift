// SPDX-License-Identifier: GPL-3.0-only
//
//  MobileGestaltPicker.swift
//  Samae
//

import SwiftUI
import UIKit
import UniformTypeIdentifiers

struct MobileGestaltPicker: UIViewControllerRepresentable {
    @Binding var isPresented: Bool
    var onPicked: (URL) -> Void

    class Coordinator: NSObject, UIDocumentPickerDelegate {
        var parent: MobileGestaltPicker
        init(_ parent: MobileGestaltPicker) { self.parent = parent }

        func documentPicker(_ controller: UIDocumentPickerViewController,
                            didPickDocumentsAt urls: [URL]) {
            guard let url = urls.first else { return }
            parent.onPicked(url)
            parent.isPresented = false
        }

        func documentPickerWasCancelled(_ controller: UIDocumentPickerViewController) {
            parent.isPresented = false
        }
    }

    func makeCoordinator() -> Coordinator { Coordinator(self) }

    func makeUIViewController(context: Context) -> UIDocumentPickerViewController {
        let picker = UIDocumentPickerViewController(
            forOpeningContentTypes: [UTType.item],
            asCopy: false
        )
        picker.allowsMultipleSelection = false
        picker.delegate = context.coordinator
        return picker
    }

    func updateUIViewController(_ uiViewController: UIDocumentPickerViewController,
                                context: Context) {}
}
