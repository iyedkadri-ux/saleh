using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace AVCNDB.WPF.DAL.Migrations
{
    /// <summary>
    /// Migration baseline pour la base de données existante
    /// Cette migration est vide car les tables existent déjà
    /// </summary>
    public partial class ExistingDatabase : Migration
    {
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            // Base de données existante - pas de changements nécessaires
            // Les tables ont été créées manuellement ou par un script SQL
        }

        protected override void Down(MigrationBuilder migrationBuilder)
        {
            // Ne rien faire - ne pas supprimer les tables existantes
        }
    }
}
