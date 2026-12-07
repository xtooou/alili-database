struct Params { amount: f32, freq: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let p = uv - vec2<f32>(0.5);
    let r = length(p);
    let dir = p / max(r, 0.0001);

    let wave = sin(r * params.freq - frame.clip_time * params.speed) * params.amount * exp(-r * 2.5);
    return sample(clamp(uv + dir * wave, vec2<f32>(0.0), vec2<f32>(1.0)));
}
