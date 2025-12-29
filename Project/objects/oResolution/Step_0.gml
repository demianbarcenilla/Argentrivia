if(TARGET == 0)
{
	if(browser_width != bw) or (browser_height != bh)
	{
		bw = browser_width;
		bh = browser_height;
		window_set_size(bw, bh);
		window_center();
	}
}