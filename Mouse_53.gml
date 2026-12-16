if (room == rShop) {
	if (on_exit and oShopkeep.minigame.live == false) {
		room_goto(rOutside);
		x = shop_to_out_x;
		y = shop_to_out_y;
	}
}
if (room == rOutside) {
	if (on_enter) {
		room_goto(rShop);
		image_xscale = RATE.DEFAULT;
		image_yscale = RATE.DEFAULT;
		x = out_to_shop_x;
		y = out_to_shop_y;
	}
}