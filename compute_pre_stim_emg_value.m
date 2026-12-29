function pre_stim_val = compute_pre_stim_emg_value(app, emg_data)

left_time = app.preEmgMinEditField.Value; % 100 ms prior to stim (+ 1 ms to allow for stim artifact)
right_time = app.preEmgMaxEditField.Value; 
% mask of prestim data to use
pre_stim_msk = emg_data.XData>=left_time & emg_data.XData<right_time;
% prestim data = emg data
pre_stim_data = emg_data.YData(pre_stim_msk);
if app.MeanRectifiedValueButton.Value
% 	pre_stim_val = mean(abs(pre_stim_data) - mean(pre_stim_data)); % this subtracts the mean value
% 	from the abs of data. If all data is above zero, then the diff is zero!
	% 2026-12-29: fix formula to subtract mean from raw data then compute the abs value. This way,
	% we get the mean rectified value of raw data that is centered on zero.
	pre_stim_val = mean(abs(pre_stim_data - mean(pre_stim_data)));
else % using max peak to peak value
	pre_stim_val = max(pre_stim_data) - min(pre_stim_data);
end