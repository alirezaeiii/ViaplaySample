//
//  DashboardView.swift
//  ViaplaySample
//
//  Created by Ali on 12/24/26.
//

import SwiftUI
import SwiftData
import PopupView

struct DashboardView: View {
    
    @Environment(DashboardViewModel.self) private var viewModel
    
    @Binding var navigationPath: [NavigationPath]
    
    private var displayedLinks: [Link] {
        viewModel.data ?? []
    }
    
    private let cahceKey = "dashboard"
    
    var body: some View {
        VStack(spacing: 0) {
            
            AsyncContentView(viewState: viewModel.viewState) {
                
                RefreshableContentView(
                    isRefreshing: viewModel.isRefreshing,
                    warning: viewModel.warning,
                    clearWarning: viewModel.clearWarning) {
                        
                        List {
                            ForEach(displayedLinks) { link in
                                Text(link.title)
                                    .font(.title3)
                                    .contentShape(Rectangle())
                                    .onTapGesture {
                                        navigationPath.append(.section(link: link))
                                    }
                            }
                        }
                        .refreshable {
                            await viewModel.refresh(
                                cacheKey: cahceKey,
                                showIndicator: false
                            )
                        }
                    }
                
            } onRetry: {
                Task {
                    await viewModel.load(cacheKey: cahceKey)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .frame(
            maxWidth: .infinity,
            maxHeight: .infinity,
            alignment: .top
        )
        .navigationTitle("Dashboard")
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await viewModel.load(cacheKey: cahceKey)
        }
    }
}
