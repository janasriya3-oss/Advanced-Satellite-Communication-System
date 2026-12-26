# Intelligent Adaptive Satellite Communication

**Level:** Advanced + Research-oriented simulation  
**Software:** GNU Octave

## Project objective
Build a software simulation of an adaptive satellite-based wireless communication link.
The system will be developed in stages, beginning with a verified project workspace and
then adding modulation, channel models, satellite link effects, receiver processing,
adaptive modulation/coding, and performance analysis.

## Folder structure

- `01_Transmitter/` — bit generation and channel coding
- `02_Modulation/` — BPSK, QPSK, 16-QAM and later 64-QAM
- `03_Channel_Model/` — AWGN, Rayleigh and Rician channel models
- `04_Satellite_Model/` — free-space path loss, rain attenuation and Doppler
- `05_Receiver/` — synchronization, demodulation, decoding and BER
- `06_Adaptive_System/` — channel-quality feedback and adaptive mode selection
- `07_Results/` — plots, tables and simulation outputs
- `08_Documentation/` — design notes, equations and final report

## First run

1. Extract this ZIP file.
2. Open GNU Octave.
3. Set the current working directory to the extracted `Satellite_Adaptive_Communication` folder.
4. Open and run `Project_Initialization.m`.

Expected output includes:
- `Project Setup Successful`
- `Advanced + Research Level`
- `GNU Octave Environment Ready`

## Development note
This ZIP is the initial project scaffold, not the completed research simulation.
We will implement and test each module in stages. Model assumptions and parameter values
will be documented before performance claims are made.
