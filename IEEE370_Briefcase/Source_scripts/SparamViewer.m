% GUI for plotting S in freq and time domain
% Last update: 09/07/2018
% Update by: Clement Luk (clement.luk@gmail.com)

function [] = SparamViewer()

tot_width = 750;
tot_height = 550;
y_height = 25;
v_spacer = 5;
h_spacer = 10;
width_file_button = 250;
width_output_dir = width_file_button;
width_file_selected = 400;
width_label_legend = 60;
width_legend_str = 200;
width_info = tot_width;
width_label_file_prefix = 85;
width_label_create_ppt = 130;
run_button_width = 100;
width_per_page_select = 40;
width_filter_select = 120;
width_label_per_page_select = 80;
width_file_prefix_str = 200;
x_init = 10;
h_run_button = 40;
x_run_button_init = (tot_width - run_button_width)/2;
default_path='';
% ========= flag for data checking ======== 
flag_s4p = 0;
flag_set_file1 = 0;
flag_set_file2 = 0;
flag_set_file3 = 0;
flag_set_file4 = 0;
flag_output_dir = 0;

flag_SE = 1; % plot S/E
flag_DD = 1; % plot differential
flag_CC = 1; % plot SCC
flag_CD = 1; % plot SCD
flag_DC = 1; % plot SDC
flag_2X_n_DUT_test = 0; % plot 2X n DUT verification.
flag_output_to_PowerPoint = 1;
flag_plot_one_graph_in_one_pic = 1;

riseTime = 12.5e-12; % rise time (20-80%)
timeRes = 5e-12; % resolution in time
dura = 5e-9;
% filter, butterworth
rollOff = -20; % from TG3. 
filterType = 'B'; % 'B' butterworth; 'G': Gaussian type
filePrefix = 'Myfile-prefix';
filePath ='C:\';
legend1_string='DUT(actual)';
legend2_string='DUT(de-embedded)';
legend3_string='2X-thru';
legend4_string='2X-thru+DUT';

% =========================================

sel_file_color = [192/255 192/255 192/255];
info_str_color = [0 128/255 192/255];
run_button_color = [0 128/255 192/255];

f = figure('Position',[0,0,tot_width,tot_height], 'Name', 'IEEE P370 S-parameter Similarity','NumberTitle','off');

tgroup = uitabgroup('Parent', f);


tab1 = uitab('Parent', tgroup, 'Title', 'Input Files','BackgroundColor','white');
tab2 = uitab('Parent', tgroup, 'Title', 'Options','BackgroundColor','white');



% =========== var to be assigned by GUI ==========
file1='';
file2='';
file3=''; 
file4='';
% ========================================

tgroup.SelectedTab = tab1;


x_pos = 0;
%y_pos = 330; % tot_height - 25;
y_pos = tot_height - 52;
lbl_info1 = uicontrol('Parent', tab1, 'Style', 'text', 'FontSize',13,'fontweight','bold','ForegroundColor','white','String','File 1 & 2: Compare DUT', 'Position', [x_pos y_pos width_info y_height],'BackgroundColor',info_str_color);
y_pos = y_pos - y_height - v_spacer;


x_pos = x_init;
% ======================
% button 1
button_file1  = uicontrol('Parent', tab1,'Style','pushbutton',...
             'String','SELECT FILE 1...','FontSize',10,'BackgroundColor',sel_file_color,'Position',[x_pos,y_pos,width_file_button,y_height],...
             'Callback',@button_file1_Callback);         
%x_pos = x_pos + h_spacer + width_file_button;

x_pos = x_init;
y_pos = y_pos - y_height - v_spacer;
edt_file1 = uicontrol('Parent', tab1, 'Style', 'edit','BackgroundColor','white','FontSize',10,'Position', [x_pos y_pos width_file_selected y_height],'enable','off','HorizontalAlignment','left') ;


x_pos = x_pos + h_spacer + width_file_selected;
lbl_file1 = uicontrol('Parent', tab1, 'Style', 'text', 'String', 'Legend 1','FontSize',10,'BackgroundColor','white','HorizontalAlignment', 'left', 'Position', [x_pos y_pos width_label_legend y_height]) ;
x_pos = x_pos + h_spacer + width_label_legend;
edtmyStr1 = uicontrol('Parent', tab1, 'Style', 'edit','BackgroundColor','white','FontSize',10,'Position', [x_pos y_pos width_legend_str y_height],'HorizontalAlignment','left','String','DUT(actual)',...
    'Callback',@edtmyStr1_Callback);
