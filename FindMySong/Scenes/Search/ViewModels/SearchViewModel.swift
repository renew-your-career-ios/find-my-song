//
//  SearchViewModel.swift
//  FindMySong
//
//  Created by henrique.cisi on 25/07/25.
//

import Foundation

final class SearchViewModel {
    
    // MARK: - View Bindings
    var showLoading: ((Bool) -> Void)?
    var showEmptyState: ((Bool) -> Void)?
    var onDataUpdate: (([MusicCellViewModel]) -> Void)?
    var onItemSelected: ((SearchResultItem) -> Void)?
    var onSearchTypeChanged: ((Int) -> Void)?
    
    // MARK: - Private Properties
    private let spotifyService = SpotifyService.shared
    
    private var results: [SearchResultItem] = []
    private var cellViewModels: [MusicCellViewModel] = []
    
    private var currentSearchType: SearchType = .track
    private var currentSelectedItem: SearchResultItem?
    
    // MARK: - Public Methods
    func search(about query: String, for type: SearchType) {
        self.results = []
        self.onDataUpdate?([])
        
        showLoading?(true)
        showEmptyState?(false)
        
        Task { [weak self] in
            guard let self else { return }
            
            defer {
                self.showLoading?(false)
            }
            do {
                guard let accessToken = KeyChainService.read(forKey: "accessToken") else {
                    return
                }
                
                let response = try await spotifyService.search(about: query, for: type, with: accessToken)
                
                let items = self.parseResponseToSearchResultItems(response, type: type)
                
                self.results = items
                self.cellViewModels = items.map { MusicCellViewModel(item: $0) }
                self.onDataUpdate?(cellViewModels)
                
                if items.isEmpty {
                    self.results = []
                    self.onDataUpdate?([])
                    self.showEmptyState?(true)
                }
                
            }
        }
    }
    
    func selectItem(at index: Int){
        currentSelectedItem = results[index]
        onItemSelected?(results[index])
    }
    
    func onSearchTypeChange(_ index: Int) {
        switch index {
        case 0:
            currentSearchType = .artist
        case 1:
            currentSearchType = .track
        case 2:
            currentSearchType = .album
        default:
            break
        }
        
        onSearchTypeChanged?(index)
    }
    
    func onSearchTextChange(_ searchText: String) {
        if searchText.isEmpty {
            self.results = []
            self.onDataUpdate?([])
            self.showEmptyState?(true)
        }
        
        if searchText.count >= 3 {
            self.search(about: searchText, for: currentSearchType)
        }
    }
    
    // MARK: - Private Methods
    private func parseResponseToSearchResultItems(_ response: SearchResponse, type: SearchType) -> [SearchResultItem] {
        switch type {
        case .album: return response.albums?.items.map { .album($0) } ?? []
        case .artist: return response.artists?.items.map { .artist($0) } ?? []
        case .track: return response.tracks?.items.map { .track($0) } ?? []
        }
    }
}
