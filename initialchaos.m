%------------------------------------------------------------------------------------------------------------------------%
% The equations can be referred to the below paper:                                                                      %
% Fister I, Perc M, Kamal SM, Fister I. A review of chaos-based firefly algorithms: Perspectives and research challenges % 
% Applied Mathematics and Computation                                                                                    %
% 2015;252:155-65.DOI: https://doi.org/10.1016/j.amc.2014.12.006                                                         %
%------------------------------------------------------------------------------------------------------------------------%
function pop=initialchaos(num_pop,nd,Ub,Lb)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

if size(Lb,2)==1
    Lb=Lb*ones(1,nd);
    Ub=Ub*ones(1,nd);
end

InitialValue = Lb + (Ub - Lb) .* rand(1, nd);

for i=1:num_pop
    pop(i,:)=InitialValue+rand(1,nd)-0.5;
end

end