struct Params { tolerance: f32, amount: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);

    let key = vec3<f32>(0.12, 0.72, 0.19);
    let dist = distance(c.rgb, key);
    let keep = smoothstep(params.tolerance, params.tolerance + 0.15, dist);

    return vec4<f32>(c.rgb, c.a * mix(1.0, keep, params.amount));
}
