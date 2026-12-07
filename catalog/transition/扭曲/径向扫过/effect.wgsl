struct Params { soft: f32 }

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    let p = uv - vec2<f32>(0.5);
    let a = atan2(p.y, p.x) / 6.2831853 + 0.5;
    let edge = progress * 1.1;
    let soft = clamp(params.soft, 0.001, 0.4);
    let m = smoothstep(edge - soft, edge + soft, a);
    return mix(to_at(uv), from_at(uv), m);
}
