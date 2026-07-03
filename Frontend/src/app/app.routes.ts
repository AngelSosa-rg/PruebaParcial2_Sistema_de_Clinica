import { Routes } from '@angular/router';
import { Inicio } from './pages/inicio/inicio';
import { Pacientes } from './pages/pacientes/pacientes';
import { Medicos } from './pages/medicos/medicos';
import { Consultas } from './pages/consultas/consultas';

export const routes: Routes = [
  { path: '', component: Inicio },
  { path: 'pacientes', component: Pacientes },
  { path: 'medicos', component: Medicos },
  { path: 'consultas', component: Consultas }
];