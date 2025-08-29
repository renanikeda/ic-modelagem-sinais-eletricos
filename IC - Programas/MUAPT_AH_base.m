function MUAPT_signal = MUAPT_AH_base(ah,W,sFreq)
    tic;
    tempoEMG = 40;
    MVC = 50;
    t_exp = [0:1/sFreq:tempoEMG];
    N = length(t_exp);
    MNF_exp = (56.1259/(56.1259+44.0661)).*exp(-0.0141.*t_exp) + (44.0661/(56.1259+44.0661));
    %MNF_exp = (48.9/(48.9+53.7))*exp(-t_exp/4.8)+ 53.7/(48.9+53.7);
    firing_rate = 0.3*MVC + 8.44;
    T = abs(round(sFreq/firing_rate));
    M = round(N/tempoEMG);
    MUAPT_signal = zeros(N,1);
    theta = round(T*rand(1));
    f = zeros(tempoEMG,1);
    y = zeros(1,size(W,1));
    for  i = 0:tempoEMG-1
        fprintf("i: %d \n", i);
        y_f = janela(ah*(W(:,1:length(ah),i+1)'));
        h = firingrate(T,M,theta);
        y_train = conv(y_f,h);
        f(i+1) = meanfreq(y_train,sFreq);
        MUAPT_signal(i*M+1:i*M+length(y_train)) = y_train;     
    end
    tempo = toc;
    fprintf("Tempo MUAPT AH: %f(s) \n", tempo);
end