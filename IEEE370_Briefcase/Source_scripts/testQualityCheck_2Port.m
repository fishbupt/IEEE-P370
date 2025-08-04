clc;
clear all;
close all;



%Read Data
[freq,Sdata,npts] = fromtouchn('2_Beaty_structure/N2X_Thru_NZ_32GHz_50M.s2p');

port_num = 2;
data_rate = 20; %data rate in Gbps
rise_per = 0.4; % rise time - fraction of UI
sample_per_UI = 32;

pulse_shape = 1; %1 is Gaussian; 2 is Rectangular with Butterworth filter; 3 is Rectangular with Gaussian filter;  
extrapolation_method = 2; %1 is constant extrapolation; 2 is zero padding;
%Frequency domain checking
[causality_metric_freq, reciprocity_metric_freq, passivity_metric_freq] = qualityCheckFrequencyDomain(Sdata,npts,port_num);

%Time domain checking
[causality_metric, reciprocity_metric, passivity_metric] = qualityCheck(freq,Sdata,port_num,data_rate,sample_per_UI,rise_per,pulse_shape,extrapolation_method,1);

Frequency_Causality_Passivity_Recirocity = [ causality_metric_freq passivity_metric_freq reciprocity_metric_freq]
Time_Causality_Passivity_Recirocity = [ causality_metric/2 passivity_metric/2 reciprocity_metric/2]
