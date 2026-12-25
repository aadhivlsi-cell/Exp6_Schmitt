# Non-inverting Schmitt trigger in eSim

**23EVC31 · Mixed Signal IC Laboratory · Experiment 6** · [All 7 eSim projects and results](https://github.com/aadhivlsi-cell/Exp3_ADC/blob/main/eSim-Mixed-Signal-IC-Lab.md)

Positive feedback lets the LM741 switch at different thresholds on rising and falling edges of a 2 kHz sine wave.

[Download project ZIP](https://github.com/aadhivlsi-cell/Exp6_Schmitt/archive/refs/heads/main.zip) · [Circuit, waveforms and results](Exp6_Results.pdf) · [Simulation data](Waveforms.csv)

## Run the simulation

1. Extract the ZIP. Rename the folder containing `Exp6_Schmitt.proj` to `Exp6_Schmitt` so the folder and project names match.
2. In FOSSEE eSim, choose **Open Project** and select that folder.
3. Select the project in the sidebar and click **Simulation**. The Ngspice netlist is ready, so skip KiNg for the first run.
4. Select `vin`, `vout` and click **Plot**.

Read the input at each output transition. The difference between the thresholds is the hysteresis width.

[Editable KiCad schematic](Exp6_Schmitt.kicad_sch) · [Ngspice netlist](Exp6_Schmitt.cir.out) · [Setup and model notes](README.txt)

## More eSim experiments

- 3 · [2-bit flash ADC](https://github.com/aadhivlsi-cell/Exp3_ADC)
- 4 · [4-bit binary-weighted DAC](https://github.com/aadhivlsi-cell/Exp4_DAC)
- 5 · [LM741 voltage follower](https://github.com/aadhivlsi-cell/Exp5_LM741)
- 7 · [Sample and hold circuit](https://github.com/aadhivlsi-cell/Exp7_SampleHold)
- 8 · [Waveform sampling and reconstruction](https://github.com/aadhivlsi-cell/Exp8_Sampling)
- 9 · [PWM LED dimmer](https://github.com/aadhivlsi-cell/Exp9_PWM)
