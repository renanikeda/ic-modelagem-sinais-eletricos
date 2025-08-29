function MUAPT_signal = MUAPT_AH(ah,w,lambda,sFreq)
    tic;
    y = janela(ah*w');
    y = padarray(y,[0 500-length(y)],0,'both');
    MVC = 50;
    tempo_total = 40;
    t_exp = [0:1/sFreq:tempo_total];
    N = length(t_exp);
    MNF_exp = (56.1259/(56.1259+44.0661)).*exp(-0.0141.*t_exp) + (44.0661/(56.1259+44.0661));
    %MNF_exp = (48.9/(48.9+53.7))*exp(-t_exp/4.8)+ 53.7/(48.9+53.7);
    firing_rate = 0.3*MVC + 8.44 + 5*randn(1,1);
    T = abs(round(sFreq/firing_rate));
    M = round(N/tempo_total);
    MUAPT_signal = 0;
    lambda_novo = lambda;
    theta = round(T*rand(1));
    f = zeros(tempo_total,1);
    for  i = 0:tempo_total-1
        fprintf("i: %d \n", i);
        wf = hermiteAR_base(y,sFreq,length(ah),lambda_novo);
        y_f = ah*wf'/max(ah*wf');
        h = firingrate(T,M-length(y_f)+1,theta);
        y_train = conv(y_f,h);
        f(i+1) = meanfreq(y_train,sFreq);
        MUAPT_signal = [MUAPT_signal;y_train];
        lambda_novo = lambda_novo + 0.00001;
    end
    tempo = toc;
    fprintf("Tempo MUAPT Hermite Associada: %f(s) \n", tempo);
end