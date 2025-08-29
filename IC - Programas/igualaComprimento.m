function [x, y] = igualaComprimento(x,y)   
    if (length(x) < length(y))
        x = [x; zeros(length(y)-length(x),1)];
    else
        %yhat2 = yhat(1:length(y));
        y = [y; zeros(length(x)-length(y),1)];
    end
end