function [freq, Sdata_causal, delay_matrix] = createCausalMatrix(freq,Sdata,port_num,data_rate,rise_time_per)

for i=1:port_num
    for j=1:port_num
        sij = squeeze(Sdata(i,j,:));
        for k=1:size(sij)
            if abs(sij(k)) == 0
                sij(k) = 0.00001;
            end
        end
        [causal_component, freq, delay] = getCausalModel(freq,sij,data_rate,rise_time_per);
        Sdata_causal(i,j,:) = causal_component;
        delay_matrix(i,j) = delay; 
    end
end

