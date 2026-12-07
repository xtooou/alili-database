struct Params { soft: f32 }

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    let lanes = 22.0;
    let lane = floor(uv.y * lanes);
    let t = clamp(progress * 1.7 - (lane / lanes) * 0.7, 0.0, 1.0);
    let b_uv = uv - vec2<f32>(-1.0, 0.0) * (1.0 - t);
    let in_b = b_uv.x >= 0.0 && b_uv.x <= 1.0;
    return select(from_at(uv), to_at(clamp(b_uv, vec2<f32>(0.0), vec2<f32>(1.0))), in_b);
}
