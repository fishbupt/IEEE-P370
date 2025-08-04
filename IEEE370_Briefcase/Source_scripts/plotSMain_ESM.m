% Main Program to plot S plot for analysis
% Last update: 09/05/2018
% Update by: Clement Luk (clement.luk@gmail.com)
%

% flag_s4p = 0; 
% %flag_diff_port_order = 2; % order 1:1->3 ;order 2: 1->2
% 
% % ==========  START: User section  ================
% flag_SE = 1; % plot S/E
% flag_DD = 0; % plot differential
% flag_CC = 0; % plot SCC
% flag_CD = 0; % plot SCD
% flag_DC = 0; % plot SDC
% flag_2X_n_DUT_test = 1; % plot 2X n DUT verification.
% flag_plot_one_graph_in_one_pic = 1; % 1: put one graph in one pic.(good for copy to report) 0: up to 4 graphs in one pic
% flag_output_to_PowerPoint = 1;% output file to PowerPoint
% % ======== TDR parameter  ==============
% riseTime = 12.5e-12; % rise time (20-80%)
% timeRes = 5e-12; % resolution in time
% dura = 5e-9;
% % filter, butterworth
% rollOff = -20; % from TG3. 
% filterType = 'B'; % 'B': butterworth; 'G': Gaussian type
% % =============== 
% 
% file1 = 'C:\DATA\my_doc\P370\pic_for_draft\TG2_Plug_n_Play_graphs\S2_M1.s2p';   % DUT
% file2 = 'C:\DATA\my_doc\P370\pic_for_draft\TG2_Plug_n_Play_graphs\S2_M16.s2p_DUT.s2p';% DUT(de-embedded)
% file3 = 'C:\DATA\my_doc\P370\pic_for_draft\TG2_Plug_n_Play_graphs\S2_M9.s2p'; % 2X thru
% file4 = 'C:\DATA\my_doc\P370\pic_for_draft\TG2_Plug_n_Play_graphs\S2_M16.s2p'; % 2X+DUT
% 
% filePrefix = 'plug-n-play_set_S2';
% filePath = 'C:\DATA\my_doc\P370\pic_for_draft\TG2_Plug_n_Play_graphs\output'; % filePath is where we store output files.
% 
% 
% legend1_string='DUT(actual)';
% legend2_string='DUT(de-embedded)';
% 
% legend3_string='2X-thru';
% legend4_string='2X-thru+DUT';



function [] = plotSMain_ESM(flag_s4p,flag_SE,flag_DD,flag_CC,flag_CD,flag_DC,...
flag_2X_n_DUT_test,flag_plot_one_graph_in_one_pic,flag_output_to_PowerPoint,...
riseTime,timeRes,dura,rollOff,filterType,...
file1,file2,file3,file4,filePrefix,filePath,...
legend1_string,legend2_string,legend3_string,legend4_string)




if (flag_s4p == 0)
    flag_DD = 0; % plot differential
    flag_CC = 0; % plot SCC
    flag_CD = 0; % plot SCD
    flag_DC = 0; % plot SDC
end




% ==========  END: User section  ================


% ============ no need to modify.  Init variables ======== 
timeDelay = 1000e-12;% 1ns
legend1_err_string='Abs err';
legend2_err_string='Rel err';
legend3_err_string='Comp:90% abs+10% rel';
legend1_energy_err_string='Energy relative error';

picList = {};
titleList = {};

flag_relative_err=1;
flag_abs_err=1;
flag_offset = 0;
offsetIndex = 0;
% =============================================

% close all;

fig1h_figure1 = findall(0,'type','figure','Tag','figure1');
Figures = findobj( 'Type', 'Figure' , '-not' , 'Tag' , figure(1) );
other_figures = setdiff(Figures, fig1h_figure1);
NFigures = length( other_figures );
for nFigures = 2 : NFigures
  close( Figures( nFigures ) );
end


