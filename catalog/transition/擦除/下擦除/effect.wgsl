struct Params { soft: f32 }

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    let axis = (uv.x * 0.0 + uv.y * -1.0) / -1.0;
    let soft = clamp(params.soft, 0.001, 0.5);
    let edge = progress * (1.0 + soft) - soft * 0.5;
    let m = smoothstep(edge - soft * 0.5 * 2.0, edge + soft * 0.5 * 2.0, axis);
    return mix(to_at(uv), from_at(uv), m);
}
