//
//  UpcomingAppointmentTableViewCell.swift
//  Soothe
//
//  Created by MyMac on 13/07/2022.
//

import UIKit

class UpcomingAppointmentTableViewCell: UITableViewCell {
    var viewModel: AppointmentViewModel!{
        didSet{
            configureView()
        }
    }
    private lazy var appointmentView : AppointmentView = {
          var view = AppointmentView()
          view.translatesAutoresizingMaskIntoConstraints = false
          return view
       }()
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupView()
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    static var reuseIdentifier : String = "UpcomingTableCell"
    private func setupView(){
            contentView.addSubview(appointmentView)
        var appointmentViewconstraints = [NSLayoutConstraint]()
        appointmentViewconstraints.append(contentsOf: [
            appointmentView.topAnchor.constraint(equalTo: contentView.topAnchor,constant: 10),
            appointmentView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor,constant: 20),
            appointmentView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor,constant: -20),
            appointmentView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor)
            ])
        NSLayoutConstraint.activate(appointmentViewconstraints)
        }
    private func configureView(){
        appointmentView.viewModel = viewModel
    }
}
