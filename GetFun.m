function obj=GetFun(x,obj0,obj1)
n=length(x)/3;
y=x(1:2*n);
z=x(2*n+1:end);


f1=obj0(y);
f2=obj1(z);
% obj=[f1;f2];

if (f1<Inf && f2<Inf)
obj=[f1;f2];
else
obj=[Inf;Inf];
end


% obj=obj0(y);
% obj=obj1(z);
end