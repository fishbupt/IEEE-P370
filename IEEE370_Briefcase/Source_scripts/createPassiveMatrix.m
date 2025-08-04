function [Sdata_passive] = createPassiveMatrix(Sdata,port_num)

    for i = 1:length(Sdata(1,1,:))
        [U, D, V] = svd(Sdata(:,:,i));
        for k=1:port_num
            if (D(k,k) > 1)
                D(k,k)=1;
            end
        end
        Sdata_passive(:,:,i) = U*D*V';
    end
end