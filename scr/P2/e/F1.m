function vetor = F1(t,y,q,r)   
a = y(2);
b = -q(t)*y(1)+r(t);
vetor = [a; b];
end

