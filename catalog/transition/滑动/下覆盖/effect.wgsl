struct Params { soft: f32 }

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    let dir = vec2<f32>(0.0, -1.0);
    let a_uv = uv + dir * progress;
    let b_uv = uv - dir * (1.0 - progress);
    let in_b = b_uv.x >= 0.0 && b_uv.x <= 1.0 && b_uv.y >= 0.0 && b_uv.y <= 1.0;
    return select(
        from_at(clamp(a_uv, vec2<f32>(0.0), vec2<f32>(1.0))),
        to_at(clamp(b_uv, vec2<f32>(0.0), vec2<f32>(1.0))),
        in_b,
    );
}
