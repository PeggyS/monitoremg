function csp_chkbox_callback(source, event, app)
if app.h_chkbx_csp.Value  % if the box is checked and lines should become visible
	% compute rectified and smoothed emg
 	comp_rect_smooth_emg(app)
% 	comp_deriv_rectified_emg(app)

	% compute csp threshold
	comp_csp_threshold(app)
	
	% get csp offset from table, if not in table, compute it and update the table
	csp_offset_col = find_uitable_column(app.h_uitable, 'CSP Offset');
% 	csp_pct_inhib_col = find_uitable_column(app.h_uitable, 'CSP %');
	csp_offset = app.h_uitable.Data{app.row_displayed, csp_offset_col};

	% if the source is csp_offset_line (from csp_line_drag_endfcn), then update the table with the
	% line xdata
	if strcmp(source.Tag, 'csp_offset_line')
		csp_offset = source.XData(1);
		app.h_uitable.Data{app.row_displayed, csp_offset_col} = csp_offset;
	end

	% if csp_offset in table is nan, compute it & update the table
	if isnan(csp_offset) 
		% compute csp offset
		csp_offset = compute_csp_offset(app);
		app.h_uitable.Data{app.row_displayed, csp_offset_col} = csp_offset;
	end

	% move the csp offset line
	if ~strcmp(source.Tag, 'csp_offset_line')
		app.h_line_csp_offset.XData = [csp_offset csp_offset];
	end
% 	% compute pct inhibition
% 	pctInhib = compute_pct_inhib(app);
% 	app.h_uitable.Data{app.row_displayed, csp_pct_inhib_col} = pctInhib;
end

% change line visibilities
app.h_line_csp_offset.Visible = app.h_chkbx_csp.Value;
app.h_line_csp_threshold.Visible = app.h_chkbx_csp.Value;
app.h_line_emg_rect_smooth.Visible = app.h_chkbx_csp.Value;


