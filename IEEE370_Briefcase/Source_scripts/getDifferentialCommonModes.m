function [diff_mode, comm_mode] = getDifferentialCommonModes(Sdata,num_points,port_order)

M = 1.0/sqrt(2.0)*[1 -1 0 0; 1 1 0 0; 0 0 1 -1; 0 0 1 1];
M_inv = inv(M);
p = port_order;
for i=1:num_points
    for k=1:4
        for m=1:4
            Sp_sequential(k,m) = Sdata(p(k),p(m),i);
        end
    end
    diff_comm = M*Sp_sequential*M_inv;
    diff_mode(:,:,i) = [diff_comm(1,1) diff_comm(1,3); diff_comm(3,1) diff_comm(3,3)];
    comm_mode(:,:,i) = [diff_comm(2,2) diff_comm(2,4); diff_comm(4,2) diff_comm(4,4)];  
end
