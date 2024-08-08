function mouseMove(object, eventdata, handles)
% Author: Hansel Dsilva (hansel.dsilva@intel.com) and Se-Jung Moon (se-jung.moon@intel.com) 
% Date: 09/17/2018 


snp_size= size(handles.Smat, 1);

set_row_column(handles, handles.axes1, snp_size, 'axes1');
set_row_column(handles, handles.axes2, snp_size, 'axes2');
set_row_column(handles, handles.axes3, snp_size, 'axes3');

set_row_column(handles, handles.axes4, snp_size, 'axes4');
set_row_column(handles, handles.axes5, snp_size, 'axes5');
set_row_column(handles, handles.axes6, snp_size, 'axes6');

% fprintf('\n\n');


function set_row_column(handles, handles_axes, snp_size, str)
C = get(handles_axes, 'CurrentPoint');

x = round(C(1,1));
y = round(C(1,2));
% fprintf('%s S(%f, %f)\n', str, (y), (x));

if x>= 1 && x <= snp_size && y>= 1 && y <= snp_size
%     fprintf('%s S(%d, %d)\n', str, round(y), round(x));
    set(handles.edit_row, 'string', num2str(y));
    set(handles.edit_column, 'string', num2str(x));
end