if flag_SE == 1
    mode1 = 'SE';
    mode2 = 'SE';
    [SE_mat1,SE_numPort1,SE_numFreq1,SE_freqArray1,ZRef1] = read_touchstone_file(file1,mode1);
    [SE_mat2,SE_numPort2,SE_numFreq2,SE_freqArray2,ZRef2] = read_touchstone_file(file2,mode2);    
            
    myFigTitle = 'SE insertion loss';
    if (flag_s4p == 1)
        IndexArr = [[2 1] [2 1] [4 3] [4 3]];
        %IndexArr = [[3 1] [3 1] [4 2] [4 2]];        
        typeArr = {'MAG','PHA','MAG','PHA'};
        locArr = {'southwest','southwest','southwest','southwest'}; % location of legend     
    else
        IndexArr = [[2 1] [2 1]];        
        typeArr = {'MAG','PHA'};
        locArr = {'southwest','southwest'}; % location of legend             
    end
   [picList,titleList] = plot_S_Freq(SE_mat1,SE_numPort1,SE_numFreq1,SE_freqArray1,SE_mat2,SE_numPort2,SE_numFreq2,SE_freqArray2,mode1, myFigTitle,legend1_string,legend2_string, IndexArr,typeArr,locArr,flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);
    
    myFigTitle = 'SE insertion loss error';
    
    if (flag_s4p == 1)
        IndexArr = [[2 1] [4 3]]; 
        %IndexArr = [[3 1] [4 2]];        
        typeArr = {'MAG','MAG'};
    else
        IndexArr = [2 1];        
        typeArr = {'MAG'};
    end
    [picList,titleList] = plot_S_Freq_error(SE_mat1,SE_numPort1,SE_numFreq1,SE_freqArray1,SE_mat2,SE_numPort2,SE_numFreq2,SE_freqArray2,mode1, myFigTitle,legend1_err_string,legend2_err_string,legend3_err_string,IndexArr,typeArr,locArr,flag_relative_err,flag_abs_err,flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);
    
    myFigTitle = 'SE insertion loss error';
    [picList,titleList]=plot_S_Freq_error_all(SE_mat1,SE_numPort1,SE_numFreq1,SE_freqArray1,SE_mat2,SE_freqArray2,myFigTitle,...
    flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);

    myFigTitle = 'SE insertion loss energy error';
    if (flag_s4p == 1)
        IndexArr = [[2 1] [4 3]]; 
%         IndexArr = [[3 1] [4 2]];        
        typeArr = {'MAG','MAG'};    
    else
        IndexArr = [2 1];
        typeArr = {'MAG'};            
    end
    [picList,titleList] = plot_S_Freq_error_energy(SE_mat1,SE_numPort1,SE_numFreq1,SE_freqArray1,SE_mat2,SE_numPort2,SE_numFreq2,SE_freqArray2,mode1, myFigTitle,legend1_err_string,legend2_err_string,legend3_err_string,IndexArr,typeArr,locArr,flag_relative_err,flag_abs_err,flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);
    
    
    myFigTitle = 'SE return loss(1)';        
    IndexArr = [[1 1] [1 1] [2 2] [2 2]];    
    typeArr = {'MAG','PHA','MAG','PHA'};
    locArr = {'southeast','southeast','southeast','southeast'}; % location of legend     
    [picList,titleList] = plot_S_Freq(SE_mat1,SE_numPort1,SE_numFreq1,SE_freqArray1,SE_mat2,SE_numPort2,SE_numFreq2,SE_freqArray2,mode1, myFigTitle,legend1_string,legend2_string, IndexArr,typeArr,locArr,flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);
    
    if (flag_s4p == 1)
        myFigTitle = 'SE return loss(2)';
        IndexArr = [[3 3] [3 3] [4 4] [4 4]];    
        typeArr = {'MAG','PHA','MAG','PHA'};
        locArr = {'southeast','southeast','southeast','southeast'}; % location of legend     
        [picList,titleList] = plot_S_Freq(SE_mat1,SE_numPort1,SE_numFreq1,SE_freqArray1,SE_mat2,SE_numPort2,SE_numFreq2,SE_freqArray2,mode1, myFigTitle,legend1_string,legend2_string, IndexArr,typeArr,locArr,flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);
    end

    myFigTitle = 'SE return loss error';
    if (flag_s4p == 1)
        IndexArr = [[1 1] [2 2] [3 3] [4 4]];    
        typeArr = {'MAG','MAG','MAG','MAG'};    
    else
        IndexArr = [[1 1] [2 2]];    
        typeArr = {'MAG','MAG'};
    end
    [picList,titleList] = plot_S_Freq_error(SE_mat1,SE_numPort1,SE_numFreq1,SE_freqArray1,SE_mat2,SE_numPort2,SE_numFreq2,SE_freqArray2,mode1, myFigTitle,legend1_err_string,legend2_err_string,legend3_err_string, IndexArr,typeArr,locArr,flag_relative_err,flag_abs_err,flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);
    [picList,titleList]=plot_S_Freq_error_all(SE_mat1,SE_numPort1,SE_numFreq1,SE_freqArray1,SE_mat2,SE_freqArray2,myFigTitle,...
    flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);
    myFigTitle = 'SE return loss energy error';
    if (flag_s4p == 1)
        IndexArr = [[1 1] [2 2] [3 3] [4 4]];        
        typeArr = {'MAG','MAG','MAG','MAG'};    
    else
        IndexArr = [[1 1] [2 2]];        
        typeArr = {'MAG','MAG'};
    end
    [picList,titleList] = plot_S_Freq_error_energy(SE_mat1,SE_numPort1,SE_numFreq1,SE_freqArray1,SE_mat2,SE_numPort2,SE_numFreq2,SE_freqArray2,mode1, myFigTitle,legend1_err_string,legend2_err_string,legend3_err_string, IndexArr,typeArr,locArr,flag_relative_err,flag_abs_err,flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);    
        
    if (flag_s4p == 1)
        myFigTitle = 'SE NEXT';
        IndexArr = [[1 3] [1 3] [2 4] [2 4]];
