struct Params { soft: f32 }

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    let p = smoothstep(0.0, 1.0, progress);
    let k = 1.0 - p * 0.8;
    let centred = (uv - vec2<f32>(0.5)) / vec2<f32>(max(1.0 - k * 0.0, 0.001), max(1.0 - k * 1.0, 0.001)) + vec2<f32>(0.5);

    let a = from_at(clamp(centred, vec2<f32>(0.0), vec2<f32>(1.0)));
    let b = to_at(uv);
    return mix(a, b, p);
}
