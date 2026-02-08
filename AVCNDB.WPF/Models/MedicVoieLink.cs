using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace AVCNDB.WPF.Models;

[Table("medic_voie_link")]
public class MedicVoieLink
{
    [Key]
    [DatabaseGenerated(DatabaseGeneratedOption.Identity)]
    public int linkid { get; set; }

    public int medic_recordid { get; set; }

    [StringLength(40)]
    public string? voie_name { get; set; }

    public int? voie_recordid { get; set; }

    public DateTime? createdat { get; set; }
    public DateTime? updatedat { get; set; }

    public Medic? Medic { get; set; }
    public Voies? Voie { get; set; }
}
