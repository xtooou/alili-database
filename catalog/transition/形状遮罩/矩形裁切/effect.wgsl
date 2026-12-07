struct Params { soft: f32 }

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    let p = abs(uv - vec2<f32>(0.5)) * 2.0;
    let edge = 1.0 - progress;
    let soft = clamp(params.soft, 0.001, 0.4);
    let m = smoothstep(edge - soft, edge + soft, max(p.x, p.y));
    return mix(to_at(uv), from_at(uv), m);
}
