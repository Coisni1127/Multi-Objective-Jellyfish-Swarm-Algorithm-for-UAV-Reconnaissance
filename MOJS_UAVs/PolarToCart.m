% Convert the solution from spherical space to Cartesian coordinates

function CartPosition = PolarToCart(Xbest, model)
    threats = model.threats;
    n_num = size(threats, 1);
    
    for i = 1:n_num
        x = threats(i, 1);
        y = threats(i, 2);
        R = threats(i, 3);
        theta = Xbest(i); % 确保 theta 是弧度
        x_new = x + R * cos(theta);
        y_new = y + R * sin(theta);
  
        xx(i) = x_new;
        yy(i) = y_new;
    end

    CartPosition.x = xx;
    CartPosition.y = yy;

end

