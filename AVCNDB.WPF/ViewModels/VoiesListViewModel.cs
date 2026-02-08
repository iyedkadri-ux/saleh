using System.Collections.ObjectModel;
using AVCNDB.WPF.Contracts.Services;
using AVCNDB.WPF.Models;
using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;

namespace AVCNDB.WPF.ViewModels;

/// <summary>
/// ViewModel pour la liste des Voies d'administration
/// </summary>
public partial class VoiesListViewModel : ViewModelBase
{
    private readonly IRepository<Voies> _repository;
    private readonly IDialogService _dialogService;

    [ObservableProperty]
    private ObservableCollection<Voies> _voies = new();

    [ObservableProperty]
    private Voies? _selectedVoie;

    [ObservableProperty]
    private string _searchText = string.Empty;

    public VoiesListViewModel(
        IRepository<Voies> repository,
        IDialogService dialogService)
    {
        _repository = repository;
        _dialogService = dialogService;

        _ = LoadDataAsync();
    }

    partial void OnSearchTextChanged(string value)
    {
        _ = LoadDataAsync();
    }

    private async Task LoadDataAsync()
    {
        await ExecuteAsync(async () =>
        {
            var items = string.IsNullOrWhiteSpace(SearchText)
                ? await _repository.GetAllAsync()
                : await _repository.FindAsync(v => v.itemname.Contains(SearchText));

            Voies = new ObservableCollection<Voies>(items.OrderBy(v => v.itemname));
        }, "Chargement des voies...");
    }

    [RelayCommand]
    private async Task RefreshAsync() => await LoadDataAsync();

    [RelayCommand]
    private async Task DeleteAsync()
    {
        if (SelectedVoie is null) return;

        var confirm = await _dialogService.ShowConfirmAsync(
            "Confirmer",
            $"Supprimer la voie '{SelectedVoie.itemname}' ?");

        if (!confirm) return;

        await ExecuteAsync(async () =>
        {
            await _repository.DeleteAsync(SelectedVoie);
            await LoadDataAsync();
        }, "Suppression...");
    }
}
