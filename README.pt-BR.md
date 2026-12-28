# 💿 ARA 5752 · Cronista · Discos e Fitas Antigas

[![CI](https://github.com/allyxzs/ara5752/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5752/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5752/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5752/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5752/)

## Sobre
Agent local-first e trilíngue para **Discos e Fitas Antigas** no papel de **Cronista**. Conduza o dia: roteiro, boas-vindas e plano B.

- 💿 Fundamentos de discos e fitas antigas
- 💿 Plano semanal de discos e fitas antigas
- 💿 Checklist de discos e fitas antigas
- 💿 Notas de discos e fitas antigas

## Print
![ARA 5752 screenshot](docs/screenshot.png)

## Demonstração
![ARA 5752 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Ferramenta educativa: guarde os originais e respeite privacidade e direitos sobre acervos de família.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara5752.cr` with specs in `spec/ara5752_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
