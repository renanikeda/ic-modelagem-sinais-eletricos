function y = janelaAH(MUAP)
    if size(MUAP,1) == 1
        MUAP = MUAP';
    end
    comeco = 1;
    fim = length(MUAP);
    epsilon = 1e-5;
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
        y = MUAP(comeco-35:fim+35,1);
    else
        y = MUAP;
    end
    if 400-length(y) > 0
        y = padarray(y,[round((400-length(y))/2) 0],0,'both');
    end
end