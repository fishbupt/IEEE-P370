function [Zout, timeDura] = gen_TDR_graph(mat1,numPort1,numFreq1,freqArray1,ZRef1,riseTime,timeRes,dura,timeDelay,rollOff,filterType)

% ======== TDR parameter  ==============
%riseTime = 12.5e-12; % rise time (20-80%)
%timeRes = 5e-12; % resolution in time
%dura = 5e-9;
% filter, butterworth
%rollOff = -20; 
%filterType = 'B'; % butterworth 
%timeDelay = 1000e-12;% 1ns


inVolt = 1;% input voltage
DC = 5e-3; % 5mOhm

Bandwidth = 0.35/((riseTime/0.6)*0.8) ; % from TG3 (0.35/rise time in 10-90%

flag_SetDC = 1; % set DC value
% ====================================

MaxFreq = 2 * freqArray1(numFreq1); % now, assume both freq array same size
timeStep = min(timeRes,1/MaxFreq);
period = 4*dura;
numStep = floor(period/timeStep);
if mod(numStep,2) == 1
    numStep = numStep - 1; % turn to even num
    period = numStep * timeStep;
end
numDuraStep = floor(dura/timeStep + 1);
freqStep = 1/period;
freqArr = (0:freqStep:(numStep-1)*freqStep)';

MaxIndexNewFreq = max(find(freqArr<=freqArray1(end)));
numDelayStep = floor(timeDelay/timeStep)+1;
timeDura=(0:timeStep:(numDuraStep-1)*timeStep);

mat_new = zeros(numPort1,numPort1,numStep);
mat_new(:,:,1:MaxIndexNewFreq) = spline_curve(mat1,freqArray1,freqArr(1:MaxIndexNewFreq),numPort1,MaxIndexNewFreq,flag_SetDC,DC,ZRef1);
Zout = gen_Waveform(inVolt,numStep,numDelayStep,riseTime,timeStep,filterType,Bandwidth,freqStep,rollOff,mat_new,numPort1,numDuraStep,ZRef1);

timeDura = (timeDura - ones(1,numDuraStep)*timeDelay)*1e9;



function [Zout] = gen_Waveform(inVolt,numStep,numDelayStep,riseTime,timeStep,filterType,inBandwidth,freqStep,rollOff,mat,numPort,numDuraStep,ZRef1)
waveForm = inVolt.*ones(numStep,1);
riseTime100 = riseTime/0.6;
numRiseTime = round(riseTime100 /timeStep); 

if numDelayStep > 1
    waveForm(1:numDelayStep-1) = 0;
end

for ii = numDelayStep : numDelayStep+numRiseTime
    waveForm(ii) = inVolt*((ii-numDelayStep)/numRiseTime);
end
waveForm(end:-1:end/2) = 0;

waveFilter = zeros(numStep,1);

if filterType == 'B' % Butterworth (from TG3)
    bandwidth = round(inBandwidth/freqStep);
    nn = rollOff/-10;    
    for ii = 1 : numStep
        if ii <= (numStep/2)
            waveFilter(ii) = 1 /sqrt(1+(ii/bandwidth)^nn);
        else
            waveFilter(ii) = waveFilter(numStep-ii+1);
        end
    end
elseif filterType == 'G' % Gaussian filter (from TG3)
    bandwidth = round(inBandwidth/freqStep);
    alpha = 1/sqrt(2);
    sigma = sqrt(-2*log(alpha))/(2*pi*inBandwidth);
    sigma2 = sigma^2;
    for ii = 1 : numStep
        if ii <= (numStep/2)
            waveFilter(ii) = exp(-2*(pi^2)*(freqStep*(ii-1))*sigma2);
        else
            waveFilter(ii) = waveFilter(numStep-ii+1);
        end
    end
    
end


fwave1 = fft(waveForm).*waveFilter;
temp1 = zeros(1,1,numStep);
temp1(1,1,:) = fwave1(:);
fwave2 = repmat(temp1,[numPort numPort 1]);
output=zeros(numPort,numPort,numStep);
for tt = 1 : numStep
    if tt <= (numStep/2)
        for ii = 1 : numPort
            for jj = 1 : numPort
                output(ii,jj,tt) = fwave2(ii,jj,tt).*mat(ii,jj,tt);   
            end
        end
    else
        output(:,:,tt) = conj(output(:,:,numStep-tt+1));
    end 
end


output2 = zeros(numPort,numPort,numStep);
for ii = 1 : numPort
    for jj = 1 : numPort
        output2(ii,jj,:) = ifft(squeeze(output(ii,jj,:)));
    end
end
output3 = real(output2(:,:,1:numDuraStep));
Zout = zeros(numPort,numPort,numDuraStep);
for ii = 1 : numPort
    gamma=output3(ii,ii,:);
    Zout(ii,ii,:) = ZRef1.*(1+gamma(:))./(1-gamma(:));
end






function [mat_new] = spline_curve(mat,freqOld,freqNew,numPort,numStep,flag_SetDC,DC,Z0)

mat_new = zeros(numPort,numPort,numStep);

for ii = 1 : numPort
    for jj = 1 : numPort
        mat_new(ii,jj,:) = interp1(freqOld,squeeze(mat(ii,jj,:)),freqNew,'spline');        
    end
end


 for ii = 1 : numPort
    for jj = 1 : numPort
        mat_new(ii,jj,1) = (Z0-(DC+Z0))/(DC+Z0);
    end
end

return ;