function H2 = add_conj(H1)

N= length(H1);
H2 = H1;
for i=1:N-1
    H2(i+N) = conj(H1(N-i+1));
end