struct Params { amount: f32, speed: f32, width: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let sweep = fract(frame.clip_time * params.speed);
    let pos = uv.x * 0.7 + uv.y * 0.3 - (sweep * 1.6 - 0.3);
    let band = exp(-abs(pos) / max(params.width, 0.01));

    return vec4<f32>(c.rgb + vec3<f32>(1.0, 0.94, 0.82) * band * params.amount, c.a);
}
