function [time_domain_matrix, time_] = getTimeDomainMatrix(sp_matrix, freq, port_num, data_rate, rise_time_per, pulse_shape)

N = length(freq);
%Add Gaussian Filter
f_cut = 3*data_rate/2*1e9;
sigma = 1/2/pi/f_cut;
rise_time = 1/data_rate*1000*rise_time_per;
f0 = 320/rise_time*1e9;
for k=1:N
    filter(k) = 1;
    if (pulse_shape == 2)
        filter(k) = 1/(1+1j*freq(k)/f0);
    end
    if (pulse_shape == 3)
        filter(k) = exp(-2*pi*pi*freq(k)*freq(k)*sigma*sigma);
    end
end

% figure(111)
% plot(freq,gaussina_filter);

for i=1:port_num
    for j=1:port_num
        sij = squeeze(sp_matrix(i,j,:));
        sij =sij.*filter.';
        sij(1)=real(sij(1));
        %Extend to negative frequencies
        sij_conj = add_conj(sij);

        df = freq(2) - freq(1);
        dt = 1/(2*freq(end)+df);
        if(pulse_shape == 1)
            pulse = getGaussianPulse(dt,data_rate,2*N-1,rise_time_per);
        else
            pulse = getpulse(dt,data_rate,2*N-1,1.4*rise_time_per);
        end
        for k=1:length(pulse)
            pulse_response_freq(k) = pulse(k)*sij_conj(k);
        end
        time_domain_matrix(i,j,:) = ifft(pulse_response_freq);
        time_ = dt*(0:(length(pulse)-1));
    end
end
