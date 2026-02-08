using System.Globalization;
using System.IO;
using System.Windows;
using AVCNDB.WPF.DAL;
using AVCNDB.WPF.Services;
using AVCNDB.WPF.Contracts.Services;
using AVCNDB.WPF.Models;
using AVCNDB.WPF.ViewModels;
using AVCNDB.WPF.Views;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.Hosting;
using Serilog;

namespace AVCNDB.WPF;

/// <summary>
/// Application principale AVCNDB WPF
/// </summary>
public partial class App : Application
{
    private readonly IHost _host;

    public static IServiceProvider Services { get; private set; } = null!;

    public App()
    {
        // Configuration de la culture par défaut (séparateur décimal = point)
        SetDefaultCulture();

        // Configuration de Serilog
        Log.Logger = new LoggerConfiguration()
            .MinimumLevel.Information()
            .WriteTo.Console()
            .WriteTo.File("logs/avcndb-.log", rollingInterval: RollingInterval.Day)
            .CreateLogger();

        // Configuration de l'hôte avec DI
        _host = Host.CreateDefaultBuilder()
            .ConfigureAppConfiguration((context, config) =>
            {
                config.SetBasePath(AppContext.BaseDirectory);
                config.AddJsonFile("appsettings.json", optional: false, reloadOnChange: true);
            })
            .ConfigureServices((context, services) =>
            {
                ConfigureServices(context.Configuration, services);
            })
            .Build();

        Services = _host.Services;
    }

    private void ConfigureServices(IConfiguration configuration, IServiceCollection services)
    {
        // ============================================
        // CONFIGURATION
        // ============================================
        services.AddSingleton(configuration);

        // ============================================
        // LOGGING (Serilog)
        // ============================================
        services.AddLogging(loggingBuilder =>
        {
            loggingBuilder.AddSerilog(dispose: true);
        });

        // ============================================
        // DATABASE CONTEXT
        // ============================================
        var connectionString = configuration.GetConnectionString("DefaultConnection");
        var serverVersion = new MySqlServerVersion(new Version(8, 0, 0));
        
        // Use DbContextFactory for thread-safe DbContext creation
        services.AddDbContextFactory<AppDbContext>(options =>
            options.UseMySql(connectionString, serverVersion));
        
        // Also register DbContext for cases where scoped access is needed
        services.AddDbContext<AppDbContext>(options =>
            options.UseMySql(connectionString, serverVersion), 
            ServiceLifetime.Transient);

        // ============================================
        // REPOSITORIES
        // ============================================
        services.AddTransient<IRepository<Medic>, MedicRepository>();
        services.AddTransient<IRepository<Dci>, Repository<Dci>>();
        services.AddTransient<IRepository<Labos>, Repository<Labos>>();
        services.AddTransient<IRepository<Families>, Repository<Families>>();
        services.AddTransient<IRepository<Interact>, Repository<Interact>>();
        services.AddTransient<IRepository<Stock>, Repository<Stock>>();
        services.AddTransient<IRepository<Formes>, Repository<Formes>>();
        services.AddTransient<IRepository<Voies>, Repository<Voies>>();
        services.AddTransient<IRepository<Presents>, Repository<Presents>>();

        // ============================================
        // SERVICES
        // ============================================
        services.AddSingleton<INavigationService, NavigationService>();
        services.AddSingleton<IDialogService, DialogService>();
        services.AddSingleton<IThemeService, ThemeService>();
        services.AddSingleton<IValidationService, ValidationService>();
        services.AddTransient<IExcelService, ExcelService>();
        services.AddTransient<IPdfService, PdfService>();
        services.AddTransient<IStockService, StockService>();

        // ============================================
        // VIEWMODELS
        // ============================================
        services.AddTransient<MainViewModel>();
        services.AddTransient<HomeViewModel>();
        services.AddTransient<DciListViewModel>();
        services.AddTransient<FamiliesListViewModel>();
        services.AddTransient<LabosListViewModel>();
        services.AddTransient<MedicListViewModel>();
        services.AddTransient<MedicDetailViewModel>();
        services.AddTransient<MedicEditViewModel>();
        services.AddTransient<InteractionsViewModel>();
        services.AddTransient<StockViewModel>();
        services.AddTransient<SettingsViewModel>();
        services.AddTransient<DatabaseViewModel>();
        services.AddTransient<FormesListViewModel>();
        services.AddTransient<VoiesListViewModel>();

        // ============================================
        // VIEWS
        // ============================================
        services.AddTransient<MainWindow>();
        services.AddTransient<HomeView>();
        services.AddTransient<DciListView>();
        services.AddTransient<FamiliesListView>();
        services.AddTransient<LabosListView>();
        services.AddTransient<MedicListView>();
        services.AddTransient<MedicDetailView>();
        services.AddTransient<MedicEditView>();
        services.AddTransient<InteractionsView>();
        services.AddTransient<StockView>();
        services.AddTransient<SettingsView>();
        services.AddTransient<DatabaseView>();
        services.AddTransient<FormesListView>();
        services.AddTransient<VoiesListView>();
        services.AddTransient<LibraryView>();
        services.AddTransient<MovementsView>();
        services.AddTransient<ToolsView>();
    }