% ======================

y_pos = y_pos - y_height - v_spacer;
x_pos = x_init;
% ======================
% button 2
button_file2  = uicontrol('Parent', tab1,'Style','pushbutton',...
             'String','SELECT FILE 2...','FontSize',10,'BackgroundColor',sel_file_color,'Position',[x_pos,y_pos,width_file_button,y_height],...
             'Callback',@button_file2_Callback);
%x_pos = x_pos + h_spacer + width_file_button;
x_pos = x_init;
y_pos = y_pos - y_height - v_spacer;         

edt_file2 = uicontrol('Parent', tab1, 'Style', 'edit','BackgroundColor','white','FontSize',10,'Position', [x_pos y_pos width_file_selected y_height],'enable','off','HorizontalAlignment','left') ;
x_pos = x_pos + h_spacer + width_file_selected;
lbl_file2 = uicontrol('Parent', tab1, 'Style', 'text', 'String', 'Legend 2','FontSize',10,'BackgroundColor','white','HorizontalAlignment', 'left', 'Position', [x_pos y_pos width_label_legend y_height]) ;
x_pos = x_pos + h_spacer + width_label_legend;
edtmyStr2 = uicontrol('Parent', tab1, 'Style', 'edit','FontSize',10, 'Position', [x_pos y_pos width_legend_str y_height],'HorizontalAlignment','left','String','DUT(dmbd)',...
    'Callback',@edtmyStr2_Callback);
% ======================================

x_pos = x_init;
y_pos = y_pos - y_height - v_spacer*3;
lbl_info2 = uicontrol('Parent', tab1, 'Style', 'text', 'FontSize',13,'fontweight','bold','ForegroundColor','white','String', 'File 3 & 4: 2X-thru & 2X-thru+DUT', 'HorizontalAlignment', 'center', 'Position', [x_pos y_pos width_info y_height],'BackgroundColor',info_str_color);


% ======================================
x_pos = x_init;
y_pos = y_pos - y_height - v_spacer;
% button 3
button_file3  = uicontrol('Parent', tab1,'Style','pushbutton',...
             'String','SELECT FILE 3...','FontSize',10,'BackgroundColor',sel_file_color,'Position',[x_pos,y_pos,width_file_button,y_height],...
             'Callback',@button_file3_Callback);
%x_pos = x_pos + h_spacer + width_file_button;
x_pos = x_init;
y_pos = y_pos - y_height - v_spacer;  

edt_file3 = uicontrol('Parent', tab1, 'Style', 'edit','BackgroundColor','white','FontSize',10,'Position', [x_pos y_pos width_file_selected y_height],'enable','off','HorizontalAlignment','left') ;
x_pos = x_pos + h_spacer + width_file_selected;
lbl_file3 = uicontrol('Parent', tab1, 'Style', 'text', 'String', 'Legend 3','FontSize',10,'BackgroundColor','white','HorizontalAlignment', 'left', 'Position', [x_pos y_pos width_label_legend y_height]);
x_pos = x_pos + h_spacer + width_label_legend;
edtmyStr3 = uicontrol('Parent', tab1, 'Style', 'edit', 'Position',[x_pos y_pos width_legend_str y_height],'FontSize',10,'HorizontalAlignment','left','String','2X-thru',...
    'Callback',@edtmyStr3_Callback) ;
 
% file 4 
% ======================================
x_pos = x_init;
y_pos = y_pos - y_height - v_spacer;
% button 4
button_file4  = uicontrol('Parent', tab1,'Style','pushbutton',...
             'String','SELECT FILE 4...','FontSize',10,'BackgroundColor',sel_file_color,'Position',[x_pos,y_pos,width_file_button,y_height],...
             'Callback',@button_file4_Callback);
