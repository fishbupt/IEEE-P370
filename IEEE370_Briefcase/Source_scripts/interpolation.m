function s_interpolated = interpolation(f,s,new_f)
% calculate delay
delay = max(0,get_delay(f,-unwrap(angle(s))));


% extract delay to smooth origianl function 
s = s.*exp(1j*2*pi*f*delay);

% extract real and imaginary parts from the original function
s_interpolated = interp1(f,s,new_f);

% return delay 
s_interpolated = s_interpolated.*exp(-1j*2*pi*new_f*delay);

