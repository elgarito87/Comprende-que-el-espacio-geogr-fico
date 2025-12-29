; Competencia por el uso del suelo (agricultura/pastoreo)
; Sociedad ↔ naturaleza: cooperación institucional afecta conflictos territoriales.

breed [farmers farmer]
breed [herders herder]

globals [
  num-farmers
  num-herders
  cooperation-level
  vision
]

patches-own [
  fertility
  forage
  land-use
  last-conflict
]

to setup
  clear-all
  set num-farmers 60
  set num-herders 60
  set cooperation-level 0.5
  set vision 5

  ask patches [
    set fertility random-float 1
    set forage random-float 1
    set land-use "none"
    set last-conflict 0
    recolor-patch
  ]

  create-farmers num-farmers [
    set color orange
    set size 0.8
    move-to one-of patches
  ]
  create-herders num-herders [
    set color white
    set size 0.8
    move-to one-of patches
  ]

  reset-ticks
end

to go
  ask patches [
    set land-use "none"
  ]

  ask turtles [
    choose-location
  ]

  resolve-conflicts
  tick
end

to choose-location
  let options patches in-radius vision
  ifelse breed = farmers [
    move-to max-one-of options [farmer-score]
  ] [
    move-to max-one-of options [herder-score]
  ]
end

to-report farmer-score
  let conflict-penalty (1 - cooperation-level) * last-conflict
  report fertility - conflict-penalty + random-float 0.05
end

to-report herder-score
  let conflict-penalty (1 - cooperation-level) * last-conflict
  report forage - conflict-penalty + random-float 0.05
end

to resolve-conflicts
  ask patches [
    let farmers-here count farmers-here
    let herders-here count herders-here

    if farmers-here > 0 or herders-here > 0 [
      if farmers-here > 0 and herders-here > 0 [
        let raw-conflict min (list farmers-here herders-here)
        set last-conflict raw-conflict

        if cooperation-level >= 0.6 [
          set land-use "mixed"
          set last-conflict raw-conflict * (1 - cooperation-level)
        ] [
          ifelse farmers-here >= herders-here [
            set land-use "agriculture"
          ] [
            set land-use "pasture"
          ]
        ]
      ] [
        if farmers-here > 0 [
          set land-use "agriculture"
        ]
        if herders-here > 0 [
          set land-use "pasture"
        ]
        set last-conflict 0
      ]
    ]

    recolor-patch
  ]
end

to recolor-patch
  if land-use = "agriculture" [ set pcolor yellow ]
  if land-use = "pasture" [ set pcolor green ]
  if land-use = "mixed" [ set pcolor brown ]
  if land-use = "none" [ set pcolor gray + 2 ]
end

@#$#@
@#$#@
## INFO
Modelo simplificado para explorar cómo la competencia por el uso del suelo
(agricultura vs. pastoreo) cambia con distintos niveles de cooperación
institucional.

- Ajusta `cooperation-level` desde el Command Center antes de `setup`/`go`.
- Con cooperación alta (> 0.6) aparecen usos mixtos con menos conflicto.
- Con cooperación baja, los conflictos incrementan y se separan los usos.

## HOW TO RUN
1. Abre este archivo en NetLogo.
2. En el Command Center ejecuta:
   setup
   repeat 200 [ go ]
3. Prueba valores distintos de `cooperation-level` y `vision`.

## THINGS TO NOTICE
- Los parches amarillos representan agricultura.
- Los parches verdes representan pastoreo.
- Los parches cafés son áreas de uso mixto (cooperación alta).
- El patrón espacial cambia con la cooperación institucional.
