//
//  SectionView.swift
//  ViaplaySample
//
//  Created by Ali on 12/24/26.
//

import SwiftUI

struct SectionView: View {
    let link: Link
    
    @Environment(SectionViewModel.self) private var viewModel
    
    @Binding var navigationPath: [NavigationPath]
    
    private var cacheKey: String {
        "link_\(link.id)"
    }
    
    var body: some View {
        VStack {
            
            AsyncContentView(viewState: viewModel.viewState) {
                
                RefreshableContentView(
                    isRefreshing: viewModel.isRefreshing,
                    warning: viewModel.warning,
                    clearWarning: viewModel.clearWarning
                ) {
                    ScrollView {
                        VStack(alignment: .leading, spacing: 12) {
                            Text(viewModel.data?.title ?? "")
                                .font(.title2)
                                .bold()
                            
                            Text(viewModel.data?.description ?? "")
                                .font(.body)
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                        .padding(.horizontal, 16)
                        .padding(.top, 16)
                    }
                    .refreshable {
                        await viewModel.refresh(
                            link.id,
                            link.cleanHref,
                            cacheKey: cacheKey,
                            showIndicator: false
                        )
                    }
                }
                
            } onRetry: {
                Task {
                    await viewModel.load(link.id, link.cleanHref, cacheKey: cacheKey)
                }
            }
        }
        .navigationTitle(link.title)
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await viewModel.load(link.id, link.cleanHref, cacheKey: cacheKey)
        }
    }
}
