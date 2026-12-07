struct Params { amount: f32, flicker: f32 }

fn hash21(p: vec2<f32>) -> f32 {
    return fract(sin(dot(p, vec2<f32>(127.1, 311.7))) * 43758.5453);
}

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);

    let grain = hash21(floor(uv * frame.size / 2.0)) - 0.5;
    let scratch = step(0.96, hash21(vec2<f32>(floor(uv.x * 90.0), floor(frame.clip_time * 6.0))));
    let flick = 1.0 - hash21(vec2<f32>(floor(frame.clip_time * 12.0), 3.0)) * params.flicker * 0.25;
    let vign = 1.0 - pow(length(uv - vec2<f32>(0.5)) * 1.25, 2.0) * params.amount * 0.6;

    let lit = c.rgb * (1.0 + grain * params.amount * 0.22) * flick + vec3<f32>(scratch * params.amount * 0.4);
    return vec4<f32>(lit * clamp(vign, 0.0, 1.0), c.a);
}