%x_pos = x_pos + h_spacer + width_file_button;
x_pos = x_init;
y_pos = y_pos - y_height - v_spacer;
edt_file4 = uicontrol('Parent', tab1, 'Style', 'edit','BackgroundColor','white','FontSize',10,'Position', [x_pos y_pos width_file_selected y_height],'enable','off','HorizontalAlignment','left') ;
x_pos = x_pos + h_spacer + width_file_selected;
lbl_file4 = uicontrol('Parent', tab1, 'Style', 'text', 'String', 'Legend 4','FontSize',10,'BackgroundColor','white','HorizontalAlignment', 'left', 'Position', [x_pos y_pos width_label_legend y_height]) ;
x_pos = x_pos + h_spacer + width_label_legend;
edtmyStr4 = uicontrol('Parent', tab1, 'Style', 'edit', 'Position', [x_pos y_pos width_legend_str y_height],'FontSize',10,'HorizontalAlignment','left','String','2X-thru+DUT',...
    'Callback',@edtmyStr4_Callback);

% output dir 
% ======================================
x_pos = x_init;
y_pos = y_pos - y_height - v_spacer;
button_outputdir  = uicontrol('Parent', tab1,'Style','pushbutton',...
             'String','SELECT OUTPUT DIR...','FontSize',10,'BackgroundColor',sel_file_color,'Position',[x_pos,y_pos,width_output_dir,y_height],...
             'Callback',@button_outputdir_Callback);
x_pos = x_init;
y_pos = y_pos - y_height - v_spacer;
%x_pos = x_pos + h_spacer + width_output_dir;         
edt_outputdir = uicontrol('Parent', tab1, 'Style', 'edit','BackgroundColor','white','FontSize',10, 'Position', [x_pos y_pos width_file_selected y_height],'enable','off','HorizontalAlignment','left') ;

x_pos = x_init;
y_pos = y_pos - y_height - v_spacer;
lbl_prefix = uicontrol('Parent', tab1, 'Style', 'text', 'String','File Prefix:','FontSize',10,'BackgroundColor','white','HorizontalAlignment', 'left', 'Position', [x_pos y_pos-3 width_label_file_prefix y_height]);
x_pos = x_pos + h_spacer + width_label_file_prefix;
edt_prefix = uicontrol('Parent', tab1, 'Style', 'edit','FontSize',10,'BackgroundColor','white','Position', [x_pos y_pos width_file_prefix_str y_height],'enable','on','HorizontalAlignment','left','string','My_file_',...
    'Callback',@edt_prefix_Callback);
% ======================================

x_pos = x_init;
y_pos = y_pos - y_height - v_spacer;
checkbox_ppt  = uicontrol('Parent', tab1,'Style','checkbox',...
             'String','Create PowerPoint','BackgroundColor','white','FontSize',10,'value',1,'Position',[x_pos,y_pos,width_label_create_ppt,y_height],...
             'Callback',@button_enable_plot_PPT_Callback);
             
         
x_pos = x_pos + h_spacer + width_label_create_ppt;
popup_graph_per_page  = uicontrol('Parent', tab1,'Style','popupmenu',...
             'FontSize',10,'String',{'1','4'},'Position',[x_pos,y_pos,width_per_page_select,y_height], ....
             'Callback',@popup_graph_per_page_Callback);

x_pos = x_pos + h_spacer + width_per_page_select ;
lbl_graph_per_page_unit = uicontrol('Parent', tab1, 'Style', 'text', 'String', 'graph/figure','FontSize',10,'BackgroundColor','white','HorizontalAlignment', 'left', 'Position', [x_pos y_pos width_label_per_page_select y_height]) ;
         
% ========================= the Plot button ==============          
x_pos = x_run_button_init;
y_pos = y_pos - h_run_button - v_spacer*3;

%'ForegroundColor','white','BackgroundColor',run_button_color,
button_plot_now  = uicontrol('Parent', tab1,'Style','pushbutton',...
             'String','Plot',... %'FontName','arial'
         'FontSize',15,'fontweight','bold','ForegroundColor','white','BackgroundColor',run_button_color,...         
         'Position',[x_pos,y_pos,run_button_width,h_run_button],...
             'Callback',@button_plot_now_Callback);
         
         %'ForegroundColor','white','BackgroundColor',run_button_color,
button_close_now  = uicontrol('Parent', tab1,'Style','pushbutton',...
             'String','Close Figures',... %'FontName','arial'
         'FontSize',15,'fontweight','bold','ForegroundColor','white','BackgroundColor',run_button_color,...         
         'Position',[x_pos+ run_button_width+ 10,y_pos,run_button_width+ 40,h_run_button],...
             'Callback',@button_close_now_Callback);
  
