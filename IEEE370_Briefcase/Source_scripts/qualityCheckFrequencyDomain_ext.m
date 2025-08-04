function [causality_metric_freq, reciprocity_metric_freq, passivity_metric_freq, PM, RM_ij, CM_ij, PM_ij, CQM_ij, PQM_ij] = qualityCheckFrequencyDomain_ext(Sdata)
%IEEE P370

Nf= size(Sdata, 3);
port_num= size(Sdata, 1);

%Passivity and Reciprocity
A = 1.00001;
B=0.1;
C = 10^(-6);

%passivity
for k=1:port_num
    for m=1:port_num
        for i= 1:Nf
            temp_value(i)= abs(Sdata(k,m,i));
            PM_ij(k, m, i)= temp_value(i);
            if(temp_value(i)> A)
                temp_value(i) = (temp_value(i) - A)/B;
            else
                temp_value(i) = 0;
            end
        end
        PQM_ij(k, m) = max((Nf - sum(temp_value(i))),0)/Nf*100;		
    end
end
clear temp_value


for i=1:Nf
    %passivity
    PM(i) = norm(Sdata(:,:,i));
    
    if(PM(i)>A)
        PW(i) = (PM(i) - A)/B;
    else
        PW(i) = 0;
    end
    
    %reciprocity
    RM(i) = 0;
    for k=1:port_num
        for m=1:port_num
            RM(i) = RM(i) + abs(Sdata(k,m,i) - Sdata(m,k,i));
            RM_ij(k,m,i)= abs(Sdata(k,m,i) - Sdata(m,k,i));
        end
    end
    Ns = port_num*(port_num-1);
    RM(i) = RM(i)/Ns;
    if(RM(i)>C)
        RW(i) = (RM(i) - C)/B;
    else
        RW(i) = 0;
    end
end

passivity_metric_freq = max((Nf - sum(PW)),0)/Nf*100;
reciprocity_metric_freq = max((Nf - sum(RW)),0)/Nf*100;

%Causality
for i=1:port_num
    for j=1:port_num
        TotalR = 0;
        PositiveR = 0;
        for k=1:Nf-2
            Vn = Sdata(i,j,k+1) - Sdata(i,j,k);
            Vn1 = Sdata(i,j,k+2) - Sdata(i,j,k+1);
            R(i,j,k) = real(Vn1)*imag(Vn) - imag(Vn1)*real(Vn);
            CM_ij(i,j,k)=R(i,j,k)./(abs(Vn)*abs(Vn1));
            if(R(i,j,k)>0)
                PositiveR = PositiveR + R(i,j,k);
            end
            TotalR = TotalR + abs(R(i,j,k));
        end
        CQM_ij(i,j) = max(PositiveR/TotalR,0)*100;
    end
end
causality_metric_freq = min(min(CQM_ij));


