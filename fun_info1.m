function [Xmin,Xmax,dim,fobj] = fun_info1(F,model)
switch F
    case 'F1'
%        global model       
        d=model.n;       % Number of Decision Variables = searching dimension of PSO = number of path nodes
        dim=d;%维度
        VarMin.psi=0;            
        VarMax.psi=2*pi;

        Xmin= VarMin.psi*ones(1,d);%下限
        Xmax= VarMax.psi*ones(1,d);%上限

        fobj = @(x)MyCost1(x,model);    % Cost Function; 
end
end