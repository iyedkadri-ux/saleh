# Workflow EF Core (AVCNDB.WPF) — rôles des fichiers + codes clés

Ce document explique **comment EF Core “se synchronise” avec la base** dans ce projet, et **quel fichier intervient à chaque étape**.

> Contexte : projet WPF .NET 8, provider **Pomelo.EntityFrameworkCore.MySql**, base **MariaDB** (docker-compose, port 50000).

---

## Vue d’ensemble (architecture)

**Views (XAML)** → **ViewModels (MVVM)** → **Repository<T>** → **AppDbContext** → **Pomelo / MySQL** → **MariaDB**

- Les **entités** sont dans `AVCNDB.WPF/Models/`.
- Le **mapping EF Core** (DbContext + DbSets + Fluent config éventuelle) est dans `AVCNDB.WPF/DAL/AppDbContext.cs`.
- L’app utilise l’**injection de dépendances** dans `AVCNDB.WPF/App.xaml.cs`.
- Les **migrations** sont dans `AVCNDB.WPF/DAL/Migrations/`.

---

## Étape 0 — Configuration de la connexion et du provider

### Fichiers
- `AVCNDB.WPF/appsettings.json`
  - Contient `ConnectionStrings:DefaultConnection`.
  - Le flag `AppSettings:UseRemoteDatabase` existe (selon le code, la connexion utilisée peut être celle par défaut).

- `AVCNDB.WPF/App.xaml.cs`
  - Configure EF Core (provider MySQL) et le DI.

### Code clé (extrait type)

```csharp
// App.xaml.cs (DI)
services.AddDbContextFactory<AppDbContext>(options =>
    options.UseMySql(connectionString, serverVersion));

services.AddDbContext<AppDbContext>(options =>
    options.UseMySql(connectionString, serverVersion),
    ServiceLifetime.Transient);
```

### Ce que ça fait
- **Définit comment EF Core parle à la base** (host/port/user/password + provider).
- `AddDbContextFactory` est utile en WPF pour éviter les problèmes de thread/concurrency.

---

## Étape 1 — Définir le modèle (les tables) : Entités (POCO)

### Fichiers
- `AVCNDB.WPF/Models/*.cs` (ex: `Medic.cs`, `Dci.cs`, `Families.cs`, `Formes.cs`, `Voies.cs`…)

### Rôle
- Chaque classe représente une table (souvent via `[Table("...")]`).
- Les propriétés représentent les colonnes.
- Les attributs (`[Key]`, `[Required]`, `[StringLength]`, `[DatabaseGenerated]`) influencent le schéma.

### Code clé (exemples)

```csharp
[Table("formes")]
public class Formes : ITrackable
{
    [Key]
    [DatabaseGenerated(DatabaseGeneratedOption.Identity)]
    public int recordid { get; set; }

    [Required]
    [StringLength(50)]
    public string itemname { get; set; } = string.Empty;
}
```

---

## Étape 2 — Déclarer le modèle dans le DbContext (DbSets / mapping)

### Fichiers
- `AVCNDB.WPF/DAL/AppDbContext.cs`
  - Contient les `DbSet<T>`.
  - Peut contenir du mapping Fluent (`OnModelCreating`).

### Rôle
- EF Core **construit le modèle final** à partir :
  1) des entités `Models/`
  2) des `DbSet<T>`
  3) du mapping Fluent (si présent)

### Code clé (extrait type)

```csharp
public DbSet<Formes> Formes { get; set; }
public DbSet<Voies> Voies { get; set; }
```

---

## Étape 3 — Générer une migration (diff du modèle)

### Fichiers impliqués
- `AVCNDB.WPF/DAL/AppDbContextFactory.cs` (important)
  - Sert au **design-time** (quand tu utilises `dotnet ef`).
  - Permet à EF Core de créer un `AppDbContext` *sans lancer l’app WPF*.

- `AVCNDB.WPF/DAL/Migrations/`
  - Reçoit les fichiers générés.

