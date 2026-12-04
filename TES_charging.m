% only models a charging cycle (currently 1d lumped cap)
dt = 60;              % s
t_end = 24*3600;       % s (one day charging period)
time = 0:dt:t_end;

N = length(time);

% TES properties
m_TES = 50000;        % kg
cp_TES = 4.18;        % kJ/kg-K
T0 = 25;              % C

% Hot-fluid input
T_in = 90;            % C

% Effective heat-transfer conductance (place holder for now)
UA = 10;             % kW/K

% Storage
T_TES = zeros(1,N);
T_TES(1) = T0;

Qin = zeros(1,N);

% Time loop
for i = 1:N-1

    % Heat transfer into TES
    Qin(i) = UA * (T_in - T_TES(i));   % kW

    % Temperature derivative
    dTdt = Qin(i) / (m_TES * cp_TES);

    % Euler update
    T_TES(i+1) = T_TES(i) + dTdt*dt;

end

Qin(N) = UA * (T_in - T_TES(N));

% Plot temperature
figure
plot(time/3600,T_TES,'LineWidth',1.5)
xlabel('Time [hr]')
ylabel('TES Temperature [C]')
grid on
title ('Temp vs Time')

% Plot charging heat
figure
plot(time/3600,Qin,'LineWidth',1.5)
xlabel('Time [hr]')
ylabel('Heat Input [kW]')
grid on
title ('energy absorbed vs time')

%% discharging

% only models a charging cycle (currently 1d lumped cap)
dt = 60;              % s
t_end = 24*3600;       % s (one day charging period)
time = 0:dt:t_end;

N = length(time);

% TES properties
m_TES = 50000;        % kg
cp_TES = 4.18;        % kJ/kg-K
T0 = 90;              % C

% Hot-fluid input
T_in = 25;            % C

% Effective heat-transfer conductance (place holder for now)
UA = 10;             % kW/K

% Storage
T_TES = zeros(1,N);
T_TES(1) = T0;

Qin = zeros(1,N);

% Time loop
for i = 1:N-1

    % Heat transfer into TES
    Qin(i) = UA * (T_in - T_TES(i));   % kW

    % Temperature derivative
    dTdt = Qin(i) / (m_TES * cp_TES);

    % Euler update
    T_TES(i+1) = T_TES(i) + dTdt*dt;

end

Qin(N) = UA * (T_in - T_TES(N));

% Plot temperature
figure
plot(time/3600,T_TES,'LineWidth',1.5)
xlabel('Time [hr]')
ylabel('TES Temperature [C]')
grid on
title ('Temp vs Time')

% Plot charging heat
figure
plot(time/3600,Qin,'LineWidth',1.5)
xlabel('Time [hr]')
ylabel('Heat Input [kW]')
grid on
title ('energy absorbed vs time')