% Maximum power pointing tracking data for primary and secondary windings
% Uses a series resistor at the output stage of the full wave rectifier


%Primary winding max voltage and current vs series resistance
R = [1.5 4.7 10 47 67 100 220 330 470];
Vmax = [2.4 2.6 2.8 4.2 4.8 5.7 7.9 11.1 12.9];
Amax = [49 57 59 43 39 36 27 25 19];
Pmax = Vmax.*Amax;

% Perform polynomial regression to fit a parabolic curve for Pmax
degree = 3;
coefficients = polyfit(R, Pmax, degree);
parabolic_curve = polyval(coefficients, R);

yyaxis left;
plot(R,Vmax, 'DisplayName', 'Vmax');
xlabel('Resistance (Ohm)');
ylabel('Voltage (V) and Current (mA)');
hold on;
plot(R,Amax, 'DisplayName', 'Amax');
yyaxis right;
hold on;
plot(R, parabolic_curve, 'DisplayName', 'Pmax');
ylabel('Maximum Power (mW)');

title('Vmax, Amax, and Pmax vs. Series Resistance');
legend('Location', 'best');


% 
% R= 1.5 Ohm
% Vmax= 2.4V
% A= 49mA
% 
% R= 4.7 Ohm
% Vmax= 2.58V
% A= 57mA
% 
% R= 10 Ohm
% Vmax= 2.6V
% A=59mA
% 
% R= 47 Ohm
% Vmax= 4.2V
% A=43mA
% 
% R=67 Ohm
% Vmax= 4.77V
% A=39mA
% 
% R= 100 Ohm
% Vmax= 5.7V
% A=36mA
% 
% R= 220 Ohm
% Vmax = 7.9V
% Amax= 27mA
% 
% R= 330 Ohm
% Vmax- 11.1V
% Amax=25mA
% 
% R= 470 Ohm
% Vmax=12.9V
% Anax=19mA
% 
% Seconbdary winding
% R= 470 Ohm
% Vmax = 11.2V
% Amax = 12mA
% 



% R1=100; %%Ohm
% R2=10;
% C1=x;   %%farads
% C2=x;
% Freq=30; %%hz
% 
% Phase_Shift_Angle = arctan(Xc/R);
% Xc = 1/(2*pi*Freq*C);


