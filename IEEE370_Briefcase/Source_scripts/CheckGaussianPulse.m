clc;
clear all;
close all;

datarate = 10e9;
rt = 0.4;
num_ui = 32;
dt = 1/datarate/num_ui
num_samples = 1000;
t=[-num_samples:num_samples]*dt; 
b=0;

sigma=rt/datarate/(sqrt(-log(0.8)) - sqrt(-log(0.2)));
for i=1:length(t)
 G(i) = exp(-t(i)^2/sigma^2);
end
middle = (length(t) - 1)/2;
start_point = 1.5*num_ui;
for i=1:length(t)
 GG(i) = G(1 + mod(i+middle-start_point,length(t)));
end

figure(1)
plot(dt*(1:length(GG))*1e12,GG, 'r','lineWidth', 4); hold on;

 
df = 1/length(t)/dt/2;
for i=1:(length(t)-1)/2
 om = 2*pi*df*(i-1);
 G3(i) = exp(-sigma^2*om^2)*sigma*sqrt(2*pi)*df;
end
 
G2 = fft(GG);

figure(22)
plot(imag(G2), 'r','lineWidth', 4); hold on;
G2(1)/G3(1)

figure(2)
plot((1:length(G2))*df/1e9,db(G2), 'r','lineWidth', 4); hold on;
plot((1:length(G3))*df/1e9,db(G3), '--b','lineWidth', 4); hold on;

G3 = add_conj(G3);
G4 = ifft(G3);
figure(4)
plot(G4, 'r','lineWidth', 4); hold on;
