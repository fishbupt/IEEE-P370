function Hr = COM_receiver_noise_filter(f,fr)
% reciever filter in COM defined by eq 93A-20
% f = f*1e9;
fdfr = f./fr;
Hr = 1./(1 - 3.414214.*(fdfr).^2 + fdfr.^4 + 1i.*2.613126.*(fdfr - fdfr.^3)); % eq 93A-20