function [Sdata_reciprocal] = createReciprocalMatrix(Sdata,port_num)

for i=1:port_num
    for j=1:port_num
        for k=1:length(Sdata(i,j,:))
            Sdata_reciprocal(i,j,k) = Sdata(j,i,k);
        end
    end
end