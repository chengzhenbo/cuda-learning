#include <stdio.h>

__global__

void add(int *a)
{
    a[threadIdx.x]++;
}

int main()
{
    int h[4]={1,2,3,4};
    int *d;
    cudaMalloc(&d,4*sizeof(int));
    cudaMemcpy(
        d,
        h,
        4*sizeof(int),
        cudaMemcpyHostToDevice
    );
    add<<<1,4>>>(d);
    cudaMemcpy(
        h,
        d,
        4*sizeof(int),
        cudaMemcpyDeviceToHost
    );

    for(int i=0;i<4;i++)
        printf("%d ",h[i]);
        
    cudaFree(d);

    return 0;

}