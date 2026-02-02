# GitHub Copilot Instructions - AVICENNA DB (AVCNDB)

## Project Overview

**AVCNDB (AVICENNA Database)** is a WPF pharmaceutical database application for healthcare professionals. Built with .NET 8.0 and Material Design, it manages medications, active substances (DCI), laboratories, drug interactions, and related data.

**Target Users:** Pharmacists, physicians, stock managers

---

## Technology Stack

| Category | Technology | Version |
|----------|------------|---------|
| **Framework** | WPF (.NET 8) | 8.0 |
| **Language** | C# | 12.0 |
| **MVVM** | CommunityToolkit.Mvvm | 8.3.2 |
| **UI** | MaterialDesignThemes | 5.0.0 |
| **Database** | MySQL/MariaDB (Pomelo.EntityFrameworkCore.MySql) | 8.0.2 |
| **Excel** | ClosedXML | 0.102.3 |
| **PDF** | QuestPDF | 2024.10.2 |
| **Logging** | Serilog | 4.0.2 |
| **Testing** | xUnit + Moq | Latest |

---

## Architecture

### Folder Structure

```
AVCNDB.WPF/
├── Controls/           # Custom WPF controls (CharTextBox, DecimalTextBox, AutoSuggestTextBox)
├── Converters/         # IValueConverter implementations for XAML bindings
├── Contracts/Services/ # Service interfaces (INavigationService, IDialogService, etc.)
├── DAL/                # Data Access Layer (AppDbContext, Entity Framework Core)
├── Helpers/            # Utility classes (Extensions, PasswordBoxHelper)
├── Models/             # Entity classes (24 database models)
├── Properties/         # Settings and configuration
├── Services/           # Service implementations
├── Styles/             # XAML ResourceDictionaries (Colors, DataGrid, Button, Input, Text)
├── ViewModels/         # ViewModels (MVVM pattern)
└── Views/              # XAML views with code-behind
```

### Data Model (24 Entities)

| Category | Entities |
|----------|----------|
| **Medications** | `Medic`, `Specmedic`, `Specialites` |
| **Composition** | `Dci`, `Families`, `Formes`, `Voies`, `Presents`, `Poso` |
| **Drug Safety** | `Interact`, `Cilib`, `Cilist`, `Citypes`, `Catveic` |
| **Classification** | `Cim10` |
| **Geography** | `Gouvern`, `Localites` |
| **Healthcare Pros** | `Labos`, `Biologists`, `Dentists`, `Drugstores`, `Radiologues`, `Associates` |
| **Stock** | `Stock` |

All entities implement `ITrackable`:
```csharp
public interface ITrackable
{
    int recordid { get; set; }       // Primary key (auto-increment)
    DateTime? addedat { get; set; }  // Creation date
    DateTime? updatedat { get; set; } // Modification date
}
```

---

## Naming Conventions

| Type | Pattern | Example |
|------|---------|---------|
| **ViewModels** | `{Feature}ViewModel.cs` | `MedicListViewModel.cs` |
| **Views** | `{Feature}View.xaml` | `MedicListView.xaml` |
| **Models** | Singular, matching DB table | `Medic.cs`, `Families.cs` |
| **Services** | `{Feature}Service.cs` | `StockService.cs` |
| **Interfaces** | `I{Feature}Service.cs` | `INavigationService.cs` |

---

## MVVM Patterns

### ViewModel Implementation
```csharp
public partial class ExampleViewModel : ViewModelBase
{
    [ObservableProperty]
    private string _searchText = string.Empty;

    [ObservableProperty]
    private ObservableCollection<Medic> _items = new();

    [RelayCommand]
    private async Task LoadDataAsync()
    {
        // Async database operation
    }

    [RelayCommand]
    private void Search()
    {
        // Filter logic
    }
}
```

### Key Services
- `INavigationService` - View navigation
- `IDialogService` - Dialogs and confirmations
- `Repository<T>` - Generic CRUD operations
- `IExcelService` - Excel import/export
- `IPdfService` - PDF report generation
- `IStockService` - Stock alerts and management

---

## Code Style Guidelines

### C# Conventions
- Use C# 12 features (primary constructors, collection expressions)
- Prefer `async/await` for all database operations
- Use dependency injection via constructor
- Keep methods focused and under 30 lines
- Use expression-bodied members when appropriate

