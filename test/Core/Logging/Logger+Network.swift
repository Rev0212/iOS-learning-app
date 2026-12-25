//
//  Logger+Network.swift
//  test
//
//  Created by Revanth A on 25/12/26.
//

import Foundation
import os

extension Logger {

    func logRequest(_ request: URLRequest, logsBody: Bool) {
        debug("\(request.logMethod, privacy: .public) \(request.logPath)")

        #if DEBUG
        if logsBody, let body = request.httpBody {
            debug("Request body: \(body.prettyJSON)")
        }
        #endif
    }

    func logResponse(_ response: URLResponse, data: Data, for request: URLRequest, logsBody: Bool) {
        let statusCode = (response as? HTTPURLResponse)?.statusCode ?? -1
        debug("⬅️ \(statusCode) \(request.logMethod, privacy: .public) \(request.logPath)")

        #if DEBUG
        if logsBody {
            debug("Response body: \(data.prettyJSON)")
        }
        #endif
    }

    func logFailure(_ error: Error, for request: URLRequest) {
        if error is CancellationError || (error as? URLError)?.code == .cancelled {
            debug("Cancelled \(request.logMethod, privacy: .public) \(request.logPath)")
            return
        }

        self.error("❌ \(request.logMethod, privacy: .public) \(request.logPath) \(String(describing: error))")
    }
}


private extension URLRequest {
    var logMethod: String { httpMethod ?? "" }
    var logPath: String { url?.path() ?? "" }
}
