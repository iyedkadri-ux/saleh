using Microsoft.EntityFrameworkCore;
using AVCNDB.WPF.Models;

namespace AVCNDB.WPF.DAL;

/// <summary>
/// Contexte de base de données Entity Framework Core
/// Gère la connexion à MySQL/MariaDB et les DbSets
/// </summary>
public class AppDbContext : DbContext
{
    public AppDbContext(DbContextOptions<AppDbContext> options) : base(options)
    {
    }

    // ============================================
    // MÉDICAMENTS & COMPOSITIONS
    // ============================================
    public DbSet<Medic> Medics { get; set; } = null!;
    public DbSet<Dci> Dcis { get; set; } = null!;
    public DbSet<Families> Families { get; set; } = null!;
    public DbSet<Labos> Labos { get; set; } = null!;
    public DbSet<Formes> Formes { get; set; } = null!;
    public DbSet<Voies> Voies { get; set; } = null!;
    public DbSet<Presents> Presents { get; set; } = null!;
    public DbSet<Poso> Posos { get; set; } = null!;

    // ============================================
    // SPÉCIALITÉS & CLASSIFICATIONS
    // ============================================
    public DbSet<Specialites> Specialites { get; set; } = null!;
    public DbSet<Specmedic> Specmedics { get; set; } = null!;
    public DbSet<Cim10> Cim10s { get; set; } = null!;
    public DbSet<Catveic> Catveics { get; set; } = null!;

    // ============================================
    // INTERACTIONS & CONTRE-INDICATIONS
    // ============================================
    public DbSet<Interact> Interacts { get; set; } = null!;
    public DbSet<Cilib> Cilibs { get; set; } = null!;
    public DbSet<Cilist> Cilists { get; set; } = null!;
    public DbSet<Citypes> Citypes { get; set; } = null!;

    // ============================================
    // GÉOGRAPHIE
    // ============================================
    public DbSet<Gouvern> Gouverns { get; set; } = null!;
    public DbSet<Localites> Localites { get; set; } = null!;

    // ============================================
    // PROFESSIONNELS DE SANTÉ
    // ============================================
    public DbSet<Drugstores> Drugstores { get; set; } = null!;
    public DbSet<Associates> Associates { get; set; } = null!;
    public DbSet<Biologists> Biologists { get; set; } = null!;
    public DbSet<Dentists> Dentists { get; set; } = null!;
    public DbSet<Radiologues> Radiologues { get; set; } = null!;

    // ============================================
    // STOCK
    // ============================================
    public DbSet<Stock> Stocks { get; set; } = null!;

    // ============================================
    // TABLES DE LIAISON (RELATIONNEL)
    // ============================================
    public DbSet<MedicDciLink> MedicDciLinks { get; set; } = null!;
    public DbSet<MedicFamilyLink> MedicFamilyLinks { get; set; } = null!;
    public DbSet<MedicFormeLink> MedicFormeLinks { get; set; } = null!;
    public DbSet<MedicVoieLink> MedicVoieLinks { get; set; } = null!;
    public DbSet<MedicPresentLink> MedicPresentLinks { get; set; } = null!;
    public DbSet<MedicLaboLink> MedicLaboLinks { get; set; } = null!;

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        base.OnModelCreating(modelBuilder);

        // ============================================
        // RELATIONS (FK) VIA TABLES DE LIAISON
        // ============================================

        modelBuilder.Entity<MedicDciLink>()
            .HasIndex(l => new { l.medic_recordid, l.slot })
            .IsUnique()
            .HasDatabaseName("UX_medic_dci");

        modelBuilder.Entity<MedicDciLink>()
            .HasOne(l => l.Medic)
            .WithMany(m => m.DciLinks)
            .HasForeignKey(l => l.medic_recordid)
            .OnDelete(DeleteBehavior.Cascade);

        modelBuilder.Entity<MedicDciLink>()
            .HasOne(l => l.Dci)
            .WithMany()
            .HasForeignKey(l => l.dci_recordid)
            .OnDelete(DeleteBehavior.Restrict);

        modelBuilder.Entity<MedicFamilyLink>()
            .HasIndex(l => new { l.medic_recordid, l.slot })
            .IsUnique()
            .HasDatabaseName("UX_medic_family");

        modelBuilder.Entity<MedicFamilyLink>()
            .HasOne(l => l.Medic)
            .WithMany(m => m.FamilyLinks)
            .HasForeignKey(l => l.medic_recordid)
            .OnDelete(DeleteBehavior.Cascade);

        modelBuilder.Entity<MedicFamilyLink>()
            .HasOne(l => l.Family)
            .WithMany()
            .HasForeignKey(l => l.family_recordid)
            .OnDelete(DeleteBehavior.Restrict);

        modelBuilder.Entity<MedicFormeLink>()
            .HasIndex(l => l.medic_recordid)
            .IsUnique()
            .HasDatabaseName("UX_medic_forme");

        modelBuilder.Entity<MedicFormeLink>()
            .HasOne(l => l.Medic)
            .WithMany(m => m.FormeLinks)
            .HasForeignKey(l => l.medic_recordid)
            .OnDelete(DeleteBehavior.Cascade);

