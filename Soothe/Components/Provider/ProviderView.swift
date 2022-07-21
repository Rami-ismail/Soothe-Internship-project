//
//  ProviderView.swift
//  Soothe
//
//  Created by MyMac on 29/06/2022.
//

import UIKit

class ProviderView: UIStackView {
    var viewModel: [ProviderViewModel]!
    {
        didSet {
            configureView()
        }
    }
    override init(frame: CGRect) {
        super.init(frame: frame)
        //setupViews()
    }
    
    required init(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func configureView(){
        for view in arrangedSubviews {
            removeArrangedSubview(view)
            view.removeFromSuperview()
        }
        viewModel.reversed().forEach { providerViewModel in
            let providerView = UIImageView()
            providerView.frame = CGRect(x:0,y:0,width: 40, height: 60)
            providerView.layer.masksToBounds = false
            providerView.layer.cornerRadius = providerView.frame.width/2
            providerView.clipsToBounds = true
            providerView.translatesAutoresizingMaskIntoConstraints = false
            providerView.widthAnchor.constraint(equalToConstant: 40).isActive = true
            providerView.image = UIImage(named: providerViewModel.profileimage)
            self.addArrangedSubview(providerView)
    }
}

}
