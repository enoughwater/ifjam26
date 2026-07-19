function textbox(texto){
	if(place_meeting(x,y,obj_main)){
		if(keyboard_check_pressed(ord("E"))){
			if(myTextbox == noone){
				myTextbox = instance_create_layer(x, y, "Instances", obj_tbox);
				myTextbox.text = texto;
				myTextbox.creator = self;
			}
		}
	}else{
		if(myTextbox != noone){
			instance_destroy(myTextbox);
			myTextbox = noone;
		}
	}
}