function varargout = Sparam_Quality_Debug_v0p5(varargin)
% Author: Hansel Dsilva (hansel.dsilva@intel.com) and Se-Jung Moon (se-jung.moon@intel.com) 
% Date: 09/17/2018 

% SPARAM_QUALITY_DEBUG_V0P5 MATLAB code for Sparam_Quality_Debug_v0p5.fig
%      SPARAM_QUALITY_DEBUG_V0P5, by itself, creates a new SPARAM_QUALITY_DEBUG_V0P5 or raises the existing
%      singleton*.
%
%      H = SPARAM_QUALITY_DEBUG_V0P5 returns the handle to a new SPARAM_QUALITY_DEBUG_V0P5 or the handle to
%      the existing singleton*.
%
%      SPARAM_QUALITY_DEBUG_V0P5('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in SPARAM_QUALITY_DEBUG_V0P5.M with the given input arguments.
%
%      SPARAM_QUALITY_DEBUG_V0P5('Property','Value',...) creates a new SPARAM_QUALITY_DEBUG_V0P5 or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before Sparam_Quality_Debug_v0p5_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to Sparam_Quality_Debug_v0p5_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help Sparam_Quality_Debug_v0p5

% Last Modified by GUIDE v2.5 17-Sep-2018 22:11:03

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @Sparam_Quality_Debug_v0p5_OpeningFcn, ...
                   'gui_OutputFcn',  @Sparam_Quality_Debug_v0p5_OutputFcn, ...
                   'gui_LayoutFcn',  [] , ...
                   'gui_Callback',   []);
if nargin && ischar(varargin{1})
    gui_State.gui_Callback = str2func(varargin{1});
end

if nargout
    [varargout{1:nargout}] = gui_mainfcn(gui_State, varargin{:});
else
    gui_mainfcn(gui_State, varargin{:});
end
% End initialization code - DO NOT EDIT


% --- Executes just before Sparam_Quality_Debug_v0p5 is made visible.
function Sparam_Quality_Debug_v0p5_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to Sparam_Quality_Debug_v0p5 (see VARARGIN)

% Choose default command line output for Sparam_Quality_Debug_v0p5
handles.output = hObject;

handles.Smat= varargin{1};
handles.Freq= varargin{2};
handles.PM= varargin{3};
handles.RM_ij= varargin{4};
handles.CM_ij= varargin{5};
handles.PM_ij= varargin{6};

handles.CQM_ij= varargin{7}; 
handles.PQM_ij= varargin{8};


handles.CQM_FD= varargin{9};
handles.RQM_FD= varargin{10};
handles.PQM_FD= varargin{11};

handles.CQM_TD= varargin{12};
handles.RQM_TD= varargin{13};
handles.PQM_TD= varargin{14};
handles.RM_ij_TD= varargin{15};
handles.CM_ij_TD= varargin{16};
handles.PM_ij_TD= varargin{17};


handles.time_causal= varargin{18};
handles.time_domain_causal= varargin{19};

handles.time_reciprocal= varargin{20};
handles.time_domain_reciprocal= varargin{21};

handles.time_passive= varargin{22};
handles.time_domain_passive= varargin{23};

handles.time_original= varargin{24};
handles.time_domain_original= varargin{25};



handles.figure100= {};
handles.figure101= {};
handles.figure102= {};
handles.figure103= {};


set(handles.edit_CQM_fd, 'string', handles.CQM_FD);
set(handles.edit_RQM_fd, 'string', handles.RQM_FD);
set(handles.edit_PQM_fd, 'string', handles.PQM_FD);

set(handles.edit_CQM_td, 'string', [num2str(handles.CQM_TD), ' mV']);
set(handles.edit_RQM_td, 'string', [num2str(handles.RQM_TD), ' mV']);
set(handles.edit_PQM_td, 'string', [num2str(handles.PQM_TD), ' mV']);




