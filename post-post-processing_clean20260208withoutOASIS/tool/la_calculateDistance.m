function data = la_calculateDistance(data)
    % 输入: data 是一个包含字段 data.maskCoordinates 的结构体
    % 输出: 返回的 data 中新增字段 data.maskDistance

    % 提取坐标
    coords = data.maskCoordinates;  % n×2 double, 每行一个ROI的[x, y]
    n = size(coords, 1);

    % 初始化 n×n 距离矩阵
    distMatrix = zeros(n);

    % 计算两两之间的欧几里得距离
    for i = 1:n
        for j = 1:n
            dx = coords(i,1) - coords(j,1);
            dy = coords(i,2) - coords(j,2);
            distMatrix(i,j) = sqrt(dx^2 + dy^2);
        end
    end

    % 保存到 data 结构体中
    data.maskDistance = distMatrix;
end
