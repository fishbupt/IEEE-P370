% Last update: 03/05/2018
% Update by: Clement Luk (clement.luk@gmail.com)
%

function [picList,titleList] = plot_S_Freq_error_energy(mat1,numPort1,numFreq1,freqArray1,mat2,numPort2,numFreq2,freqArray2,mode,myFigTitle,...
    legend1_string,legend2_string,legend3_string,IndexArr,typeArr,locArr,...
    flag_relative_err,flag_abs_err,...
    flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList);

% type 
% 1: mag, 2:phase, 3:phase delay

[r_size,c_size] = size(IndexArr);


if (flag_plot_one_graph_in_one_pic == 0)
    f1=figure('name',myFigTitle);
end


x_axis_label1='Frequency(GHz)';
y_axis_label1='Magnitude(dB)';
y_axis_label2='Phase(degree)';
y_axis_label3='Delay(ps)';
myLightBlue=[0 128/255 255/255];
myRed=[255/255 0 0 ];

legend1_string = 'Intgd energy rel err';

for ii = 1 : c_size/2
    this_ii = IndexArr((ii-1)*2 + 1);
    this_jj = IndexArr( (ii-1)*2 + 2);
    if mode == 'SE'
        my_title = sprintf('S%d%d',this_ii,this_jj);
    else
        my_title = sprintf('S%s%d%d',mode,this_ii,this_jj);
    end
    
    thisFigTitle = sprintf('%s %s %s',myFigTitle,my_title,char(typeArr(ii)));
    tmpFile = sprintf('%s\\%s %s %s %s.png',filePath,filePrefix,myFigTitle,my_title,char(typeArr(ii)));

    
    if char(typeArr(ii)) == 'MAG' % magnitude
        
        if (flag_plot_one_graph_in_one_pic == 1)
            f1=figure('name',thisFigTitle);
            thisPlot = subplot(1,1,1);            
        else
            thisPlot = subplot(2,2,ii);
        end

        
        Energy1 = zeros(numFreq1,1);
        Energy2 = zeros(numFreq1,1);
        avgEnergy = zeros(numFreq1,1);
        Del = zeros(numFreq1,1);
        
        for kk = 2 : numFreq1
            Energy1(kk) = trapz(freqArray1(1:kk),abs(mat1(this_ii,this_jj,1:kk)).^2);
            Energy2(kk) = trapz(freqArray1(1:kk),abs(mat2(this_ii,this_jj,1:kk)).^2);            
            avgEnergy(kk) = 0.5*(Energy1(kk)+Energy2(kk));            
            Del(kk) = trapz(freqArray1(1:kk),abs(mat1(this_ii,this_jj,1:kk)-mat2(this_ii,this_jj,1:kk)).^2);
        end
     
        EF = Del(:)./avgEnergy(:); % error function        
        plot(thisPlot,freqArray1,20*log10(squeeze(abs(EF))),'Color',myLightBlue,'LineWidth',1.1) ;
        

        hold on;
        
                
        set(get(gca, 'title'), 'string', my_title);

        xlim([freqArray1(1) freqArray1(numFreq1)]);
        xlabel(x_axis_label1);
        ylabel(y_axis_label1);
        legend(legend1_string,'location',char(locArr(ii)));

        grid on;
        hold off;
        
        if (flag_output_to_PowerPoint == 1) && (flag_plot_one_graph_in_one_pic == 1)
            [picList,titleList] = savePicForPowerPoint(picList,titleList,tmpFile,thisFigTitle);
        end
        
    elseif char(typeArr(ii)) == 'PHA' % phase
        
        thisPlot = subplot(2,2,ii);
        
        EF = mat1(this_ii,this_jj,:) - mat2(this_ii,this_jj,:); % error function
        
        if (flag_abs_err == 1)
            %plot(thisPlot,freqArray1,squeeze(angle(mat1(this_ii,this_jj,:)).*(180/pi)),'Color',myLightBlue,'LineWidth',1.1) ;
        end

        hold on;        
        
        if (flag_relative_err == 1)
            %plot(thisPlot,freqArray2,squeeze(angle(mat2(this_ii,this_jj,:)).*(180/pi)),'Color',myRed,'LineWidth',1.1) ;
        end
        set(get(gca, 'title'), 'string', my_title);

        xlim([freqArray1(1) freqArray1(numFreq1)]);
        ylim([-200 200]);
        xlabel(x_axis_label1);
        ylabel(y_axis_label2);
        grid on;
        legend(legend1_string,legend2_string);
    elseif char(typeArr(ii)) == 'DEL' % delay
        thisPlot = subplot(2,2,ii);
        
        if (flag_abs_err == 1)
            %plot(thisPlot,freqArray1,squeeze(unwrap(angle(mat1(this_ii,this_jj,:)))) .*(-1000./(2*pi.*freqArray1)),'Color',myLightBlue,'LineWidth',1.1) ; % 1000 is to scale it up to ps
        end

        hold on;        
        if (flag_relative_err == 1)
            %plot(thisPlot,freqArray2,squeeze(unwrap(angle(mat2(this_ii,this_jj,:)))).*(-1000./(2*pi.*freqArray2)),'Color',myRed,'LineWidth',1.1) ;% 1000 is to scale it up to ps
        end
        
        set(get(gca, 'title'), 'string', my_title);

        xlim([freqArray1(1) freqArray1(numFreq1)]);
        xlabel(x_axis_label1);
        ylabel(y_axis_label3);
        grid on;
        legend(legend1_string,legend2_string);        
    end
    
    
end

if (flag_output_to_PowerPoint == 1) && (flag_plot_one_graph_in_one_pic == 0) % a combined graph    
    tmpFile = sprintf('%s\\%s_%s.png',filePath,filePrefix,myFigTitle);
    thisFigTitle = myFigTitle;
    [picList,titleList] = savePicForPowerPoint(picList,titleList,tmpFile,thisFigTitle);
end


end

