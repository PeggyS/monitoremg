function csp_offset = compute_csp_offset(app)
% set h_line_emg_rect_smooth.YData below threshold for 10 msec after mepEndT - this avoids finding
% abnormally short csp just due to the window filter time delay/shift effect
emg_data = app.h_line_emg_rect_smooth.YData;
t = app.h_line_emg_rect_smooth.XData;
mepEndT = str2double(app.h_edit_mep_end.String);
emg_data(t>=mepEndT & t<mepEndT+10) = 0;
threshold = app.h_line_csp_threshold.YData(1);

% first over threshold point after mepEndT
overThreshInd = find(emg_data(t>mepEndT) >= threshold);
if isempty(overThreshInd) 
	uiwait(warndlg({'review_emg_rc>compute_csp_offset'; ...
		'Did not find a data point over the threshold after mepEndT.';...
		'Try increasing the data time interval.'}, ...
		'CSP Analysis', 'modal'));
	csp_offset = NaN;
	return
end
tSegment = t(t>mepEndT); % time segment corresponding to the search time

% ensure there are num_consect_pts also above threshold
num_consect_pts = 5;
overThreshMsk = emg_data(t>mepEndT) >= threshold;
% count number of  points in each window of overThreshMsk
cnt_vector = conv(overThreshMsk, ones(1,num_consect_pts), 'valid');
% find first window where all points pass threshold
ind = find(cnt_vector == num_consect_pts, 1, 'first');
csp_offset = tSegment(ind);

% csp_offset = tSegment(overThreshInd(1))

end % function