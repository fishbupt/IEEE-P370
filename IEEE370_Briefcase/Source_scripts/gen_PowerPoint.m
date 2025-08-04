% Last update: 03/05/2018
% Update by: Clement Luk (clement.luk@gmail.com)
%
function [] = gen_PowerPoint(filePrefix,filePath,picList,titleList)

%picList = {'C:\DATA\dev\P370\M_files\reader2\test1.png';'C:\DATA\dev\P370\M_files\reader2\test2.png'};
%titleList = {'Delay';'Insertion loss'};

[r_size,c_size] = size(picList);


%% Open PowerPoint as a COM Automation server
h = actxserver('PowerPoint.Application');
% Show the PowerPoint window
h.Visible = 1;

 
%% ADD PRESENTATION
% View the methods that can be invoked
h.Presentation.invoke;
% Add a presentation via "Add" method
Presentation = h.Presentation.Add;

%% ADD SLIDES
% View the methods that can be invoked
Presentation.Slides.invoke;


% IF USING OFFICE 2007, use these commands:
blankSlide = Presentation.SlideMaster.CustomLayouts.Item(2);


for ii=1: c_size
    SlideN = Presentation.Slides.AddSlide(ii,blankSlide);
    
    %Image1 = Slide1.Shapes.AddPicture('<full path>\test1.png','msoFalse','msoTrue',100,20,500,500)
    %SlideN.Shapes.AddPicture(char(picList(ii)),'msoFalse','msoTrue',0,0);
    
    SlideN.Shapes.AddPicture(char(picList(ii)),'msoFalse','msoTrue',0,0);
    SlideN.Shapes.Title.TextFrame.TextRange.Text=char(titleList(ii));
end

tmpFile = sprintf('%s\\%s_Report.pptx',filePath,filePrefix);

Presentation.SaveAs(tmpFile);

h.Quit;

h.delete;

return ;
