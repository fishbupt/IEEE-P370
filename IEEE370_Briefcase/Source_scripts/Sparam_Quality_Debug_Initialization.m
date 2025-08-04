function Sparam_Quality_Debug_Initialization(handles)
% Author: Hansel Dsilva (hansel.dsilva@intel.com) and Se-Jung Moon (se-jung.moon@intel.com) 
% Date: 09/17/2018 

Smat= handles.Smat;
Freq= handles.Freq;
PM= handles.PM;
RM_ij= handles.RM_ij;
CM_ij= handles.CM_ij;
PM_ij= handles.PM_ij;

CQM_ij= handles.CQM_ij;
PQM_ij= handles.PQM_ij;

RM_ij_TD= handles.RM_ij_TD;
CM_ij_TD= handles.CM_ij_TD;
PM_ij_TD= handles.PM_ij_TD;

time_causal= handles.time_causal;
time_domain_causal= handles.time_domain_causal;

time_reciprocal= handles.time_reciprocal;
time_domain_reciprocal= handles.time_domain_reciprocal;

time_passive= handles.time_passive;
time_domain_passive= handles.time_domain_passive;

time_original= handles.time_original;
time_domain_original= handles.time_domain_original;



snp_size= size(Smat, 1);
x_pos= [0:1:snp_size-1]+0.5;
y_pos= x_pos;

plot(handles.axes1, [])
set(handles.axes1,'XTick',[1:size(Smat, 1)]);
set(handles.axes1,'YTick',[1:size(Smat, 2)]);
set(handles.axes1,'xaxisLocation','top');


plot(handles.axes2, [])
set(handles.axes2,'XTick',[1:size(Smat, 1)]);
set(handles.axes2,'YTick',[1:size(Smat, 2)]);
set(handles.axes2,'xaxisLocation','top');


plot(handles.axes3, [])
set(handles.axes3,'XTick',[1:size(Smat, 1)]);
set(handles.axes3,'YTick',[1:size(Smat, 2)]);
set(handles.axes3,'xaxisLocation','top');


plot(handles.axes4, [])
set(handles.axes4,'XTick',[1:size(Smat, 1)]);
set(handles.axes4,'YTick',[1:size(Smat, 2)]);
set(handles.axes4,'xaxisLocation','top');


plot(handles.axes5, [])
set(handles.axes5,'XTick',[1:size(Smat, 1)]);
set(handles.axes5,'YTick',[1:size(Smat, 2)]);
set(handles.axes5,'xaxisLocation','top');


plot(handles.axes6, [])
set(handles.axes6,'XTick',[1:size(Smat, 1)]);
set(handles.axes6,'YTick',[1:size(Smat, 2)]);
set(handles.axes6,'xaxisLocation','top');




%-----------------
for m=1:snp_size
    for n=1:snp_size
        S_name{m,n}= strcat('S', num2str(m), num2str(n));
        S_name_m_n{m,n}= [m, n];
    end   
end
S_name= S_name([size(S_name):-1:1],[1:end]);
S_name_m_n= S_name_m_n([size(S_name_m_n):-1:1],[1:end]);
%-----------------

%Passivity and Reciprocity
A = 1.00001;
B=0.1;
C = 10^(-6);


for m=1:size(RM_ij,1)
    for n=1:size(RM_ij,2)
        for i=1:size(RM_ij,3)
            if ~isnan(RM_ij(m,n,i))
                RM_ij_freq(i)= RM_ij(m,n,i);
            else
                RM_ij_freq(i)= 0;
            end
            
            if(RM_ij_freq(i)>C)
                RM_ij_freq(i) = (RM_ij_freq(i) - C)/B;
            else
                RM_ij_freq(i) = 0;
            end
        end
        RM_ij_total(m,n) = max((size(RM_ij,3) - sum(RM_ij_freq)),0)/size(RM_ij,3)*100;
    end
end


CM_ij_total= CQM_ij;


plot(handles.axes1, [])
axes(handles.axes1);
imagesc(RM_ij(:,:,end));
%imagesc(RM_ij(:,:,1000));
caxis([0 100]); 
for n=1:snp_size
    for m=1:snp_size
        rectangle('Parent', handles.axes1, 'Position',[x_pos(n) y_pos(m) 1 1]);        
    end
end


axis(handles.axes1, [0.5 snp_size+0.5 0.5 snp_size+0.5])

X= get(handles.axes1, 'XTick');
X_str= cellstr(num2str(X'))';
for idx_X= 1:length(X_str)
    if isempty(X_str{idx_X})
        X_str{idx_X}= '';  
    elseif mod(str2num(X_str{idx_X}),1)~=0
        X_str{idx_X}= '';    
    end
end


Y= get(handles.axes1, 'YTick');
Y_str= cellstr(num2str(Y'))';
for idx_Y= 1:length(Y_str)
    if isempty(Y_str{idx_Y})
        Y_str{idx_Y}= '';  
    elseif mod(str2num(Y_str{idx_Y}),1)~=0
        Y_str{idx_Y}= '';    
    end
end

set(handles.axes1,'XtickLabel', X_str);
set(handles.axes1,'YtickLabel',fliplr(Y_str') );
set(handles.axes1,'xaxisLocation','top');
title(' ');


axes_plot(handles.axes1, RM_ij_total, 'RM (i, j) Total', [0 100], 1);
axes_plot(handles.axes2, CM_ij_total, 'CM (i, j) Total', [0 100], 1);
axes_plot(handles.axes3, PQM_ij, 'PM (i, j) Total', [0 100], 1);

axes_plot(handles.axes4, RM_ij_TD.*1e3, 'RM (i, j)', [0 15], 0);
axes_plot(handles.axes5, CM_ij_TD.*1e3, 'CM (i, j)', [0 15], 0);
axes_plot(handles.axes6, PM_ij_TD.*1e3, 'PM (i, j)', [0 15], 0);
set (gcf, 'WindowButtonDownFcn', {@mouseMove, handles});


fprintf('\nFinish Matrix plot.....\n');
end



function axes_plot(handles_plot, matrix_Value, titleH, caxis_value, flipud_value)


snp_size= size(matrix_Value, 1);


x_pos= [0:1:snp_size-1]+0.5;
y_pos= x_pos;


plot(handles_plot, [])
axes(handles_plot);
imagesc(matrix_Value);
if flipud_value==1
    colormap(handles_plot, flipud(parula));
else
    colormap(handles_plot, parula);
end
colorbar
caxis(caxis_value); 
for n=1:snp_size
    for m=1:snp_size
        ABC= rectangle('Parent', handles_plot, 'Position',[x_pos(n) y_pos(m) 1 1]); 
        
    end
end


axis(handles_plot, [0.5 snp_size+0.5 0.5 snp_size+0.5])

X= get(handles_plot, 'XTick');
X_str= cellstr(num2str(X'))';
for idx_X= 1:length(X_str)
    if isempty(X_str{idx_X})
        X_str{idx_X}= '';  
    elseif mod(str2num(X_str{idx_X}),1)~=0
        X_str{idx_X}= '';    
    end
end


Y= get(handles_plot, 'YTick');
Y_str= cellstr(num2str(Y'))';
for idx_Y= 1:length(Y_str)
    if isempty(Y_str{idx_Y})
        Y_str{idx_Y}= '';  
    elseif mod(str2num(Y_str{idx_Y}),1)~=0
        Y_str{idx_Y}= '';    
    end
end

set(handles_plot,'XtickLabel', X_str);
set(handles_plot,'YtickLabel',fliplr(Y_str') );
set(handles_plot,'xaxisLocation','top');
title(titleH);

end