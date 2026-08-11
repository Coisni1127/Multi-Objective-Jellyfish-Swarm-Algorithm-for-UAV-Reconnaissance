function position = PathPlanning(StartEnd,Target,Map)
close all;
clc;
clear;

StartEnd.start = [100;100;450];
StartEnd.end = [800;800;450];
Map='ChrismasTerrain.tif';
Target = [ 300, 200;
           300, 400;
           300, 600;
           500, 600;   
           500, 400;
           500, 200;
           700, 200; 
           700, 400;
           700, 600];


R_sar = 60;
R_eo = 30;
model_sar = CreateModel(StartEnd,Target,Map,R_sar); % 第一个SAR无人机信息
model_eo  = CreateModel(StartEnd,Target,Map,R_eo); % 第二个光电无人机信息

MultiObj    = GetFunInfo(model_sar,model_eo);

ERP = MOJS(MultiObj);
Xbest=ERP.pos;
%Fbest=ERP.pos_fit;
FinalPostion=unique(Xbest,'rows');%去掉重复项
bestX=FinalPostion(1,:);%以第一行为最佳
BestPosition1 = BinaryPolarToCart(bestX(1:2*length(bestX)/3),model_sar);% 第一个无人机得到的路径坐标位置
BestPosition2 = PolarToCart(bestX(1+2*length(bestX)/3:end),model_eo);% 第二个无人机得到的路径坐标位置

position.sar = BestPosition1;
position.eo = BestPosition2;

%% 画结果图
figure(3)
% 绘图
gca1=figure(1);
gca2=figure(2);
gca3=figure(3);
PlotSolution(BestPosition1,model_sar,gca1,gca2,gca3);
PlotSolution1(BestPosition2,model_eo,gca1,gca2,gca3);
%%
% Display info

disp('四架无人机的路径规划成功');
end