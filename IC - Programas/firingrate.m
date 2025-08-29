function h = firingrate(T,M,theta)
    % T é o período dos disparos em segundos dividido pela freq de
    % amostragem
    sigma = 80;
    h = zeros(M,1);
    N = floor(M/T);
    phi(1) = 0; phi(2:N) = randn(N-1,1);
    for k = 0:N-1
        h(theta + k*T + round(sigma*phi(k+1)),1) = 1;
    end
    h = h(1:M);
end