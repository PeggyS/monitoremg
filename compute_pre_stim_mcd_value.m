function mcd = compute_pre_stim_mcd_value(app)

% prestim times
left_time = app.preEmgMinEditField.Value; 
right_time = app.preEmgMaxEditField.Value; 
% mask of prestim data to use
pre_stim_msk = app.h_emg_line.XData>=left_time & app.h_emg_line.XData<right_time;
% prestim data = emg data
pre_stim_data = app.h_emg_line.YData(pre_stim_msk);

% spline fit the data so it matches the 2 kHz sampling rate in Garvey 2001 paper
t_2khz = left_time : 0.5 : right_time;
x = app.h_emg_line.XData( app.h_emg_line.XData>=left_time & app.h_emg_line.XData<right_time );
yy = spline(x, pre_stim_data, t_2khz);
% fprintf('mcd 1 kHz = %g\n', mean(abs(diff(abs(pre_stim_data)))))
pre_stim_data = yy;
% fprintf('mcd 2 kHz = %g\n', mean(abs(diff(abs(pre_stim_data)))))
% rectify pre_stim data
rect_data = abs(pre_stim_data);

% mean consective difference (MCD). Per Garvey 2001, diff is computed, rectified, then the mean
mcd = mean(abs(diff(rect_data)));
