function csp_line_drag_endfcn(h_line)

app = h_line.UserData;

% update csp line
csp_chkbox_callback(h_line, [], app)