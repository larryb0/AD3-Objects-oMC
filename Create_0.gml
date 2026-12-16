///Main Charcter - Create Event
#region Stats
player = {
	inventory : {
		produce : {
			apples : 0,
			lemons : 0,
			limes : 0,
			oranges : 0,
			red_onions : 0,
			white_onions : 0,
			box : false
		},
	},
	stats : {
		produce_carrying_capacity : 10
	}
}
#endregion

shop_exit_dimensions = {
	max_height : sprite_get_height(sColl_Shop_Exit),
	max_width : sprite_get_width(sColl_Shop_Exit),
	half_width : sprite_get_width(sColl_Shop_Exit)
}
shop_enter_dimensions = {
	max_height : sprite_get_height(sColl_Shop_Enter),
	max_width : sprite_get_width(sColl_Shop_Enter),
	half_height : sprite_get_height(sColl_Shop_Enter)/2,
	half_width : sprite_get_width(sColl_Shop_Enter)/2
}

layer_player = layer_get_id("Player");
layer_player_foreground = layer_get_id("Player_Foreground");
shop_to_out_x = 187;
shop_to_out_y =  700;
out_to_shop_x = 568;
out_to_shop_y = 564;
on_exit = false;
on_enter = false;

state_main = function () {
	image_speed = 0;
	enum RATE {
		DEFAULT = 1,
		STOP = 0,
		HSP = 3,
		VSP = 3
	}
	enum FRAME {
		FIRST = 0
	}
	totals = {
		inventory : {
			produce : player.inventory.produce.apples + player.inventory.produce.lemons + player.inventory.produce.limes + player.inventory.produce.oranges + player.inventory.produce.red_onions + player.inventory.produce.white_onions
		}
	}
	key_left = keyboard_check(ord("A"));
	key_right = keyboard_check(ord("D"));
	key_up = keyboard_check(ord("W"));
	key_down = keyboard_check(ord("S"));	
	move = key_right - key_left;
	move2 = key_down - key_up;	
	hsp = RATE.HSP;
	vsp = RATE.VSP;
	scale_change_rate = .002;
	collision_door_offset = 20;
	
	#region Room Door Checks
	if (room = rShop) {
		if (x <= oColl_Shop_Exit.x + shop_exit_dimensions.half_width and x > oColl_Shop_Exit.x - shop_exit_dimensions.half_width and y >= oColl_Shop_Exit.y - shop_exit_dimensions.max_height and y < oColl_Shop_Exit.y) {
			on_exit = true;
		}
		else {
			on_exit = false;
		}
	}
	if (room == rOutside) {
		if (x <= oColl_Shop_Enter.x + shop_enter_dimensions.half_width and x > oColl_Shop_Enter.x - shop_enter_dimensions.half_width and y >= oColl_Shop_Enter.y - shop_enter_dimensions.half_height and y < oColl_Shop_Enter.y + shop_enter_dimensions.half_height) {
			on_enter = true;
		}
		else {
			on_enter = false;
		}
	}
	#endregion
	
	#region Movement
	collision(oColl_Main);
	
	collision(oShopkeep);
	
	collision(oSkeleton_Generic);
	
	check_object_type();
	
	if (move != RATE.STOP) {
		image_speed = RATE.DEFAULT;
		x += move * hsp;
		if (sign(move) > RATE.STOP) {
			sprite_index = sMC_Right;
		}
		else {
			sprite_index = sMC_Left;
		}
	}
	
	if (move2 != RATE.STOP) {
		image_speed = RATE.DEFAULT;
		y += move2 * vsp;
		if (sign(move2) > RATE.STOP) {
			image_xscale += scale_change_rate;
			image_yscale += scale_change_rate;
			sprite_index = sMC_Down;
		}
		else {
			image_xscale -= scale_change_rate;
			image_yscale -= scale_change_rate;
			sprite_index = sMC_Up;
		}	
	}
	
	if (abs(move) + abs(move2) = RATE.STOP) {
		image_index = FRAME.FIRST;
		image_speed = RATE.STOP;
	}
	#endregion

	#region Layer Visibility - Outside
	if (instance_exists(oColl_Alley_1) || instance_exists(oColl_Alley_2)) {
		if (y < oColl_Alley_2.y) {
			layer_set_visible("Assets_2", false);
		}
		else if (y > oColl_Alley_2.y - oColl_Alley_2.half_width) and (y < oColl_Alley_2.y + oColl_Alley_2.half_width) {
			layer_set_visible("Assets_2", false);		
		}
		else {
			layer_set_visible("Assets_2", true);
		}
	
		if (y < oColl_Alley_1.y) {
			layer_set_visible("Assets_1",false);	
		}
		else if (y > oColl_Alley_1.y - oColl_Alley_1.half_width) and (y < oColl_Alley_1.y + oColl_Alley_1.half_width) {
			layer_set_visible("Assets_1",false);
		}
		else {
			layer_set_visible("Assets_1",true);
		}
	}
	#endregion

	#region Layer Visibility - Shop
	if (room = rShop) {
		if (y + collision_door_offset > oColl_Shop_Door.y) {
			layer_set_visible("Assets_2", true);
			if (instance_exists(po_Produce)) {
				po_Produce.visible = true;
			}
			if (instance_exists(po_NPC)) {
				po_NPC.visible = true;
			}
		}
		else {
			layer_set_visible("Assets_2", false);
			if (instance_exists(po_Produce)) {
				po_Produce.visible = false;
			}
			if (instance_exists(po_NPC)) {
				po_NPC.visible = false;
			}
		}
	}
	#endregion
}

state = state_main;