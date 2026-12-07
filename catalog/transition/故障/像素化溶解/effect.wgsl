struct Params { soft: f32 }

fn hash21(p: vec2<f32>) -> f32 {
    return fract(sin(dot(p, vec2<f32>(127.1, 311.7))) * 43758.5453);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    let size = mix(0.18, 0.02, progress);
    let cell = floor(uv / size) * size;
    let n = hash21(cell * 97.0);
    let m = step(n, progress);
    let a = from_at(uv);
    let b = to_at(cell);
    return mix(a, b, m);
}
