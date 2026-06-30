Things I had to do:

https://www.mono-project.com/download/stable/

nano $UE/Engine/Source/Runtime/Core/Public/Templates/TypeHash.h

inline uint32 GetTypeHash(uint64_t A) >> inline uint32 GetTypeHash(unsigned long A)
