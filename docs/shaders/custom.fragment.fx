#version 300 es
precision mediump float;

// Input
in vec2 model_uv;

// Uniforms
uniform sampler2D image;

// Output
out vec4 FragColor;

void main() {
    vec4 color = texture(image, model_uv);
    float luminance = dot(color.rgb, vec3(0.299, 0.587, 0.114));
    vec3 shadow_color = vec3(0.04, 0.08, 0.30);
    vec3 highlight_color = vec3(1.0, 0.72, 0.18);
    FragColor = vec4(mix(shadow_color, highlight_color, luminance), color.a);
}
