struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let phase = fract(frame.clip_time * params.speed);
    let dim = pow(1.0 - phase, 5.0) * params.amount;

    return vec4<f32>(c.rgb * (1.0 - dim), c.a);
}
