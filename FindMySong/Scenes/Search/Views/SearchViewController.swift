import UIKit

class SearchViewController: UIViewController {
    
    // MARK: - Properties
    
    private let viewModel = SearchViewModel()
    
    private var data: [MusicCellViewModel] = []
    
    // MARK: - Computed Properties
    
    private let titleLabel: UILabel = {
        let titleLabel = UILabel()
        
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        
        let fullTitle = "find my Song"
        titleLabel.textAlignment = .left
        
        let attributedText = NSMutableAttributedString(
            string: fullTitle,
            attributes: [.font: UIFont.systemFont(ofSize: 32, weight: .regular)]
        )
        if let range = fullTitle.range(of: "Song") {
            let nsRange = NSRange(range, in: fullTitle)
            attributedText.addAttribute(.font, value: UIFont.systemFont(ofSize: 32, weight: .bold), range: nsRange)
        }
        titleLabel.attributedText = attributedText
        
        return titleLabel
    }()
    
    private let searchBar: UISearchBar = {
        let searchBar = UISearchBar()
        searchBar.placeholder = "Find your favorite song, band or album"
        searchBar.searchBarStyle = .minimal
        searchBar.backgroundImage = UIImage()
        searchBar.translatesAutoresizingMaskIntoConstraints = false
        
        //Do contrário, o ícone era criado, mas não adicionado a rightView
        DispatchQueue.main.async {
            let textField = searchBar.searchTextField
            
            textField.translatesAutoresizingMaskIntoConstraints = false
            
            //Para remover o excesso de espaçamento nas laterais da searchbar
            NSLayoutConstraint.activate([
                textField.leadingAnchor.constraint(equalTo: searchBar.leadingAnchor),
                textField.trailingAnchor.constraint(equalTo: searchBar.trailingAnchor),
            ])
            
            let microphoneIcon = UIButton(type: .system)
            microphoneIcon.setImage(UIImage(systemName: "mic.fill"), for: .normal)
            microphoneIcon.tintColor = .gray
            microphoneIcon.frame = CGRect(x: 0, y: 0, width: 24, height: 24)
            microphoneIcon.contentMode = .scaleAspectFit
            textField.rightView = microphoneIcon
            textField.rightViewMode = .always
        }
        return searchBar
    }()
    
    private let segmentedControl: UISegmentedControl = {
        let items = ["Band", "Song", "Album"]
        let segmentedControl = UISegmentedControl(items: items)
        
        segmentedControl.selectedSegmentIndex = 1
        segmentedControl.translatesAutoresizingMaskIntoConstraints = false
        
        return segmentedControl
    }()
    
    private let emptyIcon: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(systemName: "square.dashed")
        
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        
        let red: CGFloat = 120 / 255.0
        let green: CGFloat = 120 / 255.0
        let blue: CGFloat = 128 / 255.0
        let alpha: CGFloat = 31 / 255.0
        
        imageView.tintColor = UIColor(red: red, green: green, blue: blue, alpha: alpha)
        
