struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let phase = fract(frame.clip_time * params.speed);
    let flash = pow(1.0 - phase, 6.0) * params.amount;
    return vec4<f32>(mix(c.rgb, vec3<f32>(1.0), flash), c.a);
}
