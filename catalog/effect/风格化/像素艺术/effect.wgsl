struct Params { amount: f32, size: f32, levels: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let px = params.size / max(frame.size.x, 1.0);
    let cell = floor(uv / px) * px + px * 0.5;
    let flat = sample(clamp(cell, vec2<f32>(0.0), vec2<f32>(1.0))).rgb;

    let n = max(params.levels, 2.0);
    let quantised = floor(flat * n) / n;

    return vec4<f32>(mix(c.rgb, quantised, params.amount), c.a);
}
