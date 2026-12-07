struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let off = vec2<f32>(sin(frame.clip_time * params.speed) * params.amount * 0.012, 0.0);
    return sample(clamp(uv + off, vec2<f32>(0.0), vec2<f32>(1.0)));
}
