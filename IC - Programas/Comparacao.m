function sys = Comparacao(MUAP, sFreq)
    %tic;
    fim = 0;
    melhor_n = 2;
    MSE_min = 0.0001;
    while fim == 0
        [Ahat, Bhat, Chat, Dhat] = ho_kalman(MUAP,melhor_n,sFreq);
        sys = ss(Ahat, Bhat, Chat, Dhat, 1/sFreq);
        %[z,p,k] = ss2zp(Ahat, Bhat, Chat, Dhat);
        %filtro = zpk(z,p,k,1/sFreq);
        yf = impulse(sys)/sFreq;
        [yf_igual,MUAP_igual] = igualaComprimento(yf,MUAP);
        MSE = mean((yf_igual - MUAP_igual).^2);
        %MSE = mean(abs(yf_igual - MUAP_igual));
        %fprintf("MSE: %f, ordem %d \n", MSE, size(Ahat,1));
        if MSE < MSE_min
            fim = 1;
        else
            melhor_n = melhor_n + 1;
        end
    end

%     figure(2);hold on; plot(yf_igual); plot(MUAP_igual);
%     title("Resposta ao impulso do Filtro Digital");
%     legend("MUAP HK","MUAP Original");    
    
    %tempo = toc;
    fprintf("MSE: %f, ordem %d \n", MSE, size(Ahat,1));
    %fprintf("Tempo de processamento: %f(s) \n", tempo);
end
