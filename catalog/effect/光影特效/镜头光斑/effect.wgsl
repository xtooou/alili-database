struct Params { amount: f32, size: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let p = uv - vec2<f32>(0.5);
    let ang = vec2<f32>(0.7071, -0.7071);
    let along = dot(p, ang);
    let across = dot(p, vec2<f32>(-ang.y, ang.x));

    let streak = exp(-abs(across) * (22.0 / max(params.size, 0.05))) * exp(-abs(along) * 2.4);
    let core = exp(-length(p) * 14.0 / max(params.size, 0.05));

    let light = (streak * 0.7 + core * 0.8) * params.amount;
    return vec4<f32>(c.rgb + vec3<f32>(1.0, 0.94, 0.82) * light, c.a);
}
