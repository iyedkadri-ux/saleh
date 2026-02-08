using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace AVCNDB.WPF.Models;

[Table("medic_present_link")]
public class MedicPresentLink
{
    [Key]
    [DatabaseGenerated(DatabaseGeneratedOption.Identity)]
    public int linkid { get; set; }

    public int medic_recordid { get; set; }

    [StringLength(80)]
    public string? present_name { get; set; }

    public int? present_recordid { get; set; }

    public DateTime? createdat { get; set; }
    public DateTime? updatedat { get; set; }

    public Medic? Medic { get; set; }
    public Presents? Present { get; set; }
}
