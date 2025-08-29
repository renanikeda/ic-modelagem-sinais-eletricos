function MUAPT_signal = firingrate_HK(sys,sFreq,MUAPT_signal,theta,T,M,i)
    % T é o período dos disparos em segundos dividido pela freq de
    % amostragem
    sigma = 80;
    N = floor(M/T);
    phi(1) = 0; phi(2:N) = 1.5*randn(N-1,1);
    for k = 0:N-1
        h = impulse(sys)./sFreq;
        if i == 0
            MUAPT_signal((theta + k*T + round(sigma*phi(k+1))):(length(h)+theta + k*T + round(sigma*phi(k+1)))-1,1) = h;
        else
            MUAPT_signal((theta + i*M + k*T + round(sigma*phi(k+1))):(length(h) + theta + i*M + k*T + round(sigma*phi(k+1)))-1,1) = h;
        end
    end
end