%=========================== Options tab ==============
width_param = 50;
width_label_param = 115; 
width_label_unit = 20;
width_label_unit2 = 65;
width_label_plot_flag = 50;


x_pos = x_init;
y_pos = tot_height - 52;
lbl_opt_info1 = uicontrol('Parent', tab2, 'Style', 'text', 'FontSize',13,'fontweight','bold','ForegroundColor','white','String','TDR', 'Position', [x_pos y_pos width_info y_height],'BackgroundColor',info_str_color);

% rise time
x_pos = x_init;
y_pos = y_pos - y_height - v_spacer;
lbl_opt_risetime = uicontrol('Parent', tab2, 'Style', 'text', 'String', 'Rise time(20-80%)','FontSize',10,'BackgroundColor','white','HorizontalAlignment', 'right', 'Position', [x_pos y_pos width_label_param y_height]) ;
x_pos = x_pos + h_spacer + width_label_param;
edt_opt_risetime = uicontrol('Parent', tab2, 'Style', 'edit','BackgroundColor','white','FontSize',10,'Position', [x_pos y_pos width_param y_height],'HorizontalAlignment','left','String',num2str(12.5,'%4.3f'),...
                   'Callback',@edt_opt_risetime_Callback) ;
x_pos = x_pos + width_param;
lbl_opt_risetime_unit = uicontrol('Parent', tab2, 'Style', 'text', 'String', 'ps','FontSize',10,'BackgroundColor','white','HorizontalAlignment', 'center', 'Position', [x_pos y_pos width_label_unit y_height]) ;
x_pos = x_pos + h_spacer + width_label_unit;

% time resolution
lbl_opt_res = uicontrol('Parent', tab2, 'Style', 'text', 'String', 'Resolution','FontSize',10,'BackgroundColor','white','HorizontalAlignment', 'right', 'Position', [x_pos y_pos width_label_param y_height]) ;
x_pos = x_pos + h_spacer + width_label_param;
edt_opt_res = uicontrol('Parent', tab2, 'Style', 'edit','BackgroundColor','white','FontSize',10,'Position', [x_pos y_pos width_param y_height],'HorizontalAlignment','left','String',num2str(5,'%4.3f'),...
    'Callback',@edt_opt_res_Callback) ;
x_pos = x_pos + width_param;
lbl_opt_res_unit = uicontrol('Parent', tab2, 'Style', 'text', 'String', 'ps','FontSize',10,'BackgroundColor','white','HorizontalAlignment', 'center', 'Position', [x_pos y_pos width_label_unit y_height]) ;
x_pos = x_pos + h_spacer + width_label_unit;

% duration
lbl_opt_dura = uicontrol('Parent', tab2, 'Style', 'text', 'String', 'Duration','FontSize',10,'BackgroundColor','white','HorizontalAlignment', 'right', 'Position', [x_pos y_pos width_label_param y_height]) ;
x_pos = x_pos + h_spacer + width_label_param;
edt_opt_dura = uicontrol('Parent', tab2, 'Style', 'edit','BackgroundColor','white','FontSize',10,'Position', [x_pos y_pos width_param y_height],'HorizontalAlignment','center','String',num2str(5,'%4.3f'),...
    'Callback',@edt_opt_dura_Callback) ;
x_pos = x_pos + width_param;
lbl_opt_dura_unit = uicontrol('Parent', tab2, 'Style', 'text', 'String', 'ns','FontSize',10,'BackgroundColor','white','HorizontalAlignment', 'center', 'Position', [x_pos y_pos width_label_unit y_height]) ;
x_pos = x_pos + h_spacer + width_label_unit;


% filter 
x_pos = x_init;
y_pos = y_pos - y_height - v_spacer;

lbl_opt_filter = uicontrol('Parent', tab2, 'Style', 'text', 'String', 'Filter','FontSize',10,'BackgroundColor','white','HorizontalAlignment', 'right', 'Position', [x_pos y_pos width_label_param y_height]) ;
x_pos = x_pos + h_spacer + width_label_param;
popup_opt_filter  = uicontrol('Parent', tab2,'Style','popupmenu',...
             'FontSize',10,'String',{'Butterworth','Guassian'},'Position',[x_pos,y_pos,width_filter_select,y_height],...
             'Callback',@popup_opt_filter_Callback);
