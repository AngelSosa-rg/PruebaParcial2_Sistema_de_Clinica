import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { Medico } from '../../models/medico';
import { MedicoService } from '../../services/medico.service';

@Component({
  selector: 'app-medicos',
  standalone: true,
  imports: [CommonModule, FormsModule],
  templateUrl: './medicos.html',
  styleUrl: './medicos.css'
})
export class Medicos implements OnInit {

  medicos: Medico[] = [];
  filtroMedico: string = '';

  medico: Medico = {
    nombre: '',
    especialidad: '',
    telefono: '',
    email: ''
  };

  editando: boolean = false;
  medicoIdEditando: number | null = null;

  constructor(private medicoService: MedicoService) { }

  ngOnInit(): void {
    this.cargarMedicos();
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

  guardarMedico(): void {
    if (!this.medico.nombre || !this.medico.especialidad) {
      alert('El nombre y la especialidad son obligatorios');
      return;
    }

    if (this.editando && this.medicoIdEditando !== null) {
      const medicoActualizado: Medico = {
        medicoId: this.medicoIdEditando,
        nombre: this.medico.nombre,
        especialidad: this.medico.especialidad,
        telefono: this.medico.telefono,
        email: this.medico.email
      };

      this.medicoService.actualizarMedico(this.medicoIdEditando, medicoActualizado).subscribe({
        next: () => {
          alert('Médico actualizado correctamente');
          this.limpiarFormulario();
          this.cargarMedicos();
        },
        error: (error) => {
          console.error('Error al actualizar médico:', error);
        }
      });

    } else {
      this.medicoService.crearMedico(this.medico).subscribe({
        next: () => {
          alert('Médico registrado correctamente');
          this.limpiarFormulario();
          this.cargarMedicos();
        },
        error: (error) => {
          console.error('Error al registrar médico:', error);
        }
      });
    }
  }

  editarMedico(medicoSeleccionado: Medico): void {
    this.editando = true;
    this.medicoIdEditando = medicoSeleccionado.medicoId!;

    this.medico = {
      nombre: medicoSeleccionado.nombre,
      especialidad: medicoSeleccionado.especialidad,
      telefono: medicoSeleccionado.telefono,
      email: medicoSeleccionado.email
    };
  }

  eliminarMedico(id: number): void {
    const confirmar = confirm('¿Está seguro de eliminar este médico?');

    if (confirmar) {
      this.medicoService.eliminarMedico(id).subscribe({
        next: () => {
          alert('Médico eliminado correctamente');
          this.cargarMedicos();
        },
        error: (error) => {
          console.error('Error al eliminar médico:', error);
        }
      });
    }
  }

  limpiarFormulario(): void {
    this.medico = {
      nombre: '',
      especialidad: '',
      telefono: '',
      email: ''
    };

    this.editando = false;
    this.medicoIdEditando = null;
  }

  medicosFiltrados(): Medico[] {
  const filtro = this.filtroMedico.toLowerCase();

  return this.medicos.filter(m =>
    m.nombre.toLowerCase().includes(filtro) ||
    m.especialidad.toLowerCase().includes(filtro) ||
    (m.telefono ?? '').toLowerCase().includes(filtro) ||
    (m.email ?? '').toLowerCase().includes(filtro)
  );
  }
}