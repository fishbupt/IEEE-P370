function [picList,titleList] = savePicForPowerPoint(picList,titleList,tmpFile,thisFigTitle)


picList{end+1} = tmpFile;
titleList{end+1} = thisFigTitle;
Figures = findobj( 'Type', 'Figure' , '-not' , 'Tag' , figure(1) );
for nFigures= 1:length(Figures)
    if strcmpi(Figures(nFigures).Name, thisFigTitle)
        print(figure(Figures(nFigures).Number), '-dpng',tmpFile);
    end
end



% close all;

fig1h_figure1 = findall(0,'type','figure','Tag','figure1');
Figures = findobj( 'Type', 'Figure' , '-not' , 'Tag' , figure(1) );
other_figures = setdiff(Figures, fig1h_figure1);
NFigures = length( other_figures );
for nFigures = 2 : NFigures
  close( Figures( nFigures ) );
end
