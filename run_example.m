% Three examples: Bragg mirror, angle dependence, PT-symmetric Bragg grating.
clear; close all;
% 1) quarter-wave Bragg mirror, 10 pairs, centred at 1.55 um
lam0 = 1.55; nH = 2.0; nL = 1.45;
stack = repmat([lam0/4/nH nH; lam0/4/nL nL],10,1);
lam = linspace(1.1,2.3,1201);
[R0,T0]  = tmm_multilayer(1,1.45,stack,lam);
RTE = tmm_multilayer(1,1.45,stack,lam,pi/4,'TE');
RTM = tmm_multilayer(1,1.45,stack,lam,pi/4,'TM');
% 2) PT-symmetric grating n = 1 + n1*cos(2*beta*z) + i*n2*sin(2*beta*z), n1 = n2
beta = 100; n1 = 0.05; n2 = 0.05; L = 10*pi/beta; N = 1000;
z = -L/2 + ((1:N)'-0.5)*L/N;
pt = [L/N*ones(N,1), 1 + n1*cos(2*beta*z) + 1i*n2*sin(2*beta*z)];
k = 2*beta*linspace(0.3,0.7,1001);
[Rl,Tl] = tmm_multilayer(1,1,pt,2*pi./k);
[Rr,Tr] = tmm_multilayer(1,1,flipud(pt),2*pi./k);
figure('Color','w','Position',[100 100 900 380]);
subplot(1,2,1); plot(lam,R0,lam,RTE,lam,RTM,'LineWidth',1.5); grid on; ylim([0 1]);
xlabel('wavelength (\mum)'); ylabel('reflectance'); title('10-pair Bragg mirror');
legend('0\circ','45\circ TE','45\circ TM','Location','south');
subplot(1,2,2); plot(beta-k,Rl,beta-k,Rr,beta-k,Tl,'--','LineWidth',1.5); grid on;
xlabel('detuning \beta - k'); title('PT-symmetric grating');
legend('R, one side','R, other side','T (both sides)','Location','best');
saveas(gcf,'example.png');
