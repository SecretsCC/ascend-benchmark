#include <acl/acl.h>
#include <cstdio>
int main() {
  if (aclInit(nullptr) || aclrtSetDevice(0)) return 1;
  printf("model=%s\n",aclrtGetSocName());
  int32_t physical=-1;
  if(aclrtGetPhyDevIdByUserDevId(0,&physical))return 2;
  printf("physical_id=%d\n",physical);
  int64_t v;
#define GET(a) if (!aclrtGetDeviceInfo(0,ACL_DEV_ATTR_##a,&v)) printf(#a "=%lld\n",(long long)v)
  GET(NPU_ARCH); GET(WARP_SIZE); GET(CUBE_CORE_NUM); GET(VECTOR_CORE_NUM); GET(UBUF_PER_VECTOR_CORE);
  GET(TOTAL_GLOBAL_MEM_SIZE); GET(L2_CACHE_SIZE); GET(MAX_THREAD_PER_VECTOR_CORE);
  aclrtResetDevice(0);
  return aclFinalize();
}
