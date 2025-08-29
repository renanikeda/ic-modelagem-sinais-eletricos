function W = gerarBaseAH(ordem,tamanho_MUAP,lambda,delta_lambda,sFreq,N)
    tic;
    lambda_novo = lambda;
    W = zeros(tamanho_MUAP,ordem,N);
    y = zeros(tamanho_MUAP,1);
    for i = 1:N
        W(:,:,i)=hermiteAR_base(y(1:end-1),sFreq,ordem,lambda_novo);
        lambda_novo = lambda_novo + delta_lambda;
    end
    tempo = toc;
    fprintf("Tempo MUAPT HoKalman: %f(s) \n", tempo);
end