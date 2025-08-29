function MUAPT_signal = MUAPT_HK(MUAP,sFreq)
    tic;
    tempo_total = 40;
    y = janela(MUAP);
    MVC = 50;
    t_exp = [0:1/sFreq:tempo_total];
    N = length(t_exp);
    %MNF_exp = 0.4847.*exp(-0.0335.*t_exp) + 0.5153; % 60%MVC
    MNF_exp = (56.1259/(56.1259+44.0661)).*exp(-0.0141.*t_exp) + (44.0661/(56.1259+44.0661)); %50% MVC
    %MNF_exp = (48.9/(48.9+53.7))*exp(-t_exp/4.8)+ 53.7/(48.9+53.7);  80%MVC   
    firing_rate = 0.3*MVC + 8.44 + 5*randn(1,1);
    T = abs(round(sFreq/firing_rate));
    M = round(N/tempo_total);
    MUAPT_signal = 0;
    theta = round(T*rand(1));
    f = zeros(tempo_total,1);
    h = zeros(0,M);
    for i = 0:tempo_total-1
        [n,m] = rat(round(MNF_exp(round(M*i+1,2)),3));
        y_over = resample(y,m,n);
        sys = Comparacao2(y_over, sFreq);
        sys = zpk(sys);
        h = firingrate(T,M-length(y_over)+1,theta);
        y_train = lsim(sys,h);
        MUAPT_signal = [MUAPT_signal;y_train];
        f(i+1) = meanfreq(y_train,sFreq);
    end
    if(length(MUAPT_signal) > tempo_total*sFreq + 1)
        MUAPT_signal = MUAPT_signal(1:tempo_total*sFreq + 1);
    end
    tempo = toc;
    fprintf("Tempo MUAPT HoKalman: %f(s) \n", tempo);
    plot(MUAPT_signal);
end