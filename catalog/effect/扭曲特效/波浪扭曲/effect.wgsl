struct Params {
    amplitude: f32,
    scale: f32,
    speed: f32,
}

// Water warp: two crossing sine waves push the sampling point around, phased
// on `clip_time` so a clip plays the same wherever it sits on the timeline.
fn effect(uv: vec2<f32>) -> vec4<f32> {
    let phase = frame.clip_time * params.speed;

    let offset = vec2<f32>(
        sin(uv.y * params.scale + phase),
        cos(uv.x * params.scale + phase * 0.8),
    ) * params.amplitude;

    let warped = uv + offset;
    if (warped.x < 0.0 || warped.x > 1.0 || warped.y < 0.0 || warped.y > 1.0) {
        return sample(uv);
    }
    return sample(warped);
}
