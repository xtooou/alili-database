struct Params { soft: f32 }

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    let d = abs(uv.x - 0.5) * 2.0;
    let edge = progress * 1.05;
    let soft = clamp(params.soft, 0.001, 0.4);
    let m = smoothstep(edge - soft, edge + soft, d);
    return mix(to_at(uv), from_at(uv), m);
}
