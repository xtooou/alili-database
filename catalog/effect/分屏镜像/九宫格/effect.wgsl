struct Params { amount: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let x = fract(uv.x * 3.0);
    let y = fract(uv.y * 3.0);
    let c = sample(vec2<f32>(x, y));

    let gap = select(0.0, 1.0, x > 0.008 && x < 0.992 && y > 0.008 && y < 0.992);
    return vec4<f32>(c.rgb * mix(1.0, gap, params.amount), c.a);
}
