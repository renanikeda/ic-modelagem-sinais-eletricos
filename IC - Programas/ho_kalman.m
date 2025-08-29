function [Ahat, Bhat, Chat, Dhat, MSE] = ho_kalman(y,n,fs)
    dt = 1/fs;
    y = y';

    bigHankel = hankel(y(1,2:end));
    H = bigHankel(1:end-1,1:end-1); 
    Hup = bigHankel(2:end,1:end-1); 

    [U,S,V] = svd(H);

    Us = U(:,1:n); Ss = S(1:n,1:n); Vs = V(:,1:n);
    Ok = Us*sqrtm(Ss); 
    Cl = sqrtm(Ss)*Vs';

    Ahat = (Ok\Hup)/Cl; % Ou pinv(Ok)*Hup*pinv(Cl);
    Bhat = Cl(:,1); 
    Chat = Ok(1,:); 
    Dhat = y(1);  
end