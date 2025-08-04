function varargout = Intel_Sparameter_Quality_Checker_1_0_0(varargin)
% Author: Hansel Dsilva (hansel.dsilva@intel.com) and Se-Jung Moon (se-jung.moon@intel.com) 
% Date: 09/17/2018 

% INTEL_SPARAMETER_QUALITY_CHECKER_1_0_0 MATLAB code for Intel_Sparameter_Quality_Checker_1_0_0.fig
%      INTEL_SPARAMETER_QUALITY_CHECKER_1_0_0, by itself, creates a new INTEL_SPARAMETER_QUALITY_CHECKER_1_0_0 or raises the existing
%      singleton*.
%
%      H = INTEL_SPARAMETER_QUALITY_CHECKER_1_0_0 returns the handle to a new INTEL_SPARAMETER_QUALITY_CHECKER_1_0_0 or the handle to
%      the existing singleton*.
%
%      INTEL_SPARAMETER_QUALITY_CHECKER_1_0_0('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in INTEL_SPARAMETER_QUALITY_CHECKER_1_0_0.M with the given input arguments.
% _1_0_0('Property','Value',...) creates a new INTEL_SPARAMETER_QUALITY_CHECKER_1_0_0 or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before Intel_Sparameter_Quality_Checker_1_0_0_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to Intel_Sparameter_Quality_Checker_1_0_0_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help Intel_Sparameter_Quality_Checker_1_0_0

% Last Modified by GUIDE v2.5 22-Feb-2021 21:16:21

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @Intel_Sparameter_Quality_Checker_1_0_0_OpeningFcn, ...
                   'gui_OutputFcn',  @Intel_Sparameter_Quality_Checker_1_0_0_OutputFcn, ...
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


% --- Executes just before Intel_Sparameter_Quality_Checker_1_0_0 is made visible.
function Intel_Sparameter_Quality_Checker_1_0_0_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to Intel_Sparameter_Quality_Checker_1_0_0 (see VARARGIN)

% Choose default command line output for Intel_Sparameter_Quality_Checker_1_0_0
handles.output = hObject;

global path Matlab_main_path
path= pwd;
Matlab_main_path= pwd;

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes Intel_Sparameter_Quality_Checker_1_0_0 wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = Intel_Sparameter_Quality_Checker_1_0_0_OutputFcn(hObject, eventdata, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;



function edit_filename_Callback(hObject, eventdata, handles)
% hObject    handle to edit_filename (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit_filename as text
%        str2double(get(hObject,'String')) returns contents of edit_filename as a double


% --- Executes during object creation, after setting all properties.
function edit_filename_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit_filename (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in pushbutton_Add.
function pushbutton_Add_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton_Add (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

global path Matlab_main_path

if ~isempty(path)
    handles.contents = cellstr(get(handles.listbox1,'String'));
    cd(path)
    [filename, pathname] = uigetfile('*.s*p','File Selector', 'multiselec', 'off');
    cd(Matlab_main_path)
    filename= [pathname, filename];
    
    %1. ischar()= if single file selected, filename= char;
    %2. iscellstr()= if multiple file selected, filename= {'AAA.s4p', 'BBB.s4p', 'CCCC.s4p'}; i.e. cell
    %3. if no file selected, filename= 0;
    if iscellstr(filename) || ischar(filename)
        cell_filename= [handles.contents; cellstr(filename)'];
        
        m= 1;
        temp_delete= [];
        for n=1:size(cell_filename,1)
            if strcmp(cell_filename{n,1}, '');
                temp_delete(m,1)= n;
                m= m+1;
            end
        end
        cell_filename(temp_delete)= [];
        
        handles.contents= cell_filename;
        
        set(handles.listbox1, 'String', handles.contents);
        if length(handles.listbox1)-length(filename)<=0
            set(handles.listbox1, 'Value', 1);
        else
            set(handles.listbox1, 'Value', length(handles.contents)-length(filename));
        end
        guidata(hObject, handles);
    end
end


function edit_config_file_Callback(hObject, eventdata, handles)
% hObject    handle to edit_config_file (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit_config_file as text
%        str2double(get(hObject,'String')) returns contents of edit_config_file as a double


% --- Executes during object creation, after setting all properties.
function edit_config_file_CreateFcn(hObject, eventdata, ~)
% hObject    handle to edit_config_file (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit_revision_Callback(hObject, eventdata, handles)
% hObject    handle to edit_revision (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit_revision as text
%        str2double(get(hObject,'String')) returns contents of edit_revision as a double


% --- Executes during object creation, after setting all properties.
function edit_revision_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit_revision (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit_comment_Callback(hObject, eventdata, handles)
% hObject    handle to edit_comment (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit_comment as text
%        str2double(get(hObject,'String')) returns contents of edit_comment as a double


% --- Executes during object creation, after setting all properties.
function edit_comment_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit_comment (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


%Close all message boxes
allHandle = allchild(0);
allTag = get(allHandle, 'Tag');
isMsgbox = strncmp(allTag, 'Msgbox_', 7);
delete(allHandle(isMsgbox));
    
    
function edit_port_configuration_Callback(hObject, eventdata, handles)
% hObject    handle to edit_port_configuration (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit_port_configuration as text
%        str2double(get(hObject,'String')) returns contents of edit_port_configuration as a double


% --- Executes during object creation, after setting all properties.
function edit_port_configuration_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit_port_configuration (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in browse_config_txt.
function browse_config_txt_Callback(hObject, eventdata, handles)
% hObject    handle to browse_config_txt (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

[filename, pathname] = uigetfile('*.txt','Select the configuration.txt file...', 'multiselec', 'off');
if pathname~=0
    set(handles.edit_config_file, 'string', [pathname, filename]);
else
    fprintf('\nNo configuration file selected.\n');
    set(handles.edit_config_file, 'string', '');
end

% --- Executes on button press in pushbutton_Analyze.
function pushbutton_Analyze_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton_Analyze (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)


temp_index= get(handles.listbox1, 'value');
temp_string= get(handles.listbox1, 'string');
Filename= temp_string{temp_index};
clear temp_index temp_string

handle_Msgbox = msgbox('Please wait...');

idx_slash= strfind(Filename, '\');

if ~isempty(idx_slash)
    idx_slash= idx_slash(end)+1;
else
    idx_slash= 1;
end

export_name= strrep(Filename(idx_slash:end), ',', '_');

fprintf('\nBegin reading S-parameter file...\n')
Smat= touchread2(Filename);
clear Filename;

Freq= Smat.Freq;
Zref= Smat.Zref;
nprt= Smat.nprt;
Smat= Smat.S_Parameters;
fprintf('\nFinished reading S-parameter file...\n');


fprintf('\nBegin running s-parameter quality check...\n');

%[CQM, RQM, PQM] = qualityCheckFrequencyDomain(Smat); %ischar(filename)%single
[CQM, RQM, PQM, PM, RM_ij, CM_ij, PM_ij, CQM_ij, PQM_ij] = qualityCheckFrequencyDomain_ext(Smat);
% CQM= round(CQM, 2);
% RQM= round(RQM, 2);
% PQM= round(PQM, 2);

if CQM<20
    CQM= [num2str(CQM), ' ',  '(BAD)'];
elseif CQM>=20 && CQM<50
    CQM= [num2str(CQM), ' ',  '(Inconclusive)'];
elseif CQM>=50 && CQM<80
    CQM= [num2str(CQM), ' ',  '(Acceptable)'];
elseif CQM>=80 && CQM<=100
    CQM= [num2str(CQM), ' ',  '(Good)'];
end

if PQM<80
    PQM= [num2str(PQM), ' ',  '(BAD)'];
elseif PQM>=80 && PQM<99
    PQM= [num2str(PQM), ' ',  '(Inconclusive)'];
elseif PQM>=99 && PQM<99.9
    PQM= [num2str(PQM), ' ',  '(Acceptable)'];
elseif PQM>=99.9 && PQM<=100
    PQM= [num2str(PQM), ' ',  '(Good)'];
end

if RQM<80
    RQM= [num2str(RQM), ' ',  '(BAD)'];
elseif RQM>=80 && RQM<99
    RQM= [num2str(RQM), ' ',  '(Inconclusive)'];
elseif RQM>=99 && RQM<99.9
    RQM= [num2str(RQM), ' ',  '(Acceptable)'];
elseif RQM>=99.9 && RQM<=100
    RQM= [num2str(RQM), ' ',  '(Good)'];
end
fprintf('\nFinsihed running s-parameter quality check...\n');


fprintf('\nStarting SQM in TD\n');
data_rate=str2num(get(handles.edit28, 'string'));
sample_per_UI=str2num(get(handles.edit32, 'string'));
rise_per=str2num(get(handles.edit31, 'string'))*0.001/(1/data_rate); % ratio of rise time to UI
pulse_shape=str2num(get(handles.edit29, 'string'));
extrapolation_method=str2num(get(handles.edit30, 'string'));
CQM_TD=0;
RQM_TD=0;
PQM_TD=0;

[CQM_TD, RQM_TD, PQM_TD, RM_ij_TD, CM_ij_TD, PM_ij_TD,...
    time_causal, time_domain_causal,...
    time_reciprocal, time_domain_reciprocal,...
    time_passive, time_domain_passive, ...
    time_original, time_domain_original] = qualityCheck(Freq',Smat,nprt,data_rate,sample_per_UI,rise_per,pulse_shape,extrapolation_method,1);

CQM_TD=CQM_TD/2;
RQM_TD=RQM_TD/2;
PQM_TD=PQM_TD/2;


% CQM_TD= round(CQM_TD, 2);
% RQM_TD= round(RQM_TD, 2);
% PQM_TD= round(PQM_TD, 2);


if CQM_TD>15
    CQM_TD= [num2str(CQM_TD), 'mV', ' ',  '(BAD)'];
elseif CQM_TD<=15 && CQM_TD>10
    CQM_TD= [num2str(CQM_TD), 'mV', ' ',  '(Inconclusive)'];
elseif CQM_TD<=10 && CQM_TD>5
    CQM_TD= [num2str(CQM_TD), 'mV', ' ',  '(Acceptable)'];
elseif CQM_TD<=5 && CQM_TD>=0
    CQM_TD= [num2str(CQM_TD), 'mV', ' ',  '(Good)'];
end

if PQM_TD>15
    PQM_TD= [num2str(PQM_TD), 'mV', ' ',  '(BAD)'];
elseif PQM_TD<=15 && PQM_TD>10
    PQM_TD= [num2str(PQM_TD), 'mV', ' ',  '(Inconclusive)'];
elseif PQM_TD<=10 && PQM_TD>5
    PQM_TD= [num2str(PQM_TD), 'mV', ' ',  '(Acceptable)'];
elseif PQM_TD<=5 && PQM_TD>=0
    PQM_TD= [num2str(PQM_TD), 'mV', ' ',  '(Good)'];
end

if RQM_TD>15
    RQM_TD= [num2str(RQM_TD), 'mV', ' ',  '(BAD)'];
elseif RQM_TD<=15 && RQM_TD>10
    RQM_TD= [num2str(RQM_TD), 'mV', ' ',  '(Inconclusive)'];
elseif RQM_TD<=10 && RQM_TD>5
    RQM_TD= [num2str(RQM_TD), 'mV', ' ',  '(Acceptable)'];
elseif RQM_TD<=5 && RQM_TD>=0
    RQM_TD= [num2str(RQM_TD), 'mV', ' ',  '(Good)'];
end


set(handles.edit_3, 'string', [num2str(PQM)]);
set(handles.edit_4, 'string', [num2str(CQM)]);
set(handles.edit_5, 'string', [num2str(RQM)]);

set(handles.edit_12, 'string', [num2str(PQM_TD)]);
set(handles.edit_13, 'string', [num2str(CQM_TD)]);
set(handles.edit_14, 'string', [num2str(RQM_TD)]);

Sparam_Quality_Debug_v0p5(Smat, Freq, PM, RM_ij, CM_ij, PM_ij, CQM_ij, PQM_ij, CQM, RQM, PQM, CQM_TD, RQM_TD, PQM_TD, RM_ij_TD, CM_ij_TD, PM_ij_TD,...
    time_causal, time_domain_causal,...
    time_reciprocal, time_domain_reciprocal,...
    time_passive, time_domain_passive, ...
    time_original, time_domain_original);



%Close all message boxes
allHandle = allchild(0);
allTag = get(allHandle, 'Tag');
isMsgbox = strncmp(allTag, 'Msgbox_', 7);
delete(allHandle(isMsgbox));





function edit_1_Callback(hObject, eventdata, handles)
% hObject    handle to edit_1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit_1 as text
%        str2double(get(hObject,'String')) returns contents of edit_1 as a double


% --- Executes during object creation, after setting all properties.
function edit_1_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit_1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit_2_Callback(hObject, eventdata, handles)
% hObject    handle to edit_2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit_2 as text
%        str2double(get(hObject,'String')) returns contents of edit_2 as a double


% --- Executes during object creation, after setting all properties.
function edit_2_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit_2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit_3_Callback(hObject, eventdata, handles)
% hObject    handle to edit_3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit_3 as text
%        str2double(get(hObject,'String')) returns contents of edit_3 as a double


% --- Executes during object creation, after setting all properties.
function edit_3_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit_3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit_4_Callback(hObject, eventdata, handles)
% hObject    handle to edit_4 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit_4 as text
%        str2double(get(hObject,'String')) returns contents of edit_4 as a double


% --- Executes during object creation, after setting all properties.
function edit_4_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit_4 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit_5_Callback(hObject, eventdata, handles)
% hObject    handle to edit_5 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit_5 as text
%        str2double(get(hObject,'String')) returns contents of edit_5 as a double


% --- Executes during object creation, after setting all properties.
function edit_5_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit_5 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes during object creation, after setting all properties.
function pushbutton_Analyze_CreateFcn(hObject, eventdata, handles)
% hObject    handle to pushbutton_Analyze (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called



function edit_6_Callback(hObject, eventdata, handles)
% hObject    handle to edit_6 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit_6 as text
%        str2double(get(hObject,'String')) returns contents of edit_6 as a double


% --- Executes during object creation, after setting all properties.
function edit_6_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit_6 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit_7_Callback(hObject, eventdata, handles)
% hObject    handle to edit_7 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit_7 as text
%        str2double(get(hObject,'String')) returns contents of edit_7 as a double


% --- Executes during object creation, after setting all properties.
function edit_7_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit_7 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit_8_Callback(hObject, eventdata, handles)
% hObject    handle to edit_8 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit_8 as text
%        str2double(get(hObject,'String')) returns contents of edit_8 as a double


% --- Executes during object creation, after setting all properties.
function edit_8_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit_8 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit_9_Callback(hObject, eventdata, handles)
% hObject    handle to edit_9 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit_9 as text
%        str2double(get(hObject,'String')) returns contents of edit_9 as a double


% --- Executes during object creation, after setting all properties.
function edit_9_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit_9 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit_10_Callback(hObject, eventdata, handles)
% hObject    handle to edit_10 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit_10 as text
%        str2double(get(hObject,'String')) returns contents of edit_10 as a double


% --- Executes during object creation, after setting all properties.
function edit_10_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit_10 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit_11_Callback(hObject, eventdata, handles)
% hObject    handle to edit_11 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit_11 as text
%        str2double(get(hObject,'String')) returns contents of edit_11 as a double


% --- Executes during object creation, after setting all properties.
function edit_11_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit_11 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit18_Callback(hObject, eventdata, handles)
% hObject    handle to edit18 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit18 as text
%        str2double(get(hObject,'String')) returns contents of edit18 as a double


% --- Executes during object creation, after setting all properties.
function edit18_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit18 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit10_Callback(hObject, eventdata, handles)
% hObject    handle to edit_10 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit_10 as text
%        str2double(get(hObject,'String')) returns contents of edit_10 as a double


% --- Executes during object creation, after setting all properties.
function edit10_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit_10 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



% function edit_12_Callback(hObject, eventdata, handles)
% % hObject    handle to edit_12 (see GCBO)
% % eventdata  reserved - to be defined in a future version of MATLAB
% % handles    structure with handles and user data (see GUIDATA)
% 
% % Hints: get(hObject,'String') returns contents of edit_12 as text
% %        str2double(get(hObject,'String')) returns contents of edit_12 as a double
% 


%function edit_13_Callback(hObject, eventdata, handles)
% hObject    handle to edit_13 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit_13 as text
%        str2double(get(hObject,'String')) returns contents of edit_13 as a double



% function edit27_Callback(hObject, eventdata, handles)
% % hObject    handle to edit_14 (see GCBO)
% % eventdata  reserved - to be defined in a future version of MATLAB
% % handles    structure with handles and user data (see GUIDATA)
% 
% % Hints: get(hObject,'String') returns contents of edit_14 as text
% %        str2double(get(hObject,'String')) returns contents of edit_14 as a double
% 


function edit28_Callback(hObject, eventdata, handles)
% hObject    handle to edit28 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit28 as text
%        str2double(get(hObject,'String')) returns contents of edit28 as a double


% --- Executes during object creation, after setting all properties.
function edit28_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit28 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit31_Callback(hObject, eventdata, handles)
% hObject    handle to edit31 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit31 as text
%        str2double(get(hObject,'String')) returns contents of edit31 as a double


% --- Executes during object creation, after setting all properties.
function edit31_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit31 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit32_Callback(hObject, eventdata, handles)
% hObject    handle to edit32 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit32 as text
%        str2double(get(hObject,'String')) returns contents of edit32 as a double


% --- Executes during object creation, after setting all properties.
function edit32_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit32 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit29_Callback(hObject, eventdata, handles)
% hObject    handle to edit29 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit29 as text
%        str2double(get(hObject,'String')) returns contents of edit29 as a double


% --- Executes during object creation, after setting all properties.
function edit29_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit29 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit30_Callback(hObject, eventdata, handles)
% hObject    handle to edit30 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit30 as text
%        str2double(get(hObject,'String')) returns contents of edit30 as a double


% --- Executes during object creation, after setting all properties.
function edit30_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit30 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes during object creation, after setting all properties.
% function edit_13_CreateFcn(hObject, eventdata, handles)
% % hObject    handle to edit_13 (see GCBO)
% % eventdata  reserved - to be defined in a future version of MATLAB
% % handles    empty - handles not created until after all CreateFcns called
% 
% % Hint: edit controls usually have a white background on Windows.
% %       See ISPC and COMPUTER.
% if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
%     set(hObject,'BackgroundColor','white');
% end



function edit_14_Callback(hObject, eventdata, handles)
% hObject    handle to edit_14 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit_14 as text
%        str2double(get(hObject,'String')) returns contents of edit_14 as a double


% --- Executes during object creation, after setting all properties.
function edit_14_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit_14 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes during object creation, after setting all properties.
function edit_13_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit_13 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes during object creation, after setting all properties.
function edit_12_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit_12 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in listbox1.
function listbox1_Callback(hObject, eventdata, handles)
% hObject    handle to listbox1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns listbox1 contents as cell array
%        contents{get(hObject,'Value')} returns selected item from listbox1


% --- Executes during object creation, after setting all properties.
function listbox1_CreateFcn(hObject, eventdata, handles)
% hObject    handle to listbox1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: listbox controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end





% --- Executes on button press in pushbutton_delete.
function pushbutton_delete_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton_delete (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)


nx = get(handles.listbox1,'Value');
xheader=get(handles.listbox1,'String');
udata=get(handles.listbox1,'UserData');

if isempty(xheader)
    %Do nothing
elseif length(xheader)==1
    set(handles.listbox1,'String','');
    %set(handles.listbox1,'UserData',[]);
    set(handles.listbox1,'Value',1);
else
    new_header = char(xheader);
    index = get(handles.listbox1,'Value');
    new_header(index,:) = [];
    if index==1
        set(handles.listbox1,'Value',index);
    elseif min(index)-1==0
        set(handles.listbox1,'Value',1);
    else
        set(handles.listbox1,'Value',min(index)-1);
    end
    set(handles.listbox1,'string',cellstr(new_header));
    %set(handles.listbox1,'UserData', [])
end
handles.contents = cellstr(get(handles.listbox1,'String'));
guidata(hObject, handles);