%         IndexArr = [[1 2] [1 2] [3 4] [3 4]];    
        typeArr = {'MAG','PHA','MAG','PHA'};
        locArr = {'southeast','southeast','southeast','southeast'}; % location of legend     
        [picList,titleList] = plot_S_Freq(SE_mat1,SE_numPort1,SE_numFreq1,SE_freqArray1,SE_mat2,SE_numPort2,SE_numFreq2,SE_freqArray2,mode1, myFigTitle,legend1_string,legend2_string, IndexArr,typeArr,locArr,flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);

        myFigTitle = 'SE FEXT';
        IndexArr = [[1 4] [1 4] [2 3] [2 3]];
%         IndexArr = [[1 4] [1 4] [2 3] [2 3]];    
        typeArr = {'MAG','PHA','MAG','PHA'};
        locArr = {'southeast','southeast','southeast','southeast'}; % location of legend     
        [picList,titleList] = plot_S_Freq(SE_mat1,SE_numPort1,SE_numFreq1,SE_freqArray1,SE_mat2,SE_numPort2,SE_numFreq2,SE_freqArray2,mode1, myFigTitle,legend1_string,legend2_string, IndexArr,typeArr,locArr,flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);

        myFigTitle = 'SE NEXT & NEXT error';
        IndexArr = [[1 3] [2 4] [1 3] [2 4]]; 
%         IndexArr = [[1 2] [3 4] [1 4] [2 3]];    
        typeArr = {'MAG','MAG','MAG','MAG'};
        [picList,titleList] = plot_S_Freq_error(SE_mat1,SE_numPort1,SE_numFreq1,SE_freqArray1,SE_mat2,SE_numPort2,SE_numFreq2,SE_freqArray2,mode1, myFigTitle,legend1_err_string,legend2_err_string,legend3_err_string, IndexArr,typeArr,locArr,flag_relative_err,flag_abs_err,flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);
        
        [picList,titleList]=plot_S_Freq_error_all(SE_mat1,SE_numPort1,SE_numFreq1,SE_freqArray1,SE_mat2,SE_freqArray2,myFigTitle,...
    flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);

        myFigTitle = 'SE NEXT & NEXT energy error';
        IndexArr = [[1 3] [2 4] [1 3] [2 4]]; 
%         IndexArr = [[1 2] [3 4] [1 4] [2 3]];    
        typeArr = {'MAG','MAG','MAG','MAG'};
        [picList,titleList] = plot_S_Freq_error_energy(SE_mat1,SE_numPort1,SE_numFreq1,SE_freqArray1,SE_mat2,SE_numPort2,SE_numFreq2,SE_freqArray2,mode1, myFigTitle,legend1_err_string,legend2_err_string,legend3_err_string, IndexArr,typeArr,locArr,flag_relative_err,flag_abs_err,flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);
    end
    
    
    myFigTitle = 'Phase delay';
    if (flag_s4p == 1)
        IndexArr = [[2 1] [4 3]];
%         IndexArr = [[3 1] [4 2]];        
        typeArr = {'DEL','DEL'};
        locArr = {'northeast','northeast'}; % location of legend     
    else
        IndexArr = [2 1];        
        typeArr = {'DEL'};
        locArr = {'northeast'}; % location of legend             
    end
    [picList,titleList] = plot_S_Freq(SE_mat1,SE_numPort1,SE_numFreq1,SE_freqArray1,SE_mat2,SE_numPort2,SE_numFreq2,SE_freqArray2,mode1, myFigTitle,legend1_string,legend2_string, IndexArr,typeArr,locArr,flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);
    
    [SE_Zout1, SE_timeDura1] = gen_TDR_graph(SE_mat1,SE_numPort1,SE_numFreq1,SE_freqArray1*1e9,ZRef1,riseTime,timeRes,dura,timeDelay,rollOff,filterType);
    [SE_Zout2, SE_timeDura2] = gen_TDR_graph(SE_mat2,SE_numPort2,SE_numFreq2,SE_freqArray2*1e9,ZRef2,riseTime,timeRes,dura,timeDelay,rollOff,filterType);
    
    myFigTitle = 'SE TDR';    
    if (flag_s4p == 1)
        IndexArr = [[1 1] [2 2] [3 3] [4 4]];    
        locArr = {'southeast','southeast','southeast','southeast'};
    else
        IndexArr = [[1 1] [2 2]];
        locArr = {'southeast','southeast'};
    end
    [picList,titleList] = plot_S_time(SE_Zout1,SE_timeDura1,SE_numPort1,SE_Zout2,SE_timeDura2,SE_numPort2,mode1,myFigTitle,legend1_string,legend2_string,IndexArr,locArr,flag_offset,offsetIndex,flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);    
    %[picList,titleList] = plot_S_Freq_error_all(SE_mat1,SE_numPort1,SE_numFreq1,SE_freqArray1,SE_mat2,SE_freqArray2,flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);
