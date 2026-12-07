struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let s = 1.0 + sin(frame.clip_time * params.speed) * params.amount * 0.08;
    let q = (uv - vec2<f32>(0.5)) / s + vec2<f32>(0.5);

    return sample(clamp(q, vec2<f32>(0.0), vec2<f32>(1.0)));
}
