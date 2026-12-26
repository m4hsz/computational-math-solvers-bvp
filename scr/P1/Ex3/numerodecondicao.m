function numerodecondicao(p,z)
arguments
    p (1,:) {mustBeNumeric, mustBeFinite}
    z (1,:) {mustBeNumeric, mustBeFinite}
end
pd=polyder(p);
k=abs(z.^(18)*(210-2^(-23))./polyval(pd,z));
scatter(z,k)

end


