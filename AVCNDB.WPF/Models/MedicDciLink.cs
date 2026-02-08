using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace AVCNDB.WPF.Models;

[Table("medic_dci_link")]
public class MedicDciLink
{
    [Key]
    [DatabaseGenerated(DatabaseGeneratedOption.Identity)]
    public int linkid { get; set; }

    public int medic_recordid { get; set; }
    public sbyte slot { get; set; }

    [StringLength(100)]
    public string? dci_name { get; set; }

    public int? dci_recordid { get; set; }

    public DateTime? createdat { get; set; }
    public DateTime? updatedat { get; set; }

    public Medic? Medic { get; set; }
    public Dci? Dci { get; set; }
}
