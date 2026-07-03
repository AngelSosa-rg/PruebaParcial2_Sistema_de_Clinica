import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { Consulta } from '../../models/consulta';
import { Paciente } from '../../models/paciente';
import { Medico } from '../../models/medico';
import { ConsultaService } from '../../services/consulta.service';
import { PacienteService } from '../../services/paciente.service';
import { MedicoService } from '../../services/medico.service';

@Component({
  selector: 'app-consultas',
  standalone: true,
  imports: [CommonModule, FormsModule],
  templateUrl: './consultas.html',
  styleUrl: './consultas.css'
})
export class Consultas implements OnInit {

  consultas: Consulta[] = [];
  filtroConsulta: string = '';
  pacientes: Paciente[] = [];
  medicos: Medico[] = [];

  consulta: Consulta = {
    pacienteId: 0,
    medicoId: 0,
    fecha: '',
    hora: '',
    motivo: '',
    diagnostico: '',
    tratamiento: '',
    estado: 'Pendiente'
  };

  editando: boolean = false;
  consultaIdEditando: number | null = null;

  constructor(
    private consultaService: ConsultaService,
    private pacienteService: PacienteService,
    private medicoService: MedicoService
  ) { }

  ngOnInit(): void {
    this.cargarConsultas();
    this.cargarPacientes();
    this.cargarMedicos();
  }

  cargarConsultas(): void {
    this.consultaService.obtenerConsultas().subscribe({
      next: (data) => {
        this.consultas = data;
      },
      error: (error) => {
        console.error('Error al cargar consultas:', error);
      }
    });
  }

  cargarPacientes(): void {
    this.pacienteService.obtenerPacientes().subscribe({
      next: (data) => {
        this.pacientes = data;
      },
      error: (error) => {
        console.error('Error al cargar pacientes:', error);
      }
    });
  }

  cargarMedicos(): void {
    this.medicoService.obtenerMedicos().subscribe({
      next: (data) => {
        this.medicos = data;
      },
      error: (error) => {
        console.error('Error al cargar médicos:', error);
      }
    });
  }

  guardarConsulta(): void {
    if (this.consulta.pacienteId === 0 || this.consulta.medicoId === 0 || !this.consulta.fecha || !this.consulta.hora) {
      alert('Debe seleccionar paciente, médico, fecha y hora');
      return;
    }

    const consultaEnviar: Consulta = {
      consultaId: this.editando ? this.consultaIdEditando! : undefined,
      pacienteId: Number(this.consulta.pacienteId),
      medicoId: Number(this.consulta.medicoId),
      fecha: this.consulta.fecha,
      hora: this.formatearHora(this.consulta.hora),
      motivo: this.consulta.motivo,
      diagnostico: this.consulta.diagnostico,
      tratamiento: this.consulta.tratamiento,
      estado: this.consulta.estado
    };

    if (this.editando && this.consultaIdEditando !== null) {
      this.consultaService.actualizarConsulta(this.consultaIdEditando, consultaEnviar).subscribe({
        next: () => {
          alert('Consulta actualizada correctamente');
          this.limpiarFormulario();
          this.cargarConsultas();
        },
        error: (error) => {
          console.error('Error al actualizar consulta:', error);
        }
      });
    } else {
      this.consultaService.crearConsulta(consultaEnviar).subscribe({
        next: () => {
          alert('Consulta registrada correctamente');
          this.limpiarFormulario();
          this.cargarConsultas();
        },
        error: (error) => {
          console.error('Error al registrar consulta:', error);
        }
      });
    }
  }

  editarConsulta(consultaSeleccionada: Consulta): void {
    this.editando = true;
    this.consultaIdEditando = consultaSeleccionada.consultaId!;

    this.consulta = {
      pacienteId: consultaSeleccionada.pacienteId,
      medicoId: consultaSeleccionada.medicoId,
      fecha: consultaSeleccionada.fecha,
      hora: consultaSeleccionada.hora.substring(0, 5),
      motivo: consultaSeleccionada.motivo,
      diagnostico: consultaSeleccionada.diagnostico,
      tratamiento: consultaSeleccionada.tratamiento,
      estado: consultaSeleccionada.estado
    };
  }

  eliminarConsulta(id: number): void {
    const confirmar = confirm('¿Está seguro de eliminar esta consulta?');

    if (confirmar) {
      this.consultaService.eliminarConsulta(id).subscribe({
        next: () => {
          alert('Consulta eliminada correctamente');
          this.cargarConsultas();
        },
        error: (error) => {
          console.error('Error al eliminar consulta:', error);
        }
      });
    }
  }

  limpiarFormulario(): void {
    this.consulta = {
      pacienteId: 0,
      medicoId: 0,
      fecha: '',
      hora: '',
      motivo: '',
      diagnostico: '',
      tratamiento: '',
      estado: 'Pendiente'
    };

    this.editando = false;
    this.consultaIdEditando = null;
  }

  formatearHora(hora: string): string {
    if (hora.length === 5) {
      return hora + ':00';
    }

    return hora;
  }
  consultasFiltradas(): Consulta[] {
  const filtro = this.filtroConsulta.toLowerCase();

  return this.consultas.filter(c =>
    (c.paciente?.nombre ?? '').toLowerCase().includes(filtro) ||
    (c.paciente?.apellido ?? '').toLowerCase().includes(filtro) ||
    (c.medico?.nombre ?? '').toLowerCase().includes(filtro) ||
    (c.medico?.especialidad ?? '').toLowerCase().includes(filtro) ||
    (c.fecha ?? '').toLowerCase().includes(filtro) ||
    (c.hora ?? '').toLowerCase().includes(filtro) ||
    (c.motivo ?? '').toLowerCase().includes(filtro) ||
    (c.estado ?? '').toLowerCase().includes(filtro)
  );
  }
}