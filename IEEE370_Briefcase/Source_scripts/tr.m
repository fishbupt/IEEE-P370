function Smat = tr(filename)
% Author: Hansel Dsilva (hansel.dsilva@intel.com) and Se-Jung Moon (se-jung.moon@intel.com) 
% Date: 09/17/2018 

% Determine number of ports
nprt = str2double(regexpi(filename,'(?<=.*?\.s)\d+','match'));

% Open File
fid1=fopen(filename,'r');

% Search for the option line
noOption=1;

idx_temp= 1;
comment= {};
while(noOption)
    comment{idx_temp, 1}=lower(fgetl(fid1));
    inpln= comment{idx_temp, 1};
    if(regexp(comment{idx_temp,1},'^#'))
        noOption=0;
    end
    idx_temp= idx_temp+1;
end
clear idx_temp

% Determine the frequency scale
fprefix = ' kmg';
fprefixs = [1 1e3 1e6 1e9];
inprefix = regexpi(inpln,'.(?=hz)','match');
freq_scale = fprefixs(fprefix*1==inprefix{1}*1);

% Determine the format (MA,DB,RI)
fmat=['ma';'db';'ri'];
fmatget = regexp(inpln,'(ma|db|ri)','match');
frmt = find((sum(fmat*1==ones(3,1)*fmatget{1},2)==2));

% Find the reference impedance.  Does not consider scientific notation (this can be added if necessary)
% Zref = str2double(regexp(inpln,'(?<=r\s+)\d+(\.\d+)?','match'));
Zref= strsplit(inpln, ' ');
Zref= str2double(Zref(end));

% Read in Data: Assume no noise data
dat = textscan(fid1,'%f','CommentStyle','!');
fclose(fid1);
dat2 = dat{1};

% Fold data into (nprt)x(nprt)x(nf) structure
ppf = (nprt*nprt*2+1); %data points per frequency
nf = length(dat2)/ppf; %number of frequency points

%First fold into data by frequency
dat_fc = reshape(dat2,[],nf); %data in frequency columns

%Get data part 1 and part 2
dat_d1 = dat_fc(2:2:end,:);
dat_d2 = dat_fc(3:2:end,:);

%Combine dat_d1 and dat_d2 according to input format
if   frmt==1                %MA
    dat_ri=dat_d1.*exp(sqrt(-1).*dat_d2/180*pi);
elseif  frmt==2             %DB
    dat_ri=10.^(dat_d1/20).*exp(sqrt(-1).*dat_d2/180*pi);
else                        %RI
    dat_ri=dat_d1+ sqrt(-1).*dat_d2;
end

%Fold into desired dimension
S=permute(reshape(dat_ri,nprt,nprt,nf),[2 1 3]); %after reshape the s-matrix is transposed, use permute to transpose a 3d matrix

%Save data in structure
Smat=[];
if isempty(freq_scale)
    freq_scale=1;
end

Smat.Freq=dat_fc(1,:).*freq_scale;
Smat.S_Parameters=S;
Smat.Zref=Zref;
Smat.nprt=nprt;
Smat.comments= comment;