end

if flag_DD == 1
    mode1 = 'SE';
    mode2 = 'SE';
%     mode1 = 'DD';
%     mode2 = 'DD';    

    [SE_mat1,SE_numPort1,DD_numFreq1,DD_freqArray1,ZRef1] = read_touchstone_file(file1,mode1);
    [SE_mat2,SE_numPort2,DD_numFreq2,DD_freqArray2,ZRef2] = read_touchstone_file(file2,mode2);    

    DD_mat1 = s2sdd(SE_mat1,1);
    DD_mat2 = s2sdd(SE_mat2,1);
    DD_numPort1 = SE_numPort1/2;
    DD_numPort2 = SE_numPort2/2;
    
%     [DD_mat1,DD_numPort1,DD_numFreq1,DD_freqArray1,ZRef1] = read_touchstone_file(file1,mode1);
%     [DD_mat2,DD_numPort2,DD_numFreq2,DD_freqArray2,ZRef2] = read_touchstone_file(file2,mode2);
              
    ZRef1 = ZRef1*2;
    ZRef2 = ZRef2*2;
    myFigTitle = 'Diff insertion loss';
    IndexArr = [[2 1] [2 1]];    
    typeArr = {'MAG','PHA'};
    locArr = {'southwest','northwest'}; % location of legend     
    %[picList,titleList] = plot_S_Freq_error_all(DD_mat1,DD_numPort1,DD_numFreq1,DD_freqArray1,DD_mat2,DD_numPort2,flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);

    [picList,titleList] = plot_S_Freq(DD_mat1,DD_numPort1,DD_numFreq1,DD_freqArray1,DD_mat2,DD_numPort2,DD_numFreq2,DD_freqArray2,mode1, myFigTitle,legend1_string,legend2_string, IndexArr,typeArr,locArr,flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);
    
    myFigTitle = 'Diff return loss';
    IndexArr = [[1 1] [1 1] [2 2] [2 2]];    
    typeArr = {'MAG','PHA','MAG','PHA'};
    locArr = {'southeast','northwest','southeast','northwest'}; % location of legend     
    [picList,titleList] = plot_S_Freq(DD_mat1,DD_numPort1,DD_numFreq1,DD_freqArray1,DD_mat2,DD_numPort2,DD_numFreq2,DD_freqArray2,mode1, myFigTitle,legend1_string,legend2_string, IndexArr,typeArr,locArr,flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);

    myFigTitle = 'Diff insertion & return loss error';
    IndexArr = [[2 1] [1 1] [2 2]];    
    typeArr = {'MAG','MAG','MAG'};
    locArr = {'southwest','southeast','southeast',}; % location of legend     
    [picList,titleList] = plot_S_Freq_error(DD_mat1,DD_numPort1,DD_numFreq1,DD_freqArray1,DD_mat2,DD_numPort2,DD_numFreq2,DD_freqArray2,mode1, myFigTitle,legend1_err_string,legend2_err_string,legend3_err_string, IndexArr,typeArr,locArr,flag_relative_err,flag_abs_err,flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);
    [picList,titleList]= plot_S_Freq_error_all(DD_mat1,DD_numPort1,DD_numFreq1,DD_freqArray1,DD_mat2,DD_freqArray2,myFigTitle,...
    flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);

    myFigTitle = 'Diff insertion & return loss energy error';
    IndexArr = [[2 1] [1 1] [2 2]];    
    typeArr = {'MAG','MAG','MAG'};
    locArr = {'southwest','southeast','southeast',}; % location of legend     
    [picList,titleList] = plot_S_Freq_error_energy(DD_mat1,DD_numPort1,DD_numFreq1,DD_freqArray1,DD_mat2,DD_numPort2,DD_numFreq2,DD_freqArray2,mode1, myFigTitle,legend1_energy_err_string,legend2_err_string,legend3_err_string,IndexArr,typeArr,locArr,flag_relative_err,flag_abs_err,flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);
    
    
    myFigTitle = 'Phase delay';
    IndexArr = [[2 1]];    
    typeArr = {'DEL'};
    locArr = {'northeast'}; % location of legend     
    [picList,titleList] = plot_S_Freq(DD_mat1,DD_numPort1,DD_numFreq1,DD_freqArray1,DD_mat2,DD_numPort2,DD_numFreq2,DD_freqArray2,mode1, myFigTitle,legend1_string,legend2_string, IndexArr,typeArr,locArr,flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);
    
    [DD_Zout1, DD_timeDura1] = gen_TDR_graph(DD_mat1,DD_numPort1,DD_numFreq1,DD_freqArray1*1e9,ZRef1,riseTime,timeRes,dura,timeDelay,rollOff,filterType);
    [DD_Zout2, DD_timeDura2] = gen_TDR_graph(DD_mat2,DD_numPort2,DD_numFreq2,DD_freqArray2*1e9,ZRef2,riseTime,timeRes,dura,timeDelay,rollOff,filterType);
    IndexArr = [[1 1] [2 2] ];
    locArr = {'southeast','southeast'};
    myFigTitle = 'Diff TDR';
    [picList,titleList] = plot_S_time(DD_Zout1,DD_timeDura1,DD_numPort1,DD_Zout2,DD_timeDura2,DD_numPort2,mode1,myFigTitle,legend1_string,legend2_string,IndexArr,locArr,flag_offset,offsetIndex,flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);
