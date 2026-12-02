% Signals and Systems lecture on December 2nd, 2026

% Define Omega array
Omega = linspace(-2*pi, 2*pi, 1000);

% Define frequency response with independent variable Omega
H = @(Omega) (1-exp(-1i*Omega))./(1+0.9*exp(-1i*Omega));

% Define poles and zeros
%p1 = 1/2+1i*(1/2);
% p2 = 1/2-1i*(1/2);
p1 = -0.9;
z1 = 1;
poles_z = [p1]; %[p1, p2, ...]
zeros_z = [1]; % no zeros in this case
% If there was a zero at 1, zeros_z = [1]

% Create unit circle for complex z plane
theta = linspace(0, 2*pi, 200);
unit_circle = 1*exp(1i*theta);



figure(1)
hold on
axis equal
grid on
plot(real(unit_circle), imag(unit_circle), 'k--')
plot(real(poles_z), imag(poles_z), 'rx', ...
    'MarkerSize', 12, 'LineWidth', 2)
plot(real(zeros_z), imag(zeros_z), 'bo', ...
    'MarkerSize', 10, 'LineWidth', 2)
xlabel('Re')
ylabel('Im')
title('Z Plane')
xlim([-1.5, 1.5])
ylim([-1.5, 1.5])
set(findall(gcf,'-property','FontSize'),'FontSize',24)

figure(2)
subplot(2,1,1)
plot(Omega,abs(H(Omega)),'k-')
xlabel('Omega')
ylabel('|H|')
set(findall(gcf,'-property','FontSize'),'FontSize',24)
subplot(2,1,2)
plot(Omega, angle(H(Omega)))
xlabel('Omega')
ylabel('Phase(H)')
set(findall(gcf,'-property','FontSize'),'FontSize',24)

figure(3)
subplot(2,1,1)
plot(Omega,abs(H(Omega)),'k-')
xlabel('Omega')
ylabel('|H|')
set(findall(gcf,'-property','FontSize'),'FontSize',24)
subplot(2,1,2)
plot(Omega, angle(H(Omega)))
xlabel('Omega')
ylabel('Phase(H)')
set(findall(gcf,'-property','FontSize'),'FontSize',24)


