function [pre_time, post_time] = parse_fname_for_epoch_times(fname)

pre_time = [];
post_time = [];

tmp = regexpi(fname, '_(?<pre>-\d{3})_(?<post>\d{3})', 'names');
if ~isempty(tmp)
	pre_time = str2double(tmp.pre);
	post_time = str2double(tmp.post);
end

end % function