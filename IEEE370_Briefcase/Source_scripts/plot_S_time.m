% Last update: 03/05/2018
% Update by: Clement Luk (clement.luk@gmail.com)
%

function [picList,titleList] = plot_S_time(Zout1, timeDura1,numPort1,Zout2, timeDura2,numPort2,mode,myFigTitle,...
    legend1_string,legend2_string,IndexArr,locArr,flag_offset,offsetIndex,...
    flag_output_to_PowerPoint,flag_plot_one_graph_in_one_pic,filePrefix,filePath,picList,titleList)


[r_size,c_size] = size(IndexArr);


if (flag_plot_one_graph_in_one_pic == 0)
    f1=figure('name',myFigTitle);
end


x_axis_label1='Time(ns)';
y_axis_label1='Ohm';
myLightBlue=[0 128/255 255/255];
myRed=[255/255 0 0 ];

time_factor_display=0.5;


for ii = 1 : c_size/2
    if flag_offset == 0
        this_ii = IndexArr((ii-1)*2 + 1);
        this_jj = IndexArr( (ii-1)*2 + 2);
        if mode == 'SE'
            my_title = sprintf('S%d%d',this_ii,this_jj);
        else
            my_title = sprintf('S%s%d%d',mode,this_ii,this_jj);
        end

        thisFigTitle = sprintf('%s %s',myFigTitle,my_title);
        tmpFile = sprintf('%s\\%s %s %s.png',filePath,filePrefix,myFigTitle,my_title);
        
        
        if (flag_plot_one_graph_in_one_pic == 1)
            f1=figure('name',thisFigTitle);
            thisPlot = subplot(1,1,1);            
        else
            thisPlot = subplot(2,2,ii);
        end

        plot(thisPlot,timeDura1,squeeze(Zout1(this_ii,this_jj,:)),'Color',myLightBlue,'LineWidth',1.1) ;

        hold on;

        plot(thisPlot,timeDura2,squeeze(Zout2(this_ii,this_jj,:)),'Color',myRed,'LineWidth',1.1) ;

        set(get(gca, 'title'), 'string', my_title);

        %xlim([timeDura1(1) timeDura1(end)]);        
        xlim([-0.1 timeDura1(round(end*time_factor_display))]);
        %xlim([-0.5 2.5]);
        xlabel(x_axis_label1);
        ylabel(y_axis_label1);
        legend(legend1_string,legend2_string,'location',char(locArr(ii)));

        grid on;
        hold off;
        
        if (flag_output_to_PowerPoint == 1) && (flag_plot_one_graph_in_one_pic == 1)
            [picList,titleList] = savePicForPowerPoint(picList,titleList,tmpFile,thisFigTitle);
        end
        
    else
        this_ii = IndexArr((ii-1)*2 + 1);
        this_jj = IndexArr( (ii-1)*2 + 2);
        if mode == 'SE'
            my_title = sprintf('S%d%d vs. S%d%d',this_ii,this_jj,this_ii+offsetIndex,this_jj+offsetIndex);
        else
            my_title = sprintf('S%s%d%d vs. S%s%d%d',mode,this_ii,this_jj,mode,this_ii+offsetIndex,this_jj+offsetIndex);
        end

        thisFigTitle = sprintf('%s %s',myFigTitle,my_title);
        tmpFile = sprintf('%s\\%s %s %s.png',filePath,filePrefix,myFigTitle,my_title);
        
        
        if (flag_plot_one_graph_in_one_pic == 1)
            f1=figure('name',thisFigTitle);
            thisPlot = subplot(1,1,1);            
        else
            thisPlot = subplot(2,2,ii);
        end
        
        
        plot(thisPlot,timeDura1,squeeze(Zout1(this_ii,this_jj,:)),'Color',myLightBlue,'LineWidth',1.1) ;

        hold on;

        plot(thisPlot,timeDura2,squeeze(Zout2(this_ii+offsetIndex,this_jj+offsetIndex,:)),'Color',myRed,'LineWidth',1.1) ;

        set(get(gca, 'title'), 'string', my_title);

        %xlim([timeDura1(1) timeDura1(end)]);        
        xlim([-0.1 timeDura1(round(end*time_factor_display))]);
        xlabel(x_axis_label1);
        ylabel(y_axis_label1);
        legend(legend1_string,legend2_string,'location',char(locArr(ii)));

        grid on;
        hold off;        
        
        if (flag_output_to_PowerPoint == 1) && (flag_plot_one_graph_in_one_pic == 1)
            [picList,titleList] = savePicForPowerPoint(picList,titleList,tmpFile,thisFigTitle);
        end
        
    end
end

if (flag_output_to_PowerPoint == 1) && (flag_plot_one_graph_in_one_pic == 0) % a combined graph    
    tmpFile = sprintf('%s\\%s_%s.png',filePath,filePrefix,myFigTitle);
    thisFigTitle = myFigTitle;
    [picList,titleList] = savePicForPowerPoint(picList,titleList,tmpFile,thisFigTitle);
end


end

