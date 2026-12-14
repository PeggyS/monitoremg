function csp_chkbox_callback(source, event, app)
if source.Value  % if the box is checked and lines should become visible
	% compute rectified and smoothed emg
	comp_rect_smooth_emg(app)

	% compute csp threshold
	
	% get csp offset from table, if not in table, compute it and update the table
	
	end

% change line visibilities
app.h_line_csp_offset.Visible = source.Value;
app.h_line_csp_threshold.Visible = source.Value;
app.h_line_emg_rect_smooth.Visible = source.Value;


