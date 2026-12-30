function comp_csp_threshold(app)

% get pre stim emg value using info from review_emg_rc parameters panel (on the left)
pre_stim_val = compute_pre_stim_emg_value(app, app.h_emg_line)

% compute prestim mcd value
pre_stim_mcd = compute_pre_stim_mcd_value(app)

% use pre stim emg +/- 2.66*mcd
fprintf('2.66 * mcd: %g\n', 2.66 * pre_stim_mcd)
csp_thresh = pre_stim_val - 2.66 * pre_stim_mcd
% fprintf('1.66 mcd factor: ')
% csp_thresh = pre_stim_val - 1.66 * pre_stim_mcd

% % use 75% of pre_stim_val for threshold
% csp_thresh = 0.75*pre_stim_val;

% if we want to use std dev:
std_val = compute_pre_stim_emg_std_value(app, app.h_emg_line)

% std_mcd_ratio = std_val / pre_stim_mcd

% update the line's ydata
app.h_line_csp_threshold.YData = [csp_thresh csp_thresh];

end % comp_csp_threshold function

