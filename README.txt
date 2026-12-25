23EVC31    /    EXPERIMENT 6    /    LM741 SCHMITT TRIGGER

Run the project on Windows

1. Select Extract All. Keep the folder name Exp6_Schmitt.
2. In eSim, choose Open Project and select the Exp6_Schmitt folder
   containing Exp6_Schmitt.proj. Select the new project in the sidebar.
3. Click Simulation directly below KiNg. The converted file is included.
   You can skip KiNg for this run.
4. Select vin and vout in the plot window. Click Plot. Plot them separately
   to see the sine input and square output on different voltage scales.
5. Open Exp6_Results.pdf for the circuit, waveforms and readings.

If you change the circuit and use KiNg to convert it again

  Analysis > Transient
      Start Time          0   sec
      Step Time          10   us
      Stop Time           5   ms
  Enter the numbers only. Choose units from the dropdowns.

  Source Details > V1 (sine)
      Offset 0 V, amplitude 2 V, frequency 2000 Hz, delay 0, damping 0.
      V2 and V3 already specify +12 V and -12 V.

  Subcircuits > xu1
      If eSim asks for the model, select the lm_741 folder inside
      Exp6_Schmitt. It contains the 8-pin subcircuit and transistor models.

  Click Convert, then Simulation. If TSTEP is invalid, check Step Time
  and Stop Time for blank or zero values before converting again.
  Exp6_Schmitt_Previous_Values.xml supplies the converter settings.
  The prepared .cir.out also limits the maximum time step to 10 us and
  uses Gear integration. A fresh conversion may reset solver options.

Circuit and observations

  The circuit follows the non-inverting drawing on page 40 of the manual.
  Page 41 describes a different, inverting connection. For the diagram
  used here, pin 3 receives VIN via R2 (6.8 kilohms) and positive feedback
  from pin 6 via R1 (150 kilohms). Pin 2 connects to ground through R3
  (6.8 kilohms). R4 is the 100 kilohm load from pin 6 to ground.
  Pin 7 connects to +12 V and pin 4 to -12 V. Pins 1, 5 and 8 are unused.

  The lab specifies 5 ms and a maximum step of 10 us on page 43.
  The LM741 model, 2 V peak sine amplitude and 2 kHz frequency were chosen
  for this run. The output repeats every 0.500 ms and spans about 22.10 V
  peak to peak. The output starts high at zero input because the initial
  operating point is inside the hysteresis band.

  Separate DC sweeps with 0.1 mV increments measured switching thresholds
  of about +0.480 V when rising and -0.516 V when falling. The width is
  about 0.996 V. The LM741 has finite switching speed, so the midpoint
  of a transient edge need not coincide with the DC threshold.

Files

  Exp6_Schmitt.kicad_sch         Editable KiCad schematic
  Exp6_Schmitt.cir              eSim netlist
  Exp6_Schmitt.cir.out          Converted Ngspice circuit
  Waveforms.csv                 Time, input and output in SI units
  Hysteresis.csv                Rising and falling input/output sweeps
  Rising.sp and Falling.sp      Optional DC sweep decks for Ngspice
  Exp6_Results.pdf              Printable A4 record

Checks

  The KiCad electrical rules check reported zero errors and warnings.
  eSim's netlister generated the circuit. The Analysis and Source tabs
  were checked headlessly with PyQt5 compatibility imports. Ngspice 44.2
  ran the simulation, and eSim's data reader recovered both voltage traces.
  The user's Windows desktop was not accessed.

Model source and license

FOSSEE eSim team, IIT Bombay
https://github.com/FOSSEE/eSim/tree/master/library/SubcircuitLibrary/lm_741

lm_741.sub, npn_1.lib and pnp_1.lib are supplied in source form under the
GNU GPL v3. See LICENSE. On 25 December 2026, a local path comment was
removed and the closing parenthesis of each transistor model was marked
as a continuation line. Device parameters and model topology are unchanged.
