clc, clear
% The lambda is calculated and metal is specified.
f = 433e6;
lambda = physconst('LightSpeed')/f;
m = metal('Name','Copper','Conductivity',5.8e7,'Thickness', 0.005*lambda);
% Antenna is declared and the conductor of which it is made is specified.
antenna = yagiUda;
antenna.Conductor = m;
% Reflector length and its spacing from Exciter is specified.
antenna.ReflectorLength = 0.485*lambda;
antenna.ReflectorSpacing = 0.2*lambda;
% The properties of the excited element are specified.
dipole = dipoleFolded;
dipole.Length = 0.455*lambda;
dipole.Width = 0.0088*lambda;
dipole.Spacing = 0.00029;
dipole.Conductor = m;
antenna.Exciter = dipole;
% The number of directors are specified with their lengths and spacings
% Remember that the first spacing specified in the array is between Exciter
% and the first Director.
antenna.NumDirectors = 5;
antenna.DirectorLength = [0.439 0.439 0.438 0.445 0.438]*lambda;
antenna.DirectorSpacing = [0.25 0.25 0.25 0.25 0.25];
% Plotted the antenna and its radiation pattern.
figure; show(antenna); title('433MHz');
figure; pattern(antenna,f); title('3D Radiation Pattern');
% The impedance is calculated and a range of frequencies is used to plot a
% curve for their dependencies.
freq = linspace(400e6, 460e6, 101);
Z = impedance(antenna, freq);
% Plotted Impedance with breakdown of its Resistance and Reactance.
figure;
plot(freq/1e6, real(Z), 'LineWidth', 2);
hold on;
plot(freq/1e6, imag(Z), 'LineWidth', 2);
xlabel('Frequency (MHz)');
ylabel('Impedance (Ohms)');
legend('Resistance', 'Reactance');
grid on;