    private void SetDefaultCulture()
    {
        var culture = new CultureInfo("en-US");
        CultureInfo.DefaultThreadCurrentCulture = culture;
        CultureInfo.DefaultThreadCurrentUICulture = culture;
    }

    protected override async void OnStartup(StartupEventArgs e)
    {
        // Add global exception handlers
        DispatcherUnhandledException += App_DispatcherUnhandledException;
        AppDomain.CurrentDomain.UnhandledException += CurrentDomain_UnhandledException;
        TaskScheduler.UnobservedTaskException += TaskScheduler_UnobservedTaskException;

        await _host.StartAsync();
        
        Log.Information("Application AVCNDB démarrée");

        // Initialize database (create tables if not exist)
        await InitializeDatabaseAsync();

        var mainWindow = Services.GetRequiredService<MainWindow>();
        mainWindow.Show();

        base.OnStartup(e);
    }

    private static bool _isHandlingException = false;

    private void App_DispatcherUnhandledException(object sender, System.Windows.Threading.DispatcherUnhandledExceptionEventArgs e)
    {
        if (_isHandlingException) 
        {
            e.Handled = true;
            return;
        }
        
        _isHandlingException = true;
        Log.Error(e.Exception, "Unhandled Dispatcher Exception: {Message}", e.Exception.Message);
        
        // Write to file directly to ensure we capture the error
        try
        {
            var errorFile = Path.Combine(AppContext.BaseDirectory, "logs", "crash_error.txt");
            File.WriteAllText(errorFile, $"{DateTime.Now}: {e.Exception}\n\n{e.Exception.StackTrace}");
        }
        catch { }
        
        e.Handled = true; // Prevent app from crashing
        _isHandlingException = false;
    }

    private void CurrentDomain_UnhandledException(object sender, UnhandledExceptionEventArgs e)
    {
        var exception = e.ExceptionObject as Exception;
        Log.Fatal(exception, "Unhandled Domain Exception: {Message}", exception?.Message);
    }

    private void TaskScheduler_UnobservedTaskException(object? sender, UnobservedTaskExceptionEventArgs e)
    {
        Log.Error(e.Exception, "Unobserved Task Exception: {Message}", e.Exception.Message);
        e.SetObserved(); // Prevent app from crashing
    }

    private async Task InitializeDatabaseAsync()
    {
        try
        {
            using var scope = Services.CreateScope();
            var dbContext = scope.ServiceProvider.GetRequiredService<AppDbContext>();
            
            Log.Information("Initialisation de la base de données...");
            
            // Create database and tables if they don't exist
            await dbContext.Database.EnsureCreatedAsync();
            
            Log.Information("Base de données initialisée avec succès");
        }
        catch (Exception ex)
        {
            Log.Error(ex, "Erreur lors de l'initialisation de la base de données");
        }
    }

    protected override async void OnExit(ExitEventArgs e)
    {
        Log.Information("Application AVCNDB fermée");
        Log.CloseAndFlush();

        await _host.StopAsync();
        _host.Dispose();

        base.OnExit(e);
    }

    /// <summary>
    /// Résout un service depuis le conteneur DI
    /// </summary>
    public static T GetService<T>() where T : class
    {
        return Services.GetRequiredService<T>();
    }
}
