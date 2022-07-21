//
//  CollectionViewCell.swift
//  Soothe
//
//  Created by MyMac on 06/07/2022.
//

import UIKit

class CollectionTableViewCell: UITableViewCell {
    var viewModel: [AppointmentViewModel]! {
        didSet {
            configureView()
        }
    }

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupView()
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    static var reuseIdentifier : String = "CollectionTableViewCell"

    private lazy var collection :CollectionView = {
        var collection = CollectionView(frame: .zero, collectionViewLayout: collectionlayout)
        collection.translatesAutoresizingMaskIntoConstraints = false
        return collection
    }()
     private lazy var collectionlayout  : UICollectionViewFlowLayout = {
        var layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.itemSize = CGSize(width: 250, height: 310)
        layout.sectionInset = UIEdgeInsets(top: 0, left: 10, bottom: 0, right: 0)
        layout.minimumLineSpacing = 20
        return layout
    }()

    private func configureView(){
        collection.viewModel = viewModel
    }
    private func setupView(){
        contentView.addSubview(collection)
        var collectionconstraints = [NSLayoutConstraint]()
        collectionconstraints.append(contentsOf: [
            collection.topAnchor.constraint(equalTo: contentView.topAnchor),
            collection.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            collection.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            collection.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
        ])
       NSLayoutConstraint.activate(collectionconstraints)
        
        
    }
}
