using AVCNDB.WPF.Contracts.Services;
using AVCNDB.WPF.DAL;
using AVCNDB.WPF.Models;
using Microsoft.EntityFrameworkCore;

namespace AVCNDB.WPF.Services;

/// <summary>
/// Repository spécialisé pour Medic afin de charger les relations (Include) avec EF Core.
/// </summary>
public class MedicRepository : Repository<Medic>, IRepository<Medic>
{
    public MedicRepository(AppDbContext context) : base(context)
    {
    }

    public override async Task<Medic?> GetByIdAsync(int id)
    {
        var medic = await _context.Medics
            .AsNoTracking()
            .Include(m => m.DciLinks).ThenInclude(l => l.Dci)
            .Include(m => m.FamilyLinks).ThenInclude(l => l.Family)
            .Include(m => m.FormeLinks).ThenInclude(l => l.Forme)
            .Include(m => m.VoieLinks).ThenInclude(l => l.Voie)
            .Include(m => m.PresentLinks).ThenInclude(l => l.Present)
            .Include(m => m.LaboLinks).ThenInclude(l => l.Labo)
            .FirstOrDefaultAsync(m => m.recordid == id);

        if (medic is null) return null;

        // Hydrate les propriétés attendues par la fiche (bindings existants)
        // DCI (slots 1..4)
        var dciBySlot = medic.DciLinks
            .Where(l => l is { slot: > 0 } && l.Dci is not null)
            .OrderBy(l => l.slot)
            .ToList();

        medic.Dci1Navigation = dciBySlot.FirstOrDefault(l => l.slot == 1)?.Dci;
        medic.Dci2Navigation = dciBySlot.FirstOrDefault(l => l.slot == 2)?.Dci;
        medic.Dci3Navigation = dciBySlot.FirstOrDefault(l => l.slot == 3)?.Dci;
        medic.Dci4Navigation = dciBySlot.FirstOrDefault(l => l.slot == 4)?.Dci;

        // Familles (slots 1..3)
        var familyBySlot = medic.FamilyLinks
            .Where(l => l is { slot: > 0 } && l.Family is not null)
            .OrderBy(l => l.slot)
            .ToList();

        medic.Family1Navigation = familyBySlot.FirstOrDefault(l => l.slot == 1)?.Family;
        medic.Family2Navigation = familyBySlot.FirstOrDefault(l => l.slot == 2)?.Family;
        medic.Family3Navigation = familyBySlot.FirstOrDefault(l => l.slot == 3)?.Family;

        // Référentiels (1 lien par medic)
        medic.FormeNavigation = medic.FormeLinks.Select(l => l.Forme).FirstOrDefault(f => f is not null);
        medic.VoieNavigation = medic.VoieLinks.Select(l => l.Voie).FirstOrDefault(v => v is not null);
        medic.PresentNavigation = medic.PresentLinks.Select(l => l.Present).FirstOrDefault(p => p is not null);
        medic.LaboNavigation = medic.LaboLinks.Select(l => l.Labo).FirstOrDefault(l => l is not null);

        return medic;
    }
}
