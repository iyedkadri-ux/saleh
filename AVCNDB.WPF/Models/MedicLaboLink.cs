using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace AVCNDB.WPF.Models;

[Table("medic_labo_link")]
public class MedicLaboLink
{
    [Key]
    [DatabaseGenerated(DatabaseGeneratedOption.Identity)]
    public int linkid { get; set; }

    public int medic_recordid { get; set; }

    [StringLength(100)]
    public string? labo_name { get; set; }

    public int? labo_recordid { get; set; }

    public DateTime? createdat { get; set; }
    public DateTime? updatedat { get; set; }

    public Medic? Medic { get; set; }
    public Labos? Labo { get; set; }
}
