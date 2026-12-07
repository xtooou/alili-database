struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let pulse = step(0.5, fract(frame.clip_time * params.speed));
    let dim = 1.0 - params.amount * 0.5 * (1.0 - pulse);
    return vec4<f32>(c.rgb * dim, c.a);
}
