struct Params {
    strength: f32,
    density: f32,
}

// Scanlines: dark horizontal bands at a fixed pitch, soft-edged so they read
// as a display rather than as stripes.
fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);

    let pitch = uv.y * params.density;
    let phase = fract(pitch);
    let band = smoothstep(0.38, 0.5, phase) * (1.0 - smoothstep(0.5, 0.62, phase));

    let dark = band * params.strength;
    return vec4<f32>(c.rgb * (1.0 - dark * 0.85), c.a);
}
