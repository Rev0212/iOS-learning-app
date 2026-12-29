//
//  LRUCacheTests.swift
//  test
//
//  Created by Revanth A on 29/12/26.
//


import Testing
import UIKit
@testable import test

@MainActor
struct LRUCacheTests {
    @Test func evictsTheLeastRecentlyUsedImage() async {
        let cache = LRUCache(capacity: 2)
        let a = UIImage(), b = UIImage(), c = UIImage()

        await cache.put("a", a)
        await cache.put("b", b)
        _ = await cache.get("a")   // b is now the oldest
        await cache.put("c", c)    // so b is evicted

        let resultA = await cache.get("a")
        let resultB = await cache.get("b")
        let resultC = await cache.get("c")

        #expect(resultA === a)
        #expect(resultB == nil)
        #expect(resultC === c)
    }
}