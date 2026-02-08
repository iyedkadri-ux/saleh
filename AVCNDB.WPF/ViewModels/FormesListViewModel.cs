using System.Collections.ObjectModel;
using AVCNDB.WPF.Contracts.Services;
using AVCNDB.WPF.Models;
using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;

namespace AVCNDB.WPF.ViewModels;

/// <summary>
/// ViewModel pour la liste des Formes pharmaceutiques
/// </summary>
public partial class FormesListViewModel : ViewModelBase
{
    private readonly IRepository<Formes> _repository;
    private readonly IDialogService _dialogService;

    [ObservableProperty]
    private ObservableCollection<Formes> _formes = new();

    [ObservableProperty]
    private Formes? _selectedForme;

    [ObservableProperty]
    private string _searchText = string.Empty;

    public FormesListViewModel(
        IRepository<Formes> repository,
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
                : await _repository.FindAsync(f => f.itemname.Contains(SearchText));

            Formes = new ObservableCollection<Formes>(items.OrderBy(f => f.itemname));
        }, "Chargement des formes...");
    }

    [RelayCommand]
    private async Task RefreshAsync() => await LoadDataAsync();

    [RelayCommand]
    private async Task DeleteAsync()
    {
        if (SelectedForme is null) return;

        var confirm = await _dialogService.ShowConfirmAsync(
            "Confirmer",
            $"Supprimer la forme '{SelectedForme.itemname}' ?");

        if (!confirm) return;

        await ExecuteAsync(async () =>
        {
            await _repository.DeleteAsync(SelectedForme);
            await LoadDataAsync();
        }, "Suppression...");
    }
}
