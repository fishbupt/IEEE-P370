function [delay,sign] = get_delay_time(freq,original_function,phase_causal, data_rate, rise_time_per)

N = length(freq);
df = freq(2) - freq(1);
dt = 1/(2*freq(end)+df);

%Add Gaussian Filter
f_cut = 3*data_rate/2*1e9;
sigma = 1/2/pi/f_cut;
for k=1:N
   gaussina_filter(k) = exp(-2*pi*pi*freq(k)*freq(k)*sigma*sigma);
end


for i=1:N
     original_function(i) = original_function(i)*gaussina_filter(i);
     causal_function(i) = abs(original_function(i))*exp(-1j*(phase_causal(i)));
end

original_function_conj = add_conj(original_function);
causal_function_conj = add_conj(causal_function);

pulse_response = getpulse(dt,data_rate,2*N-1,rise_time_per);

for i=1:length(pulse_response)
    pulse_response_causal_freq(i) = pulse_response(i)*causal_function_conj(i);
    pulse_response_orig_freq(i) = pulse_response(i)*original_function_conj(i);
end

pulse_response_causal_time = ifft(pulse_response_causal_freq)/2;
pulse_response_orig_time = ifft(pulse_response_orig_freq)/2;

% tic
% [~,~,shift_ind] = alignsignals(pulse_response_causal_time,pulse_response_orig_time);
% shift_ind
% toc
% tic
[shift_ind1, err1] = alignsignals2(pulse_response_causal_time,pulse_response_orig_time);
[shift_ind2, err2] = alignsignals2(-1*pulse_response_causal_time,pulse_response_orig_time);
if(err1<err2)
    shift_ind = shift_ind1;
    sign = 1;
else
    shift_ind = shift_ind2;
    sign = -1;
end
% toc
delay = shift_ind*dt;