end

if flag_CC == 1
    mode1 = 'CC';
    mode2 = 'CC';
    [CC_mat1,CC_numPort1,CC_numFreq1,CC_freqArray1,ZRef1] = read_touchstone_file(file1,mode1);
    [CC_mat2,CC_numPort2,CC_numFreq2,CC_freqArray2,ZRef2] = read_touchstone_file(file2,mode2);
        
    myFigTitle = 'SCC insertion loss';
    IndexArr = [[2 1] [2 1]];    
    typeArr = {'MAG','PHA'};
    locArr = {'southwest','northwest'}; % location of legend     
    [picList,titleList] = plot_S_Freq(CC_mat1,CC_numPort1,CC_numFreq1,CC_freqArray1,CC_mat2,CC_numPort2,CC_numFreq2,CC_freqArray2,mode1, myFigTitle,legend1_string,legend2_string, IndexArr,typeArr,locArr,flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);
        
    myFigTitle = 'SCC return loss';
    IndexArr = [[1 1] [1 1] [2 2] [2 2]];    
    typeArr = {'MAG','PHA','MAG','PHA'}; 
    locArr = {'southeast','northwest','southeast','northwest'}; % location of legend     
    [picList,titleList] = plot_S_Freq(CC_mat1,CC_numPort1,CC_numFreq1,CC_freqArray1,CC_mat2,CC_numPort2,CC_numFreq2,CC_freqArray2,mode1, myFigTitle,legend1_string,legend2_string, IndexArr,typeArr,locArr,flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);
    
    myFigTitle = 'SCC insertion & return loss error';
    IndexArr = [[2 1] [1 1] [2 2]];    
    typeArr = {'MAG','MAG','MAG'}; 
    locArr = {'southeast','southeast','southeast',}; % location of legend     
    [picList,titleList] = plot_S_Freq_error(CC_mat1,CC_numPort1,CC_numFreq1,CC_freqArray1,CC_mat2,CC_numPort2,CC_numFreq2,CC_freqArray2,mode1, myFigTitle,legend1_err_string,legend2_err_string,legend3_err_string, IndexArr,typeArr,locArr,flag_relative_err,flag_abs_err,flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);
    [picList,titleList]=plot_S_Freq_error_all(CC_mat1,CC_numPort1,CC_numFreq1,CC_freqArray1,CC_mat2,CC_freqArray2,myFigTitle,...
    flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);

    myFigTitle = 'SCC insertion & return loss energy error';
    IndexArr = [[2 1] [1 1] [2 2]];    
    typeArr = {'MAG','MAG','MAG'}; 
    locArr = {'southeast','southeast','southeast',}; % location of legend     
    [picList,titleList] = plot_S_Freq_error_energy(CC_mat1,CC_numPort1,CC_numFreq1,CC_freqArray1,CC_mat2,CC_numPort2,CC_numFreq2,CC_freqArray2,mode1, myFigTitle,legend1_err_string,legend2_err_string,legend3_err_string, IndexArr,typeArr,locArr,flag_relative_err,flag_abs_err,flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);


    [CC_Zout1, CC_timeDura1] = gen_TDR_graph(CC_mat1,CC_numPort1,CC_numFreq1,CC_freqArray1*1e9,ZRef1/2.0,riseTime,timeRes,dura,timeDelay,rollOff,filterType);
    [CC_Zout2, CC_timeDura2] = gen_TDR_graph(CC_mat2,CC_numPort2,CC_numFreq2,CC_freqArray2*1e9,ZRef2/2.0,riseTime,timeRes,dura,timeDelay,rollOff,filterType);
    IndexArr = [[1 1] [2 2] ];
    locArr = {'southeast','southeast'};
    myFigTitle = 'CC TDR';
    [picList,titleList] = plot_S_time(CC_Zout1,CC_timeDura1,CC_numPort1,CC_Zout2,CC_timeDura2,CC_numPort2,mode1,myFigTitle,legend1_string,legend2_string,IndexArr,locArr,flag_offset,offsetIndex,flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);

