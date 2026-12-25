//
//  Data+PrettyJSON.swift
//  test
//
//  Created by Revanth A on 25/12/26.
//

import Foundation

extension Data {

    var prettyJSON: String {
        guard !isEmpty else { return "<empty>" }

        guard
            let object = try? JSONSerialization.jsonObject(with: self),
            let pretty = try? JSONSerialization.data(
                withJSONObject: object,
                options: [.prettyPrinted, .sortedKeys, .withoutEscapingSlashes]
            )
        else {
            return String(decoding: self, as: UTF8.self)
        }

        return String(decoding: pretty, as: UTF8.self)
    }
}
