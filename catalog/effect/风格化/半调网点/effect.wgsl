struct Params { amount: f32, scale: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let l = luma(c.rgb);

    let p = uv * params.scale;
    let cell = floor(p) + vec2<f32>(0.5);
    let dist = length(p - cell);

    let radius = (1.0 - l) * 0.62;
    let printed = smoothstep(radius, radius - 0.06, dist);

    let out_col = mix(vec3<f32>(1.0), vec3<f32>(0.12), printed) * (0.25 + l * 0.85);
    return vec4<f32>(mix(c.rgb, out_col, params.amount), c.a);
}
