function [sys,yf] = Comparacao2(MUAP, sFreq)
    %tic;
    fim = 0;
    melhor_n = 2;
    MSE_min = 0.0001;
    y = janela(MUAP);
    dt = 1/sFreq;


    bigHankel = hankel(y(2:end));
    H = bigHankel(1:end-1,1:end-1); 
    Hup = bigHankel(2:end,1:end-1); 

    [U,S,V] = svd(H);
    
    while fim == 0
        Us = U(:,1:melhor_n); Ss = S(1:melhor_n,1:melhor_n); Vs = V(:,1:melhor_n);
        Ok = Us*sqrtm(Ss); 
        Cl = sqrtm(Ss)*Vs';

        Ahat = (Ok\Hup)/Cl; % Ou pinv(Ok)*Hup*pinv(Cl);
        Bhat = Cl(:,1); 
        Chat = Ok(1,:); 
        Dhat = y(1);  
        sys = ss(Ahat, Bhat, Chat, Dhat,dt);
        %sys = zpk(sys);
        yf = impulse(sys)/sFreq;
        [yf_igual,MUAP_igual] = igualaComprimento(yf,y);
        MSE = mean((yf_igual - MUAP_igual).^2);
        if MSE < MSE_min
            fim = 1;
        else
            melhor_n = melhor_n + 1;
        end
    end
    %tempo = toc;
    %fprintf("Tempo de processamento: %f(s) \n", tempo);
end
