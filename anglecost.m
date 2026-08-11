function  cost = anglecost(angle,threshold1)
  
    if angle < threshold1
        cost = 0; % 小于 pi/4
    else
        cost= exp(angle - threshold1) - 1; % 在 pi 之后保持值不变
    end

    cost = max(cost, 0);
end