        return imageView
    }()
    
    private let emptyListMessage: UILabel = {
        let label = UILabel()
        label.text = "Nothing here. Try searching for a song."
        
        label.font = .systemFont(ofSize: 17, weight: .semibold)
        label.textAlignment = .center
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        
        let red: CGFloat = 60 / 255.0
        let green: CGFloat = 60 / 255.0
        let blue: CGFloat = 67 / 255.0
        let alpha: CGFloat = 0.3
        
        label.textColor = UIColor(red: red, green: green, blue: blue, alpha: alpha)
        
        return label
    }()
    
    private let loadingView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .systemBackground
        view.isHidden = true
        return view
    }()
    
    private let spinner: UIActivityIndicatorView = {
        let spinner = UIActivityIndicatorView(style: .large)
        spinner.translatesAutoresizingMaskIntoConstraints = false
        spinner.hidesWhenStopped = true
        return spinner
    }()
    
    private let loadingLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Searching ..."
        label.font = .systemFont(ofSize: 17, weight: .regular)
        label.textColor = .gray
        return label
    }()
    
    private let emptyStateView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .systemBackground
        view.isHidden = false
        
        return view
    }()
    
    private let tableView: UITableView = {
        let tableView = UITableView()
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.isHidden = true
        return tableView
    }()
    
    
    //MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        searchBar.delegate = self
        segmentedControl.addTarget(self, action: #selector(onSearchTypeChange), for: .valueChanged)
        
        tableView.dataSource = self
        tableView.delegate = self
        tableView.register(MusicCell.self, forCellReuseIdentifier: "MusicCell")
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 200
        
        navigationItem.backButtonTitle = "Search"
        
        view.backgroundColor = .systemBackground
        
        // MARK: Main Stack View Setup
        let mainStackView = UIStackView()
        mainStackView.axis = .vertical
        mainStackView.spacing = 0
        mainStackView.alignment = .fill
        mainStackView.distribution = .fill
        mainStackView.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(mainStackView)
        
        NSLayoutConstraint.activate([
            mainStackView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 32),
            mainStackView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -32),
            mainStackView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            mainStackView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
        ])
        
        //MARK: TitleView
        let titleView = UIView()
        
        mainStackView.addArrangedSubview(titleView)
        
        NSLayoutConstraint.activate([
            titleView.topAnchor.constraint(equalTo: mainStackView.topAnchor),
            titleView.heightAnchor.constraint(equalToConstant: 32)
        ])
        
        titleView.addSubview(titleLabel)
        
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: titleView.topAnchor),
            titleLabel.bottomAnchor.constraint(equalTo: titleView.bottomAnchor),
            titleLabel.leadingAnchor.constraint(equalTo: mainStackView.leadingAnchor),
            titleLabel.trailingAnchor.constraint(equalTo: mainStackView.trailingAnchor)
        ])
        
        //MARK: SearchbarView
        let searchBarView = UIView()
        
        searchBarView.addSubview(searchBar)
        
        mainStackView.addArrangedSubview(searchBarView)
        
        NSLayoutConstraint.activate([
            searchBar.topAnchor.constraint(equalTo: titleView.bottomAnchor, constant: 32),
            searchBar.bottomAnchor.constraint(equalTo: searchBarView.bottomAnchor),
            searchBar.leadingAnchor.constraint(equalTo: mainStackView.leadingAnchor),
            searchBar.trailingAnchor.constraint(equalTo: mainStackView.trailingAnchor)
        ])
        
        
        //MARK: SegmentedControlView
        let segmentedControlView = UIView()
        
        segmentedControlView.addSubview(segmentedControl)
        
        mainStackView.addArrangedSubview(segmentedControlView)
        
        NSLayoutConstraint.activate([
            segmentedControl.topAnchor.constraint(equalTo: searchBarView.bottomAnchor, constant: -8),
            segmentedControl.bottomAnchor.constraint(equalTo: segmentedControlView.bottomAnchor),
            segmentedControl.leadingAnchor.constraint(equalTo: mainStackView.leadingAnchor),
            segmentedControl.trailingAnchor.constraint(equalTo: mainStackView.trailingAnchor)
        ])
        
        //MARK: Segmented ContentView
        let contentView = UIView()
        
        contentView.addSubview(emptyStateView)
        
        emptyStateView.addSubview(emptyIcon)
        emptyStateView.addSubview(emptyListMessage)
        
        contentView.addSubview(loadingView)
        
        loadingView.addSubview(spinner)
        loadingView.addSubview(loadingLabel)
        
        contentView.addSubview(tableView)
        
        mainStackView.addArrangedSubview(contentView)
        
        NSLayoutConstraint.activate([
            contentView.bottomAnchor.constraint(equalTo: mainStackView.bottomAnchor),
            
            emptyStateView.topAnchor.constraint(equalTo: contentView.topAnchor),
            emptyStateView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            emptyStateView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            emptyStateView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            
            emptyIcon.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 160),
            emptyIcon.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            emptyIcon.heightAnchor.constraint(equalToConstant: 100),
            emptyIcon.widthAnchor.constraint(equalToConstant: 100),
            
            emptyListMessage.topAnchor.constraint(equalTo: emptyIcon.bottomAnchor, constant: 16),
            emptyListMessage.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            emptyListMessage.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            
            loadingView.topAnchor.constraint(equalTo: contentView.topAnchor),
            loadingView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            loadingView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            loadingView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            
            spinner.centerYAnchor.constraint(equalTo: loadingView.centerYAnchor),
            spinner.centerXAnchor.constraint(equalTo: loadingView.centerXAnchor, constant: -40),
            loadingLabel.centerYAnchor.constraint(equalTo: loadingView.centerYAnchor),
            loadingLabel.leadingAnchor.constraint(equalTo: spinner.trailingAnchor, constant: 12),
            
            tableView.topAnchor.constraint(equalTo: contentView.topAnchor),
            tableView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            tableView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor)
        ])
        
        bindWithViewModel()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: false)
    }
    
    //MARK: - ViewModelBind
    
    private func bindWithViewModel() {
        viewModel.showLoading = { [weak self] showLoading in
            DispatchQueue.main.async {
                self?.showLoading(showLoading)
            }
        }
        
        viewModel.showEmptyState = { [weak self] showEmptyState in
            DispatchQueue.main.async {
                self?.showEmptyState(showEmptyState)
            }
        }
        
        viewModel.onDataUpdate = { [weak self] cellViewModels in
            DispatchQueue.main.async {
                self?.data = cellViewModels
                self?.tableView.isHidden = cellViewModels.isEmpty
                self?.tableView.reloadData()
            }
        }
        
        viewModel.onSearchTypeChanged = { [weak self] selectedIndex in
            DispatchQueue.main.async {
                switch selectedIndex {
                case 0:
                    self?.emptyListMessage.text = "Nothing here. Try searching for a band."
                case 1:
                    self?.emptyListMessage.text = "Nothing here. Try searching for a song."
                case 2:
                    self?.emptyListMessage.text = "Nothing here. Try searching for an album."
                default:
                    self?.emptyListMessage.text = "Nothing here. Try searching."
                }
            }
        }
        
        viewModel.onItemSelected = {[weak self] item in
            let searchDetailsVC = SearchDetailsViewController()
            searchDetailsVC.hidesBottomBarWhenPushed = true
            searchDetailsVC.viewModel = SearchDetailsViewModel(item: item)
            self?.navigationController?.pushViewController(searchDetailsVC, animated: true)
        }
    }
    
    // MARK: - State Handling
    private func showLoading(_ show: Bool) {
        loadingView.isHidden = !show
        show ? spinner.startAnimating() : spinner.stopAnimating()
    }
    
    private func showEmptyState(_ show: Bool) {
        emptyStateView.isHidden = !show
    }
    
    // MARK: - Actions
    @objc private func onSearchTypeChange(_ sender: UISegmentedControl){
        viewModel.onSearchTypeChange(sender.selectedSegmentIndex)
        
        if let searchText = searchBar.text {
            viewModel.onSearchTextChange(searchText)
        }
    }
}

// MARK: - UISearchBarDelegate

extension SearchViewController: UISearchBarDelegate {
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String){
        viewModel.onSearchTextChange(searchText)
    }
}

// MARK: - UITableView DataSource & Delegate
extension SearchViewController: UITableViewDataSource, UITableViewDelegate {
    
    //MARK: Datasource
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return data.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let viewModel = data[indexPath.row]
        let cell = tableView.dequeueReusableCell(withIdentifier: "MusicCell", for: indexPath) as! MusicCell
        
        cell.titleLabel.text = viewModel.title
        cell.subtitleLabel.text = viewModel.subtitle
        cell.setImage(from: viewModel.imageURL)
        
        return cell
    }
    
    //MARK: Delegate
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        viewModel.selectItem(at: indexPath.row)
    }
}
