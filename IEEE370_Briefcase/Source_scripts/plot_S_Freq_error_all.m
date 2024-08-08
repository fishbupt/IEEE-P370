% Last update: 03/05/2018
% Update by: Clement Luk (clement.luk@gmail.com)
%
function [picList,titleList] = plot_S_Freq_error_all(mat1,numPort1,numFreq1,freqArray1,mat2,freqArray2,myFigTitle,...
    flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList)

% type 
% 1: mag, 2:phase, 3:phase delay

%[r_size,c_size] = size(IndexArr);
Fmax=24;

x_axis_label1='Freq(GHz)';
y_axis_label1='Magnitude(dB)';
y_axis_label4='Magnitude';

myLightBlue=[0 128/255 255/255];
myRed=[255/255 0 0 ];
myGreen=[0 128/255 0];


%% Absolute Magnitude error in dB
thisFigTitle = sprintf('%s Absolute ESM in dB', myFigTitle);
tmpFile = sprintf('%s\\%s %s.png',filePath,filePrefix,thisFigTitle);

f2=figure('name',thisFigTitle);
f2.WindowState = 'maximized';

kk=0;

for this_jj=1:numPort1
    for this_ii = 1:numPort1
        
        kk=kk+1;
        thisPlot = subplot(numPort1,numPort1,kk);
        EF = abs(mat1(this_ii,this_jj,:))-abs(mat2(this_ii,this_jj,:)); % error function
        Level1=-30*ones(size(freqArray1));
        Level2=-20*ones(size(freqArray1));
        Level3=-10*ones(size(freqArray1));
        plot(thisPlot,freqArray1,20*log10(squeeze(abs(EF))),'Color',myLightBlue,'LineWidth',1.1);
        hold on
        plot(thisPlot,freqArray1(1:find(freqArray1==Fmax)), Level1(1:find(freqArray1==Fmax)), freqArray1(1:find(freqArray1==Fmax)), Level2(1:find(freqArray1==Fmax)), freqArray1(1:find(freqArray1==Fmax)), Level3(1:find(freqArray1==Fmax)))
        
        xlim([freqArray1(1) freqArray1(numFreq1)]);
        xlabel(x_axis_label1);
        ylabel(y_axis_label1);
        grid on
    end
end

suptitle(thisFigTitle);
if (flag_output_to_PowerPoint == 1) && (flag_plot_one_graph_in_one_pic == 1)
    tmpFile = sprintf('%s\\%s_%s.png',filePath,filePrefix,thisFigTitle);
    [picList,titleList] = savePicForPowerPoint(picList,titleList,tmpFile,thisFigTitle);
end

end

