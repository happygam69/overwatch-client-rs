cbuffer Frame : register(b0)
{
    float4 view_proj[4];
    float4 eye_pos;
    float4 sun_dir;
    float4 params; // x = joint_count
};

StructuredBuffer<float4> joints : register(t0);
Texture2D albedo_tex : register(t0);
SamplerState linear_wrap : register(s0);

struct VSInput
{
    float3 position : POSITION;
    float3 normal : NORMAL;
    float2 uv : TEXCOORD0;
    uint4 joint_idx : BLENDINDICES0;
    float4 joint_w : BLENDWEIGHT0;
    float4 inst0 : INSTANCE0;
    float4 inst1 : INSTANCE1;
    float4 inst2 : INSTANCE2;
    float4 inst3 : INSTANCE3;
};

struct VSOutput
{
    float4 position : SV_POSITION;
    float3 world_pos : TEXCOORD0;
    float3 normal : TEXCOORD1;
    float2 uv : TEXCOORD2;
};

float4 joint_column(uint slot, uint column, uint joint_count)
{
    if (slot >= joint_count)
    {
        if (column == 0) return float4(1, 0, 0, 0);
        if (column == 1) return float4(0, 1, 0, 0);
        if (column == 2) return float4(0, 0, 1, 0);
        return float4(0, 0, 0, 1);
    }
    return joints[slot * 4 + column];
}

float4 skin_point(uint slot, float3 p, uint joint_count)
{
    float4 v = float4(p, 1.0);
    return v.x * joint_column(slot, 0, joint_count)
         + v.y * joint_column(slot, 1, joint_count)
         + v.z * joint_column(slot, 2, joint_count)
         + v.w * joint_column(slot, 3, joint_count);
}

float3 skin_normal(uint slot, float3 n, uint joint_count)
{
    return n.x * joint_column(slot, 0, joint_count).xyz
         + n.y * joint_column(slot, 1, joint_count).xyz
         + n.z * joint_column(slot, 2, joint_count).xyz;
}

VSOutput VSMain(VSInput input)
{
    uint joint_count = (uint)params.x;
    float3 p = input.position;
    float3 n = input.normal;

    float weight_sum = input.joint_w.x + input.joint_w.y + input.joint_w.z + input.joint_w.w;
    if (weight_sum > 1e-6)
    {
        float4 sp = input.joint_w.x * skin_point(input.joint_idx.x, p, joint_count)
                  + input.joint_w.y * skin_point(input.joint_idx.y, p, joint_count)
                  + input.joint_w.z * skin_point(input.joint_idx.z, p, joint_count)
                  + input.joint_w.w * skin_point(input.joint_idx.w, p, joint_count);
        float3 sn = input.joint_w.x * skin_normal(input.joint_idx.x, n, joint_count)
                  + input.joint_w.y * skin_normal(input.joint_idx.y, n, joint_count)
                  + input.joint_w.z * skin_normal(input.joint_idx.z, n, joint_count)
                  + input.joint_w.w * skin_normal(input.joint_idx.w, n, joint_count);
        p = sp.xyz / weight_sum;
        sn /= weight_sum;
        float nlen = length(sn);
        if (nlen > 1e-6)
        {
            n = sn / nlen;
        }
    }

    float4 local = float4(p, 1.0);
    float4 world = local.x * input.inst0 + local.y * input.inst1 + local.z * input.inst2 + local.w * input.inst3;
    float3 wn = n.x * input.inst0.xyz + n.y * input.inst1.xyz + n.z * input.inst2.xyz;

    VSOutput output;
    output.position = world.x * view_proj[0] + world.y * view_proj[1] + world.z * view_proj[2] + world.w * view_proj[3];
    output.world_pos = world.xyz;
    output.normal = wn;
    output.uv = input.uv;
    return output;
}

float4 PSMain(VSOutput input) : SV_TARGET
{
    float4 albedo = albedo_tex.Sample(linear_wrap, input.uv);

    float3 n = input.normal;
    float nlen = length(n);
    if (nlen > 1e-6)
    {
        n /= nlen;
    }
    else
    {
        n = float3(0, 0, 1);
    }
    float3 view_dir = normalize(eye_pos.xyz - input.world_pos);
    if (dot(n, view_dir) < 0.0)
    {
        n = -n;
    }

    float3 sun = normalize(sun_dir.xyz);
    float diffuse = saturate(dot(n, sun));
    float hemi = saturate(n.y * 0.5 + 0.5);
    float3 ambient = lerp(float3(0.08, 0.08, 0.09), float3(0.22, 0.25, 0.30), hemi);
    float3 light = ambient + float3(1.0, 0.95, 0.86) * (diffuse * 0.72);
    float3 linear_color = saturate(albedo.rgb * light);
    float3 srgb = pow(linear_color, 1.0 / 2.2);
    return float4(srgb, 1.0);
}
