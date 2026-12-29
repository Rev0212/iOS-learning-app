//
//  LRUCache.swift
//  test
//
//  Created by Revanth A on 29/12/26.
//

import UIKit



actor LRUCache {
    private let capacity: Int
    private var head: Node?
    private var tail: Node?
    private var map: [String: Node] = [:]
    
    init(capacity: Int) {
        self.capacity = max(0, capacity)
    }
    
    private final class Node {
        let key: String
        var value: UIImage
        
        var prev: Node?
        weak var next: Node?
        
        init(key: String, value: UIImage) {
            self.key = key
            self.value = value
        }
    }
}

extension LRUCache {

    private func remove(_ node: Node) {
        node.prev?.next = node.next
        node.next?.prev = node.prev
        if node === tail {
            tail = node.prev
        }
        if node === head {
            head = node.next
        }
        
        node.prev = nil
        node.next = nil
    }

    private func addToHead(_ node: Node) {
        
        node.next = head
        node.prev = nil
        
        head?.prev = node
        head = node
        
        if tail == nil {
            tail = node
        }
    }

    private func moveToHead(_ node: Node) {
        remove(node)
        addToHead(node)
    }

    private func removeTail() -> Node? {
        guard let tail else { return nil }
        remove(tail)
        return tail
    }
    
    private func add(_ key: String, _ value: UIImage) {
        
        if let node = map[key] {
            node.value = value
            moveToHead(node)
            return
        }
        
        let node = Node(key: key, value: value)
        map[key] = node
        addToHead(node)
        
        if map.count > capacity {
            let evicted = removeTail()
            guard let evicted else { return }
            map[evicted.key] = nil
        }
        
    }
    
    func get(_ key: String) -> UIImage? {
        guard let node = map[key] else { return nil }
        moveToHead(node)
        return node.value
    }
    
    func put(_ key: String, _ value: UIImage) {
        add(key, value)
    }
    
}
