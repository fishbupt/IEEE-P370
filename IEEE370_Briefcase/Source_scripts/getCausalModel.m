function [causal_model, new_freq, delay] = getCausalModel(freq,sij,data_rate,rise_time_per)

df = freq(2)-freq(1);
%DC extrapolation
if(freq(1) ~= 0)
    disp('extrapolating to dc ...');
    [freq,sij] = dcextrapolation(freq,sij);   
end
%Interpolate data
New_N = floor(freq(end)/df);
new_freq = df*(ceil(freq(1)/df):New_N)';
sij = interpolation(freq,sij,new_freq);
freq = new_freq;
N = length(freq);

%Extend to negative frequencies
sij_conj = add_conj(sij);
%Extract magnitude
sij_magn_conj = real(log(abs(sij_conj)));

%Convert magnitude into time domain
sij_magn_time = ifft(sij_magn_conj);
%Multiply by sign(t)
for i=N+1:2*N-1
   sij_magn_time(i) = (-1)*sij_magn_time(i);
end
sij_magn_time = 1j * sij_magn_time;
%Calculate Phase
sij_phase_enforced = real(fft(sij_magn_time));
sij_phase_origin = -unwrap(angle(sij));

%Calculate Delay
%delay = get_delay(freq(1:N),sij_phase_origin(1:N));
[delay,sign] = get_delay_time(freq(1:N),sij(1:N),sij_phase_enforced(1:N),data_rate,rise_time_per);

df = freq(2) - freq(1);
dt = 1/(2*freq(end)+df);
delay = (round(delay/dt))*dt;

for i=1:N
     w = 2*pi*freq(i);
     sij_phase_origin_nonlinear(i) = sij_phase_origin(i) - w*delay;
     causal_model(i) = sign*exp(sij_magn_conj(i))*exp(-1j*(sij_phase_enforced(i)))*exp(-1j*delay*w);
end

delay = round(delay/dt);