end


if flag_CD == 1
    mode1 = 'CD';
    mode2 = 'CD';
    [CD_mat1,CD_numPort1,CD_numFreq1,CD_freqArray1,ZRef1] = read_touchstone_file(file1,mode1);
    [CD_mat2,CD_numPort2,CD_numFreq2,CD_freqArray2,ZRef2] = read_touchstone_file(file2,mode2);
        
    myFigTitle = 'SCD insertion loss';
    IndexArr = [[2 1] [2 1]];    
    typeArr = {'MAG','PHA'};
    locArr = {'southwest','northwest'}; % location of legend     
    [picList,titleList] = plot_S_Freq(CD_mat1,CD_numPort1,CD_numFreq1,CD_freqArray1,CD_mat2,CD_numPort2,CD_numFreq2,CD_freqArray2,mode1, myFigTitle,legend1_string,legend2_string, IndexArr,typeArr,locArr,flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);
        
    myFigTitle = 'SCD return loss';
    IndexArr = [[1 1] [1 1] [2 2] [2 2]];    
    typeArr = {'MAG','PHA','MAG','PHA'};
    locArr = {'southeast','northwest','southeast','northwest'}; % location of legend     
    [picList,titleList] = plot_S_Freq(CD_mat1,CD_numPort1,CD_numFreq1,CD_freqArray1,CD_mat2,CD_numPort2,CD_numFreq2,CD_freqArray2,mode1, myFigTitle,legend1_string,legend2_string, IndexArr,typeArr,locArr,flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);

    myFigTitle = 'SCD insertion & return loss error';
    IndexArr = [[2 1] [1 1] [2 2]];    
    typeArr = {'MAG','MAG','MAG'};
    locArr = {'southeast','southeast','southeast'}; % location of legend     
    [picList,titleList] = plot_S_Freq_error(CD_mat1,CD_numPort1,CD_numFreq1,CD_freqArray1,CD_mat2,CD_numPort2,CD_numFreq2,CD_freqArray2,mode1, myFigTitle,legend1_err_string,legend2_err_string,legend3_err_string, IndexArr,typeArr,locArr,flag_relative_err,flag_abs_err,flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);
    [picList,titleList]=plot_S_Freq_error_all(CD_mat1,CD_numPort1,CD_numFreq1,CD_freqArray1,CD_mat2,CD_freqArray2,myFigTitle,...
    flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);

    myFigTitle = 'SCD insertion & return loss energy error';
    IndexArr = [[2 1] [1 1] [2 2]];    
    typeArr = {'MAG','MAG','MAG'};
    locArr = {'southeast','southeast','southeast'}; % location of legend     
    [picList,titleList] = plot_S_Freq_error_energy(CD_mat1,CD_numPort1,CD_numFreq1,CD_freqArray1,CD_mat2,CD_numPort2,CD_numFreq2,CD_freqArray2,mode1, myFigTitle,legend1_err_string,legend2_err_string,legend3_err_string, IndexArr,typeArr,locArr,flag_relative_err,flag_abs_err,flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);
end

