struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let t = frame.clip_time * params.speed;
    let off = vec2<f32>(
        sin(t * 1.7) + sin(t * 4.3) * 0.6,
        cos(t * 2.1) + cos(t * 5.1) * 0.5,
    ) * params.amount * 0.012;

    return sample(clamp(uv + off, vec2<f32>(0.0), vec2<f32>(1.0)));
}
