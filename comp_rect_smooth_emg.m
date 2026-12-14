function comp_rect_smooth_emg(app)
% get raw data
emg_data = app.h_emg_line.YData;
emg_t = app.h_emg_line.XData;

emg_rect = abs(emg_data);
windowAvgData = computeWindowAvg(emg_t, emg_rect);

app.h_line_emg_rect_smooth.YData = windowAvgData;

end % comp_rect_smooth_emg function

% =====================================
function windowAvgData = computeWindowAvg(t, data)
% use filter to do a moving window average over the number of points in a 10 ms window

window = 10;
% number of points in the window
npoints = sum(t>=0 & t < window); % use time vector to determine number of points 
b = ones(1,npoints)/npoints;	% b coeffs, e.g. [1 1 1 1 1]/5 for 5 points window average
a = 1;

% replace data near t=0 with zeros to blank out the stimulus artifact
data(t>=-1 & t<=2) = 0;

% shift the data npoints left in time to adjust for the filter's time delay
shiftData = [data(npoints:end), ones(1,npoints-1)*data(end)];

windowAvgData = filter(b, a, shiftData);
end % computeWindowAvg