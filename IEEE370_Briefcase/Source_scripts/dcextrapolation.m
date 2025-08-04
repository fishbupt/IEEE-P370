function [extrapolated_frequancy, extrapolated_component] = dcextrapolation(f,s)
% calculate delay
delay = get_delay(f,-unwrap(angle(s)));

% extract delay to smooth origianl function 
s = s.*exp(1j*2*pi*f*delay);

% extract real and imaginary parts from the original function
re = real(s);
im = imag(s);

% create a*x^2+b parabola using (f(1),re(1)) and (f(2),re(2)) points
a = (re(2) - re(1))/(f(2)^2 - f(1)^2);
b = re(1) - a*f(1)^2;


% extend real part to DC
df = f(2) - f(1);
k = 1;
while ((k-1)*df < f(1))   
    f2(k) = (k-1)*df;
    re2(k) = a*((k-1)*df)^2 + b;
    k = k +1;
end
re = [re2.'; re];


% create a*x^3+b*x cubic parabola using (f(1),im(1)) and (f(2),im(2)) points
a = (im(2)/f(2) - im(1)/f(1))/(f(2)^2 - f(1)^2);
b = im(1)/f(1) - a*f(1)^2;


% extend imaginary part to DC
k = 1;
while ((k-1)*df < f(1))   
    im2(k) = a*((k-1)*df)^3 + b*((k-1)*df);
    k = k +1;
end
im = [im2.'; im];

extrapolated_frequancy = [f2.'; f];

% create complex function from real and imaginary parts
extrapolated_component = re + 1j*im;

% return delay 
extrapolated_component = extrapolated_component.*exp(-1j*2*pi*extrapolated_frequancy*delay);