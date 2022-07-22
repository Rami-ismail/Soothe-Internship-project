//
//  UpcomingAppointmentsCollectionViewCell.swift
//  Soothe
//
//  Created by MyMac on 13/07/2022.
//

import UIKit

class UpcomingAppointmentsCollectionViewCell: UICollectionViewCell {
    static let reuseIdentifier = "Collection cell"
    var viewModel: AppointmentViewModel! {
        didSet {
            configureView()
        }
    }
    private lazy var appointmentView : AppointmentView = {
        var view = AppointmentView()
        view.frame = contentView.bounds
        return view
    }()
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupView(){
        contentView.addSubview(appointmentView)
    }
    private func configureView(){
        appointmentView.viewModel = viewModel
    }
}
