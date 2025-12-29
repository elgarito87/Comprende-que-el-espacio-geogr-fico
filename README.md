# Comprende-que-el-espacio-geogr-fico

Modelo basado en agentes (NetLogo) donde se simula la competencia por el uso del suelo
(agricultura/pastoreo) y cómo las instituciones sociales/cooperación cambian los patrones
de ocupación del territorio (sociedad ↔ naturaleza).

## Simulación
Archivo principal: `competencia_suelo.nlogo`.

### Cómo ejecutar
1. Abre `competencia_suelo.nlogo` en NetLogo.
2. En el Command Center ejecuta:
   ```
   setup
   repeat 200 [ go ]
   ```
3. Ajusta `cooperation-level` (0–1) y vuelve a ejecutar para ver cambios en la ocupación.

### Lectura rápida de colores
- **Amarillo**: agricultura.
- **Verde**: pastoreo.
- **Café**: uso mixto (cooperación institucional alta).
- **Gris**: sin uso.
