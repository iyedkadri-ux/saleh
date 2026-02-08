using AVCNDB.WPF.Services;
using AVCNDB.WPF.ViewModels;
using Microsoft.Extensions.DependencyInjection;

namespace AVCNDB.WPF.Tests.Services;

public class NavigationServiceTests
{
    private sealed class TestViewModelA : ViewModelBase
    {
        public int NavigatedToCount { get; private set; }
        public int NavigatedFromCount { get; private set; }
        public object? LastParameter { get; private set; }

        public override void OnNavigatedTo(object? parameter)
        {
            NavigatedToCount++;
            LastParameter = parameter;
        }

        public override void OnNavigatedFrom()
        {
            NavigatedFromCount++;
        }
    }

    private sealed class TestViewModelB : ViewModelBase
    {
        public int NavigatedToCount { get; private set; }
        public int NavigatedFromCount { get; private set; }
        public object? LastParameter { get; private set; }

        public override void OnNavigatedTo(object? parameter)
        {
            NavigatedToCount++;
            LastParameter = parameter;
        }

        public override void OnNavigatedFrom()
        {
            NavigatedFromCount++;
        }
    }

    [Fact]
    public void NavigateTo_Calls_ViewModelBase_OnNavigatedTo()
    {
        var services = new ServiceCollection();
        services.AddSingleton<TestViewModelA>();
        var provider = services.BuildServiceProvider();

        var navigationService = new NavigationService(provider);
        navigationService.NavigateTo<TestViewModelA>(123);

        var vm = provider.GetRequiredService<TestViewModelA>();
        vm.NavigatedToCount.Should().Be(1);
        vm.LastParameter.Should().Be(123);
    }

    [Fact]
    public void NavigateTo_And_GoBack_Call_OnNavigatedFrom_And_OnNavigatedTo()
    {
        var services = new ServiceCollection();
        services.AddSingleton<TestViewModelA>();
        services.AddSingleton<TestViewModelB>();
        var provider = services.BuildServiceProvider();

        var navigationService = new NavigationService(provider);

        navigationService.NavigateTo<TestViewModelA>(1);
        navigationService.NavigateTo<TestViewModelB>(2);

        var vmA = provider.GetRequiredService<TestViewModelA>();
        var vmB = provider.GetRequiredService<TestViewModelB>();

        vmA.NavigatedFromCount.Should().Be(1);
        vmB.NavigatedToCount.Should().Be(1);

        navigationService.GoBack().Should().BeTrue();

        vmB.NavigatedFromCount.Should().Be(1);
        vmA.NavigatedToCount.Should().Be(2);
        vmA.LastParameter.Should().Be(1);
    }
}