### Commande

```bash
dotnet ef migrations add <NomMigration> --project AVCNDB.WPF
```

> Si tu as une solution multi-projets : tu peux aussi préciser `--startup-project`.

### Ce qui est généré dans `DAL/Migrations/`
- `YYYYMMDDHHMMSS_<NomMigration>.cs`
  - Contient `Up()` et `Down()`.
  - **Up** = créer/alter tables/colonnes/index/contraintes.
  - **Down** = annuler.

- `YYYYMMDDHHMMSS_<NomMigration>.Designer.cs`
  - Metadata interne (modèle pour cette migration).

- `AppDbContextModelSnapshot.cs`
  - Snapshot du modèle courant.
  - EF Core compare **snapshot** ↔ modèle actuel pour produire le diff.

### Point important
- Les migrations sont **générées automatiquement**, mais **uniquement** quand tu lances la commande.

---

## Étape 4 — Appliquer les migrations à la base (synchronisation)

### Commande

```bash
dotnet ef database update --project AVCNDB.WPF
```

### Effet
- EF Core exécute les opérations `Up()` des migrations manquantes.
- EF maintient une table d’historique des migrations (ex: `__EFMigrationsHistory`).

---

## Étape 5 — Synchronisation au runtime : `EnsureCreated` vs `Migrate`

### Fichier
- `AVCNDB.WPF/App.xaml.cs`

### Ce que fait le projet actuellement
Au démarrage, le code appelle :

```csharp
await dbContext.Database.EnsureCreatedAsync();
```

### Différence essentielle
- `EnsureCreated` :
  - Crée la base/tables si elles n’existent pas.
  - **Ne gère pas** une évolution incrémentale sur une base existante.
  - **Ne s’appuie pas** sur le dossier Migrations.

- `Migrate` (`Database.Migrate()` / `MigrateAsync()`) :
  - Applique automatiquement les migrations au runtime.
  - Requiert que tes migrations soient bien maintenues.

> Dans une approche “propre” de prod, on utilise généralement **migrations** (CI/CD ou au runtime), pas `EnsureCreated`, sauf cas très particulier.

---

## Étape 6 — Exécuter des requêtes et du CRUD (côté application)

### Fichiers
- `AVCNDB.WPF/Services/Repository.cs`
  - Repository générique : `GetAllAsync`, `FindAsync`, `GetPagedAsync`, `AddAsync`, `UpdateAsync`, `DeleteAsync`, etc.

- `AVCNDB.WPF/ViewModels/*ViewModel.cs`
  - Consomment `IRepository<T>`.

### Rôle
- Centralise l’accès aux données (et donc l’utilisation d’EF Core) au lieu de mettre des requêtes partout.

---

## Étape 7 — Données initiales (seed)

### Deux options communes dans ce repo
- **Scripts SQL Docker** : `docker/init/`
  - MariaDB exécute les scripts au 1er démarrage du volume.

- **Seed via EF** (si présent dans `AppDbContext` ou un service dédié)
  - Pas obligatoire, mais possible.

---

## Mini check-list (workflow recommandé)

1. Modifier/ajouter une entité dans `AVCNDB.WPF/Models/`.
2. Ajouter/ajuster le `DbSet<T>` (et mapping Fluent si besoin) dans `AVCNDB.WPF/DAL/AppDbContext.cs`.
3. Générer la migration :
   - `dotnet ef migrations add <NomMigration> --project AVCNDB.WPF`
4. Appliquer la migration à la base :
   - `dotnet ef database update --project AVCNDB.WPF`
5. Tester l’app.

---

## Troubleshooting rapide

- Erreurs `dotnet ef` (design-time) : vérifier `AVCNDB.WPF/DAL/AppDbContextFactory.cs`.
- Base docker vide : vérifier `docker/init/` + volume + connexion dans `appsettings.json`.
- Schéma qui ne bouge pas : si l’app utilise `EnsureCreated`, ça ne “migre” pas une base existante — il faut `database update`.
