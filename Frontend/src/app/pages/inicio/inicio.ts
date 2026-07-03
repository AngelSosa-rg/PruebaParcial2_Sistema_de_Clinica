import { Component, OnInit } from '@angular/core';
import { RouterLink } from '@angular/router';
import { PacienteService } from '../../services/paciente.service';
import { MedicoService } from '../../services/medico.service';
import { ConsultaService } from '../../services/consulta.service';

@Component({
  selector: 'app-inicio',
  standalone: true,
  imports: [RouterLink],
  templateUrl: './inicio.html',
  styleUrl: './inicio.css'
})
export class Inicio implements OnInit {

  totalPacientes: number = 0;
  totalMedicos: number = 0;
  totalConsultas: number = 0;

  constructor(
    private pacienteService: PacienteService,
    private medicoService: MedicoService,
    private consultaService: ConsultaService
  ) { }

  ngOnInit(): void {
    this.cargarTotales();
  }

  cargarTotales(): void {
    this.pacienteService.obtenerPacientes().subscribe({
      next: (data) => {
        this.totalPacientes = data.length;
      },
      error: (error) => {
        console.error('Error al cargar total de pacientes:', error);
      }
    });

    this.medicoService.obtenerMedicos().subscribe({
      next: (data) => {
        this.totalMedicos = data.length;
      },
      error: (error) => {
        console.error('Error al cargar total de médicos:', error);
      }
    });

    this.consultaService.obtenerConsultas().subscribe({
      next: (data) => {
        this.totalConsultas = data.length;
      },
      error: (error) => {
        console.error('Error al cargar total de consultas:', error);
      }
    });
  }
}