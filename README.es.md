# 🏛️ ARA 4432 · Cronista · Clásicos universales

[![CI](https://github.com/allyxzs/ara4432/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4432/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara4432/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara4432/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara4432/)

## Acerca de
Agente local-first y trilingüe para **Clásicos universales** en el rol de **Cronista**. Conduce el día: guion, bienvenida y plan B.

- 🏛️ Orden de lectura
- 🏛️ Contexto histórico
- 🏛️ Notas de traducción
- 🏛️ Preguntas de debate

## Captura
![ARA 4432 screenshot](docs/screenshot.png)

## Demostración
![ARA 4432 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos quedan en tu navegador (localStorage), sin cuentas y sin rastreo. Herramienta educativa: no reproduce textos protegidos más allá de citas breves que tú mismo añadas.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara4432.cr` with specs in `spec/ara4432_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
