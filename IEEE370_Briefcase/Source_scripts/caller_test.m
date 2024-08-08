

file1 = 'C:\DATA\dev\P370\ReadTouch\test_files\IT8-46mm_.STRAIGHT.s4p';
mode1 = 'DD';

file2 = 'C:\DATA\dev\P370\ReadTouch\test_files\IT8-46mm_.STRAIGHT.scale_UP_10.s4p';
mode2 = 'DD';

this_title='SDD21';
x_axis_label1='Frequency(GHz)';
y_axis_label1='Magnitude(dB)';
y_axis_label2='Phase(degree)';

legend1_string='DUT(no dbmd)';
legend2_string='DUT(with dbmd)';
this_loc='southwest';

[mat1,numPort1,numFreq1,freqArray1] = read_touchstone_file(file1,mode1);
[mat2,numPort2,numFreq2,freqArray2] = read_touchstone_file(file2,mode2);

f1=figure('name',this_title);

this_ii=1;
this_jj=2;
myLightBlue=[0 128/255 255/255];
plot(freqArray1,20*log10(squeeze(abs(mat1(this_ii,this_jj,:)))),'Color',myLightBlue,'LineWidth',1.1) ;

hold on;
myRed=[255/255 0 0 ];
plot(freqArray2,20*log10(squeeze(abs(mat2(this_ii,this_jj,:)))),'Color',myRed,'LineWidth',1.1);
set(get(gca, 'title'), 'string', this_title);


xlabel(x_axis_label1);
ylabel(y_axis_label1);
legend(legend1_string,legend2_string,'location',this_loc);

grid on;
hold off;


f2=figure('name',this_title);
this_ii=1;
this_jj=2;
myLightBlue=[0 128/255 255/255];
plot(freqArray1,squeeze(angle(mat1(this_ii,this_jj,:)).*(180/pi)),'Color',myLightBlue,'LineWidth',1.1) ;


hold on;
myRed=[255/255 0 0 ];
plot(freqArray2,squeeze(angle(mat2(this_ii,this_jj,:)).*(180/pi)),'Color',myRed,'LineWidth',1.1) ;
set(get(gca, 'title'), 'string', this_title);


ylim([-200 200]);
xlabel(x_axis_label1);
ylabel(y_axis_label2);
grid on;
legend(legend1_string,legend2_string);




abc=0;