function comp_csp_threshold(app)

% get pre stim emg value using info from review_emg_rc parameters panel (on the left)
pre_stim_val = compute_pre_stim_emg_value(app, app.h_emg_line);
% use 75% of pre_stim_val for threshold
csp_thresh = 0.75*pre_stim_val;

% if we want to use std dev:
% std_val = compute_pre_stim_emg_std_value(app, emg_data);

% update the line's ydata
app.h_line_csp_threshold.YData = [csp_thresh csp_thresh];

end % comp_csp_threshold function

