// ===== sub_140b91ef0 =====

static float sse_min(float dst, float src)
{
  return (dst < src) ? dst : src;
}

static float sse_max(float dst, float src)
{
  return (dst > src) ? dst : src;
}

float FUN_140b91ef0(float *param_1,float param_2)

{
  float fVar1;
  
  fVar1 = param_1[1];
  if ((*(uint *)((char *)param_1 + 12) & 1) != 0) {
    return param_2 - (float)(int)(param_2 / fVar1) * fVar1;
  }
  param_2 = sse_min(param_2, fVar1);
  param_2 = sse_max(param_2, *param_1);
  return param_2;
}

