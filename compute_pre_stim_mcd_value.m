function mcd = compute_pre_stim_mcd_value(app)

% prestim times
left_time = app.preEmgMinEditField.Value; 
right_time = app.preEmgMaxEditField.Value; 
% mask of prestim data to use
pre_stim_msk = app.h_emg_line.XData>=left_time & app.h_emg_line.XData<right_time;
% prestim data = emg data
pre_stim_data = app.h_emg_line.YData(pre_stim_msk);

% rectify pre_stim data
rect_data = abs(pre_stim_data);

% mean consective difference (MCD). Per Garvey 2001, diff is computed, rectified, then the mean
mcd = mean(abs(diff(rect_data)));
