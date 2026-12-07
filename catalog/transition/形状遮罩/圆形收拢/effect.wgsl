struct Params { soft: f32 }

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let r = length((uv - vec2<f32>(0.5)) * vec2<f32>(aspect, 1.0));
    let radius = (1.0 - progress) * 1.15;
    let soft = clamp(params.soft, 0.001, 0.4);
    let m = smoothstep(radius - soft, radius + soft, r);
    return mix(from_at(uv), to_at(uv), m);
}
