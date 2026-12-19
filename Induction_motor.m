
clc;
clear;
close all;

% INDUCTION MOTOR PERFORMANCE ANALYSIS
% Three Phase Induction Motor

% Motor Parameters
f = 50;             % Supply frequency (Hz)
P = 4;              % Number of poles
Vph = 230;          % Phase voltage (V)

R1 = 0.5;           % Stator resistance (Ohms)
R2 = 0.3;           % Rotor resistance referred to stator (Ohms)
X1 = 1.2;           % Stator reactance (Ohms)
X2 = 0.8;           % Rotor reactance referred to stator (Ohms)

% Synchronous Speed
Ns = (120*f)/P;
omega_s = 2*pi*Ns/60;

fprintf('Synchronous Speed = %.2f RPM\n', Ns);

% Slip Range
s = linspace(0.001, 1, 1000);

% Rotor Current (approximate series equivalent circuit)
Z = sqrt((R1 + R2./s).^2 + (X1 + X2).^2);
I2 = Vph ./ Z;

% Electromagnetic Torque
T = (3 .* I2.^2 .* (R2./s)) ./ omega_s;

% Motor Speed
N = Ns .* (1-s);

% Maximum Torque
[Tmax, index] = max(T);
Smax = s(index);
Nmax = N(index);

fprintf('Maximum Torque = %.2f Nm\n', Tmax);
fprintf('Slip at Maximum Torque = %.4f\n', Smax);
fprintf('Speed at Maximum Torque = %.2f RPM\n', Nmax);

% Operating Point at 4 percent slip
s_op = 0.04;
Z_op = sqrt((R1 + R2/s_op)^2 + (X1+X2)^2);
I_op = Vph/Z_op;
T_op = (3*I_op^2*(R2/s_op))/omega_s;
N_op = Ns*(1-s_op);

fprintf('\nOperating Point (4%% Slip)\n');
fprintf('Rotor Current = %.2f A\n', I_op);
fprintf('Electromagnetic Torque = %.2f Nm\n', T_op);
fprintf('Motor Speed = %.2f RPM\n', N_op);

% Torque-Slip Characteristic
figure;
plot(s, T, 'b', 'LineWidth', 2);
hold on;
plot(Smax, Tmax, 'ro', 'MarkerSize', 8);
xlabel('Slip');
ylabel('Electromagnetic Torque (Nm)');
title('Torque-Slip Characteristics');
grid on;
legend('Torque Curve', 'Maximum Torque');

saveas(gcf, 'torque_slip.png');

% Torque-Speed Characteristic
figure;
plot(N, T, 'r', 'LineWidth', 2);
xlabel('Motor Speed (RPM)');
ylabel('Electromagnetic Torque (Nm)');
title('Torque-Speed Characteristics');
grid on;

saveas(gcf, 'torque_speed.png');

disp('Analysis Completed Successfully!');
