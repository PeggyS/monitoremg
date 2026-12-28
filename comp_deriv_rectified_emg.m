function comp_deriv_rectified_emg(app)
% get raw data
emg_data = app.h_emg_line.YData;
emg_t = app.h_emg_line.XData;

delta_t = emg_t(2) - emg_t(1);
emg_deriv = diff(emg_data) / delta_t;
% emg_deriv has 1 less data point than emg_data. Repeat the last value of emg_deriv as the last
% data point.
emg_deriv(end+1) = emg_deriv(end);

emg_rect = abs(emg_deriv);

app.h_line_emg_rect_smooth.YData = emg_rect;

end % comp_deriv_rectified_emg function

