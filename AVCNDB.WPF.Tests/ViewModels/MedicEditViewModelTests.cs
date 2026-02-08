using AVCNDB.WPF.Contracts.Services;
using AVCNDB.WPF.Models;
using AVCNDB.WPF.ViewModels;

namespace AVCNDB.WPF.Tests.ViewModels;

public class MedicEditViewModelTests
{
    [Fact]
    public async Task SaveCommand_WhenNewMedic_CallsAdd_And_GoBack()
    {
        var medicRepository = new Mock<IRepository<Medic>>();
        medicRepository
            .Setup(r => r.AddAsync(It.IsAny<Medic>()))
            .ReturnsAsync((Medic m) => m);

        var familyRepository = new Mock<IRepository<Families>>();
        var laboRepository = new Mock<IRepository<Labos>>();
        var dciRepository = new Mock<IRepository<Dci>>();
        var formeRepository = new Mock<IRepository<Formes>>();
        var voieRepository = new Mock<IRepository<Voies>>();
        var presentRepository = new Mock<IRepository<Presents>>();

        var navigationService = new Mock<INavigationService>();
        navigationService.Setup(n => n.GoBack()).Returns(true);

        var dialogService = new Mock<IDialogService>();
        dialogService.Setup(d => d.ShowSuccessAsync(It.IsAny<string>(), It.IsAny<string>()))
            .Returns(Task.CompletedTask);

        var vm = new MedicEditViewModel(
            medicRepository.Object,
            familyRepository.Object,
            laboRepository.Object,
            dciRepository.Object,
            formeRepository.Object,
            voieRepository.Object,
            presentRepository.Object,
            navigationService.Object,
            dialogService.Object);

        vm.Medic = new Medic { itemname = "TEST MEDIC", dci1 = "PARACETAMOL", isactive = 1 };

        await vm.SaveCommand.ExecuteAsync(null);

        medicRepository.Verify(r => r.AddAsync(It.Is<Medic>(m => m.itemname == "TEST MEDIC")), Times.Once);
        medicRepository.Verify(r => r.UpdateAsync(It.IsAny<Medic>()), Times.Never);

        dialogService.Verify(d => d.ShowSuccessAsync(It.IsAny<string>(), It.IsAny<string>()), Times.Once);
        navigationService.Verify(n => n.GoBack(), Times.Once);
    }

    [Fact]
    public async Task SaveCommand_WhenInvalid_ShowsWarning_AndDoesNotPersist()
    {
        var medicRepository = new Mock<IRepository<Medic>>();
        var familyRepository = new Mock<IRepository<Families>>();
        var laboRepository = new Mock<IRepository<Labos>>();
        var dciRepository = new Mock<IRepository<Dci>>();
        var formeRepository = new Mock<IRepository<Formes>>();
        var voieRepository = new Mock<IRepository<Voies>>();
        var presentRepository = new Mock<IRepository<Presents>>();

        var navigationService = new Mock<INavigationService>();
        var dialogService = new Mock<IDialogService>();
        dialogService.Setup(d => d.ShowWarningAsync(It.IsAny<string>(), It.IsAny<string>()))
            .Returns(Task.CompletedTask);

        var vm = new MedicEditViewModel(
            medicRepository.Object,
            familyRepository.Object,
            laboRepository.Object,
            dciRepository.Object,
            formeRepository.Object,
            voieRepository.Object,
            presentRepository.Object,
            navigationService.Object,
            dialogService.Object);

        vm.Medic = new Medic { itemname = "" };

        await vm.SaveCommand.ExecuteAsync(null);

        dialogService.Verify(d => d.ShowWarningAsync(It.IsAny<string>(), It.IsAny<string>()), Times.Once);
        medicRepository.Verify(r => r.AddAsync(It.IsAny<Medic>()), Times.Never);
        medicRepository.Verify(r => r.UpdateAsync(It.IsAny<Medic>()), Times.Never);
        navigationService.Verify(n => n.GoBack(), Times.Never);
    }
}
