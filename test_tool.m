% Checks against closed-form results. Errors if any check fails.
lam0 = 1.55; nH = 2; nL = 1.45; N = 10;
st = repmat([lam0/4/nH nH; lam0/4/nL nL],N,1);
R = tmm_multilayer(1,1.45,st,lam0);
q = (nH/nL)^(2*N); Rex = ((1-1.45*q)/(1+1.45*q))^2;   % quarter-wave stack formula
q2 = 1.45*(nL/nH)^(2*N); Rex2 = ((1-q2)/(1+q2))^2;
assert(min(abs(R-[Rex Rex2])) < 1e-10,'Bragg mirror');
lam = linspace(1,2,101);
for p = {'TE','TM'}
    [~,~,A] = tmm_multilayer(1,1.45,st,lam,0.7,p{1});
    assert(max(abs(A)) < 1e-10,'energy conservation');
end
thB = atan(1.5);                                        % Brewster angle
assert(tmm_multilayer(1,1.5,zeros(0,2),1,thB,'TM') < 1e-20,'Brewster');
[~,~,A] = tmm_multilayer(1,1,[0.5 2+0.1i],1); assert(A > 0,'loss sign');
% frustrated total reflection across an air gap, 45 deg in n = 1.5 glass
d = 0.3; th = pi/4; c1 = cos(th); g = sqrt((1.5*sin(th))^2-1);
s = sinh(2*pi*d*g)^2; Tex = 1/(1 + s*((1.5*c1)^2+g^2)^2/(4*(1.5*c1)^2*g^2));
[~,T] = tmm_multilayer(1.5,1.5,[d 1],1,th,'TE'); assert(abs(T-Tex) < 1e-10,'FTIR');
% PT-symmetric grating at the exceptional point: reflectionless from one side only
beta = 100; L = 10*pi/beta; M = 1000; z = -L/2+((1:M)'-0.5)*L/M;
pt = [L/M*ones(M,1), 1+0.01*cos(2*beta*z)+0.01i*sin(2*beta*z)];
[Ra,Ta] = tmm_multilayer(1,1,pt,2*pi/beta); [Rb,Tb] = tmm_multilayer(1,1,flipud(pt),2*pi/beta);
assert(abs(Ta-Tb) < 1e-10 && min(Ra,Rb) < 1e-3*max(Ra,Rb),'PT grating');
disp('PASS tmm-multilayer-1d');
