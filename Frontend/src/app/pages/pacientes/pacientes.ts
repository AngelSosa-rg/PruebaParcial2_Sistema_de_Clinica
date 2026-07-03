import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { Paciente } from '../../models/paciente';
import { PacienteService } from '../../services/paciente.service';

@Component({
  selector: 'app-pacientes',
  standalone: true,
  imports: [CommonModule, FormsModule],
  templateUrl: './pacientes.html',
  styleUrl: './pacientes.css'
})
export class Pacientes implements OnInit {

  pacientes: Paciente[] = [];
  filtroPaciente: string = '';

  paciente: Paciente = {
    nombre: '',
    apellido: '',
    direccion: '',
    telefono: ''
  };

  editando: boolean = false;
  pacienteIdEditando: number | null = null;

  constructor(private pacienteService: PacienteService) { }

  ngOnInit(): void {
    this.cargarPacientes();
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

  guardarPaciente(): void {
    if (!this.paciente.nombre || !this.paciente.apellido) {
      alert('El nombre y apellido son obligatorios');
      return;
    }

    if (this.editando && this.pacienteIdEditando !== null) {
      const pacienteActualizado: Paciente = {
        pacienteId: this.pacienteIdEditando,
        nombre: this.paciente.nombre,
        apellido: this.paciente.apellido,
        direccion: this.paciente.direccion,
        telefono: this.paciente.telefono
      };

      this.pacienteService.actualizarPaciente(this.pacienteIdEditando, pacienteActualizado).subscribe({
        next: () => {
          alert('Paciente actualizado correctamente');
          this.limpiarFormulario();
          this.cargarPacientes();
        },
        error: (error) => {
          console.error('Error al actualizar paciente:', error);
        }
      });
    } else {
      this.pacienteService.crearPaciente(this.paciente).subscribe({
        next: () => {
          alert('Paciente registrado correctamente');
          this.limpiarFormulario();
          this.cargarPacientes();
        },
        error: (error) => {
          console.error('Error al registrar paciente:', error);
        }
      });
    }
  }

  editarPaciente(pacienteSeleccionado: Paciente): void {
    this.editando = true;
    this.pacienteIdEditando = pacienteSeleccionado.pacienteId!;

    this.paciente = {
      nombre: pacienteSeleccionado.nombre,
      apellido: pacienteSeleccionado.apellido,
      direccion: pacienteSeleccionado.direccion,
      telefono: pacienteSeleccionado.telefono
    };
  }

  eliminarPaciente(id: number): void {
    const confirmar = confirm('¿Está seguro de eliminar este paciente?');

    if (confirmar) {
      this.pacienteService.eliminarPaciente(id).subscribe({
        next: () => {
          alert('Paciente eliminado correctamente');
          this.cargarPacientes();
        },
        error: (error) => {
          console.error('Error al eliminar paciente:', error);
        }
      });
    }
  }

  limpiarFormulario(): void {
    this.paciente = {
      nombre: '',
      apellido: '',
      direccion: '',
      telefono: ''
    };

    this.editando = false;
    this.pacienteIdEditando = null;
  }

  pacientesFiltrados(): Paciente[] {
  const filtro = this.filtroPaciente.toLowerCase();

  return this.pacientes.filter(p =>
    p.nombre.toLowerCase().includes(filtro) ||
    p.apellido.toLowerCase().includes(filtro) ||
    (p.direccion ?? '').toLowerCase().includes(filtro) ||
    (p.telefono ?? '').toLowerCase().includes(filtro)
  );
  }
}