struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let y = fract(frame.clip_time * params.speed);
    let d = abs(uv.y - y);
    let near = smoothstep(0.06, 0.0, d);

    let shift = near * params.amount * 0.06;
    let c = sample(vec2<f32>(clamp(uv.x + shift, 0.0, 1.0), uv.y));

    return vec4<f32>(c.rgb + vec3<f32>(near * params.amount * 0.35), c.a);
}
