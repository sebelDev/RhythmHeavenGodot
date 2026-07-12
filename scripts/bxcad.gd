extends Node

func file_to_obj(file: FileAccess) -> Dictionary:
	
	'''
 	let timestamp = u32::read_from(f, Self::BYTE_ORDER)?;
    let texture_width = u16::read_from(f, Self::BYTE_ORDER)?;
    let texture_height = u16::read_from(f, Self::BYTE_ORDER)?;

    let sprite_count = u32::read_from(f, Self::BYTE_ORDER)?;
    let mut sprites = vec![];
    for _ in 0..sprite_count {
        let parts_count = u32::read_from(f, Self::BYTE_ORDER)?;
        let mut parts = vec![];
        for _ in 0..parts_count {
            let texture_pos = PosInTexture {
                x: u16::read_from(f, Self::BYTE_ORDER)?,
                y: u16::read_from(f, Self::BYTE_ORDER)?,
                width: u16::read_from(f, Self::BYTE_ORDER)?,
                height: u16::read_from(f, Self::BYTE_ORDER)?,
            };
            let pos_x = i16::read_from(f, Self::BYTE_ORDER)?;
            let pos_y = i16::read_from(f, Self::BYTE_ORDER)?;
            let scale_x = f32::read_from(f, Self::BYTE_ORDER)?;
            let scale_y = f32::read_from(f, Self::BYTE_ORDER)?;
            let rotation = f32::read_from(f, Self::BYTE_ORDER)?;
            let flip_x = bool::read_from(f, Self::BYTE_ORDER)?;
            let flip_y = bool::read_from(f, Self::BYTE_ORDER)?;
            let multiply_color = Color::read_from(f, Self::BYTE_ORDER)?;
            let screen_color = Color::read_from(f, Self::BYTE_ORDER)?;
            let opacity = u8::read_from(f, Self::BYTE_ORDER)?;
            let mut unk1 = [0; 12];
            f.read_exact(&mut unk1)?;
            let designation_id = u8::read_from(f, Self::BYTE_ORDER)?;
            // i messed around with the ordering so one of these padding bytes is lost forever. rip.
            let unk2 = u16::read_from(f, Self::BYTE_ORDER)? as u8;
            let depth = StereoDepth {
                top_left: f32::read_from(f, Self::BYTE_ORDER)?,
                bottom_left: f32::read_from(f, Self::BYTE_ORDER)?,
                top_right: f32::read_from(f, Self::BYTE_ORDER)?,
                bottom_right: f32::read_from(f, Self::BYTE_ORDER)?,
            };
            parts.push(SpritePart {
                texture_pos,
                pos_x,
                pos_y,
                scale_x,
                scale_y,
                rotation,
                flip_x,
                flip_y,
                multiply_color,
                screen_color,
                opacity,
                unk1,
                designation_id,
                unk2,
                depth,
            })
        }
        sprites.push(Sprite { parts });
    }

    let anim_count = u32::read_from(f, Self::BYTE_ORDER)?;
    let mut animations = vec![];
    for _ in 0..anim_count {
        let name = VarLenString::read_from(f, Self::BYTE_ORDER)?.0.clone();
        let interpolation = i32::read_from(f, Self::BYTE_ORDER)?;
        let step_count = u32::read_from(f, Self::BYTE_ORDER)?;
        let mut steps = vec![];
        for _ in 0..step_count {
            let sprite = u16::read_from(f, Self::BYTE_ORDER)?;
            let duration = u16::read_from(f, Self::BYTE_ORDER)?;
            let pos_x = i16::read_from(f, Self::BYTE_ORDER)?;
            let pos_y = i16::read_from(f, Self::BYTE_ORDER)?;
            let depth = f32::read_from(f, Self::BYTE_ORDER)?;
            let scale_x = f32::read_from(f, Self::BYTE_ORDER)?;
            let scale_y = f32::read_from(f, Self::BYTE_ORDER)?;
            let rotation = f32::read_from(f, Self::BYTE_ORDER)?;
            let multiply_color = Color::read_from(f, Self::BYTE_ORDER)?;
            let mut unk = [0; 3];
            f.read_exact(&mut unk)?;
            let opacity = u16::read_from(f, Self::BYTE_ORDER)?;
            steps.push(AnimationStep {
                sprite,
                duration,
                pos_x,
                pos_y,
                depth,
                scale_x,
                scale_y,
                rotation,
                multiply_color,
                unk,
                opacity,
            })
        }
        animations.push(Animation {
            name,
            interpolation,
            steps,
        })
    }

    let timestamp = match timestamp {
        Self::TIMESTAMP => None,
        _ => Some(timestamp),
    };
	'''
	
	return {}
