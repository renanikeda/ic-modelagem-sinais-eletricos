function [coef] = exp_fitting(x,y)
    if size(x,1) ~= 1
        x = x';
    end
    if size(y,1) ~=1
        y = y';
    end
    f = @(b,x) b(1).*exp(b(2).*x)+b(3); 
    coef = fminsearch(@(b) norm(y - f(b,x)), [10;-100;10]);
    xx = linspace(x(1),60,50);
    plot(xx,f(coef,xx)); hold on;
    plot(x,y,'rx');
end