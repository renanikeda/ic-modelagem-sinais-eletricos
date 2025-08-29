function [ah, w, melhor_lambda] = Comparacao_Hermite(MUAP, sFreq)
    tic;
    MSE = 100;
    fim = 0;
    melhor_n = 2;
    MSE_min = 0.00001;
    melhor_lambda = 0;
    
    for lambda = 0.0005:0.0005:0.005
        [y, ah, w, MSE_novo] = hermiteAR(MUAP, sFreq, 16, lambda);
        if MSE_novo < MSE
            melhor_lambda = lambda;
            MSE = MSE_novo;
        end 
    end
    
    while fim == 0
        [y, ah, w, MSE] = hermiteAR(MUAP, sFreq, melhor_n, melhor_lambda);
        if MSE < MSE_min || melhor_n > 50
            fim = 1;
        else
            melhor_n = melhor_n + 1;
        end
    end
    tempo = toc;
    fprintf("Tempo de processamento: %f(s) \n", tempo);
end