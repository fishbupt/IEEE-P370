function [new_freq, Sdata_interpolated] = dcExtrapolateMatrix(freq,Sdata,port_num)

min_freq = freq(1);
min_freq_norm = norm(Sdata(:,:,1));

for i=1:port_num
    for j=1:port_num
        sij = squeeze(Sdata(i,j,:));
        df = freq(2)-freq(1);
        new_freq = freq;
        
        %DC extrapolation
        if(freq(1) ~= 0)
            %disp('extrapolating to dc ...');
            [new_freq,sij] = dcextrapolation(freq,sij);   
        else
            sij(1) = real(sij(1));
        end
        
        %Interpolate data
        New_N = floor(new_freq(end)/df);
        new_freq_interp = df*(ceil(new_freq(1)/df):New_N)';
        sij = interpolation(new_freq,sij,new_freq_interp);
        new_freq = new_freq_interp;
        Sdata_interpolated(i,j,:) = sij;
    end
end

    for i = 1:min(length(new_freq), length(Sdata(1,1,:)))
        if (new_freq(i) < min_freq);
            [U, D, V] = svd(Sdata_interpolated(:,:,i));
            for k=1:port_num
                if (D(k,k) > max(1,min_freq_norm))
                    D(k,k) = max(1,min_freq_norm);
                end
            end
            Sdata_interpolated(:,:,i) = U*D*V';
        end
    end

