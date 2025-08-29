function y = janela(MUAP)
    if size(MUAP,1) == 1
        MUAP = MUAP';
    end
    comeco = 1;
    fim = length(MUAP);
    epsilon = 1e-10;
    MUAP = MUAP/max(abs(MUAP));
    for n = 1:length(MUAP)
        if (abs(MUAP(n,1)) > epsilon)
            comeco = n;
            break
        end
    end
    for n = length(MUAP):-1:1
        if (abs(MUAP(n,1)) > epsilon)
            fim = n;
            break
        end
    end
    if length(MUAP(fim:end))>25 && length(MUAP(1:comeco))>5
        y = MUAP(comeco:fim+25,1);
    else
        y = MUAP;
    end
end