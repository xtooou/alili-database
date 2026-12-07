struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let phase = fract(frame.clip_time * params.speed);

    let tint = vec3<f32>(
        0.5 + 0.5 * sin(phase * 6.2832),
        0.5 + 0.5 * sin(phase * 6.2832 + 2.094),
        0.5 + 0.5 * sin(phase * 6.2832 + 4.188),
    );

    let flash = pow(1.0 - phase, 4.0) * params.amount;
    return vec4<f32>(c.rgb + tint * flash, c.a);
}
