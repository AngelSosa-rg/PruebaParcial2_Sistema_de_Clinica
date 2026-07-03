import { Paciente } from './paciente';
import { Medico } from './medico';

export interface Consulta {
  consultaId?: number;
  pacienteId: number;
  medicoId: number;
  fecha: string;
  hora: string;
  motivo?: string;
  diagnostico?: string;
  tratamiento?: string;
  estado?: string;

  paciente?: Paciente;
  medico?: Medico;
}