function CartPosition = BinaryPolarToCart(Xbest, model)
    threats = model.threats;
    n_num = size(threats, 1);
    
    for i = 1:n_num
        x = threats(i, 1);
        y = threats(i, 2);
        R = threats(i, 3);
        theta = Xbest(i); % 确保 theta 是弧度       
        x_new1 = x + R * cos(theta);
        y_new1 = y + R * sin(theta);

        second_value0_1 = Xbest(i+n_num);
        result0_1 = is_closer_to_zero(second_value0_1);
        if result0_1==true
            theta1=theta+pi/2;
        else
            theta1=theta-pi/2;
        end

        x_new2 = x + R * cos(theta1);
        y_new2 = y + R * sin(theta1);
                
        index1 = (i-1)*2 + 1;     % 第一个值的索引
        index2 = (i-1)*2 + 2;     % 第二个值的索引
        
        % 存储值
        xx(index1) = x_new1;
        xx(index2) = x_new2;
        yy(index1) = y_new1;
        yy(index2) = y_new2;
    end

    CartPosition.x = xx;
    CartPosition.y = yy;

end



function result = is_closer_to_zero(x)
% 判断变量x是否更接近0
% 输入: x ∈ [0,1]
% 输出: true(更接近0) 或 false(更接近1)

    % 简单的距离比较
    distance_to_0 = abs(x - 0);
    distance_to_1 = abs(x - 1);
    
    result = distance_to_0 < distance_to_1;
end


