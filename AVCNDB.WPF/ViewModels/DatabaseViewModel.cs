using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using AVCNDB.WPF.Contracts.Services;
using AVCNDB.WPF.Models;

namespace AVCNDB.WPF.ViewModels;

/// <summary>
/// ViewModel pour la page Base de données
/// Gère les sous-ViewModels pour chaque table
/// </summary>
public partial class DatabaseViewModel : ViewModelBase
{
    private readonly INavigationService _navigationService;

    [ObservableProperty]
    private int _selectedTabIndex;

    [ObservableProperty]
    private MedicListViewModel _medicListViewModel;

    [ObservableProperty]
    private DciListViewModel _dciListViewModel;

    [ObservableProperty]
    private FamiliesListViewModel _familiesListViewModel;

    [ObservableProperty]
    private LabosListViewModel _labosListViewModel;

    [ObservableProperty]
    private FormesListViewModel _formesListViewModel;

    [ObservableProperty]
    private VoiesListViewModel _voiesListViewModel;

    [ObservableProperty]
    private InteractionsViewModel _interactionsViewModel;

    public DatabaseViewModel(
        MedicListViewModel medicListViewModel,
        DciListViewModel dciListViewModel,
        FamiliesListViewModel familiesListViewModel,
        LabosListViewModel labosListViewModel,
        FormesListViewModel formesListViewModel,
        VoiesListViewModel voiesListViewModel,
        InteractionsViewModel interactionsViewModel,
        INavigationService navigationService)
    {
        _navigationService = navigationService;
        
        // Initialize sub-ViewModels from DI
        MedicListViewModel = medicListViewModel;
        DciListViewModel = dciListViewModel;
        FamiliesListViewModel = familiesListViewModel;
        LabosListViewModel = labosListViewModel;
        FormesListViewModel = formesListViewModel;
        VoiesListViewModel = voiesListViewModel;
        InteractionsViewModel = interactionsViewModel;
    }

    /// <summary>
    /// Navigue vers un onglet spécifique
    /// </summary>
    [RelayCommand]
    private void NavigateToTab(int tabIndex)
    {
        SelectedTabIndex = tabIndex;
    }
}
