function [Xmin,Xmax,dim,fobj] = fun_info(F,model)
switch F
    case 'F1'
%        global model       
        d=model.n;       % Number of Decision Variables = searching dimension of PSO = number of path nodes
        dim=2*d;%维度
        VarMin.psi=0;            
        VarMax.psi=2*pi;

        %%0-1规划转换为连续空间0-1
        VarMin.VarDiscreteToContinu = 0;
        VarMax.VarDiscreteToContinu = 1;

        Xmin= [VarMin.psi*ones(1,d), VarMin.VarDiscreteToContinu*ones(1,d)];%下限
        Xmax= [VarMax.psi*ones(1,d), VarMax.VarDiscreteToContinu*ones(1,d)];%上限

        fobj = @(x)MyCost(x,model);    % Cost Function; 
end
end