function [zero,res,niter,suciter,ultimo_erro] = newton_slides(f,df,x0,tol,nmax)
    suciter = x0;
    res = [];
    
    if f(x0) == 0
        zero = x0; 
        res = [res; 0]; 
        niter = 0;
        ultimo_erro = 0;
        return
    end
    
    fiter = @(x) x - f(x)./df(x);
    zold = x0;
    niter = 1;
    znew = fiter(zold); 
    suciter = [suciter; znew];
    erro = abs(znew - zold);
    fnew = f(znew); 
    res = [res; erro];
    
    while (erro >= tol) && (fnew ~= 0) && (niter < nmax)
        zold = znew;
        znew = fiter(zold); 
        erro = abs(znew - zold);
        fnew = f(znew); 
        suciter = [suciter; znew]; 
        res = [res; erro];
        niter = niter + 1;
    end
    
    zero = znew; 
    ultimo_erro = erro;        % diferença da última iterada
    res = [res; f(zero)];      % último elemento de res é o resíduo f(z)
end