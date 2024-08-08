function delay = get_delay(freq,phase_)

delay = 1;

N = length(freq);

for i=1:N
    if(freq(i)>0)
        if (delay > phase_(i)/freq(i)/2/pi)
            delay = phase_(i)/freq(i)/2/pi;
        end
    end
end