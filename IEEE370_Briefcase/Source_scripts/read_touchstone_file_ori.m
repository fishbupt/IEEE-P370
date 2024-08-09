function [mat,numPort,numFreq,freqArray,ZRef] = read_touchstone_file(in_file,conv_mode)


% my_jar_file = 'TouchStoneJar.jar';
% dpath = strcat(pwd,filesep,my_jar_file);
% javaaddpath(dpath,'-end');

%import readtouch.TouchStoneJar; % load class
import readtouch.*; % load class
MyObj = TouchStoneJar; % main class
retMat = javaMethod('ReadFile',MyObj,in_file,conv_mode);


% order as 1)num-of-port 2) num-of-freq, 3)Ref Z 4) 4)each freq value, 5)per each freq matrix value real then imaginary
cc = 1;

numPort = retMat(cc); % 1
cc = cc + 1;

numFreq = retMat(cc); % 2
cc = cc + 1;

ZRef = retMat(cc); % 3
cc = cc + 1;

mat = zeros(numPort,numPort,numFreq);

freqArray = zeros(numFreq,1); % 4

for ii = 1 : numFreq
    freqArray(ii) = retMat(cc); 
    cc = cc + 1;
end

% real part
for kk = 1 : numFreq
    for ii = 1 : numPort
        for jj = 1 : numPort
            mat(ii,jj,kk) = retMat(cc);
            cc = cc + 1;
        end
    end
end

% imag
for kk = 1 : numFreq
    for ii = 1 : numPort
        for jj = 1 : numPort
            mat(ii,jj,kk) = mat(ii,jj,kk) + (1i)*retMat(cc);
            cc = cc + 1;
        end
    end
end

abc = 0;

