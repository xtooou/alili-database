struct Params { soft: f32 }

fn hash21(p: vec2<f32>) -> f32 {
    return fract(sin(dot(p, vec2<f32>(127.1, 311.7))) * 43758.5453);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    let rows = 42.0;
    let jitter = (hash21(vec2<f32>(floor(uv.y * rows), 3.0)) - 0.5) * 0.28;
    let axis = clamp(uv.x * -1.0 + jitter, 0.0, 1.0);
    let edge = progress * 1.35 - 0.2;
    let m = smoothstep(edge - 0.06, edge + 0.06, axis);
    return mix(to_at(uv), from_at(uv), m);
}
