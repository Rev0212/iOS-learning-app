//
//  UIState.swift
//  test
//
//  Created by Revanth A on 20/12/26.
//

//Generic UIState that could be used across all the screen
enum UIState<T> {
    case error(String)
    case loading
    case success(data: T)
}
