function [index,err] = alignsignals2(x,y)

 y=y';
 x=x';
 
 n= length(x);
 m = round(length(x)*0.1);
 mm = round(length(x)*0.01);
 xx = x(1:m);
 xx(m+1:m+mm) = x(n-mm+1:n);
 yy = y(1:m);
 yy(m+1:m+mm) = y(n-mm+1:n);
 x = xx;
 y=yy;
 
 yy = y(1:m);
 
[Mx,Ix] = max(x);
[My,Iy] = max(y);


% figure(4)
% plot(x); hold on;
% plot(y); hold on;


index = Ix-Iy;
yy = circshift(y,index);

% figure(3)
% plot(x); hold on;
% plot(yy); hold on;

n = min(1000,round(length(x)*0.1));
error = length(x);
error_ind = 0;
for k= -n+index:1:n+index
    yy = circshift(y,k);
    curr_error = norm(yy-x);
    if (error > curr_error)
        error_ind = k;
        error = curr_error;
    end
end
y = circshift(y,error_ind);
err = norm(y-x);
index = -1*error_ind;
% figure(5)
% plot(x); hold on;
% plot(y); hold on;