struct Params { size: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let px = params.size / max(frame.size.x, 1.0);
    let cell = floor(uv / px) * px + px * 0.5;
    return sample(clamp(cell, vec2<f32>(0.0), vec2<f32>(1.0)));
}