if flag_DC == 1
    mode1 = 'DC';
    mode2 = 'DC';
    [DC_mat1,DC_numPort1,DC_numFreq1,DC_freqArray1,ZRef1] = read_touchstone_file(file1,mode1);
    [DC_mat2,DC_numPort2,DC_numFreq2,DC_freqArray2,ZRef2] = read_touchstone_file(file2,mode2);
        
    myFigTitle = 'SDC insertion loss';
    IndexArr = [[2 1] [2 1]];    
    typeArr = {'MAG','PHA'};
    locArr = {'southwest','northwest'}; % location of legend     
    [picList,titleList] = plot_S_Freq(DC_mat1,DC_numPort1,DC_numFreq1,DC_freqArray1,DC_mat2,DC_numPort2,DC_numFreq2,DC_freqArray2,mode1, myFigTitle,legend1_string,legend2_string, IndexArr,typeArr,locArr,flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);
        
    myFigTitle = 'SDC return loss';
    IndexArr = [[1 1] [1 1] [2 2] [2 2]];    
    typeArr = {'MAG','PHA','MAG','PHA'};
    locArr = {'southeast','northwest','southeast','northwest'}; % location of legend     
    [picList,titleList] = plot_S_Freq(DC_mat1,DC_numPort1,DC_numFreq1,DC_freqArray1,DC_mat2,DC_numPort2,DC_numFreq2,DC_freqArray2,mode1, myFigTitle,legend1_string,legend2_string, IndexArr,typeArr,locArr,flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);

    myFigTitle = 'SDC insertion & return loss error';
    IndexArr = [[2 1] [1 1] [2 2]];    
    typeArr = {'MAG','MAG','MAG'};
    locArr = {'southeast','southeast','southeast'}; % location of legend     
    [picList,titleList] = plot_S_Freq_error(DC_mat1,DC_numPort1,DC_numFreq1,DC_freqArray1,DC_mat2,DC_numPort2,DC_numFreq2,DC_freqArray2,mode1, myFigTitle,legend1_err_string,legend2_err_string,legend3_err_string, IndexArr,typeArr,locArr,flag_relative_err,flag_abs_err,flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);
    [picList,titleList]=plot_S_Freq_error_all(DC_mat1,DC_numPort1,DC_numFreq1,DC_freqArray1,DC_mat2,DC_freqArray2,myFigTitle,...
    flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);

    myFigTitle = 'SDC insertion & return loss energy error';
    IndexArr = [[2 1] [1 1] [2 2]];    
    typeArr = {'MAG','MAG','MAG'};
    locArr = {'southeast','southeast','southeast'}; % location of legend     
    [picList,titleList] = plot_S_Freq_error_energy(DC_mat1,DC_numPort1,DC_numFreq1,DC_freqArray1,DC_mat2,DC_numPort2,DC_numFreq2,DC_freqArray2,mode1, myFigTitle,legend1_err_string,legend2_err_string,legend3_err_string, IndexArr,typeArr,locArr,flag_relative_err,flag_abs_err,flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);
end


%consistency test
if flag_2X_n_DUT_test == 1
    
    legend1_string=legend3_string;
    legend2_string=legend4_string;
    
    mode1 = 'SE';
    mode2 = 'SE';
    [SE_mat1,SE_numPort1,SE_numFreq1,SE_freqArray1,ZRef1] = read_touchstone_file(file3,mode1); % 2X thru
    [SE_mat2,SE_numPort2,SE_numFreq2,SE_freqArray2,ZRef2] = read_touchstone_file(file4,mode2); % 2X + DUT   
    
    [SE_Zout1, SE_timeDura1] = gen_TDR_graph(SE_mat1,SE_numPort1,SE_numFreq1,SE_freqArray1*1e9,ZRef1,riseTime,timeRes,dura,timeDelay,rollOff,filterType);
    [SE_Zout2, SE_timeDura2] = gen_TDR_graph(SE_mat2,SE_numPort2,SE_numFreq2,SE_freqArray2*1e9,ZRef2,riseTime,timeRes,dura,timeDelay,rollOff,filterType);
    
    myFigTitle = 'SE 2x-thru vs. fixture';
    
    if (flag_s4p == 1)
        IndexArr = [[1 1] [2 2] [3 3] [4 4]];    
        locArr = {'southeast','southeast','southeast','southeast'};
    else
        IndexArr = [[1 1] [2 2]];    
        locArr = {'southeast','southeast'};        
    end
    
    flag_offset = 0;
    offsetIndex = 0;    
    mode1 = 'SE';
    [picList,titleList] = plot_S_time(SE_Zout1,SE_timeDura1,SE_numPort1,SE_Zout2,SE_timeDura2,SE_numPort2,mode1,myFigTitle,legend1_string,legend2_string,IndexArr,locArr,flag_offset,offsetIndex,flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);

    
    % applicable to diff only.
