//
//  ViewController.swift
//  Soothe
//
//  Created by MyMac on 28/06/2022.
//

import UIKit
import Combine
class HomeViewController: UIViewController {
    @Published var viewModel: HomeViewModel
    init(viewModel:HomeViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
        self.title = NSLocalizedString("TabBar_HomeTab_Name", comment: "")
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    var observer : [AnyCancellable] = []
    private lazy var UpcomingSectionHeaderLabel : UILabel = {
        var lbl = UILabel()
        lbl.textAlignment = .left
        lbl.contentMode = .scaleToFill
        lbl.preferredMaxLayoutWidth = 200
        lbl.font = UIFont.boldSystemFont(ofSize: 30)
        lbl.text = NSLocalizedString("ViewController_UpcomingSectionHeaderLabel", comment: "")
        return lbl
    }()
    private lazy var CompletedSectionHeaderLabel : UILabel = {
        var lbl = UILabel()
        lbl.textAlignment = .left
        lbl.contentMode = .scaleToFill
        lbl.preferredMaxLayoutWidth = 200
        lbl.font = UIFont.boldSystemFont(ofSize: 30)
        lbl.text = NSLocalizedString("ViewController_CompletedSectionHeaderLabel", comment: "")
        return lbl
    }()
    
    private lazy var tableview : UITableView = {
        let table = UITableView(frame:.zero ,style: .grouped )
        table.register(CollectionTableViewCell.self, forCellReuseIdentifier: CollectionTableViewCell.reuseIdentifier)
        table.register(PastAppointmentTableViewCell.self, forCellReuseIdentifier: PastAppointmentTableViewCell.reuseIdentifier)
        table.register(UpcomingAppointmentTableViewCell.self,forCellReuseIdentifier: UpcomingAppointmentTableViewCell.reuseIdentifier)
        table.register(PlaceholderViewTableCell.self,forCellReuseIdentifier: PlaceholderViewTableCell.reuseIdentifier)
        table.dataSource = self
        table.delegate = self 
        table.frame = view.bounds
        table.showsVerticalScrollIndicator = false
        table.isHidden = true
        table.backgroundColor = .white
        table.translatesAutoresizingMaskIntoConstraints = false
        table.sectionFooterHeight = 5
        return table
    }()
    private lazy var placeholderview : PlaceHolderView = {
        var placeholder = PlaceHolderView()
        placeholder.viewModel = viewModel.placeholderviewmodel
        placeholder.viewModel.$ishidden.sink { [weak self] value in
            self?.tableview.isHidden = !value
        }.store(in: &observer)
        placeholder.translatesAutoresizingMaskIntoConstraints = false
        return placeholder
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        view.addSubview(tableview)
        view.addSubview(placeholderview)
        viewModel.generateViewmodelsFromModels()
        setupViews()
    }
    private func setupViews() {
        var tableconstraints = [NSLayoutConstraint]()
        tableconstraints.append(contentsOf: [
            tableview.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableview.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor,constant: 10),
            tableview.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            tableview.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor,constant:-10),
        ])
        NSLayoutConstraint.activate(tableconstraints)
        var placeholderconstraints = [NSLayoutConstraint]()
        placeholderconstraints.append(contentsOf: [
            placeholderview.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            placeholderview.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            placeholderview.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            placeholderview.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor),
        ])
        NSLayoutConstraint.activate(placeholderconstraints)
    }
}

extension HomeViewController :UITableViewDataSource, UITableViewDelegate {
    func numberOfSections(in tableView: UITableView) -> Int {        
        return viewModel.viewModels.count
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        switch viewModel.viewModels[section] {
        case .pastAppointementTableCellViewModel(let viewmodels) : return viewmodels.count
        case .collectionViewModel(_) : return 1
        case .upcomingAppointmentTableCellViewModel(let viewmodels) : return viewmodels.count
        case .placeholder(_) : return 1
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch viewModel.viewModels[indexPath.section] {
        case .pastAppointementTableCellViewModel(let viewmodels) :
            let viewmodel = viewmodels[indexPath.row]
            let cell = tableview.dequeueReusableCell(withIdentifier: PastAppointmentTableViewCell.reuseIdentifier, for: indexPath) as! PastAppointmentTableViewCell
            cell.viewModel = viewmodel
            return cell
        case .collectionViewModel(let viewmodels) :
            let cell = tableview.dequeueReusableCell(withIdentifier: CollectionTableViewCell.reuseIdentifier, for: indexPath) as! CollectionTableViewCell
            cell.viewModel = viewmodels
            return cell
        case .upcomingAppointmentTableCellViewModel(let viewmodels) :
            tableView.separatorStyle = .none
            let viewmodel = viewmodels[indexPath.row]
            let cell = tableview.dequeueReusableCell(withIdentifier: UpcomingAppointmentTableViewCell.reuseIdentifier, for: indexPath) as! UpcomingAppointmentTableViewCell
            cell.viewModel = viewmodel
            return cell
        case .placeholder(viewmodel: let viewmodel) :
            let cell = tableview.dequeueReusableCell(withIdentifier: PlaceholderViewTableCell.reuseIdentifier, for: indexPath) as! PlaceholderViewTableCell
            cell.viewModel = viewmodel
            return cell
        }
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        switch viewModel.viewModels[indexPath.section] {
        case .pastAppointementTableCellViewModel(_) : return 100
        case .collectionViewModel(_) : return 350
        case .upcomingAppointmentTableCellViewModel(_): return 350
        case .placeholder(_): return 270
        }
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        switch viewModel.viewModels[section] {
        case .pastAppointementTableCellViewModel(let viewmodels) :
            return  viewmodels.isEmpty ?  nil : CompletedSectionHeaderLabel
        case .collectionViewModel(let viewmodels) :
            return viewmodels.isEmpty ?  nil : UpcomingSectionHeaderLabel
        case .upcomingAppointmentTableCellViewModel(let viewmodels):
            return viewmodels.isEmpty ?  nil : UpcomingSectionHeaderLabel
        case .placeholder(_) :
            return UpcomingSectionHeaderLabel
        }
    }
}