### XAML Conventions
- Use styles from `Styles/` folder
- Follow Material Design guidelines
- Use `MaterialDesignThemes` controls
- Support both light and dark themes
- Use `x:Name` sparingly; prefer data binding

### Comments
- Code identifiers: English
- Comments: French or English (bilingual codebase)
- UI labels: French

---

## Database Access

### Connection
- Local: `Server=127.0.0.1;Port=50000;Database=MEDICDB`
- Uses Entity Framework Core with Pomelo MySQL provider

### Repository Pattern
```csharp
// Generic repository for CRUD
public class Repository<T> where T : class, ITrackable
{
    Task<List<T>> GetAllAsync();
    Task<T?> GetByIdAsync(int id);
    Task<int> AddAsync(T entity);
    Task<int> UpdateAsync(T entity);
    Task<int> DeleteAsync(int id);
}
```

### Timestamp Handling
- `addedat` is set automatically on creation
- `updatedat` is updated automatically on modification
- Handled in `AppDbContext.SaveChanges()` override

---

## Features & Requirements

### Core Features (Implemented)
- ✅ CRUD for all 24 entities
- ✅ Advanced search and multi-criteria filtering
- ✅ Pagination in DataGrids
- ✅ Excel export (ClosedXML)
- ✅ PDF generation (QuestPDF)
- ✅ Drug interaction analysis
- ✅ Stock alerts (low stock, expiry)
- ✅ Light/Dark theme support

### Functional Requirements
| ID | Requirement | Priority |
|----|-------------|----------|
| BF01 | Medication CRUD + search by name, DCI, barcode | High |
| BF02 | DCI management with medication associations | High |
| BF03 | Drug interaction alerts with severity levels | High |
| BF04 | PDF reports (list, detail card, interactions, stock) | Medium |
| BF05 | Stock alerts with configurable thresholds | High |
| BF06 | Excel import with validation and error reporting | Medium |
| BF07 | Data normalization (uppercase, trim, duplicates) | Medium |

### Non-Functional Requirements
| ID | Requirement |
|----|-------------|
| BNF01 | Load < 2s for 10,000 records |
| BNF02 | 99%+ availability |
| BNF03 | Secure database connection |
| BNF04 | Test coverage > 70% |
| BNF05 | Windows 10/11 (x64) compatibility |

---

## Common Development Tasks

### Adding a New Entity
1. Create model in `Models/` implementing `ITrackable`
2. Add `DbSet<T>` in `AppDbContext`
3. Create ViewModel in `ViewModels/` inheriting `ViewModelBase`
4. Create View in `Views/`
5. Register navigation in `NavigationService`
6. Add tests in `AVCNDB.WPF.Tests`

### Adding a New Service
1. Create interface in `Contracts/Services/`
2. Create implementation in `Services/`
3. Register in DI container (`App.xaml.cs`)
4. Inject via constructor in ViewModels

### Adding a New View
1. Create `{Feature}View.xaml` with proper DataContext binding
2. Create `{Feature}ViewModel.cs` with commands and properties
3. Use existing styles from `Styles/` folder
4. Register route in navigation service

---

## Testing

- Test project: `AVCNDB.WPF.Tests`
- Framework: xUnit
- Mocking: Moq
- Structure mirrors main project

### Test Categories
```
AVCNDB.WPF.Tests/
├── Converters/    # Value converter tests
├── Helpers/       # Utility class tests
├── Models/        # Model validation tests
├── Services/      # Service logic tests
└── ViewModels/    # ViewModel command tests
```

---

## Docker Setup

Database runs in Docker:
```bash
# Start database
docker compose up -d

# Access phpMyAdmin
http://localhost:8080
```

Credentials: `medwin` / `medwin2022`

---

## Quick Reference

### Key Files
- `App.xaml.cs` - DI configuration, startup
- `MainWindow.xaml` - Shell with navigation
- `AppDbContext.cs` - EF Core context with all DbSets
- `ViewModelBase.cs` - Base class for all ViewModels
- `appsettings.json` - Connection strings and app settings

### Important Patterns
- Use `[ObservableProperty]` instead of manual INotifyPropertyChanged
- Use `[RelayCommand]` instead of ICommand implementations
- Always use `async` for database operations
- Validate data before saving (use `ValidationService`)
- Check for duplicates before insert (use `ValidationService.CheckUnique`)
