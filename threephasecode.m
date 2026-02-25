clc;
clear;

%% Run Simulink Model
simOut = sim('threephase');

%% Extract Phase Currents
Ia = simOut.current1.signals.values;
Ib = simOut.current2.signals.values;
Ic = simOut.current3.signals.values;

%% Manual RMS Calculation (no toolbox needed)
Ia_rms = sqrt(mean(Ia.^2));
Ib_rms = sqrt(mean(Ib.^2));
Ic_rms = sqrt(mean(Ic.^2));

%% Threshold
avg_current = mean([Ia_rms Ib_rms Ic_rms]);
overcurrent_limit = 1.5 * avg_current;
unbalance_limit = 0.2;

%% Fault Check
if (Ia_rms > overcurrent_limit) || ...
   (Ib_rms > overcurrent_limit) || ...
   (Ic_rms > overcurrent_limit)

    disp('? Fault Detected: Overcurrent');

elseif (abs(Ia_rms - Ib_rms)/Ia_rms > unbalance_limit) || ...
       (abs(Ib_rms - Ic_rms)/Ib_rms > unbalance_limit) || ...
       (abs(Ia_rms - Ic_rms)/Ic_rms > unbalance_limit)

    disp(' Fault Detected: Unbalance');

else
    disp(' No Fault Detected');
end