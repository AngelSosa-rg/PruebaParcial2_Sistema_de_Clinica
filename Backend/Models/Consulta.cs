using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace Backend.Models
{
    public class Consulta
    {
        [Key]
        [Column("consulta_id")]
        public int ConsultaId { get; set; }

        [Column("paciente_id")]
        public int PacienteId { get; set; }

        [Column("medico_id")]
        public int MedicoId { get; set; }

        [Column("fecha")]
        public DateOnly Fecha { get; set; }

        [Column("hora")]
        public TimeOnly Hora { get; set; }

        [Column("motivo")]
        public string? Motivo { get; set; }

        [Column("diagnostico")]
        public string? Diagnostico { get; set; }

        [Column("tratamiento")]
        public string? Tratamiento { get; set; }

        [Column("estado")]
        public string? Estado { get; set; } = "Pendiente";

        public Paciente? Paciente { get; set; }

        public Medico? Medico { get; set; }
    }
}