x_pos = x_pos + h_spacer + width_filter_select;

x_pos = x_init;
y_pos = y_pos - y_height - v_spacer;

% Roll off
lbl_opt_rolloff = uicontrol('Parent', tab2, 'Style', 'text', 'String', 'Rolloff','FontSize',10,'BackgroundColor','white','HorizontalAlignment', 'right', 'Position', [x_pos y_pos width_label_param y_height]) ;
x_pos = x_pos + h_spacer + width_label_param;
edt_opt_rolloff = uicontrol('Parent', tab2, 'Style', 'edit','BackgroundColor','white','FontSize',10,'Position', [x_pos y_pos width_param y_height],'HorizontalAlignment','center','String',num2str(-20,'%4.3f'),...
    'Callback',@edt_opt_rolloff_Callback) ;
x_pos = x_pos + width_param;
lbl_opt_rolloff_unit = uicontrol('Parent', tab2, 'Style', 'text', 'String', 'dB/decade','FontSize',10,'BackgroundColor','white','HorizontalAlignment', 'center', 'Position', [x_pos y_pos width_label_unit2 y_height]) ;
x_pos = x_pos + h_spacer*2 + width_label_unit2;

%  Flag of what to plot
x_pos = x_init;
y_pos = y_pos - y_height - v_spacer;
lbl_opt_info2 = uicontrol('Parent', tab2, 'Style', 'text', 'FontSize',13,'fontweight','bold','ForegroundColor','white','String','Graphs to plot', 'Position', [x_pos y_pos width_info y_height],'BackgroundColor',info_str_color);


% flag 
x_pos = x_init;
y_pos = y_pos - y_height - v_spacer;

%lbl_opt_flag_SE = uicontrol('Parent', tab2, 'Style', 'text', 'String', 'SE','FontSize',10,'BackgroundColor','white','HorizontalAlignment', 'right', 'Position', [x_pos y_pos width_label_plot_flag y_height]) ;
%x_pos = x_pos + h_spacer + width_label_plot_flag;

checkbox_flag_SE  = uicontrol('Parent', tab2,'Style','checkbox',...
             'String','SE','BackgroundColor','white','FontSize',10,'value',1,'Position',[x_pos,y_pos,width_label_plot_flag,y_height],...
             'Callback',@button_enable_flag_SE_Callback);
x_pos = x_pos + h_spacer + width_label_plot_flag;
         
checkbox_flag_DD  = uicontrol('Parent', tab2,'Style','checkbox',...
             'String','DD','BackgroundColor','white','FontSize',10,'value',1,'Position',[x_pos,y_pos,width_label_plot_flag,y_height],...
             'Callback',@button_enable_flag_DD_Callback);
x_pos = x_pos + h_spacer + width_label_plot_flag;         

checkbox_flag_CC  = uicontrol('Parent', tab2,'Style','checkbox',...
             'String','CC','BackgroundColor','white','FontSize',10,'value',1,'Position',[x_pos,y_pos,width_label_plot_flag,y_height],...
             'Callback',@button_enable_flag_CC_Callback);
x_pos = x_pos + h_spacer + width_label_plot_flag;         

checkbox_flag_CD  = uicontrol('Parent', tab2,'Style','checkbox',...
             'String','CD','BackgroundColor','white','FontSize',10,'value',1,'Position',[x_pos,y_pos,width_label_plot_flag,y_height],...
             'Callback',@button_enable_flag_CD_Callback);
x_pos = x_pos + h_spacer + width_label_plot_flag;         

checkbox_flag_DC  = uicontrol('Parent', tab2,'Style','checkbox',...
             'String','DC','BackgroundColor','white','FontSize',10,'value',1,'Position',[x_pos,y_pos,width_label_plot_flag,y_height],...
             'Callback',@button_enable_flag_DC_Callback);
x_pos = x_pos + h_spacer + width_label_plot_flag;         
         
