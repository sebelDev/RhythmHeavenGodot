## Everything related to the BRCAD format used in Rhythm Heaven Fever
class_name BRCAD extends BXCAD

## Unknown value stored in BRCAD files
@export_storage var unk0: int

## Same ting
@export_storage var unk1: int

## Hm.
@export_storage var unk2: int

@export var spritesheet_num: int

@export var spritesheet_control: int

@export_storage var sprite_count: int
@export var sprites: Array[CellSprite] = []

@export var animations: Array[CellAnimation]

static func from_bytes(bytes: PackedByteArray) -> BRCAD:
	
	return


static func from_file(file: FileAccess) -> BRCAD:
	
	'''
	let timestamp = u32::read_from(f, Self::BYTE_ORDER)?;
    let unk0 = u32::read_from(f, Self::BYTE_ORDER)?;
    let spritesheet_num = u16::read_from(f, Self::BYTE_ORDER)?;
    let spritesheet_control = u16::read_from(f, Self::BYTE_ORDER)?;
    let texture_width = u16::read_from(f, Self::BYTE_ORDER)?;
    let texture_height = u16::read_from(f, Self::BYTE_ORDER)?;

    let sprite_count = u16::read_from(f, Self::BYTE_ORDER)?;
    let unk1 = u16::read_from(f, Self::BYTE_ORDER)?; //unknown
	'''
	
	file.big_endian = true
	file.seek(0)
	var new = BRCAD.new()
	
	new.timestamp = file.get_32()
	
	new.unk0 = file.get_32()
	new.spritesheet_num = file.get_16()
	new.spritesheet_control = file.get_16()
	new.texture_width = file.get_16()
	new.texture_height = file.get_16()
	
	new.sprite_count = file.get_16()
	new.unk1 = file.get_16()
	
	#let mut sprites = vec![];
	
	for i in new.sprite_count:
		var sprite = CellSprite.new()
		sprite.parts_count = file.get_16()
		sprite.unk = file.get_16() #unknown
		
		for p in sprite.parts_count:
			var part = CellSpritePart.new()
			part.texture_pos.position.x = file.get_16()
			part.texture_pos.position.y = file.get_16()
			part.texture_pos.size.x = file.get_16()
			part.texture_pos.size.y = file.get_16()
			
			part.unk = file.get_32()
			
			part.pos.x = file.get_16()
			part.pos.y = file.get_16()
			
			part.scale.x = file.get_float()
			part.scale.y = file.get_float()
			part.rotation = file.get_float()
			
			part.flip_x = file.get_8() == 1
			part.flip_y = file.get_8() == 1
			part.opacity = file.get_8()
			file.get_8() # Terminator/padding
			sprite.parts.append(part)
		
		new.sprites.append(sprite)
	
	'''
	for _ in 0..sprite_count {
		let parts_count = u16::read_from(f, Self::BYTE_ORDER)?;
		let unk = u16::read_from(f, Self::BYTE_ORDER)?; //unknown
		let mut parts = vec![];
		for _ in 0..parts_count {
			let texture_pos = PosInTexture {
				x: u16::read_from(f, Self::BYTE_ORDER)?,
				y: u16::read_from(f, Self::BYTE_ORDER)?,
				width: u16::read_from(f, Self::BYTE_ORDER)?,
				height: u16::read_from(f, Self::BYTE_ORDER)?,
			};
			let unk = u32::read_from(f, Self::BYTE_ORDER)?;
			let pos_x = u16::read_from(f, Self::BYTE_ORDER)?;
			let pos_y = u16::read_from(f, Self::BYTE_ORDER)?;
			let scale_x = f32::read_from(f, Self::BYTE_ORDER)?;
			let scale_y = f32::read_from(f, Self::BYTE_ORDER)?;
			let rotation = f32::read_from(f, Self::BYTE_ORDER)?;
			let flip_x = bool::read_from(f, Self::BYTE_ORDER)?;
			let flip_y = bool::read_from(f, Self::BYTE_ORDER)?;
			let opacity = u8::read_from(f, Self::BYTE_ORDER)?;
			u8::read_from(f, Self::BYTE_ORDER)?; // terminator/padding
			parts.push(SpritePart {
				texture_pos,
				unk,
				pos_x,
				pos_y,
				scale_x,
				scale_y,
				rotation,
				flip_x,
				flip_y,
				opacity,
			})
		}
		sprites.push(Sprite { unk, parts });
	'''
	
	var animation_count = file.get_16()
	new.unk2 = file.get_16()
	
	for i in animation_count:
		
		var animation = CellAnimation.new()
		var step_count = file.get_16()
		animation.unk = file.get_16()
		new.animations.append(animation)
		
		for x in step_count:
			var step = CellAnimationStep.new()
			step.sprite = file.get_16()
			step.duration = file.get_16()
			step.unk0 = file.get_32()
			step.scale = Vector2(file.get_float(), file.get_float())
			step.rotation = file.get_float()
			step.opacity = file.get_8()
			
			# let mut unk1 = [0u8; 3];
			step.unk1 = []
			step.unk1.append(file.get_8())
			step.unk1.append(file.get_8())
			step.unk1.append(file.get_8())
			
			animation.steps.append(step)
		
			# Terminator padding i assume. The programmer didn't write a comment
			# what does `f.read_exact(&mut unk1)?;` mean and what's the gdscript equivalent?
			#file.get_var()
		
	
	'''
	 let animation_count = u16::read_from(f, Self::BYTE_ORDER)?;
        let unk2 = u16::read_from(f, Self::BYTE_ORDER)?; //unknown
        let mut animations = vec![];
        for _ in 0..animation_count {
            let step_count = u16::read_from(f, Self::BYTE_ORDER)?;
            let unk = u16::read_from(f, Self::BYTE_ORDER)?; //unknown
            let mut steps = vec![];
            for _ in 0..step_count {
                let sprite = u16::read_from(f, Self::BYTE_ORDER)?;
                let duration = u16::read_from(f, Self::BYTE_ORDER)?;
                let unk0 = u32::read_from(f, Self::BYTE_ORDER)?;
                let scale_x = f32::read_from(f, Self::BYTE_ORDER)?;
                let scale_y = f32::read_from(f, Self::BYTE_ORDER)?;
                let rotation = f32::read_from(f, Self::BYTE_ORDER)?;
                let opacity = u8::read_from(f, Self::BYTE_ORDER)?;
                let mut unk1 = [0u8; 3];
                f.read_exact(&mut unk1)?;

                steps.push(AnimationStep {
                    sprite,
                    duration,
                    unk0,
                    scale_x,
                    scale_y,
                    rotation,
                    opacity,
                    unk1,
                });
            }

            animations.push(Animation {
                name: None,
                unk,
                steps,
            });
        }
        let timestamp = match timestamp {
            Self::TIMESTAMP => None,
            _ => Some(timestamp),
        };

        Ok(BRCAD {
            timestamp,
            unk0,
            spritesheet_num,
            spritesheet_control,
            texture_width,
            texture_height,
            unk1,
            sprites,
            unk2,
            animations,
        })
    }
	'''
	
	return new
