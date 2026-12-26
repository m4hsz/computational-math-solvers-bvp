function vpd = findmin2(p,x)
p(4)=p(4)+x;
r = roots(p);
vpd = max(r(imag(r)==0));
if  vpd>1
     vpd = 999999;
else
    vpd = x;
end

