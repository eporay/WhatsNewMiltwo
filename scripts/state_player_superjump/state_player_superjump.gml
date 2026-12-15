function scr_player_superjumpprep()
{
    hsp = movespeed * xscale;
    image_speed = 0.35;
    
    if (animation_end() && sprite_index == sprites.superjumpprepstart)
    {
        image_index = 0;
        sprite_index = sprites.superjumpprep;
    }
    
    if (sprite_index != sprites.superjumpprepstart)
    {
        var move = global.pky_right + global.pky_left;
        
        if (move != 0)
        {
            sprite_index = sprites.superjumpprepwalk;
            xscale = move;
            movespeed = approach(movespeed, 3, 0.5);
        }
        else
        {
            sprite_index = sprites.superjumpprep;
            movespeed = 0;
        }
        
        if (!global.pky_up)
        {
            state = global.states.superjump;
            sprite_index = sprites.superjump;
            image_index = 0;
            verticalMovespeed = -14;
            vsp = verticalMovespeed;
            plrsnds_play(sfx.sjump_release, x, y);
        }
    }
    else
    {
        movespeed = approach(movespeed, 0, 1);
    }
}

function scr_player_superjump()
{
    var move = global.pky_right + global.pky_left;
    
    if (sprite_index != sprites.superjumpcancelstart)
    {
        buffers.afterimageMach = approach(buffers.afterimageMach, 0, 1);
        
        if (buffers.afterimageMach == 0)
        {
            buffers.afterimageMach = 4;
            create_machEffect(sprite_index, image_index, x, y, xscale, 1);
        }
        
        buffers.afterimageBlur = approach(buffers.afterimageBlur, 0, 1);
        
        if (buffers.afterimageBlur == 0)
        {
            buffers.afterimageBlur = 3;
            create_blur_effect(sprite_index, image_index, x, y, xscale);
        }
        
        buffers.crazyothereffect--;
        
        if (buffers.crazyothereffect <= 0)
        {
            buffers.crazyothereffect = 9;
            
            with (create_particleStatic(spr_crazyrunothereffect, x, y, 1, 1))
            {
                image_angle = 90;
                image_speed = 0.5;
            }
        }
        
        image_speed = 0.4;
        vsp = verticalMovespeed;
        verticalMovespeed -= 0.1;

        /*if character = chars.milton 
		{
			if sprite_index = spr_player_hitceiling || sprite_index = spr_player_spinout
			movespeed = 0
			        else 
            movespeed = approach(movespeed, 5 * move, 0.5);
        hsp = movespeed
		}
		else
		{*/
        if (move != 0 && sprite_index != spr_player_hitceiling && sprite_index != spr_player_spinout)
            movespeed = approach(movespeed, 3, 0.5);
        else
            movespeed = 0;
                hsp = movespeed * move;
		//}
        if ((global.pky_run2 || global.pky_grab2) && sprite_index != spr_player_spinout)
        {
			if character = chars.skatenic 
			{
				 slapBuffer = false;
            state = global.states.mach2;
            movespeed = 13;
            scale = 1.7;
            image_speed = 0.5;
            image_index = 0;
            sprite_index = spr_skatenic_wallclimbcancel;
            vsp = -7;
            jumpstop = true;
            flash = true;
            
            if (sign(move) != 0)
                xscale = sign(move);
            else if (sign(hsp) != 0)
                xscale = sign(hsp);
			}
			else
			{
            if (character == UnknownEnum.Value_6)
                instance_create(x, y, obj_player2_rocket);
            
            sprite_index = sprites.superjumpcancelstart;
            image_index = 0;
            FMODevent_oneshot("event:/Sfx/Player/superjumpcancel", x, y);
			}
        }
        
        if (place_meeting(x, y - 1, obj_solid) && !place_meeting(x, y - 1, obj_ballofbeer))
        {
            shake_camera(15);
            sprite_index = spr_player_hitceiling;
            image_index = 0;
            state = global.states.freefallland;
            plrsnds_play(sfx.slam, x, y);
        }
        
        buffers.step--;
        
        if (buffers.step <= 0)
        {
            buffers.step = 5;
            create_particleStatic(spr_cloudeffect, x + irandom_range(42, -42), y + irandom_range(42, -42), 1, 1);
        }
    }
    else
    {
        image_speed = 0.5;
        verticalMovespeed = lerp(verticalMovespeed, 0, 0.25);
        
        if (character == UnknownEnum.Value_6)
            vsp = 0;
        else
            vsp = verticalMovespeed;
        
        hsp = 0;
        
        if (move != 0)
            xscale = move;
        
        if (animation_end())
        {
            create_particleStatic(spr_crazyrunothereffect, x, y, xscale, 1);
            create_particleStatic(spr_grabcloud, x, y, xscale, 1);
            movespeed = 12;
            state = global.states.mach3;
            jumpstop = true;
            vsp = -5;
            sprite_index = sprites.superjumpcancel;
            image_index = 6;
            image_speed = 1;
        }
    }
}
