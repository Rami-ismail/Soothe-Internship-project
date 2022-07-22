//
//  CollectionView.swift
//  Soothe
//
//  Created by MyMac on 07/07/2022.
//

import UIKit
import Combine
class CollectionView: UICollectionView {
    @Published var viewModel: [AppointmentViewModel]!
    {
        didSet {
            configureView()
        }
    }
    override init(frame: CGRect, collectionViewLayout layout: UICollectionViewLayout) {
        super.init(frame: frame, collectionViewLayout: layout)
        setupView()
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    private var observer: AnyCancellable?
    private func configureView(){
        observer = $viewModel.sink { [weak self] _ in
            self?.reloadData()
        }
    }
    private func setupView(){
        self.delegate = self
        self.dataSource = self
        self.showsVerticalScrollIndicator = false
        self.showsHorizontalScrollIndicator = false
        self.register(UpcomingAppointmentsCollectionViewCell.self, forCellWithReuseIdentifier: UpcomingAppointmentsCollectionViewCell.reuseIdentifier)
    }
}
extension CollectionView : UICollectionViewDelegate,UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return viewModel.count
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
            let cell = self.dequeueReusableCell(withReuseIdentifier: UpcomingAppointmentsCollectionViewCell.reuseIdentifier, for: indexPath) as! UpcomingAppointmentsCollectionViewCell
            cell.viewModel = viewModel[indexPath.row]
            return cell
        }
}
