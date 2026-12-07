struct Params {
    amount: f32,
    width: f32,
    hue: f32,
}

// Light leak: a warm glow bleeding in from the top-right corner, strongest
// at the edge and gone by the middle of the frame.
fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);

    let d = distance(uv, vec2<f32>(1.06, -0.06)) / max(params.width, 0.05);
    let glow = clamp(1.0 - d, 0.0, 1.0);
    let falloff = glow * glow * glow;

    let warm = vec3<f32>(1.0, 0.52, 0.22);
    let cool = vec3<f32>(0.35, 0.55, 1.0);
    let tint = mix(warm, cool, clamp(params.hue * 2.0, 0.0, 1.0));

    let light = falloff * params.amount;
    return vec4<f32>(c.rgb + tint * light, c.a);
}