        modelBuilder.Entity<MedicFormeLink>()
            .HasOne(l => l.Forme)
            .WithMany()
            .HasForeignKey(l => l.forme_recordid)
            .OnDelete(DeleteBehavior.Restrict);

        modelBuilder.Entity<MedicVoieLink>()
            .HasIndex(l => l.medic_recordid)
            .IsUnique()
            .HasDatabaseName("UX_medic_voie");

        modelBuilder.Entity<MedicVoieLink>()
            .HasOne(l => l.Medic)
            .WithMany(m => m.VoieLinks)
            .HasForeignKey(l => l.medic_recordid)
            .OnDelete(DeleteBehavior.Cascade);

        modelBuilder.Entity<MedicVoieLink>()
            .HasOne(l => l.Voie)
            .WithMany()
            .HasForeignKey(l => l.voie_recordid)
            .OnDelete(DeleteBehavior.Restrict);

        modelBuilder.Entity<MedicPresentLink>()
            .HasIndex(l => l.medic_recordid)
            .IsUnique()
            .HasDatabaseName("UX_medic_present");

        modelBuilder.Entity<MedicPresentLink>()
            .HasOne(l => l.Medic)
            .WithMany(m => m.PresentLinks)
            .HasForeignKey(l => l.medic_recordid)
            .OnDelete(DeleteBehavior.Cascade);

        modelBuilder.Entity<MedicPresentLink>()
            .HasOne(l => l.Present)
            .WithMany()
            .HasForeignKey(l => l.present_recordid)
            .OnDelete(DeleteBehavior.Restrict);

        modelBuilder.Entity<MedicLaboLink>()
            .HasIndex(l => l.medic_recordid)
            .IsUnique()
            .HasDatabaseName("UX_medic_labo");

        modelBuilder.Entity<MedicLaboLink>()
            .HasOne(l => l.Medic)
            .WithMany(m => m.LaboLinks)
            .HasForeignKey(l => l.medic_recordid)
            .OnDelete(DeleteBehavior.Cascade);

        modelBuilder.Entity<MedicLaboLink>()
            .HasOne(l => l.Labo)
            .WithMany()
            .HasForeignKey(l => l.labo_recordid)
            .OnDelete(DeleteBehavior.Restrict);

        // ============================================
        // CONFIGURATION DES INDEX
        // ============================================
        
        // Index sur Medic pour recherche rapide
        modelBuilder.Entity<Medic>()
            .HasIndex(m => m.itemname)
            .HasDatabaseName("IX_Medic_ItemName");
        
        modelBuilder.Entity<Medic>()
            .HasIndex(m => m.dci)
            .HasDatabaseName("IX_Medic_Dci");
        
        modelBuilder.Entity<Medic>()
            .HasIndex(m => m.barcode)
            .HasDatabaseName("IX_Medic_Barcode");
        
        modelBuilder.Entity<Medic>()
            .HasIndex(m => m.labo)
            .HasDatabaseName("IX_Medic_Labo");

        // Index sur DCI/Families/Labos sont définis plus haut (section relations)

        // Index sur Stock pour alertes
        modelBuilder.Entity<Stock>()
            .HasIndex(s => s.medicid)
            .HasDatabaseName("IX_Stock_MedicId");
        
        modelBuilder.Entity<Stock>()
            .HasIndex(s => s.expirydate)
            .HasDatabaseName("IX_Stock_ExpiryDate");

        // Index sur Interactions
        modelBuilder.Entity<Interact>()
            .HasIndex(i => i.dci1)
            .HasDatabaseName("IX_Interact_Dci1");
        
        modelBuilder.Entity<Interact>()
            .HasIndex(i => i.dci2)
            .HasDatabaseName("IX_Interact_Dci2");

        // ============================================
        // CONFIGURATION DES VALEURS PAR DÉFAUT
        // ============================================
        
        modelBuilder.Entity<Medic>()
            .Property(m => m.isactive)
            .HasDefaultValue(1);

        modelBuilder.Entity<Drugstores>()
            .Property(d => d.isactive)
            .HasDefaultValue(1);

        modelBuilder.Entity<Associates>()
            .Property(a => a.isactive)
            .HasDefaultValue(1);
    }

    /// <summary>
    /// Sauvegarde les changements avec mise à jour automatique des dates d'audit
    /// </summary>
    public override int SaveChanges()
    {
        UpdateTimestamps();
        return base.SaveChanges();
    }

    /// <summary>
    /// Sauvegarde les changements de manière asynchrone avec mise à jour des dates d'audit
    /// </summary>
    public override async Task<int> SaveChangesAsync(CancellationToken cancellationToken = default)
    {
        UpdateTimestamps();
        return await base.SaveChangesAsync(cancellationToken);
    }

    /// <summary>
    /// Met à jour automatiquement les timestamps d'audit
    /// </summary>
    private void UpdateTimestamps()
    {
        var entries = ChangeTracker.Entries<ITrackable>();
        var now = DateTime.Now;

        foreach (var entry in entries)
        {
            if (entry.State == EntityState.Added)
            {
                entry.Entity.addedat = now;
            }
            else if (entry.State == EntityState.Modified)
            {
                entry.Entity.updatedat = now;
            }
        }
    }
}
