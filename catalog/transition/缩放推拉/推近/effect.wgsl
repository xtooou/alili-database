struct Params { soft: f32 }

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    let p = smoothstep(0.0, 1.0, progress);
    let a_uv = (uv - vec2<f32>(0.5)) / (1.0 + p * 1.3) + vec2<f32>(0.5);
    let b_uv = (uv - vec2<f32>(0.5)) / (0.72 + p * 0.28) + vec2<f32>(0.5);

    let a = from_at(clamp(a_uv, vec2<f32>(0.0), vec2<f32>(1.0)));
    let b = to_at(clamp(b_uv, vec2<f32>(0.0), vec2<f32>(1.0)));
    return mix(a, b, p);
}
