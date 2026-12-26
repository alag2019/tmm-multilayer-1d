function [R,T,A,r,t] = tmm_multilayer(n0,ns,layers,lambda,theta,pol)
%TMM_MULTILAYER  Transfer-matrix reflection/transmission of a 1D multilayer.
%   [R,T,A,r,t] = tmm_multilayer(n0,ns,layers,lambda,theta,pol)
%   n0, ns   refractive index of the incidence and exit half-spaces
%   layers   [thickness, index] one row per layer, light enters at row 1
%            absorbing layers have imag(index) > 0, gain layers < 0
%   lambda   vacuum wavelengths (same length unit as thickness)
%   theta    incidence angle in radians (default 0)
%   pol      'TE' (default) or 'TM'
%   r, t     complex amplitude coefficients of the tangential E field
if nargin < 5, theta = 0; end
if nargin < 6, pol = 'TE'; end
% The characteristic matrix below uses exp(+i*w*t), where loss is n - i*k.
n  = conj([n0; layers(:,2); ns]);
ct = sqrt(1 - (n(1)*sin(theta)./n).^2);
wrong = imag(n.*ct) > 0 & abs(imag(n)) < 1e-14;   % evanescent: pick decaying root
ct(wrong) = -ct(wrong);
switch upper(pol)
    case 'TE', eta = n.*ct;
    case 'TM', eta = n./ct;
    otherwise, error('pol must be TE or TM');
end
sz = size(lambda); lam = lambda(:).';
m11 = ones(size(lam)); m22 = m11; m12 = 0*lam; m21 = m12;
for j = 1:size(layers,1)
    ph = 2*pi*layers(j,1)*n(j+1)*ct(j+1)./lam;
    c = cos(ph); s = 1i*sin(ph); e = eta(j+1);
    a11 = m11.*c + m12.*s*e;  a12 = m11.*s/e + m12.*c;
    a21 = m21.*c + m22.*s*e;  a22 = m21.*s/e + m22.*c;
    m11 = a11; m12 = a12; m21 = a21; m22 = a22;
end
e0 = eta(1); es = eta(end);
B = m11 + m12*es;  C = m21 + m22*es;
r = (e0*B - C)./(e0*B + C);
t = 2*e0./(e0*B + C);
R = abs(r).^2;
T = real(es)/real(e0)*abs(t).^2;
A = 1 - R - T;
R = reshape(R,sz); T = reshape(T,sz); A = reshape(A,sz);
r = reshape(r,sz); t = reshape(t,sz);
end
