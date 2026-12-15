function csp_chkbox_callback(source, event, app)
if source.Value  % if the box is checked and lines should become visible
	% compute rectified and smoothed emg
	comp_rect_smooth_emg(app)

	% compute csp threshold
	comp_csp_threshold(app)
	
	% get csp offset from table, if not in table, compute it and update the table
	csp_offset_col = find_uitable_column(app.h_uitable, 'CSP Offset');
	csp_pct_inhib_col = find_uitable_column(app.h_uitable, 'CSP %');
	csp_offset = app.h_uitable.Data{app.row_displayed, csp_offset_col};
	if isnan(csp_offset) 
		% compute csp offset
		csp_offset = compute_csp_offset(app);
		app.h_uitable.Data{app.row_displayed, csp_offset_col} = csp_offset;

		
	end
	% move the csp offset line
	app.h_line_csp_offset.XData = [csp_offset csp_offset];
	% compute pct inhibition
	pctInhib = compute_pct_inhib(app);
	app.h_uitable.Data{app.row_displayed, csp_pct_inhib_col} = pctInhib;
end

% change line visibilities
app.h_line_csp_offset.Visible = source.Value;
app.h_line_csp_threshold.Visible = source.Value;
app.h_line_emg_rect_smooth.Visible = source.Value;


