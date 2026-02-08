using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace AVCNDB.WPF.Models;

[Table("medic_family_link")]
public class MedicFamilyLink
{
    [Key]
    [DatabaseGenerated(DatabaseGeneratedOption.Identity)]
    public int linkid { get; set; }

    public int medic_recordid { get; set; }
    public sbyte slot { get; set; }

    [StringLength(80)]
    public string? family_name { get; set; }

    public int? family_recordid { get; set; }

    public DateTime? createdat { get; set; }
    public DateTime? updatedat { get; set; }

    public Medic? Medic { get; set; }
    public Families? Family { get; set; }
}
