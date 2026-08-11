% Plot the terrain model and threats
function PlotModel(model)
    mesh(model.X,model.Y,model.H); % Plot the data
    colormap summer;                    % Default color map.
    set(gca, 'Position', [0 0 1 1]); % Fill the figure window.
    axis equal vis3d on;            % Set aspect ratio and turn off axis.
    shading interp;                  % Interpolate color across faces.
    material dull;                   % Mountains aren't shiny.
    camlight left;                   % Add a light over to the left somewhere.
    lighting gouraud;                % Use decent lighting.
    xlabel('x [km]');
    ylabel('y [km]');
    zlabel('z [m]');
    hold on

   
    % Threats as cylinders
    threats = model.threats;
    threat_num = size(threats,1);
    h=500; % Height
    
    for i = 1:threat_num
        threat = threats(i,:);
        threat_x = threat(1);
        threat_y = threat(2);
        threat_z = model.H(threat(2),threat(1));
        threat_radius = threat(3);


        [xc,yc,zc]=cylinder(threat_radius); % create a unit cylinder
        % set the center and height 
        xc=xc+threat_x;  
        yc=yc+threat_y;
        zc(1,:)=threat_z;
        zc(2,:)=h;

        c = mesh(xc,yc,zc); % plot the cylinder 
%         set(c,'edgecolor','none','facecolor','#FF0000','FaceAlpha',.3); % set color and transparency
        set(c,'edgecolor','flat','facecolor','k','FaceAlpha',.3); % set color and transparency

        car_pos = [threat_x, threat_y, threat_z];
        car_angle = pi/6; % 30度
        car_scale = [4.5, 1.8, 1.4];
        
        % 使用简化的车辆绘制
        draw_simple_car(car_pos, car_angle, car_scale);

    end

end


function draw_simple_car(position, orientation, scale)
    % 简化的车辆绘制函数 - 使用 patch 绘制立方体
    L = scale(1); W = scale(2); H = scale(3);
    
    % 定义立方体的8个顶点（局部坐标）
    vertices_local = [
        -L/2, -W/2, 0;    % 1: 左下前
        -L/2,  W/2, 0;    % 2: 右下前  
        L/2,  W/2, 0;     % 3: 右上前
        L/2, -W/2, 0;     % 4: 左上前
        -L/2, -W/2, H;    % 5: 左下后
        -L/2,  W/2, H;    % 6: 右下后
        L/2,  W/2, H;     % 7: 右上后
        L/2, -W/2, H;     % 8: 左上后
    ];
    
    % 确保数据类型为双精度
    vertices_local = double(vertices_local);
    position = double(position);
    
    % 应用旋转
    R = [cos(orientation), -sin(orientation), 0;
         sin(orientation),  cos(orientation), 0;
         0, 0, 1];
    
    vertices_rotated = (R * vertices_local')';
    
    % 应用平移
    vertices = vertices_rotated + position;
    
    % 定义立方体的6个面
    faces = [
        1, 2, 3, 4;   % 底面
        5, 6, 7, 8;   % 顶面
        1, 2, 6, 5;   % 左侧面
        3, 4, 8, 7;   % 右侧面
        1, 4, 8, 5;   % 前面
        2, 3, 7, 6;   % 后面
    ];
    
    % 使用 patch 绘制立方体 - 简化颜色设置
    patch('Vertices', vertices, 'Faces', faces, ...
          'FaceColor', 'blue', 'FaceAlpha', 0.7, ...
          'EdgeColor', 'black', 'LineWidth', 1);
end