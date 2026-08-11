%
% Calculate path cost
%

function cost=MyCost(Xbest,model)
%     global model
    sol = BinaryPolarToCart(Xbest,model);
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
    
    %==============================================
    % J5 - 0-1规划转换为cost

    n = length(Xbest);
    start_index = floor(n/2) + 1;  % 后半段起始索引
    
    % 遍历后半段数据
    J5 = 0;
    for i = start_index:n
        current_value = Xbest(i);
        J5 = J5 + bell_window(current_value, 0, 1);  
    end

    %============================================
    
    %============================================
    % Weight coeffcients
    b1 = 1;
    b4 = 1000;
    b5 = 1000;
    % Overall cost
    cost = b1*J1 + b4*J4 + b5*J5;
%     disp(['cost=',num2str(cost),' J1=',num2str(J1),' J2=',num2str(J2),' J3=',num2str(J3),' J4=',num2str(J4)]);
end

%钟形函数

function y = bell_window(x, a, b)
% 在区间(a,b)内为钟形，边界处降为0
% 通常取 a=0, b=1

    % 确保x在[0,1]范围内
    x = max(a, min(b, x));
    
    % 核心钟形部分
    center = (a + b) / 2;
    width = (b - a) / 2;
    
    % 标准化到[-1,1]
    z = (x - center) / width;
    
    % 钟形函数（在边界处为0）
    y = exp(1 - 1./(1 - z.^2)) .* (abs(z) < 1);
end

function y = Jump1(x, a, b)
% 在区间(a,b)内为钟形，边界处降为0
% 通常取 a=0, b=1

    % 确保x在[0,1]范围内
    x = max(0, min(1, x));
    if x==0||x==1
        y=0;
    else
        y=1;
    end

end

