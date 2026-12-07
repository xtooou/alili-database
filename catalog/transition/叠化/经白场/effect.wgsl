struct Params { soft: f32 }

// 先压到中间色再抬起来，中间那一帧是全 1.0, 1.0, 1.0 的。
fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    let a = from_at(uv);
    let b = to_at(uv);
    let dip = 1.0 - abs(progress * 2.0 - 1.0);
    let base = mix(a, b, step(0.5, progress));
    return mix(base, vec4<f32>(1.0, 1.0, 1.0, base.a), smoothstep(0.0, 1.0, dip));
}
