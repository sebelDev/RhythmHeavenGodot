## A cell animation for BXCAD, composed of different frames/[Sprite]s
class_name CellAnimation extends Resource

## The name of the animation. Defined in the labels file, this may be missing from the object if said file is not provided. 
## [b]Do NOT change the order of the animations, the name is just there for development purposes[/b] 
@export var name: String

@export var unk: int

@export var steps: Array[CellAnimationStep] = []

## BCCAD exclusive.
@export var interpolation: int

'''
/// A cell animation for BRCAD, composed of different frames/[`Sprite`]s
#[derive(Serialize, Deserialize, Clone)]
pub struct Animation {
    /// The name of the animation. Defined in the labels file, this may be
    /// missing from the struct if said file is not provided. **Do NOT change
    /// the order of the animations, the name is just there for development
    /// purposes**
    pub name: Option<String>,
    pub unk: u16,
    /// List of [`AnimationStep`]s that constitute this Animation
    pub steps: Vec<AnimationStep>,
}
'''
