"""Locked before measuring holdout; 16-multiple dimensions, FP16, no L0 refill."""
def model(m,n,k):
    a,b=sorted((m//16,n//16))
    z=k//16
    if a==1:
        return max(a*b*z, 8+3*z, 11+(z-1)*b)
    return max(a*b*z, 8+3*z, 6*z if a==2 else 0)
