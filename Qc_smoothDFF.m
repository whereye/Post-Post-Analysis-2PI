

df_img = dFF;
% win = 7;  % 实测示例
win = [];  % 平滑窗口边长，留空时沿用 7 × 7
if isempty(win), win = 7; end
smoothed_img = qc_smooth_df_image(dFF, win);