%=========================================         
% Make the UI visible.
f.Visible = 'on';


    function CheckS4p(fileName)
        split_str = strsplit(fileName,'.');
        [row,col] = size(split_str);
        if strcmp(split_str{col},'s4p') == 1
            flag_s4p = 1;
        else
            flag_s4p = 0;
        end
    end


    function button_file1_Callback(source,eventdata) 
        
        if (strcmp(default_path,'') == 1)
            [file, path] = uigetfile('*.s*p','Select a touchstone file');
            default_path = path;
        else
            [file, path] = uigetfile('*.s*p','Select a touchstone file',default_path);
            default_path = path;
        end
        
        if path==0
            return;
        end
        
        CheckS4p(file); % check if it's s4p or s2p
        file1 = fullfile(path,file);        
        edt_file1.String = file1;        
        flag_set_file1 = 1;
    end


    function button_file2_Callback(source,eventdata) 

        if (strcmp(default_path,'') == 1)
            [file, path] = uigetfile('*.s*p','Select a touchstone file');        
            default_path = path;
        else
            [file, path] = uigetfile('*.s*p','Select a touchstone file',default_path);
            default_path = path;
        end
        
        if path==0
           return; 
        end
        
        CheckS4p(file); % check if it's s4p or s2p
        file2 = fullfile(path,file);
        edt_file2.String = file2;
        flag_set_file2 = 1;
    end


    function button_file3_Callback(source,eventdata) 
        if (strcmp(default_path,'') == 1)
            [file, path] = uigetfile('*.s*p','Select a touchstone file');        
            default_path = path;
        else
            [file, path] = uigetfile('*.s*p','Select a touchstone file',default_path);
            default_path = path;
        end
        
        if path==0
            return;
        end
                
        file3 = fullfile(path,file);
        edt_file3.String = file3;
        flag_set_file3 = 1;
        check_file3_file4(flag_set_file3,flag_set_file4)
    end

    function button_file4_Callback(source,eventdata) 
        if (strcmp(default_path,'') == 1)
            [file, path] = uigetfile('*.s*p','Select a touchstone file');        
            default_path = path;
        else
            [file, path] = uigetfile('*.s*p','Select a touchstone file',default_path);
            default_path = path;
        end
        
        if path==0
            return;
        end
        
        file4 = fullfile(path,file);
        edt_file4.String = file4;    
        flag_set_file4 = 1;
        check_file3_file4(flag_set_file3,flag_set_file4) 
    end

    function check_file3_file4(flag_set_file3,flag_set_file4)
        if ((flag_set_file3 == 1) && (flag_set_file4 == 1))
            flag_2X_n_DUT_test = 1;
        else
            flag_2X_n_DUT_test = 0;
        end
    end

    function button_outputdir_Callback(source,eventdata) 
        if (strcmp(default_path,'') == 1)
            filePath = uigetdir('C:\','Select dir for output PowerPoint');
        else
            filePath = uigetdir(default_path,'Select dir for output PowerPoint');
            default_path = filePath;
        end
        
        if filePath==0
            return;
        end
        
        edt_outputdir.String = filePath;
        flag_output_dir = 1;
    end

    function edt_prefix_Callback(source,eventdata)
       filePrefix = source.String; 
       if isempty(filePrefix)
           err_msg = msgbox('Missing File prefix', 'Error','error');       
       end
    end

    function button_enable_flag_SE_Callback(source,eventdata) 
        flag_SE = checkbox_flag_SE.Value;
    end

    function button_enable_flag_DD_Callback(source,eventdata) 
        flag_DD = checkbox_flag_DD.Value;
    end

    function button_enable_flag_CC_Callback(source,eventdata) 
        flag_CC = checkbox_flag_CC.Value;
    end

    function button_enable_flag_CD_Callback(source,eventdata) 
        flag_CD = checkbox_flag_CD.Value;
    end

    function button_enable_flag_DC_Callback(source,eventdata)
        flag_DC = checkbox_flag_DC.Value; 
    end

    function button_enable_plot_PPT_Callback(source,eventdata)
        flag_output_to_PowerPoint = checkbox_ppt.Value;
    end

    function edtmyStr1_Callback(source,eventdata)
        legend1_string = source.String;
    end

    function edtmyStr2_Callback(source,eventdata)
        legend2_string = source.String;
    end

    function edtmyStr3_Callback(source,eventdata)
        legend3_string = source.String;
    end

    function edtmyStr4_Callback(source,eventdata)
        legend4_string = source.String;
    end
 
    function popup_graph_per_page_Callback(source,eventdata)
        val = source.Value;
        maps = source.String;
        
        if (str2double(maps{val}) > 1) % i.e. 4 per page
            flag_plot_one_graph_in_one_pic = 0;
        else
            flag_plot_one_graph_in_one_pic = 1;            
        end
    end
    
    function popup_opt_filter_Callback(source,eventdata)
        val = source.Value;
        maps = source.String;
        filterStr = maps{val};
        if strcmp(filterStr,'Butterworth')
            filterType = 'B';
        elseif strcmp(filterStr,'Guassian')
            filterType = 'G';              
        end        
    end

    function edt_opt_risetime_Callback(source,eventdata)
        riseTime = str2double(edt_opt_risetime.String)*1e-12;
        
        status = 1;
        if (isnan(riseTime) || isreal(riseTime) == 0 || riseTime < 0)
            status = 0;
        end
        
        if status == 0
            riseTime = source.String;
            err_msg = msgbox('Rise time must be a number and positive', 'Error','error');
        end        
    end

    function edt_opt_res_Callback(source,eventdata)
        timeRes = str2double(edt_opt_res.String)*1e-12;
        
        status = 1;
        if (isnan(timeRes) || isreal(timeRes) == 0 || timeRes < 0)
            status = 0;
        end
        
        if status == 0
            timeRes = source.String;
            err_msg = msgbox('Time resolution must be a number and positive', 'Error','error');
        end                
    end

    function edt_opt_dura_Callback(source,eventdata)        
        dura = str2double(edt_opt_dura.String)*1e-9;
        
        status = 1;
        if (isnan(dura) || isreal(dura) == 0 || dura < 0)
            status = 0;
        end
        
        if status == 0
            dura = source.String;
            err_msg = msgbox('Duration must be a number and positive', 'Error','error');
        end                        
    end

    function edt_opt_rolloff_Callback(source,eventdata)
        rollOff = str2double(edt_opt_rolloff.String);
        
        status = 1;
        if (isnan(rollOff) || isreal(rollOff) == 0 || rollOff > 0)
            status = 0;
        end
        
        if status == 0
            rollOff = source.String;
            err_msg = msgbox('Roll off must be a number and negative', 'Error','error');
        end                        
        
    end

    function button_plot_now_Callback(source,eventdata)        
        % ========== error checking before running ==============
        if (flag_set_file1 == 0) || ( flag_set_file2 == 0) % file 1 and file 2 can't be empty
            err_msg = msgbox('File 1 and File 2 must be selected', 'Error','error');
            return ;
        end
        
        if (flag_output_dir == 0)
            err_msg = msgbox('Output directory is not selected', 'Error','error');
            return ;
        end
        
        if ((flag_set_file3 == 1) && (flag_set_file4 == 0)) || ((flag_set_file3 == 0) && (flag_set_file4 == 1))
            err_msg = msgbox('Both file 3 and 4 must be selected for plotting 2X-thru test', 'Error','error');
            return ;
        end
        
        if isempty(filePrefix)
            err_msg = msgbox('Missing File prefix', 'Error','error');
            return ;
        end 

        plotSMain_ESM(flag_s4p,flag_SE,flag_DD,flag_CC,flag_CD,flag_DC,...
        flag_2X_n_DUT_test,flag_plot_one_graph_in_one_pic,flag_output_to_PowerPoint,...
        riseTime,timeRes,dura,rollOff,filterType,...
        file1,file2,file3,file4,filePrefix,filePath,...
        legend1_string,legend2_string,legend3_string,legend4_string);

%         plotSMain(flag_s4p,flag_SE,flag_DD,flag_CC,flag_CD,flag_DC,...
%         flag_2X_n_DUT_test,flag_plot_one_graph_in_one_pic,flag_output_to_PowerPoint,...
%         riseTime,timeRes,dura,rollOff,filterType,...
%         file1,file2,file3,file4,filePrefix,filePath,...
%         legend1_string,legend2_string,legend3_string,legend4_string)
    end



    function button_close_now_Callback(source,eventdata)
        % close all;
        
        fig1h_figure1 = findall(0,'type','figure','Tag','figure1');
        Figures = findobj( 'Type', 'Figure' , '-not' , 'Tag' , figure(1) );
        other_figures = setdiff(Figures, fig1h_figure1);
        NFigures = length( other_figures );
        for nFigures = 2 : NFigures
            close( Figures( nFigures ) );
        end
    end

end