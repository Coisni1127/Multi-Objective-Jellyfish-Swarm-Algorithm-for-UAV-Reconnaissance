%
% Calculate path cost
%

function cost=MyCost1(Xbest,model)
%     global model
    sol = PolarToCart(Xbest,model);
    % Input solution
    x=sol.x;
    y=sol.y;
    %z=sol.z;
    
    % Start location
    xs=model.start(1);
    ys=model.start(2);
    %zs=model.start(3);
    
    % Final location
    xf=model.end(1);
    yf=model.end(2);
    %zf=model.end(3);
    
    x_all = [xs x xf];
    y_all = [ys y yf];
    %z_all = [zs z zf];
    
    N = size(x_all,2); % Full path length
    
    %============================================
    % J1 - Cost for path length    
    J1 = 0;
    for i = 1:N-1
        diff = [x_all(i+1) - x_all(i);y_all(i+1) - y_all(i)];
        J1 = J1 + norm(diff);
    end

    %==============================================
    % J4 - Smooth cost
    angles = zeros(1, N-2);
    
    for i = 2:N-1
        % 三个连续点
        p_prev = [x_all(i-1), y_all(i-1)];  % p_{i-1}
        p_curr = [x_all(i), y_all(i)];      % p_i
        p_next = [x_all(i+1), y_all(i+1)];  % p_{i+1}
        
        % 计算两个向量
        v1 = p_curr - p_prev;  % 前一段向量
        v2 = p_next - p_curr;  % 后一段向量
        
        % 计算夹角（使用点积公式）
        cos_theta = dot(v1, v2) / (norm(v1) * norm(v2));
        
        % 处理数值误差，确保cos_theta在[-1,1]范围内
        cos_theta = max(-1, min(1, cos_theta));
        
        % 计算夹角（弧度）
        angle_rad = acos(cos_theta);
        
        % 转换为角度
        angles(i-1) = angle_rad;
    end

    J4 = 0;
    kkk  = size(angles,2);
    for i=1:kkk
        J4=J4+anglecost(angles(i),pi/10);
    end

    
    %============================================
    % J2 - Threat cost
    J2 = 0;
    threats = model.threats;

    for i = 2:N-1
        % 三个连续点
        Threat_p_prev = [x_all(i-1), y_all(i-1)];  % p_{i-1}
        Threat_p_curr = [x_all(i), y_all(i)];      % p_i
        Threat_p_next = [x_all(i+1), y_all(i+1)];  % p_{i+1}
        Threat_p_center = [threats(i-1,1),threats(i-1,2)];

        
        % 计算两个向量
        Threat_v1 = Threat_p_prev - Threat_p_curr;
        Threat_v2 = Threat_p_next - Threat_p_curr;  
        Threat_center = Threat_p_center - Threat_p_curr;


        % 计算夹角（使用点积公式）
        Threat_cos_theta1 = dot(Threat_v1, Threat_center) / (norm(Threat_v1) * norm(Threat_center));
        Threat_cos_theta2 = dot(Threat_v2, Threat_center) / (norm(Threat_v2) * norm(Threat_center));

        % 处理数值误差，确保cos_theta在[-1,1]范围内
        Threat_cos_theta1 = max(-1, min(1, Threat_cos_theta1));
        Threat_cos_theta2 = max(-1, min(1, Threat_cos_theta2));

        if Threat_cos_theta1>0
            J2 =J2+ Threat_cos_theta1;
        end

        if Threat_cos_theta2>0
            J2 = J2+ Threat_cos_theta2;
        end
    end

    %============================================
    % Weight coeffcients
    b1 = 1;
    b2 = 1000;
    b4 = 1000;

    % Overall cost
    cost = b1*J1 + b2*J2 + b4*J4;
%     disp(['cost=',num2str(cost),' J1=',num2str(J1),' J2=',num2str(J2),' J3=',num2str(J3),' J4=',num2str(J4)]);
end

