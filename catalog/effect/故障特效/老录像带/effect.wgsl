struct Params { amount: f32 }

fn hash21(p: vec2<f32>) -> f32 {
    return fract(sin(dot(p, vec2<f32>(127.1, 311.7))) * 43758.5453);
}

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let wob = sin(uv.y * 28.0 + frame.clip_time * 5.0) * 0.0016;
    let src = vec2<f32>(clamp(uv.x + wob, 0.0, 1.0), uv.y);
    let c = sample(src);

    let d = 3.0 / max(frame.size.x, 1.0);
    let r = sample(vec2<f32>(clamp(src.x + d, 0.0, 1.0), src.y));
    let b = sample(vec2<f32>(clamp(src.x - d, 0.0, 1.0), src.y));

    let lines = 0.86 + 0.14 * sin(uv.y * 800.0);
    let noise = hash21(uv * frame.size + vec2<f32>(frame.clip_time, 0.0)) * 0.08;

    let coloured = vec3<f32>(r.r, c.g, b.b) * lines + vec3<f32>(noise);
    return vec4<f32>(mix(c.rgb, coloured, params.amount), c.a);
}
