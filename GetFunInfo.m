function MultiObj = GetFunInfo(model_sar,model_eo)
dynamic = 0;
F='F1';

%%下面要定义变量的上下界，
%%定义SAR无人机的
[Xmin0,Xmax0,dim0,fobj0] = fun_info(F,model_sar);% 第一个无人机信息
%%定义光电无人机
[Xmin1,Xmax1,dim1,fobj1] = fun_info1(F,model_eo);% 第二个无人机信息

VarMin=[Xmin0,Xmin1];
VarMax=[Xmax0,Xmax1];

nVar=dim0+dim1;
CostFunction=@(x)GetFun(x,fobj0,fobj1);%总的目标函数
name='UAV';
numOfObj = 2;

MultiObj.nVar=nVar;
MultiObj.var_min = VarMin;
MultiObj.var_max = VarMax;
MultiObj.fun=CostFunction;
MultiObj.dynamic=dynamic;
MultiObj.numOfObj=numOfObj;
MultiObj.name=name;

end