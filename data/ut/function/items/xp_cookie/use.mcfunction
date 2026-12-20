function ut:items/xp_cookie/get
function ut:_api/change_item_count {count: -1}

particle dust{scale:1.0,color:[0.0,1.0,0.0]} ~ ~1 ~ 0.5 0.5 0.5 0 30
playsound entity.player.levelup player @a
advancement grant @s only ut:consume_xp_cookie
