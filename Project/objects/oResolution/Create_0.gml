#macro CAM view_camera[0]
if(TARGET == 0)
{	
	bw = browser_width;
	bh = browser_height;

	camera_set_view_size(CAM, bw, bh)
	camera_set_view_pos(CAM, ((-bw)/2)+camera_get_view_width(CAM)/2, ((-bh)/2)+camera_get_view_height(CAM)/2)

	surface_resize(application_surface, view_wport[0], view_hport[0]);

	window_set_size(bw, bh);
	window_center();
}

room_goto(rGame);