Sparam_Quality_Debug_Initialization(handles);

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes Sparam_Quality_Debug_v0p5 wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = Sparam_Quality_Debug_v0p5_OutputFcn(hObject, eventdata, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;


% --- Executes on button press in pushbutton_plot_Sparameter.
function pushbutton_plot_Sparameter_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton_plot_Sparameter (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)



temp_idx= get(handles.popupmenu_sparameter_plot, 'value');
Smat= handles.Smat;
Freq= handles.Freq;
row= str2num(get(handles.edit_row, 'string'));
column= str2num(get(handles.edit_column, 'string'));


if temp_idx==1
    if ishandle(100)~=1% check if figure(N) exists
%         close(figure(100));
        handles.figure100= {};
    end
    figure(100)
    hold on;
    plot( Freq./1e9, abs(squeeze(Smat(row, column, :) ) ), 'color', rand(1,3), 'linewidth', 2 ); 
    handles.figure100= [handles.figure100, ['S', '(', num2str(row), ' ,', num2str(column), ')'] ];
    legend(handles.figure100);
    grid on;
    box on;
    ylabel('Magnitude (abs)');
    xlabel('Frequency (GHz)');
elseif temp_idx==2
    if ishandle(101)~=1% check if figure(N) exists
%         close(figure(101));
        handles.figure101= {};
    end
    figure(101)
    hold on;
    plot( Freq./1e9, 20*log10( abs(squeeze(Smat(row, column, :) ) ) ), 'color', rand(1,3), 'linewidth', 2 );
    handles.figure101= [handles.figure101, ['S', '(', num2str(row), ' ,', num2str(column), ')'] ];
    legend(handles.figure101);
    grid on;
    box on;
    ylabel('Magnitude (dB)');
    xlabel('Frequency (GHz)');
elseif temp_idx==3
    if ishandle(102)~=1% check if figure(N) exists
%         close(figure(102));
        handles.figure102= {};
    end
    figure(102)
    hold on;
    plot( Freq./1e9,  angle(squeeze(Smat(row, column, :) ) ) , 'color', rand(1,3), 'linewidth', 2 );
    handles.figure102= [handles.figure102, ['S', '(', num2str(row), ' ,', num2str(column), ')'] ];
    legend(handles.figure102);
    grid on;
    box on;
    ylabel('Angle (radian)');
    xlabel('Frequency (GHz)');
elseif temp_idx==4
    if ishandle(103)~=1% check if figure(N) exists
%         close(figure(103));
        handles.figure103= {};
    end
    figure(103)
    hold on;
    plot( Freq./1e9,  unwrap(angle(squeeze(Smat(row, column, :) ) ) ), 'color', rand(1,3), 'linewidth', 2 );
    handles.figure103= [handles.figure103, ['S', '(', num2str(row), ' ,', num2str(column), ')'] ];
    legend(handles.figure103);
    grid on;
    box on;
    ylabel('Unwrap angle (radian)');
    xlabel('Frequency (GHz)');
end
figure(gcf)
set(findall(gca, 'Type', 'Line'),'LineWidth',2);
fig=gcf;
set(findall(fig,'-property','FontSize'),'FontSize',20);
guidata(hObject, handles);


% --- Executes on button press in pushbutton_RM_ij.
function pushbutton_RM_ij_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton_RM_ij (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

RM_ij= handles.RM_ij;
row= str2num(get(handles.edit_row, 'string'));
column= str2num(get(handles.edit_column, 'string'));
Freq= handles.Freq;

if ishandle(300)==1% check if figure(N) exists
    close(figure(300));
end

figure(300)
hold on;
plot(Freq./1e9, squeeze(RM_ij(row, column,:)), 'color', rand(1,3) );
grid on;
box on;
ylabel('RM (i, j) Total');
xlabel('Frequency (GHz)');
title(['RM(', num2str(row), ',', num2str(column), ')']);
figure(gcf)
set(findall(gca, 'Type', 'Line'),'LineWidth',2);
fig=gcf;
set(findall(fig,'-property','FontSize'),'FontSize',20);

% --- Executes on button press in pushbutton_CM_ij.
function pushbutton_CM_ij_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton_CM_ij (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

CM_ij= handles.CM_ij;
row= str2num(get(handles.edit_row, 'string'));
column= str2num(get(handles.edit_column, 'string'));
Freq= handles.Freq;

if ishandle(500)==1% check if figure(N) exists
    close(figure(500));
end

figure(500)
hold on;
plot(Freq(1:end-2)./1e9, squeeze(CM_ij(row, column,:)), 'color', rand(1,3) );
grid on;
box on;
ylabel('CM (i, j) Total');
xlabel('Frequency (GHz)');
title(['CM(', num2str(row), ',', num2str(column), ')']);
figure(gcf)
set(findall(gca, 'Type', 'Line'),'LineWidth',2);
fig=gcf;
set(findall(fig,'-property','FontSize'),'FontSize',20);

% --- Executes on button press in pushbutton_PM_ij.
function pushbutton_PM_ij_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton_PM_ij (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% PM_ij= handles.PM_ij;
row= str2num(get(handles.edit_row, 'string'));
column= str2num(get(handles.edit_column, 'string'));
Smat= handles.Smat;
Freq= handles.Freq;

if ishandle(200)==1% check if figure(N) exists
    close(figure(200));
end

figure(200)
hold on;
plot(Freq./1e9, 20*log10(abs(squeeze(Smat(row, column, :)))), 'color', rand(1,3) );
hold on;
plot(Freq./1e9, zeros(length(Smat), 1), 'r')
title(['PM(', num2str(row), ',', num2str(column), ')']);
grid on;
box on;
ylabel('PM');
xlabel('Frequency (GHz)');
figure(gcf)
set(findall(gca, 'Type', 'Line'),'LineWidth',2);
fig=gcf;
set(findall(fig,'-property','FontSize'),'FontSize',20);


% --- Executes on button press in pushbutton_PM.
function pushbutton_PM_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton_PM (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

PM= handles.PM;
row= str2num(get(handles.edit_row, 'string'));
column= str2num(get(handles.edit_column, 'string'));
Freq= handles.Freq;

if ishandle(400)==1% check if figure(N) exists
    close(figure(400));
end

figure(400)
plot(Freq./1e9, PM, 'color', 'b');
grid on;
box on;
ylabel('PM');
xlabel('Frequency (GHz)');
figure(gcf)
set(findall(gca, 'Type', 'Line'),'LineWidth',2);
fig=gcf;
set(findall(fig,'-property','FontSize'),'FontSize',20);

function edit_row_Callback(hObject, ~, handles)
% hObject    handle to edit_row (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit_row as text
%        str2double(get(hObject,'String')) returns contents of edit_row as a double


% --- Executes during object creation, after setting all properties.
function edit_row_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit_row (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit_column_Callback(hObject, eventdata, handles)
% hObject    handle to edit_column (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit_column as text
%        str2double(get(hObject,'String')) returns contents of edit_column as a double


% --- Executes during object creation, after setting all properties.
function edit_column_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit_column (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in popupmenu_sparameter_plot.
function popupmenu_sparameter_plot_Callback(hObject, eventdata, handles)
% hObject    handle to popupmenu_sparameter_plot (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns popupmenu_sparameter_plot contents as cell array
%        contents{get(hObject,'Value')} returns selected item from popupmenu_sparameter_plot


% --- Executes during object creation, after setting all properties.
function popupmenu_sparameter_plot_CreateFcn(hObject, eventdata, handles)
% hObject    handle to popupmenu_sparameter_plot (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in pushbutton_PM_t.
function pushbutton_PM_t_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton_PM_t (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)


% --- Executes on button press in pushbutton_PM_ij_t.
function pushbutton_PM_ij_t_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton_PM_ij_t (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% 
% handles.time_causal= varargin{16};
% handles.time_domain_causal= varargin{17};
% 
% handles.time_reciprocal= varargin{18};
% handles.time_domain_reciprocal= varargin{19};
% 
% handles.time_passive= varargin{20};
% handles.time_domain_passive= varargin{21};
% 
% handles.time_original= varargin{22};
% handles.time_domain_original= varargin{23};


% PM_ij= handles.PM_ij;
row= str2num(get(handles.edit_row, 'string'));
column= str2num(get(handles.edit_column, 'string'));
% Smat= handles.Smat;
% Freq= handles.Freq;
% close(202)

if ishandle(201)==1% check if figure(N) exists
    close(figure(201));
end

figure(201)
% plot(handles.time_causal.*1e9, squeeze(handles.time_domain_causal(row, column, :)), 'r' );
% plot((handles.time_causal- handles.time_causal(end)+ 2*4.7031e-09).*1e9, squeeze(handles.time_domain_causal(row, column, :)), 'r' );
plot(handles.time_original.*1e9, squeeze(handles.time_domain_original(row, column, :)), 'b' );
hold on;
plot(handles.time_passive.*1e9, squeeze(handles.time_domain_passive(row, column, :)), '--r' );
grid on;
legend('Original', 'Passivity Enforced');
title(['S(', num2str(row), ',', num2str(column), ')']);
box on;
ylabel('Voltage (mV)');
xlabel('time (nsec)');
figure(gcf)
set(findall(gca, 'Type', 'Line'),'LineWidth',2);
fig=gcf;
set(findall(fig,'-property','FontSize'),'FontSize',20);



% --- Executes on button press in pushbutton_CM_ij_t.
function pushbutton_CM_ij_t_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton_CM_ij_t (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% 
% handles.time_causal= varargin{16};
% handles.time_domain_causal= varargin{17};
% 
% handles.time_reciprocal= varargin{18};
% handles.time_domain_reciprocal= varargin{19};
% 
% handles.time_passive= varargin{20};
% handles.time_domain_passive= varargin{21};
% 
% handles.time_original= varargin{22};
% handles.time_domain_original= varargin{23};


% PM_ij= handles.PM_ij;
row= str2num(get(handles.edit_row, 'string'));
column= str2num(get(handles.edit_column, 'string'));
% Smat= handles.Smat;
% Freq= handles.Freq;
% close(202)
figure(203)
% plot(handles.time_causal.*1e9, squeeze(handles.time_domain_causal(row, column, :)), 'r' );
% plot((handles.time_causal- handles.time_causal(end)+ 2*4.7031e-09).*1e9, squeeze(handles.time_domain_causal(row, column, :)), 'r' );
plot(handles.time_original.*1e9, squeeze(handles.time_domain_original(row, column, :)), 'b' );
hold on;
plot(handles.time_causal.*1e9, squeeze(handles.time_domain_causal(row, column, :)), '--r' );
grid on;
legend('Original', 'Casuality Enforced');
title(['S(', num2str(row), ',', num2str(column), ')']);
box on;
ylabel('Voltage (mV)');
xlabel('time (nsec)');
figure(gcf)
set(findall(gca, 'Type', 'Line'),'LineWidth',2);
fig=gcf;
set(findall(fig,'-property','FontSize'),'FontSize',20);

% --- Executes on button press in pushbutton_RM_ij_t.
function pushbutton_RM_ij_t_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton_RM_ij_t (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% 
% handles.time_causal= varargin{16};
% handles.time_domain_causal= varargin{17};
% 
% handles.time_reciprocal= varargin{18};
% handles.time_domain_reciprocal= varargin{19};
% 
% handles.time_passive= varargin{20};
% handles.time_domain_passive= varargin{21};
% 
% handles.time_original= varargin{22};
% handles.time_domain_original= varargin{23};


% PM_ij= handles.PM_ij;
row= str2num(get(handles.edit_row, 'string'));
column= str2num(get(handles.edit_column, 'string'));
% Smat= handles.Smat;
% Freq= handles.Freq;
if ishandle(301)==1% check if figure(N) exists
    close(figure(301));
end

figure(301)
% plot(handles.time_causal.*1e9, squeeze(handles.time_domain_causal(row, column, :)), 'r' );
% plot((handles.time_causal- handles.time_causal(end)+ 2*4.7031e-09).*1e9, squeeze(handles.time_domain_causal(row, column, :)), 'r' );
plot(handles.time_original.*1e9, squeeze(handles.time_domain_original(row, column, :)), 'b' );
hold on;
plot(handles.time_reciprocal.*1e9, squeeze(handles.time_domain_reciprocal(row, column, :)), '--r' );
grid on;
legend('Original', 'Reciprocity Enforced');
title(['S(', num2str(row), ',', num2str(column), ')']);
box on;
ylabel('Voltage (mV)');
xlabel('time (nsec)');
figure(gcf)
set(findall(gca, 'Type', 'Line'),'LineWidth',2);
fig=gcf;
set(findall(fig,'-property','FontSize'),'FontSize',20);


% --- Executes on mouse press over axes background.
function axes1_ButtonDownFcn(hObject, eventdata, handles)
% hObject    handle to axes1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% coord = get(hObject, 'CurrentPoint') %No semicolon so it is displayed
% pts = coord(1,1:2)



function edit_RQM_td_Callback(hObject, eventdata, handles)
% hObject    handle to edit_RQM_td (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit_RQM_td as text
%        str2double(get(hObject,'String')) returns contents of edit_RQM_td as a double


% --- Executes during object creation, after setting all properties.
function edit_RQM_td_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit_RQM_td (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit_CQM_td_Callback(hObject, eventdata, handles)
% hObject    handle to edit_CQM_td (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit_CQM_td as text
%        str2double(get(hObject,'String')) returns contents of edit_CQM_td as a double


% --- Executes during object creation, after setting all properties.
function edit_CQM_td_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit_CQM_td (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit_PQM_td_Callback(hObject, eventdata, handles)
% hObject    handle to edit_PQM_td (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit_PQM_td as text
%        str2double(get(hObject,'String')) returns contents of edit_PQM_td as a double


% --- Executes during object creation, after setting all properties.
function edit_PQM_td_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit_PQM_td (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit_PQM_fd_Callback(hObject, eventdata, handles)
% hObject    handle to edit_PQM_fd (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit_PQM_fd as text
%        str2double(get(hObject,'String')) returns contents of edit_PQM_fd as a double


% --- Executes during object creation, after setting all properties.
function edit_PQM_fd_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit_PQM_fd (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit_CQM_fd_Callback(hObject, eventdata, handles)
% hObject    handle to edit_CQM_fd (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit_CQM_fd as text
%        str2double(get(hObject,'String')) returns contents of edit_CQM_fd as a double


% --- Executes during object creation, after setting all properties.
function edit_CQM_fd_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit_CQM_fd (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit_RQM_fd_Callback(hObject, eventdata, handles)
% hObject    handle to edit_RQM_fd (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit_RQM_fd as text
%        str2double(get(hObject,'String')) returns contents of edit_RQM_fd as a double


% --- Executes during object creation, after setting all properties.
function edit_RQM_fd_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit_RQM_fd (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
