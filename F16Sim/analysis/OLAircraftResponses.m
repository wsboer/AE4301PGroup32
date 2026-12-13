%% Open-loop responses for feedback signs and bandwidths
FindF16Dynamics;
r2d = 180/pi;

%% SS_long outputs h, theta, V, alpha, q, nz
%% SS_long inputs: thrust, elevator
%% SS_lat outputs: phi, psi, Vt, beta, p ,r 
%% SS_lat inputs: Thrust_cmd, Aileron_cmd, Rudder_cmd

%% Elevator, +1 deg
plotStep(SS_long(5,2), 1, 5,   'Elevator +1 deg \rightarrow q',     'q [deg/s]',   r2d);
plotStep(SS_long(6,2), 1, 5,   'Elevator +1 deg \rightarrow n_z',   'n_z [g]',     1);
plotStep(SS_long(4,2), 1, 5,   'Elevator +1 deg \rightarrow \alpha','\alpha [deg]',r2d);
plotStep(SS_long(3,2), 1, 120, 'Elevator +1 deg \rightarrow V',     'V [ft/s]',    1);

%% Thrust inp +1000 lb
plotStep(SS_long(3,1), 1000, 120, 'Thrust +1000 lbf \rightarrow V', 'V [ft/s]', 1);
plotStep(SS_long(1,1), 1000, 120, 'Thrust +1000 lbf \rightarrow h', 'h [ft]',   1);

%% Aileron in +1 deg
plotStep(SS_lat('p',  'Aileron_cmd'), 1, 5,  'Aileron +1 deg \rightarrow p',     'p [deg/s]',    r2d);
plotStep(SS_lat('phi','Aileron_cmd'), 1, 5,  'Aileron +1 deg \rightarrow \phi',  '\phi [deg]',   r2d);
plotStep(SS_lat('r',  'Aileron_cmd'), 1, 10, 'Aileron +1 deg \rightarrow r',     'r [deg/s]',    r2d);
plotStep(SS_lat('beta','Aileron_cmd'),1, 10, 'Aileron +1 deg \rightarrow \beta', '\beta [deg]',  r2d);
plotStep(SS_lat('psi','Aileron_cmd'), 1, 30, 'Aileron +1 deg \rightarrow \psi',  '\psi [deg]',   r2d);

%% Rudder in +1 deg
plotStep(SS_lat('r',   'Rudder_cmd'), 1, 10, 'Rudder +1 deg \rightarrow r',      'r [deg/s]',    r2d);
plotStep(SS_lat('beta','Rudder_cmd'), 1, 10, 'Rudder +1 deg \rightarrow \beta',  '\beta [deg]',  r2d);
plotStep(SS_lat('p',   'Rudder_cmd'), 1, 10, 'Rudder +1 deg \rightarrow p',      'p [deg/s]',    r2d);

%% Checking inverse reponse 
disp('zeros nz/de:'),   disp(zero(SS_long(6,2)))
disp('zeros q/de:'),    disp(zero(SS_long(5,2)))
disp('zeros p/da:'),    disp(zero(SS_lat('p','Aileron_cmd')))
disp('zeros beta/dr:'), disp(zero(SS_lat('beta','Rudder_cmd')))

%% Phase lag near candidate crossovers
figure('Name','Bode inner-loop channels');
bode(SS_long(5,2), SS_long(6,2), SS_lat('p','Aileron_cmd'), SS_lat('r','Rudder_cmd'), {0.1, 50});
legend('q/\delta_e','n_z/\delta_e','p/\delta_a','r/\delta_r'); grid on

%% Helper
function plotStep(sys, u, T, ttl, ylab, scale)
[y, t] = step(u*sys, T);
figure('Name', ttl);
plot(t, scale*y, 'LineWidth', 1.2); grid on
title(ttl); xlabel('Time [s]'); ylabel(ylab);
yline(0, 'k:');
end
