function resultado = y_II(x)
resultado = zeros(1,length(x));
for j=1:length(x)
if (x(j)>=0) && (x(j) <= 0.5)
    resultado(j) = 0.5*((x(j))^2)-0.25*(x(j));
else
    resultado(j) = -0.5*((x(j))-1)^2 - 0.25*((x(j))-1);
end
end