%     myFigTitle = 'SE 2x-thru RL consistency';
%     legend1_string='2X-thru (left)';
%     legend2_string='2X-thru (right)';    
%     mode1 = 'SE';
%     
%     
%     IndexArr = [[1 1] [2 2]];
%     locArr = {'southeast','southeast'};
%     else
%     end
%     flag_offset = 1;    
%     offsetIndex = SE_numPort1/2;    
%     [picList,titleList] = plot_S_time(SE_Zout1,SE_timeDura1,SE_numPort1,SE_Zout1,SE_timeDura1,SE_numPort1,mode1,myFigTitle,legend1_string,legend2_string,IndexArr,locArr,flag_offset,offsetIndex,flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);
    
    if (flag_s4p == 1)
        mode1 = 'DD';
        mode2 = 'DD';
        [DD_mat1,DD_numPort1,DD_numFreq1,DD_freqArray1,ZRef1] = read_touchstone_file(file3,mode1);
        [DD_mat2,DD_numPort2,DD_numFreq2,DD_freqArray2,ZRef2] = read_touchstone_file(file4,mode2);

        ZRef1 = ZRef1*2;
        ZRef2 = ZRef2*2;

        [DD_Zout1, DD_timeDura1] = gen_TDR_graph(DD_mat1,DD_numPort1,DD_numFreq1,DD_freqArray1*1e9,ZRef1,riseTime,timeRes,dura,timeDelay,rollOff,filterType);
        [DD_Zout2, DD_timeDura2] = gen_TDR_graph(DD_mat2,DD_numPort2,DD_numFreq2,DD_freqArray2*1e9,ZRef2,riseTime,timeRes,dura,timeDelay,rollOff,filterType);

        IndexArr = [[1 1] [2 2] ];
        locArr = {'southeast','southeast'};
        myFigTitle = 'Diff 2x-thru vs. fixture';
        mode1 = 'DD';
        legend1_string='2X-thru';
        legend2_string='2X-thru+DUT';

        flag_offset = 0;
        offsetIndex = 0;        
        [picList,titleList] = plot_S_time(DD_Zout1,DD_timeDura1,DD_numPort1,DD_Zout2,DD_timeDura2,DD_numPort2,mode1,myFigTitle,legend1_string,legend2_string,IndexArr,locArr,flag_offset,offsetIndex,flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);


        myFigTitle = 'Diff 2x-thru RL consistency';
        legend1_string='2X-thru (left)';
        legend2_string='2X-thru (right)';    
        mode1 = 'DD';
        IndexArr = [1 1];
        locArr = {'southeast','southeast'};
        flag_offset = 1;
        offsetIndex = DD_numPort1/2;    
        [picList,titleList] = plot_S_time(DD_Zout1,DD_timeDura1,DD_numPort1,DD_Zout1,DD_timeDura1,DD_numPort1,mode1,myFigTitle,legend1_string,legend2_string,IndexArr,locArr,flag_offset,offsetIndex,flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);

        mode1 = 'CC';
        mode2 = 'CC';
        [CC_mat1,CC_numPort1,CC_numFreq1,CC_freqArray1,ZRef1] = read_touchstone_file(file3,mode1);
        [CC_mat2,CC_numPort2,CC_numFreq2,CC_freqArray2,ZRef2] = read_touchstone_file(file4,mode2);

        ZRef1 = ZRef1/2;
        ZRef2 = ZRef2/2;

        [CC_Zout1, CC_timeDura1] = gen_TDR_graph(CC_mat1,CC_numPort1,CC_numFreq1,CC_freqArray1*1e9,ZRef1,riseTime,timeRes,dura,timeDelay,rollOff,filterType);
        [CC_Zout2, CC_timeDura2] = gen_TDR_graph(CC_mat2,CC_numPort2,CC_numFreq2,CC_freqArray2*1e9,ZRef2,riseTime,timeRes,dura,timeDelay,rollOff,filterType);


        IndexArr = [1 1];
        locArr = {'southeast','southeast'};
        legend1_string='2X-thru';
        legend2_string='2X-thru+DUT';
        myFigTitle = 'CC 2x-thru vs. fixture';
        flag_offset = 0;
        offsetIndex = 0;        
        [picList,titleList] = plot_S_time(CC_Zout1,CC_timeDura1,CC_numPort1,CC_Zout2,CC_timeDura2,DD_numPort2,mode1,myFigTitle,legend1_string,legend2_string,IndexArr,locArr,flag_offset,offsetIndex,flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);    

        myFigTitle = 'CC 2x-thru RL consistency';
        legend1_string='2X-thru (left)';
        legend2_string='2X-thru (right)';    
        IndexArr = [1 1];
        locArr = {'southeast','southeast'};
        flag_offset = 1;
        offsetIndex = CC_numPort1/2;        
        [picList,titleList] = plot_S_time(CC_Zout1,CC_timeDura1,CC_numPort1,CC_Zout1,CC_timeDura1,CC_numPort1,mode1,myFigTitle,legend1_string,legend2_string,IndexArr,locArr,flag_offset,offsetIndex,flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);    
    end
end

if (flag_output_to_PowerPoint == 1)
    gen_PowerPoint(filePrefix,filePath,picList,titleList);
end
