#version 300 es
precision mediump float;

// Input
in vec2 model_uv;

// Uniforms
uniform sampler2D image;

// Output
out vec4 FragColor;

void main() {
    vec2 centered_uv = model_uv * 2.0 - 1.0;
    float theta = atan(centered_uv.y, centered_uv.x);
    float radius = pow(length(centered_uv), 1.5);
    vec2 fisheye_uv = 0.5 * (radius * vec2(cos(theta), sin(theta)) + 1.0);
    FragColor = texture(image, fisheye_uv);
}
